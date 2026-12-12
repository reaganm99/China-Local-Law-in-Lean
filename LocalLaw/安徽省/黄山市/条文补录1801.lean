import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第十三条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_22728c35aecf_13 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_22728c35aecf_13 (e : Evidence) :
    review check_22728c35aecf_13 e = .missing ↔ gap check_22728c35aecf_13 e :=
  gap_iff check_22728c35aecf_13 e
example : tests check_22728c35aecf_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第十六条（节选）　公务活动用餐应当按照节约的要求，推行简餐和标准化饮食，
依明示要求办理
-/
def check_68630ddc37b0_16 : Rule := ⟨"公务活动用餐", .instruction, "按照节约的要求", "推行简餐和标准化饮食"⟩
theorem rule_68630ddc37b0_16 (e : Evidence) :
    review check_68630ddc37b0_16 e = .missing ↔ gap check_68630ddc37b0_16 e :=
  gap_iff check_68630ddc37b0_16 e
example : tests check_68630ddc37b0_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄山市民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f520884df7129
原文节选
第十四条（节选）　市、县（区）文化和旅游部门应当按照民宿等级评定标准，组织开展民宿等级评定，
依明示要求办理
-/
def check_2b9aee0fd7bf_14 : Rule := ⟨"市、县（区）文化和旅游部门", .instruction, "按照民宿等级评定标准", "组织开展民宿等级评定"⟩
theorem rule_2b9aee0fd7bf_14 (e : Evidence) :
    review check_2b9aee0fd7bf_14 e = .missing ↔ gap check_2b9aee0fd7bf_14 e :=
  gap_iff check_2b9aee0fd7bf_14 e
example : tests check_2b9aee0fd7bf_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
