import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第十条（节选）　市人民政府设立城市管理委员会，负责城市管理工作的组织领导、城市管理标准和执法联动协助机制制定、监督检查、考核奖惩，定期召开工作会议，统筹协调解决城市管理工作中的重大问题，并依法对城市管理重要事项作出决定。
委员会的设立记录
-/
def check_3bc1c66bd82d_10 : Rule :=
  ⟨"市人民政府", "城市管理委员会", .committee, false⟩
theorem rule_3bc1c66bd82d_10 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_3bc1c66bd82d_10 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "城市管理委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_3bc1c66bd82d_10, recorded, h]
example : tests check_3bc1c66bd82d_10 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
