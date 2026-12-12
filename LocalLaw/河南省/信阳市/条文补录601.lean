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

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十四条（节选）　评估时，应当听取业主、业主委员会、物业管理委员会和居（村）民委员会的意见。
分句条件义务
-/
def check_f56bef3f9b7c_34 : Branch := ⟨.d, "评估时", "", "听取业主、业主委员会、物业管理委员会和居（村）民委员会的意见", ""⟩
theorem rule_f56bef3f9b7c_34 (e) :
    evaluate check_f56bef3f9b7c_34 e = .opposed ↔ Violated check_f56bef3f9b7c_34 e :=
  conflict_iff _ _
example : tests check_f56bef3f9b7c_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第三十一条（节选）　任何单位和个人不得歪曲、贬损信阳毛尖茶文化，不得侵占、破坏列入信阳毛尖茶文化保护名录的文化资源。
两项禁止
-/
def check_c7aa218003b2_31 : Branch := ⟨.bb, "", "任何单位和个人", "歪曲、贬损信阳毛尖茶文化", "侵占、破坏列入信阳毛尖茶文化保护名录的文化资源"⟩
theorem rule_c7aa218003b2_31 (e) :
    evaluate check_c7aa218003b2_31 e = .opposed ↔ Violated check_c7aa218003b2_31 e :=
  conflict_iff _ _
example : tests check_c7aa218003b2_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十条（节选）　对实名举报的，应当及时予以答复。
分句条件义务
-/
def check_e96b4b3ef705_10 : Branch := ⟨.d, "对实名举报的", "", "及时予以答复", ""⟩
theorem rule_e96b4b3ef705_10 (e) :
    evaluate check_e96b4b3ef705_10 e = .opposed ↔ Violated check_e96b4b3ef705_10 e :=
  conflict_iff _ _
example : tests check_e96b4b3ef705_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第二十七条（节选）　任何单位和个人不得侵占、损坏或者擅自拆除、封闭环境卫生设施，不得擅自改变环境卫生设施的用途。
两项禁止
-/
def check_e96b4b3ef705_27 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损坏或者擅自拆除、封闭环境卫生设施", "擅自改变环境卫生设施的用途"⟩
theorem rule_e96b4b3ef705_27 (e) :
    evaluate check_e96b4b3ef705_27 e = .opposed ↔ Violated check_e96b4b3ef705_27 e :=
  conflict_iff _ _
example : tests check_e96b4b3ef705_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第九条（节选）　自然资源和规划部门组织编制控制性详细规划时，应当按照排水规划，明确排水管道的走向和排水设施的位置等控制性要求。
分句条件义务
-/
def check_667813961dc9_9 : Branch := ⟨.d, "自然资源和规划部门组织编制控制性详细规划时", "", "按照排水规划，明确排水管道的走向和排水设施的位置等控制性要求", ""⟩
theorem rule_667813961dc9_9 (e) :
    evaluate check_667813961dc9_9 e = .opposed ↔ Violated check_667813961dc9_9 e :=
  conflict_iff _ _
example : tests check_667813961dc9_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第十条（节选）　确需变更的，应当按照原审批程序报批并备案。
分句条件义务
-/
def check_413eaeab29a8_10 : Branch := ⟨.d, "确需变更的", "", "按照原审批程序报批并备案", ""⟩
theorem rule_413eaeab29a8_10 (e) :
    evaluate check_413eaeab29a8_10 e = .opposed ↔ Violated check_413eaeab29a8_10 e :=
  conflict_iff _ _
example : tests check_413eaeab29a8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十七条（节选）　经批准砍伐树木的，应当按照城市绿化行政主管部门确定的期限、地点、品种和规格补植，并确保成活；
条件下的两项义务
-/
def check_413eaeab29a8_27 : Branch := ⟨.dd, "经批准砍伐树木的", "", "按照城市绿化行政主管部门确定的期限、地点、品种和规格补植", "确保成活"⟩
theorem rule_413eaeab29a8_27 (e) :
    evaluate check_413eaeab29a8_27 e = .opposed ↔ Violated check_413eaeab29a8_27 e :=
  conflict_iff _ _
example : tests check_413eaeab29a8_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第二十九条（节选）　供水、供电、燃气、通信等单位因架设线路或者线路安全需要修剪树木的，应当告知绿化管理责任人，并在城市绿化行政主管部门指导下修剪；
条件下的两项义务
-/
def check_413eaeab29a8_29 : Branch := ⟨.dd, "供水、供电、燃气、通信等单位因架设线路或者线路安全需要修剪树木的", "", "告知绿化管理责任人", "在城市绿化行政主管部门指导下修剪"⟩
theorem rule_413eaeab29a8_29 (e) :
    evaluate check_413eaeab29a8_29 e = .opposed ↔ Violated check_413eaeab29a8_29 e :=
  conflict_iff _ _
example : tests check_413eaeab29a8_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市城市道路交通安全设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
原文节选
第十三条（节选）　公安机关交通管理部门发现机关、团体、企业、事业单位等管辖范围内允许社会机动车通行的道路的交通安全设施出现损坏、缺失或者存在安全隐患的，应当向管理维护单位发出整改通知书，责令其限期整改。
分句条件义务
-/
def check_946462194ae8_13 : Branch := ⟨.d, "公安机关交通管理部门发现机关、团体、企业、事业单位等管辖范围内允许社会机动车通行的道路的交通安全设施出现损坏、缺失或者存在安全隐患的", "", "向管理维护单位发出整改通知书，责令其限期整改", ""⟩
theorem rule_946462194ae8_13 (e) :
    evaluate check_946462194ae8_13 e = .opposed ↔ Violated check_946462194ae8_13 e :=
  conflict_iff _ _
example : tests check_946462194ae8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a
原文节选
第三十一条（节选）　政务服务部门不得为申请人指定或者变相指定中介服务机构，不得强制申请人接受中介服务。
两项禁止
-/
def check_1b4553b9c3f5_31 : Branch := ⟨.bb, "", "政务服务部门", "为申请人指定或者变相指定中介服务机构", "强制申请人接受中介服务"⟩
theorem rule_1b4553b9c3f5_31 (e) :
    evaluate check_1b4553b9c3f5_31 e = .opposed ↔ Violated check_1b4553b9c3f5_31 e :=
  conflict_iff _ _
example : tests check_1b4553b9c3f5_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第二十条（节选）　民宿建筑的消防安全技术措施不符合国家有关防火规范的，应当按照要求进行改造，完善消防安全技术措施。
分句条件义务
-/
def check_ab519164291f_20 : Branch := ⟨.d, "民宿建筑的消防安全技术措施不符合国家有关防火规范的", "", "按照要求进行改造，完善消防安全技术措施", ""⟩
theorem rule_ab519164291f_20 (e) :
    evaluate check_ab519164291f_20 e = .opposed ↔ Violated check_ab519164291f_20 e :=
  conflict_iff _ _
example : tests check_ab519164291f_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第七条（节选）　国家工作人员不得违反规定参与河道采砂经营活动，不得纵容、包庇河道采砂违法行为。
两项禁止
-/
def check_2438e3e147ed_7 : Branch := ⟨.bb, "", "国家工作人员", "违反规定参与河道采砂经营活动", "纵容、包庇河道采砂违法行为"⟩
theorem rule_2438e3e147ed_7 (e) :
    evaluate check_2438e3e147ed_7 e = .opposed ↔ Violated check_2438e3e147ed_7 e :=
  conflict_iff _ _
example : tests check_2438e3e147ed_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第十条（节选）　确需修改的，应当报原批准机关批准。
分句条件义务
-/
def check_2438e3e147ed_10 : Branch := ⟨.d, "确需修改的", "", "报原批准机关批准", ""⟩
theorem rule_2438e3e147ed_10 (e) :
    evaluate check_2438e3e147ed_10 e = .opposed ↔ Violated check_2438e3e147ed_10 e :=
  conflict_iff _ _
example : tests check_2438e3e147ed_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第二十二条（节选）　尚未登记公布为文物的不可移动红色资源进行保护修缮前，应当将保护修缮方案报所在地县（区）人民政府文化文物旅游主管部门批准，并报市人民政府文化文物旅游主管部门备案。
条件下的两项义务
-/
def check_9d14e8868137_22 : Branch := ⟨.dd, "尚未登记公布为文物的不可移动红色资源进行保护修缮前", "", "将保护修缮方案报所在地县（区）人民政府文化文物旅游主管部门批准", "报市人民政府文化文物旅游主管部门备案"⟩
theorem rule_9d14e8868137_22 (e) :
    evaluate check_9d14e8868137_22 e = .opposed ↔ Violated check_9d14e8868137_22 e :=
  conflict_iff _ _
example : tests check_9d14e8868137_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
