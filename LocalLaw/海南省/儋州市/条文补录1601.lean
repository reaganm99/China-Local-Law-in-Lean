import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《儋州市东坡文化资源保护利用规定》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb
原文节选
第四条（节选）　市人民政府应当将东坡文化资源的保护利用纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8065ca860bdc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府", "东坡文化资源的保护利用"⟩
theorem rule_8065ca860bdc_4 (e : Evidence) :
    review check_8065ca860bdc_4 e = .missing ↔ gap check_8065ca860bdc_4 e :=
  gap_iff check_8065ca860bdc_4 e
example : tests check_8065ca860bdc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第五条（节选）　市人民政府有关部门应当建立完善市场主体不良资产处置平台，
建立与健全事项
-/
def check_ad6a04e1e67a_5 : Rule := ⟨.both, "市人民政府有关部门", "市场主体不良资产处置平台"⟩
theorem rule_ad6a04e1e67a_5 (e : Evidence) :
    review check_ad6a04e1e67a_5 e = .missing ↔ gap check_ad6a04e1e67a_5 e :=
  gap_iff check_ad6a04e1e67a_5 e
example : tests check_ad6a04e1e67a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第十五条（节选）　市人民政府应当建立审批、监管与执法的业务衔接和协同管理机制，
建立或设立事项
-/
def check_ad6a04e1e67a_15 : Rule := ⟨.establish, "市人民政府", "审批、监管与执法的业务衔接和协同管理机制"⟩
theorem rule_ad6a04e1e67a_15 (e : Evidence) :
    review check_ad6a04e1e67a_15 e = .missing ↔ gap check_ad6a04e1e67a_15 e :=
  gap_iff check_ad6a04e1e67a_15 e
example : tests check_ad6a04e1e67a_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第十七条（节选）　市镇人民政府、办事处应当设立镇、办事处和村（社区）便民服务机构，
建立或设立事项
-/
def check_ad6a04e1e67a_17 : Rule := ⟨.establish, "市镇人民政府、办事处", "镇、办事处和村（社区）便民服务机构"⟩
theorem rule_ad6a04e1e67a_17 (e : Evidence) :
    review check_ad6a04e1e67a_17 e = .missing ↔ gap check_ad6a04e1e67a_17 e :=
  gap_iff check_ad6a04e1e67a_17 e
example : tests check_ad6a04e1e67a_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十二条（节选）　自然资源主管部门应当编制矿山地质环境保护与土地复垦方案，
编制文件
-/
def check_8287cffa24ff_12 : Rule := ⟨.compile, "自然资源主管部门", "矿山地质环境保护与土地复垦方案"⟩
theorem rule_8287cffa24ff_12 (e : Evidence) :
    review check_8287cffa24ff_12 e = .missing ↔ gap check_8287cffa24ff_12 e :=
  gap_iff check_8287cffa24ff_12 e
example : tests check_8287cffa24ff_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第十三条（节选）　在历史遗留矿山修复过程中，因合理削坡减荷、消除地质灾害隐患等新产生以及原地遗留的土石料，自然资源主管部门应当编制土石料利用方案，
编制文件
-/
def check_8287cffa24ff_13 : Rule := ⟨.compile, "在历史遗留矿山修复过程中，因合理削坡减荷、消除地质灾害隐患等新产生以及原地遗留的土石料，自然资源主管部门", "土石料利用方案"⟩
theorem rule_8287cffa24ff_13 (e : Evidence) :
    review check_8287cffa24ff_13 e = .missing ↔ gap check_8287cffa24ff_13 e :=
  gap_iff check_8287cffa24ff_13 e
example : tests check_8287cffa24ff_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
