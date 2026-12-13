import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第二十六条（节选）　国民经济和社会发展规划纲要、计划的调整方案应当在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_7e6495edd671_26 : Rule :=
  ⟨"国民经济和社会发展规划纲要、计划的调整方案", "国民经济和社会发展规划纲要、计划的调整方案", "", "在常务委员会举行全体会议审查的四十五日前，交财政经济委员会进行初步审查", .duty⟩
theorem rule_7e6495edd671_26 (e : Evidence) :
    review check_7e6495edd671_26 e = outcome check_7e6495edd671_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e6495edd671_26.context = .yes ∧ e.party check_7e6495edd671_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e6495edd671_26.action = .yes ∧ qualification check_7e6495edd671_26 e = .yes :=
  review_iff check_7e6495edd671_26 e
example : tests check_7e6495edd671_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第四十一条（节选）　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托具有水土保持监测能力的机构，对生产建设活动造成的水土流失进行监测，并将监测情况按年度报送当地水行政主管部门。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_6a7349b3b443_41 : Rule :=
  ⟨"对可能造成严重水土流失的大中型生产建设项目", "生产建设单位", "", "自行或者委托具有水土保持监测能力的机构，对生产建设活动造成的水土流失进行监测，并将监测情况按年度报送当地水行政主管部门", .duty⟩
theorem rule_6a7349b3b443_41 (e : Evidence) :
    review check_6a7349b3b443_41 e = outcome check_6a7349b3b443_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a7349b3b443_41.context = .yes ∧ e.party check_6a7349b3b443_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a7349b3b443_41.action = .yes ∧ qualification check_6a7349b3b443_41 e = .yes :=
  review_iff check_6a7349b3b443_41 e
example : tests check_6a7349b3b443_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十条（节选）　对无法追缴或者已经灭失、形态改变的涉案物，价格鉴证机构可以根据办案机构认定的证据材料，比照基准日的同类实物形态进行价格鉴证。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_70c73e77f330_20 : Rule :=
  ⟨"对无法追缴或者已经灭失、形态改变的涉案物", "价格鉴证机构", "", "根据办案机构认定的证据材料，比照基准日的同类实物形态进行价格鉴证", .choice⟩
theorem rule_70c73e77f330_20 (e : Evidence) :
    review check_70c73e77f330_20 e = outcome check_70c73e77f330_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c73e77f330_20.context = .yes ∧ e.party check_70c73e77f330_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c73e77f330_20.action = .yes ∧ qualification check_70c73e77f330_20 e = .yes :=
  review_iff check_70c73e77f330_20 e
example : tests check_70c73e77f330_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第五十一条（节选）　调解过程中当事人对争议事实、法律依据、责任分担、争议结果等争议较大的，调解组织可以在征得当事人同意后，委托第三方专业机构或者律师、公证员、专家等进行评估，评估意见作为调解的参考。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_018ffe94b876_51 : Rule :=
  ⟨"调解过程中当事人对争议事实、法律依据、责任分担、争议结果等争议较大的", "调解组织", "", "在征得当事人同意后，委托第三方专业机构或者律师、公证员、专家等进行评估，评估意见作为调解的参考", .choice⟩
theorem rule_018ffe94b876_51 (e : Evidence) :
    review check_018ffe94b876_51 e = outcome check_018ffe94b876_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_018ffe94b876_51.context = .yes ∧ e.party check_018ffe94b876_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_018ffe94b876_51.action = .yes ∧ qualification check_018ffe94b876_51 e = .yes :=
  review_iff check_018ffe94b876_51 e
example : tests check_018ffe94b876_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第八条（节选）　县级以上人民政府或者有关部门应当鼓励遗体和眼角膜捐献行为，树立尊重捐献人的良好社会风尚，对在遗体和眼角膜捐献工作中成绩突出的单位和个人给予表彰。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_2890d68474e8_8 : Rule :=
  ⟨"县级以上人民政府或者有关部门", "县级以上人民政府或者有关部门", "", "鼓励遗体和眼角膜捐献行为，树立尊重捐献人的良好社会风尚，对在遗体和眼角膜捐献工作中成绩突出的单位和个人给予表彰", .duty⟩
theorem rule_2890d68474e8_8 (e : Evidence) :
    review check_2890d68474e8_8 e = outcome check_2890d68474e8_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2890d68474e8_8.context = .yes ∧ e.party check_2890d68474e8_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2890d68474e8_8.action = .yes ∧ qualification check_2890d68474e8_8 e = .yes :=
  review_iff check_2890d68474e8_8 e
example : tests check_2890d68474e8_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第四条（节选）　防沙治沙工作应当坚持科学规划，因地制宜，突出重点，综合治理，防治并重，合理利用，生态、经济和社会效益相统一，依法保障防沙治沙者合法权益的原则。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_f772b2d3d01d_4 : Rule :=
  ⟨"防沙治沙工作", "防沙治沙工作", "", "坚持科学规划，因地制宜，突出重点，综合治理，防治并重，合理利用，生态、经济和社会效益相统一，依法保障防沙治沙者合法权益的原则", .duty⟩
theorem rule_f772b2d3d01d_4 (e : Evidence) :
    review check_f772b2d3d01d_4 e = outcome check_f772b2d3d01d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f772b2d3d01d_4.context = .yes ∧ e.party check_f772b2d3d01d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f772b2d3d01d_4.action = .yes ∧ qualification check_f772b2d3d01d_4 e = .yes :=
  review_iff check_f772b2d3d01d_4 e
example : tests check_f772b2d3d01d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
