import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第二十条（节选）　省人民政府气象主管机构负责全省气候资源的综合调查、区划工作，
属地管辖及办理职责核对
-/
def check_39d6bb55eb58_20 : Rule :=
  ⟨"省人民政府气象主管机构", .ordinary, some "全省", "气候资源的综合调查、区划工作"⟩
theorem rule_39d6bb55eb58_20 (e : Evidence) :
    review check_39d6bb55eb58_20 e = .responsible ↔ withinRemit check_39d6bb55eb58_20 e :=
  responsible_iff check_39d6bb55eb58_20 e
example : tests check_39d6bb55eb58_20 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第三十九条（节选）　交通、水利等有关行政主管部门按照职责分工，负责对各自专业建设工程质量的监督管理；
机构职责及分工核对
-/
def check_71241f330ea1_39 : Rule :=
  ⟨"交通、水利等有关行政主管部门", .division, none, "对各自专业建设工程质量的监督管理"⟩
theorem rule_71241f330ea1_39 (e : Evidence) :
    review check_71241f330ea1_39 e = .responsible ↔ withinRemit check_71241f330ea1_39 e :=
  responsible_iff check_71241f330ea1_39 e
example : tests check_71241f330ea1_39 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
