import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十条（节选）　下列事项，诉求人可以通过12345热线提出：（一）对政务信息、公共服务信息等方面的咨询；（二）需要行政机关或者单位解决的求助；（三）对经济调节、市场监管、城乡建设、社会管理、公共服务、生态环境保护等方面提出的意见建议；（四）对行政机关和承担公共服务职能的企业事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉举报；（五）其他依法可以提出的政务服务、公共服务诉求。
列举事项的分项归属
-/
def check_1880feb9a82f_10 : Rule :=
  ⟨"下列事项，诉求人可以通过12345热线提出：", .candidate, ["对政务信息、公共服务信息等方面的咨询", "需要行政机关或者单位解决的求助", "对经济调节、市场监管、城乡建设、社会管理、公共服务、生态环境保护等方面提出的意见建议", "对行政机关和承担公共服务职能的企业事业单位及其工作人员在工作作风、工作质量、工作效率等方面的投诉举报", "其他依法可以提出的政务服务、公共服务诉求"]⟩
theorem rule_1880feb9a82f_10 (e : Evidence) :
    confirmed check_1880feb9a82f_10 e = true ↔ e.sameCase = true ∧ e.common check_1880feb9a82f_10.head = .yes ∧
      (∃ s ∈ check_1880feb9a82f_10.items, matched check_1880feb9a82f_10 e s = true) ∧
      (requiresAll check_1880feb9a82f_10.mode = true → ∀ s ∈ check_1880feb9a82f_10.items, accounted check_1880feb9a82f_10 e s = true) :=
  confirmed_iff check_1880feb9a82f_10 e
set_option maxRecDepth 4096 in
example : tests check_1880feb9a82f_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十六条（节选）　下列情况不得挖掘城市道路：（一）新建、扩建、改建的城市道路交付使用不满五年；（二）大修的城市道路竣工后不满三年；（三）重大活动期间。
列举禁令的行为命中
-/
def check_935e61382b9c_16 : Rule :=
  ⟨"下列情况不得挖掘城市道路：", .prohibited, ["新建、扩建、改建的城市道路交付使用不满五年", "大修的城市道路竣工后不满三年", "重大活动期间"]⟩
theorem rule_935e61382b9c_16 (e : Evidence) :
    confirmed check_935e61382b9c_16 e = true ↔ e.sameCase = true ∧ e.common check_935e61382b9c_16.head = .yes ∧
      (∃ s ∈ check_935e61382b9c_16.items, matched check_935e61382b9c_16 e s = true) ∧
      (requiresAll check_935e61382b9c_16.mode = true → ∀ s ∈ check_935e61382b9c_16.items, accounted check_935e61382b9c_16 e s = true) :=
  confirmed_iff check_935e61382b9c_16 e
set_option maxRecDepth 4096 in
example : tests check_935e61382b9c_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
