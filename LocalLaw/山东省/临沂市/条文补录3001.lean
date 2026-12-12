import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十六条（节选）　承办单位对明确不属于本单位职责范围的诉求，应当提供证明材料申请退回工单。
文书及材料核对
-/
def check_40881c0ebe39_16 : Rule := ⟨"承办单位对明确不属于本单位职责范围的诉求，", .submit, none, "提供", "证明材料申请退回工单", []⟩
theorem rule_40881c0ebe39_16 (e : Evidence) :
    review check_40881c0ebe39_16 e = .unmet ↔ deficient check_40881c0ebe39_16 e :=
  gap_iff check_40881c0ebe39_16 e
example : tests check_40881c0ebe39_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四十三条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_a839ff582847_43 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_a839ff582847_43 (e : Evidence) :
    review check_a839ff582847_43 e = .unmet ↔ deficient check_a839ff582847_43 e :=
  gap_iff check_a839ff582847_43 e
example : tests check_a839ff582847_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第三十二条（节选）　建设单位与施工单位签订的施工承包合同，应当明确施工单位的扬尘污染防治责任。
明确事项核对
-/
def check_e9af02c37e22_32 : Rule := ⟨"建设单位与施工单位签订的施工承包合同，", .specify, none, "明确", "施工单位的扬尘污染防治责任", []⟩
theorem rule_e9af02c37e22_32 (e : Evidence) :
    review check_e9af02c37e22_32 e = .unmet ↔ deficient check_e9af02c37e22_32 e :=
  gap_iff check_e9af02c37e22_32 e
example : tests check_e9af02c37e22_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
