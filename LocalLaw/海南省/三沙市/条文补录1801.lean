import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《三沙市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019367960d5c4c5a
原文节选
第二十五条（节选）　市、区人民政府应当根据港口的实际情况，研究制定以使用清洁能源为主的港口岸电、船舶受电等设施建设和改造计划，
根据实际情况办理
-/
def check_461eca087b79_25 : Rule := ⟨"市、区人民政府", .circumstance, "根据港口的实际情况", "研究制定以使用清洁能源为主的港口岸电、船舶受电等设施建设和改造计划"⟩
theorem rule_461eca087b79_25 (e : Evidence) :
    review check_461eca087b79_25 e = .missing ↔ gap check_461eca087b79_25 e :=
  gap_iff check_461eca087b79_25 e
example : tests check_461eca087b79_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第十四条（节选）　市人民政府水行政主管部门应当根据各用水单位的用水需求，确定用水单位的年度用水上限。
根据实际情况办理
-/
def check_625b6affa2c4_14 : Rule := ⟨"市人民政府水行政主管部门", .circumstance, "根据各用水单位的用水需求", "确定用水单位的年度用水上限"⟩
theorem rule_625b6affa2c4_14 (e : Evidence) :
    review check_625b6affa2c4_14 e = .missing ↔ gap check_625b6affa2c4_14 e :=
  gap_iff check_625b6affa2c4_14 e
example : tests check_625b6affa2c4_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第八条（节选）　政府采购应当按照规定，优先采购可循环利用的产品。
依明示要求办理
-/
def check_1ce80707bce2_8 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用的产品"⟩
theorem rule_1ce80707bce2_8 (e : Evidence) :
    review check_1ce80707bce2_8 e = .missing ↔ gap check_1ce80707bce2_8 e :=
  gap_iff check_1ce80707bce2_8 e
example : tests check_1ce80707bce2_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
