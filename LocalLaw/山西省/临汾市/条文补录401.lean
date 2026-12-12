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

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第二十二条（节选）　因健康情况或者其他原因不能列席的，应当按照规定请假。
条件义务
-/
def check_b6a7b4277352_22 : Clause := .duty "因健康情况或者其他原因不能列席的" "" "按照规定请假"
theorem rule_b6a7b4277352_22 (f : Key → Fact) :
    evaluate check_b6a7b4277352_22 f = .opposed ↔ Opposed check_b6a7b4277352_22 f :=
  opposed_iff _ _
example : probes check_b6a7b4277352_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十五条（节选）　在代表团会议或者专门委员会答复的，有关代表团或者专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_b6a7b4277352_55 : Clause := .duty "在代表团会议或者专门委员会答复的" "有关代表团或者专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_b6a7b4277352_55 (f : Key → Fact) :
    evaluate check_b6a7b4277352_55 f = .opposed ↔ Opposed check_b6a7b4277352_55 f :=
  opposed_iff _ _
example : probes check_b6a7b4277352_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十六条（节选）　在专门委员会会议上答复的，有关专门委员会应当将答复质询案的情况向市人大常委会报告。
条件义务
-/
def check_b6a7b4277352_56 : Clause := .duty "在专门委员会会议上答复的" "有关专门委员会" "将答复质询案的情况向市人大常委会报告"
theorem rule_b6a7b4277352_56 (f : Key → Fact) :
    evaluate check_b6a7b4277352_56 f = .opposed ↔ Opposed check_b6a7b4277352_56 f :=
  opposed_iff _ _
example : probes check_b6a7b4277352_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十二条（节选）　已建学校的体育设施未达到相关标准的，应当采取措施达到规定的标准。
条件义务
-/
def check_b331c9de7f92_12 : Clause := .duty "已建学校的体育设施未达到相关标准的" "" "采取措施达到规定的标准"
theorem rule_b331c9de7f92_12 (f : Key → Fact) :
    evaluate check_b331c9de7f92_12 f = .opposed ↔ Opposed check_b331c9de7f92_12 f :=
  opposed_iff _ _
example : probes check_b331c9de7f92_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十三条（节选）　市、县（市、区）人民政府批准拆除公共体育设施或改变其功能、用途的，应当依照国家有关法律、法规的规定择地重建。
条件义务
-/
def check_b331c9de7f92_13 : Clause := .duty "市、县（市、区）人民政府批准拆除公共体育设施或改变其功能、用途的" "" "依照国家有关法律、法规的规定择地重建"
theorem rule_b331c9de7f92_13 (f : Key → Fact) :
    evaluate check_b331c9de7f92_13 f = .opposed ↔ Opposed check_b331c9de7f92_13 f :=
  opposed_iff _ _
example : probes check_b331c9de7f92_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第十八条（节选）　因训练、赛事、保养、维修、气候和安全等特殊情况需要暂停开放的，应当提前公告。
条件义务
-/
def check_b331c9de7f92_18 : Clause := .duty "因训练、赛事、保养、维修、气候和安全等特殊情况需要暂停开放的" "" "提前公告"
theorem rule_b331c9de7f92_18 (f : Key → Fact) :
    evaluate check_b331c9de7f92_18 f = .opposed ↔ Opposed check_b331c9de7f92_18 f :=
  opposed_iff _ _
example : probes check_b331c9de7f92_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第二十条（节选）　体育场馆的设施被征用期间或者征用后损毁、灭失的，应当给予相应的补偿。
条件义务
-/
def check_b331c9de7f92_20 : Clause := .duty "体育场馆的设施被征用期间或者征用后损毁、灭失的" "" "给予相应的补偿"
theorem rule_b331c9de7f92_20 (f : Key → Fact) :
    evaluate check_b331c9de7f92_20 f = .opposed ↔ Opposed check_b331c9de7f92_20 f :=
  opposed_iff _ _
example : probes check_b331c9de7f92_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第十九条（节选）　未经鉴定或者鉴定不合格的，不得投入使用。
条件禁止
-/
def check_78ea5423b7fe_19 : Clause := .ban "未经鉴定或者鉴定不合格的" "" "投入使用"
theorem rule_78ea5423b7fe_19 (f : Key → Fact) :
    evaluate check_78ea5423b7fe_19 f = .opposed ↔ Opposed check_78ea5423b7fe_19 f :=
  opposed_iff _ _
example : probes check_78ea5423b7fe_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十四条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当予以反馈。
条件义务
-/
def check_832ca0ef4d41_44 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "予以反馈"
theorem rule_832ca0ef4d41_44 (f : Key → Fact) :
    evaluate check_832ca0ef4d41_44 f = .opposed ↔ Opposed check_832ca0ef4d41_44 f :=
  opposed_iff _ _
example : probes check_832ca0ef4d41_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第五十二条（节选）　举行听证会的，应当在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告。
条件义务
-/
def check_832ca0ef4d41_52 : Clause := .duty "举行听证会的" "" "在听证会举行的十日前将听证会的内容、时间、地点、参加听证会的组织和人员等在媒体上予以公告"
theorem rule_832ca0ef4d41_52 (f : Key → Fact) :
    evaluate check_832ca0ef4d41_52 f = .opposed ↔ Opposed check_832ca0ef4d41_52 f :=
  opposed_iff _ _
example : probes check_832ca0ef4d41_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第六十六条（节选）　法规被修改的，应当公布修改决定和修改后的法规文本。
条件义务
-/
def check_832ca0ef4d41_66 : Clause := .duty "法规被修改的" "" "公布修改决定和修改后的法规文本"
theorem rule_832ca0ef4d41_66 (f : Key → Fact) :
    evaluate check_832ca0ef4d41_66 f = .opposed ↔ Opposed check_832ca0ef4d41_66 f :=
  opposed_iff _ _
example : probes check_832ca0ef4d41_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第八条（节选）　接到举报和投诉的单位应当及时处理，并对举报、投诉人的相关信息予以保密。
并列义务
-/
def check_35e55a0b33be_8 : Clause := .both "接到举报和投诉的单位" "及时处理" "对举报、投诉人的相关信息予以保密"
theorem rule_35e55a0b33be_8 (f : Key → Fact) :
    evaluate check_35e55a0b33be_8 f = .opposed ↔ Opposed check_35e55a0b33be_8 f :=
  opposed_iff _ _
example : probes check_35e55a0b33be_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十五条（节选）　携带外地犬只进入本市的，应当持有犬只狂犬病免疫证明。
条件义务
-/
def check_35e55a0b33be_15 : Clause := .duty "携带外地犬只进入本市的" "" "持有犬只狂犬病免疫证明"
theorem rule_35e55a0b33be_15 (f : Key → Fact) :
    evaluate check_35e55a0b33be_15 f = .opposed ↔ Opposed check_35e55a0b33be_15 f :=
  opposed_iff _ _
example : probes check_35e55a0b33be_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第七条（节选）　市人民政府城市管理主管部门应当建立对违法处置建筑垃圾行为的举报奖励制度，并将举报方式向社会公布。
并列义务
-/
def check_c74753939a5b_7 : Clause := .both "市人民政府城市管理主管部门" "建立对违法处置建筑垃圾行为的举报奖励制度" "将举报方式向社会公布"
theorem rule_c74753939a5b_7 (f : Key → Fact) :
    evaluate check_c74753939a5b_7 f = .opposed ↔ Opposed check_c74753939a5b_7 f :=
  opposed_iff _ _
example : probes check_c74753939a5b_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十二条（节选）　已建成的，应当限期搬迁或关停。
条件义务
-/
def check_d442be7e0010_32 : Clause := .duty "已建成的" "" "限期搬迁或关停"
theorem rule_d442be7e0010_32 (f : Key → Fact) :
    evaluate check_d442be7e0010_32 f = .opposed ↔ Opposed check_d442be7e0010_32 f :=
  opposed_iff _ _
example : probes check_d442be7e0010_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第二十五条（节选）　公民应当热情真诚对待外来人员，并提供力所能及的帮助。
并列义务
-/
def check_f2d790909ac1_25 : Clause := .both "公民" "热情真诚对待外来人员" "提供力所能及的帮助"
theorem rule_f2d790909ac1_25 (f : Key → Fact) :
    evaluate check_f2d790909ac1_25 f = .opposed ↔ Opposed check_f2d790909ac1_25 f :=
  opposed_iff _ _
example : probes check_f2d790909ac1_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第三十条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_f2d790909ac1_30 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_f2d790909ac1_30 (f : Key → Fact) :
    evaluate check_f2d790909ac1_30 f = .opposed ↔ Opposed check_f2d790909ac1_30 f :=
  opposed_iff _ _
example : probes check_f2d790909ac1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当安排资金用于重点旅游资源保护和开发，并根据经济发展情况以及旅游资源保护和开发需要逐年增加。
并列义务
-/
def check_02a3183be6c9_22 : Clause := .both "市、县（市、区）人民政府" "安排资金用于重点旅游资源保护和开发" "根据经济发展情况以及旅游资源保护和开发需要逐年增加"
theorem rule_02a3183be6c9_22 (f : Key → Fact) :
    evaluate check_02a3183be6c9_22 f = .opposed ↔ Opposed check_02a3183be6c9_22 f :=
  opposed_iff _ _
example : probes check_02a3183be6c9_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第八条（节选）　对不符合国土空间用途管制要求的，自然资源主管部门不得办理规划许可。
条件禁止
-/
def check_0653bb47e2a6_8 : Clause := .ban "对不符合国土空间用途管制要求的" "自然资源主管部门" "办理规划许可"
theorem rule_0653bb47e2a6_8 (f : Key → Fact) :
    evaluate check_0653bb47e2a6_8 f = .opposed ↔ Opposed check_0653bb47e2a6_8 f :=
  opposed_iff _ _
example : probes check_0653bb47e2a6_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第十四条（节选）　从事生产建设活动造成水土流失的，生产建设单位应当按照国家水土流失防治标准进行治理。
条件义务
-/
def check_0653bb47e2a6_14 : Clause := .duty "从事生产建设活动造成水土流失的" "生产建设单位" "按照国家水土流失防治标准进行治理"
theorem rule_0653bb47e2a6_14 (f : Key → Fact) :
    evaluate check_0653bb47e2a6_14 f = .opposed ↔ Opposed check_0653bb47e2a6_14 f :=
  opposed_iff _ _
example : probes check_0653bb47e2a6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第十四条（节选）　未完成燃煤总量控制任务的，市行政审批主管部门应当暂停审批该地区新增燃煤消费总量的建设项目。
条件义务
-/
def check_80641606b31d_14 : Clause := .duty "未完成燃煤总量控制任务的" "市行政审批主管部门" "暂停审批该地区新增燃煤消费总量的建设项目"
theorem rule_80641606b31d_14 (f : Key → Fact) :
    evaluate check_80641606b31d_14 f = .opposed ↔ Opposed check_80641606b31d_14 f :=
  opposed_iff _ _
example : probes check_80641606b31d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第三十条（节选）　因客观条件无法设置集中停放点位、充电设施的，应当划出一定的安全区域集中管理。
条件义务
-/
def check_b2dfcd624314_30 : Clause := .duty "因客观条件无法设置集中停放点位、充电设施的" "" "划出一定的安全区域集中管理"
theorem rule_b2dfcd624314_30 (f : Key → Fact) :
    evaluate check_b2dfcd624314_30 f = .opposed ↔ Opposed check_b2dfcd624314_30 f :=
  opposed_iff _ _
example : probes check_b2dfcd624314_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第二十条（节选）　在不可移动红色文化资源内举办陈列展览、进行影视拍摄活动的，应当事先征求所在地文化和旅游部门或者退役军人事务部门的意见。
条件义务
-/
def check_91d93685b12e_20 : Clause := .duty "在不可移动红色文化资源内举办陈列展览、进行影视拍摄活动的" "" "事先征求所在地文化和旅游部门或者退役军人事务部门的意见"
theorem rule_91d93685b12e_20 (f : Key → Fact) :
    evaluate check_91d93685b12e_20 f = .opposed ↔ Opposed check_91d93685b12e_20 f :=
  opposed_iff _ _
example : probes check_91d93685b12e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十六条（节选）　市、县（市、区）人民政府应当将水质良好、水量稳定的水井、水库、河流作为区域发展预留饮用水水源，并按照水功能区划、水环境功能区划确定的要求加以保护。
并列义务
-/
def check_95c4083e6d74_16 : Clause := .both "市、县（市、区）人民政府" "将水质良好、水量稳定的水井、水库、河流作为区域发展预留饮用水水源" "按照水功能区划、水环境功能区划确定的要求加以保护"
theorem rule_95c4083e6d74_16 (f : Key → Fact) :
    evaluate check_95c4083e6d74_16 f = .opposed ↔ Opposed check_95c4083e6d74_16 f :=
  opposed_iff _ _
example : probes check_95c4083e6d74_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
