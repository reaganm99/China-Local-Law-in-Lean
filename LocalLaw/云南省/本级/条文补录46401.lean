import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二条（节选）　军事设施是指国家规定的直接用于军事目的的建筑、场地和设备。
条文明列的对象与对应事项
-/
-- 只译本条法定类别，须由外部确认符合国家规定且直接用于军事目的。第一项取「军事设施」这类主体或条件，第二项取「建筑」这类对应事项。
def listedPair_e58606bd90ad_2 (scope item : String) : Bool :=
  (["军事设施"] : List String).contains scope && (["建筑", "场地", "设备"] : List String).contains item
theorem rule_e58606bd90ad_2 (s i : String) :
    listedPair_e58606bd90ad_2 s i = true ↔ s ∈ (["军事设施"] : List String) ∧ i ∈ (["建筑", "场地", "设备"] : List String) := by
  simp only [listedPair_e58606bd90ad_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e58606bd90ad_2 "军事设施" "建筑" = true := by decide
example : listedPair_e58606bd90ad_2 "军事设施" "设备" = true := by decide
example : listedPair_e58606bd90ad_2 "军事设施" "未列事项" = false := by decide
example : listedPair_e58606bd90ad_2 "未列对象" "设备" = false := by decide

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第十九条（节选）　当地群众可以照常生产、生活，
条文明列的对象与对应事项
-/
-- 仅译条文所指范围内当地群众的生活与生产活动，禁止行为另行核对。第一项取「当地群众」这类主体或条件，第二项取「生产」这类对应事项。
def listedPair_e58606bd90ad_19 (scope item : String) : Bool :=
  (["当地群众"] : List String).contains scope && (["生产", "生活"] : List String).contains item
theorem rule_e58606bd90ad_19 (s i : String) :
    listedPair_e58606bd90ad_19 s i = true ↔ s ∈ (["当地群众"] : List String) ∧ i ∈ (["生产", "生活"] : List String) := by
  simp only [listedPair_e58606bd90ad_19, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e58606bd90ad_19 "当地群众" "生产" = true := by decide
example : listedPair_e58606bd90ad_19 "当地群众" "生活" = true := by decide
example : listedPair_e58606bd90ad_19 "当地群众" "未列事项" = false := by decide
example : listedPair_e58606bd90ad_19 "未列对象" "生活" = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第二十一条（节选）　住房城乡建设、城市管理等行政部门应当指导、督促城市供水、城镇燃气重点目标和城市公园、城市广场等管理单位，以及瓶装燃气销售的业务经营者、服务提供者落实反恐怖主义安全防范措施。
条文明列的对象与对应事项
-/
-- 仅译本条所列主管部门对条文限定单位落实相关义务的工作分工，具体措施另计。第一项取「住房城乡建设」这类主体或条件，第二项取「指导」这类对应事项。
def listedPair_476f89d34f92_21 (scope item : String) : Bool :=
  (["住房城乡建设", "城市管理"] : List String).contains scope && (["指导", "督促"] : List String).contains item
theorem rule_476f89d34f92_21 (s i : String) :
    listedPair_476f89d34f92_21 s i = true ↔ s ∈ (["住房城乡建设", "城市管理"] : List String) ∧ i ∈ (["指导", "督促"] : List String) := by
  simp only [listedPair_476f89d34f92_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_476f89d34f92_21 "住房城乡建设" "指导" = true := by decide
example : listedPair_476f89d34f92_21 "城市管理" "督促" = true := by decide
example : listedPair_476f89d34f92_21 "住房城乡建设" "未列事项" = false := by decide
example : listedPair_476f89d34f92_21 "未列对象" "督促" = false := by decide

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第二十五条（节选）　商业综合体、剧本娱乐经营场所、互联网同城快送等新兴业态反恐怖主义安全防范工作，由州（市）人民政府根据本行政区域实际确定具体牵头负责部门，明确相关监管部门职责，
条文明列的对象与对应事项
-/
-- 仅译所列新兴业态由州（市）政府依当地实际确定监管职责的两项任务。第一项取「州（市）人民政府」这类主体或条件，第二项取「确定具体牵头负责部门」这类对应事项。
def listedPair_476f89d34f92_25 (scope item : String) : Bool :=
  (["州（市）人民政府"] : List String).contains scope && (["确定具体牵头负责部门", "明确相关监管部门职责"] : List String).contains item
theorem rule_476f89d34f92_25 (s i : String) :
    listedPair_476f89d34f92_25 s i = true ↔ s ∈ (["州（市）人民政府"] : List String) ∧ i ∈ (["确定具体牵头负责部门", "明确相关监管部门职责"] : List String) := by
  simp only [listedPair_476f89d34f92_25, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_476f89d34f92_25 "州（市）人民政府" "确定具体牵头负责部门" = true := by decide
example : listedPair_476f89d34f92_25 "州（市）人民政府" "明确相关监管部门职责" = true := by decide
example : listedPair_476f89d34f92_25 "州（市）人民政府" "未列事项" = false := by decide
example : listedPair_476f89d34f92_25 "未列对象" "明确相关监管部门职责" = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三条（节选）　本条例所称实验动物，是指经人工饲育，对其携带的微生物及寄生虫实行控制，遗传背景明确或者来源清楚，应用于科学研究、教学、生产、检定以及其他科学实验的动物。
条文明列的对象与对应事项
-/
-- 仅核对定义中明确列举的用途，满足该用途不足以认定实验动物资格。第一项取「实验动物」这类主体或条件，第二项取「科学研究」这类对应事项。
def listedPair_401aef5601ea_3 (scope item : String) : Bool :=
  (["实验动物"] : List String).contains scope && (["科学研究", "教学", "生产", "检定"] : List String).contains item
theorem rule_401aef5601ea_3 (s i : String) :
    listedPair_401aef5601ea_3 s i = true ↔ s ∈ (["实验动物"] : List String) ∧ i ∈ (["科学研究", "教学", "生产", "检定"] : List String) := by
  simp only [listedPair_401aef5601ea_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_401aef5601ea_3 "实验动物" "科学研究" = true := by decide
example : listedPair_401aef5601ea_3 "实验动物" "检定" = true := by decide
example : listedPair_401aef5601ea_3 "实验动物" "未列事项" = false := by decide
example : listedPair_401aef5601ea_3 "未列对象" "检定" = false := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三条（节选）　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因
条文明列的对象与对应事项
-/
-- 限条文明示的六个名称，列举以外的法定目录、管制与用途另核。第一项取「毒品」这类主体或条件，第二项取「鸦片」这类对应事项。
def listedPair_0b7bf317dc4a_3 (scope item : String) : Bool :=
  (["毒品"] : List String).contains scope && (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String).contains item
theorem rule_0b7bf317dc4a_3 (s i : String) :
    listedPair_0b7bf317dc4a_3 s i = true ↔ s ∈ (["毒品"] : List String) ∧ i ∈ (["鸦片", "海洛因", "甲基苯丙胺", "吗啡", "大麻", "可卡因"] : List String) := by
  simp only [listedPair_0b7bf317dc4a_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0b7bf317dc4a_3 "毒品" "鸦片" = true := by decide
example : listedPair_0b7bf317dc4a_3 "毒品" "可卡因" = true := by decide
example : listedPair_0b7bf317dc4a_3 "毒品" "未列事项" = false := by decide
example : listedPair_0b7bf317dc4a_3 "未列对象" "可卡因" = false := by decide

end LocalLaw.Supplement
