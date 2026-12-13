import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十条（节选）　绿心保护规划应当对基础设施、公共服务设施进行统一规划、合理布局、规范设置。
对字限定与同案行为核对
-/
def check_d878293bde03_10 : Rule :=
  ⟨"绿心保护规划", false, .regarding, "基础设施、公共服务设施", "进行", "统一规划、合理布局、规范设置"⟩
theorem rule_d878293bde03_10 (e : Evidence) :
    review check_d878293bde03_10 e = .matched ↔ confirmed check_d878293bde03_10 e :=
  matched_iff check_d878293bde03_10 e
example : tests check_d878293bde03_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十七条（节选）　劝阻或者制止无效的，可以向有关行政执法机关举报，
向字限定与同案行为核对
-/
def check_c7e8ba34d264_27 : Rule :=
  ⟨"劝阻或者制止无效的，", true, .toward, "有关行政执法机关", "举报", ""⟩
theorem rule_c7e8ba34d264_27 (e : Evidence) :
    review check_c7e8ba34d264_27 e = .matched ↔ confirmed check_c7e8ba34d264_27 e :=
  matched_iff check_c7e8ba34d264_27 e
example : tests check_c7e8ba34d264_27 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
