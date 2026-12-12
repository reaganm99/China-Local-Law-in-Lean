import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_e41234da860d_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_e41234da860d_11 (e : Evidence) :
    review check_e41234da860d_11 e = .missing ↔ gap check_e41234da860d_11 e :=
  gap_iff check_e41234da860d_11 e
example : tests check_e41234da860d_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第二十三条（节选）　排水主管部门应当按照排水与污水处理规划，组织建设城市污水集中处理设施及配套管网，
依明示要求办理
-/
def check_7cad9ed62e72_23 : Rule := ⟨"排水主管部门", .instruction, "按照排水与污水处理规划", "组织建设城市污水集中处理设施及配套管网"⟩
theorem rule_7cad9ed62e72_23 (e : Evidence) :
    review check_7cad9ed62e72_23 e = .missing ↔ gap check_7cad9ed62e72_23 e :=
  gap_iff check_7cad9ed62e72_23 e
example : tests check_7cad9ed62e72_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当根据经济社会发展情况，制定促进志愿服务事业发展的政策和措施，
根据实际情况办理
-/
def check_a05c95beddff_26 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据经济社会发展情况", "制定促进志愿服务事业发展的政策和措施"⟩
theorem rule_a05c95beddff_26 (e : Evidence) :
    review check_a05c95beddff_26 e = .missing ↔ gap check_a05c95beddff_26 e :=
  gap_iff check_a05c95beddff_26 e
example : tests check_a05c95beddff_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《阜阳市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65
原文节选
第八条（节选）　各级河（湖）长应当按照河（湖）长制的有关规定，分级分段组织领导本行政区域内饮用水水源保护以及相关工作。
依明示要求办理
-/
def check_52420e97313a_8 : Rule := ⟨"各级河（湖）长", .instruction, "按照河（湖）长制的有关规定", "分级分段组织领导本行政区域内饮用水水源保护以及相关工作"⟩
theorem rule_52420e97313a_8 (e : Evidence) :
    review check_52420e97313a_8 e = .missing ↔ gap check_52420e97313a_8 e :=
  gap_iff check_52420e97313a_8 e
example : tests check_52420e97313a_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
