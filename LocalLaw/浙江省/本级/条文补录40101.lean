import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第二十七条（节选）　鼓励畜禽养殖场、畜禽屠宰场、酿造厂等采用沼气技术开发利用畜禽粪便以及其他废弃物的生物质能，改善农业和农村生态环境。
公共服务、行业职责与地方适用事项
-/
-- 鼓励采用该技术开发废弃物生物质能。第一项取「畜禽养殖场」这类主体或条件，第二项取「沼气技术」这类对应事项。
def listedPair_b1a3141355f3_27 (scope item : String) : Bool :=
  (["畜禽养殖场", "畜禽屠宰场", "酿造厂"] : List String).contains scope && (["沼气技术"] : List String).contains item
theorem rule_b1a3141355f3_27 (s i : String) :
    listedPair_b1a3141355f3_27 s i = true ↔ s ∈ (["畜禽养殖场", "畜禽屠宰场", "酿造厂"] : List String) ∧ i ∈ (["沼气技术"] : List String) := by
  simp only [listedPair_b1a3141355f3_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b1a3141355f3_27 "畜禽养殖场" "沼气技术" = true := by decide
example : listedPair_b1a3141355f3_27 "酿造厂" "沼气技术" = true := by decide
example : listedPair_b1a3141355f3_27 "畜禽养殖场" "未列事项" = false := by decide
example : listedPair_b1a3141355f3_27 "未列对象" "沼气技术" = false := by decide

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十三条（节选）　代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会关注的重大问题开展专题调研。
公共服务、行业职责与地方适用事项
-/
-- 按安排开展专题调研的重大问题方向。第一项取「代表」这类主体或条件，第二项取「经济社会发展」这类对应事项。
def listedPair_476f77a6b93b_23 (scope item : String) : Bool :=
  (["代表"] : List String).contains scope && (["经济社会发展", "关系人民群众切身利益", "社会关注"] : List String).contains item
theorem rule_476f77a6b93b_23 (s i : String) :
    listedPair_476f77a6b93b_23 s i = true ↔ s ∈ (["代表"] : List String) ∧ i ∈ (["经济社会发展", "关系人民群众切身利益", "社会关注"] : List String) := by
  simp only [listedPair_476f77a6b93b_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_476f77a6b93b_23 "代表" "经济社会发展" = true := by decide
example : listedPair_476f77a6b93b_23 "代表" "社会关注" = true := by decide
example : listedPair_476f77a6b93b_23 "代表" "未列事项" = false := by decide
example : listedPair_476f77a6b93b_23 "未列对象" "社会关注" = false := by decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第三十八条（节选）　职工伤亡事故的报告、调查和处理，依照国务院《企业职工伤亡事故报告和处理规定》和省有关规定办理；
公共服务、行业职责与地方适用事项
-/
-- 普通事故三类程序适用文中所列国务院及省有关规定。第一项取「职工伤亡事故」这类主体或条件，第二项取「报告」这类对应事项。
def listedPair_faaa796157c7_38 (scope item : String) : Bool :=
  (["职工伤亡事故"] : List String).contains scope && (["报告", "调查", "处理"] : List String).contains item
theorem rule_faaa796157c7_38 (s i : String) :
    listedPair_faaa796157c7_38 s i = true ↔ s ∈ (["职工伤亡事故"] : List String) ∧ i ∈ (["报告", "调查", "处理"] : List String) := by
  simp only [listedPair_faaa796157c7_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_faaa796157c7_38 "职工伤亡事故" "报告" = true := by decide
example : listedPair_faaa796157c7_38 "职工伤亡事故" "处理" = true := by decide
example : listedPair_faaa796157c7_38 "职工伤亡事故" "未列事项" = false := by decide
example : listedPair_faaa796157c7_38 "未列对象" "处理" = false := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三条（节选）　保卫祖国、抵抗侵略是每个公民的神圣职责。
公共服务、行业职责与地方适用事项
-/
-- 首句明列职责。第一项取「每个公民」这类主体或条件，第二项取「保卫祖国」这类对应事项。
def listedPair_639556777e20_3 (scope item : String) : Bool :=
  (["每个公民"] : List String).contains scope && (["保卫祖国", "抵抗侵略"] : List String).contains item
theorem rule_639556777e20_3 (s i : String) :
    listedPair_639556777e20_3 s i = true ↔ s ∈ (["每个公民"] : List String) ∧ i ∈ (["保卫祖国", "抵抗侵略"] : List String) := by
  simp only [listedPair_639556777e20_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_639556777e20_3 "每个公民" "保卫祖国" = true := by decide
example : listedPair_639556777e20_3 "每个公民" "抵抗侵略" = true := by decide
example : listedPair_639556777e20_3 "每个公民" "未列事项" = false := by decide
example : listedPair_639556777e20_3 "未列对象" "抵抗侵略" = false := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十九条（节选）　对曹娥江流域上游地区和饮用水源保护区，根据生态功能保护及环境质量改善情况实行生态保护补偿，具体补偿标准和补偿办法按照省和绍兴市有关规定执行。
公共服务、行业职责与地方适用事项
-/
-- 生态补偿考虑的区域与因素。第一项取「曹娥江流域上游地区」这类主体或条件，第二项取「生态功能保护」这类对应事项。
def listedPair_cd402b52b1fa_29 (scope item : String) : Bool :=
  (["曹娥江流域上游地区", "饮用水源保护区"] : List String).contains scope && (["生态功能保护", "环境质量改善"] : List String).contains item
theorem rule_cd402b52b1fa_29 (s i : String) :
    listedPair_cd402b52b1fa_29 s i = true ↔ s ∈ (["曹娥江流域上游地区", "饮用水源保护区"] : List String) ∧ i ∈ (["生态功能保护", "环境质量改善"] : List String) := by
  simp only [listedPair_cd402b52b1fa_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cd402b52b1fa_29 "曹娥江流域上游地区" "生态功能保护" = true := by decide
example : listedPair_cd402b52b1fa_29 "饮用水源保护区" "环境质量改善" = true := by decide
example : listedPair_cd402b52b1fa_29 "曹娥江流域上游地区" "未列事项" = false := by decide
example : listedPair_cd402b52b1fa_29 "未列对象" "环境质量改善" = false := by decide

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第五十条（节选）　本省引进和培育专业高效的第三方服务机构，为企业提供绿色供应链评价、碳管理、合同能源管理、合同节水管理、环境污染第三方治理和以环境治理效果为导向的环境托管等服务。
公共服务、行业职责与地方适用事项
-/
-- 为企业提供的服务。第一项取「第三方服务机构」这类主体或条件，第二项取「绿色供应链评价」这类对应事项。
def listedPair_d7b78ac9e847_50 (scope item : String) : Bool :=
  (["第三方服务机构"] : List String).contains scope && (["绿色供应链评价", "碳管理", "合同能源管理", "合同节水管理", "环境污染第三方治理"] : List String).contains item
theorem rule_d7b78ac9e847_50 (s i : String) :
    listedPair_d7b78ac9e847_50 s i = true ↔ s ∈ (["第三方服务机构"] : List String) ∧ i ∈ (["绿色供应链评价", "碳管理", "合同能源管理", "合同节水管理", "环境污染第三方治理"] : List String) := by
  simp only [listedPair_d7b78ac9e847_50, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d7b78ac9e847_50 "第三方服务机构" "绿色供应链评价" = true := by decide
example : listedPair_d7b78ac9e847_50 "第三方服务机构" "环境污染第三方治理" = true := by decide
example : listedPair_d7b78ac9e847_50 "第三方服务机构" "未列事项" = false := by decide
example : listedPair_d7b78ac9e847_50 "未列对象" "环境污染第三方治理" = false := by decide

end LocalLaw.Supplement
