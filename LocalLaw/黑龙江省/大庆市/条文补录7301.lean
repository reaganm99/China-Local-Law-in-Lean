import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第三条（节选）　本条例所称残疾人，是指在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力的人。
定义的属类与限定语核对
-/
def check_4df25df5a7c3_3 : Rule :=
  ⟨"残疾人", "在心理、生理、人体结构上，某种组织、功能丧失或者不正常，全部或者部分丧失以正常方式从事某种活动能力", "人", []⟩
theorem rule_4df25df5a7c3_3 (e : Evidence) :
    review check_4df25df5a7c3_3 e = .matched ↔ fits check_4df25df5a7c3_3 e :=
  matched_iff check_4df25df5a7c3_3 e
example : tests check_4df25df5a7c3_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第三条（节选）　本条例所称露天市场，是指由市、县（区）人民政府依法利用室外公共区域设置，经营者在规定时间销售农副产品、日常生活用品，或者个人利用自己的技能从事依法无须取得许可的便民劳务活动的场所。
定义的属类与限定语核对
-/
def check_c74c73cc40bd_3 : Rule :=
  ⟨"露天市场", "由市、县（区）人民政府依法利用室外公共区域设置，经营者在规定时间销售农副产品、日常生活用品，或者个人利用自己的技能从事依法无须取得许可的便民劳务活动", "场所", []⟩
theorem rule_c74c73cc40bd_3 (e : Evidence) :
    review check_c74c73cc40bd_3 e = .matched ↔ fits check_c74c73cc40bd_3 e :=
  matched_iff check_c74c73cc40bd_3 e
example : tests check_c74c73cc40bd_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
