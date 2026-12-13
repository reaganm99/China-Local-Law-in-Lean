import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十八条（节选）　停车场经营者应当遵守下列规定：（一）在停车场出入口设置醒目的停车场标志，标明经营者信息、开放时间、停车泊位数量、收费标准和监督电话；（二）实行电子收费的停车场，同时提供现金收费服务，满足多元化支付需求；
按引导语核对前两项义务
-/
def check_878f8b2750ab_28 : Rule :=
  ⟨"停车场经营者应当遵守下列规定", .must, "在停车场出入口设置醒目的停车场标志，标明经营者信息、开放时间、停车泊位数量、收费标准和监督电话", "实行电子收费的停车场，同时提供现金收费服务，满足多元化支付需求"⟩
theorem rule_878f8b2750ab_28 (e : Evidence) (i : Position) :
    review check_878f8b2750ab_28 e i = .fulfilled ↔
    e.applies check_878f8b2750ab_28 i (words check_878f8b2750ab_28 i) = .yes ∧
    e.fact check_878f8b2750ab_28 i (words check_878f8b2750ab_28 i) = .yes :=
  positive_iff check_878f8b2750ab_28 e i
example : tests check_878f8b2750ab_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第二十九条（节选）　机动车停放者在停车场内应当遵守下列规定:（一）听从停车场工作人员引导；（二）缴纳停车服务费用；
按引导语核对前两项义务
-/
def check_878f8b2750ab_29 : Rule :=
  ⟨"机动车停放者在停车场内应当遵守下列规定", .must, "听从停车场工作人员引导", "缴纳停车服务费用"⟩
theorem rule_878f8b2750ab_29 (e : Evidence) (i : Position) :
    review check_878f8b2750ab_29 e i = .fulfilled ↔
    e.applies check_878f8b2750ab_29 i (words check_878f8b2750ab_29 i) = .yes ∧
    e.fact check_878f8b2750ab_29 i (words check_878f8b2750ab_29 i) = .yes :=
  positive_iff check_878f8b2750ab_29 e i
example : tests check_878f8b2750ab_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第十条（节选）　公民应当维护公共环境卫生，遵守以下规定：（一）不随地吐痰、便溺，不乱扔果皮、纸屑、烟头等废弃物；（二）爱护公共场所花草树木和绿化设施，不采摘花果、攀折树木、损坏绿地；
按引导语核对前两项义务
-/
def check_75bcef496782_10 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守以下规定", .must, "不随地吐痰、便溺，不乱扔果皮、纸屑、烟头等废弃物", "爱护公共场所花草树木和绿化设施，不采摘花果、攀折树木、损坏绿地"⟩
theorem rule_75bcef496782_10 (e : Evidence) (i : Position) :
    review check_75bcef496782_10 e i = .fulfilled ↔
    e.applies check_75bcef496782_10 i (words check_75bcef496782_10 i) = .yes ∧
    e.fact check_75bcef496782_10 i (words check_75bcef496782_10 i) = .yes :=
  positive_iff check_75bcef496782_10 e i
example : tests check_75bcef496782_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第十二条（节选）　公民应当文明出行，遵守以下规定：（一）乘坐公共交通工具先下后上，主动为老、幼、病、残、孕等有需要的乘客让座，不霸座，不得干扰、妨害驾驶；（二）摩托车、电动车骑乘人应当按照规定佩戴安全头盔；
按引导语核对前两项的归属
-/
def check_75bcef496782_12 : Rule :=
  ⟨"公民应当文明出行，遵守以下规定", .member, "乘坐公共交通工具先下后上，主动为老、幼、病、残、孕等有需要的乘客让座，不霸座，不得干扰、妨害驾驶", "摩托车、电动车骑乘人应当按照规定佩戴安全头盔"⟩
theorem rule_75bcef496782_12 (e : Evidence) (i : Position) :
    review check_75bcef496782_12 e i = .listed ↔
    e.applies check_75bcef496782_12 i (words check_75bcef496782_12 i) = .yes ∧
    e.fact check_75bcef496782_12 i (words check_75bcef496782_12 i) = .yes :=
  positive_iff check_75bcef496782_12 e i
example : tests check_75bcef496782_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第十四条（节选）　公民应当文明上网，遵守以下规定：（一）恪守网络道德，理性表达，有序参与；（二）不捏造或者歪曲事实、散布谣言，扰乱经济秩序和社会秩序；
按引导语核对前两项义务
-/
def check_75bcef496782_14 : Rule :=
  ⟨"公民应当文明上网，遵守以下规定", .must, "恪守网络道德，理性表达，有序参与", "不捏造或者歪曲事实、散布谣言，扰乱经济秩序和社会秩序"⟩
theorem rule_75bcef496782_14 (e : Evidence) (i : Position) :
    review check_75bcef496782_14 e i = .fulfilled ↔
    e.applies check_75bcef496782_14 i (words check_75bcef496782_14 i) = .yes ∧
    e.fact check_75bcef496782_14 i (words check_75bcef496782_14 i) = .yes :=
  positive_iff check_75bcef496782_14 e i
example : tests check_75bcef496782_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
