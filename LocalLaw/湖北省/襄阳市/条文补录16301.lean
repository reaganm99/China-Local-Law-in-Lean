import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第二十一条（节选）　城市管理部门、街道办事处（乡镇人民政府）、居（村）民委员会、物业管理单位可以根据实际，按照以下规定指定或者设置建筑垃圾临时堆放点：（一）设置符合规定的围挡，有适度面积的堆放场地；（二）分类堆放、及时清运，保持场地卫生整洁；
按引导语核对前两项的归属
-/
def check_98cb4917326c_21 : Rule :=
  ⟨"城市管理部门、街道办事处（乡镇人民政府）、居（村）民委员会、物业管理单位可以根据实际，按照以下规定指定或者设置建筑垃圾临时堆放点", .member, "设置符合规定的围挡，有适度面积的堆放场地", "分类堆放、及时清运，保持场地卫生整洁"⟩
theorem rule_98cb4917326c_21 (e : Evidence) (i : Position) :
    review check_98cb4917326c_21 e i = .listed ↔
    e.applies check_98cb4917326c_21 i (words check_98cb4917326c_21 i) = .yes ∧
    e.fact check_98cb4917326c_21 i (words check_98cb4917326c_21 i) = .yes :=
  positive_iff check_98cb4917326c_21 e i
example : tests check_98cb4917326c_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十条（节选）　公民应当自觉爱护公共环境卫生，遵守下列规定：（一）不随地吐痰、便溺，不乱丢垃圾、乱倒污水；（二）按照相关规定分类投放生活垃圾，不在楼道、消防安全通道等公共区域堆放杂物，不从建筑物或者其他高空抛掷物品；
按引导语核对前两项义务
-/
def check_67eb48eeb82e_10 : Rule :=
  ⟨"公民应当自觉爱护公共环境卫生，遵守下列规定", .must, "不随地吐痰、便溺，不乱丢垃圾、乱倒污水", "按照相关规定分类投放生活垃圾，不在楼道、消防安全通道等公共区域堆放杂物，不从建筑物或者其他高空抛掷物品"⟩
theorem rule_67eb48eeb82e_10 (e : Evidence) (i : Position) :
    review check_67eb48eeb82e_10 e i = .fulfilled ↔
    e.applies check_67eb48eeb82e_10 i (words check_67eb48eeb82e_10 i) = .yes ∧
    e.fact check_67eb48eeb82e_10 i (words check_67eb48eeb82e_10 i) = .yes :=
  positive_iff check_67eb48eeb82e_10 e i
example : tests check_67eb48eeb82e_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第十二条（节选）　建设工程施工单位、已竣工交付使用的建筑物进行室内装修的施工单位应当文明施工，遵守下列规定：（一）加强施工现场管理，保持良好作业环境和工作秩序，并按照规定采取防尘、降噪等措施减少对周边环境的影响；（二）加强围挡管理，按照规定和标准在施工现场设置围挡，不随意扩大围挡范围、延长围挡时间、长期占用公共空间，保证围挡整洁、字迹清晰；
按引导语核对前两项义务
-/
def check_67eb48eeb82e_12 : Rule :=
  ⟨"建设工程施工单位、已竣工交付使用的建筑物进行室内装修的施工单位应当文明施工，遵守下列规定", .must, "加强施工现场管理，保持良好作业环境和工作秩序，并按照规定采取防尘、降噪等措施减少对周边环境的影响", "加强围挡管理，按照规定和标准在施工现场设置围挡，不随意扩大围挡范围、延长围挡时间、长期占用公共空间，保证围挡整洁、字迹清晰"⟩
theorem rule_67eb48eeb82e_12 (e : Evidence) (i : Position) :
    review check_67eb48eeb82e_12 e i = .fulfilled ↔
    e.applies check_67eb48eeb82e_12 i (words check_67eb48eeb82e_12 i) = .yes ∧
    e.fact check_67eb48eeb82e_12 i (words check_67eb48eeb82e_12 i) = .yes :=
  positive_iff check_67eb48eeb82e_12 e i
example : tests check_67eb48eeb82e_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十二条（节选）　市、县（市、区）人民政府有关部门应当按照各自职责，加强文明行为宣传教育，重点做好下列文明行为促进工作：（一）公安机关应当有效制止和规范社会治安、道路交通等领域的不文明行为；（二）文化和旅游部门应当规范旅游市场秩序，倡导文明健康、绿色低碳旅游方式；
按引导语核对前两项的归属
-/
def check_67eb48eeb82e_22 : Rule :=
  ⟨"市、县（市、区）人民政府有关部门应当按照各自职责，加强文明行为宣传教育，重点做好下列文明行为促进工作", .member, "公安机关应当有效制止和规范社会治安、道路交通等领域的不文明行为", "文化和旅游部门应当规范旅游市场秩序，倡导文明健康、绿色低碳旅游方式"⟩
theorem rule_67eb48eeb82e_22 (e : Evidence) (i : Position) :
    review check_67eb48eeb82e_22 e i = .listed ↔
    e.applies check_67eb48eeb82e_22 i (words check_67eb48eeb82e_22 i) = .yes ∧
    e.fact check_67eb48eeb82e_22 i (words check_67eb48eeb82e_22 i) = .yes :=
  positive_iff check_67eb48eeb82e_22 e i
example : tests check_67eb48eeb82e_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第十一条（节选）　在长渠遗产管理范围内禁止下列行为：（一）刻划、涂污、损坏遗产本体及其附属设施；（二）擅自占用、填堵、覆盖、开挖渠道，建设妨碍灌溉工程蓄水、输水、排水的建（构）筑物和其他设施；
按引导语核对前两项禁止事项
-/
def check_43be02072cd9_11 : Rule :=
  ⟨"在长渠遗产管理范围内禁止下列行为", .ban, "刻划、涂污、损坏遗产本体及其附属设施", "擅自占用、填堵、覆盖、开挖渠道，建设妨碍灌溉工程蓄水、输水、排水的建（构）筑物和其他设施"⟩
theorem rule_43be02072cd9_11 (e : Evidence) (i : Position) :
    review check_43be02072cd9_11 e i = .prohibited ↔
    e.applies check_43be02072cd9_11 i (words check_43be02072cd9_11 i) = .yes ∧
    e.fact check_43be02072cd9_11 i (words check_43be02072cd9_11 i) = .yes :=
  positive_iff check_43be02072cd9_11 e i
example : tests check_43be02072cd9_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
