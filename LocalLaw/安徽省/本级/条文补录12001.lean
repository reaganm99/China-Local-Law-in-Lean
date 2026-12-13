import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十六条（节选）　乡镇人民代表大会设立代表资格审查委员会，其成员由主席团在乡镇人民代表大会代表中提名，经代表大会会议通过。
委员会的设立记录
-/
def check_c2c6ff74b783_16 : Rule :=
  ⟨"乡镇人民代表大会", "代表资格审查委员会", .committee, false⟩
theorem rule_c2c6ff74b783_16 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_c2c6ff74b783_16 e ↔ e.authority "乡镇人民代表大会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_c2c6ff74b783_16, recorded, h]
example : tests check_c2c6ff74b783_16 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第七条（节选）　县级以上人民政府设立见义勇为奖励和保障专项资金，并将其纳入本级财政预算，予以足额保障。
基金或专项资金的设立记录
-/
def check_24a5bc6495e9_7 : Rule :=
  ⟨"县级以上人民政府", "见义勇为奖励和保障专项资金", .fund, false⟩
theorem rule_24a5bc6495e9_7 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_24a5bc6495e9_7 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "见义勇为奖励和保障专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_24a5bc6495e9_7, recorded, h]
example : tests check_24a5bc6495e9_7 =
    [true, false, false, false, true, false, true, true, false] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五条（节选）　县级以上人民政府设立食品安全委员会，负责分析食品安全形势，研究部署、统筹指导食品安全工作，提出食品安全监督管理的政策措施，督促落实食品安全监督管理责任。
委员会的设立记录
-/
def check_fc44524b33ec_5 : Rule :=
  ⟨"县级以上人民政府", "食品安全委员会", .committee, false⟩
theorem rule_fc44524b33ec_5 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_fc44524b33ec_5 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "食品安全委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_fc44524b33ec_5, recorded, h]
example : tests check_fc44524b33ec_5 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
