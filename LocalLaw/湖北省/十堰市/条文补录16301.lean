import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第十六条（节选）　市政公用设施、道路、管线铺设、管网、管廊工程施工，除符合本条例第十四条的要求外，还应当采取下列措施：（一）实行分段开挖、分段回填。已回填后的沟槽，采取覆盖或者洒水、喷淋等措施；（二）道路路面破损的，采取防尘抑尘措施，及时修复。
按引导语核对前两项义务
-/
def check_9ac9a2dbc9d8_16 : Rule :=
  ⟨"市政公用设施、道路、管线铺设、管网、管廊工程施工，除符合本条例第十四条的要求外，还应当采取下列措施", .must, "实行分段开挖、分段回填。已回填后的沟槽，采取覆盖或者洒水、喷淋等措施", "道路路面破损的，采取防尘抑尘措施，及时修复"⟩
theorem rule_9ac9a2dbc9d8_16 (e : Evidence) (i : Position) :
    review check_9ac9a2dbc9d8_16 e i = .fulfilled ↔
    e.applies check_9ac9a2dbc9d8_16 i (words check_9ac9a2dbc9d8_16 i) = .yes ∧
    e.fact check_9ac9a2dbc9d8_16 i (words check_9ac9a2dbc9d8_16 i) = .yes :=
  positive_iff check_9ac9a2dbc9d8_16 e i
example : tests check_9ac9a2dbc9d8_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第十七条（节选）　工程拆除活动除符合本条例第十四条的要求外，还应当采取下列措施：（一）施工区域设置醒目警示标志，临近主要道路和生活区的一侧设置加厚密目防尘网（布）；（二）拆除施工中采取持续加压喷淋等措施；
按引导语核对前两项义务
-/
def check_9ac9a2dbc9d8_17 : Rule :=
  ⟨"工程拆除活动除符合本条例第十四条的要求外，还应当采取下列措施", .must, "施工区域设置醒目警示标志，临近主要道路和生活区的一侧设置加厚密目防尘网（布）", "拆除施工中采取持续加压喷淋等措施"⟩
theorem rule_9ac9a2dbc9d8_17 (e : Evidence) (i : Position) :
    review check_9ac9a2dbc9d8_17 e i = .fulfilled ↔
    e.applies check_9ac9a2dbc9d8_17 i (words check_9ac9a2dbc9d8_17 i) = .yes ∧
    e.fact check_9ac9a2dbc9d8_17 i (words check_9ac9a2dbc9d8_17 i) = .yes :=
  positive_iff check_9ac9a2dbc9d8_17 e i
example : tests check_9ac9a2dbc9d8_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十条（节选）　公民应当积极参与爱国卫生运动，爱护环境、讲究卫生，遵守下列行为规范：（一）勤洗手、勤打扫，打喷嚏或者咳嗽时遮掩口鼻，不随地吐痰、便溺；（二）提倡分餐制，合餐时使用公筷公勺；
按引导语核对前两项义务
-/
def check_5a029a726531_10 : Rule :=
  ⟨"公民应当积极参与爱国卫生运动，爱护环境、讲究卫生，遵守下列行为规范", .must, "勤洗手、勤打扫，打喷嚏或者咳嗽时遮掩口鼻，不随地吐痰、便溺", "提倡分餐制，合餐时使用公筷公勺"⟩
theorem rule_5a029a726531_10 (e : Evidence) (i : Position) :
    review check_5a029a726531_10 e i = .fulfilled ↔
    e.applies check_5a029a726531_10 i (words check_5a029a726531_10 i) = .yes ∧
    e.fact check_5a029a726531_10 i (words check_5a029a726531_10 i) = .yes :=
  positive_iff check_5a029a726531_10 e i
example : tests check_5a029a726531_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十一条（节选）　公民应当文明出行，遵守下列行为规范：（一）驾驶车辆通过斑马线礼让行人，积水路段减速慢行，不抢行逆行，不加塞插队，不拨打、接听手持电话、观看视频，不违规使用灯光、喇叭，不向车外抛洒物品，不在人行道、盲道上骑行；（二）有序停放车辆，不侵占人行道、盲道和他人车位；临时停靠路边的，不影响其他车辆和行人正常通行；
按引导语核对前两项义务
-/
def check_5a029a726531_11 : Rule :=
  ⟨"公民应当文明出行，遵守下列行为规范", .must, "驾驶车辆通过斑马线礼让行人，积水路段减速慢行，不抢行逆行，不加塞插队，不拨打、接听手持电话、观看视频，不违规使用灯光、喇叭，不向车外抛洒物品，不在人行道、盲道上骑行", "有序停放车辆，不侵占人行道、盲道和他人车位；临时停靠路边的，不影响其他车辆和行人正常通行"⟩
theorem rule_5a029a726531_11 (e : Evidence) (i : Position) :
    review check_5a029a726531_11 e i = .fulfilled ↔
    e.applies check_5a029a726531_11 i (words check_5a029a726531_11 i) = .yes ∧
    e.fact check_5a029a726531_11 i (words check_5a029a726531_11 i) = .yes :=
  positive_iff check_5a029a726531_11 e i
example : tests check_5a029a726531_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
