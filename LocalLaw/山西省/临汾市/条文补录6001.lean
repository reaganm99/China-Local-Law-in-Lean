import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，推动本行政区域社会主义精神文明建设。
并列行动分别核对
-/
def check_832ca0ef4d41_7 : Rule :=
  ⟨"地方立法应当", "倡导和弘扬社会主义核心价值观", "", "推动本行政区域社会主义精神文明建设", .must⟩
theorem rule_832ca0ef4d41_7 (e : Evidence) :
    review check_832ca0ef4d41_7 e = .met ↔ complete check_832ca0ef4d41_7 e :=
  met_iff check_832ca0ef4d41_7 e
example : tests check_832ca0ef4d41_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第十五条（节选）　建筑垃圾运输应当遵循公平竞争原则，实行市场化、专业化运行机制。
并列行动分别核对
-/
def check_c74753939a5b_15 : Rule :=
  ⟨"建筑垃圾运输应当", "遵循公平竞争原则", "", "实行市场化、专业化运行机制", .must⟩
theorem rule_c74753939a5b_15 (e : Evidence) :
    review check_c74753939a5b_15 e = .met ↔ complete check_c74753939a5b_15 e :=
  met_iff check_c74753939a5b_15 e
example : tests check_c74753939a5b_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第十九条（节选）　各级文化馆（站）、图书馆、博物馆、美术馆、体育场馆等公共文化体育机构，应当有计划地展示非物质文化遗产，并向社会免费开放。
同案两步履行核对
-/
def check_b15b918371c3_19 : Rule :=
  ⟨"各级文化馆（站）、图书馆、博物馆、美术馆、体育场馆等公共文化体育机构，应当", "有计划地展示非物质文化遗产", "并", "向社会免费开放", .must⟩
theorem rule_b15b918371c3_19 (e : Evidence) :
    review check_b15b918371c3_19 e = .met ↔ complete check_b15b918371c3_19 e :=
  met_iff check_b15b918371c3_19 e
example : tests check_b15b918371c3_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
