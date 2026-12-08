generate_object3D = function(decs, rules, type, TopNodes, FiltrParam,
                           NodeColorType, EdgeColor, EdgeWidth,
                           NewDataNodes, NewDataEdges, NodeSize, Z){
  
  # 3D: stop if Z is not one of the supported values
  validZ <- c("NodeConnection", "meanDecisionCoverage", "meanAcc", "meanSupp")
  if (length(Z) != 1 || !Z %in% validZ) {
    stop("Unknown Z value: '", paste(Z, collapse = ", "),
         "'. Must be one of: ", paste(validZ, collapse = ", "))
  }
  

  AllNets = NULL
  Net = NULL
  for (i in decs){
    # --- Elsa: removed recRulesDecs (unused) ---
    RulesDec = rules[which(rules$decision == i), ]
    RulesSetSize = dim(RulesDec)[1]
    if (RulesSetSize != 0){
      Net = generateNet3D(i, RulesDec, type, RulesSetSize, TopNodes, FiltrParam,
                      NodeColorType = NodeColorType, EdgeColor, EdgeWidth,
                      NewDataNodes, NewDataEdges, NodeSize, Z = Z)
    } 
    else {
      # --- Elsa: changed NodeRulesSetPerNode -> RulesSetPerNode ---
      Net = list(nodes = NULL, edges = NULL, RulesSetPerNode = NULL)

    }
    AllNets[[i]] = Net
  }

  # --- Elsa: replaced 'generateNet(all, ...)' call with merged combination of existing networks ---
  if (length(decs) > 0) {
    all_nodes <- NULL
    all_edges <- NULL
    all_rulesets <- list()

    for (d in decs) {
      if (!is.null(AllNets[[d]]$nodes)) {
        all_nodes <- rbind(all_nodes, AllNets[[d]]$nodes)
      }
      if (!is.null(AllNets[[d]]$edges)) {
        all_edges <- rbind(all_edges, AllNets[[d]]$edges)
      }
      if (!is.null(AllNets[[d]]$RulesSetPerNode)) {
        all_rulesets <- c(all_rulesets, AllNets[[d]]$RulesSetPerNode)
      }
    }

    AllNets[['all']] <- list(nodes = all_nodes,
                             edges = all_edges,
                             RulesSetPerNode = all_rulesets)
  } else {
    AllNets[['all']] <- list(nodes = NULL, edges = NULL, RulesSetPerNode = NULL)
  }

  return(AllNets)
}

