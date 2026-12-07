// Both helpdesk roles may open P2, P3 and P4 tickets. Exact values only.
permit(
  principal is AgentCore::IamEntity,
  action == AgentCore::Action::"HelpdeskTools___create_ticket",
  resource == AgentCore::Gateway::"arn:aws:bedrock-agentcore:eu-west-2:ACCOUNT_ID:gateway/helpdesk-gw-tmoqozlqva"
)
when {
  (principal == AgentCore::IamEntity::"arn:aws:sts::ACCOUNT_ID:assumed-role/HelpdeskAgentRole" ||
   principal == AgentCore::IamEntity::"arn:aws:sts::ACCOUNT_ID:assumed-role/HelpdeskApproverRole") &&
  ["P2", "P3", "P4"].contains(context.input.priority)
};
