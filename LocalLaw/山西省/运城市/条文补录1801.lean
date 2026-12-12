import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第七条（节选）　农村中小学和幼儿园应当根据未成年人特点，组织开展农村环境卫生方面的教育和实践活动。
根据实际情况办理
-/
def check_d49ce57f65e5_7 : Rule := ⟨"农村中小学和幼儿园", .circumstance, "根据未成年人特点", "组织开展农村环境卫生方面的教育和实践活动"⟩
theorem rule_d49ce57f65e5_7 (e : Evidence) :
    review check_d49ce57f65e5_7 e = .missing ↔ gap check_d49ce57f65e5_7 e :=
  gap_iff check_d49ce57f65e5_7 e
example : tests check_d49ce57f65e5_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十一条（节选）　垃圾房、垃圾桶（箱）等生活垃圾收集容器应当按照分类要求，标明易识标记。
依明示要求办理
-/
def check_d49ce57f65e5_11 : Rule := ⟨"垃圾房、垃圾桶（箱）等生活垃圾收集容器", .instruction, "按照分类要求", "标明易识标记"⟩
theorem rule_d49ce57f65e5_11 (e : Evidence) :
    review check_d49ce57f65e5_11 e = .missing ↔ gap check_d49ce57f65e5_11 e :=
  gap_iff check_d49ce57f65e5_11 e
example : tests check_d49ce57f65e5_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第十一条（节选）　向大气排放含挥发性有机物废气的企业事业单位和其他生产经营者，应当按照国家有关规定，采取有效降低挥发性有机物浓度的技术和工艺，
依明示要求办理
-/
def check_d04c33921bfa_11 : Rule := ⟨"向大气排放含挥发性有机物废气的企业事业单位和其他生产经营者，", .instruction, "按照国家有关规定", "采取有效降低挥发性有机物浓度的技术和工艺"⟩
theorem rule_d04c33921bfa_11 (e : Evidence) :
    review check_d04c33921bfa_11 e = .missing ↔ gap check_d04c33921bfa_11 e :=
  gap_iff check_d04c33921bfa_11 e
example : tests check_d04c33921bfa_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
