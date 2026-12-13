import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第七条（节选）　市人民政府设立开发区管理委员会，负责管理开发区事务。
委员会的设立记录
-/
def check_da0d7566ae59_7 : Rule :=
  ⟨"市人民政府", "开发区管理委员会", .committee, false⟩
theorem rule_da0d7566ae59_7 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_da0d7566ae59_7 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "开发区管理委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_da0d7566ae59_7, recorded, h]
example : tests check_da0d7566ae59_7 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第八条（节选）　市人民政府设立城市轨道交通建设发展专项资金，专项用于城市轨道交通建设和运营。
基金或专项资金的设立记录
-/
def check_809b243de5be_8 : Rule :=
  ⟨"市人民政府", "城市轨道交通建设发展专项资金", .fund, false⟩
theorem rule_809b243de5be_8 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_809b243de5be_8 e ↔ e.authority "市人民政府" = .yes ∧ e.sameTarget "城市轨道交通建设发展专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_809b243de5be_8, recorded, h]
example : tests check_809b243de5be_8 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
