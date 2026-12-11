# Passwordless sudo for puppy on this machine only, so agent-driven
# rebuilds/activations can run without an interactive password prompt.
# Trade-off: any process running as puppy gets root without a prompt;
# acceptable on this single-user desktop, deliberately not on laptops.
{
  security.sudo.extraRules = [
    {
      users = [ "puppy" ];
      commands = [
        {
          command = "ALL";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
}