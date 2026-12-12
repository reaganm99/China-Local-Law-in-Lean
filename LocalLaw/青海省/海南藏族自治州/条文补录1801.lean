import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第二十四条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_ce90999cf0a1_24 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_ce90999cf0a1_24 (e : Evidence) :
    review check_ce90999cf0a1_24 e = .missing ↔ gap check_ce90999cf0a1_24 e :=
  gap_iff check_ce90999cf0a1_24 e
example : tests check_ce90999cf0a1_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第三十六条（节选）　有关机关、组织应当根据专门委员会的要求，派人说明情况。
依明示要求办理
-/
def check_ce90999cf0a1_36 : Rule := ⟨"有关机关、组织", .instruction, "根据专门委员会的要求", "派人说明情况"⟩
theorem rule_ce90999cf0a1_36 (e : Evidence) :
    review check_ce90999cf0a1_36 e = .missing ↔ gap check_ce90999cf0a1_36 e :=
  gap_iff check_ce90999cf0a1_36 e
example : tests check_ce90999cf0a1_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十二条（节选）　自治州、县人民政府能源主管部门及科技、工业商务和信息化等部门应当结合发展需求和产业技术水平，推动太阳能、风能、水能、地热能、生物质能、绿氢等清洁能源产业关键技术、关键装备等的科技创新和示范应用，
结合特定情况办理
-/
def check_aa407425dced_22 : Rule := ⟨"自治州、县人民政府能源主管部门及科技、工业商务和信息化等部门", .consider, "结合发展需求和产业技术水平", "推动太阳能、风能、水能、地热能、生物质能、绿氢等清洁能源产业关键技术、关键装备等的科技创新和示范应用"⟩
theorem rule_aa407425dced_22 (e : Evidence) :
    review check_aa407425dced_22 e = .missing ↔ gap check_aa407425dced_22 e :=
  gap_iff check_aa407425dced_22 e
example : tests check_aa407425dced_22 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第七条（节选）　自治州、县人民政府应当按照属地管理原则和管辖权限，确定库区安全责任人，
依明示要求办理
-/
def check_cc3f7da3c0f6_7 : Rule := ⟨"自治州、县人民政府", .instruction, "按照属地管理原则和管辖权限", "确定库区安全责任人"⟩
theorem rule_cc3f7da3c0f6_7 (e : Evidence) :
    review check_cc3f7da3c0f6_7 e = .missing ↔ gap check_cc3f7da3c0f6_7 e :=
  gap_iff check_cc3f7da3c0f6_7 e
example : tests check_cc3f7da3c0f6_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
