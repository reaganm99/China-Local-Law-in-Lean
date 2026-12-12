import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第十六条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_d5f91d80b5c7_16 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_d5f91d80b5c7_16 (e : Evidence) :
    review check_d5f91d80b5c7_16 e = .missing ↔ gap check_d5f91d80b5c7_16 e :=
  gap_iff check_d5f91d80b5c7_16 e
example : tests check_d5f91d80b5c7_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吕梁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940751a32b28d8
原文节选
第三十条（节选）　有关机关、组织应当根据分组会议的要求，派人介绍情况。
依明示要求办理
-/
def check_d5f91d80b5c7_30 : Rule := ⟨"有关机关、组织", .instruction, "根据分组会议的要求", "派人介绍情况"⟩
theorem rule_d5f91d80b5c7_30 (e : Evidence) :
    review check_d5f91d80b5c7_30 e = .missing ↔ gap check_d5f91d80b5c7_30 e :=
  gap_iff check_d5f91d80b5c7_30 e
example : tests check_d5f91d80b5c7_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十五条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_bc072e6bf9dd_35 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_bc072e6bf9dd_35 (e : Evidence) :
    review check_bc072e6bf9dd_35 e = .missing ↔ gap check_bc072e6bf9dd_35 e :=
  gap_iff check_bc072e6bf9dd_35 e
example : tests check_bc072e6bf9dd_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第八条（节选）　市、县（市、区）人民政府应当依据水土流失调查结果和上级水土保持重点区域划定情况，划定本级水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域，
根据实际情况办理
-/
def check_c433522ff25f_8 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "依据水土流失调查结果和上级水土保持重点区域划定情况", "划定本级水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域"⟩
theorem rule_c433522ff25f_8 (e : Evidence) :
    review check_c433522ff25f_8 e = .missing ↔ gap check_c433522ff25f_8 e :=
  gap_iff check_c433522ff25f_8 e
example : tests check_c433522ff25f_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十五条（节选）　开垦二十五度以下的坡耕地，应当按照水土保持规划，采取旱作梯田、蓄水保土耕作等措施，
依明示要求办理
-/
def check_c433522ff25f_25 : Rule := ⟨"开垦二十五度以下的坡耕地，", .instruction, "按照水土保持规划", "采取旱作梯田、蓄水保土耕作等措施"⟩
theorem rule_c433522ff25f_25 (e : Evidence) :
    review check_c433522ff25f_25 e = .missing ↔ gap check_c433522ff25f_25 e :=
  gap_iff check_c433522ff25f_25 e
example : tests check_c433522ff25f_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第三十一条（节选）　车站、医院、商场、展览馆、影剧院、体育场馆、公园等公共场所建设单位应当按照有关规定和标准，建设电动自行车停放点位、充电设施。
依明示要求办理
-/
def check_a5576143d476_31 : Rule := ⟨"车站、医院、商场、展览馆、影剧院、体育场馆、公园等公共场所建设单位", .instruction, "按照有关规定和标准", "建设电动自行车停放点位、充电设施"⟩
theorem rule_a5576143d476_31 (e : Evidence) :
    review check_a5576143d476_31 e = .missing ↔ gap check_a5576143d476_31 e :=
  gap_iff check_a5576143d476_31 e
example : tests check_a5576143d476_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第二十条（节选）　市、县（市、区）人民政府应当根据当地文化发展规划，统筹建设非物质文化遗产收藏、展示、研究和传承等公共文化设施。
依明示要求办理
-/
def check_ee9e0fdf7f8b_20 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据当地文化发展规划", "统筹建设非物质文化遗产收藏、展示、研究和传承等公共文化设施"⟩
theorem rule_ee9e0fdf7f8b_20 (e : Evidence) :
    review check_ee9e0fdf7f8b_20 e = .missing ↔ gap check_ee9e0fdf7f8b_20 e :=
  gap_iff check_ee9e0fdf7f8b_20 e
example : tests check_ee9e0fdf7f8b_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
