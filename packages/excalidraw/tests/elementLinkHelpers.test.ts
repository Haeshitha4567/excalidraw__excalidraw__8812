import { describe, it, expect } from "vitest";
import { ELEMENT_LINK_KEY } from "../constants";
import { isElementLink, parseElementLinkFromURL } from "../element/elementLink";

describe("element link helpers", () => {
  it("detects internal element links and parses id", () => {
    const base = window.location.origin + window.location.pathname;
    const url = `${base}?${ELEMENT_LINK_KEY}=abc123`;

    expect(isElementLink(url)).toBe(true);
    expect(parseElementLinkFromURL(url)).toBe("abc123");
  });

  it("rejects links without the element link key", () => {
    const url = window.location.origin + window.location.pathname + "?foo=bar";
    expect(isElementLink(url)).toBe(false);
    expect(parseElementLinkFromURL(url)).toBeNull();
  });
});
