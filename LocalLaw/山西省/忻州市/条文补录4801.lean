import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第九条（节选）　对保护代县历史文化名城做出突出贡献的单位和个人，代县人民政府或者有关行政主管部门应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_726f3aaf580b_9 : Rule :=
  ⟨"对", "保护代县历史文化名城做出突出贡献的", true, true, "，代县人民政府或者有关行政主管部门应当予以", .both⟩
theorem rule_726f3aaf580b_9 (e : Evidence) :
    review check_726f3aaf580b_9 e = .both ↔ ready check_726f3aaf580b_9 e :=
  ready_iff check_726f3aaf580b_9 e
example : tests check_726f3aaf580b_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第八条（节选）　对在佛光寺文化景观保护工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_77e73790b1e4_8 : Rule :=
  ⟨"对", "在佛光寺文化景观保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_77e73790b1e4_8 (e : Evidence) :
    review check_77e73790b1e4_8 e = .listed ↔ ready check_77e73790b1e4_8 e :=
  ready_iff check_77e73790b1e4_8 e
example : tests check_77e73790b1e4_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十条（节选）　县（市、区）人民政府对长城保护作出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b2f38f12b7e2_10 : Rule :=
  ⟨"县（市、区）人民政府对", "长城保护作出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_b2f38f12b7e2_10 (e : Evidence) :
    review check_b2f38f12b7e2_10 e = .both ↔ ready check_b2f38f12b7e2_10 e :=
  ready_iff check_b2f38f12b7e2_10 e
example : tests check_b2f38f12b7e2_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
