{ ... }:

let
  icon = name: "chrome://browser/skin/zen-icons/selectable/${name}.svg";
in
{
  # Activation only edits zen-sessions.jsonlz4 while Zen is closed; otherwise it's skipped.
  # Essentials belong to a container, so each space's essentials share its container.
  programs.zen-browser.profiles.default = {
    spacesForce = true;
    pinsForce = true;
    pinsForceAction = "remove";

    spaces = {
      "Space" = {
        position = 1000;
        icon = icon "bookmark";
        pins = {
          "YouTube" = {
            url = "https://www.youtube.com";
            isEssential = true;
            position = 1;
          };
          "Rust Book" = {
            url = "https://doc.rust-lang.org/book/";
            isEssential = true;
            position = 2;
          };
          "Gmail" = {
            url = "https://mail.google.com/mail/u/0/#inbox";
            isEssential = true;
            position = 3;
          };
          "Claude" = {
            url = "https://claude.ai";
            isEssential = true;
            position = 4;
          };
          "LeetCode" = {
            url = "https://leetcode.com";
            isEssential = true;
            position = 5;
          };
        };
      };

      "PO Dev" = {
        position = 2000;
        icon = icon "code";
        container = 6;
        pins = {
          "GitHub" = {
            url = "https://github.com";
            container = 6;
            isEssential = true;
            position = 1;
          };
          "Railway" = {
            url = "https://railway.com/project/6a43f211-3396-4bb1-9aed-1668081b610c?environmentId=64007862-18cb-4d5c-9e17-e46e98556756";
            container = 6;
            isEssential = true;
            position = 2;
          };
          "Sentry" = {
            url = "https://daniel-shefer.sentry.io/issues/?project=4512150081437776";
            container = 6;
            isEssential = true;
            position = 3;
          };
          "Composio" = {
            url = "https://dashboard.composio.dev/dandanshefer_workspace/Remi_PO_PRODUCTION/users";
            container = 6;
            isEssential = true;
            position = 4;
          };
          "Gmail" = {
            url = "https://mail.google.com/mail/u/0/#inbox";
            container = 6;
            isEssential = true;
            position = 5;
          };
        };
      };
    };
  };
}
