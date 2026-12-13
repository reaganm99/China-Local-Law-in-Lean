import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第三十一条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_abeffa6fad7c_31 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_abeffa6fad7c_31 (e : Evidence) :
    review check_abeffa6fad7c_31 e = .matched ↔ confirmed check_abeffa6fad7c_31 e :=
  matched_iff check_abeffa6fad7c_31 e
example : tests check_abeffa6fad7c_31 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十四条（节选）　市、县（市、区）人民政府物业管理行政主管部门，可以将审计结果作为小区物业管理活动监督管理工作的重要参考依据。
将字限定与同案行为核对
-/
def check_dab41733de86_24 : Rule :=
  ⟨"市、县（市、区）人民政府物业管理行政主管部门，", true, .object, "审计结果", "作为", "小区物业管理活动监督管理工作的重要参考依据"⟩
theorem rule_dab41733de86_24 (e : Evidence) :
    review check_dab41733de86_24 e = .matched ↔ confirmed check_dab41733de86_24 e :=
  matched_iff check_dab41733de86_24 e
example : tests check_dab41733de86_24 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
