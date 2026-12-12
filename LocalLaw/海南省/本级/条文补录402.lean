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

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十五条（节选）　各级河长、湖长相关信息发生变化的，应当在1个月内予以更新。
条件义务
-/
def check_74a952cfd2f9_15 : Clause := .duty "各级河长、湖长相关信息发生变化的" "" "在1个月内予以更新"
theorem rule_74a952cfd2f9_15 (f : Key → Fact) :
    evaluate check_74a952cfd2f9_15 f = .opposed ↔ Opposed check_74a952cfd2f9_15 f :=
  opposed_iff _ _
example : probes check_74a952cfd2f9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第十四条（节选）　出海边防证件丢失或者损毁的，应当及时申请补办。
条件义务
-/
def check_6ac0902661c9_14 : Clause := .duty "出海边防证件丢失或者损毁的" "" "及时申请补办"
theorem rule_6ac0902661c9_14 (f : Key → Fact) :
    evaluate check_6ac0902661c9_14 f = .opposed ↔ Opposed check_6ac0902661c9_14 f :=
  opposed_iff _ _
example : probes check_6ac0902661c9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第二十九条（节选）　出海船舶和人员因紧急避险及其他不可抗力需要进入军事管理区的，应当服从军事机关的安排。
条件义务
-/
def check_6ac0902661c9_29 : Clause := .duty "出海船舶和人员因紧急避险及其他不可抗力需要进入军事管理区的" "" "服从军事机关的安排"
theorem rule_6ac0902661c9_29 (f : Key → Fact) :
    evaluate check_6ac0902661c9_29 f = .opposed ↔ Opposed check_6ac0902661c9_29 f :=
  opposed_iff _ _
example : probes check_6ac0902661c9_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第五条（节选）　省人民政府和沿海市、县、自治县人民政府应当将沿海防护林建设、管理和保护经费纳入本级财政预算，并逐步增加资金投入。
并列义务
-/
def check_8e65e8c1b75f_5 : Clause := .both "省人民政府和沿海市、县、自治县人民政府" "将沿海防护林建设、管理和保护经费纳入本级财政预算" "逐步增加资金投入"
theorem rule_8e65e8c1b75f_5 (f : Key → Fact) :
    evaluate check_8e65e8c1b75f_5 f = .opposed ↔ Opposed check_8e65e8c1b75f_5 f :=
  opposed_iff _ _
example : probes check_8e65e8c1b75f_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第九条（节选）　建设电力、广播电视、通信设施等电磁波发射装置系统的，应当按照国家有关标准合理避让已建卫星导航定位基准站。
条件义务
-/
def check_259d9aa9d1dc_9 : Clause := .duty "建设电力、广播电视、通信设施等电磁波发射装置系统的" "" "按照国家有关标准合理避让已建卫星导航定位基准站"
theorem rule_259d9aa9d1dc_9 (f : Key → Fact) :
    evaluate check_259d9aa9d1dc_9 f = .opposed ↔ Opposed check_259d9aa9d1dc_9 f :=
  opposed_iff _ _
example : probes check_259d9aa9d1dc_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十二条（节选）　建立地理信息系统或者使用地理信息数据建设其他专业信息系统的，应当采用符合国家标准的基础地理信息数据。
条件义务
-/
def check_259d9aa9d1dc_12 : Clause := .duty "建立地理信息系统或者使用地理信息数据建设其他专业信息系统的" "" "采用符合国家标准的基础地理信息数据"
theorem rule_259d9aa9d1dc_12 (f : Key → Fact) :
    evaluate check_259d9aa9d1dc_12 f = .opposed ↔ Opposed check_259d9aa9d1dc_12 f :=
  opposed_iff _ _
example : probes check_259d9aa9d1dc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第十四条（节选）　测绘单位应当在测绘资质证书核准的业务范围和作业限额内进行测绘地理信息活动，并按照国家有关规定报送测绘资质年度报告。
并列义务
-/
def check_259d9aa9d1dc_14 : Clause := .both "测绘单位" "在测绘资质证书核准的业务范围和作业限额内进行测绘地理信息活动" "按照国家有关规定报送测绘资质年度报告"
theorem rule_259d9aa9d1dc_14 (f : Key → Fact) :
    evaluate check_259d9aa9d1dc_14 f = .opposed ↔ Opposed check_259d9aa9d1dc_14 f :=
  opposed_iff _ _
example : probes check_259d9aa9d1dc_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第二十二条（节选）　本省有关部门和单位确需向外国组织或者个人及外商投资企业提供涉密测绘成果资料的，应当按照国家有关规定处理和报批。
条件义务
-/
def check_259d9aa9d1dc_22 : Clause := .duty "本省有关部门和单位确需向外国组织或者个人及外商投资企业提供涉密测绘成果资料的" "" "按照国家有关规定处理和报批"
theorem rule_259d9aa9d1dc_22 (f : Key → Fact) :
    evaluate check_259d9aa9d1dc_22 f = .opposed ↔ Opposed check_259d9aa9d1dc_22 f :=
  opposed_iff _ _
example : probes check_259d9aa9d1dc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第三十一条（节选）　省和市、县、自治县测绘地理信息主管部门应当建立测绘地理信息单位和个人信用档案，并依法提供查询服务。
并列义务
-/
def check_259d9aa9d1dc_31 : Clause := .both "省和市、县、自治县测绘地理信息主管部门" "建立测绘地理信息单位和个人信用档案" "依法提供查询服务"
theorem rule_259d9aa9d1dc_31 (f : Key → Fact) :
    evaluate check_259d9aa9d1dc_31 f = .opposed ↔ Opposed check_259d9aa9d1dc_31 f :=
  opposed_iff _ _
example : probes check_259d9aa9d1dc_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十条（节选）　省和沿海市、县、自治县人民政府应当采取多种渠道筹集海上搜救经费，并将应承担的海上搜救应急保障资金纳入本级财政预算。
并列义务
-/
def check_40a5c8f5e54a_10 : Clause := .both "省和沿海市、县、自治县人民政府" "采取多种渠道筹集海上搜救经费" "将应承担的海上搜救应急保障资金纳入本级财政预算"
theorem rule_40a5c8f5e54a_10 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_10 f = .opposed ↔ Opposed check_40a5c8f5e54a_10 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十一条（节选）　海上搜救机构应当建立海上搜救值班制度，并保持24小时值班。
并列义务
-/
def check_40a5c8f5e54a_11 : Clause := .both "海上搜救机构" "建立海上搜救值班制度" "保持24小时值班"
theorem rule_40a5c8f5e54a_11 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_11 f = .opposed ↔ Opposed check_40a5c8f5e54a_11 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十二条（节选）　气象、海洋、地震等部门应当按照各自职责发布预警信息，并及时向海上搜救机构提供可能造成海上险情的信息。
并列义务
-/
def check_40a5c8f5e54a_12 : Clause := .both "气象、海洋、地震等部门" "按照各自职责发布预警信息" "及时向海上搜救机构提供可能造成海上险情的信息"
theorem rule_40a5c8f5e54a_12 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_12 f = .opposed ↔ Opposed check_40a5c8f5e54a_12 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第十八条（节选）　有正当理由不能立即执行指令的，应当及时报告海上搜救机构。
条件义务
-/
def check_40a5c8f5e54a_18 : Clause := .duty "有正当理由不能立即执行指令的" "" "及时报告海上搜救机构"
theorem rule_40a5c8f5e54a_18 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_18 f = .opposed ↔ Opposed check_40a5c8f5e54a_18 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十五条（节选）　外省籍船舶、设施、航空器在本省管辖海域发生险情的，海上搜救机构应当及时通报其所属地海上搜救机构或者人民政府。
条件义务
-/
def check_40a5c8f5e54a_25 : Clause := .duty "外省籍船舶、设施、航空器在本省管辖海域发生险情的" "海上搜救机构" "及时通报其所属地海上搜救机构或者人民政府"
theorem rule_40a5c8f5e54a_25 (f : Key → Fact) :
    evaluate check_40a5c8f5e54a_25 f = .opposed ↔ Opposed check_40a5c8f5e54a_25 f :=
  opposed_iff _ _
example : probes check_40a5c8f5e54a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第五条（节选）　法律、法规未作规定的，应当向公安机关海岸管理部门报告。
条件义务
-/
def check_86af813c2d78_5 : Clause := .duty "法律、法规未作规定的" "" "向公安机关海岸管理部门报告"
theorem rule_86af813c2d78_5 (f : Key → Fact) :
    evaluate check_86af813c2d78_5 f = .opposed ↔ Opposed check_86af813c2d78_5 f :=
  opposed_iff _ _
example : probes check_86af813c2d78_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第四条（节选）　船舶污染事故给渔业造成损害的，应当吸收渔业行政主管部门参与调查处理。
条件义务
-/
def check_cf28889c0d39_4 : Clause := .duty "船舶污染事故给渔业造成损害的" "" "吸收渔业行政主管部门参与调查处理"
theorem rule_cf28889c0d39_4 (f : Key → Fact) :
    evaluate check_cf28889c0d39_4 f = .opposed ↔ Opposed check_cf28889c0d39_4 f :=
  opposed_iff _ _
example : probes check_cf28889c0d39_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十一条（节选）　养殖废水未经处理或经处理不符合标准的，不得排放。
条件禁止
-/
def check_cf28889c0d39_21 : Clause := .ban "养殖废水未经处理或经处理不符合标准的" "" "排放"
theorem rule_cf28889c0d39_21 (f : Key → Fact) :
    evaluate check_cf28889c0d39_21 f = .opposed ↔ Opposed check_cf28889c0d39_21 f :=
  opposed_iff _ _
example : probes check_cf28889c0d39_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十二条（节选）　因国家和省重点建设项目需要的，应当在工程建设的同时采取必要的海洋环境保护或者生态修复措施。
条件义务
-/
def check_cf28889c0d39_22 : Clause := .duty "因国家和省重点建设项目需要的" "" "在工程建设的同时采取必要的海洋环境保护或者生态修复措施"
theorem rule_cf28889c0d39_22 (f : Key → Fact) :
    evaluate check_cf28889c0d39_22 f = .opposed ↔ Opposed check_cf28889c0d39_22 f :=
  opposed_iff _ _
example : probes check_cf28889c0d39_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十四条（节选）　经批准围海、填海的，应当采取先围后填的方式进行围海、填海。
条件义务
-/
def check_cf28889c0d39_24 : Clause := .duty "经批准围海、填海的" "" "采取先围后填的方式进行围海、填海"
theorem rule_cf28889c0d39_24 (f : Key → Fact) :
    evaluate check_cf28889c0d39_24 f = .opposed ↔ Opposed check_cf28889c0d39_24 f :=
  opposed_iff _ _
example : probes check_cf28889c0d39_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十五条（节选）　向海域排放陆源污染物的，应当执行国家或者本省标准和有关规定。
条件义务
-/
def check_cf28889c0d39_25 : Clause := .duty "向海域排放陆源污染物的" "" "执行国家或者本省标准和有关规定"
theorem rule_cf28889c0d39_25 (f : Key → Fact) :
    evaluate check_cf28889c0d39_25 f = .opposed ↔ Opposed check_cf28889c0d39_25 f :=
  opposed_iff _ _
example : probes check_cf28889c0d39_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十八条（节选）　从事船舶污染物、废弃物、船舶垃圾接收、船舶清舱、洗舱作业活动的，必须具备相应的接收处理能力。
条件义务
-/
def check_cf28889c0d39_28 : Clause := .duty "从事船舶污染物、废弃物、船舶垃圾接收、船舶清舱、洗舱作业活动的" "" "具备相应的接收处理能力"
theorem rule_cf28889c0d39_28 (f : Key → Fact) :
    evaluate check_cf28889c0d39_28 f = .opposed ↔ Opposed check_cf28889c0d39_28 f :=
  opposed_iff _ _
example : probes check_cf28889c0d39_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十五条（节选）　情况紧急、需要当场实施的，应当及时报告并补办手续。
条件义务
-/
def check_ea681ae97780_15 : Clause := .duty "情况紧急、需要当场实施的" "" "及时报告并补办手续"
theorem rule_ea681ae97780_15 (f : Key → Fact) :
    evaluate check_ea681ae97780_15 f = .opposed ↔ Opposed check_ea681ae97780_15 f :=
  opposed_iff _ _
example : probes check_ea681ae97780_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十六条（节选）　不能出示检查码的，应当出示检查通知书。
条件义务
-/
def check_ea681ae97780_16 : Clause := .duty "不能出示检查码的" "" "出示检查通知书"
theorem rule_ea681ae97780_16 (f : Key → Fact) :
    evaluate check_ea681ae97780_16 f = .opposed ↔ Opposed check_ea681ae97780_16 f :=
  opposed_iff _ _
example : probes check_ea681ae97780_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第九条（节选）　对湿地可能造成或者已经造成较大危害的，应当报告上一级主管部门。
条件义务
-/
def check_5ff4e28f3b90_9 : Clause := .duty "对湿地可能造成或者已经造成较大危害的" "" "报告上一级主管部门"
theorem rule_5ff4e28f3b90_9 (f : Key → Fact) :
    evaluate check_5ff4e28f3b90_9 f = .opposed ↔ Opposed check_5ff4e28f3b90_9 f :=
  opposed_iff _ _
example : probes check_5ff4e28f3b90_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十二条（节选）　确因国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目、省重点建设项目或者经依法批准的公益项目需要占用省级重要湿地的，应当征求省人民政府林业主管部门的意见。
条件义务
-/
def check_5ff4e28f3b90_12 : Clause := .duty "确因国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目、省重点建设项目或者经依法批准的公益项目需要占用省级重要湿地的" "" "征求省人民政府林业主管部门的意见"
theorem rule_5ff4e28f3b90_12 (f : Key → Fact) :
    evaluate check_5ff4e28f3b90_12 f = .opposed ↔ Opposed check_5ff4e28f3b90_12 f :=
  opposed_iff _ _
example : probes check_5ff4e28f3b90_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第九条（节选）　配套建设燃气设施的，应当与主体工程同时设计、同时施工、同时竣工验收。
条件义务
-/
def check_1f668803a248_9 : Clause := .duty "配套建设燃气设施的" "" "与主体工程同时设计、同时施工、同时竣工验收"
theorem rule_1f668803a248_9 (f : Key → Fact) :
    evaluate check_1f668803a248_9 f = .opposed ↔ Opposed check_1f668803a248_9 f :=
  opposed_iff _ _
example : probes check_1f668803a248_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二十一条（节选）　制定和调整居民管道燃气价格的，应当进行公开听证。
条件义务
-/
def check_1f668803a248_21 : Clause := .duty "制定和调整居民管道燃气价格的" "" "进行公开听证"
theorem rule_1f668803a248_21 (f : Key → Fact) :
    evaluate check_1f668803a248_21 f = .opposed ↔ Opposed check_1f668803a248_21 f :=
  opposed_iff _ _
example : probes check_1f668803a248_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十三条（节选）　市、县、自治县人民政府应当对本行政区域内的生态保护红线设立地理界标和宣传牌，并在显著位置设立警示标志。
并列义务
-/
def check_5b94af03ea2b_13 : Clause := .both "市、县、自治县人民政府" "对本行政区域内的生态保护红线设立地理界标和宣传牌" "在显著位置设立警示标志"
theorem rule_5b94af03ea2b_13 (f : Key → Fact) :
    evaluate check_5b94af03ea2b_13 f = .opposed ↔ Opposed check_5b94af03ea2b_13 f :=
  opposed_iff _ _
example : probes check_5b94af03ea2b_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十三条（节选）　受偿的单位应当将生态保护补偿资金使用情况进行公示，并按照规定向主管部门报告生态保护补偿资金的使用情况。
并列义务
-/
def check_edc8d98f497f_23 : Clause := .both "受偿的单位" "将生态保护补偿资金使用情况进行公示" "按照规定向主管部门报告生态保护补偿资金的使用情况"
theorem rule_edc8d98f497f_23 (f : Key → Fact) :
    evaluate check_edc8d98f497f_23 f = .opposed ↔ Opposed check_edc8d98f497f_23 f :=
  opposed_iff _ _
example : probes check_edc8d98f497f_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第六条（节选）　省和市、县、自治县人民政府生态环境主管部门应当会同有关部门按照监测规范建设本级生态环境质量监测站（点），并报上一级生态环境主管部门备案。
并列义务
-/
def check_764739cdae21_6 : Clause := .both "省和市、县、自治县人民政府生态环境主管部门" "会同有关部门按照监测规范建设本级生态环境质量监测站（点）" "报上一级生态环境主管部门备案"
theorem rule_764739cdae21_6 (f : Key → Fact) :
    evaluate check_764739cdae21_6 f = .opposed ↔ Opposed check_764739cdae21_6 f :=
  opposed_iff _ _
example : probes check_764739cdae21_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十七条（节选）　生态环境监测机构、排污单位应当如实记录生态环境监测活动中的相关数据、资料等信息，并上传至生态环境监测数据平台。
并列义务
-/
def check_764739cdae21_17 : Clause := .both "生态环境监测机构、排污单位" "如实记录生态环境监测活动中的相关数据、资料等信息" "上传至生态环境监测数据平台"
theorem rule_764739cdae21_17 (f : Key → Fact) :
    evaluate check_764739cdae21_17 f = .opposed ↔ Opposed check_764739cdae21_17 f :=
  opposed_iff _ _
example : probes check_764739cdae21_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十条（节选）　因规划调整等原因需要对电信设施拆迁重建的，应当在电信设施拆迁前安排重建所需用地。
条件义务
-/
def check_9cae984094d0_10 : Clause := .duty "因规划调整等原因需要对电信设施拆迁重建的" "" "在电信设施拆迁前安排重建所需用地"
theorem rule_9cae984094d0_10 (f : Key → Fact) :
    evaluate check_9cae984094d0_10 f = .opposed ↔ Opposed check_9cae984094d0_10 f :=
  opposed_iff _ _
example : probes check_9cae984094d0_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十九条（节选）　已有的电信设施具备条件的，应当按照国家规定开放共享。
条件义务
-/
def check_9cae984094d0_19 : Clause := .duty "已有的电信设施具备条件的" "" "按照国家规定开放共享"
theorem rule_9cae984094d0_19 (f : Key → Fact) :
    evaluate check_9cae984094d0_19 f = .opposed ↔ Opposed check_9cae984094d0_19 f :=
  opposed_iff _ _
example : probes check_9cae984094d0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第二十三条（节选）　对可能影响电信设施安全运行的，相关行政部门应当和省电信管理机构协调解决。
条件义务
-/
def check_9cae984094d0_23 : Clause := .duty "对可能影响电信设施安全运行的" "相关行政部门" "和省电信管理机构协调解决"
theorem rule_9cae984094d0_23 (f : Key → Fact) :
    evaluate check_9cae984094d0_23 f = .opposed ↔ Opposed check_9cae984094d0_23 f :=
  opposed_iff _ _
example : probes check_9cae984094d0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十五条（节选）　以招标拍卖挂牌方式出让探矿权的，省人民政府自然资源主管部门应当在招标拍卖挂牌公告和有关文件中明确探矿权申请人资格要求、勘查权利义务和违约责任等内容。
条件义务
-/
def check_06c0be1e6aae_15 : Clause := .duty "以招标拍卖挂牌方式出让探矿权的" "省人民政府自然资源主管部门" "在招标拍卖挂牌公告和有关文件中明确探矿权申请人资格要求、勘查权利义务和违约责任等内容"
theorem rule_06c0be1e6aae_15 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_15 f = .opposed ↔ Opposed check_06c0be1e6aae_15 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三十条（节选）　需要压覆矿床进行建设的，应当报请省人民政府自然资源主管部门批准。
条件义务
-/
def check_06c0be1e6aae_30 : Clause := .duty "需要压覆矿床进行建设的" "" "报请省人民政府自然资源主管部门批准"
theorem rule_06c0be1e6aae_30 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_30 f = .opposed ↔ Opposed check_06c0be1e6aae_30 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十条（节选）　以招标拍卖挂牌方式出让采矿权的，自然资源主管部门应当在招标拍卖挂牌公告和有关文件中明确采矿权申请人资格、开采矿产资源的权利义务和违约责任、矿山地质环境保护与治理恢复、建设绿色矿山等内容。
条件义务
-/
def check_06c0be1e6aae_40 : Clause := .duty "以招标拍卖挂牌方式出让采矿权的" "自然资源主管部门" "在招标拍卖挂牌公告和有关文件中明确采矿权申请人资格、开采矿产资源的权利义务和违约责任、矿山地质环境保护与治理恢复、建设绿色矿山等内容"
theorem rule_06c0be1e6aae_40 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_40 f = .opposed ↔ Opposed check_06c0be1e6aae_40 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十二条（节选）　采矿权人调整矿产资源开发利用方案的，应当报经颁发采矿许可证的自然资源主管部门同意。
条件义务
-/
def check_06c0be1e6aae_42 : Clause := .duty "采矿权人调整矿产资源开发利用方案的" "" "报经颁发采矿许可证的自然资源主管部门同意"
theorem rule_06c0be1e6aae_42 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_42 f = .opposed ↔ Opposed check_06c0be1e6aae_42 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十五条（节选）　需要延续采矿期限的，应当在采矿许可证有效期届满前六十日内向颁发采矿许可证的自然资源主管部门提出申请。
条件义务
-/
def check_06c0be1e6aae_45 : Clause := .duty "需要延续采矿期限的" "" "在采矿许可证有效期届满前六十日内向颁发采矿许可证的自然资源主管部门提出申请"
theorem rule_06c0be1e6aae_45 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_45 f = .opposed ↔ Opposed check_06c0be1e6aae_45 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第四十八条（节选）　在本省开采锆英石砂矿、钛铁矿砂矿、钼矿、石英砂矿等特定矿产资源的，应当进行深加工。
条件义务
-/
def check_06c0be1e6aae_48 : Clause := .duty "在本省开采锆英石砂矿、钛铁矿砂矿、钼矿、石英砂矿等特定矿产资源的" "" "进行深加工"
theorem rule_06c0be1e6aae_48 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_48 f = .opposed ↔ Opposed check_06c0be1e6aae_48 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第五十二条（节选）　转让国家出资勘查所形成的探矿权、采矿权的，应当依法进行评估并处置。
条件义务
-/
def check_06c0be1e6aae_52 : Clause := .duty "转让国家出资勘查所形成的探矿权、采矿权的" "" "依法进行评估并处置"
theorem rule_06c0be1e6aae_52 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_52 f = .opposed ↔ Opposed check_06c0be1e6aae_52 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第七十一条（节选）　违法开采造成矿产资源损失的，应当依法按照矿产资源实际损失价值进行赔偿。
条件义务
-/
def check_06c0be1e6aae_71 : Clause := .duty "违法开采造成矿产资源损失的" "" "依法按照矿产资源实际损失价值进行赔偿"
theorem rule_06c0be1e6aae_71 (f : Key → Fact) :
    evaluate check_06c0be1e6aae_71 f = .opposed ↔ Opposed check_06c0be1e6aae_71 f :=
  opposed_iff _ _
example : probes check_06c0be1e6aae_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十五条（节选）　公民同违法犯罪行为作斗争致伤的，医疗单位必须无条件地及时抢救和治疗。
条件义务
-/
def check_87004d71769d_35 : Clause := .duty "公民同违法犯罪行为作斗争致伤的" "医疗单位" "无条件地及时抢救和治疗"
theorem rule_87004d71769d_35 (f : Key → Fact) :
    evaluate check_87004d71769d_35 f = .opposed ↔ Opposed check_87004d71769d_35 f :=
  opposed_iff _ _
example : probes check_87004d71769d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第十一条（节选）　税务机关应当依法查处，并及时反馈处理结果。
并列义务
-/
def check_4aad6caace83_11 : Clause := .both "税务机关" "依法查处" "及时反馈处理结果"
theorem rule_4aad6caace83_11 (f : Key → Fact) :
    evaluate check_4aad6caace83_11 f = .opposed ↔ Opposed check_4aad6caace83_11 f :=
  opposed_iff _ _
example : probes check_4aad6caace83_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第二十一条（节选）　有关部门和单位发现纳税人、缴费人不符合税费优惠条件的，应当协助税务机关依法处理。
条件义务
-/
def check_4aad6caace83_21 : Clause := .duty "有关部门和单位发现纳税人、缴费人不符合税费优惠条件的" "" "协助税务机关依法处理"
theorem rule_4aad6caace83_21 (f : Key → Fact) :
    evaluate check_4aad6caace83_21 f = .opposed ↔ Opposed check_4aad6caace83_21 f :=
  opposed_iff _ _
example : probes check_4aad6caace83_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdea0d1276e9b
原文节选
第三十一条（节选）　涉税专业服务机构及涉税服务人员应当依法开展业务，并承担相应的法律责任。
并列义务
-/
def check_4aad6caace83_31 : Clause := .both "涉税专业服务机构及涉税服务人员" "依法开展业务" "承担相应的法律责任"
theorem rule_4aad6caace83_31 (f : Key → Fact) :
    evaluate check_4aad6caace83_31 f = .opposed ↔ Opposed check_4aad6caace83_31 f :=
  opposed_iff _ _
example : probes check_4aad6caace83_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十七条（节选）　各级人民政府及其有关部门应当予以扶持，并按照国家有关规定予以减免税费。
并列义务
-/
def check_71b23470f524_17 : Clause := .both "各级人民政府及其有关部门" "予以扶持" "按照国家有关规定予以减免税费"
theorem rule_71b23470f524_17 (f : Key → Fact) :
    evaluate check_71b23470f524_17 f = .opposed ↔ Opposed check_71b23470f524_17 f :=
  opposed_iff _ _
example : probes check_71b23470f524_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第十八条（节选）　确需改变用途的，应当征得捐赠人的书面同意。
条件义务
-/
def check_71b23470f524_18 : Clause := .duty "确需改变用途的" "" "征得捐赠人的书面同意"
theorem rule_71b23470f524_18 (f : Key → Fact) :
    evaluate check_71b23470f524_18 f = .opposed ↔ Opposed check_71b23470f524_18 f :=
  opposed_iff _ _
example : probes check_71b23470f524_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十二条（节选）　在红树林自然保护地内按照国家有关规定允许的区域开展参观、旅游活动的，应当由红树林自然保护地管理机构编制方案。
条件义务
-/
def check_81c924884f23_12 : Clause := .duty "在红树林自然保护地内按照国家有关规定允许的区域开展参观、旅游活动的" "" "由红树林自然保护地管理机构编制方案"
theorem rule_81c924884f23_12 (f : Key → Fact) :
    evaluate check_81c924884f23_12 f = .opposed ↔ Opposed check_81c924884f23_12 f :=
  opposed_iff _ _
example : probes check_81c924884f23_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十四条（节选）　因科研、医药或者红树林湿地保护等需要采伐、采挖、移植、采摘的，应当按照审批权限经县级以上人民政府林业等主管部门批准。
条件义务
-/
def check_81c924884f23_14 : Clause := .duty "因科研、医药或者红树林湿地保护等需要采伐、采挖、移植、采摘的" "" "按照审批权限经县级以上人民政府林业等主管部门批准"
theorem rule_81c924884f23_14 (f : Key → Fact) :
    evaluate check_81c924884f23_14 f = .opposed ↔ Opposed check_81c924884f23_14 f :=
  opposed_iff _ _
example : probes check_81c924884f23_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十五条（节选）　相关建设项目改变红树林所在河口水文情势、对红树林生长产生较大影响的，应当采取有效措施减轻不利影响。
条件义务
-/
def check_81c924884f23_15 : Clause := .duty "相关建设项目改变红树林所在河口水文情势、对红树林生长产生较大影响的" "" "采取有效措施减轻不利影响"
theorem rule_81c924884f23_15 (f : Key → Fact) :
    evaluate check_81c924884f23_15 f = .opposed ↔ Opposed check_81c924884f23_15 f :=
  opposed_iff _ _
example : probes check_81c924884f23_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第七条（节选）　统计调查项目组织实施机关应当向统计调查对象说明法定填报义务、主要指标涵义和有关填报要求等，并提供必要的业务指导、培训、咨询等服务。
并列义务
-/
def check_e80af3bbafce_7 : Clause := .both "统计调查项目组织实施机关" "向统计调查对象说明法定填报义务、主要指标涵义和有关填报要求等" "提供必要的业务指导、培训、咨询等服务"
theorem rule_e80af3bbafce_7 (f : Key → Fact) :
    evaluate check_e80af3bbafce_7 f = .opposed ↔ Opposed check_e80af3bbafce_7 f :=
  opposed_iff _ _
example : probes check_e80af3bbafce_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第十七条（节选）　委托物业服务人或者专业服务单位实施的，应当在服务合同中载明绿色建筑的运行要求。
条件义务
-/
def check_6f95e019e52d_17 : Clause := .duty "委托物业服务人或者专业服务单位实施的" "" "在服务合同中载明绿色建筑的运行要求"
theorem rule_6f95e019e52d_17 (f : Key → Fact) :
    evaluate check_6f95e019e52d_17 f = .opposed ↔ Opposed check_6f95e019e52d_17 f :=
  opposed_iff _ _
example : probes check_6f95e019e52d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十六条（节选）　拟设立的自然保护区跨两个以上市、县、自治县行政区域的，应当设立为省级或者国家级自然保护区。
条件义务
-/
def check_91fccf5c65b4_16 : Clause := .duty "拟设立的自然保护区跨两个以上市、县、自治县行政区域的" "" "设立为省级或者国家级自然保护区"
theorem rule_91fccf5c65b4_16 (f : Key → Fact) :
    evaluate check_91fccf5c65b4_16 f = .opposed ↔ Opposed check_91fccf5c65b4_16 f :=
  opposed_iff _ _
example : probes check_91fccf5c65b4_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十七条（节选）　省人民政府有关自然保护区主管部门提出设立省级、市县级自然保护区申请的，应当书面征求拟设立自然保护区所在地的市、县、自治县人民政府的意见。
条件义务
-/
def check_91fccf5c65b4_17 : Clause := .duty "省人民政府有关自然保护区主管部门提出设立省级、市县级自然保护区申请的" "" "书面征求拟设立自然保护区所在地的市、县、自治县人民政府的意见"
theorem rule_91fccf5c65b4_17 (f : Key → Fact) :
    evaluate check_91fccf5c65b4_17 f = .opposed ↔ Opposed check_91fccf5c65b4_17 f :=
  opposed_iff _ _
example : probes check_91fccf5c65b4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第十九条（节选）　港口、码头、装卸站、船舶修造拆解单位和其他船舶污染物接收单位应当按照规定接收船舶污染物，并向船方出具接收单证。
并列义务
-/
def check_3ea86ae5dc84_19 : Clause := .both "港口、码头、装卸站、船舶修造拆解单位和其他船舶污染物接收单位" "按照规定接收船舶污染物" "向船方出具接收单证"
theorem rule_3ea86ae5dc84_19 (f : Key → Fact) :
    evaluate check_3ea86ae5dc84_19 f = .opposed ↔ Opposed check_3ea86ae5dc84_19 f :=
  opposed_iff _ _
example : probes check_3ea86ae5dc84_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十三条（节选）　海上搜救机构应当按照规定管理和使用船舶污染事故应急处置所需经费，并接受政府有关部门的审计和监督。
并列义务
-/
def check_3ea86ae5dc84_33 : Clause := .both "海上搜救机构" "按照规定管理和使用船舶污染事故应急处置所需经费" "接受政府有关部门的审计和监督"
theorem rule_3ea86ae5dc84_33 (f : Key → Fact) :
    evaluate check_3ea86ae5dc84_33 f = .opposed ↔ Opposed check_3ea86ae5dc84_33 f :=
  opposed_iff _ _
example : probes check_3ea86ae5dc84_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第十一条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_2eb23fab9946_11 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_2eb23fab9946_11 (f : Key → Fact) :
    evaluate check_2eb23fab9946_11 f = .opposed ↔ Opposed check_2eb23fab9946_11 f :=
  opposed_iff _ _
example : probes check_2eb23fab9946_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十九条（节选）　商品的生产者、经营者使用不合格计量器具或者进行不诚实计量侵犯消费者权益的，应当依法承担法律责任。
条件义务
-/
def check_80853f44d315_29 : Clause := .duty "商品的生产者、经营者使用不合格计量器具或者进行不诚实计量侵犯消费者权益的" "" "依法承担法律责任"
theorem rule_80853f44d315_29 (f : Key → Fact) :
    evaluate check_80853f44d315_29 f = .opposed ↔ Opposed check_80853f44d315_29 f :=
  opposed_iff _ _
example : probes check_80853f44d315_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第十条（节选）　邮政企业应当加强对代办营业场所邮政普遍服务质量的管理，并对邮政普遍服务质量负责。
并列义务
-/
def check_54f7ec134c97_10 : Clause := .both "邮政企业" "加强对代办营业场所邮政普遍服务质量的管理" "对邮政普遍服务质量负责"
theorem rule_54f7ec134c97_10 (f : Key → Fact) :
    evaluate check_54f7ec134c97_10 f = .opposed ↔ Opposed check_54f7ec134c97_10 f :=
  opposed_iff _ _
example : probes check_54f7ec134c97_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第十一条（节选）　邮政企业应当在邮政信箱（筒）上标明开箱的频次和时间，并按照标明的频次和时间开启邮政信箱（筒）。
并列义务
-/
def check_54f7ec134c97_11 : Clause := .both "邮政企业" "在邮政信箱（筒）上标明开箱的频次和时间" "按照标明的频次和时间开启邮政信箱（筒）"
theorem rule_54f7ec134c97_11 (f : Key → Fact) :
    evaluate check_54f7ec134c97_11 f = .opposed ↔ Opposed check_54f7ec134c97_11 f :=
  opposed_iff _ _
example : probes check_54f7ec134c97_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第十六条（节选）　接收邮件的人员应当当面核对、签收，并妥善保管和及时传递邮件。
并列义务
-/
def check_54f7ec134c97_16 : Clause := .both "接收邮件的人员" "当面核对、签收" "妥善保管和及时传递邮件"
theorem rule_54f7ec134c97_16 (f : Key → Fact) :
    evaluate check_54f7ec134c97_16 f = .opposed ↔ Opposed check_54f7ec134c97_16 f :=
  opposed_iff _ _
example : probes check_54f7ec134c97_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十条（节选）　铁路运输企业应当公布办理相关手续的受理渠道、办理程序等内容，并派员对施工现场实行安全监督。
并列义务
-/
def check_bdadb3aadfc6_10 : Clause := .both "铁路运输企业" "公布办理相关手续的受理渠道、办理程序等内容" "派员对施工现场实行安全监督"
theorem rule_bdadb3aadfc6_10 (f : Key → Fact) :
    evaluate check_bdadb3aadfc6_10 f = .opposed ↔ Opposed check_bdadb3aadfc6_10 f :=
  opposed_iff _ _
example : probes check_bdadb3aadfc6_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十三条（节选）　铁路线路安全保护区内既有建筑物、构筑物以及设施设备属于公路及其附属设施的，铁路运输企业应当会同有关交通运输主管部门共同确定是否危及铁路线路安全。
条件义务
-/
def check_bdadb3aadfc6_13 : Clause := .duty "铁路线路安全保护区内既有建筑物、构筑物以及设施设备属于公路及其附属设施的" "铁路运输企业" "会同有关交通运输主管部门共同确定是否危及铁路线路安全"
theorem rule_bdadb3aadfc6_13 (f : Key → Fact) :
    evaluate check_bdadb3aadfc6_13 f = .opposed ↔ Opposed check_bdadb3aadfc6_13 f :=
  opposed_iff _ _
example : probes check_bdadb3aadfc6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第十二条（节选）　确实无法避开的，应当采取符合建设工程使用功能要求和适应地震效应的抗震设防措施。
条件义务
-/
def check_eb04e487786f_12 : Clause := .duty "确实无法避开的" "" "采取符合建设工程使用功能要求和适应地震效应的抗震设防措施"
theorem rule_eb04e487786f_12 (f : Key → Fact) :
    evaluate check_eb04e487786f_12 f = .opposed ↔ Opposed check_eb04e487786f_12 f :=
  opposed_iff _ _
example : probes check_eb04e487786f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第二十一条（节选）　影剧院、体育场馆、机场、火车站、学校、景区等公共场所的经营管理单位应当根据有关规定配备自动体外除颤器等医疗急救设备，并做好设备维护和更新。
并列义务
-/
def check_8e86b1c274aa_21 : Clause := .both "影剧院、体育场馆、机场、火车站、学校、景区等公共场所的经营管理单位" "根据有关规定配备自动体外除颤器等医疗急救设备" "做好设备维护和更新"
theorem rule_8e86b1c274aa_21 (f : Key → Fact) :
    evaluate check_8e86b1c274aa_21 f = .opposed ↔ Opposed check_8e86b1c274aa_21 f :=
  opposed_iff _ _
example : probes check_8e86b1c274aa_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十六条（节选）　劳动行政部门应当将用人单位的集体合同履行情况列入用人单位劳动保障守法诚信档案，并每年公布一次。
并列义务
-/
def check_c4ae13643224_36 : Clause := .both "劳动行政部门" "将用人单位的集体合同履行情况列入用人单位劳动保障守法诚信档案" "每年公布一次"
theorem rule_c4ae13643224_36 (f : Key → Fact) :
    evaluate check_c4ae13643224_36 f = .opposed ↔ Opposed check_c4ae13643224_36 f :=
  opposed_iff _ _
example : probes check_c4ae13643224_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f882b2f2a2b
原文节选
第四条（节选）　气象主管机构应当加强对中小学生气象灾害预防知识的科普宣传教育，并指导其所属的气象台站及时发布台风、强降雨、大风等气象灾害预警信息。
并列义务
-/
def check_9eab14b58129_4 : Clause := .both "气象主管机构" "加强对中小学生气象灾害预防知识的科普宣传教育" "指导其所属的气象台站及时发布台风、强降雨、大风等气象灾害预警信息"
theorem rule_9eab14b58129_4 (f : Key → Fact) :
    evaluate check_9eab14b58129_4 f = .opposed ↔ Opposed check_9eab14b58129_4 f :=
  opposed_iff _ _
example : probes check_9eab14b58129_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十八条（节选）　市、县、自治县人民政府应当按照国家和本省相关规定在饮用水水源保护区及准保护区边界设立明确的地理界标和宣传牌，并在显著位置设立警示标志。
并列义务
-/
def check_b5843ebd5bd0_18 : Clause := .both "市、县、自治县人民政府" "按照国家和本省相关规定在饮用水水源保护区及准保护区边界设立明确的地理界标和宣传牌" "在显著位置设立警示标志"
theorem rule_b5843ebd5bd0_18 (f : Key → Fact) :
    evaluate check_b5843ebd5bd0_18 f = .opposed ↔ Opposed check_b5843ebd5bd0_18 f :=
  opposed_iff _ _
example : probes check_b5843ebd5bd0_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第三十五条（节选）　饮用水水源污染事故跨行政区域的，应当及时将有关情况通报可能受污染事故影响地区的人民政府并报告省人民政府。
条件义务
-/
def check_b5843ebd5bd0_35 : Clause := .duty "饮用水水源污染事故跨行政区域的" "" "及时将有关情况通报可能受污染事故影响地区的人民政府并报告省人民政府"
theorem rule_b5843ebd5bd0_35 (f : Key → Fact) :
    evaluate check_b5843ebd5bd0_35 f = .opposed ↔ Opposed check_b5843ebd5bd0_35 f :=
  opposed_iff _ _
example : probes check_b5843ebd5bd0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
