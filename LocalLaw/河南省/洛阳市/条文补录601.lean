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

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第十八条（节选）　任何单位和个人不得假冒专利，不得故意为假冒专利行为提供便利条件。
两项禁止
-/
def check_a1bbd7e17e95_18 : Branch := ⟨.bb, "", "任何单位和个人", "假冒专利", "故意为假冒专利行为提供便利条件"⟩
theorem rule_a1bbd7e17e95_18 (e) :
    evaluate check_a1bbd7e17e95_18 e = .opposed ↔ Violated check_a1bbd7e17e95_18 e :=
  conflict_iff _ _
example : tests check_a1bbd7e17e95_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十七条（节选）　排污单位应当保证水污染防治设施正常运行，不得擅自停用、闲置或者拆除。
义务与禁止
-/
def check_935c4c01bb83_17 : Branch := ⟨.db, "", "排污单位", "保证水污染防治设施正常运行", "擅自停用、闲置或者拆除"⟩
theorem rule_935c4c01bb83_17 (e) :
    evaluate check_935c4c01bb83_17 e = .opposed ↔ Violated check_935c4c01bb83_17 e :=
  conflict_iff _ _
example : tests check_935c4c01bb83_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第三十二条（节选）　河道采砂作业结束后，采砂单位或者个人应当按照规定对作业现场进行清理、平整，并负责限期恢复废弃作业场所的地貌和植被。
条件下的两项义务
-/
def check_935c4c01bb83_32 : Branch := ⟨.dd, "河道采砂作业结束后", "采砂单位或者个人", "按照规定对作业现场进行清理、平整", "负责限期恢复废弃作业场所的地貌和植被"⟩
theorem rule_935c4c01bb83_32 (e) :
    evaluate check_935c4c01bb83_32 e = .opposed ↔ Violated check_935c4c01bb83_32 e :=
  conflict_iff _ _
example : tests check_935c4c01bb83_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第三十七条（节选）　任何单位和个人对河道、堤防、护岸等水工程设施造成损坏的，应当负责修复；
分句条件义务
-/
def check_935c4c01bb83_37 : Branch := ⟨.d, "任何单位和个人对河道、堤防、护岸等水工程设施造成损坏的", "", "负责修复", ""⟩
theorem rule_935c4c01bb83_37 (e) :
    evaluate check_935c4c01bb83_37 e = .opposed ↔ Violated check_935c4c01bb83_37 e :=
  conflict_iff _ _
example : tests check_935c4c01bb83_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十三条（节选）　造成业主损失的，应当赔偿损失。
分句条件义务
-/
def check_f5f9713e0230_43 : Branch := ⟨.d, "造成业主损失的", "", "赔偿损失", ""⟩
theorem rule_f5f9713e0230_43 (e) :
    evaluate check_f5f9713e0230_43 e = .opposed ↔ Violated check_f5f9713e0230_43 e :=
  conflict_iff _ _
example : tests check_f5f9713e0230_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第五十四条（节选）　评估时，应当听取业主、业主委员会、物业管理委员会、社区党组织和居（村）民委员会的意见。
分句条件义务
-/
def check_f5f9713e0230_54 : Branch := ⟨.d, "评估时", "", "听取业主、业主委员会、物业管理委员会、社区党组织和居（村）民委员会的意见", ""⟩
theorem rule_f5f9713e0230_54 (e) :
    evaluate check_f5f9713e0230_54 e = .opposed ↔ Violated check_f5f9713e0230_54 e :=
  conflict_iff _ _
example : tests check_f5f9713e0230_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第九条（节选）　确需变更的，应当报原批准机关审批。
分句条件义务
-/
def check_baf0b35fe86c_9 : Branch := ⟨.d, "确需变更的", "", "报原批准机关审批", ""⟩
theorem rule_baf0b35fe86c_9 (e) :
    evaluate check_baf0b35fe86c_9 e = .opposed ↔ Violated check_baf0b35fe86c_9 e :=
  conflict_iff _ _
example : tests check_baf0b35fe86c_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第九条（节选）　相关部门接到举报和投诉后，应当及时处理，并对举报人、投诉人的相关信息予以保密。
条件下的两项义务
-/
def check_9b3fd1a20095_9 : Branch := ⟨.dd, "相关部门接到举报和投诉后", "", "及时处理", "对举报人、投诉人的相关信息予以保密"⟩
theorem rule_9b3fd1a20095_9 (e) :
    evaluate check_9b3fd1a20095_9 e = .opposed ↔ Violated check_9b3fd1a20095_9 e :=
  conflict_iff _ _
example : tests check_9b3fd1a20095_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十条（节选）　保护规划依照法律、法规以及有关规定报批后，不得擅自调整；
分句条件禁止
-/
def check_1729a8f7a203_20 : Branch := ⟨.b, "保护规划依照法律、法规以及有关规定报批后", "", "擅自调整", ""⟩
theorem rule_1729a8f7a203_20 (e) :
    evaluate check_1729a8f7a203_20 e = .opposed ↔ Violated check_1729a8f7a203_20 e :=
  conflict_iff _ _
example : tests check_1729a8f7a203_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十二条（节选）　发现古树名木生长状况不良或者环境状况影响古树名木生长的，应当提出救治措施，并监督实施。
条件下的两项义务
-/
def check_e841f9f58b3b_12 : Branch := ⟨.dd, "发现古树名木生长状况不良或者环境状况影响古树名木生长的", "", "提出救治措施", "监督实施"⟩
theorem rule_e841f9f58b3b_12 (e) :
    evaluate check_e841f9f58b3b_12 e = .opposed ↔ Violated check_e841f9f58b3b_12 e :=
  conflict_iff _ _
example : tests check_e841f9f58b3b_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十四条（节选）　建设项目涉及古树名木的，建设单位应当制订保护方案；
分句条件义务
-/
def check_e841f9f58b3b_14 : Branch := ⟨.d, "建设项目涉及古树名木的", "建设单位", "制订保护方案", ""⟩
theorem rule_e841f9f58b3b_14 (e) :
    evaluate check_e841f9f58b3b_14 e = .opposed ↔ Violated check_e841f9f58b3b_14 e :=
  conflict_iff _ _
example : tests check_e841f9f58b3b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十四条（节选）　乡规划在报送审批前，应当经乡人民代表大会审议；
分句条件义务
-/
def check_a3a759068a4b_14 : Branch := ⟨.d, "乡规划在报送审批前", "", "经乡人民代表大会审议", ""⟩
theorem rule_a3a759068a4b_14 (e) :
    evaluate check_a3a759068a4b_14 e = .opposed ↔ Violated check_a3a759068a4b_14 e :=
  conflict_iff _ _
example : tests check_a3a759068a4b_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十四条（节选）　城乡规划主管部门经审查认为符合城乡规划的，应当在法定期限内核发建设项目选址意见书；
分句条件义务
-/
def check_a3a759068a4b_24 : Branch := ⟨.d, "城乡规划主管部门经审查认为符合城乡规划的", "", "在法定期限内核发建设项目选址意见书", ""⟩
theorem rule_a3a759068a4b_24 (e) :
    evaluate check_a3a759068a4b_24 e = .opposed ↔ Violated check_a3a759068a4b_24 e :=
  conflict_iff _ _
example : tests check_a3a759068a4b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第二十六条（节选）　经审查符合规划要求的，市、县人民政府城乡规划主管部门应当在法定期限内核发建设用地规划许可证；
分句条件义务
-/
def check_a3a759068a4b_26 : Branch := ⟨.d, "经审查符合规划要求的", "市、县人民政府城乡规划主管部门", "在法定期限内核发建设用地规划许可证", ""⟩
theorem rule_a3a759068a4b_26 (e) :
    evaluate check_a3a759068a4b_26 e = .opposed ↔ Violated check_a3a759068a4b_26 e :=
  conflict_iff _ _
example : tests check_a3a759068a4b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第四十条（节选）　有条件的，应当配套建设地下公共管沟。
分句条件义务
-/
def check_a3a759068a4b_40 : Branch := ⟨.d, "有条件的", "", "配套建设地下公共管沟", ""⟩
theorem rule_a3a759068a4b_40 (e) :
    evaluate check_a3a759068a4b_40 e = .opposed ↔ Violated check_a3a759068a4b_40 e :=
  conflict_iff _ _
example : tests check_a3a759068a4b_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十条（节选）　被监督检查的单位和个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_a3a759068a4b_50 : Branch := ⟨.db, "", "被监督检查的单位和个人", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_a3a759068a4b_50 (e) :
    evaluate check_a3a759068a4b_50 e = .opposed ↔ Violated check_a3a759068a4b_50 e :=
  conflict_iff _ _
example : tests check_a3a759068a4b_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十条（节选）　确需变更的，应当按照规定程序报经批准。
分句条件义务
-/
def check_f26ccb379476_10 : Branch := ⟨.d, "确需变更的", "", "按照规定程序报经批准", ""⟩
theorem rule_f26ccb379476_10 (e) :
    evaluate check_f26ccb379476_10 e = .opposed ↔ Violated check_f26ccb379476_10 e :=
  conflict_iff _ _
example : tests check_f26ccb379476_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十八条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_093afb1bf54f_18 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_093afb1bf54f_18 (e) :
    evaluate check_093afb1bf54f_18 e = .opposed ↔ Violated check_093afb1bf54f_18 e :=
  conflict_iff _ _
example : tests check_093afb1bf54f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十九条（节选）　利用城市河渠开办旅游项目或者从事其他利用活动的，应当向社会公告，并征求社会公众、专家、相关单位等方面的意见；
条件下的两项义务
-/
def check_cb13cb02385b_19 : Branch := ⟨.dd, "利用城市河渠开办旅游项目或者从事其他利用活动的", "", "向社会公告", "征求社会公众、专家、相关单位等方面的意见"⟩
theorem rule_cb13cb02385b_19 (e) :
    evaluate check_cb13cb02385b_19 e = .opposed ↔ Violated check_cb13cb02385b_19 e :=
  conflict_iff _ _
example : tests check_cb13cb02385b_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十五条（节选）　城镇污水集中处理设施维护运营单位新建、改建、扩建入河排污口的，应当按照设置程序，报有管辖权的生态环境主管部门审批。
分句条件义务
-/
def check_cb13cb02385b_25 : Branch := ⟨.d, "城镇污水集中处理设施维护运营单位新建、改建、扩建入河排污口的", "", "按照设置程序，报有管辖权的生态环境主管部门审批", ""⟩
theorem rule_cb13cb02385b_25 (e) :
    evaluate check_cb13cb02385b_25 e = .opposed ↔ Violated check_cb13cb02385b_25 e :=
  conflict_iff _ _
example : tests check_cb13cb02385b_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第二十八条（节选）　电力、通讯、照明、有线电视、交通等单位因架设线路或者线路安全需要修剪树木的，应当经养护管理单位同意，并在绿化专业单位指导下修剪；
条件下的两项义务
-/
def check_c00ed16539d1_28 : Branch := ⟨.dd, "电力、通讯、照明、有线电视、交通等单位因架设线路或者线路安全需要修剪树木的", "", "经养护管理单位同意", "在绿化专业单位指导下修剪"⟩
theorem rule_c00ed16539d1_28 (e) :
    evaluate check_c00ed16539d1_28 e = .opposed ↔ Violated check_c00ed16539d1_28 e :=
  conflict_iff _ _
example : tests check_c00ed16539d1_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十条（节选）　确需变更的，应当按照规定程序报批。
分句条件义务
-/
def check_cbeff2c52096_10 : Branch := ⟨.d, "确需变更的", "", "按照规定程序报批", ""⟩
theorem rule_cbeff2c52096_10 (e) :
    evaluate check_cbeff2c52096_10 e = .opposed ↔ Violated check_cbeff2c52096_10 e :=
  conflict_iff _ _
example : tests check_cbeff2c52096_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十七条（节选）　城市轨道交通沿线及设施周边用地尚未出让或者划拨的，市自然资源和规划主管部门应当将整体设计要求纳入规划条件；
分句条件义务
-/
def check_cbeff2c52096_17 : Branch := ⟨.d, "城市轨道交通沿线及设施周边用地尚未出让或者划拨的", "市自然资源和规划主管部门", "将整体设计要求纳入规划条件", ""⟩
theorem rule_cbeff2c52096_17 (e) :
    evaluate check_cbeff2c52096_17 e = .opposed ↔ Violated check_cbeff2c52096_17 e :=
  conflict_iff _ _
example : tests check_cbeff2c52096_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第三十七条（节选）　城市轨道交通经营单位应当执行市人民政府确定的票价，不得擅自调整。
义务与禁止
-/
def check_cbeff2c52096_37 : Branch := ⟨.db, "", "城市轨道交通经营单位", "执行市人民政府确定的票价", "擅自调整"⟩
theorem rule_cbeff2c52096_37 (e) :
    evaluate check_cbeff2c52096_37 e = .opposed ↔ Violated check_cbeff2c52096_37 e :=
  conflict_iff _ _
example : tests check_cbeff2c52096_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第三十八条（节选）　乘客超站乘车的，应当补交超过部分的票款。
分句条件义务
-/
def check_cbeff2c52096_38 : Branch := ⟨.d, "乘客超站乘车的", "", "补交超过部分的票款", ""⟩
theorem rule_cbeff2c52096_38 (e) :
    evaluate check_cbeff2c52096_38 e = .opposed ↔ Violated check_cbeff2c52096_38 e :=
  conflict_iff _ _
example : tests check_cbeff2c52096_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十六条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_93b9ec6be6c3_26 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_93b9ec6be6c3_26 (e) :
    evaluate check_93b9ec6be6c3_26 e = .opposed ↔ Violated check_93b9ec6be6c3_26 e :=
  conflict_iff _ _
example : tests check_93b9ec6be6c3_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三十条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡并采取覆盖、喷淋等有效覆盖措施防治扬尘污染。
分句条件义务
-/
def check_93b9ec6be6c3_30 : Branch := ⟨.d, "不能密闭的", "", "设置不低于堆放物高度的严密围挡并采取覆盖、喷淋等有效覆盖措施防治扬尘污染", ""⟩
theorem rule_93b9ec6be6c3_30 (e) :
    evaluate check_93b9ec6be6c3_30 e = .opposed ↔ Violated check_93b9ec6be6c3_30 e :=
  conflict_iff _ _
example : tests check_93b9ec6be6c3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十条（节选）　市发展改革行政主管部门在审批可行性研究报告前，应当委托具备相应资质的独立咨询机构或者组织有关专家进行评估；
分句条件义务
-/
def check_7af87f512e5e_10 : Branch := ⟨.d, "市发展改革行政主管部门在审批可行性研究报告前", "", "委托具备相应资质的独立咨询机构或者组织有关专家进行评估", ""⟩
theorem rule_7af87f512e5e_10 (e) :
    evaluate check_7af87f512e5e_10 e = .opposed ↔ Violated check_7af87f512e5e_10 e :=
  conflict_iff _ _
example : tests check_7af87f512e5e_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第二十八条（节选）　任何单位和个人不得擅自在旅游景区内摆摊、设点和出租景观，不得尾随、纠缠、胁迫、欺骗旅游者购买商品或者接受有偿服务。
两项禁止
-/
def check_e01f23aefe45_28 : Branch := ⟨.bb, "", "任何单位和个人", "擅自在旅游景区内摆摊、设点和出租景观", "尾随、纠缠、胁迫、欺骗旅游者购买商品或者接受有偿服务"⟩
theorem rule_e01f23aefe45_28 (e) :
    evaluate check_e01f23aefe45_28 e = .opposed ↔ Violated check_e01f23aefe45_28 e :=
  conflict_iff _ _
example : tests check_e01f23aefe45_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十条（节选）　取水单位和个人应当依照取水许可证的规定取水，不得擅自变更取水许可事项。
义务与禁止
-/
def check_a9d4d3f23301_20 : Branch := ⟨.db, "", "取水单位和个人", "依照取水许可证的规定取水", "擅自变更取水许可事项"⟩
theorem rule_a9d4d3f23301_20 (e) :
    evaluate check_a9d4d3f23301_20 e = .opposed ↔ Violated check_a9d4d3f23301_20 e :=
  conflict_iff _ _
example : tests check_a9d4d3f23301_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十四条（节选）　取用地热水、矿泉水资源的单位和个人应当按照批准的用途使用地热水、矿泉水，不得转供或者擅自改变用途。
义务与禁止
-/
def check_a9d4d3f23301_24 : Branch := ⟨.db, "", "取用地热水、矿泉水资源的单位和个人", "按照批准的用途使用地热水、矿泉水", "转供或者擅自改变用途"⟩
theorem rule_a9d4d3f23301_24 (e) :
    evaluate check_a9d4d3f23301_24 e = .opposed ↔ Violated check_a9d4d3f23301_24 e :=
  conflict_iff _ _
example : tests check_a9d4d3f23301_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第二十五条（节选）　疏干排水为污水的，应当向生态环境部门申请办理排污许可证；
分句条件义务
-/
def check_a9d4d3f23301_25 : Branch := ⟨.d, "疏干排水为污水的", "", "向生态环境部门申请办理排污许可证", ""⟩
theorem rule_a9d4d3f23301_25 (e) :
    evaluate check_a9d4d3f23301_25 e = .opposed ↔ Violated check_a9d4d3f23301_25 e :=
  conflict_iff _ _
example : tests check_a9d4d3f23301_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三十一条（节选）　接到举报后，林业主管部门或者其他湿地保护管理部门应当及时查处，并对举报人的信息予以保密。
条件下的两项义务
-/
def check_feaebb307d06_31 : Branch := ⟨.dd, "接到举报后", "林业主管部门或者其他湿地保护管理部门", "及时查处", "对举报人的信息予以保密"⟩
theorem rule_feaebb307d06_31 (e) :
    evaluate check_feaebb307d06_31 e = .opposed ↔ Violated check_feaebb307d06_31 e :=
  conflict_iff _ _
example : tests check_feaebb307d06_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十条（节选）　停车泊位不足的，应当及时改建或者扩建；
分句条件义务
-/
def check_1a070ede4f66_10 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_1a070ede4f66_10 (e) :
    evaluate check_1a070ede4f66_10 e = .opposed ↔ Violated check_1a070ede4f66_10 e :=
  conflict_iff _ _
example : tests check_1a070ede4f66_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第二十五条（节选）　运输渣土、垃圾、煤炭、预拌混凝土等散装、流体物品的机动车在城市区道路上通行时，应当做到密闭运输，并且按照公安机关交通管理部门指定的时间、路线行驶。
条件下的两项义务
-/
def check_1a070ede4f66_25 : Branch := ⟨.dd, "运输渣土、垃圾、煤炭、预拌混凝土等散装、流体物品的机动车在城市区道路上通行时", "", "做到密闭运输", "按照公安机关交通管理部门指定的时间、路线行驶"⟩
theorem rule_1a070ede4f66_25 (e) :
    evaluate check_1a070ede4f66_25 e = .opposed ↔ Violated check_1a070ede4f66_25 e :=
  conflict_iff _ _
example : tests check_1a070ede4f66_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第二十六条（节选）　多辆公共汽车同时进入同一个站点停靠的，应当依次进站，并且按照停靠的先后顺序依次离站。
条件下的两项义务
-/
def check_1a070ede4f66_26 : Branch := ⟨.dd, "多辆公共汽车同时进入同一个站点停靠的", "", "依次进站", "按照停靠的先后顺序依次离站"⟩
theorem rule_1a070ede4f66_26 (e) :
    evaluate check_1a070ede4f66_26 e = .opposed ↔ Violated check_1a070ede4f66_26 e :=
  conflict_iff _ _
example : tests check_1a070ede4f66_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十五条（节选）　医疗机构应当及时抢救道路交通事故受伤人员，不得因未及时支付抢救费用而拖延救治。
义务与禁止
-/
def check_1a070ede4f66_35 : Branch := ⟨.db, "", "医疗机构", "及时抢救道路交通事故受伤人员", "因未及时支付抢救费用而拖延救治"⟩
theorem rule_1a070ede4f66_35 (e) :
    evaluate check_1a070ede4f66_35 e = .opposed ↔ Violated check_1a070ede4f66_35 e :=
  conflict_iff _ _
example : tests check_1a070ede4f66_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三十八条（节选）　有争议的，应当立即报警。
分句条件义务
-/
def check_1a070ede4f66_38 : Branch := ⟨.d, "有争议的", "", "立即报警", ""⟩
theorem rule_1a070ede4f66_38 (e) :
    evaluate check_1a070ede4f66_38 e = .opposed ↔ Violated check_1a070ede4f66_38 e :=
  conflict_iff _ _
example : tests check_1a070ede4f66_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文节选
第十二条（节选）　在隋唐洛阳城遗址建设控制地带内进行工程建设时，应当符合隋唐洛阳城遗址保护规划，不得破坏隋唐洛阳城遗址的环境风貌。
条件下的义务与禁止
-/
def check_8c0e0afa0314_12 : Branch := ⟨.db, "在隋唐洛阳城遗址建设控制地带内进行工程建设时", "", "符合隋唐洛阳城遗址保护规划", "破坏隋唐洛阳城遗址的环境风貌"⟩
theorem rule_8c0e0afa0314_12 (e) :
    evaluate check_8c0e0afa0314_12 e = .opposed ↔ Violated check_8c0e0afa0314_12 e :=
  conflict_iff _ _
example : tests check_8c0e0afa0314_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第二十一条（节选）　代收热费的单位不得向热用户收取手续费等额外费用，不得设置限制条件。
两项禁止
-/
def check_1a591a385af0_21 : Branch := ⟨.bb, "", "代收热费的单位", "向热用户收取手续费等额外费用", "设置限制条件"⟩
theorem rule_1a591a385af0_21 (e) :
    evaluate check_1a591a385af0_21 e = .opposed ↔ Violated check_1a591a385af0_21 e :=
  conflict_iff _ _
example : tests check_1a591a385af0_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十一条（节选）　破坏或者影响龙门石窟历史风貌的，应当逐步拆迁或者改造。
分句条件义务
-/
def check_6b80aebe99ad_11 : Branch := ⟨.d, "破坏或者影响龙门石窟历史风貌的", "", "逐步拆迁或者改造", ""⟩
theorem rule_6b80aebe99ad_11 (e) :
    evaluate check_6b80aebe99ad_11 e = .opposed ↔ Violated check_6b80aebe99ad_11 e :=
  conflict_iff _ _
example : tests check_6b80aebe99ad_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第十二条（节选）　已经建设的，应当按照《洛阳龙门风景名胜区总体规划》逐步迁出，并依法给予补偿。
条件下的两项义务
-/
def check_6b80aebe99ad_12 : Branch := ⟨.dd, "已经建设的", "", "按照《洛阳龙门风景名胜区总体规划》逐步迁出", "依法给予补偿"⟩
theorem rule_6b80aebe99ad_12 (e) :
    evaluate check_6b80aebe99ad_12 e = .opposed ↔ Violated check_6b80aebe99ad_12 e :=
  conflict_iff _ _
example : tests check_6b80aebe99ad_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
