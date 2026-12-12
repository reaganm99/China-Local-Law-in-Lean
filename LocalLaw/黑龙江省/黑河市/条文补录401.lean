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

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第十二条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_d1e809aaf680_12 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_d1e809aaf680_12 (f : Key → Fact) :
    evaluate check_d1e809aaf680_12 f = .opposed ↔ Opposed check_d1e809aaf680_12 f :=
  opposed_iff _ _
example : probes check_d1e809aaf680_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第二十四条（节选）　有关专门委员会或者常务委员会工作机构牵头起草法规草案的，市人民政府有关部门应当参与配合。
条件义务
-/
def check_d1e809aaf680_24 : Clause := .duty "有关专门委员会或者常务委员会工作机构牵头起草法规草案的" "市人民政府有关部门" "参与配合"
theorem rule_d1e809aaf680_24 (f : Key → Fact) :
    evaluate check_d1e809aaf680_24 f = .opposed ↔ Opposed check_d1e809aaf680_24 f :=
  opposed_iff _ _
example : probes check_d1e809aaf680_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第三十条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_d1e809aaf680_30 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_d1e809aaf680_30 (f : Key → Fact) :
    evaluate check_d1e809aaf680_30 f = .opposed ↔ Opposed check_d1e809aaf680_30 f :=
  opposed_iff _ _
example : probes check_d1e809aaf680_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会书面说明情况。
条件义务
-/
def check_d1e809aaf680_74 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会书面说明情况"
theorem rule_d1e809aaf680_74 (f : Key → Fact) :
    evaluate check_d1e809aaf680_74 f = .opposed ↔ Opposed check_d1e809aaf680_74 f :=
  opposed_iff _ _
example : probes check_d1e809aaf680_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十五条（节选）　市人民代表大会及其常务委员会制定或者修改的地方性法规实施满一年的，有关机关、组织应当向常务委员会报告地方性法规的实施情况。
条件义务
-/
def check_d1e809aaf680_75 : Clause := .duty "市人民代表大会及其常务委员会制定或者修改的地方性法规实施满一年的" "有关机关、组织" "向常务委员会报告地方性法规的实施情况"
theorem rule_d1e809aaf680_75 (f : Key → Fact) :
    evaluate check_d1e809aaf680_75 f = .opposed ↔ Opposed check_d1e809aaf680_75 f :=
  opposed_iff _ _
example : probes check_d1e809aaf680_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十三条（节选）　因病或者其他特殊原因不能出席的，应当向常务委员会主任或者主任委托的副主任书面请假。
条件义务
-/
def check_b1cd00625b3f_13 : Clause := .duty "因病或者其他特殊原因不能出席的" "" "向常务委员会主任或者主任委托的副主任书面请假"
theorem rule_b1cd00625b3f_13 (f : Key → Fact) :
    evaluate check_b1cd00625b3f_13 f = .opposed ↔ Opposed check_b1cd00625b3f_13 f :=
  opposed_iff _ _
example : probes check_b1cd00625b3f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十条（节选）　常务委员会组成人员对答复不满意的，受询问机关负责人应当补充回答或者重新回答。
条件义务
-/
def check_b1cd00625b3f_40 : Clause := .duty "常务委员会组成人员对答复不满意的" "受询问机关负责人" "补充回答或者重新回答"
theorem rule_b1cd00625b3f_40 (f : Key → Fact) :
    evaluate check_b1cd00625b3f_40 f = .opposed ↔ Opposed check_b1cd00625b3f_40 f :=
  opposed_iff _ _
example : probes check_b1cd00625b3f_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第四十五条（节选）　在专门委员会会议上答复的，专门委员会应当向常务委员会或者主任会议提出报告。
条件义务
-/
def check_b1cd00625b3f_45 : Clause := .duty "在专门委员会会议上答复的" "专门委员会" "向常务委员会或者主任会议提出报告"
theorem rule_b1cd00625b3f_45 (f : Key → Fact) :
    evaluate check_b1cd00625b3f_45 f = .opposed ↔ Opposed check_b1cd00625b3f_45 f :=
  opposed_iff _ _
example : probes check_b1cd00625b3f_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第十二条（节选）　餐饮服务经营者通过餐饮外卖平台提供服务的，应当在平台页面标注餐品主辅配料、分量、口味以及建议用餐人数等信息。
条件义务
-/
def check_4bab1cb1801d_12 : Clause := .duty "餐饮服务经营者通过餐饮外卖平台提供服务的" "" "在平台页面标注餐品主辅配料、分量、口味以及建议用餐人数等信息"
theorem rule_4bab1cb1801d_12 (f : Key → Fact) :
    evaluate check_4bab1cb1801d_12 f = .opposed ↔ Opposed check_4bab1cb1801d_12 f :=
  opposed_iff _ _
example : probes check_4bab1cb1801d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第二十三条（节选）　有关部门应当及时依法处理餐饮浪费行为，并将处理结果告知投诉举报人。
并列义务
-/
def check_4bab1cb1801d_23 : Clause := .both "有关部门" "及时依法处理餐饮浪费行为" "将处理结果告知投诉举报人"
theorem rule_4bab1cb1801d_23 (f : Key → Fact) :
    evaluate check_4bab1cb1801d_23 f = .opposed ↔ Opposed check_4bab1cb1801d_23 f :=
  opposed_iff _ _
example : probes check_4bab1cb1801d_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第七条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_1ea02266a5bf_7 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_1ea02266a5bf_7 (f : Key → Fact) :
    evaluate check_1ea02266a5bf_7 f = .opposed ↔ Opposed check_1ea02266a5bf_7 f :=
  opposed_iff _ _
example : probes check_1ea02266a5bf_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第八条（节选）　本办法施行前住宅小区供热设施没有移交的，市、县（市、区）人民政府应当组织相关部门移交供热单位统一管理。
条件义务
-/
def check_1ea02266a5bf_8 : Clause := .duty "本办法施行前住宅小区供热设施没有移交的" "市、县（市、区）人民政府" "组织相关部门移交供热单位统一管理"
theorem rule_1ea02266a5bf_8 (f : Key → Fact) :
    evaluate check_1ea02266a5bf_8 f = .opposed ↔ Opposed check_1ea02266a5bf_8 f :=
  opposed_iff _ _
example : probes check_1ea02266a5bf_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十一条（节选）　由于热源单位或者供热单位原因造成停热四十八小时以上未达到本办法规定标准的，供热单位应当向热用户按日双倍退还热费。
条件义务
-/
def check_1ea02266a5bf_11 : Clause := .duty "由于热源单位或者供热单位原因造成停热四十八小时以上未达到本办法规定标准的" "供热单位" "向热用户按日双倍退还热费"
theorem rule_1ea02266a5bf_11 (f : Key → Fact) :
    evaluate check_1ea02266a5bf_11 f = .opposed ↔ Opposed check_1ea02266a5bf_11 f :=
  opposed_iff _ _
example : probes check_1ea02266a5bf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十六条（节选）　非居民热用户室内温度不达标的，供热单位应当按照合同约定承担相应违约责任。
条件义务
-/
def check_1ea02266a5bf_16 : Clause := .duty "非居民热用户室内温度不达标的" "供热单位" "按照合同约定承担相应违约责任"
theorem rule_1ea02266a5bf_16 (f : Key → Fact) :
    evaluate check_1ea02266a5bf_16 f = .opposed ↔ Opposed check_1ea02266a5bf_16 f :=
  opposed_iff _ _
example : probes check_1ea02266a5bf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十七条（节选）　热用户申请停止用热的，应当于每年度供热期开始三十日前向供热单位提出并办理相关手续。
条件义务
-/
def check_1ea02266a5bf_17 : Clause := .duty "热用户申请停止用热的" "" "于每年度供热期开始三十日前向供热单位提出并办理相关手续"
theorem rule_1ea02266a5bf_17 (f : Key → Fact) :
    evaluate check_1ea02266a5bf_17 f = .opposed ↔ Opposed check_1ea02266a5bf_17 f :=
  opposed_iff _ _
example : probes check_1ea02266a5bf_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十九条（节选）　热用户拒不交纳热费的，应当按照合同约定支付违约金。
条件义务
-/
def check_1ea02266a5bf_19 : Clause := .duty "热用户拒不交纳热费的" "" "按照合同约定支付违约金"
theorem rule_1ea02266a5bf_19 (f : Key → Fact) :
    evaluate check_1ea02266a5bf_19 f = .opposed ↔ Opposed check_1ea02266a5bf_19 f :=
  opposed_iff _ _
example : probes check_1ea02266a5bf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第十八条（节选）　交通运输部门、公安机关交通管理部门应当在试验路段设置明显标识，并及时向社会公布试验路段、试验时间。
并列义务
-/
def check_886aef6abb1e_18 : Clause := .both "交通运输部门、公安机关交通管理部门" "在试验路段设置明显标识" "及时向社会公布试验路段、试验时间"
theorem rule_886aef6abb1e_18 (f : Key → Fact) :
    evaluate check_886aef6abb1e_18 f = .opposed ↔ Opposed check_886aef6abb1e_18 f :=
  opposed_iff _ _
example : probes check_886aef6abb1e_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十七条（节选）　发生突发事件的，当事人应当保护现场并立即报警。
条件义务
-/
def check_886aef6abb1e_27 : Clause := .duty "发生突发事件的" "当事人" "保护现场并立即报警"
theorem rule_886aef6abb1e_27 (f : Key → Fact) :
    evaluate check_886aef6abb1e_27 f = .opposed ↔ Opposed check_886aef6abb1e_27 f :=
  opposed_iff _ _
example : probes check_886aef6abb1e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十二条（节选）　出现破损、污秽等影响市容的，应当及时整修、清洁。
条件义务
-/
def check_0667f4dd3dec_12 : Clause := .duty "出现破损、污秽等影响市容的" "" "及时整修、清洁"
theorem rule_0667f4dd3dec_12 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_12 f = .opposed ↔ Opposed check_0667f4dd3dec_12 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十七条（节选）　临时堆放的，应当进行苫盖。
条件义务
-/
def check_0667f4dd3dec_17 : Clause := .duty "临时堆放的" "" "进行苫盖"
theorem rule_0667f4dd3dec_17 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_17 f = .opposed ↔ Opposed check_0667f4dd3dec_17 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十八条（节选）　出现破损、松动、移位、丢失、污秽的，应当及时维修、更换、清洗或者油饰。
条件义务
-/
def check_0667f4dd3dec_18 : Clause := .duty "出现破损、松动、移位、丢失、污秽的" "" "及时维修、更换、清洗或者油饰"
theorem rule_0667f4dd3dec_18 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_18 f = .opposed ↔ Opposed check_0667f4dd3dec_18 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十七条（节选）　市容环境卫生主管部门应当合理确定功能照明设施、景观照明设施开启和关闭时间，并向社会公布。
并列义务
-/
def check_0667f4dd3dec_27 : Clause := .both "市容环境卫生主管部门" "合理确定功能照明设施、景观照明设施开启和关闭时间" "向社会公布"
theorem rule_0667f4dd3dec_27 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_27 f = .opposed ↔ Opposed check_0667f4dd3dec_27 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二十九条（节选）　设置户外广告、标识设施涉及其附着体物权的，应当事前征得有关权利人的同意。
条件义务
-/
def check_0667f4dd3dec_29 : Clause := .duty "设置户外广告、标识设施涉及其附着体物权的" "" "事前征得有关权利人的同意"
theorem rule_0667f4dd3dec_29 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_29 f = .opposed ↔ Opposed check_0667f4dd3dec_29 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三十七条（节选）　配套建设的环境卫生设施未经竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_0667f4dd3dec_37 : Clause := .ban "配套建设的环境卫生设施未经竣工验收或者验收不合格的" "" "投入使用"
theorem rule_0667f4dd3dec_37 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_37 f = .opposed ↔ Opposed check_0667f4dd3dec_37 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第四十条（节选）　化粪池堵塞的，应当及时疏通、清理。
条件义务
-/
def check_0667f4dd3dec_40 : Clause := .duty "化粪池堵塞的" "" "及时疏通、清理"
theorem rule_0667f4dd3dec_40 (f : Key → Fact) :
    evaluate check_0667f4dd3dec_40 f = .opposed ↔ Opposed check_0667f4dd3dec_40 f :=
  opposed_iff _ _
example : probes check_0667f4dd3dec_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
