import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十三条（节选）　我省渔船，必须根据有关规定，到船主居住地区渔港监督机构进行渔船登记，
明列依据与办理记录核对
-/
def check_4b4d8eff6f11_13 : Rule :=
  ⟨"我省渔船，", .duty, .rule, "根据有关规定", "到船主居住地区渔港监督机构进行渔船登记"⟩
theorem rule_4b4d8eff6f11_13 (e : Evidence) :
    review check_4b4d8eff6f11_13 e = .matched ↔ confirmed check_4b4d8eff6f11_13 e :=
  matched_iff check_4b4d8eff6f11_13 e
example : tests check_4b4d8eff6f11_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十一条（节选）　利用高速公路用地和设施的，应当按照国家有关规定给予相应的经济补偿，
明列依据与办理记录核对
-/
def check_8f1a263e830b_11 : Rule :=
  ⟨"利用高速公路用地和设施的，", .duty, .rule, "按照国家有关规定", "给予相应的经济补偿"⟩
theorem rule_8f1a263e830b_11 (e : Evidence) :
    review check_8f1a263e830b_11 e = .matched ↔ confirmed check_8f1a263e830b_11 e :=
  matched_iff check_8f1a263e830b_11 e
example : tests check_8f1a263e830b_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
