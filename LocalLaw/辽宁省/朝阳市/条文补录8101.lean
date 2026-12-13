import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二十二条（节选）　市人民代表大会代表十人以上联名，可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_a4c7a87c16d3_22 : Rule :=
  ⟨"市人民代表大会代表十人以上联名，", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_a4c7a87c16d3_22 (e : Evidence) :
    review check_a4c7a87c16d3_22 e = .matched ↔ confirmed check_a4c7a87c16d3_22 e :=
  matched_iff check_a4c7a87c16d3_22 e
example : tests check_a4c7a87c16d3_22 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十三条（节选）　房地产开发企业和商品房承销机构销售商品房时，应当在其销售场所的显著位置公示商品房销售综合信息公示表，
在字限定与同案行为核对
-/
def check_40da93d32d88_13 : Rule :=
  ⟨"房地产开发企业和商品房承销机构销售商品房时，", false, .setting, "其销售场所的显著位置", "公示", "商品房销售综合信息公示表"⟩
theorem rule_40da93d32d88_13 (e : Evidence) :
    review check_40da93d32d88_13 e = .matched ↔ confirmed check_40da93d32d88_13 e :=
  matched_iff check_40da93d32d88_13 e
example : tests check_40da93d32d88_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十八条（节选）　确需占用城市道路规划红线外与建筑物外缘之间的业主共有的开放式场地设置经营性停车场的，相关停车管理部门应当与业主协商，
与字限定与同案行为核对
-/
def check_5464e99e9e12_18 : Rule :=
  ⟨"确需占用城市道路规划红线外与建筑物外缘之间的业主共有的开放式场地设置经营性停车场的，相关停车管理部门", false, .withParty, "业主", "协商", ""⟩
theorem rule_5464e99e9e12_18 (e : Evidence) :
    review check_5464e99e9e12_18 e = .matched ↔ confirmed check_5464e99e9e12_18 e :=
  matched_iff check_5464e99e9e12_18 e
example : tests check_5464e99e9e12_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
