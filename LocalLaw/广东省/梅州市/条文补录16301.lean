import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十一条（节选）　在传承和弘扬良好家风方面，自觉遵守下列规定:（一）孝老爱亲，家庭成员之间互相尊重，互相关爱，互相包容；（二）夫妻和睦，平等相待，自觉履行家庭义务；
按引导语核对前两项的归属
-/
def check_33f646c2e048_21 : Rule :=
  ⟨"在传承和弘扬良好家风方面，自觉遵守下列规定", .member, "孝老爱亲，家庭成员之间互相尊重，互相关爱，互相包容", "夫妻和睦，平等相待，自觉履行家庭义务"⟩
theorem rule_33f646c2e048_21 (e : Evidence) (i : Position) :
    review check_33f646c2e048_21 e i = .listed ↔
    e.applies check_33f646c2e048_21 i (words check_33f646c2e048_21 i) = .yes ∧
    e.fact check_33f646c2e048_21 i (words check_33f646c2e048_21 i) = .yes :=
  positive_iff check_33f646c2e048_21 e i
example : tests check_33f646c2e048_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十九条（节选）　本市各级人民政府及其有关部门和相关单位，应当逐步建设、完善、维护和管理下列公共设施：（一）完善公共停车场、公共停车设施建设，提高已有车位利用率，通过多元化方式解决停车难；合理配置充电设施；（二）十字路口、车流量较大等复杂路段，合理设置交通信号灯以及相应的交通设施并正常运行；
按引导语核对前两项的归属
-/
def check_33f646c2e048_29 : Rule :=
  ⟨"本市各级人民政府及其有关部门和相关单位，应当逐步建设、完善、维护和管理下列公共设施", .member, "完善公共停车场、公共停车设施建设，提高已有车位利用率，通过多元化方式解决停车难；合理配置充电设施", "十字路口、车流量较大等复杂路段，合理设置交通信号灯以及相应的交通设施并正常运行"⟩
theorem rule_33f646c2e048_29 (e : Evidence) (i : Position) :
    review check_33f646c2e048_29 e i = .listed ↔
    e.applies check_33f646c2e048_29 i (words check_33f646c2e048_29 i) = .yes ∧
    e.fact check_33f646c2e048_29 i (words check_33f646c2e048_29 i) = .yes :=
  positive_iff check_33f646c2e048_29 e i
example : tests check_33f646c2e048_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十六条（节选）　市、县（市、区）有关部门应当密切关注本行业暴雨灾害风险，按照法定职责适时发布、变更、解除本行业相关预警，同时报送本级人民政府：（一）暴雨预警由气象主管机构发布；（二）洪水预警由水文机构发布；
按引导语核对前两项的归属
-/
def check_4ea2c4fcaf04_16 : Rule :=
  ⟨"市、县（市、区）有关部门应当密切关注本行业暴雨灾害风险，按照法定职责适时发布、变更、解除本行业相关预警，同时报送本级人民政府", .member, "暴雨预警由气象主管机构发布", "洪水预警由水文机构发布"⟩
theorem rule_4ea2c4fcaf04_16 (e : Evidence) (i : Position) :
    review check_4ea2c4fcaf04_16 e i = .listed ↔
    e.applies check_4ea2c4fcaf04_16 i (words check_4ea2c4fcaf04_16 i) = .yes ∧
    e.fact check_4ea2c4fcaf04_16 i (words check_4ea2c4fcaf04_16 i) = .yes :=
  positive_iff check_4ea2c4fcaf04_16 e i
example : tests check_4ea2c4fcaf04_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第十五条（节选）　建设项目优先考虑自然排水，按照下列要求建设海绵城市：（一）建筑与小区建设因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和滞蓄能力，控制外排雨水的峰值流量，鼓励小区建设蓄水池或者人工湖。（二）道路与广场建设注重增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用。
按引导语核对前两项的归属
-/
def check_28e0f18d3994_15 : Rule :=
  ⟨"建设项目优先考虑自然排水，按照下列要求建设海绵城市", .member, "建筑与小区建设因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和滞蓄能力，控制外排雨水的峰值流量，鼓励小区建设蓄水池或者人工湖", "道路与广场建设注重增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用"⟩
theorem rule_28e0f18d3994_15 (e : Evidence) (i : Position) :
    review check_28e0f18d3994_15 e i = .listed ↔
    e.applies check_28e0f18d3994_15 i (words check_28e0f18d3994_15 i) = .yes ∧
    e.fact check_28e0f18d3994_15 i (words check_28e0f18d3994_15 i) = .yes :=
  positive_iff check_28e0f18d3994_15 e i
example : tests check_28e0f18d3994_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
