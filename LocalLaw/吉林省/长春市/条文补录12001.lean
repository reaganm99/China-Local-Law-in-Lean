import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第八条（节选）　市、区人民政府设立城市管理委员会，负责指导、协调、考核和监督城市管理工作，定期召开工作会议，研究解决城市管理中的重大问题，并依法对城市管理重要事项作出决定。
委员会的设立记录
-/
def check_0b4d06f02c98_8 : Rule :=
  ⟨"市、区人民政府", "城市管理委员会", .committee, false⟩
theorem rule_0b4d06f02c98_8 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_0b4d06f02c98_8 e ↔ e.authority "市、区人民政府" = .yes ∧ e.sameTarget "城市管理委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_0b4d06f02c98_8, recorded, h]
example : tests check_0b4d06f02c98_8 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
