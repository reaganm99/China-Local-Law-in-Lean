import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十六条（节选）　市、县（区）人民政府在新区开发、旧城区改造时，应当根据中小学校、幼儿园布局专项规划和现有中小学校、幼儿园用地面积，做好扩建增容工作。
分句条件义务
-/
def check_582952536ed1_16 : Branch := ⟨.d, "市、县（区）人民政府在新区开发、旧城区改造时", "", "根据中小学校、幼儿园布局专项规划和现有中小学校、幼儿园用地面积，做好扩建增容工作", ""⟩
theorem rule_582952536ed1_16 (e) :
    evaluate check_582952536ed1_16 e = .opposed ↔ Violated check_582952536ed1_16 e :=
  conflict_iff _ _
example : tests check_582952536ed1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十五条（节选）　因公共利益需要临时开挖、截断中小学校、幼儿园外部通行道路的，建设单位应当于开工七日前书面通知有关中小学校、幼儿园，并采取相应的安全和通行措施。
条件下的两项义务
-/
def check_582952536ed1_25 : Branch := ⟨.dd, "因公共利益需要临时开挖、截断中小学校、幼儿园外部通行道路的", "建设单位", "于开工七日前书面通知有关中小学校、幼儿园", "采取相应的安全和通行措施"⟩
theorem rule_582952536ed1_25 (e) :
    evaluate check_582952536ed1_25 e = .opposed ↔ Violated check_582952536ed1_25 e :=
  conflict_iff _ _
example : tests check_582952536ed1_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第二十七条（节选）　建设项目配套建设幼儿园的，市、县自然资源和规划主管部门应当在拟定该地块的出让方案前征求教育主管部门意见，将配套建设幼儿园的建设规模、建设标准、产权国有、建成后无偿移交等内容纳入土地出让方案。
分句条件义务
-/
def check_582952536ed1_27 : Branch := ⟨.d, "建设项目配套建设幼儿园的", "市、县自然资源和规划主管部门", "在拟定该地块的出让方案前征求教育主管部门意见，将配套建设幼儿园的建设规模、建设标准、产权国有、建成后无偿移交等内容纳入土地出让方案", ""⟩
theorem rule_582952536ed1_27 (e) :
    evaluate check_582952536ed1_27 e = .opposed ↔ Violated check_582952536ed1_27 e :=
  conflict_iff _ _
example : tests check_582952536ed1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十一条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除、移动、封闭环境卫生设施，不得擅自改变环境卫生设施的使用性质。
两项禁止
-/
def check_b10c271d7b12_31 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自拆除、移动、封闭环境卫生设施", "擅自改变环境卫生设施的使用性质"⟩
theorem rule_b10c271d7b12_31 (e) :
    evaluate check_b10c271d7b12_31 e = .opposed ↔ Violated check_b10c271d7b12_31 e :=
  conflict_iff _ _
example : tests check_b10c271d7b12_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十条（节选）　确需关闭、闲置或者拆除的，应当经所在地市、县、区人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止环境污染的措施。
条件下的两项义务
-/
def check_7c1199979800_10 : Branch := ⟨.dd, "确需关闭、闲置或者拆除的", "", "经所在地市、县、区人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止环境污染的措施"⟩
theorem rule_7c1199979800_10 (e) :
    evaluate check_7c1199979800_10 e = .opposed ↔ Violated check_7c1199979800_10 e :=
  conflict_iff _ _
example : tests check_7c1199979800_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二十八条（节选）　城市生活垃圾处理单位发现交付的生活垃圾不符合分类标准规定的，应当要求收集、运输单位改正；
分句条件义务
-/
def check_7c1199979800_28 : Branch := ⟨.d, "城市生活垃圾处理单位发现交付的生活垃圾不符合分类标准规定的", "", "要求收集、运输单位改正", ""⟩
theorem rule_7c1199979800_28 (e) :
    evaluate check_7c1199979800_28 e = .opposed ↔ Violated check_7c1199979800_28 e :=
  conflict_iff _ _
example : tests check_7c1199979800_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十九条（节选）　经批准的，建设单位应当就近易地补建相同等级、面积的城市绿地。
分句条件义务
-/
def check_669c880f94e6_19 : Branch := ⟨.d, "经批准的", "建设单位", "就近易地补建相同等级、面积的城市绿地", ""⟩
theorem rule_669c880f94e6_19 (e) :
    evaluate check_669c880f94e6_19 e = .opposed ↔ Violated check_669c880f94e6_19 e :=
  conflict_iff _ _
example : tests check_669c880f94e6_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第十九条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_da13e6aa35ea_19 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_da13e6aa35ea_19 (e) :
    evaluate check_da13e6aa35ea_19 e = .opposed ↔ Violated check_da13e6aa35ea_19 e :=
  conflict_iff _ _
example : tests check_da13e6aa35ea_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第七条（节选）　对实名举报的，应当反馈处理结果；
分句条件义务
-/
def check_d1ab598c05ba_7 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果", ""⟩
theorem rule_d1ab598c05ba_7 (e) :
    evaluate check_d1ab598c05ba_7 e = .opposed ↔ Violated check_d1ab598c05ba_7 e :=
  conflict_iff _ _
example : tests check_d1ab598c05ba_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十四条（节选）　预警解除后，应当及时结束应对措施，并予以公告。
条件下的两项义务
-/
def check_d63706766b0d_14 : Branch := ⟨.dd, "预警解除后", "", "及时结束应对措施", "予以公告"⟩
theorem rule_d63706766b0d_14 (e) :
    evaluate check_d63706766b0d_14 e = .opposed ↔ Violated check_d63706766b0d_14 e :=
  conflict_iff _ _
example : tests check_d63706766b0d_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十八条（节选）　在用机动车和非道路移动机械排气污染超标的，应当进行维修；
分句条件义务
-/
def check_d63706766b0d_18 : Branch := ⟨.d, "在用机动车和非道路移动机械排气污染超标的", "", "进行维修", ""⟩
theorem rule_d63706766b0d_18 (e) :
    evaluate check_d63706766b0d_18 e = .opposed ↔ Violated check_d63706766b0d_18 e :=
  conflict_iff _ _
example : tests check_d63706766b0d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十条（节选）　市、区人民政府及其有关部门在风景区外围保护地带进行相关规划、设计、建设时，应当综合考量，不得损害和影响风景区的环境。
条件下的义务与禁止
-/
def check_0db1a9cfba58_10 : Branch := ⟨.db, "市、区人民政府及其有关部门在风景区外围保护地带进行相关规划、设计、建设时", "", "综合考量", "损害和影响风景区的环境"⟩
theorem rule_0db1a9cfba58_10 (e) :
    evaluate check_0db1a9cfba58_10 e = .opposed ↔ Violated check_0db1a9cfba58_10 e :=
  conflict_iff _ _
example : tests check_0db1a9cfba58_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第十七条（节选）　新建物业出售前，建设单位应当将划定的物业管理区域向物业所在地的县、区物业管理主管部门备案，并在商品房买卖合同中明示。
条件下的两项义务
-/
def check_4a578a5cf8b0_17 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的物业管理区域向物业所在地的县、区物业管理主管部门备案", "在商品房买卖合同中明示"⟩
theorem rule_4a578a5cf8b0_17 (e) :
    evaluate check_4a578a5cf8b0_17 e = .opposed ↔ Violated check_4a578a5cf8b0_17 e :=
  conflict_iff _ _
example : tests check_4a578a5cf8b0_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十八条（节选）　发生突发事件时，物业服务人应当及时启动应急预案，并协助相关部门、机构做好处置工作。
条件下的两项义务
-/
def check_4a578a5cf8b0_38 : Branch := ⟨.dd, "发生突发事件时", "物业服务人", "及时启动应急预案", "协助相关部门、机构做好处置工作"⟩
theorem rule_4a578a5cf8b0_38 (e) :
    evaluate check_4a578a5cf8b0_38 e = .opposed ↔ Violated check_4a578a5cf8b0_38 e :=
  conflict_iff _ _
example : tests check_4a578a5cf8b0_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
