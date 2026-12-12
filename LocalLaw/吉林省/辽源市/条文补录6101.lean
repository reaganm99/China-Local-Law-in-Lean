import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第十六条（节选）　生活垃圾分类投放管理责任人应当履行以下职责：（一）建立生活垃圾分类日常管理制度；（二）按照国家和省有关规定设置生活垃圾分类收集容器，并保持容器整洁、完好；
列举前两项分别核对
-/
def check_1b2583f55ed4_16 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行以下职责", .must, "建立生活垃圾分类日常管理制度", "按照国家和省有关规定设置生活垃圾分类收集容器，并保持容器整洁、完好"⟩
theorem rule_1b2583f55ed4_16 (e : Evidence) (i : Position) :
    review check_1b2583f55ed4_16 e i = .fulfilled ↔
    e.applies check_1b2583f55ed4_16 i (words check_1b2583f55ed4_16 i) = .yes ∧
    e.fact check_1b2583f55ed4_16 i (words check_1b2583f55ed4_16 i) = .yes :=
  positive_iff check_1b2583f55ed4_16 e i
example : tests check_1b2583f55ed4_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第九条（节选）　公民应当遵守交通文明行为规范：（一）驾驶机动车、非机动车应当按照交通信号、标识行驶，服从交通管理部门指挥；（二）驾驶机动车、非机动车应主动让行执行紧急任务的警车、消防车、救护车、工程抢险车等；
列举前两项分别核对
-/
def check_4bd7faafca9d_9 : Rule :=
  ⟨"公民应当遵守交通文明行为规范", .must, "驾驶机动车、非机动车应当按照交通信号、标识行驶，服从交通管理部门指挥", "驾驶机动车、非机动车应主动让行执行紧急任务的警车、消防车、救护车、工程抢险车等"⟩
theorem rule_4bd7faafca9d_9 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_9 e i = .fulfilled ↔
    e.applies check_4bd7faafca9d_9 i (words check_4bd7faafca9d_9 i) = .yes ∧
    e.fact check_4bd7faafca9d_9 i (words check_4bd7faafca9d_9 i) = .yes :=
  positive_iff check_4bd7faafca9d_9 e i
example : tests check_4bd7faafca9d_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十条（节选）　公民应当遵守社区文明行为规范：（一）邻里之间团结友爱，和睦共处，互相理解,互相帮助，不干扰他人正常生活，依法、有序、文明处理矛盾纠纷；（二）爱护和合理使用共用设施设备，不私接管线，不践踏草坪、攀折花枝，不得以任何形式侵占公共绿地；
列举前两项分别核对
-/
def check_4bd7faafca9d_10 : Rule :=
  ⟨"公民应当遵守社区文明行为规范", .must, "邻里之间团结友爱，和睦共处，互相理解,互相帮助，不干扰他人正常生活，依法、有序、文明处理矛盾纠纷", "爱护和合理使用共用设施设备，不私接管线，不践踏草坪、攀折花枝，不得以任何形式侵占公共绿地"⟩
theorem rule_4bd7faafca9d_10 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_10 e i = .fulfilled ↔
    e.applies check_4bd7faafca9d_10 i (words check_4bd7faafca9d_10 i) = .yes ∧
    e.fact check_4bd7faafca9d_10 i (words check_4bd7faafca9d_10 i) = .yes :=
  positive_iff check_4bd7faafca9d_10 e i
example : tests check_4bd7faafca9d_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十一条（节选）　公民应当遵守家庭文明行为规范：（一）弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人；（二）夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风；
列举前两项分别核对
-/
def check_4bd7faafca9d_11 : Rule :=
  ⟨"公民应当遵守家庭文明行为规范", .must, "弘扬孝德文化，尊敬长辈，关心照料和看望问候老年人", "夫妻和睦，互敬互爱，勤俭持家，培育和传承良好家风"⟩
theorem rule_4bd7faafca9d_11 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_11 e i = .fulfilled ↔
    e.applies check_4bd7faafca9d_11 i (words check_4bd7faafca9d_11 i) = .yes ∧
    e.fact check_4bd7faafca9d_11 i (words check_4bd7faafca9d_11 i) = .yes :=
  positive_iff check_4bd7faafca9d_11 e i
example : tests check_4bd7faafca9d_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十二条（节选）　公民应当遵守饲养宠物文明行为规范：（一）饲养宠物不得干扰他人正常生活，不得虐待、遗弃宠物，不得对公共环境造成影响；（二）不携带宠物进入医院、学校等禁入的场所和区域；
列举前两项分别核对
-/
def check_4bd7faafca9d_12 : Rule :=
  ⟨"公民应当遵守饲养宠物文明行为规范", .must, "饲养宠物不得干扰他人正常生活，不得虐待、遗弃宠物，不得对公共环境造成影响", "不携带宠物进入医院、学校等禁入的场所和区域"⟩
theorem rule_4bd7faafca9d_12 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_12 e i = .fulfilled ↔
    e.applies check_4bd7faafca9d_12 i (words check_4bd7faafca9d_12 i) = .yes ∧
    e.fact check_4bd7faafca9d_12 i (words check_4bd7faafca9d_12 i) = .yes :=
  positive_iff check_4bd7faafca9d_12 e i
example : tests check_4bd7faafca9d_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十三条（节选）　公民应当遵守旅游文明行为规范：（一）遵守景区的秩序与安全规定，不从事危及他人和自身人身财产安全的活动；（二）尊重历史，尊重当地风俗习惯、文化传统，不侮辱、诋毁历史文化名人和英雄人物；
列举前两项分别核对
-/
def check_4bd7faafca9d_13 : Rule :=
  ⟨"公民应当遵守旅游文明行为规范", .must, "遵守景区的秩序与安全规定，不从事危及他人和自身人身财产安全的活动", "尊重历史，尊重当地风俗习惯、文化传统，不侮辱、诋毁历史文化名人和英雄人物"⟩
theorem rule_4bd7faafca9d_13 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_13 e i = .fulfilled ↔
    e.applies check_4bd7faafca9d_13 i (words check_4bd7faafca9d_13 i) = .yes ∧
    e.fact check_4bd7faafca9d_13 i (words check_4bd7faafca9d_13 i) = .yes :=
  positive_iff check_4bd7faafca9d_13 e i
example : tests check_4bd7faafca9d_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第十四条（节选）　公民应当遵守商业文明行为规范：（一）诚信经营，不欺诈、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益；（二）不违规占用人行道经营，不私自圈占停车位等公共场地；
列举前两项分别核对
-/
def check_4bd7faafca9d_14 : Rule :=
  ⟨"公民应当遵守商业文明行为规范", .must, "诚信经营，不欺诈、误导或者强迫消费者消费，不销售假冒伪劣商品，不侵害消费者合法权益", "不违规占用人行道经营，不私自圈占停车位等公共场地"⟩
theorem rule_4bd7faafca9d_14 (e : Evidence) (i : Position) :
    review check_4bd7faafca9d_14 e i = .fulfilled ↔
    e.applies check_4bd7faafca9d_14 i (words check_4bd7faafca9d_14 i) = .yes ∧
    e.fact check_4bd7faafca9d_14 i (words check_4bd7faafca9d_14 i) = .yes :=
  positive_iff check_4bd7faafca9d_14 e i
example : tests check_4bd7faafca9d_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
