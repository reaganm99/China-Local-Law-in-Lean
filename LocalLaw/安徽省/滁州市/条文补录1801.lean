import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_9138bc4f11fe_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_9138bc4f11fe_11 (e : Evidence) :
    review check_9138bc4f11fe_11 e = .missing ↔ gap check_9138bc4f11fe_11 e :=
  gap_iff check_9138bc4f11fe_11 e
example : tests check_9138bc4f11fe_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第三十三条（节选）　各类工程项目审批主管部门应当按照国家规定，分别制定分类审批流程图，
依明示要求办理
-/
def check_3a4a2cfe2c46_33 : Rule := ⟨"各类工程项目审批主管部门", .instruction, "按照国家规定", "分别制定分类审批流程图"⟩
theorem rule_3a4a2cfe2c46_33 (e : Evidence) :
    review check_3a4a2cfe2c46_33 e = .missing ↔ gap check_3a4a2cfe2c46_33 e :=
  gap_iff check_3a4a2cfe2c46_33 e
example : tests check_3a4a2cfe2c46_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第九条（节选）　凤阳县人民政府应当根据凤阳古城保护规划，确定凤阳古城的保护范围和保护内容。
依明示要求办理
-/
def check_1ee4ce11d046_9 : Rule := ⟨"凤阳县人民政府", .instruction, "根据凤阳古城保护规划", "确定凤阳古城的保护范围和保护内容"⟩
theorem rule_1ee4ce11d046_9 (e : Evidence) :
    review check_1ee4ce11d046_9 e = .missing ↔ gap check_1ee4ce11d046_9 e :=
  gap_iff check_1ee4ce11d046_9 e
example : tests check_1ee4ce11d046_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第九条（节选）　市、县级人民政府应当根据绿地系统规划，制定和实施城市绿化建设方案，
依明示要求办理
-/
def check_49cd2bc0ffd3_9 : Rule := ⟨"市、县级人民政府", .instruction, "根据绿地系统规划", "制定和实施城市绿化建设方案"⟩
theorem rule_49cd2bc0ffd3_9 (e : Evidence) :
    review check_49cd2bc0ffd3_9 e = .missing ↔ gap check_49cd2bc0ffd3_9 e :=
  gap_iff check_49cd2bc0ffd3_9 e
example : tests check_49cd2bc0ffd3_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第十五条（节选）　风景名胜区所在地的区人民政府，应当根据城市总体规划和风景名胜区规划，合理确定村（居）民住宅以及配套生活设施的建设布局，
依明示要求办理
-/
def check_a247c38206bb_15 : Rule := ⟨"风景名胜区所在地的区人民政府，", .instruction, "根据城市总体规划和风景名胜区规划", "合理确定村（居）民住宅以及配套生活设施的建设布局"⟩
theorem rule_a247c38206bb_15 (e : Evidence) :
    review check_a247c38206bb_15 e = .missing ↔ gap check_a247c38206bb_15 e :=
  gap_iff check_a247c38206bb_15 e
example : tests check_a247c38206bb_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据本行政区域内非物质文化遗产保护工作的实际需要，建立和完善保护机构，
根据实际情况办理
-/
def check_a13211c19c37_7 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本行政区域内非物质文化遗产保护工作的实际需要", "建立和完善保护机构"⟩
theorem rule_a13211c19c37_7 (e : Evidence) :
    review check_a13211c19c37_7 e = .missing ↔ gap check_a13211c19c37_7 e :=
  gap_iff check_a13211c19c37_7 e
example : tests check_a13211c19c37_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
