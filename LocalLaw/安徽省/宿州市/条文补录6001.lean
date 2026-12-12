import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十一条（节选）　网络直播平台应当采用技术措施和其他必要措施加强美食类网络直播活动的内容管理，不得为浪费食品的网络直播活动提供服务。
同案履行及禁止核对
-/
def check_a359bb679691_21 : Rule :=
  ⟨"网络直播平台应当", "采用技术措施和其他必要措施加强美食类网络直播活动的内容管理", "不得", "为浪费食品的网络直播活动提供服务", .mustNot⟩
theorem rule_a359bb679691_21 (e : Evidence) :
    review check_a359bb679691_21 e = .met ↔ complete check_a359bb679691_21 e :=
  met_iff check_a359bb679691_21 e
example : tests check_a359bb679691_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十条（节选）　空调外机的冷却水应当引入室内或者下水道，不得随意排放。
同案履行及禁止核对
-/
def check_14f988fc7124_10 : Rule :=
  ⟨"空调外机的冷却水应当", "引入室内或者下水道", "不得", "随意排放", .mustNot⟩
theorem rule_14f988fc7124_10 (e : Evidence) :
    review check_14f988fc7124_10 e = .met ↔ complete check_14f988fc7124_10 e :=
  met_iff check_14f988fc7124_10 e
example : tests check_14f988fc7124_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十一条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_14f988fc7124_21 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_14f988fc7124_21 (e : Evidence) :
    review check_14f988fc7124_21 e = .met ↔ complete check_14f988fc7124_21 e :=
  met_iff check_14f988fc7124_21 e
example : tests check_14f988fc7124_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十九条（节选）　集中式饮用水水源地应当设立明显标志，标明水源地规划范围。
并列行动分别核对
-/
def check_3287b0b949c7_19 : Rule :=
  ⟨"集中式饮用水水源地应当", "设立明显标志", "", "标明水源地规划范围", .must⟩
theorem rule_3287b0b949c7_19 (e : Evidence) :
    review check_3287b0b949c7_19 e = .met ↔ complete check_3287b0b949c7_19 e :=
  met_iff check_3287b0b949c7_19 e
example : tests check_3287b0b949c7_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
