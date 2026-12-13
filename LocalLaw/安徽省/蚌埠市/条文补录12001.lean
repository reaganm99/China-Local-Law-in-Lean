import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第五条（节选）　市、县人民政府设立城市管理委员会，负责城市管理工作的组织协调、监督检查和考核奖惩，确定权责不明和职能交叉事项的管理部门。
委员会的设立记录
-/
def check_06a49b6dc57f_5 : Rule :=
  ⟨"市、县人民政府", "城市管理委员会", .committee, false⟩
theorem rule_06a49b6dc57f_5 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_06a49b6dc57f_5 e ↔ e.authority "市、县人民政府" = .yes ∧ e.sameTarget "城市管理委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_06a49b6dc57f_5, recorded, h]
example : tests check_06a49b6dc57f_5 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
