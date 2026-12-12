import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第二十九条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_6debdb6cee23_29 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_6debdb6cee23_29 (e : Evidence) :
    review check_6debdb6cee23_29 e = .missing ↔ gap check_6debdb6cee23_29 e :=
  gap_iff check_6debdb6cee23_29 e
example : tests check_6debdb6cee23_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第四十二条（节选）　市人民政府、南广河流域县级人民政府应当按照长江流域发展规划、国土空间规划的要求，改造升级传统产业，
依明示要求办理
-/
def check_3e0cae0666fa_42 : Rule := ⟨"市人民政府、南广河流域县级人民政府", .instruction, "按照长江流域发展规划、国土空间规划的要求", "改造升级传统产业"⟩
theorem rule_3e0cae0666fa_42 (e : Evidence) :
    review check_3e0cae0666fa_42 e = .missing ↔ gap check_3e0cae0666fa_42 e :=
  gap_iff check_3e0cae0666fa_42 e
example : tests check_3e0cae0666fa_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十条（节选）　地下管线行业主管部门应当根据地下管线综合规划和本行业发展规划，编制地下管线专业规划，
依明示要求办理
-/
def check_5791222809b9_10 : Rule := ⟨"地下管线行业主管部门", .instruction, "根据地下管线综合规划和本行业发展规划", "编制地下管线专业规划"⟩
theorem rule_5791222809b9_10 (e : Evidence) :
    review check_5791222809b9_10 e = .missing ↔ gap check_5791222809b9_10 e :=
  gap_iff check_5791222809b9_10 e
example : tests check_5791222809b9_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第六条（节选）　市级有关部门应当按照各自职责，配合翠屏山保护管理机构，
依明示要求办理
-/
def check_17c773133541_6 : Rule := ⟨"市级有关部门", .instruction, "按照各自职责", "配合翠屏山保护管理机构"⟩
theorem rule_17c773133541_6 (e : Evidence) :
    review check_17c773133541_6 e = .missing ↔ gap check_17c773133541_6 e :=
  gap_iff check_17c773133541_6 e
example : tests check_17c773133541_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
