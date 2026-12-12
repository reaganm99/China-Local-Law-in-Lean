import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第五十条（节选）　旅游经营者应当按照有关规定，建立安全管理责任制，
依明示要求办理
-/
def check_f15b0f499e32_50 : Rule := ⟨"旅游经营者", .instruction, "按照有关规定", "建立安全管理责任制"⟩
theorem rule_f15b0f499e32_50 (e : Evidence) :
    review check_f15b0f499e32_50 e = .missing ↔ gap check_f15b0f499e32_50 e :=
  gap_iff check_f15b0f499e32_50 e
example : tests check_f15b0f499e32_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第十九条（节选）　政府有关部门应当根据编制城乡规划的需要，及时提供有关基础资料。
根据实际情况办理
-/
def check_e7117aa80d4e_19 : Rule := ⟨"政府有关部门", .circumstance, "根据编制城乡规划的需要", "及时提供有关基础资料"⟩
theorem rule_e7117aa80d4e_19 (e : Evidence) :
    review check_e7117aa80d4e_19 e = .missing ↔ gap check_e7117aa80d4e_19 e :=
  gap_iff check_e7117aa80d4e_19 e
example : tests check_e7117aa80d4e_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第九条（节选）　市、县（区）住房和城乡建设主管部门应当根据城市供水专项规划和用水需求，制定城市供水工程年度建设改造计划，
根据实际情况办理
-/
def check_5dca7e863091_9 : Rule := ⟨"市、县（区）住房和城乡建设主管部门", .circumstance, "根据城市供水专项规划和用水需求", "制定城市供水工程年度建设改造计划"⟩
theorem rule_5dca7e863091_9 (e : Evidence) :
    review check_5dca7e863091_9 e = .missing ↔ gap check_5dca7e863091_9 e :=
  gap_iff check_5dca7e863091_9 e
example : tests check_5dca7e863091_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十六条（节选）　城市建（构）筑物和设施应当按照城市景观照明规划和技术规范，设置节能型景观照明设施。
依明示要求办理
-/
def check_4cba56d63f79_16 : Rule := ⟨"城市建（构）筑物和设施", .instruction, "按照城市景观照明规划和技术规范", "设置节能型景观照明设施"⟩
theorem rule_4cba56d63f79_16 (e : Evidence) :
    review check_4cba56d63f79_16 e = .missing ↔ gap check_4cba56d63f79_16 e :=
  gap_iff check_4cba56d63f79_16 e
example : tests check_4cba56d63f79_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第二十三条（节选）　市、县（区）人民政府和功能园区管理机构及其有关部门，应当按照重点治理工作方案要求，建立健全执法协作和联动机制，
依明示要求办理
-/
def check_4f8c9b50beff_23 : Rule := ⟨"市、县（区）人民政府和功能园区管理机构及其有关部门，", .instruction, "按照重点治理工作方案要求", "建立健全执法协作和联动机制"⟩
theorem rule_4f8c9b50beff_23 (e : Evidence) :
    review check_4f8c9b50beff_23 e = .missing ↔ gap check_4f8c9b50beff_23 e :=
  gap_iff check_4f8c9b50beff_23 e
example : tests check_4f8c9b50beff_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第四条（节选）　村庄规划建设管理应当按照实施乡村振兴战略的总要求，遵循以人为本、因地制宜、县域统筹、生态优先的原则，
依明示要求办理
-/
def check_b75d8a82e50c_4 : Rule := ⟨"村庄规划建设管理", .instruction, "按照实施乡村振兴战略的总要求", "遵循以人为本、因地制宜、县域统筹、生态优先的原则"⟩
theorem rule_b75d8a82e50c_4 (e : Evidence) :
    review check_b75d8a82e50c_4 e = .missing ↔ gap check_b75d8a82e50c_4 e :=
  gap_iff check_b75d8a82e50c_4 e
example : tests check_b75d8a82e50c_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第七条（节选）　市、县（区）人民政府及其国土资源规划、市政市容、环境保护、林业绿化、物价、质量技术监督等部门应当按照职责分工，协同水主管部门做好水资源管理工作。
依明示要求办理
-/
def check_d3f1b09438f5_7 : Rule := ⟨"市、县（区）人民政府及其国土资源规划、市政市容、环境保护、林业绿化、物价、质量技术监督等部门", .instruction, "按照职责分工", "协同水主管部门做好水资源管理工作"⟩
theorem rule_d3f1b09438f5_7 (e : Evidence) :
    review check_d3f1b09438f5_7 e = .missing ↔ gap check_d3f1b09438f5_7 e :=
  gap_iff check_d3f1b09438f5_7 e
example : tests check_d3f1b09438f5_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当根据海绵城市专项规划，制定海绵城市实施方案，
依明示要求办理
-/
def check_f4b7430b8971_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", .instruction, "根据海绵城市专项规划", "制定海绵城市实施方案"⟩
theorem rule_f4b7430b8971_9 (e : Evidence) :
    review check_f4b7430b8971_9 e = .missing ↔ gap check_f4b7430b8971_9 e :=
  gap_iff check_f4b7430b8971_9 e
example : tests check_f4b7430b8971_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
