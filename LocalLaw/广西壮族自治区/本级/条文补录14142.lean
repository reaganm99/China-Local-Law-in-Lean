import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第二十八条（节选）　城乡公共客运经营者及其从业人员应当按照规定线路行驶，
明示办理依据核对
-/
def check_641e3d33b94c_28 : Rule :=
  ⟨"城乡公共客运经营者及其从业人员应当", false, "按照规定", "线路行驶", .rules, false⟩
theorem rule_641e3d33b94c_28 (e : Evidence) :
    review check_641e3d33b94c_28 e = .met ↔ observed check_641e3d33b94c_28 e :=
  met_iff check_641e3d33b94c_28 e
example : tests check_641e3d33b94c_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十六条（节选）　爱卫会应当按照规定权限加强对卫生城市、卫生县城、卫生乡镇、卫生村和卫生先进单位的日常监督管理，
明示办理依据核对
-/
def check_ffdad61ffdf1_56 : Rule :=
  ⟨"爱卫会应当", false, "按照规定权限", "加强对卫生城市、卫生县城、卫生乡镇、卫生村和卫生先进单位的日常监督管理", .power, false⟩
theorem rule_ffdad61ffdf1_56 (e : Evidence) :
    review check_ffdad61ffdf1_56 e = .met ↔ observed check_ffdad61ffdf1_56 e :=
  met_iff check_ffdad61ffdf1_56 e
example : tests check_ffdad61ffdf1_56 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement
