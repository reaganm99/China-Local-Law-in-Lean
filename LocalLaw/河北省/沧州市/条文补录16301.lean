import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第二十七条（节选）　任何单位和个人不得在大运河文化遗产保护区划内从事以下活动：（一）刻划、涂污或者损坏文物；（二）擅自迁移、拆除不可移动文物；
按引导语核对前两项禁止事项
-/
def check_123e0dc55969_27 : Rule :=
  ⟨"任何单位和个人不得在大运河文化遗产保护区划内从事以下活动", .ban, "刻划、涂污或者损坏文物", "擅自迁移、拆除不可移动文物"⟩
theorem rule_123e0dc55969_27 (e : Evidence) (i : Position) :
    review check_123e0dc55969_27 e i = .prohibited ↔
    e.applies check_123e0dc55969_27 i (words check_123e0dc55969_27 i) = .yes ∧
    e.fact check_123e0dc55969_27 i (words check_123e0dc55969_27 i) = .yes :=
  positive_iff check_123e0dc55969_27 e i
example : tests check_123e0dc55969_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十七条（节选）　排水设施维护维修单位应当履行下列职责：（一）建立巡查、检修等制度，按照国家规定提供排水设施地理信息，对排水设施进行全面检查、维护、清疏，保证设施的完好和正常运行；（二）发现管道堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，及时采取警示、围蔽、疏通、维修、导流等处理措施；
按引导语核对前两项义务
-/
def check_f9432a4443f3_27 : Rule :=
  ⟨"排水设施维护维修单位应当履行下列职责", .must, "建立巡查、检修等制度，按照国家规定提供排水设施地理信息，对排水设施进行全面检查、维护、清疏，保证设施的完好和正常运行", "发现管道堵塞、污水外溢或者设施损坏、丢失等排水设施异常情况的，及时采取警示、围蔽、疏通、维修、导流等处理措施"⟩
theorem rule_f9432a4443f3_27 (e : Evidence) (i : Position) :
    review check_f9432a4443f3_27 e i = .fulfilled ↔
    e.applies check_f9432a4443f3_27 i (words check_f9432a4443f3_27 i) = .yes ∧
    e.fact check_f9432a4443f3_27 i (words check_f9432a4443f3_27 i) = .yes :=
  positive_iff check_f9432a4443f3_27 e i
example : tests check_f9432a4443f3_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第三十一条（节选）　禁止从事下列危及排水与污水处理设施安全的活动：（一）损毁、盗窃排水与污水处理设施；（二）穿凿、堵塞排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_f9432a4443f3_31 : Rule :=
  ⟨"禁止从事下列危及排水与污水处理设施安全的活动", .ban, "损毁、盗窃排水与污水处理设施", "穿凿、堵塞排水与污水处理设施"⟩
theorem rule_f9432a4443f3_31 (e : Evidence) (i : Position) :
    review check_f9432a4443f3_31 e i = .prohibited ↔
    e.applies check_f9432a4443f3_31 i (words check_f9432a4443f3_31 i) = .yes ∧
    e.fact check_f9432a4443f3_31 i (words check_f9432a4443f3_31 i) = .yes :=
  positive_iff check_f9432a4443f3_31 e i
example : tests check_f9432a4443f3_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第九条（节选）　公民应当维护公共秩序，保持公共环境卫生，遵守交通规则，弘扬社会主义核心价值观，自觉践行下列文明行为：（一）在公共场所衣着整洁，举止得体，语言文明；（二）等候服务按照标识依次排队，使用电梯时先下后上；
按引导语核对前两项的归属
-/
def check_70fe7d2fcdf7_9 : Rule :=
  ⟨"公民应当维护公共秩序，保持公共环境卫生，遵守交通规则，弘扬社会主义核心价值观，自觉践行下列文明行为", .member, "在公共场所衣着整洁，举止得体，语言文明", "等候服务按照标识依次排队，使用电梯时先下后上"⟩
theorem rule_70fe7d2fcdf7_9 (e : Evidence) (i : Position) :
    review check_70fe7d2fcdf7_9 e i = .listed ↔
    e.applies check_70fe7d2fcdf7_9 i (words check_70fe7d2fcdf7_9 i) = .yes ∧
    e.fact check_70fe7d2fcdf7_9 i (words check_70fe7d2fcdf7_9 i) = .yes :=
  positive_iff check_70fe7d2fcdf7_9 e i
example : tests check_70fe7d2fcdf7_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第十六条（节选）　电梯使用单位按照下列规定确定：（一）电梯安装后，建设单位尚未移交给电梯产权所有者的，该建设单位为电梯使用单位；（二）委托物业服务人管理的电梯，受委托的物业服务人为电梯使用单位；
按引导语核对前两项的归属
-/
def check_729e86370a9c_16 : Rule :=
  ⟨"电梯使用单位按照下列规定确定", .member, "电梯安装后，建设单位尚未移交给电梯产权所有者的，该建设单位为电梯使用单位", "委托物业服务人管理的电梯，受委托的物业服务人为电梯使用单位"⟩
theorem rule_729e86370a9c_16 (e : Evidence) (i : Position) :
    review check_729e86370a9c_16 e i = .listed ↔
    e.applies check_729e86370a9c_16 i (words check_729e86370a9c_16 i) = .yes ∧
    e.fact check_729e86370a9c_16 i (words check_729e86370a9c_16 i) = .yes :=
  positive_iff check_729e86370a9c_16 e i
example : tests check_729e86370a9c_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
