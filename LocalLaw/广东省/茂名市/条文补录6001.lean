import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十九条（节选）　餐厨垃圾产生、收集、运输、处理单位应当建立台账，逐步实行电子联单信息化管理。
并列行动分别核对
-/
def check_c7d9b1925f80_19 : Rule :=
  ⟨"餐厨垃圾产生、收集、运输、处理单位应当", "建立台账", "", "逐步实行电子联单信息化管理", .must⟩
theorem rule_c7d9b1925f80_19 (e : Evidence) :
    review check_c7d9b1925f80_19 e = .met ↔ complete check_c7d9b1925f80_19 e :=
  met_iff check_c7d9b1925f80_19 e
example : tests check_c7d9b1925f80_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第十四条（节选）　对不符合生态公园专项规划和建设方案的建筑物、构筑物和其他设施，茂南区人民政府应当依法实施改造、迁出或者拆除，并依法予以补偿。
同案两步履行核对
-/
def check_1bec510dfbeb_14 : Rule :=
  ⟨"对不符合生态公园专项规划和建设方案的建筑物、构筑物和其他设施，茂南区人民政府应当", "依法实施改造、迁出或者拆除", "并", "依法予以补偿", .must⟩
theorem rule_1bec510dfbeb_14 (e : Evidence) :
    review check_1bec510dfbeb_14 e = .met ↔ complete check_1bec510dfbeb_14 e :=
  met_iff check_1bec510dfbeb_14 e
example : tests check_1bec510dfbeb_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
