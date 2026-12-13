import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第二十二条（节选）　城镇居家社区养老服务机构与农村居家社区养老服务机构加强合作，通过人员培训、技术指导、设备支援等方式，推动养老服务资源合理配置、优势互补、共建共享，
列明手段与对应事项核对
-/
def check_c46b76b7736f_22 : Rule :=
  ⟨"城镇居家社区养老服务机构与农村居家社区养老服务机构加强合作，通过", ["人员培训", "技术指导", "设备支援"], "方式", "推动养老服务资源合理配置、优势互补、共建共享"⟩
theorem rule_c46b76b7736f_22 (e : Evidence) :
    review check_c46b76b7736f_22 e = .listed ↔ matched check_c46b76b7736f_22 e :=
  listed_iff check_c46b76b7736f_22 e
example : tests check_c46b76b7736f_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
