// Nobody signed in with AWS credentials may reset an account whose name does not start with "test-". Forbid always wins.
forbid(
  principal is AgentCore::IamEntity,
  action == AgentCore::Action::"HelpdeskTools___reset_test_account",
  resource == AgentCore::Gateway::"arn:aws:bedrock-agentcore:eu-west-2:ACCOUNT_ID:gateway/helpdesk-gw-tmoqozlqva"
)
unless {
  context.input has username && context.input.username like "test-*"
};
