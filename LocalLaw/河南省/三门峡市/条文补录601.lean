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

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十三条（节选）　市、县（市）、区人民政府在编制仰韶文化遗址保护规划时，应当广泛听取社会各界的意见，并组织专家论证。
条件下的两项义务
-/
def check_249386732b22_13 : Branch := ⟨.dd, "市、县（市）、区人民政府在编制仰韶文化遗址保护规划时", "", "广泛听取社会各界的意见", "组织专家论证"⟩
theorem rule_249386732b22_13 (e) :
    evaluate check_249386732b22_13 e = .opposed ↔ Violated check_249386732b22_13 e :=
  conflict_iff _ _
example : tests check_249386732b22_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第二十条（节选）　任何组织和个人在仰韶文化遗址保护范围和建设控制地带内发现文物的，应当保护现场，并立即报告文物主管部门。
条件下的两项义务
-/
def check_249386732b22_20 : Branch := ⟨.dd, "任何组织和个人在仰韶文化遗址保护范围和建设控制地带内发现文物的", "", "保护现场", "立即报告文物主管部门"⟩
theorem rule_249386732b22_20 (e) :
    evaluate check_249386732b22_20 e = .opposed ↔ Violated check_249386732b22_20 e :=
  conflict_iff _ _
example : tests check_249386732b22_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十五条（节选）　土地使用权属不清或者有争议的，村（居）民委员会应当指定日常养护责任人；
分句条件义务
-/
def check_14725648f1b8_15 : Branch := ⟨.d, "土地使用权属不清或者有争议的", "村（居）民委员会", "指定日常养护责任人", ""⟩
theorem rule_14725648f1b8_15 (e) :
    evaluate check_14725648f1b8_15 e = .opposed ↔ Violated check_14725648f1b8_15 e :=
  conflict_iff _ _
example : tests check_14725648f1b8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十二条（节选）　任何单位和个人应当爱护和正确使用环境卫生设施，不得破坏、损坏环境卫生设施。
义务与禁止
-/
def check_82213b7c4ea9_22 : Branch := ⟨.db, "", "任何单位和个人", "爱护和正确使用环境卫生设施", "破坏、损坏环境卫生设施"⟩
theorem rule_82213b7c4ea9_22 (e) :
    evaluate check_82213b7c4ea9_22 e = .opposed ↔ Violated check_82213b7c4ea9_22 e :=
  conflict_iff _ _
example : tests check_82213b7c4ea9_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十二条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_6706978b09b5_32 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_6706978b09b5_32 (e) :
    evaluate check_6706978b09b5_32 e = .opposed ↔ Violated check_6706978b09b5_32 e :=
  conflict_iff _ _
example : tests check_6706978b09b5_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第二十七条（节选）　需要缴纳供水、供电、供气、供暖等城市基础设施配套费的，应当予以减免。
分句条件义务
-/
def check_5af196fa6a08_27 : Branch := ⟨.d, "需要缴纳供水、供电、供气、供暖等城市基础设施配套费的", "", "予以减免", ""⟩
theorem rule_5af196fa6a08_27 (e) :
    evaluate check_5af196fa6a08_27 e = .opposed ↔ Violated check_5af196fa6a08_27 e :=
  conflict_iff _ _
example : tests check_5af196fa6a08_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
