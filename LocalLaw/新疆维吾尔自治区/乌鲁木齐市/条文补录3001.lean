import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十七条（节选）　审议结果报告应当包括议案的主要内容，
明确事项核对
-/
def check_6c0ccca11d67_17 : Rule := ⟨"审议结果报告", .specify, none, "包括", "议案的主要内容", []⟩
theorem rule_6c0ccca11d67_17 (e : Evidence) :
    review check_6c0ccca11d67_17 e = .unmet ↔ deficient check_6c0ccca11d67_17 e :=
  gap_iff check_6c0ccca11d67_17 e
example : tests check_6c0ccca11d67_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十一条（节选）　调整方案应当说明调整的理由、项目和数额。
说明与告知内容核对
-/
def check_55f0e797b17b_31 : Rule := ⟨"调整方案", .explain, none, "说明", "调整的理由、项目和数额", []⟩
theorem rule_55f0e797b17b_31 (e : Evidence) :
    review check_55f0e797b17b_31 e = .unmet ↔ deficient check_55f0e797b17b_31 e :=
  gap_iff check_55f0e797b17b_31 e
example : tests check_55f0e797b17b_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十四条（节选）　城市新建、扩建、改建工程项目需要增加用水的，其工程项目总概算应当包括供水工程建设投资。
明确事项核对
-/
def check_59caad0b5898_14 : Rule := ⟨"城市新建、扩建、改建工程项目需要增加用水的，其工程项目总概算", .specify, none, "包括", "供水工程建设投资", []⟩
theorem rule_59caad0b5898_14 (e : Evidence) :
    review check_59caad0b5898_14 e = .unmet ↔ deficient check_59caad0b5898_14 e :=
  gap_iff check_59caad0b5898_14 e
example : tests check_59caad0b5898_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
