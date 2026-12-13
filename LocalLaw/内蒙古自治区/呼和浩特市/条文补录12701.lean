import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《呼和浩特市大青山前坡生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169d7e42be56e82
原文节选
第三条（节选）　本条例所称大青山前坡生态保护区域是指呼和浩特市行政区域内城市总体规划确定的阴山山脉大青山南坡中段，东至乌兰察布界，南至G6高速公路，西至包头界，北至大青山国家级自然保护区南线。
本法规术语与完整定义的双向比对
-/
def check_ccca55c5d98f_3 : Rule :=
  ⟨"大青山前坡生态保护区域", "呼和浩特市行政区域内城市总体规划确定的阴山山脉大青山南坡中段，东至乌兰察布界，南至G6高速公路，西至包头界，北至大青山国家级自然保护区南线"⟩
theorem rule_ccca55c5d98f_3 (e : Review) :
    assess check_ccca55c5d98f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ccca55c5d98f_3.term = .yes ∧
      ((e.description check_ccca55c5d98f_3.meaning = .yes ∧ e.usage check_ccca55c5d98f_3.term = .no) ∨
       (e.description check_ccca55c5d98f_3.meaning = .no ∧ e.usage check_ccca55c5d98f_3.term = .yes)) :=
  conflict_iff check_ccca55c5d98f_3 e
example : tests check_ccca55c5d98f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三条（节选）　本条例所称建设工程，是指各类房屋建筑工程和市政基础设施工程。
本法规术语与完整定义的双向比对
-/
def check_ec59706402f5_3 : Rule :=
  ⟨"建设工程", "各类房屋建筑工程和市政基础设施工程"⟩
theorem rule_ec59706402f5_3 (e : Review) :
    assess check_ec59706402f5_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ec59706402f5_3.term = .yes ∧
      ((e.description check_ec59706402f5_3.meaning = .yes ∧ e.usage check_ec59706402f5_3.term = .no) ∨
       (e.description check_ec59706402f5_3.meaning = .no ∧ e.usage check_ec59706402f5_3.term = .yes)) :=
  conflict_iff check_ec59706402f5_3 e
example : tests check_ec59706402f5_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二条（节选）　本条例所称接诉即办工作，是指对自然人、法人或非法人组织（以下统称诉求人）提出涉及本行政区域内社会治理和公共服务有关的咨询、求助、投诉、举报、建议等诉求给予快速接办、高效办理、及时反馈、加强治理的为民服务机制。
本法规术语与完整定义的双向比对
-/
def check_31938b23826a_2 : Rule :=
  ⟨"接诉即办工作", "对自然人、法人或非法人组织（以下统称诉求人）提出涉及本行政区域内社会治理和公共服务有关的咨询、求助、投诉、举报、建议等诉求给予快速接办、高效办理、及时反馈、加强治理的为民服务机制"⟩
theorem rule_31938b23826a_2 (e : Review) :
    assess check_31938b23826a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_31938b23826a_2.term = .yes ∧
      ((e.description check_31938b23826a_2.meaning = .yes ∧ e.usage check_31938b23826a_2.term = .no) ∨
       (e.description check_31938b23826a_2.meaning = .no ∧ e.usage check_31938b23826a_2.term = .yes)) :=
  conflict_iff check_31938b23826a_2 e
example : tests check_31938b23826a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第三十九条（节选）　本条例所称“再生水”是指污水经净化处理后，水质达到国家再生水水质标准，可在一定范围内重复使用的非饮用水。
本法规术语与完整定义的双向比对
-/
def check_f1a076bad943_39 : Rule :=
  ⟨"“再生水”", "污水经净化处理后，水质达到国家再生水水质标准，可在一定范围内重复使用的非饮用水"⟩
theorem rule_f1a076bad943_39 (e : Review) :
    assess check_f1a076bad943_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f1a076bad943_39.term = .yes ∧
      ((e.description check_f1a076bad943_39.meaning = .yes ∧ e.usage check_f1a076bad943_39.term = .no) ∨
       (e.description check_f1a076bad943_39.meaning = .no ∧ e.usage check_f1a076bad943_39.term = .yes)) :=
  conflict_iff check_f1a076bad943_39 e
example : tests check_f1a076bad943_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
