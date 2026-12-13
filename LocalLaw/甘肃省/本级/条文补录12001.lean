import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第十三条（节选）　省人民政府设立科技成果转化引导基金，主要用于新技术、新工艺、新材料、新产品等创新成果转化运用，支撑战略性新兴产业发展和优势传统产业升级改造。
基金或专项资金的设立记录
-/
def check_b231509666f4_13 : Rule :=
  ⟨"省人民政府", "科技成果转化引导基金", .fund, false⟩
theorem rule_b231509666f4_13 (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_b231509666f4_13 e ↔ e.authority "省人民政府" = .yes ∧ e.sameTarget "科技成果转化引导基金" = .yes ∧
      e.fundCreated = .yes := by
  simp [hasRecord, check_b231509666f4_13, recorded, h]
example : tests check_b231509666f4_13 =
    [true, false, false, false, true, false, true, true, false] := by rfl

end LocalLaw.Supplement
