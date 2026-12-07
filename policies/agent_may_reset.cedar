// The helpdesk agent may call the reset tool (the next policy limits which accounts).
permit(
  principal == AgentCore::IamEntity::"arn:aws:sts::ACCOUNT_ID:assumed-role/HelpdeskAgentRole",
  action == AgentCore::Action::"HelpdeskTools___reset_test_account",
  resource == AgentCore::Gateway::"arn:aws:bedrock-agentcore:eu-west-2:ACCOUNT_ID:gateway/helpdesk-gw-tmoqozlqva"
);
