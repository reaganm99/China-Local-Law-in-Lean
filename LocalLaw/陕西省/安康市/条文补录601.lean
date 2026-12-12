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

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十七条（节选）　审核未通过的，首接承办单位应当接收办理。
分句条件义务
-/
def check_59eb8441898c_17 : Branch := ⟨.d, "审核未通过的", "首接承办单位", "接收办理", ""⟩
theorem rule_59eb8441898c_17 (e) :
    evaluate check_59eb8441898c_17 e = .opposed ↔ Violated check_59eb8441898c_17 e :=
  conflict_iff _ _
example : tests check_59eb8441898c_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第十二条（节选）　确需改变的，应当报原批准机关批准。
分句条件义务
-/
def check_bc198767c740_12 : Branch := ⟨.d, "确需改变的", "", "报原批准机关批准", ""⟩
theorem rule_bc198767c740_12 (e) :
    evaluate check_bc198767c740_12 e = .opposed ↔ Violated check_bc198767c740_12 e :=
  conflict_iff _ _
example : tests check_bc198767c740_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十六条（节选）　餐饮服务经营者通过餐饮外卖平台提供服务的，应当在平台页面向消费者提供食品分量、规格、口味、建议消费人数等信息，科学设置起送标准。
分句条件义务
-/
def check_c455d5cc0af8_16 : Branch := ⟨.d, "餐饮服务经营者通过餐饮外卖平台提供服务的", "", "在平台页面向消费者提供食品分量、规格、口味、建议消费人数等信息，科学设置起送标准", ""⟩
theorem rule_c455d5cc0af8_16 (e) :
    evaluate check_c455d5cc0af8_16 e = .opposed ↔ Violated check_c455d5cc0af8_16 e :=
  conflict_iff _ _
example : tests check_c455d5cc0af8_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十一条（节选）　未建或者已建但未达到国家有关标准的，应当按照建设改造计划进行改造。
分句条件义务
-/
def check_9aef9bf942a0_11 : Branch := ⟨.d, "未建或者已建但未达到国家有关标准的", "", "按照建设改造计划进行改造", ""⟩
theorem rule_9aef9bf942a0_11 (e) :
    evaluate check_9aef9bf942a0_11 e = .opposed ↔ Violated check_9aef9bf942a0_11 e :=
  conflict_iff _ _
example : tests check_9aef9bf942a0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第十三条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_9aef9bf942a0_13 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_9aef9bf942a0_13 (e) :
    evaluate check_9aef9bf942a0_13 e = .opposed ↔ Violated check_9aef9bf942a0_13 e :=
  conflict_iff _ _
example : tests check_9aef9bf942a0_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十二条（节选）　任何部门和个人不得擅自减免费用或者改变污水处理费的征收对象、范围和标准，不得隐瞒、坐支、滞留、截留和挪用污水处理费。
两项禁止
-/
def check_9aef9bf942a0_32 : Branch := ⟨.bb, "", "任何部门和个人", "擅自减免费用或者改变污水处理费的征收对象、范围和标准", "隐瞒、坐支、滞留、截留和挪用污水处理费"⟩
theorem rule_9aef9bf942a0_32 (e) :
    evaluate check_9aef9bf942a0_32 e = .opposed ↔ Violated check_9aef9bf942a0_32 e :=
  conflict_iff _ _
example : tests check_9aef9bf942a0_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十六条（节选）　建设工程施工范围内有排水管网等城市排水与污水处理设施的，建设单位应当与施工单位、设施维护运营单位共同制定设施保护方案，并采取相应的安全保护措施。
条件下的两项义务
-/
def check_9aef9bf942a0_36 : Branch := ⟨.dd, "建设工程施工范围内有排水管网等城市排水与污水处理设施的", "建设单位", "与施工单位、设施维护运营单位共同制定设施保护方案", "采取相应的安全保护措施"⟩
theorem rule_9aef9bf942a0_36 (e) :
    evaluate check_9aef9bf942a0_36 e = .opposed ↔ Violated check_9aef9bf942a0_36 e :=
  conflict_iff _ _
example : tests check_9aef9bf942a0_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第九条（节选）　气象主管机构所属气象台发布暴雨预警信号后，市、县（市、区）有关行政主管部门应当密切研判暴雨可能引发的灾害风险，并依照法定职责发布本行业预警信息。
条件下的两项义务
-/
def check_4936727d4114_9 : Branch := ⟨.dd, "气象主管机构所属气象台发布暴雨预警信号后", "市、县（市、区）有关行政主管部门", "密切研判暴雨可能引发的灾害风险", "依照法定职责发布本行业预警信息"⟩
theorem rule_4936727d4114_9 (e) :
    evaluate check_4936727d4114_9 e = .opposed ↔ Violated check_4936727d4114_9 e :=
  conflict_iff _ _
example : tests check_4936727d4114_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十五条（节选）　暴雨红色预警信号发布后，预警范围内的市、县、镇级防汛指挥机构主要负责人应当在本地应急指挥中心调度指挥，全面做好暴雨灾害防御工作。
分句条件义务
-/
def check_4936727d4114_15 : Branch := ⟨.d, "暴雨红色预警信号发布后", "预警范围内的市、县、镇级防汛指挥机构主要负责人", "在本地应急指挥中心调度指挥，全面做好暴雨灾害防御工作", ""⟩
theorem rule_4936727d4114_15 (e) :
    evaluate check_4936727d4114_15 e = .opposed ↔ Violated check_4936727d4114_15 e :=
  conflict_iff _ _
example : tests check_4936727d4114_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第十九条（节选）　建筑物功能发生改变的，应当重新核算停车位配建指标，并足额配建。
条件下的两项义务
-/
def check_70263bde4585_19 : Branch := ⟨.dd, "建筑物功能发生改变的", "", "重新核算停车位配建指标", "足额配建"⟩
theorem rule_70263bde4585_19 (e) :
    evaluate check_70263bde4585_19 e = .opposed ↔ Violated check_70263bde4585_19 e :=
  conflict_iff _ _
example : tests check_70263bde4585_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十一条（节选）　建设单位在施工期间损坏防洪工程、观测、管理等设施的，应当负责修复；
分句条件义务
-/
def check_37668a2b39dc_21 : Branch := ⟨.d, "建设单位在施工期间损坏防洪工程、观测、管理等设施的", "", "负责修复", ""⟩
theorem rule_37668a2b39dc_21 (e) :
    evaluate check_37668a2b39dc_21 e = .opposed ↔ Violated check_37668a2b39dc_21 e :=
  conflict_iff _ _
example : tests check_37668a2b39dc_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
原文节选
第十八条（节选）　燃放烟花爆竹的，应当从具有烟花爆竹经营（零售）许可证和营业执照的网点购买，并应当按照燃放说明依法、文明、安全燃放。
条件下的两项义务
-/
def check_47d8b8d954ee_18 : Branch := ⟨.dd, "燃放烟花爆竹的", "", "从具有烟花爆竹经营（零售）许可证和营业执照的网点购买", "按照燃放说明依法、文明、安全燃放"⟩
theorem rule_47d8b8d954ee_18 (e) :
    evaluate check_47d8b8d954ee_18 e = .opposed ↔ Violated check_47d8b8d954ee_18 e :=
  conflict_iff _ _
example : tests check_47d8b8d954ee_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十八条（节选）　实行政府指导价的，市、县（市、区）人民政府价格主管部门应当会同住房和城乡建设等主管部门根据物业服务等级标准、本区域经济发展水平等因素制定公布，并定期调整相应的基准价及其浮动幅度。
条件下的两项义务
-/
def check_653562bb8a03_58 : Branch := ⟨.dd, "实行政府指导价的", "市、县（市、区）人民政府价格主管部门", "会同住房和城乡建设等主管部门根据物业服务等级标准、本区域经济发展水平等因素制定公布", "定期调整相应的基准价及其浮动幅度"⟩
theorem rule_653562bb8a03_58 (e) :
    evaluate check_653562bb8a03_58 e = .opposed ↔ Violated check_653562bb8a03_58 e :=
  conflict_iff _ _
example : tests check_653562bb8a03_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
