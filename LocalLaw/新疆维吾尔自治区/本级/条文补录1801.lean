import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第七条（节选）　国家机关、人民团体、社会团体、企业事业单位、基层群众性自治组织以及其他社会组织等矛盾纠纷多元化解责任主体应当按照各自职责，加强法治宣传教育，
依明示要求办理
-/
def check_ddd6bba47abd_7 : Rule := ⟨"国家机关、人民团体、社会团体、企业事业单位、基层群众性自治组织以及其他社会组织等矛盾纠纷多元化解责任主体", .instruction, "按照各自职责", "加强法治宣传教育"⟩
theorem rule_ddd6bba47abd_7 (e : Evidence) :
    review check_ddd6bba47abd_7 e = .missing ↔ gap check_ddd6bba47abd_7 e :=
  gap_iff check_ddd6bba47abd_7 e
example : tests check_ddd6bba47abd_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第二十四条（节选）　高新技术企业应当按照国家、自治区有关规定，提取当年销售收入一定比例的资金用于研发活动。
依明示要求办理
-/
def check_a983a44f3999_24 : Rule := ⟨"高新技术企业", .instruction, "按照国家、自治区有关规定", "提取当年销售收入一定比例的资金用于研发活动"⟩
theorem rule_a983a44f3999_24 (e : Evidence) :
    review check_a983a44f3999_24 e = .missing ↔ gap check_a983a44f3999_24 e :=
  gap_iff check_a983a44f3999_24 e
example : tests check_a983a44f3999_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十条（节选）　开发区管委会应当根据开发区发展需要和实际情况，编制总体发展规划和土地利用总体规划，
根据实际情况办理
-/
def check_8dbf4e1cf7ea_20 : Rule := ⟨"开发区管委会", .circumstance, "根据开发区发展需要和实际情况", "编制总体发展规划和土地利用总体规划"⟩
theorem rule_8dbf4e1cf7ea_20 (e : Evidence) :
    review check_8dbf4e1cf7ea_20 e = .missing ↔ gap check_8dbf4e1cf7ea_20 e :=
  gap_iff check_8dbf4e1cf7ea_20 e
example : tests check_8dbf4e1cf7ea_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
