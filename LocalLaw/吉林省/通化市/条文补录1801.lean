import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第四条（节选）　地方立法应当依据法定的权限和程序，维护社会主义法制的统一和尊严。
依明示要求办理
-/
def check_1eeca84e8c15_4 : Rule := ⟨"地方立法", .instruction, "依据法定的权限和程序", "维护社会主义法制的统一和尊严"⟩
theorem rule_1eeca84e8c15_4 (e : Evidence) :
    review check_1eeca84e8c15_4 e = .missing ↔ gap check_1eeca84e8c15_4 e :=
  gap_iff check_1eeca84e8c15_4 e
example : tests check_1eeca84e8c15_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十七条（节选）　市、区人民政府、通化医药高新区管委会、吉林通化国际内陆港务区管委会应当按照国家、省有关规定，组织有关部门制定供热突发事件应急预案，
依明示要求办理
-/
def check_46eb281add11_37 : Rule := ⟨"市、区人民政府、通化医药高新区管委会、吉林通化国际内陆港务区管委会", .instruction, "按照国家、省有关规定", "组织有关部门制定供热突发事件应急预案"⟩
theorem rule_46eb281add11_37 (e : Evidence) :
    review check_46eb281add11_37 e = .missing ↔ gap check_46eb281add11_37 e :=
  gap_iff check_46eb281add11_37 e
example : tests check_46eb281add11_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第三十七条（节选）　市、县两级人民政府城市市容和环境卫生主管部门应当根据城市建设施工情况，制定建筑垃圾处置计划，
根据实际情况办理
-/
def check_9af5cc345bba_37 : Rule := ⟨"市、县两级人民政府城市市容和环境卫生主管部门", .circumstance, "根据城市建设施工情况", "制定建筑垃圾处置计划"⟩
theorem rule_9af5cc345bba_37 (e : Evidence) :
    review check_9af5cc345bba_37 e = .missing ↔ gap check_9af5cc345bba_37 e :=
  gap_iff check_9af5cc345bba_37 e
example : tests check_9af5cc345bba_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《通化市红色旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b
原文节选
第四条（节选）　市、县（市、区）、乡镇人民政府以及街道办事处应当结合实际，建立综合协调机制，
结合特定情况办理
-/
def check_910aefe264df_4 : Rule := ⟨"市、县（市、区）、乡镇人民政府以及街道办事处", .consider, "结合实际", "建立综合协调机制"⟩
theorem rule_910aefe264df_4 (e : Evidence) :
    review check_910aefe264df_4 e = .missing ↔ gap check_910aefe264df_4 e :=
  gap_iff check_910aefe264df_4 e
example : tests check_910aefe264df_4 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
