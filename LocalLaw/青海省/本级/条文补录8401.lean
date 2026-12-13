import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十五条（节选）　各级人民政府安全生产监督管理部门的矿山安全监督机构具体负责监督矿山安全法律、法规及行政规章的实施。
机构职责及分工核对
-/
def check_92ee84967417_25 : Rule :=
  ⟨"各级人民政府安全生产监督管理部门的矿山安全监督机构", .specific, none, "监督矿山安全法律、法规及行政规章的实施"⟩
theorem rule_92ee84967417_25 (e : Evidence) :
    review check_92ee84967417_25 e = .responsible ↔ withinRemit check_92ee84967417_25 e :=
  responsible_iff check_92ee84967417_25 e
example : tests check_92ee84967417_25 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .mismatch, .mismatch, .responsible, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
