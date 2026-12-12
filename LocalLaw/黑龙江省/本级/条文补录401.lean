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

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第三十条（节选）　对符合要求的，有关部门应当予以受理。
条件义务
-/
def check_ff926fcc50f5_30 : Clause := .duty "对符合要求的" "有关部门" "予以受理"
theorem rule_ff926fcc50f5_30 (f : Key → Fact) :
    evaluate check_ff926fcc50f5_30 f = .opposed ↔ Opposed check_ff926fcc50f5_30 f :=
  opposed_iff _ _
example : probes check_ff926fcc50f5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十二条（节选）　在一般区内设置疗养机构或者依法从事个体疗养服务的，应当经管委会审核批准。
条件义务
-/
def check_c8471662bcb3_22 : Clause := .duty "在一般区内设置疗养机构或者依法从事个体疗养服务的" "" "经管委会审核批准"
theorem rule_c8471662bcb3_22 (f : Key → Fact) :
    evaluate check_c8471662bcb3_22 f = .opposed ↔ Opposed check_c8471662bcb3_22 f :=
  opposed_iff _ _
example : probes check_c8471662bcb3_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第十条（节选）　常务委员会接受辞职的，应当报省人民代表大会备案。
条件义务
-/
def check_0637f9d1bc83_10 : Clause := .duty "常务委员会接受辞职的" "" "报省人民代表大会备案"
theorem rule_0637f9d1bc83_10 (f : Key → Fact) :
    evaluate check_0637f9d1bc83_10 f = .opposed ↔ Opposed check_0637f9d1bc83_10 f :=
  opposed_iff _ _
example : probes check_0637f9d1bc83_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第二十条（节选）　省人民政府及其有关部门未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
条件义务
-/
def check_56ec4f7d4708_20 : Clause := .duty "省人民政府及其有关部门未能在期限内作出配套的具体规定的" "" "向常务委员会书面说明情况"
theorem rule_56ec4f7d4708_20 (f : Key → Fact) :
    evaluate check_56ec4f7d4708_20 f = .opposed ↔ Opposed check_56ec4f7d4708_20 f :=
  opposed_iff _ _
example : probes check_56ec4f7d4708_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十一条（节选）　报请批准的自治条例、单行条例涉及对法律法规作出变通规定的，应当作出具体说明。
条件义务
-/
def check_56ec4f7d4708_51 : Clause := .duty "报请批准的自治条例、单行条例涉及对法律法规作出变通规定的" "" "作出具体说明"
theorem rule_56ec4f7d4708_51 (f : Key → Fact) :
    evaluate check_56ec4f7d4708_51 f = .opposed ↔ Opposed check_56ec4f7d4708_51 f :=
  opposed_iff _ _
example : probes check_56ec4f7d4708_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第五十二条（节选）　需要由省人民代表大会有关专门委员会或者常务委员会工作机构协助的，应当予以协助。
条件义务
-/
def check_56ec4f7d4708_52 : Clause := .duty "需要由省人民代表大会有关专门委员会或者常务委员会工作机构协助的" "" "予以协助"
theorem rule_56ec4f7d4708_52 (f : Key → Fact) :
    evaluate check_56ec4f7d4708_52 f = .opposed ↔ Opposed check_56ec4f7d4708_52 f :=
  opposed_iff _ _
example : probes check_56ec4f7d4708_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十四条（节选）　有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的，应当给予反馈。
条件义务
-/
def check_56ec4f7d4708_64 : Clause := .duty "有关专门委员会的审议意见和常务委员会组成人员的重要意见未被采纳的" "" "给予反馈"
theorem rule_56ec4f7d4708_64 (f : Key → Fact) :
    evaluate check_56ec4f7d4708_64 f = .opposed ↔ Opposed check_56ec4f7d4708_64 f :=
  opposed_iff _ _
example : probes check_56ec4f7d4708_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第二十四条（节选）　常务委员会组成人员严重违反本守则的，应当向主任会议作出书面检查。
条件义务
-/
def check_f951edc41cab_24 : Clause := .duty "常务委员会组成人员严重违反本守则的" "" "向主任会议作出书面检查"
theorem rule_f951edc41cab_24 (f : Key → Fact) :
    evaluate check_f951edc41cab_24 f = .opposed ↔ Opposed check_f951edc41cab_24 f :=
  opposed_iff _ _
example : probes check_f951edc41cab_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十八条（节选）　在专门委员会会议上答复的，专门委员会应当向常务委员会或者主任会议提出报告。
条件义务
-/
def check_7e6495edd671_48 : Clause := .duty "在专门委员会会议上答复的" "专门委员会" "向常务委员会或者主任会议提出报告"
theorem rule_7e6495edd671_48 (f : Key → Fact) :
    evaluate check_7e6495edd671_48 f = .opposed ↔ Opposed check_7e6495edd671_48 f :=
  opposed_iff _ _
example : probes check_7e6495edd671_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第十八条（节选）　主任不能出席会议的，应当委托副主任召集。
条件义务
-/
def check_812790524f39_18 : Clause := .duty "主任不能出席会议的" "" "委托副主任召集"
theorem rule_812790524f39_18 (f : Key → Fact) :
    evaluate check_812790524f39_18 f = .opposed ↔ Opposed check_812790524f39_18 f :=
  opposed_iff _ _
example : probes check_812790524f39_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第二十四条（节选）　因健康情况或者其他原因不能列席的，应当按照规定请假。
条件义务
-/
def check_812790524f39_24 : Clause := .duty "因健康情况或者其他原因不能列席的" "" "按照规定请假"
theorem rule_812790524f39_24 (f : Key → Fact) :
    evaluate check_812790524f39_24 f = .opposed ↔ Opposed check_812790524f39_24 f :=
  opposed_iff _ _
example : probes check_812790524f39_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第五十七条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_812790524f39_57 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_812790524f39_57 (f : Key → Fact) :
    evaluate check_812790524f39_57 f = .opposed ↔ Opposed check_812790524f39_57 f :=
  opposed_iff _ _
example : probes check_812790524f39_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第六十条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_812790524f39_60 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_812790524f39_60 (f : Key → Fact) :
    evaluate check_812790524f39_60 f = .opposed ↔ Opposed check_812790524f39_60 f :=
  opposed_iff _ _
example : probes check_812790524f39_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第十四条（节选）　承办单位应当按照规定时限办结，并将办理结果向当事人和政务服务便民热线反馈。
并列义务
-/
def check_d525f3e32ae3_14 : Clause := .both "承办单位" "按照规定时限办结" "将办理结果向当事人和政务服务便民热线反馈"
theorem rule_d525f3e32ae3_14 (f : Key → Fact) :
    evaluate check_d525f3e32ae3_14 f = .opposed ↔ Opposed check_d525f3e32ae3_14 f :=
  opposed_iff _ _
example : probes check_d525f3e32ae3_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第五十一条（节选）　县级以上人民政府和有关部门应当推广以金融机构保函替代现金缴纳涉企保证金，并在相关规范和办事指南中予以明确。
并列义务
-/
def check_d525f3e32ae3_51 : Clause := .both "县级以上人民政府和有关部门" "推广以金融机构保函替代现金缴纳涉企保证金" "在相关规范和办事指南中予以明确"
theorem rule_d525f3e32ae3_51 (f : Key → Fact) :
    evaluate check_d525f3e32ae3_51 f = .opposed ↔ Opposed check_d525f3e32ae3_51 f :=
  opposed_iff _ _
example : probes check_d525f3e32ae3_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第五十五条（节选）　未按照约定期限还款的，应当依法承担相应责任。
条件义务
-/
def check_d525f3e32ae3_55 : Clause := .duty "未按照约定期限还款的" "" "依法承担相应责任"
theorem rule_d525f3e32ae3_55 (f : Key → Fact) :
    evaluate check_d525f3e32ae3_55 f = .opposed ↔ Opposed check_d525f3e32ae3_55 f :=
  opposed_iff _ _
example : probes check_d525f3e32ae3_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第七十七条（节选）　同一部门对同一市场主体实施多项检查的，应当合并进行。
条件义务
-/
def check_d525f3e32ae3_77 : Clause := .duty "同一部门对同一市场主体实施多项检查的" "" "合并进行"
theorem rule_d525f3e32ae3_77 (f : Key → Fact) :
    evaluate check_d525f3e32ae3_77 f = .opposed ↔ Opposed check_d525f3e32ae3_77 f :=
  opposed_iff _ _
example : probes check_d525f3e32ae3_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第十四条（节选）　建设单位应当按照有关要求提供相关资料，并承担召开首次业主大会会议所需费用。
并列义务
-/
def check_e2ed5c52b1e0_14 : Clause := .both "建设单位" "按照有关要求提供相关资料" "承担召开首次业主大会会议所需费用"
theorem rule_e2ed5c52b1e0_14 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_14 f = .opposed ↔ Opposed check_e2ed5c52b1e0_14 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十条（节选）　阻碍、拒绝进入的，物业服务人应当提供免费的代投递服务。
条件义务
-/
def check_e2ed5c52b1e0_40 : Clause := .duty "阻碍、拒绝进入的" "物业服务人" "提供免费的代投递服务"
theorem rule_e2ed5c52b1e0_40 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_40 f = .opposed ↔ Opposed check_e2ed5c52b1e0_40 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十三条（节选）　物业服务人拓展收费服务事项的，应当公示服务标准和收费标准。
条件义务
-/
def check_e2ed5c52b1e0_43 : Clause := .duty "物业服务人拓展收费服务事项的" "" "公示服务标准和收费标准"
theorem rule_e2ed5c52b1e0_43 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_43 f = .opposed ↔ Opposed check_e2ed5c52b1e0_43 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第四十五条（节选）　业主、业主委员会或者物业管理委员会对公示内容有异议的，物业服务人应当及时答复。
条件义务
-/
def check_e2ed5c52b1e0_45 : Clause := .duty "业主、业主委员会或者物业管理委员会对公示内容有异议的" "物业服务人" "及时答复"
theorem rule_e2ed5c52b1e0_45 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_45 f = .opposed ↔ Opposed check_e2ed5c52b1e0_45 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十一条（节选）　市（地）、县（市）物业行政主管部门应当及时记载更新物业服务人、物业项目负责人、物业从业人员诚信履约信息，并通过物业管理信息平台予以公布。
并列义务
-/
def check_e2ed5c52b1e0_51 : Clause := .both "市（地）、县（市）物业行政主管部门" "及时记载更新物业服务人、物业项目负责人、物业从业人员诚信履约信息" "通过物业管理信息平台予以公布"
theorem rule_e2ed5c52b1e0_51 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_51 f = .opposed ↔ Opposed check_e2ed5c52b1e0_51 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第五十七条（节选）　业主或者物业使用人装饰装修房屋的，应当事先告知物业服务人。
条件义务
-/
def check_e2ed5c52b1e0_57 : Clause := .duty "业主或者物业使用人装饰装修房屋的" "" "事先告知物业服务人"
theorem rule_e2ed5c52b1e0_57 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_57 f = .opposed ↔ Opposed check_e2ed5c52b1e0_57 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac
原文节选
第六十二条（节选）　业主未按照规定交存首期维修资金的，开发建设单位不得将房屋交付买受人。
条件禁止
-/
def check_e2ed5c52b1e0_62 : Clause := .ban "业主未按照规定交存首期维修资金的" "开发建设单位" "将房屋交付买受人"
theorem rule_e2ed5c52b1e0_62 (f : Key → Fact) :
    evaluate check_e2ed5c52b1e0_62 f = .opposed ↔ Opposed check_e2ed5c52b1e0_62 f :=
  opposed_iff _ _
example : probes check_e2ed5c52b1e0_62 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第八条（节选）　经营国家实行强制性标准体育项目的，应当符合国家强制性标准。
条件义务
-/
def check_cb96892ab8e8_8 : Clause := .duty "经营国家实行强制性标准体育项目的" "" "符合国家强制性标准"
theorem rule_cb96892ab8e8_8 (f : Key → Fact) :
    evaluate check_cb96892ab8e8_8 f = .opposed ↔ Opposed check_cb96892ab8e8_8 f :=
  opposed_iff _ _
example : probes check_cb96892ab8e8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87
原文节选
第二十条（节选）　损坏体育设施、设备的，应当按规定予以赔偿。
条件义务
-/
def check_cb96892ab8e8_20 : Clause := .duty "损坏体育设施、设备的" "" "按规定予以赔偿"
theorem rule_cb96892ab8e8_20 (f : Key → Fact) :
    evaluate check_cb96892ab8e8_20 f = .opposed ↔ Opposed check_cb96892ab8e8_20 f :=
  opposed_iff _ _
example : probes check_cb96892ab8e8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第十六条（节选）　省和设区的市级行业主管部门应当按照公共数据管理层级归集本行业、本领域公共数据，并向同级公共数据平台汇聚。
并列义务
-/
def check_c60da1b0126d_16 : Clause := .both "省和设区的市级行业主管部门" "按照公共数据管理层级归集本行业、本领域公共数据" "向同级公共数据平台汇聚"
theorem rule_c60da1b0126d_16 (f : Key → Fact) :
    evaluate check_c60da1b0126d_16 f = .opposed ↔ Opposed check_c60da1b0126d_16 f :=
  opposed_iff _ _
example : probes check_c60da1b0126d_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二十条（节选）　确定为有条件共享和不予共享数据的，应当有法律、行政法规或者国家有关规定作为依据。
条件义务
-/
def check_c60da1b0126d_20 : Clause := .duty "确定为有条件共享和不予共享数据的" "" "有法律、行政法规或者国家有关规定作为依据"
theorem rule_c60da1b0126d_20 (f : Key → Fact) :
    evaluate check_c60da1b0126d_20 f = .opposed ↔ Opposed check_c60da1b0126d_20 f :=
  opposed_iff _ _
example : probes check_c60da1b0126d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二十四条（节选）　确定为有条件开放和不予开放数据的，应当有法律、法规或者国家有关规定作为依据。
条件义务
-/
def check_c60da1b0126d_24 : Clause := .duty "确定为有条件开放和不予开放数据的" "" "有法律、法规或者国家有关规定作为依据"
theorem rule_c60da1b0126d_24 (f : Key → Fact) :
    evaluate check_c60da1b0126d_24 f = .opposed ↔ Opposed check_c60da1b0126d_24 f :=
  opposed_iff _ _
example : probes check_c60da1b0126d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第四十二条（节选）　县级以上人民政府有关部门应当支持企业通过股权交易、依法发行股票和债券等直接融资方式为科技成果转化项目进行融资，并为其融资提供综合协调和指导服务。
并列义务
-/
def check_e2406d99cb28_42 : Clause := .both "县级以上人民政府有关部门" "支持企业通过股权交易、依法发行股票和债券等直接融资方式为科技成果转化项目进行融资" "为其融资提供综合协调和指导服务"
theorem rule_e2406d99cb28_42 (f : Key → Fact) :
    evaluate check_e2406d99cb28_42 f = .opposed ↔ Opposed check_e2406d99cb28_42 f :=
  opposed_iff _ _
example : probes check_e2406d99cb28_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第十一条（节选）　县级以上人民政府应当将义务植树规划纳入本行政区城乡造林绿化规划，并在城区预留造林绿化用地。
并列义务
-/
def check_b4b01a578af5_11 : Clause := .both "县级以上人民政府" "将义务植树规划纳入本行政区城乡造林绿化规划" "在城区预留造林绿化用地"
theorem rule_b4b01a578af5_11 (f : Key → Fact) :
    evaluate check_b4b01a578af5_11 f = .opposed ↔ Opposed check_b4b01a578af5_11 f :=
  opposed_iff _ _
example : probes check_b4b01a578af5_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第九条（节选）　公章刻制业、旅馆业有变更、注销情形的，应当经原核发《特种行业许可证》的公安机关办理变更、注销手续。
条件义务
-/
def check_864f6caba34a_9 : Clause := .duty "公章刻制业、旅馆业有变更、注销情形的" "" "经原核发《特种行业许可证》的公安机关办理变更、注销手续"
theorem rule_864f6caba34a_9 (f : Key → Fact) :
    evaluate check_864f6caba34a_9 f = .opposed ↔ Opposed check_864f6caba34a_9 f :=
  opposed_iff _ _
example : probes check_864f6caba34a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第二十四条（节选）　承修更换发动机或者车身（架）、改装车型、改变车身颜色等项目的，应当查验公安交通管理部门出具的机动车变更登记审批凭证。
条件义务
-/
def check_864f6caba34a_24 : Clause := .duty "承修更换发动机或者车身（架）、改装车型、改变车身颜色等项目的" "" "查验公安交通管理部门出具的机动车变更登记审批凭证"
theorem rule_864f6caba34a_24 (f : Key → Fact) :
    evaluate check_864f6caba34a_24 f = .opposed ↔ Opposed check_864f6caba34a_24 f :=
  opposed_iff _ _
example : probes check_864f6caba34a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十七条（节选）　验收不合格的，不得擅自投入使用。
条件禁止
-/
def check_4291c2ce2b84_17 : Clause := .ban "验收不合格的" "" "擅自投入使用"
theorem rule_4291c2ce2b84_17 (f : Key → Fact) :
    evaluate check_4291c2ce2b84_17 f = .opposed ↔ Opposed check_4291c2ce2b84_17 f :=
  opposed_iff _ _
example : probes check_4291c2ce2b84_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第六条（节选）　各级公安机关政法专项编空编率超过10%的，不得招聘辅警。
条件禁止
-/
def check_1c05df9149d2_6 : Clause := .ban "各级公安机关政法专项编空编率超过10%的" "" "招聘辅警"
theorem rule_1c05df9149d2_6 (f : Key → Fact) :
    evaluate check_1c05df9149d2_6 f = .opposed ↔ Opposed check_1c05df9149d2_6 f :=
  opposed_iff _ _
example : probes check_1c05df9149d2_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第十八条（节选）　现有气象资料不能满足农产品气候品质评价需求的，应当开展区域气象观测。
条件义务
-/
def check_d1fd2b37119a_18 : Clause := .duty "现有气象资料不能满足农产品气候品质评价需求的" "" "开展区域气象观测"
theorem rule_d1fd2b37119a_18 (f : Key → Fact) :
    evaluate check_d1fd2b37119a_18 f = .opposed ↔ Opposed check_d1fd2b37119a_18 f :=
  opposed_iff _ _
example : probes check_d1fd2b37119a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十三条（节选）　农村公路建设项目符合法定招标条件的，应当进行公开招标。
条件义务
-/
def check_9f51e910a6a9_13 : Clause := .duty "农村公路建设项目符合法定招标条件的" "" "进行公开招标"
theorem rule_9f51e910a6a9_13 (f : Key → Fact) :
    evaluate check_9f51e910a6a9_13 f = .opposed ↔ Opposed check_9f51e910a6a9_13 f :=
  opposed_iff _ _
example : probes check_9f51e910a6a9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第十九条（节选）　未经验收或者验收不合格的，不得开放交通、交付使用。
条件禁止
-/
def check_9f51e910a6a9_19 : Clause := .ban "未经验收或者验收不合格的" "" "开放交通、交付使用"
theorem rule_9f51e910a6a9_19 (f : Key → Fact) :
    evaluate check_9f51e910a6a9_19 f = .opposed ↔ Opposed check_9f51e910a6a9_19 f :=
  opposed_iff _ _
example : probes check_9f51e910a6a9_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第九条（节选）　引进国外新技术、新设备和新产品的，应当符合国家有关规定。
条件义务
-/
def check_fbffbd5cd8bd_9 : Clause := .duty "引进国外新技术、新设备和新产品的" "" "符合国家有关规定"
theorem rule_fbffbd5cd8bd_9 (f : Key → Fact) :
    evaluate check_fbffbd5cd8bd_9 f = .opposed ↔ Opposed check_fbffbd5cd8bd_9 f :=
  opposed_iff _ _
example : probes check_fbffbd5cd8bd_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第二十五条（节选）　报废农田水利工程的，应当报请原工程建设审批机关审核同意。
条件义务
-/
def check_342de8a767b8_25 : Clause := .duty "报废农田水利工程的" "" "报请原工程建设审批机关审核同意"
theorem rule_342de8a767b8_25 (f : Key → Fact) :
    evaluate check_342de8a767b8_25 f = .opposed ↔ Opposed check_342de8a767b8_25 f :=
  opposed_iff _ _
example : probes check_342de8a767b8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十一条（节选）　动物饲养场（户）出售或者运输动物的，应当按照规定时限向所在地县级动物卫生监督机构申报检疫。
条件义务
-/
def check_d327951cded6_21 : Clause := .duty "动物饲养场（户）出售或者运输动物的" "" "按照规定时限向所在地县级动物卫生监督机构申报检疫"
theorem rule_d327951cded6_21 (f : Key → Fact) :
    evaluate check_d327951cded6_21 f = .opposed ↔ Opposed check_d327951cded6_21 f :=
  opposed_iff _ _
example : probes check_d327951cded6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第二十三条（节选）　与投诉事项有关的证据属于用人单位管理的，用人单位应当提供。
条件义务
-/
def check_87247e0a3ac6_23 : Clause := .duty "与投诉事项有关的证据属于用人单位管理的" "用人单位" "提供"
theorem rule_87247e0a3ac6_23 (f : Key → Fact) :
    evaluate check_87247e0a3ac6_23 f = .opposed ↔ Opposed check_87247e0a3ac6_23 f :=
  opposed_iff _ _
example : probes check_87247e0a3ac6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
原文节选
第二十六条（节选）　职业中介机构应当在中介服务场所显著位置明示合法证照、批准证书、服务项目、收费标准、监督机关名称和监督电话等，并接受人力资源和社会保障行政部门及其他有关部门的监督检查。
并列义务
-/
def check_84da2867285b_26 : Clause := .both "职业中介机构" "在中介服务场所显著位置明示合法证照、批准证书、服务项目、收费标准、监督机关名称和监督电话等" "接受人力资源和社会保障行政部门及其他有关部门的监督检查"
theorem rule_84da2867285b_26 (f : Key → Fact) :
    evaluate check_84da2867285b_26 f = .opposed ↔ Opposed check_84da2867285b_26 f :=
  opposed_iff _ _
example : probes check_84da2867285b_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十八条（节选）　实施原址保护的，建设单位应当事先制定保护措施。
条件义务
-/
def check_6a7768162515_28 : Clause := .duty "实施原址保护的" "建设单位" "事先制定保护措施"
theorem rule_6a7768162515_28 (f : Key → Fact) :
    evaluate check_6a7768162515_28 f = .opposed ↔ Opposed check_6a7768162515_28 f :=
  opposed_iff _ _
example : probes check_6a7768162515_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三十二条（节选）　未定级不可移动文物中的国有建（构）筑物用作其他用途的，应当向所在地县级文物主管部门备案。
条件义务
-/
def check_6a7768162515_32 : Clause := .duty "未定级不可移动文物中的国有建（构）筑物用作其他用途的" "" "向所在地县级文物主管部门备案"
theorem rule_6a7768162515_32 (f : Key → Fact) :
    evaluate check_6a7768162515_32 f = .opposed ↔ Opposed check_6a7768162515_32 f :=
  opposed_iff _ _
example : probes check_6a7768162515_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十八条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_187968d4aeae_38 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_187968d4aeae_38 (f : Key → Fact) :
    evaluate check_187968d4aeae_38 f = .opposed ↔ Opposed check_187968d4aeae_38 f :=
  opposed_iff _ _
example : probes check_187968d4aeae_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十五条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_187968d4aeae_55 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_187968d4aeae_55 (f : Key → Fact) :
    evaluate check_187968d4aeae_55 f = .opposed ↔ Opposed check_187968d4aeae_55 f :=
  opposed_iff _ _
example : probes check_187968d4aeae_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十六条（节选）　经营者给对方折扣、给中间人佣金的，必须如实入帐。
条件义务
-/
def check_edfff2d48ad5_16 : Clause := .duty "经营者给对方折扣、给中间人佣金的" "" "如实入帐"
theorem rule_edfff2d48ad5_16 (f : Key → Fact) :
    evaluate check_edfff2d48ad5_16 f = .opposed ↔ Opposed check_edfff2d48ad5_16 f :=
  opposed_iff _ _
example : probes check_edfff2d48ad5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第四条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_b1f945b5241f_4 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_b1f945b5241f_4 (f : Key → Fact) :
    evaluate check_b1f945b5241f_4 f = .opposed ↔ Opposed check_b1f945b5241f_4 f :=
  opposed_iff _ _
example : probes check_b1f945b5241f_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第二十一条（节选）　学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的，应当及时向公安部门报案。
条件义务
-/
def check_b1f945b5241f_21 : Clause := .duty "学校、幼儿园、医疗机构、居民委员会、村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员在工作中发现无民事行为能力人、限制民事行为能力人遭受或者疑似遭受家庭暴力的" "" "及时向公安部门报案"
theorem rule_b1f945b5241f_21 (f : Key → Fact) :
    evaluate check_b1f945b5241f_21 f = .opposed ↔ Opposed check_b1f945b5241f_21 f :=
  opposed_iff _ _
example : probes check_b1f945b5241f_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二十八条（节选）　用电户拒绝承担窃电行为民事责任的，供电企业应当报请电力行政管理部门依法处理或者向公安机关报案。
条件义务
-/
def check_ad98c66443ab_28 : Clause := .duty "用电户拒绝承担窃电行为民事责任的" "供电企业" "报请电力行政管理部门依法处理或者向公安机关报案"
theorem rule_ad98c66443ab_28 (f : Key → Fact) :
    evaluate check_ad98c66443ab_28 f = .opposed ↔ Opposed check_ad98c66443ab_28 f :=
  opposed_iff _ _
example : probes check_ad98c66443ab_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第二十四条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将审查结果反馈制定机关和移送机关。
条件义务
-/
def check_f488c3c61add_24 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将审查结果反馈制定机关和移送机关"
theorem rule_f488c3c61add_24 (f : Key → Fact) :
    evaluate check_f488c3c61add_24 f = .opposed ↔ Opposed check_f488c3c61add_24 f :=
  opposed_iff _ _
example : probes check_f488c3c61add_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十二条（节选）　备案审查工作机构与有关专门委员会或者常务委员会工作机构审查意见存在较大分歧的，应当进行沟通研究。
条件义务
-/
def check_f488c3c61add_32 : Clause := .duty "备案审查工作机构与有关专门委员会或者常务委员会工作机构审查意见存在较大分歧的" "" "进行沟通研究"
theorem rule_f488c3c61add_32 (f : Key → Fact) :
    evaluate check_f488c3c61add_32 f = .opposed ↔ Opposed check_f488c3c61add_32 f :=
  opposed_iff _ _
example : probes check_f488c3c61add_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d
原文节选
第十一条（节选）　人民法院在审理案件中发现格式条款违反法律、法规强制性规定的，应当向工商行政管理部门或者有关行政主管部门提出司法建议。
条件义务
-/
def check_89e90b813dbc_11 : Clause := .duty "人民法院在审理案件中发现格式条款违反法律、法规强制性规定的" "" "向工商行政管理部门或者有关行政主管部门提出司法建议"
theorem rule_89e90b813dbc_11 (f : Key → Fact) :
    evaluate check_89e90b813dbc_11 f = .opposed ↔ Opposed check_89e90b813dbc_11 f :=
  opposed_iff _ _
example : probes check_89e90b813dbc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十三条（节选）　危险废物管理计划调整的，产生危险废物的单位应当及时备案。
条件义务
-/
def check_9e85cf7fb87a_23 : Clause := .duty "危险废物管理计划调整的" "产生危险废物的单位" "及时备案"
theorem rule_9e85cf7fb87a_23 (f : Key → Fact) :
    evaluate check_9e85cf7fb87a_23 f = .opposed ↔ Opposed check_9e85cf7fb87a_23 f :=
  opposed_iff _ _
example : probes check_9e85cf7fb87a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十七条（节选）　按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的，应当优先使用难以长期稳定利用的耕地。
条件义务
-/
def check_c35184502caf_17 : Clause := .duty "按照国家有关规定需要将耕地转为林地、草地、园地等其他农用地的" "" "优先使用难以长期稳定利用的耕地"
theorem rule_c35184502caf_17 (f : Key → Fact) :
    evaluate check_c35184502caf_17 f = .opposed ↔ Opposed check_c35184502caf_17 f :=
  opposed_iff _ _
example : probes check_c35184502caf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十八条（节选）　该幅土地原为农民集体所有的，应当交由原农村集体经济组织恢复耕种。
条件义务
-/
def check_c35184502caf_18 : Clause := .duty "该幅土地原为农民集体所有的" "" "交由原农村集体经济组织恢复耕种"
theorem rule_c35184502caf_18 (f : Key → Fact) :
    evaluate check_c35184502caf_18 f = .opposed ↔ Opposed check_c35184502caf_18 f :=
  opposed_iff _ _
example : probes check_c35184502caf_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第五十二条（节选）　县级以上人民政府自然资源主管部门、农业农村主管部门在监督检查工作中发现违法行为涉嫌犯罪的，应当及时将案件移送有关机关依法处理。
条件义务
-/
def check_c35184502caf_52 : Clause := .duty "县级以上人民政府自然资源主管部门、农业农村主管部门在监督检查工作中发现违法行为涉嫌犯罪的" "" "及时将案件移送有关机关依法处理"
theorem rule_c35184502caf_52 (f : Key → Fact) :
    evaluate check_c35184502caf_52 f = .opposed ↔ Opposed check_c35184502caf_52 f :=
  opposed_iff _ _
example : probes check_c35184502caf_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第二十七条（节选）　在城市、镇规划区内新建、扩建和改建建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向城市、县城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_2f5df1a2147b_27 : Clause := .duty "在城市、镇规划区内新建、扩建和改建建筑物、构筑物、道路、管线和其他工程建设的" "建设单位或者个人" "向城市、县城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_2f5df1a2147b_27 (f : Key → Fact) :
    evaluate check_2f5df1a2147b_27 f = .opposed ↔ Opposed check_2f5df1a2147b_27 f :=
  opposed_iff _ _
example : probes check_2f5df1a2147b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十条（节选）　在集体土地上进行农村村民个人住房建设的，村民应当向村民委员会提出个人建房申请。
条件义务
-/
def check_2f5df1a2147b_30 : Clause := .duty "在集体土地上进行农村村民个人住房建设的" "村民" "向村民委员会提出个人建房申请"
theorem rule_2f5df1a2147b_30 (f : Key → Fact) :
    evaluate check_2f5df1a2147b_30 f = .opposed ↔ Opposed check_2f5df1a2147b_30 f :=
  opposed_iff _ _
example : probes check_2f5df1a2147b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十三条（节选）　擅自改变规划条件的，城市、县城乡规划主管部门不得核发建设用地规划许可证。
条件禁止
-/
def check_2f5df1a2147b_33 : Clause := .ban "擅自改变规划条件的" "城市、县城乡规划主管部门" "核发建设用地规划许可证"
theorem rule_2f5df1a2147b_33 (f : Key → Fact) :
    evaluate check_2f5df1a2147b_33 f = .opposed ↔ Opposed check_2f5df1a2147b_33 f :=
  opposed_iff _ _
example : probes check_2f5df1a2147b_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十六条（节选）　需要建设单位编制修建性详细规划的，应当在规划条件中予以明确。
条件义务
-/
def check_2f5df1a2147b_36 : Clause := .duty "需要建设单位编制修建性详细规划的" "" "在规划条件中予以明确"
theorem rule_2f5df1a2147b_36 (f : Key → Fact) :
    evaluate check_2f5df1a2147b_36 f = .opposed ↔ Opposed check_2f5df1a2147b_36 f :=
  opposed_iff _ _
example : probes check_2f5df1a2147b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十八条（节选）　因变更规划许可内容给利害关系人合法权益造成损失的，申请变更的建设单位或者个人应当依法给予补偿。
条件义务
-/
def check_2f5df1a2147b_38 : Clause := .duty "因变更规划许可内容给利害关系人合法权益造成损失的" "申请变更的建设单位或者个人" "依法给予补偿"
theorem rule_2f5df1a2147b_38 (f : Key → Fact) :
    evaluate check_2f5df1a2147b_38 f = .opposed ↔ Opposed check_2f5df1a2147b_38 f :=
  opposed_iff _ _
example : probes check_2f5df1a2147b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十九条（节选）　城市、县人民政府应当对旧城区的地下管线进行普查，并将普查档案移送当地城建档案管理机构统一管理。
并列义务
-/
def check_2f5df1a2147b_39 : Clause := .both "城市、县人民政府" "对旧城区的地下管线进行普查" "将普查档案移送当地城建档案管理机构统一管理"
theorem rule_2f5df1a2147b_39 (f : Key → Fact) :
    evaluate check_2f5df1a2147b_39 f = .opposed ↔ Opposed check_2f5df1a2147b_39 f :=
  opposed_iff _ _
example : probes check_2f5df1a2147b_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十条（节选）　市、县人民政府应当制定、实施非节能建筑和供热设施的改造计划，并明确改造完成时限。
并列义务
-/
def check_4e963ceef32e_10 : Clause := .both "市、县人民政府" "制定、实施非节能建筑和供热设施的改造计划" "明确改造完成时限"
theorem rule_4e963ceef32e_10 (f : Key → Fact) :
    evaluate check_4e963ceef32e_10 f = .opposed ↔ Opposed check_4e963ceef32e_10 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十三条（节选）　市、县人民政府应当增加对城市老旧供热管网改造的资金投入，并使城市老旧供热管网改造与城市市政公用设施管网规划建设相协调。
并列义务
-/
def check_4e963ceef32e_13 : Clause := .both "市、县人民政府" "增加对城市老旧供热管网改造的资金投入" "使城市老旧供热管网改造与城市市政公用设施管网规划建设相协调"
theorem rule_4e963ceef32e_13 (f : Key → Fact) :
    evaluate check_4e963ceef32e_13 f = .opposed ↔ Opposed check_4e963ceef32e_13 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十四条（节选）　新建、扩建、改建建筑新增供热面积的，建设单位应当缴纳供热基础设施配套费。
条件义务
-/
def check_4e963ceef32e_14 : Clause := .duty "新建、扩建、改建建筑新增供热面积的" "建设单位" "缴纳供热基础设施配套费"
theorem rule_4e963ceef32e_14 (f : Key → Fact) :
    evaluate check_4e963ceef32e_14 f = .opposed ↔ Opposed check_4e963ceef32e_14 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第三十七条（节选）　给其他用户和供热单位造成损失的，应当依法赔偿。
条件义务
-/
def check_4e963ceef32e_37 : Clause := .duty "给其他用户和供热单位造成损失的" "" "依法赔偿"
theorem rule_4e963ceef32e_37 (f : Key → Fact) :
    evaluate check_4e963ceef32e_37 f = .opposed ↔ Opposed check_4e963ceef32e_37 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第五十一条（节选）　居民用户室内供热设施的维修、养护、清洗、除锈委托供热单位实施的，供热单位不得拒绝。
条件禁止
-/
def check_4e963ceef32e_51 : Clause := .ban "居民用户室内供热设施的维修、养护、清洗、除锈委托供热单位实施的" "供热单位" "拒绝"
theorem rule_4e963ceef32e_51 (f : Key → Fact) :
    evaluate check_4e963ceef32e_51 f = .opposed ↔ Opposed check_4e963ceef32e_51 f :=
  opposed_iff _ _
example : probes check_4e963ceef32e_51 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第十九条（节选）　设置户外设施的单位和个人应当按照批准的设置时限、外型尺寸、材质及景观效果图制作设置，并安装牢固。
并列义务
-/
def check_0de4efdd2590_19 : Clause := .both "设置户外设施的单位和个人" "按照批准的设置时限、外型尺寸、材质及景观效果图制作设置" "安装牢固"
theorem rule_0de4efdd2590_19 (f : Key → Fact) :
    evaluate check_0de4efdd2590_19 f = .opposed ↔ Opposed check_0de4efdd2590_19 f :=
  opposed_iff _ _
example : probes check_0de4efdd2590_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十七条（节选）　开发建设单位应当按照规划方案配套建设环境卫生设施，并与主体工程同时设计、同时施工、同时验收并交付使用。
并列义务
-/
def check_0de4efdd2590_27 : Clause := .both "开发建设单位" "按照规划方案配套建设环境卫生设施" "与主体工程同时设计、同时施工、同时验收并交付使用"
theorem rule_0de4efdd2590_27 (f : Key → Fact) :
    evaluate check_0de4efdd2590_27 f = .opposed ↔ Opposed check_0de4efdd2590_27 f :=
  opposed_iff _ _
example : probes check_0de4efdd2590_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十二条（节选）　从事店面餐饮经营的，应当具备上下水设施。
条件义务
-/
def check_0de4efdd2590_32 : Clause := .duty "从事店面餐饮经营的" "" "具备上下水设施"
theorem rule_0de4efdd2590_32 (f : Key → Fact) :
    evaluate check_0de4efdd2590_32 f = .opposed ↔ Opposed check_0de4efdd2590_32 f :=
  opposed_iff _ _
example : probes check_0de4efdd2590_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三十三条（节选）　环境卫生专业单位应当按照规范收集、运输、处置生活垃圾，并日产日清。
并列义务
-/
def check_0de4efdd2590_33 : Clause := .both "环境卫生专业单位" "按照规范收集、运输、处置生活垃圾" "日产日清"
theorem rule_0de4efdd2590_33 (f : Key → Fact) :
    evaluate check_0de4efdd2590_33 f = .opposed ↔ Opposed check_0de4efdd2590_33 f :=
  opposed_iff _ _
example : probes check_0de4efdd2590_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十九条（节选）　机动车驾驶人应当在机动车前风挡明显位置上预留移动车辆电话，并按照清除冰雪作业要求移动车辆。
并列义务
-/
def check_b7c3712e1ee0_19 : Clause := .both "机动车驾驶人" "在机动车前风挡明显位置上预留移动车辆电话" "按照清除冰雪作业要求移动车辆"
theorem rule_b7c3712e1ee0_19 (f : Key → Fact) :
    evaluate check_b7c3712e1ee0_19 f = .opposed ↔ Opposed check_b7c3712e1ee0_19 f :=
  opposed_iff _ _
example : probes check_b7c3712e1ee0_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第十条（节选）　具备条件的，应当将燃气管道纳入城市地下综合管廊统一建设。
条件义务
-/
def check_0a5e361c8c30_10 : Clause := .duty "具备条件的" "" "将燃气管道纳入城市地下综合管廊统一建设"
theorem rule_0a5e361c8c30_10 (f : Key → Fact) :
    evaluate check_0a5e361c8c30_10 f = .opposed ↔ Opposed check_0a5e361c8c30_10 f :=
  opposed_iff _ _
example : probes check_0a5e361c8c30_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第二十四条（节选）　市、县人民政府应当建立健全城市管道燃气上下游价格联动机制，并逐步建立居民生活用气阶梯价格制度。
并列义务
-/
def check_0a5e361c8c30_24 : Clause := .both "市、县人民政府" "建立健全城市管道燃气上下游价格联动机制" "逐步建立居民生活用气阶梯价格制度"
theorem rule_0a5e361c8c30_24 (f : Key → Fact) :
    evaluate check_0a5e361c8c30_24 f = .opposed ↔ Opposed check_0a5e361c8c30_24 f :=
  opposed_iff _ _
example : probes check_0a5e361c8c30_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第二十五条（节选）　具备用气条件的燃气用户需要使用管道燃气的，应当向所在区域管道燃气经营企业提出用气申请。
条件义务
-/
def check_0a5e361c8c30_25 : Clause := .duty "具备用气条件的燃气用户需要使用管道燃气的" "" "向所在区域管道燃气经营企业提出用气申请"
theorem rule_0a5e361c8c30_25 (f : Key → Fact) :
    evaluate check_0a5e361c8c30_25 f = .opposed ↔ Opposed check_0a5e361c8c30_25 f :=
  opposed_iff _ _
example : probes check_0a5e361c8c30_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十八条（节选）　建设工程施工范围内有地下燃气管线等重要燃气设施的，建设单位应当会同施工单位与管道燃气经营企业共同制定燃气设施保护方案。
条件义务
-/
def check_0a5e361c8c30_38 : Clause := .duty "建设工程施工范围内有地下燃气管线等重要燃气设施的" "建设单位" "会同施工单位与管道燃气经营企业共同制定燃气设施保护方案"
theorem rule_0a5e361c8c30_38 (f : Key → Fact) :
    evaluate check_0a5e361c8c30_38 f = .opposed ↔ Opposed check_0a5e361c8c30_38 f :=
  opposed_iff _ _
example : probes check_0a5e361c8c30_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十四条（节选）　调整大气环境质量监测站点位置的，所在地生态环境主管部门应当报设置大气环境质量监测站点的生态环境主管部门批准。
条件义务
-/
def check_97badc8bd6e7_14 : Clause := .duty "调整大气环境质量监测站点位置的" "所在地生态环境主管部门" "报设置大气环境质量监测站点的生态环境主管部门批准"
theorem rule_97badc8bd6e7_14 (f : Key → Fact) :
    evaluate check_97badc8bd6e7_14 f = .opposed ↔ Opposed check_97badc8bd6e7_14 f :=
  opposed_iff _ _
example : probes check_97badc8bd6e7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四十二条（节选）　未经排放检验或者检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_97badc8bd6e7_42 : Clause := .ban "未经排放检验或者检验不合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_97badc8bd6e7_42 (f : Key → Fact) :
    evaluate check_97badc8bd6e7_42 f = .opposed ↔ Opposed check_97badc8bd6e7_42 f :=
  opposed_iff _ _
example : probes check_97badc8bd6e7_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十五条（节选）　宗教活动场所的名称、地址、负责人等登记事项发生变化的，应当及时办理变更登记手续。
条件义务
-/
def check_38e54e2cbd06_25 : Clause := .duty "宗教活动场所的名称、地址、负责人等登记事项发生变化的" "" "及时办理变更登记手续"
theorem rule_38e54e2cbd06_25 (f : Key → Fact) :
    evaluate check_38e54e2cbd06_25 f = .opposed ↔ Opposed check_38e54e2cbd06_25 f :=
  opposed_iff _ _
example : probes check_38e54e2cbd06_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十七条（节选）　宗教活动场所管理组织成员之间有夫妻关系、直系血亲关系、三代以内旁系血亲关系、近姻亲关系以及收养关系的，应当按照国家有关规定回避。
条件义务
-/
def check_38e54e2cbd06_27 : Clause := .duty "宗教活动场所管理组织成员之间有夫妻关系、直系血亲关系、三代以内旁系血亲关系、近姻亲关系以及收养关系的" "" "按照国家有关规定回避"
theorem rule_38e54e2cbd06_27 (f : Key → Fact) :
    evaluate check_38e54e2cbd06_27 f = .opposed ↔ Opposed check_38e54e2cbd06_27 f :=
  opposed_iff _ _
example : probes check_38e54e2cbd06_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十二条（节选）　风景名胜区内有宗教活动场所的，所在地县级人民政府应当协调景区管理机构为宗教活动场所运送生活必要物资以及垃圾清运等提供通行便利。
条件义务
-/
def check_38e54e2cbd06_32 : Clause := .duty "风景名胜区内有宗教活动场所的" "所在地县级人民政府" "协调景区管理机构为宗教活动场所运送生活必要物资以及垃圾清运等提供通行便利"
theorem rule_38e54e2cbd06_32 (f : Key → Fact) :
    evaluate check_38e54e2cbd06_32 f = .opposed ↔ Opposed check_38e54e2cbd06_32 f :=
  opposed_iff _ _
example : probes check_38e54e2cbd06_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十七条（节选）　县级以上宗教事务部门应当依法对互联网宗教信息服务进行监督管理，并会同网信、通信、公安、国家安全等部门建立互联网宗教信息服务管理协调机制。
并列义务
-/
def check_38e54e2cbd06_37 : Clause := .both "县级以上宗教事务部门" "依法对互联网宗教信息服务进行监督管理" "会同网信、通信、公安、国家安全等部门建立互联网宗教信息服务管理协调机制"
theorem rule_38e54e2cbd06_37 (f : Key → Fact) :
    evaluate check_38e54e2cbd06_37 f = .opposed ↔ Opposed check_38e54e2cbd06_37 f :=
  opposed_iff _ _
example : probes check_38e54e2cbd06_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六十三条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_4c1bc09cc0a7_63 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_4c1bc09cc0a7_63 (f : Key → Fact) :
    evaluate check_4c1bc09cc0a7_63 f = .opposed ↔ Opposed check_4c1bc09cc0a7_63 f :=
  opposed_iff _ _
example : probes check_4c1bc09cc0a7_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十一条（节选）　各级人民政府和公安、民政、劳动和社会保障、卫生等部门应当按照各自职责及时采取措施解救被拐卖、绑架和被强迫卖淫的妇女，并做好善后工作。
并列义务
-/
def check_2e9ac0e0265f_31 : Clause := .both "各级人民政府和公安、民政、劳动和社会保障、卫生等部门" "按照各自职责及时采取措施解救被拐卖、绑架和被强迫卖淫的妇女" "做好善后工作"
theorem rule_2e9ac0e0265f_31 (f : Key → Fact) :
    evaluate check_2e9ac0e0265f_31 f = .opposed ↔ Opposed check_2e9ac0e0265f_31 f :=
  opposed_iff _ _
example : probes check_2e9ac0e0265f_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53
原文节选
第二十一条（节选）　外国组织和个人需要在本省境内设立气象观测站点的，应当根据国家有关规定报批后方可建站。
条件义务
-/
def check_7e0b5c96dda3_21 : Clause := .duty "外国组织和个人需要在本省境内设立气象观测站点的" "" "根据国家有关规定报批后方可建站"
theorem rule_7e0b5c96dda3_21 (f : Key → Fact) :
    evaluate check_7e0b5c96dda3_21 f = .opposed ↔ Opposed check_7e0b5c96dda3_21 f :=
  opposed_iff _ _
example : probes check_7e0b5c96dda3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第十一条（节选）　建设水工程项目涉及其他地区和行业的，建设单位应当事先征求有关地区和部门的意见。
条件义务
-/
def check_abb45b412ec9_11 : Clause := .duty "建设水工程项目涉及其他地区和行业的" "建设单位" "事先征求有关地区和部门的意见"
theorem rule_abb45b412ec9_11 (f : Key → Fact) :
    evaluate check_abb45b412ec9_11 f = .opposed ↔ Opposed check_abb45b412ec9_11 f :=
  opposed_iff _ _
example : probes check_abb45b412ec9_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十五条（节选）　人工回灌补给地下水的，不得恶化地下水水质。
条件禁止
-/
def check_abb45b412ec9_25 : Clause := .ban "人工回灌补给地下水的" "" "恶化地下水水质"
theorem rule_abb45b412ec9_25 (f : Key → Fact) :
    evaluate check_abb45b412ec9_25 f = .opposed ↔ Opposed check_abb45b412ec9_25 f :=
  opposed_iff _ _
example : probes check_abb45b412ec9_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第三十三条（节选）　经测试发现不符合规定的，应当整改。
条件义务
-/
def check_abb45b412ec9_33 : Clause := .duty "经测试发现不符合规定的" "" "整改"
theorem rule_abb45b412ec9_33 (f : Key → Fact) :
    evaluate check_abb45b412ec9_33 f = .opposed ↔ Opposed check_abb45b412ec9_33 f :=
  opposed_iff _ _
example : probes check_abb45b412ec9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十五条（节选）　向本社社员以外有偿提供农作物种子的，应当依法取得种子生产经营许可证或者依法向当地种子管理部门备案。
条件义务
-/
def check_9c206fe880b5_15 : Clause := .duty "向本社社员以外有偿提供农作物种子的" "" "依法取得种子生产经营许可证或者依法向当地种子管理部门备案"
theorem rule_9c206fe880b5_15 (f : Key → Fact) :
    evaluate check_9c206fe880b5_15 f = .opposed ↔ Opposed check_9c206fe880b5_15 f :=
  opposed_iff _ _
example : probes check_9c206fe880b5_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第十六条（节选）　通过电子商务销售种子的，应当符合电子商务和种子管理法律、法规和相关规定。
条件义务
-/
def check_9c206fe880b5_16 : Clause := .duty "通过电子商务销售种子的" "" "符合电子商务和种子管理法律、法规和相关规定"
theorem rule_9c206fe880b5_16 (f : Key → Fact) :
    evaluate check_9c206fe880b5_16 f = .opposed ↔ Opposed check_9c206fe880b5_16 f :=
  opposed_iff _ _
example : probes check_9c206fe880b5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第九条（节选）　实行直接发包的，应当发包给具备相应资质条件的承包人。
条件义务
-/
def check_ad3088d52116_9 : Clause := .duty "实行直接发包的" "" "发包给具备相应资质条件的承包人"
theorem rule_ad3088d52116_9 (f : Key → Fact) :
    evaluate check_ad3088d52116_9 f = .opposed ↔ Opposed check_ad3088d52116_9 f :=
  opposed_iff _ _
example : probes check_ad3088d52116_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第十一条（节选）　确需更换的，应当经建设单位同意。
条件义务
-/
def check_ad3088d52116_11 : Clause := .duty "确需更换的" "" "经建设单位同意"
theorem rule_ad3088d52116_11 (f : Key → Fact) :
    evaluate check_ad3088d52116_11 f = .opposed ↔ Opposed check_ad3088d52116_11 f :=
  opposed_iff _ _
example : probes check_ad3088d52116_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十五条（节选）　招标人设有最高投标限价的，应当根据县级以上人民政府住房和城乡建设行政主管部门发布的造价指标指数、市场价格信息或者价格指数、计价依据等制定。
条件义务
-/
def check_ad3088d52116_25 : Clause := .duty "招标人设有最高投标限价的" "" "根据县级以上人民政府住房和城乡建设行政主管部门发布的造价指标指数、市场价格信息或者价格指数、计价依据等制定"
theorem rule_ad3088d52116_25 (f : Key → Fact) :
    evaluate check_ad3088d52116_25 f = .opposed ↔ Opposed check_ad3088d52116_25 f :=
  opposed_iff _ _
example : probes check_ad3088d52116_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第二十七条（节选）　招标文件中要求投标人提交投标保证金、中标人提交履约保证金的，应当符合国家有关规定。
条件义务
-/
def check_ad3088d52116_27 : Clause := .duty "招标文件中要求投标人提交投标保证金、中标人提交履约保证金的" "" "符合国家有关规定"
theorem rule_ad3088d52116_27 (f : Key → Fact) :
    evaluate check_ad3088d52116_27 f = .opposed ↔ Opposed check_ad3088d52116_27 f :=
  opposed_iff _ _
example : probes check_ad3088d52116_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三十条（节选）　实行评定分离的，招标人应当在招标文件中明确评标方法和定标方法。
条件义务
-/
def check_ad3088d52116_30 : Clause := .duty "实行评定分离的" "招标人" "在招标文件中明确评标方法和定标方法"
theorem rule_ad3088d52116_30 (f : Key → Fact) :
    evaluate check_ad3088d52116_30 f = .opposed ↔ Opposed check_ad3088d52116_30 f :=
  opposed_iff _ _
example : probes check_ad3088d52116_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三十一条（节选）　终止招标给投标人造成损失的，招标人应当依法承担责任。
条件义务
-/
def check_ad3088d52116_31 : Clause := .duty "终止招标给投标人造成损失的" "招标人" "依法承担责任"
theorem rule_ad3088d52116_31 (f : Key → Fact) :
    evaluate check_ad3088d52116_31 f = .opposed ↔ Opposed check_ad3088d52116_31 f :=
  opposed_iff _ _
example : probes check_ad3088d52116_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二十八条（节选）　未经设计交底和施工图会审进行施工造成质量事故的，建设单位应当承担相应责任。
条件义务
-/
def check_c2c080fa5a85_28 : Clause := .duty "未经设计交底和施工图会审进行施工造成质量事故的" "建设单位" "承担相应责任"
theorem rule_c2c080fa5a85_28 (f : Key → Fact) :
    evaluate check_c2c080fa5a85_28 f = .opposed ↔ Opposed check_c2c080fa5a85_28 f :=
  opposed_iff _ _
example : probes check_c2c080fa5a85_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二十九条（节选）　勘察、设计文件修改部分涉及工程建设强制性标准和地基基础与主体结构安全的，应当由原施工图审查单位重新进行审查。
条件义务
-/
def check_c2c080fa5a85_29 : Clause := .duty "勘察、设计文件修改部分涉及工程建设强制性标准和地基基础与主体结构安全的" "" "由原施工图审查单位重新进行审查"
theorem rule_c2c080fa5a85_29 (f : Key → Fact) :
    evaluate check_c2c080fa5a85_29 f = .opposed ↔ Opposed check_c2c080fa5a85_29 f :=
  opposed_iff _ _
example : probes check_c2c080fa5a85_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第十三条（节选）　建设单位要求施工单位提供建设工程质量担保的，应当同时向施工单位提供建设工程价款支付担保。
条件义务
-/
def check_751d72f078e2_13 : Clause := .duty "建设单位要求施工单位提供建设工程质量担保的" "" "同时向施工单位提供建设工程价款支付担保"
theorem rule_751d72f078e2_13 (f : Key → Fact) :
    evaluate check_751d72f078e2_13 f = .opposed ↔ Opposed check_751d72f078e2_13 f :=
  opposed_iff _ _
example : probes check_751d72f078e2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099
原文节选
第二十一条（节选）　确需修改审查部分的，建设单位应当将修改后的施工图送原审查单位审查。
条件义务
-/
def check_751d72f078e2_21 : Clause := .duty "确需修改审查部分的" "建设单位" "将修改后的施工图送原审查单位审查"
theorem rule_751d72f078e2_21 (f : Key → Fact) :
    evaluate check_751d72f078e2_21 f = .opposed ↔ Opposed check_751d72f078e2_21 f :=
  opposed_iff _ _
example : probes check_751d72f078e2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十三条（节选）　通过志愿服务组织注册的，志愿服务组织应当及时将志愿者个人基本信息录入志愿服务信息系统。
条件义务
-/
def check_73d48fc7b4ed_13 : Clause := .duty "通过志愿服务组织注册的" "志愿服务组织" "及时将志愿者个人基本信息录入志愿服务信息系统"
theorem rule_73d48fc7b4ed_13 (f : Key → Fact) :
    evaluate check_73d48fc7b4ed_13 f = .opposed ↔ Opposed check_73d48fc7b4ed_13 f :=
  opposed_iff _ _
example : probes check_73d48fc7b4ed_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第二十九条（节选）　志愿服务组织安排志愿者参与的志愿服务活动需要专门知识、技能的，应当对志愿者开展相关培训。
条件义务
-/
def check_73d48fc7b4ed_29 : Clause := .duty "志愿服务组织安排志愿者参与的志愿服务活动需要专门知识、技能的" "" "对志愿者开展相关培训"
theorem rule_73d48fc7b4ed_29 (f : Key → Fact) :
    evaluate check_73d48fc7b4ed_29 f = .opposed ↔ Opposed check_73d48fc7b4ed_29 f :=
  opposed_iff _ _
example : probes check_73d48fc7b4ed_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十四条（节选）　财力较好、具备资源禀赋的县级人民政府设立政府投资基金的，应当按照国家有关规定提级报上级政府审批。
条件义务
-/
def check_bd7007b3b854_14 : Clause := .duty "财力较好、具备资源禀赋的县级人民政府设立政府投资基金的" "" "按照国家有关规定提级报上级政府审批"
theorem rule_bd7007b3b854_14 (f : Key → Fact) :
    evaluate check_bd7007b3b854_14 f = .opposed ↔ Opposed check_bd7007b3b854_14 f :=
  opposed_iff _ _
example : probes check_bd7007b3b854_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十九条（节选）　教育行政部门应当予以监督检查，并公布举报电话。
并列义务
-/
def check_8e306630cda0_19 : Clause := .both "教育行政部门" "予以监督检查" "公布举报电话"
theorem rule_8e306630cda0_19 (f : Key → Fact) :
    evaluate check_8e306630cda0_19 f = .opposed ↔ Opposed check_8e306630cda0_19 f :=
  opposed_iff _ _
example : probes check_8e306630cda0_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十九条（节选）　处置办公用房等资产的，应当按照有关规定履行审批程序。
条件义务
-/
def check_cfbe950072cf_19 : Clause := .duty "处置办公用房等资产的" "" "按照有关规定履行审批程序"
theorem rule_cfbe950072cf_19 (f : Key → Fact) :
    evaluate check_cfbe950072cf_19 f = .opposed ↔ Opposed check_cfbe950072cf_19 f :=
  opposed_iff _ _
example : probes check_cfbe950072cf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十一条（节选）　利用档案涉及知识产权、个人信息的，应当遵守有关法律、行政法规的规定。
条件义务
-/
def check_ed81c7c294a7_31 : Clause := .duty "利用档案涉及知识产权、个人信息的" "" "遵守有关法律、行政法规的规定"
theorem rule_ed81c7c294a7_31 (f : Key → Fact) :
    evaluate check_ed81c7c294a7_31 f = .opposed ↔ Opposed check_ed81c7c294a7_31 f :=
  opposed_iff _ _
example : probes check_ed81c7c294a7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十二条（节选）　已经实现数字化的，应当对档案原件妥善保管。
条件义务
-/
def check_ed81c7c294a7_42 : Clause := .duty "已经实现数字化的" "" "对档案原件妥善保管"
theorem rule_ed81c7c294a7_42 (f : Key → Fact) :
    evaluate check_ed81c7c294a7_42 f = .opposed ↔ Opposed check_ed81c7c294a7_42 f :=
  opposed_iff _ _
example : probes check_ed81c7c294a7_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十七条（节选）　发现档案可能损毁的，应当立即采取措施予以保护。
条件义务
-/
def check_ed81c7c294a7_47 : Clause := .duty "发现档案可能损毁的" "" "立即采取措施予以保护"
theorem rule_ed81c7c294a7_47 (f : Key → Fact) :
    evaluate check_ed81c7c294a7_47 f = .opposed ↔ Opposed check_ed81c7c294a7_47 f :=
  opposed_iff _ _
example : probes check_ed81c7c294a7_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十八条（节选）　电子档案不具备在线移交条件的，应当通过符合安全管理要求的存储介质向档案馆移交。
条件义务
-/
def check_ed81c7c294a7_48 : Clause := .duty "电子档案不具备在线移交条件的" "" "通过符合安全管理要求的存储介质向档案馆移交"
theorem rule_ed81c7c294a7_48 (f : Key → Fact) :
    evaluate check_ed81c7c294a7_48 f = .opposed ↔ Opposed check_ed81c7c294a7_48 f :=
  opposed_iff _ _
example : probes check_ed81c7c294a7_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十二条（节选）　发生档案损毁、信息泄露等情形的，应当及时向档案主管部门报告。
条件义务
-/
def check_ed81c7c294a7_52 : Clause := .duty "发生档案损毁、信息泄露等情形的" "" "及时向档案主管部门报告"
theorem rule_ed81c7c294a7_52 (f : Key → Fact) :
    evaluate check_ed81c7c294a7_52 f = .opposed ↔ Opposed check_ed81c7c294a7_52 f :=
  opposed_iff _ _
example : probes check_ed81c7c294a7_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十一条（节选）　因防治病虫鼠害、冻害等特殊情况确需野外用火的，应当经县级人民政府批准。
条件义务
-/
def check_ca5fde6b4452_21 : Clause := .duty "因防治病虫鼠害、冻害等特殊情况确需野外用火的" "" "经县级人民政府批准"
theorem rule_ca5fde6b4452_21 (f : Key → Fact) :
    evaluate check_ca5fde6b4452_21 f = .opposed ↔ Opposed check_ca5fde6b4452_21 f :=
  opposed_iff _ _
example : probes check_ca5fde6b4452_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第五十二条（节选）　残疾人联合会发现有关单位未依法履行残疾人权益保障职责的，应当向有关部门提出意见或者建议。
条件义务
-/
def check_0c10d98d54c1_52 : Clause := .duty "残疾人联合会发现有关单位未依法履行残疾人权益保障职责的" "" "向有关部门提出意见或者建议"
theorem rule_0c10d98d54c1_52 (f : Key → Fact) :
    evaluate check_0c10d98d54c1_52 f = .opposed ↔ Opposed check_0c10d98d54c1_52 f :=
  opposed_iff _ _
example : probes check_0c10d98d54c1_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十八条（节选）　医疗保健机构应当出具医学检查诊断证明，并书面通知女方户口所在地的计划生育部门。
并列义务
-/
def check_2faecfb8e650_18 : Clause := .both "医疗保健机构" "出具医学检查诊断证明" "书面通知女方户口所在地的计划生育部门"
theorem rule_2faecfb8e650_18 (f : Key → Fact) :
    evaluate check_2faecfb8e650_18 f = .opposed ↔ Opposed check_2faecfb8e650_18 f :=
  opposed_iff _ _
example : probes check_2faecfb8e650_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第三十七条（节选）　受教育者入学后提出退学的，民办学校应当依照有关规定及时为受教育者办理退学、退费手续。
条件义务
-/
def check_22f965fc617c_37 : Clause := .duty "受教育者入学后提出退学的" "民办学校" "依照有关规定及时为受教育者办理退学、退费手续"
theorem rule_22f965fc617c_37 (f : Key → Fact) :
    evaluate check_22f965fc617c_37 f = .opposed ↔ Opposed check_22f965fc617c_37 f :=
  opposed_iff _ _
example : probes check_22f965fc617c_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十六条（节选）　小型微型民营经济组织发展为规模以上企业、限额以上企业的，县级以上人民政府及有关部门应当按规定给予过渡期间登记、税费、融资、统计等方面的便利和支持。
条件义务
-/
def check_ed5cd00fb3b2_26 : Clause := .duty "小型微型民营经济组织发展为规模以上企业、限额以上企业的" "县级以上人民政府及有关部门" "按规定给予过渡期间登记、税费、融资、统计等方面的便利和支持"
theorem rule_ed5cd00fb3b2_26 (f : Key → Fact) :
    evaluate check_ed5cd00fb3b2_26 f = .opposed ↔ Opposed check_ed5cd00fb3b2_26 f :=
  opposed_iff _ _
example : probes check_ed5cd00fb3b2_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第四十五条（节选）　对民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等已符合贷款审批条件的，金融机构不得额外要求法定代表人、股东、实际控制人、董事、监事、高级管理人员及其近亲属提供保证担保。
条件禁止
-/
def check_ed5cd00fb3b2_45 : Clause := .ban "对民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等已符合贷款审批条件的" "金融机构" "额外要求法定代表人、股东、实际控制人、董事、监事、高级管理人员及其近亲属提供保证担保"
theorem rule_ed5cd00fb3b2_45 (f : Key → Fact) :
    evaluate check_ed5cd00fb3b2_45 f = .opposed ↔ Opposed check_ed5cd00fb3b2_45 f :=
  opposed_iff _ _
example : probes check_ed5cd00fb3b2_45 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第七条（节选）　内部气象信息属于保密范围的，应当遵守国家有关规定。
条件义务
-/
def check_c50aadf5543a_7 : Clause := .duty "内部气象信息属于保密范围的" "" "遵守国家有关规定"
theorem rule_c50aadf5543a_7 (f : Key → Fact) :
    evaluate check_c50aadf5543a_7 f = .opposed ↔ Opposed check_c50aadf5543a_7 f :=
  opposed_iff _ _
example : probes check_c50aadf5543a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第十六条（节选）　遇险船舶、浮动设施、民用航空器上的人员经自救、他救解除险情的，应当及时向遇险地水上搜救指挥中心报告。
条件义务
-/
def check_918676760e8d_16 : Clause := .duty "遇险船舶、浮动设施、民用航空器上的人员经自救、他救解除险情的" "" "及时向遇险地水上搜救指挥中心报告"
theorem rule_918676760e8d_16 (f : Key → Fact) :
    evaluate check_918676760e8d_16 f = .opposed ↔ Opposed check_918676760e8d_16 f :=
  opposed_iff _ _
example : probes check_918676760e8d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第三十六条（节选）　财产被征用或者征用后毁坏、损耗、灭失的，应当依法给予补偿。
条件义务
-/
def check_918676760e8d_36 : Clause := .duty "财产被征用或者征用后毁坏、损耗、灭失的" "" "依法给予补偿"
theorem rule_918676760e8d_36 (f : Key → Fact) :
    evaluate check_918676760e8d_36 f = .opposed ↔ Opposed check_918676760e8d_36 f :=
  opposed_iff _ _
example : probes check_918676760e8d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十四条（节选）　生产建设单位没有能力编制水土保持方案的，应当委托具备相应技术能力的机构编制。
条件义务
-/
def check_6a7349b3b443_24 : Clause := .duty "生产建设单位没有能力编制水土保持方案的" "" "委托具备相应技术能力的机构编制"
theorem rule_6a7349b3b443_24 (f : Key → Fact) :
    evaluate check_6a7349b3b443_24 f = .opposed ↔ Opposed check_6a7349b3b443_24 f :=
  opposed_iff _ _
example : probes check_6a7349b3b443_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当由生产建设单位进行治理。
条件义务
-/
def check_6a7349b3b443_30 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "由生产建设单位进行治理"
theorem rule_6a7349b3b443_30 (f : Key → Fact) :
    evaluate check_6a7349b3b443_30 f = .opposed ↔ Opposed check_6a7349b3b443_30 f :=
  opposed_iff _ _
example : probes check_6a7349b3b443_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十七条（节选）　生产建设项目停建、缓建或者停工、停产的，生产建设单位应当对已经形成的路堤、堑坡、场地、堆土弃渣和施工道路等采取水土流失防治措施。
条件义务
-/
def check_6a7349b3b443_37 : Clause := .duty "生产建设项目停建、缓建或者停工、停产的" "生产建设单位" "对已经形成的路堤、堑坡、场地、堆土弃渣和施工道路等采取水土流失防治措施"
theorem rule_6a7349b3b443_37 (f : Key → Fact) :
    evaluate check_6a7349b3b443_37 f = .opposed ↔ Opposed check_6a7349b3b443_37 f :=
  opposed_iff _ _
example : probes check_6a7349b3b443_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第六条（节选）　其他领域专业规划涉及河道保护、治理和利用的，应当与河道保护、治理和利用相关专业规划相协调。
条件义务
-/
def check_e30c4a30459d_6 : Clause := .duty "其他领域专业规划涉及河道保护、治理和利用的" "" "与河道保护、治理和利用相关专业规划相协调"
theorem rule_e30c4a30459d_6 (f : Key → Fact) :
    evaluate check_e30c4a30459d_6 f = .opposed ↔ Opposed check_e30c4a30459d_6 f :=
  opposed_iff _ _
example : probes check_e30c4a30459d_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十一条（节选）　跨行政区域的，应当经共同的上一级人民政府批准后实施。
条件义务
-/
def check_e30c4a30459d_21 : Clause := .duty "跨行政区域的" "" "经共同的上一级人民政府批准后实施"
theorem rule_e30c4a30459d_21 (f : Key → Fact) :
    evaluate check_e30c4a30459d_21 f = .opposed ↔ Opposed check_e30c4a30459d_21 f :=
  opposed_iff _ _
example : probes check_e30c4a30459d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十二条（节选）　因工程建设确需迁建、改建、拆除原有水利设施的，建设单位应当承担所需费用并依法依规补偿。
条件义务
-/
def check_e30c4a30459d_22 : Clause := .duty "因工程建设确需迁建、改建、拆除原有水利设施的" "建设单位" "承担所需费用并依法依规补偿"
theorem rule_e30c4a30459d_22 (f : Key → Fact) :
    evaluate check_e30c4a30459d_22 f = .opposed ↔ Opposed check_e30c4a30459d_22 f :=
  opposed_iff _ _
example : probes check_e30c4a30459d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第四十条（节选）　在边境界河（江、湖）从事河道保护、治理和利用活动的，应当遵守边境管理相关法律、法规规定。
条件义务
-/
def check_e30c4a30459d_40 : Clause := .duty "在边境界河（江、湖）从事河道保护、治理和利用活动的" "" "遵守边境管理相关法律、法规规定"
theorem rule_e30c4a30459d_40 (f : Key → Fact) :
    evaluate check_e30c4a30459d_40 f = .opposed ↔ Opposed check_e30c4a30459d_40 f :=
  opposed_iff _ _
example : probes check_e30c4a30459d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十五条（节选）　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师为其提供法律援助。
条件义务
-/
def check_f3f7af0b30d0_15 : Clause := .duty "强制医疗案件的被申请人或者被告人没有委托诉讼代理人的" "人民法院" "通知法律援助机构指派律师为其提供法律援助"
theorem rule_f3f7af0b30d0_15 (f : Key → Fact) :
    evaluate check_f3f7af0b30d0_15 f = .opposed ↔ Opposed check_f3f7af0b30d0_15 f :=
  opposed_iff _ _
example : probes check_f3f7af0b30d0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第二十四条（节选）　申请人提交的申请材料不齐全的，法律援助机构应当一次性告知申请人需要补充的材料或者要求申请人作出说明。
条件义务
-/
def check_f3f7af0b30d0_24 : Clause := .duty "申请人提交的申请材料不齐全的" "法律援助机构" "一次性告知申请人需要补充的材料或者要求申请人作出说明"
theorem rule_f3f7af0b30d0_24 (f : Key → Fact) :
    evaluate check_f3f7af0b30d0_24 f = .opposed ↔ Opposed check_f3f7af0b30d0_24 f :=
  opposed_iff _ _
example : probes check_f3f7af0b30d0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第三十二条（节选）　法律援助人员代理受援人以和解或者调解方式解决纠纷的，应当按照有关规定取得受援人特别授权。
条件义务
-/
def check_f3f7af0b30d0_32 : Clause := .duty "法律援助人员代理受援人以和解或者调解方式解决纠纷的" "" "按照有关规定取得受援人特别授权"
theorem rule_f3f7af0b30d0_32 (f : Key → Fact) :
    evaluate check_f3f7af0b30d0_32 f = .opposed ↔ Opposed check_f3f7af0b30d0_32 f :=
  opposed_iff _ _
example : probes check_f3f7af0b30d0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第二十条（节选）　省人民政府测绘地理信息主管部门应当及时编制全省测绘成果目录，并向社会公布。
并列义务
-/
def check_e6885318f8d5_20 : Clause := .both "省人民政府测绘地理信息主管部门" "及时编制全省测绘成果目录" "向社会公布"
theorem rule_e6885318f8d5_20 (f : Key → Fact) :
    evaluate check_e6885318f8d5_20 f = .opposed ↔ Opposed check_e6885318f8d5_20 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第二十一条（节选）　测绘地理信息主管部门审查同意的，应当以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求。
条件义务
-/
def check_e6885318f8d5_21 : Clause := .duty "测绘地理信息主管部门审查同意的" "" "以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求"
theorem rule_e6885318f8d5_21 (f : Key → Fact) :
    evaluate check_e6885318f8d5_21 f = .opposed ↔ Opposed check_e6885318f8d5_21 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第二十九条（节选）　卫星导航定位基准站的建设和运行维护单位应当建立数据安全保障制度，并遵守保密法律、行政法规的规定。
并列义务
-/
def check_e6885318f8d5_29 : Clause := .both "卫星导航定位基准站的建设和运行维护单位" "建立数据安全保障制度" "遵守保密法律、行政法规的规定"
theorem rule_e6885318f8d5_29 (f : Key → Fact) :
    evaluate check_e6885318f8d5_29 f = .opposed ↔ Opposed check_e6885318f8d5_29 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十条（节选）　利用航空飞行器进行测绘地理信息活动的，应当遵守国家和省航空器管理、航空飞行管制的有关规定。
条件义务
-/
def check_e6885318f8d5_30 : Clause := .duty "利用航空飞行器进行测绘地理信息活动的" "" "遵守国家和省航空器管理、航空飞行管制的有关规定"
theorem rule_e6885318f8d5_30 (f : Key → Fact) :
    evaluate check_e6885318f8d5_30 f = .opposed ↔ Opposed check_e6885318f8d5_30 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十一条（节选）　制作智能网联汽车使用的基础地图、高级辅助驾驶地图、高精度地图、自动驾驶地图等导航电子地图的，应当具有导航电子地图制作测绘资质。
条件义务
-/
def check_e6885318f8d5_31 : Clause := .duty "制作智能网联汽车使用的基础地图、高级辅助驾驶地图、高精度地图、自动驾驶地图等导航电子地图的" "" "具有导航电子地图制作测绘资质"
theorem rule_e6885318f8d5_31 (f : Key → Fact) :
    evaluate check_e6885318f8d5_31 f = .opposed ↔ Opposed check_e6885318f8d5_31 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十五条（节选）　测绘地理信息项目实行招标投标的，应当按照相关法律、法规的规定执行。
条件义务
-/
def check_e6885318f8d5_35 : Clause := .duty "测绘地理信息项目实行招标投标的" "" "按照相关法律、法规的规定执行"
theorem rule_e6885318f8d5_35 (f : Key → Fact) :
    evaluate check_e6885318f8d5_35 f = .opposed ↔ Opposed check_e6885318f8d5_35 f :=
  opposed_iff _ _
example : probes check_e6885318f8d5_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第二十五条（节选）　因施工等特殊情况需要使用明火作业的，应当按照规定事先办理审批手续。
条件义务
-/
def check_b3b514684164_25 : Clause := .duty "因施工等特殊情况需要使用明火作业的" "" "按照规定事先办理审批手续"
theorem rule_b3b514684164_25 (f : Key → Fact) :
    evaluate check_b3b514684164_25 f = .opposed ↔ Opposed check_b3b514684164_25 f :=
  opposed_iff _ _
example : probes check_b3b514684164_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第三十一条（节选）　消防技术服务机构应当依法接受委托提供消防技术服务，并对服务质量负责。
并列义务
-/
def check_b3b514684164_31 : Clause := .both "消防技术服务机构" "依法接受委托提供消防技术服务" "对服务质量负责"
theorem rule_b3b514684164_31 (f : Key → Fact) :
    evaluate check_b3b514684164_31 f = .opposed ↔ Opposed check_b3b514684164_31 f :=
  opposed_iff _ _
example : probes check_b3b514684164_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第二十条（节选）　电信设施建设单位在建筑物上附挂电信线路或者设置小型天线、移动通信基站等电信设施的，应当优先设置在公共设施和公共机构所属建筑物上。
条件义务
-/
def check_dd381af9db56_20 : Clause := .duty "电信设施建设单位在建筑物上附挂电信线路或者设置小型天线、移动通信基站等电信设施的" "" "优先设置在公共设施和公共机构所属建筑物上"
theorem rule_dd381af9db56_20 (f : Key → Fact) :
    evaluate check_dd381af9db56_20 f = .opposed ↔ Opposed check_dd381af9db56_20 f :=
  opposed_iff _ _
example : probes check_dd381af9db56_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
