import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第八条（节选）　在前山河流域内开展重大工程项目建设和产业项目投资时，应当根据需要征求珠海市相关部门意见，共同推进经济社会发展的全面绿色转型。
根据实际情况办理
-/
def check_07cf58786979_8 : Rule := ⟨"在前山河流域内开展重大工程项目建设和产业项目投资时，", .circumstance, "根据需要征求珠海市相关部门意见", "共同推进经济社会发展的全面绿色转型"⟩
theorem rule_07cf58786979_8 (e : Evidence) :
    review check_07cf58786979_8 e = .missing ↔ gap check_07cf58786979_8 e :=
  gap_iff check_07cf58786979_8 e
example : tests check_07cf58786979_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第二十七条（节选）　市、镇人民政府应当根据人口密度以及城市发展需要，完善生活垃圾分类投放、分类收集、分类转运、分类处理等公共环境卫生设施，
根据实际情况办理
-/
def check_1efbe0267573_27 : Rule := ⟨"市、镇人民政府", .circumstance, "根据人口密度以及城市发展需要", "完善生活垃圾分类投放、分类收集、分类转运、分类处理等公共环境卫生设施"⟩
theorem rule_1efbe0267573_27 (e : Evidence) :
    review check_1efbe0267573_27 e = .missing ↔ gap check_1efbe0267573_27 e :=
  gap_iff check_1efbe0267573_27 e
example : tests check_1efbe0267573_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第六条（节选）　各级河长、湖长应当依照有关规定，认真履行河湖整治与管理保护中涉及排水的相关职责。
依明示要求办理
-/
def check_90f6773ccffc_6 : Rule := ⟨"各级河长、湖长", .instruction, "依照有关规定", "认真履行河湖整治与管理保护中涉及排水的相关职责"⟩
theorem rule_90f6773ccffc_6 (e : Evidence) :
    review check_90f6773ccffc_6 e = .missing ↔ gap check_90f6773ccffc_6 e :=
  gap_iff check_90f6773ccffc_6 e
example : tests check_90f6773ccffc_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十四条（节选）　新建、改建、扩建的建设项目应当按照海绵城市建设和排水防涝相关要求，建设雨水源头减排设施，
依明示要求办理
-/
def check_90f6773ccffc_14 : Rule := ⟨"新建、改建、扩建的建设项目", .instruction, "按照海绵城市建设和排水防涝相关要求", "建设雨水源头减排设施"⟩
theorem rule_90f6773ccffc_14 (e : Evidence) :
    review check_90f6773ccffc_14 e = .missing ↔ gap check_90f6773ccffc_14 e :=
  gap_iff check_90f6773ccffc_14 e
example : tests check_90f6773ccffc_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
