import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_a86f31bf00d7_4 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_a86f31bf00d7_4 (e : Evidence) :
    review check_a86f31bf00d7_4 e = .fulfilled ∨ review check_a86f31bf00d7_4 e = .exercised ∨
      review check_a86f31bf00d7_4 e = .prohibited ↔ occurred check_a86f31bf00d7_4 e :=
  event_iff check_a86f31bf00d7_4 e
example : tests check_a86f31bf00d7_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第八条（节选）　地方立法应当适应改革发展需要，
正向行为及其限定核对
-/
def check_a86f31bf00d7_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革发展需要"⟩
theorem rule_a86f31bf00d7_8 (e : Evidence) :
    review check_a86f31bf00d7_8 e = .fulfilled ∨ review check_a86f31bf00d7_8 e = .exercised ∨
      review check_a86f31bf00d7_8 e = .prohibited ↔ occurred check_a86f31bf00d7_8 e :=
  event_iff check_a86f31bf00d7_8 e
example : tests check_a86f31bf00d7_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十五条（节选）　地方性法规草案与本市其他法规相关规定不一致的，提案人、起草责任单位应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a86f31bf00d7_25 : Rule :=
  ⟨"地方性法规草案与本市其他法规相关规定不一致的，提案人、起草责任单位", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a86f31bf00d7_25 (e : Evidence) :
    review check_a86f31bf00d7_25 e = .fulfilled ∨ review check_a86f31bf00d7_25 e = .exercised ∨
      review check_a86f31bf00d7_25 e = .prohibited ↔ occurred check_a86f31bf00d7_25 e :=
  event_iff check_a86f31bf00d7_25 e
example : tests check_a86f31bf00d7_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第九条（节选）　国土空间规划和污水处理规划确定的污水处理及污泥处理处置设施用地未经法定程序，不得擅自改变用途。
禁止行为明示修饰语核对
-/
def check_7a56283a42de_9 : Rule :=
  ⟨"国土空间规划和污水处理规划确定的污水处理及污泥处理处置设施用地未经法定程序，", .ban, (some "擅自"), "改变", "用途"⟩
theorem rule_7a56283a42de_9 (e : Evidence) :
    review check_7a56283a42de_9 e = .fulfilled ∨ review check_7a56283a42de_9 e = .exercised ∨
      review check_7a56283a42de_9 e = .prohibited ↔ occurred check_7a56283a42de_9 e :=
  event_iff check_7a56283a42de_9 e
example : tests check_7a56283a42de_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第二十条（节选）　工业集聚区应当建设污水集中处理设施，
正向行为及其限定核对
-/
def check_7a56283a42de_20 : Rule :=
  ⟨"工业集聚区", .duty, none, "建设", "污水集中处理设施"⟩
theorem rule_7a56283a42de_20 (e : Evidence) :
    review check_7a56283a42de_20 e = .fulfilled ∨ review check_7a56283a42de_20 e = .exercised ∨
      review check_7a56283a42de_20 e = .prohibited ↔ occurred check_7a56283a42de_20 e :=
  event_iff check_7a56283a42de_20 e
example : tests check_7a56283a42de_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十九条（节选）　道路交叉口、人行横道口安全视距内及车辆掉头处，行道树绿化带应当采用通透式、低矮式配置。
正向行为及其限定核对
-/
def check_95a3f9332520_29 : Rule :=
  ⟨"道路交叉口、人行横道口安全视距内及车辆掉头处，行道树绿化带", .duty, none, "采用", "通透式、低矮式配置"⟩
theorem rule_95a3f9332520_29 (e : Evidence) :
    review check_95a3f9332520_29 e = .fulfilled ∨ review check_95a3f9332520_29 e = .exercised ∨
      review check_95a3f9332520_29 e = .prohibited ↔ occurred check_95a3f9332520_29 e :=
  event_iff check_95a3f9332520_29 e
example : tests check_95a3f9332520_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第十八条（节选）　西溪河乡村岸线的利用，应当纳入乡村振兴规划，
正向行为及其限定核对
-/
def check_35c5acb87b53_18 : Rule :=
  ⟨"西溪河乡村岸线的利用，", .duty, none, "纳入", "乡村振兴规划"⟩
theorem rule_35c5acb87b53_18 (e : Evidence) :
    review check_35c5acb87b53_18 e = .fulfilled ∨ review check_35c5acb87b53_18 e = .exercised ∨
      review check_35c5acb87b53_18 e = .prohibited ↔ occurred check_35c5acb87b53_18 e :=
  event_iff check_35c5acb87b53_18 e
example : tests check_35c5acb87b53_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十三条（节选）　核心保护区范围内，除符合规划的基础设施、公共服务设施建设以及按照保护规划进行修缮、保养的外，不得进行任何新建、改建、扩建。
禁止行为与对象同案核对
-/
def check_23d23624f703_23 : Rule :=
  ⟨"核心保护区范围内，除符合规划的基础设施、公共服务设施建设以及按照保护规划进行修缮、保养的外，", .ban, none, "进行", "任何新建、改建、扩建"⟩
theorem rule_23d23624f703_23 (e : Evidence) :
    review check_23d23624f703_23 e = .fulfilled ∨ review check_23d23624f703_23 e = .exercised ∨
      review check_23d23624f703_23 e = .prohibited ↔ occurred check_23d23624f703_23 e :=
  event_iff check_23d23624f703_23 e
example : tests check_23d23624f703_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
