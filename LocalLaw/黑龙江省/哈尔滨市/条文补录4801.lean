import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第三十三条（节选）　（五）对在历史文化名城保护工作中做出突出贡献的单位和个人给予奖励；
奖励适用对象核对
-/
def check_826390397154_33 : Rule :=
  ⟨"（五）对", "在历史文化名城保护工作中做出突出贡献的", true, true, "给予", .reward⟩
theorem rule_826390397154_33 (e : Evidence) :
    review check_826390397154_33 e = .reward ↔ ready check_826390397154_33 e :=
  ready_iff check_826390397154_33 e
example : tests check_826390397154_33 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第十条（节选）　市、区、县（市）、镇（乡）人民政府对在城乡容貌和环境卫生工作中成绩显著的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_3dc8d3147aba_10 : Rule :=
  ⟨"市、区、县（市）、镇（乡）人民政府对", "在城乡容貌和环境卫生工作中成绩显著的", true, true, "，应当给予", .reward⟩
theorem rule_3dc8d3147aba_10 (e : Evidence) :
    review check_3dc8d3147aba_10 e = .reward ↔ ready check_3dc8d3147aba_10 e :=
  ready_iff check_3dc8d3147aba_10 e
example : tests check_3dc8d3147aba_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
原文节选
第八条（节选）　对在技术市场发展中做出突出贡献的单位和个人，由各级人民政府及科学技术行政部门给予表彰。
表彰适用对象核对
-/
def check_4bb0702fabce_8 : Rule :=
  ⟨"对", "在技术市场发展中做出突出贡献的", true, true, "，由各级人民政府及科学技术行政部门给予", .praise⟩
theorem rule_4bb0702fabce_8 (e : Evidence) :
    review check_4bb0702fabce_8 e = .praise ↔ ready check_4bb0702fabce_8 e :=
  ready_iff check_4bb0702fabce_8 e
example : tests check_4bb0702fabce_8 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第七条（节选）　市人民政府或者有关行政主管部门，应当对在水源保护工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_11efe21df3fe_7 : Rule :=
  ⟨"市人民政府或者有关行政主管部门，应当对", "在水源保护工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_11efe21df3fe_7 (e : Evidence) :
    review check_11efe21df3fe_7 e = .both ↔ ready check_11efe21df3fe_7 e :=
  ready_iff check_11efe21df3fe_7 e
example : tests check_11efe21df3fe_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
