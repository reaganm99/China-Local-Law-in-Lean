import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第四十八条（节选）　政务服务热线受理以下非紧急事项：（一）关于政务服务的咨询、建议、求助、投诉、举报；（二）国家、省政务服务平台，国家、省政务服务好差评平台，国家政务服务投诉与建议平台，人民网领导留言板等平台交办的诉求；（三）对损害政务环境行为的投诉、举报；（四）对经济、政治、文化、社会、生态文明建设等方面提出的意见建议；（五）对政务服务有关部门及其工作人员在廉洁勤政、工作作风、工作质量、工作效率等方面的投诉、举报；（六）依法应当受理的其他事项。
列举事项的分项归属
-/
def check_d835a1b409e5_48 : Rule :=
  ⟨"政务服务热线受理以下非紧急事项：", .candidate, ["关于政务服务的咨询、建议、求助、投诉、举报", "国家、省政务服务平台，国家、省政务服务好差评平台，国家政务服务投诉与建议平台，人民网领导留言板等平台交办的诉求", "对损害政务环境行为的投诉、举报", "对经济、政治、文化、社会、生态文明建设等方面提出的意见建议", "对政务服务有关部门及其工作人员在廉洁勤政、工作作风、工作质量、工作效率等方面的投诉、举报", "依法应当受理的其他事项"]⟩
theorem rule_d835a1b409e5_48 (e : Evidence) :
    confirmed check_d835a1b409e5_48 e = true ↔ e.sameCase = true ∧ e.common check_d835a1b409e5_48.head = .yes ∧
      (∃ s ∈ check_d835a1b409e5_48.items, matched check_d835a1b409e5_48 e s = true) ∧
      (requiresAll check_d835a1b409e5_48.mode = true → ∀ s ∈ check_d835a1b409e5_48.items, accounted check_d835a1b409e5_48 e s = true) :=
  confirmed_iff check_d835a1b409e5_48 e
set_option maxRecDepth 4096 in
example : tests check_d835a1b409e5_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
