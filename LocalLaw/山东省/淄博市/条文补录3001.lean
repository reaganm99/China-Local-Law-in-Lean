import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第七条（节选）　对需要申请专利的，有关行政主管部门与项目承担者应当签订书面合同，
签署事项核对
-/
def check_c70014a067ec_7 : Rule := ⟨"对需要申请专利的，有关行政主管部门与项目承担者", .sign, none, "签订", "书面合同", []⟩
theorem rule_c70014a067ec_7 (e : Evidence) :
    review check_c70014a067ec_7 e = .unmet ↔ deficient check_c70014a067ec_7 e :=
  gap_iff check_c70014a067ec_7 e
example : tests check_c70014a067ec_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第八条（节选）　承担地方志书、地方综合年鉴撰稿任务的单位应当明确责任人员，
明确事项核对
-/
def check_8b1025dee55c_8 : Rule := ⟨"承担地方志书、地方综合年鉴撰稿任务的单位", .specify, none, "明确", "责任人员", []⟩
theorem rule_8b1025dee55c_8 (e : Evidence) :
    review check_8b1025dee55c_8 e = .unmet ↔ deficient check_8b1025dee55c_8 e :=
  gap_iff check_8b1025dee55c_8 e
example : tests check_8b1025dee55c_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十四条（节选）　建设单位签订建设项目合同应当明确建设工程档案的责任单位、编制套数、编制费用、质量要求和移交时间等内容。
明确事项核对
-/
def check_acc2d22a4989_24 : Rule := ⟨"建设单位签订建设项目合同", .specify, none, "明确", "建设工程档案的责任单位、编制套数、编制费用、质量要求和移交时间等内容", []⟩
theorem rule_acc2d22a4989_24 (e : Evidence) :
    review check_acc2d22a4989_24 e = .unmet ↔ deficient check_acc2d22a4989_24 e :=
  gap_iff check_acc2d22a4989_24 e
example : tests check_acc2d22a4989_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十四条（节选）　公民、法人和其他组织利用城乡建设档案，应当提供利用者身份证明和其他证明文件。
文书及材料核对
-/
def check_acc2d22a4989_34 : Rule := ⟨"公民、法人和其他组织利用城乡建设档案，", .submit, none, "提供", "利用者身份证明和其他证明文件", []⟩
theorem rule_acc2d22a4989_34 (e : Evidence) :
    review check_acc2d22a4989_34 e = .unmet ↔ deficient check_acc2d22a4989_34 e :=
  gap_iff check_acc2d22a4989_34 e
example : tests check_acc2d22a4989_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十九条（节选）　借用协议应当包括借用国有馆藏文物藏品的名称、等级、期限、费用、保护责任等内容。
明确事项核对
-/
def check_da961abc1585_29 : Rule := ⟨"借用协议", .specify, none, "包括", "借用国有馆藏文物藏品的名称、等级、期限、费用、保护责任等内容", []⟩
theorem rule_da961abc1585_29 (e : Evidence) :
    review check_da961abc1585_29 e = .unmet ↔ deficient check_da961abc1585_29 e :=
  gap_iff check_da961abc1585_29 e
example : tests check_da961abc1585_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
