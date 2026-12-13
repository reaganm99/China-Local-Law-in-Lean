import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第三十六条（节选）　对符合国家相关政策的城市更新项目，按照规定享受相关行政事业性收费、政府性基金、税费减免以及财税扶持等优惠政策。
明列依据与办理记录核对
-/
def check_bf961083adc0_36 : Rule :=
  ⟨"对符合国家相关政策的城市更新项目，", .record, .rule, "按照规定", "享受相关行政事业性收费、政府性基金、税费减免以及财税扶持等优惠政策"⟩
theorem rule_bf961083adc0_36 (e : Evidence) :
    review check_bf961083adc0_36 e = .matched ↔ confirmed check_bf961083adc0_36 e :=
  matched_iff check_bf961083adc0_36 e
example : tests check_bf961083adc0_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十八条（节选）　对个人所有的革命遗址，市、县（市、区）人民政府可以根据保护需要，在自愿、平等协商基础上，
明列依据与可选行为核对
-/
def check_5db6512e4cd0_28 : Rule :=
  ⟨"对个人所有的革命遗址，市、县（市、区）人民政府", .option, .need, "根据保护需要", "在自愿、平等协商基础上"⟩
theorem rule_5db6512e4cd0_28 (e : Evidence) :
    review check_5db6512e4cd0_28 e = .matched ↔ confirmed check_5db6512e4cd0_28 e :=
  matched_iff check_5db6512e4cd0_28 e
example : tests check_5db6512e4cd0_28 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
