import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十六条（节选）　农业生产者、农资经营者和有关部门应当按照国家和省、市有关规定，实施农药、化肥、农用薄膜等农业投入品废弃物集中回收、存贮、运输、处置，
依明示要求办理
-/
def check_82cd2ca53bbc_16 : Rule := ⟨"农业生产者、农资经营者和有关部门", .instruction, "按照国家和省、市有关规定", "实施农药、化肥、农用薄膜等农业投入品废弃物集中回收、存贮、运输、处置"⟩
theorem rule_82cd2ca53bbc_16 (e : Evidence) :
    review check_82cd2ca53bbc_16 e = .missing ↔ gap check_82cd2ca53bbc_16 e :=
  gap_iff check_82cd2ca53bbc_16 e
example : tests check_82cd2ca53bbc_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十四条（节选）　市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_f83da281729f_14 : Rule := ⟨"市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_f83da281729f_14 (e : Evidence) :
    review check_f83da281729f_14 e = .missing ↔ gap check_f83da281729f_14 e :=
  gap_iff check_f83da281729f_14 e
example : tests check_f83da281729f_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十四条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，在出让前，城乡规划主管部门应当依据控制性详细规划、城市设计、相关技术标准和规范，确定拟出让地块的规划条件，
依明示要求办理
-/
def check_f83da281729f_34 : Rule := ⟨"在城市、镇规划区内以出让方式提供国有土地使用权的，在出让前，城乡规划主管部门", .instruction, "依据控制性详细规划、城市设计、相关技术标准和规范", "确定拟出让地块的规划条件"⟩
theorem rule_f83da281729f_34 (e : Evidence) :
    review check_f83da281729f_34 e = .missing ↔ gap check_f83da281729f_34 e :=
  gap_iff check_f83da281729f_34 e
example : tests check_f83da281729f_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十五条（节选）　城市公厕建设、管理单位应当依照城市建设档案管理相关规定，管理城市公厕档案。
依明示要求办理
-/
def check_1f9db7944e8a_15 : Rule := ⟨"城市公厕建设、管理单位", .instruction, "依照城市建设档案管理相关规定", "管理城市公厕档案"⟩
theorem rule_1f9db7944e8a_15 (e : Evidence) :
    review check_1f9db7944e8a_15 e = .missing ↔ gap check_1f9db7944e8a_15 e :=
  gap_iff check_1f9db7944e8a_15 e
example : tests check_1f9db7944e8a_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十一条（节选）　河道水域岸线治理由市、县水行政主管部门负责组织实施，应当根据河道治理规划和治理需求，制定年度治理计划。
根据实际情况办理
-/
def check_b1c99735ff53_11 : Rule := ⟨"河道水域岸线治理由市、县水行政主管部门负责组织实施，", .circumstance, "根据河道治理规划和治理需求", "制定年度治理计划"⟩
theorem rule_b1c99735ff53_11 (e : Evidence) :
    review check_b1c99735ff53_11 e = .missing ↔ gap check_b1c99735ff53_11 e :=
  gap_iff check_b1c99735ff53_11 e
example : tests check_b1c99735ff53_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
