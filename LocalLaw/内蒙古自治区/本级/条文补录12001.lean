import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第二十四条（节选）　自治区人民政府设立支持农牧业机械化科研开发专项资金，引导农牧业机械化科研机构和生产企业研究开发先进适用农机具和关键性农牧业机械技术。
基金或专项资金的设立记录
-/
def check_f030eb92fbd2_24 : Rule :=
  ⟨"自治区人民政府", "支持农牧业机械化科研开发专项资金", .fund, false⟩
theorem rule_f030eb92fbd2_24 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_f030eb92fbd2_24 e ↔ e.authority "自治区人民政府" = .yes ∧ e.sameTarget "支持农牧业机械化科研开发专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_f030eb92fbd2_24, recorded, h]
example : tests check_f030eb92fbd2_24 =
    [true, false, false, false, true, false, true, true, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第二十五条（节选）　常务委员会设立代表资格审查委员会。
委员会的设立记录
-/
def check_af4a7468d5b3_25 : Rule :=
  ⟨"常务委员会", "代表资格审查委员会", .committee, false⟩
theorem rule_af4a7468d5b3_25 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_af4a7468d5b3_25 e ↔ e.authority "常务委员会" = .yes ∧ e.sameTarget "代表资格审查委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_af4a7468d5b3_25, recorded, h]
example : tests check_af4a7468d5b3_25 =
    [true, false, false, false, true, true, false, true, false] := by rfl

/- 《内蒙古自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1997b972e33
原文节选
第五条（节选）　自治区人民政府设立爱国卫生运动委员会，负责统筹推进全区爱国卫生工作，推动实施健康内蒙古行动，协调解决相关重大事项。
委员会的设立记录
-/
def check_4cac192cc90b_5 : Rule :=
  ⟨"自治区人民政府", "爱国卫生运动委员会", .committee, false⟩
theorem rule_4cac192cc90b_5 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_4cac192cc90b_5 e ↔ e.authority "自治区人民政府" = .yes ∧ e.sameTarget "爱国卫生运动委员会" = .yes ∧
      e.committeeCreated = .yes := by
  simp [hasRecord, check_4cac192cc90b_5, recorded, h]
example : tests check_4cac192cc90b_5 =
    [true, false, false, false, true, true, false, true, false] := by rfl

end LocalLaw.Supplement
