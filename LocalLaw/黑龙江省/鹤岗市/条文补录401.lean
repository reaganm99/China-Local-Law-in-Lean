import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十六条（节选）　举办单位应当制定活动方案，并征得公园广场行政主管部门、公安部门的同意。
并列义务
-/
def check_2908e4d3bf54_26 : Clause := .both "举办单位" "制定活动方案" "征得公园广场行政主管部门、公安部门的同意"
theorem rule_2908e4d3bf54_26 (f : Key → Fact) :
    evaluate check_2908e4d3bf54_26 f = .opposed ↔ Opposed check_2908e4d3bf54_26 f :=
  opposed_iff _ _
example : probes check_2908e4d3bf54_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第二十八条（节选）　发生突发事件需要进入公园广场避灾避险的，公园广场管理机构应当按照应急预案及时、有序引导避灾避险人员到指定的应急避护场所。
条件义务
-/
def check_2908e4d3bf54_28 : Clause := .duty "发生突发事件需要进入公园广场避灾避险的" "公园广场管理机构" "按照应急预案及时、有序引导避灾避险人员到指定的应急避护场所"
theorem rule_2908e4d3bf54_28 (f : Key → Fact) :
    evaluate check_2908e4d3bf54_28 f = .opposed ↔ Opposed check_2908e4d3bf54_28 f :=
  opposed_iff _ _
example : probes check_2908e4d3bf54_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第二十五条（节选）　建设单位应当同步建设，并在竣工后按照规定移交。
并列义务
-/
def check_f83da281729f_25 : Clause := .both "建设单位" "同步建设" "在竣工后按照规定移交"
theorem rule_f83da281729f_25 (f : Key → Fact) :
    evaluate check_f83da281729f_25 f = .opposed ↔ Opposed check_f83da281729f_25 f :=
  opposed_iff _ _
example : probes check_f83da281729f_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十五条（节选）　擅自改变规划条件的，市、县城乡规划主管部门不得核发建设用地规划许可证。
条件禁止
-/
def check_f83da281729f_35 : Clause := .ban "擅自改变规划条件的" "市、县城乡规划主管部门" "核发建设用地规划许可证"
theorem rule_f83da281729f_35 (f : Key → Fact) :
    evaluate check_f83da281729f_35 f = .opposed ↔ Opposed check_f83da281729f_35 f :=
  opposed_iff _ _
example : probes check_f83da281729f_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第三十八条（节选）　在城市、镇规划区内新建、扩建和改建建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向市、县城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_f83da281729f_38 : Clause := .duty "在城市、镇规划区内新建、扩建和改建建筑物、构筑物、道路、管线和其他工程建设的" "建设单位或者个人" "向市、县城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_f83da281729f_38 (f : Key → Fact) :
    evaluate check_f83da281729f_38 f = .opposed ↔ Opposed check_f83da281729f_38 f :=
  opposed_iff _ _
example : probes check_f83da281729f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第四十三条（节选）　在集体土地上进行农村村民个人住房建设的，村民应当向村民委员会提出个人建房申请。
条件义务
-/
def check_f83da281729f_43 : Clause := .duty "在集体土地上进行农村村民个人住房建设的" "村民" "向村民委员会提出个人建房申请"
theorem rule_f83da281729f_43 (f : Key → Fact) :
    evaluate check_f83da281729f_43 f = .opposed ↔ Opposed check_f83da281729f_43 f :=
  opposed_iff _ _
example : probes check_f83da281729f_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第四十六条（节选）　因变更规划许可内容给利害关系人合法权益造成损失的，申请变更的建设单位或者个人应当依法给予补偿。
条件义务
-/
def check_f83da281729f_46 : Clause := .duty "因变更规划许可内容给利害关系人合法权益造成损失的" "申请变更的建设单位或者个人" "依法给予补偿"
theorem rule_f83da281729f_46 (f : Key → Fact) :
    evaluate check_f83da281729f_46 f = .opposed ↔ Opposed check_f83da281729f_46 f :=
  opposed_iff _ _
example : probes check_f83da281729f_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城市供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65
原文节选
第十一条（节选）　其费用已经计入热费成本的，供热单位不得另行收费。
条件禁止
-/
def check_1231b0edbeaa_11 : Clause := .ban "其费用已经计入热费成本的" "供热单位" "另行收费"
theorem rule_1231b0edbeaa_11 (f : Key → Fact) :
    evaluate check_1231b0edbeaa_11 f = .opposed ↔ Opposed check_1231b0edbeaa_11 f :=
  opposed_iff _ _
example : probes check_1231b0edbeaa_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十二条（节选）　新建、改建、扩建项目按照规定需要配建城市公厕的，应当按照国家规定标准修建。
条件义务
-/
def check_1f9db7944e8a_12 : Clause := .duty "新建、改建、扩建项目按照规定需要配建城市公厕的" "" "按照国家规定标准修建"
theorem rule_1f9db7944e8a_12 (f : Key → Fact) :
    evaluate check_1f9db7944e8a_12 f = .opposed ↔ Opposed check_1f9db7944e8a_12 f :=
  opposed_iff _ _
example : probes check_1f9db7944e8a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第十四条（节选）　因客观条件无法增加停车资源的，市、县（区）人民政府应当逐步就近组织建设公共停车场、划设道路潮汐停车位。
条件义务
-/
def check_c95a34ffa890_14 : Clause := .duty "因客观条件无法增加停车资源的" "市、县（区）人民政府" "逐步就近组织建设公共停车场、划设道路潮汐停车位"
theorem rule_c95a34ffa890_14 (f : Key → Fact) :
    evaluate check_c95a34ffa890_14 f = .opposed ↔ Opposed check_c95a34ffa890_14 f :=
  opposed_iff _ _
example : probes check_c95a34ffa890_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第十六条（节选）　出租房屋存在火灾隐患的，应当由出租人及时消除。
条件义务
-/
def check_c95a34ffa890_16 : Clause := .duty "出租房屋存在火灾隐患的" "" "由出租人及时消除"
theorem rule_c95a34ffa890_16 (f : Key → Fact) :
    evaluate check_c95a34ffa890_16 f = .opposed ↔ Opposed check_c95a34ffa890_16 f :=
  opposed_iff _ _
example : probes check_c95a34ffa890_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第十二条（节选）　施工单位应当在施工完成后及时将建筑垃圾清运完毕，并清洁路面。
并列义务
-/
def check_2c926536c027_12 : Clause := .both "施工单位" "在施工完成后及时将建筑垃圾清运完毕" "清洁路面"
theorem rule_2c926536c027_12 (f : Key → Fact) :
    evaluate check_2c926536c027_12 f = .opposed ↔ Opposed check_2c926536c027_12 f :=
  opposed_iff _ _
example : probes check_2c926536c027_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十七条（节选）　市、县人民政府应当组织河道管理范围划界，并向社会公布。
并列义务
-/
def check_b1c99735ff53_17 : Clause := .both "市、县人民政府" "组织河道管理范围划界" "向社会公布"
theorem rule_b1c99735ff53_17 (f : Key → Fact) :
    evaluate check_b1c99735ff53_17 f = .opposed ↔ Opposed check_b1c99735ff53_17 f :=
  opposed_iff _ _
example : probes check_b1c99735ff53_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第十八条（节选）　市、县（区）人民政府应当根据公布的河道管理范围和河道名录埋设界桩，并设立河长公示牌。
并列义务
-/
def check_b1c99735ff53_18 : Clause := .both "市、县（区）人民政府" "根据公布的河道管理范围和河道名录埋设界桩" "设立河长公示牌"
theorem rule_b1c99735ff53_18 (f : Key → Fact) :
    evaluate check_b1c99735ff53_18 f = .opposed ↔ Opposed check_b1c99735ff53_18 f :=
  opposed_iff _ _
example : probes check_b1c99735ff53_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十条（节选）　单位和个人对河道堤防、护岸和其他涉河水利工程设施等造成损害或者造成河道淤积的，应当负责修复、清淤或者承担修复、清淤费用。
条件义务
-/
def check_b1c99735ff53_20 : Clause := .duty "单位和个人对河道堤防、护岸和其他涉河水利工程设施等造成损害或者造成河道淤积的" "" "负责修复、清淤或者承担修复、清淤费用"
theorem rule_b1c99735ff53_20 (f : Key → Fact) :
    evaluate check_b1c99735ff53_20 f = .opposed ↔ Opposed check_b1c99735ff53_20 f :=
  opposed_iff _ _
example : probes check_b1c99735ff53_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
