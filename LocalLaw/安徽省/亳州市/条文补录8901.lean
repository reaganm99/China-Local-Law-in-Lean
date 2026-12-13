import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《亳州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处及其有关的工作人员未按照本条例第四条规定开展历史文化名城保护日常巡查和现场保护等工作的，由区人民政府责令改正；
责令改正事项核对
-/
def check_58af7047817d_35 : Rule :=
  ⟨"乡镇人民政府、街道办事处及其有关的工作人员未按照本条例第四条规定开展历史文化名城保护日常巡查和现场保护等工作的", "区人民政府", "改正", .unspecified⟩
theorem rule_58af7047817d_35 (e : Evidence) :
    review check_58af7047817d_35 e = .matched ↔ confirmed check_58af7047817d_35 e :=
  matched_iff check_58af7047817d_35 e
example : tests check_58af7047817d_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
