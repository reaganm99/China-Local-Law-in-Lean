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

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第九条（节选）　对不属于本部门管辖的，应当及时移送相关部门，并告知举报人、投诉人。
条件下的两项义务
-/
def check_49e04f2055dd_9 : Branch := ⟨.dd, "对不属于本部门管辖的", "", "及时移送相关部门", "告知举报人、投诉人"⟩
theorem rule_49e04f2055dd_9 (e) :
    evaluate check_49e04f2055dd_9 e = .opposed ↔ Violated check_49e04f2055dd_9 e :=
  conflict_iff _ _
example : tests check_49e04f2055dd_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十七条（节选）　核实合格的，应当出具核实合格意见，并向县（市、区）人民政府农业农村、自然资源主管部门备案。
条件下的两项义务
-/
def check_714b3f54f059_27 : Branch := ⟨.dd, "核实合格的", "", "出具核实合格意见", "向县（市、区）人民政府农业农村、自然资源主管部门备案"⟩
theorem rule_714b3f54f059_27 (e) :
    evaluate check_714b3f54f059_27 e = .opposed ↔ Violated check_714b3f54f059_27 e :=
  conflict_iff _ _
example : tests check_714b3f54f059_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十八条（节选）　经批准异地建设住房的，村民应当在房屋核实后六个月内拆除原宅基地上的建筑物和其他设施；
分句条件义务
-/
def check_714b3f54f059_28 : Branch := ⟨.d, "经批准异地建设住房的", "村民", "在房屋核实后六个月内拆除原宅基地上的建筑物和其他设施", ""⟩
theorem rule_714b3f54f059_28 (e) :
    evaluate check_714b3f54f059_28 e = .opposed ↔ Violated check_714b3f54f059_28 e :=
  conflict_iff _ _
example : tests check_714b3f54f059_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第七条（节选）　确需变更的，应当按照原批准程序报请批准，并向社会公布。
条件下的两项义务
-/
def check_c3134cfab60c_7 : Branch := ⟨.dd, "确需变更的", "", "按照原批准程序报请批准", "向社会公布"⟩
theorem rule_c3134cfab60c_7 (e) :
    evaluate check_c3134cfab60c_7 e = .opposed ↔ Violated check_c3134cfab60c_7 e :=
  conflict_iff _ _
example : tests check_c3134cfab60c_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十条（节选）　暂时不能进入停靠点的，应当在最右侧机动车道单排等候进入停靠点。
分句条件义务
-/
def check_ea365291c51e_20 : Branch := ⟨.d, "暂时不能进入停靠点的", "", "在最右侧机动车道单排等候进入停靠点", ""⟩
theorem rule_ea365291c51e_20 (e) :
    evaluate check_ea365291c51e_20 e = .opposed ↔ Violated check_ea365291c51e_20 e :=
  conflict_iff _ _
example : tests check_ea365291c51e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二十一条（节选）　未设二轮车道的，应当在最右侧机动车道行驶。
分句条件义务
-/
def check_ea365291c51e_21 : Branch := ⟨.d, "未设二轮车道的", "", "在最右侧机动车道行驶", ""⟩
theorem rule_ea365291c51e_21 (e) :
    evaluate check_ea365291c51e_21 e = .opposed ↔ Violated check_ea365291c51e_21 e :=
  conflict_iff _ _
example : tests check_ea365291c51e_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第四十八条（节选）　扣留车辆的，应当当场出具扣车凭证，并告知当事人携带有关证明材料在规定期限内到公安机关交通管理部门接受处理。
条件下的两项义务
-/
def check_ea365291c51e_48 : Branch := ⟨.dd, "扣留车辆的", "", "当场出具扣车凭证", "告知当事人携带有关证明材料在规定期限内到公安机关交通管理部门接受处理"⟩
theorem rule_ea365291c51e_48 (e) :
    evaluate check_ea365291c51e_48 e = .opposed ↔ Violated check_ea365291c51e_48 e :=
  conflict_iff _ _
example : tests check_ea365291c51e_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第八条（节选）　有关规划在报请审批前，应当征求本级人民政府水行政主管部门的意见。
分句条件义务
-/
def check_184970c0b804_8 : Branch := ⟨.d, "有关规划在报请审批前", "", "征求本级人民政府水行政主管部门的意见", ""⟩
theorem rule_184970c0b804_8 (e) :
    evaluate check_184970c0b804_8 e = .opposed ↔ Violated check_184970c0b804_8 e :=
  conflict_iff _ _
example : tests check_184970c0b804_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十七条（节选）　生产建设项目停建、缓建或者停工、停产的，生产建设单位应当对可能造成水土流失的裸露面、废弃的土、石、渣等采取覆盖、拦挡、坡面防护、防洪排导等水土保持措施，消除水土流失隐患或者危害。
分句条件义务
-/
def check_184970c0b804_17 : Branch := ⟨.d, "生产建设项目停建、缓建或者停工、停产的", "生产建设单位", "对可能造成水土流失的裸露面、废弃的土、石、渣等采取覆盖、拦挡、坡面防护、防洪排导等水土保持措施，消除水土流失隐患或者危害", ""⟩
theorem rule_184970c0b804_17 (e) :
    evaluate check_184970c0b804_17 e = .opposed ↔ Violated check_184970c0b804_17 e :=
  conflict_iff _ _
example : tests check_184970c0b804_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十二条（节选）　任何单位和个人不得破坏、侵占水土保持设施，不得擅自占用、拆除水土保持设施或者改变其用途；
两项禁止
-/
def check_184970c0b804_22 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、侵占水土保持设施", "擅自占用、拆除水土保持设施或者改变其用途"⟩
theorem rule_184970c0b804_22 (e) :
    evaluate check_184970c0b804_22 e = .opposed ↔ Violated check_184970c0b804_22 e :=
  conflict_iff _ _
example : tests check_184970c0b804_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十五条（节选）　项目建设期间，生产建设单位应当在每季度的第一个月，向批准水土保持方案的同级水行政主管部门报送上季度的监测报告；
分句条件义务
-/
def check_184970c0b804_25 : Branch := ⟨.d, "项目建设期间", "生产建设单位", "在每季度的第一个月，向批准水土保持方案的同级水行政主管部门报送上季度的监测报告", ""⟩
theorem rule_184970c0b804_25 (e) :
    evaluate check_184970c0b804_25 e = .opposed ↔ Violated check_184970c0b804_25 e :=
  conflict_iff _ _
example : tests check_184970c0b804_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第七条（节选）　确需变更的，应当按照原规划编制程序报送审批、备案。
分句条件义务
-/
def check_0193af348d4b_7 : Branch := ⟨.d, "确需变更的", "", "按照原规划编制程序报送审批、备案", ""⟩
theorem rule_0193af348d4b_7 (e) :
    evaluate check_0193af348d4b_7 e = .opposed ↔ Violated check_0193af348d4b_7 e :=
  conflict_iff _ _
example : tests check_0193af348d4b_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
