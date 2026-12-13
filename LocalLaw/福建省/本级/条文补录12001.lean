import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第十四条（节选）　省人民政府设立创业投资引导基金，引导创业投资机构重点投资本省鼓励发展产业的中小企业。
基金或专项资金的设立记录
-/
def check_26a4d8af53d9_14 : Rule :=
  ⟨"省人民政府", "创业投资引导基金", .fund, false⟩
theorem rule_26a4d8af53d9_14 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_26a4d8af53d9_14 e ↔ e.authority "省人民政府" = .yes ∧ e.sameTarget "创业投资引导基金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_26a4d8af53d9_14, recorded, h]
example : tests check_26a4d8af53d9_14 =
    [true, false, false, false, true, false, true, true, false] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第四十一条（节选）　县级以上地方人民政府设立知识产权专项资金，用于提升高价值专利培育、专利转化运用、地理标志运用、计算机软件开发、海外维权等知识产权服务水平。
基金或专项资金的设立记录
-/
def check_1a181ee11d8c_41 : Rule :=
  ⟨"县级以上地方人民政府", "知识产权专项资金", .fund, false⟩
theorem rule_1a181ee11d8c_41 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_1a181ee11d8c_41 e ↔ e.authority "县级以上地方人民政府" = .yes ∧ e.sameTarget "知识产权专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_1a181ee11d8c_41, recorded, h]
example : tests check_1a181ee11d8c_41 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
