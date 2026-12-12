import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第六条（节选）　市、县市容和环境卫生管理部门应当根据国家和自治区的标准，编制市容和环境卫生专业规划，
依明示要求办理
-/
def check_049b5ff1637b_6 : Rule := ⟨"市、县市容和环境卫生管理部门", .instruction, "根据国家和自治区的标准", "编制市容和环境卫生专业规划"⟩
theorem rule_049b5ff1637b_6 (e : Evidence) :
    review check_049b5ff1637b_6 e = .missing ↔ gap check_049b5ff1637b_6 e :=
  gap_iff check_049b5ff1637b_6 e
example : tests check_049b5ff1637b_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十一条（节选）　沿城市重要景观街道、主干道路建筑物和其他设施，应当按照景观照明设施规划和有关技术规范，安装景观照明设施。
依明示要求办理
-/
def check_049b5ff1637b_21 : Rule := ⟨"沿城市重要景观街道、主干道路建筑物和其他设施，", .instruction, "按照景观照明设施规划和有关技术规范", "安装景观照明设施"⟩
theorem rule_049b5ff1637b_21 (e : Evidence) :
    review check_049b5ff1637b_21 e = .missing ↔ gap check_049b5ff1637b_21 e :=
  gap_iff check_049b5ff1637b_21 e
example : tests check_049b5ff1637b_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第七条（节选）　市、县人民政府应当按照饮用水水源保护区划分技术规范和水功能区划标准，建立饮用水水源保护区。
依明示要求办理
-/
def check_ee218804171f_7 : Rule := ⟨"市、县人民政府", .instruction, "按照饮用水水源保护区划分技术规范和水功能区划标准", "建立饮用水水源保护区"⟩
theorem rule_ee218804171f_7 (e : Evidence) :
    review check_ee218804171f_7 e = .missing ↔ gap check_ee218804171f_7 e :=
  gap_iff check_ee218804171f_7 e
example : tests check_ee218804171f_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
