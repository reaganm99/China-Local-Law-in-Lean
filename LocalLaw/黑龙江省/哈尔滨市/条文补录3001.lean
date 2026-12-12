import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十九条（节选）　市人民政府、市人民代表大会专门委员会提出立法建议项目，应当同时提供立项论证说明。
文书及材料核对
-/
def check_bfd4409ecff7_19 : Rule := ⟨"市人民政府、市人民代表大会专门委员会提出立法建议项目，", .submit, some "同时", "提供", "立项论证说明", []⟩
theorem rule_bfd4409ecff7_19 (e : Evidence) :
    review check_bfd4409ecff7_19 e = .unmet ↔ deficient check_bfd4409ecff7_19 e :=
  gap_iff check_bfd4409ecff7_19 e
example : tests check_bfd4409ecff7_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第二十二条（节选）　公共体育设施应当明确管护责任单位。
明确事项核对
-/
def check_9caed8fef630_22 : Rule := ⟨"公共体育设施", .specify, none, "明确", "管护责任单位", []⟩
theorem rule_9caed8fef630_22 (e : Evidence) :
    review check_9caed8fef630_22 e = .unmet ↔ deficient check_9caed8fef630_22 e :=
  gap_iff check_9caed8fef630_22 e
example : tests check_9caed8fef630_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第二十五条（节选）　历史城区的保护规划应当明确历史城区的传统格局和历史风貌的保护延续，
明确事项核对
-/
def check_826390397154_25 : Rule := ⟨"历史城区的保护规划", .specify, none, "明确", "历史城区的传统格局和历史风貌的保护延续", []⟩
theorem rule_826390397154_25 (e : Evidence) :
    review check_826390397154_25 e = .unmet ↔ deficient check_826390397154_25 e :=
  gap_iff check_826390397154_25 e
example : tests check_826390397154_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十一条（节选）　城乡规划主管部门应当提供相应的规划信息服务、出具审查意见。
文书及材料核对
-/
def check_74a9f6ad62ef_41 : Rule := ⟨"城乡规划主管部门", .submit, none, "提供", "相应的规划信息服务、出具审查意见", []⟩
theorem rule_74a9f6ad62ef_41 (e : Evidence) :
    review check_74a9f6ad62ef_41 e = .unmet ↔ deficient check_74a9f6ad62ef_41 e :=
  gap_iff check_74a9f6ad62ef_41 e
example : tests check_74a9f6ad62ef_41 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第二十五条（节选）　申请技术合同认定登记应当提供真实、完整的中文书面技术合同文本和相关附件。
文书及材料核对
-/
def check_4bb0702fabce_25 : Rule := ⟨"申请技术合同认定登记", .submit, none, "提供", "真实、完整的中文书面技术合同文本和相关附件", []⟩
theorem rule_4bb0702fabce_25 (e : Evidence) :
    review check_4bb0702fabce_25 e = .unmet ↔ deficient check_4bb0702fabce_25 e :=
  gap_iff check_4bb0702fabce_25 e
example : tests check_4bb0702fabce_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
