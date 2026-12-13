import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三十六条（节选）　市、县（市）、区人民政府及有关部门不履行优化营商环境工作职责，有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）应当进驻政务服务中心没有进驻的；（二）市场主体办理政务服务事项需要提交的有关信息，能够通过政府服务数据共享平台提取、核验、确认的，要求市场主体重复提交的；
按引导语核对前两项的归属
-/
def check_06d138934ef5_36 : Rule :=
  ⟨"市、县（市）、区人民政府及有关部门不履行优化营商环境工作职责，有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "应当进驻政务服务中心没有进驻的", "市场主体办理政务服务事项需要提交的有关信息，能够通过政府服务数据共享平台提取、核验、确认的，要求市场主体重复提交的"⟩
theorem rule_06d138934ef5_36 (e : Evidence) (i : Position) :
    review check_06d138934ef5_36 e i = .listed ↔
    e.applies check_06d138934ef5_36 i (words check_06d138934ef5_36 i) = .yes ∧
    e.fact check_06d138934ef5_36 i (words check_06d138934ef5_36 i) = .yes :=
  positive_iff check_06d138934ef5_36 e i
example : tests check_06d138934ef5_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《平顶山市建设工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e
原文节选
第十五条（节选）　市政公共设施、道路和管线铺设施工除应当遵守本条例第十二条的规定外，还应当遵守下列规定：（一）实施挖土、装土、堆土、路面切割、破碎等作业时，应当在作业表面采取不间断洒水、喷雾等扬尘污染防治措施；（二）采取分段开挖、分段回填方式施工的，已回填的沟槽应当采取覆盖、洒水等扬尘污染防治措施；
按引导语核对前两项义务
-/
def check_a44181cdb2bd_15 : Rule :=
  ⟨"市政公共设施、道路和管线铺设施工除应当遵守本条例第十二条的规定外，还应当遵守下列规定", .must, "实施挖土、装土、堆土、路面切割、破碎等作业时，应当在作业表面采取不间断洒水、喷雾等扬尘污染防治措施", "采取分段开挖、分段回填方式施工的，已回填的沟槽应当采取覆盖、洒水等扬尘污染防治措施"⟩
theorem rule_a44181cdb2bd_15 (e : Evidence) (i : Position) :
    review check_a44181cdb2bd_15 e i = .fulfilled ↔
    e.applies check_a44181cdb2bd_15 i (words check_a44181cdb2bd_15 i) = .yes ∧
    e.fact check_a44181cdb2bd_15 i (words check_a44181cdb2bd_15 i) = .yes :=
  positive_iff check_a44181cdb2bd_15 e i
example : tests check_a44181cdb2bd_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十二条（节选）　公民应当文明出行，自觉遵守下列规范：（一）驾驶机动车按照道路标志、标线、交通信号指示通行，不随意变道、穿插、加塞、占用应急车道，不违反规定使用灯光、喇叭和电话；（二）驾驶机动车经过积水路段、人行横道或者没有交通信号指示灯的路口时减速慢行，在行人通过时停车礼让；
按引导语核对前两项义务
-/
def check_050614f793e3_12 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规范", .must, "驾驶机动车按照道路标志、标线、交通信号指示通行，不随意变道、穿插、加塞、占用应急车道，不违反规定使用灯光、喇叭和电话", "驾驶机动车经过积水路段、人行横道或者没有交通信号指示灯的路口时减速慢行，在行人通过时停车礼让"⟩
theorem rule_050614f793e3_12 (e : Evidence) (i : Position) :
    review check_050614f793e3_12 e i = .fulfilled ↔
    e.applies check_050614f793e3_12 i (words check_050614f793e3_12 i) = .yes ∧
    e.fact check_050614f793e3_12 i (words check_050614f793e3_12 i) = .yes :=
  positive_iff check_050614f793e3_12 e i
example : tests check_050614f793e3_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第十三条（节选）　公民应当维护公共卫生，自觉遵守下列规范：（一）不随地吐痰、便溺，不乱扔果皮、烟蒂、纸屑、包装盒（袋）、餐盒（筷）等废弃物；（二）爱护公共厕所设施，文明如厕，保持公厕卫生；
按引导语核对前两项义务
-/
def check_050614f793e3_13 : Rule :=
  ⟨"公民应当维护公共卫生，自觉遵守下列规范", .must, "不随地吐痰、便溺，不乱扔果皮、烟蒂、纸屑、包装盒（袋）、餐盒（筷）等废弃物", "爱护公共厕所设施，文明如厕，保持公厕卫生"⟩
theorem rule_050614f793e3_13 (e : Evidence) (i : Position) :
    review check_050614f793e3_13 e i = .fulfilled ↔
    e.applies check_050614f793e3_13 i (words check_050614f793e3_13 i) = .yes ∧
    e.fact check_050614f793e3_13 i (words check_050614f793e3_13 i) = .yes :=
  positive_iff check_050614f793e3_13 e i
example : tests check_050614f793e3_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十条（节选）　市、县（市）、区文化和旅游主管部门及有关单位根据需要采取下列措施，支持非物质文化遗产汝瓷烧制技艺代表性传承人开展传承、传播活动：（一）提供必要传习场所；（二）提供必要经费，资助开展授徒、传艺、交流等活动；
按引导语核对前两项的归属
-/
def check_501c16c9925d_20 : Rule :=
  ⟨"市、县（市）、区文化和旅游主管部门及有关单位根据需要采取下列措施，支持非物质文化遗产汝瓷烧制技艺代表性传承人开展传承、传播活动", .member, "提供必要传习场所", "提供必要经费，资助开展授徒、传艺、交流等活动"⟩
theorem rule_501c16c9925d_20 (e : Evidence) (i : Position) :
    review check_501c16c9925d_20 e i = .listed ↔
    e.applies check_501c16c9925d_20 i (words check_501c16c9925d_20 i) = .yes ∧
    e.fact check_501c16c9925d_20 i (words check_501c16c9925d_20 i) = .yes :=
  positive_iff check_501c16c9925d_20 e i
example : tests check_501c16c9925d_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
