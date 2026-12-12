import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十条（节选）　园林绿化植物应当选择适宜本地气候生长的树种，并注重选择市树、市花。
同案两步履行核对
-/
def check_47ceeebc13d5_20 : Rule :=
  ⟨"园林绿化植物应当", "选择适宜本地气候生长的树种", "并", "注重选择市树、市花", .must⟩
theorem rule_47ceeebc13d5_20 (e : Evidence) :
    review check_47ceeebc13d5_20 e = .met ↔ complete check_47ceeebc13d5_20 e :=
  met_iff check_47ceeebc13d5_20 e
example : tests check_47ceeebc13d5_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
