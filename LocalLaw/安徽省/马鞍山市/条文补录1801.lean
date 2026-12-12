import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第五条（节选）　市、县（区）人民政府应当按照长三角区域一体化发展有关规划的要求，全面加强与长三角区域城市优化营商环境的交流合作，
依明示要求办理
-/
def check_1135e221887c_5 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照长三角区域一体化发展有关规划的要求", "全面加强与长三角区域城市优化营商环境的交流合作"⟩
theorem rule_1135e221887c_5 (e : Evidence) :
    review check_1135e221887c_5 e = .missing ↔ gap check_1135e221887c_5 e :=
  gap_iff check_1135e221887c_5 e
example : tests check_1135e221887c_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_314279e63fed_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_314279e63fed_11 (e : Evidence) :
    review check_314279e63fed_11 e = .missing ↔ gap check_314279e63fed_11 e :=
  gap_iff check_314279e63fed_11 e
example : tests check_314279e63fed_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第三十五条（节选）　市、县（区）人民政府应当根据文明行为促进工作的需要，建立由各有关行政主管部门共同参与、协同配合的信息共享和执法合作工作机制。
根据实际情况办理
-/
def check_7a374cbff06e_35 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据文明行为促进工作的需要", "建立由各有关行政主管部门共同参与、协同配合的信息共享和执法合作工作机制"⟩
theorem rule_7a374cbff06e_35 (e : Evidence) :
    review check_7a374cbff06e_35 e = .missing ↔ gap check_7a374cbff06e_35 e :=
  gap_iff check_7a374cbff06e_35 e
example : tests check_7a374cbff06e_35 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第十四条（节选）　气象灾害预警信号发布后，群众性活动的组织者应当按照活动安全工作方案，采取相应的应急处置措施。
依明示要求办理
-/
def check_b17968234f49_14 : Rule := ⟨"气象灾害预警信号发布后，群众性活动的组织者", .instruction, "按照活动安全工作方案", "采取相应的应急处置措施"⟩
theorem rule_b17968234f49_14 (e : Evidence) :
    review check_b17968234f49_14 e = .missing ↔ gap check_b17968234f49_14 e :=
  gap_iff check_b17968234f49_14 e
example : tests check_b17968234f49_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第十条（节选）　市、县人民政府应当按照谁产生谁付费、多产生多付费、混合垃圾多付费、分类垃圾少付费的原则，建立健全生活垃圾处理收费制度。
依明示要求办理
-/
def check_4bf8addc7eae_10 : Rule := ⟨"市、县人民政府", .instruction, "按照谁产生谁付费、多产生多付费、混合垃圾多付费、分类垃圾少付费的原则", "建立健全生活垃圾处理收费制度"⟩
theorem rule_4bf8addc7eae_10 (e : Evidence) :
    review check_4bf8addc7eae_10 e = .missing ↔ gap check_4bf8addc7eae_10 e :=
  gap_iff check_4bf8addc7eae_10 e
example : tests check_4bf8addc7eae_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第二十条（节选）　县（区）人民政府、开发区（园区）管委会应当根据本辖区内老旧电梯安全管理的需要，建立电梯修理、改造、更新经费筹措机制。
根据实际情况办理
-/
def check_65c545c4f346_20 : Rule := ⟨"县（区）人民政府、开发区（园区）管委会", .circumstance, "根据本辖区内老旧电梯安全管理的需要", "建立电梯修理、改造、更新经费筹措机制"⟩
theorem rule_65c545c4f346_20 (e : Evidence) :
    review check_65c545c4f346_20 e = .missing ↔ gap check_65c545c4f346_20 e :=
  gap_iff check_65c545c4f346_20 e
example : tests check_65c545c4f346_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第十四条（节选）　风景名胜区所在地的县、区人民政府，应当根据风景名胜区规划，合理确定风景名胜区内村（居）民住宅以及配套生活设施的布局、规模和风格。
依明示要求办理
-/
def check_0d0b2a2ed124_14 : Rule := ⟨"风景名胜区所在地的县、区人民政府，", .instruction, "根据风景名胜区规划", "合理确定风景名胜区内村（居）民住宅以及配套生活设施的布局、规模和风格"⟩
theorem rule_0d0b2a2ed124_14 (e : Evidence) :
    review check_0d0b2a2ed124_14 e = .missing ↔ gap check_0d0b2a2ed124_14 e :=
  gap_iff check_0d0b2a2ed124_14 e
example : tests check_0d0b2a2ed124_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
