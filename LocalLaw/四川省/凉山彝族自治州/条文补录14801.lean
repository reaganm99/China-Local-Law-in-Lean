import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十四条（节选）　本条例施行前购买或者以其他方式合法取得的电动自行车，应当在国家规定期限内完成注册登记、安装号牌。
在字限定与同案行为核对
-/
def check_023a6a3a325c_14 : Rule :=
  ⟨"本条例施行前购买或者以其他方式合法取得的电动自行车，", false, .setting, "国家规定期限内", "完成", "注册登记、安装号牌"⟩
theorem rule_023a6a3a325c_14 (e : Evidence) :
    review check_023a6a3a325c_14 e = .matched ↔ confirmed check_023a6a3a325c_14 e :=
  matched_iff check_023a6a3a325c_14 e
example : tests check_023a6a3a325c_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
