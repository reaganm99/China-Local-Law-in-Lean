import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第十九条（节选）　具体费用标准由市发改部门会同财政部门依法规定，并向社会公布。
会同分工核对
-/
def check_e400bf82e349_19 : Rule := ⟨"具体费用标准", "市发改部门", .assignment, .joint, "财政部门", "依法规定，并向社会公布"⟩
theorem rule_e400bf82e349_19 (e : Evidence) :
    review check_e400bf82e349_19 e = outcome .assignment (e check_e400bf82e349_19).performed ∧
      outcome .assignment (e check_e400bf82e349_19).performed ≠ .pending ↔
    corresponds check_e400bf82e349_19 e ∧ outcome .assignment (e check_e400bf82e349_19).performed ≠ .pending :=
  review_iff check_e400bf82e349_19 e
example : tests check_e400bf82e349_19 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第四十七条（节选）　禁养犬的名录、大中小型犬的分类、烈性犬的种类，以及养犬人在收容留检场所领回犬只承担的费用标准等，由市农业农村部门会同城市管理部门根据国家有关规定和本市实际确定，并向社会公布。
会同分工核对
-/
def check_e400bf82e349_47 : Rule := ⟨"禁养犬的名录、大中小型犬的分类、烈性犬的种类，以及养犬人在收容留检场所领回犬只承担的费用标准等，", "市农业农村部门", .assignment, .joint, "城市管理部门", "根据国家有关规定和本市实际确定，并向社会公布"⟩
theorem rule_e400bf82e349_47 (e : Evidence) :
    review check_e400bf82e349_47 e = outcome .assignment (e check_e400bf82e349_47).performed ∧
      outcome .assignment (e check_e400bf82e349_47).performed ≠ .pending ↔
    corresponds check_e400bf82e349_47 e ∧ outcome .assignment (e check_e400bf82e349_47).performed ≠ .pending :=
  review_iff check_e400bf82e349_47 e
example : tests check_e400bf82e349_47 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
