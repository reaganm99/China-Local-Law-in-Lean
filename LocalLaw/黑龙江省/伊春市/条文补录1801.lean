import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第四条（节选）　市、县（市）人民政府其他有关主管部门应当按照各自工作职责，制定专项规划，
依明示要求办理
-/
def check_e661935c6fa3_4 : Rule := ⟨"市、县（市）人民政府其他有关主管部门", .instruction, "按照各自工作职责", "制定专项规划"⟩
theorem rule_e661935c6fa3_4 (e : Evidence) :
    review check_e661935c6fa3_4 e = .missing ↔ gap check_e661935c6fa3_4 e :=
  gap_iff check_e661935c6fa3_4 e
example : tests check_e661935c6fa3_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十二条（节选）　市、县（市）、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_e661935c6fa3_12 : Rule := ⟨"市、县（市）、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_e661935c6fa3_12 (e : Evidence) :
    review check_e661935c6fa3_12 e = .missing ↔ gap check_e661935c6fa3_12 e :=
  gap_iff check_e661935c6fa3_12 e
example : tests check_e661935c6fa3_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十一条（节选）　市、县（市）区人民政府及相关部门应当根据文明行为促进工作需要，加强市政、交通、文体、治安、环卫、公益广告等公共设施的规划、建设和管理。
根据实际情况办理
-/
def check_4fdea2e1b9e2_21 : Rule := ⟨"市、县（市）区人民政府及相关部门", .circumstance, "根据文明行为促进工作需要", "加强市政、交通、文体、治安、环卫、公益广告等公共设施的规划、建设和管理"⟩
theorem rule_4fdea2e1b9e2_21 (e : Evidence) :
    review check_4fdea2e1b9e2_21 e = .missing ↔ gap check_4fdea2e1b9e2_21 e :=
  gap_iff check_4fdea2e1b9e2_21 e
example : tests check_4fdea2e1b9e2_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
