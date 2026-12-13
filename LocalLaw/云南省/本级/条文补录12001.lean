import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第三十二条（节选）　县级以上人民政府设立学前教育发展专项资金，主要用于新建、改建、扩建公办学前教育机构、维修改造城镇公办学前教育机构、扶持普惠性民办学前教育机构、奖励补助省级示范学前教育机构、培养培训幼儿教师等。
基金或专项资金的设立记录
-/
def check_f8a63c1ff232_32 : Rule :=
  ⟨"县级以上人民政府", "学前教育发展专项资金", .fund, false⟩
theorem rule_f8a63c1ff232_32 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_f8a63c1ff232_32 e ↔ e.authority "县级以上人民政府" = .yes ∧ e.sameTarget "学前教育发展专项资金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_f8a63c1ff232_32, recorded, h]
example : tests check_f8a63c1ff232_32 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
