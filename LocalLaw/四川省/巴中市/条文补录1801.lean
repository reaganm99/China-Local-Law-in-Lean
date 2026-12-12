import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十九条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_a86a5b2b49ea_29 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_a86a5b2b49ea_29 (e : Evidence) :
    review check_a86a5b2b49ea_29 e = .missing ↔ gap check_a86a5b2b49ea_29 e :=
  gap_iff check_a86a5b2b49ea_29 e
example : tests check_a86a5b2b49ea_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十六条（节选）　畜禽养殖场、养殖小区应当根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水与雨水分流设施，
根据实际情况办理
-/
def check_fde7b61664bb_16 : Rule := ⟨"畜禽养殖场、养殖小区", .circumstance, "根据养殖规模和污染防治需要", "建设相应的畜禽粪便、污水与雨水分流设施"⟩
theorem rule_fde7b61664bb_16 (e : Evidence) :
    review check_fde7b61664bb_16 e = .missing ↔ gap check_fde7b61664bb_16 e :=
  gap_iff check_fde7b61664bb_16 e
example : tests check_fde7b61664bb_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十二条（节选）　市、县级人民政府公安机关交通管理部门应当根据城市道路条件和公共交通客流等实际情况，设置公交专用道，
根据实际情况办理
-/
def check_489506208185_12 : Rule := ⟨"市、县级人民政府公安机关交通管理部门", .circumstance, "根据城市道路条件和公共交通客流等实际情况", "设置公交专用道"⟩
theorem rule_489506208185_12 (e : Evidence) :
    review check_489506208185_12 e = .missing ↔ gap check_489506208185_12 e :=
  gap_iff check_489506208185_12 e
example : tests check_489506208185_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第十三条（节选）　市、县级人民政府应当根据经济社会可持续发展需要，规划建设城市饮用水备用水源，
根据实际情况办理
-/
def check_c5f5dd99b720_13 : Rule := ⟨"市、县级人民政府", .circumstance, "根据经济社会可持续发展需要", "规划建设城市饮用水备用水源"⟩
theorem rule_c5f5dd99b720_13 (e : Evidence) :
    review check_c5f5dd99b720_13 e = .missing ↔ gap check_c5f5dd99b720_13 e :=
  gap_iff check_c5f5dd99b720_13 e
example : tests check_c5f5dd99b720_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
