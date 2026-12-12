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

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第十八条（节选）　非国有的苏州园林需转让的，应当根据保护级别报相应的园林主管部门备案。
条件义务
-/
def check_86ca08137400_18 : Clause := .duty "非国有的苏州园林需转让的" "" "根据保护级别报相应的园林主管部门备案"
theorem rule_86ca08137400_18 (f : Key → Fact) :
    evaluate check_86ca08137400_18 f = .opposed ↔ Opposed check_86ca08137400_18 f :=
  opposed_iff _ _
example : probes check_86ca08137400_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十一条（节选）　签订继续教育服务合同的，应当在《专业技术人员继续教育证书》中注明。
条件义务
-/
def check_2a212e78adea_11 : Clause := .duty "签订继续教育服务合同的" "" "在《专业技术人员继续教育证书》中注明"
theorem rule_2a212e78adea_11 (f : Key → Fact) :
    evaluate check_2a212e78adea_11 f = .opposed ↔ Opposed check_2a212e78adea_11 f :=
  opposed_iff _ _
example : probes check_2a212e78adea_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十五条（节选）　学生存在严重心理问题需要休学的，父母或者其他监护人应当及时办理休学手续。
条件义务
-/
def check_fc0418839e1d_35 : Clause := .duty "学生存在严重心理问题需要休学的" "父母或者其他监护人" "及时办理休学手续"
theorem rule_fc0418839e1d_35 (f : Key → Fact) :
    evaluate check_fc0418839e1d_35 f = .opposed ↔ Opposed check_fc0418839e1d_35 f :=
  opposed_iff _ _
example : probes check_fc0418839e1d_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第三十九条（节选）　发现接受咨询的学生需要心理治疗或者可能患有精神障碍的，应当建议其到符合规定的医疗机构就诊。
条件义务
-/
def check_fc0418839e1d_39 : Clause := .duty "发现接受咨询的学生需要心理治疗或者可能患有精神障碍的" "" "建议其到符合规定的医疗机构就诊"
theorem rule_fc0418839e1d_39 (f : Key → Fact) :
    evaluate check_fc0418839e1d_39 f = .opposed ↔ Opposed check_fc0418839e1d_39 f :=
  opposed_iff _ _
example : probes check_fc0418839e1d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第十九条（节选）　改造既有建筑并变更用途的，应当符合既有建筑改造利用消防技术要点。
条件义务
-/
def check_2395f509a9ed_19 : Clause := .duty "改造既有建筑并变更用途的" "" "符合既有建筑改造利用消防技术要点"
theorem rule_2395f509a9ed_19 (f : Key → Fact) :
    evaluate check_2395f509a9ed_19 f = .opposed ↔ Opposed check_2395f509a9ed_19 f :=
  opposed_iff _ _
example : probes check_2395f509a9ed_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第三十条（节选）　公用事业单位应当对收费项目明码标价，并按照规定报送成本信息。
并列义务
-/
def check_2395f509a9ed_30 : Clause := .both "公用事业单位" "对收费项目明码标价" "按照规定报送成本信息"
theorem rule_2395f509a9ed_30 (f : Key → Fact) :
    evaluate check_2395f509a9ed_30 f = .opposed ↔ Opposed check_2395f509a9ed_30 f :=
  opposed_iff _ _
example : probes check_2395f509a9ed_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第十条（节选）　发展和改革部门应当会同有关部门拟订低空经济发展规划草案，并做好规划实施情况的动态监测和评估工作。
并列义务
-/
def check_5960372a926a_10 : Clause := .both "发展和改革部门" "会同有关部门拟订低空经济发展规划草案" "做好规划实施情况的动态监测和评估工作"
theorem rule_5960372a926a_10 (f : Key → Fact) :
    evaluate check_5960372a926a_10 f = .opposed ↔ Opposed check_5960372a926a_10 f :=
  opposed_iff _ _
example : probes check_5960372a926a_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市低空经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f39fb7e5694f
原文节选
第二十八条（节选）　市人民政府应当按照国家有关规定公布划设的低空空域，并动态调整。
并列义务
-/
def check_5960372a926a_28 : Clause := .both "市人民政府" "按照国家有关规定公布划设的低空空域" "动态调整"
theorem rule_5960372a926a_28 (f : Key → Fact) :
    evaluate check_5960372a926a_28 f = .opposed ↔ Opposed check_5960372a926a_28 f :=
  opposed_iff _ _
example : probes check_5960372a926a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十五条（节选）　建设单位应当依法选聘前期物业服务企业，并签订书面的前期物业服务合同。
并列义务
-/
def check_fe2ad679a073_35 : Clause := .both "建设单位" "依法选聘前期物业服务企业" "签订书面的前期物业服务合同"
theorem rule_fe2ad679a073_35 (f : Key → Fact) :
    evaluate check_fe2ad679a073_35 f = .opposed ↔ Opposed check_fe2ad679a073_35 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第三十七条（节选）　住宅区分期建设的，应当根据分期建设的面积和进度按比例合理配建物业服务用房。
条件义务
-/
def check_fe2ad679a073_37 : Clause := .duty "住宅区分期建设的" "" "根据分期建设的面积和进度按比例合理配建物业服务用房"
theorem rule_fe2ad679a073_37 (f : Key → Fact) :
    evaluate check_fe2ad679a073_37 f = .opposed ↔ Opposed check_fe2ad679a073_37 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第四十三条（节选）　物业服务人将物业服务合同中的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_fe2ad679a073_43 : Clause := .duty "物业服务人将物业服务合同中的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_fe2ad679a073_43 (f : Key → Fact) :
    evaluate check_fe2ad679a073_43 f = .opposed ↔ Opposed check_fe2ad679a073_43 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第五十三条（节选）　在物业管理区域内共有的汽车车位、道路、场地停放汽车的，应当根据业主大会或者业主大会授权的业主委员会决定支付汽车停放费。
条件义务
-/
def check_fe2ad679a073_53 : Clause := .duty "在物业管理区域内共有的汽车车位、道路、场地停放汽车的" "" "根据业主大会或者业主大会授权的业主委员会决定支付汽车停放费"
theorem rule_fe2ad679a073_53 (f : Key → Fact) :
    evaluate check_fe2ad679a073_53 f = .opposed ↔ Opposed check_fe2ad679a073_53 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第五十六条（节选）　经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主联名书面提议对公共收益收支情况进行审计的，业主大会、业主委员会或者物业服务人应当委托有资质的第三方机构进行审计。
条件义务
-/
def check_fe2ad679a073_56 : Clause := .duty "经专有部分占建筑物总面积百分之二十以上且占总人数百分之二十以上业主联名书面提议对公共收益收支情况进行审计的" "业主大会、业主委员会或者物业服务人" "委托有资质的第三方机构进行审计"
theorem rule_fe2ad679a073_56 (f : Key → Fact) :
    evaluate check_fe2ad679a073_56 f = .opposed ↔ Opposed check_fe2ad679a073_56 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第五十七条（节选）　物业服务人已接受委托实施物业服务并收取相应服务费用的，其他部门和单位不得重复收取性质和内容相同的费用。
条件禁止
-/
def check_fe2ad679a073_57 : Clause := .ban "物业服务人已接受委托实施物业服务并收取相应服务费用的" "其他部门和单位" "重复收取性质和内容相同的费用"
theorem rule_fe2ad679a073_57 (f : Key → Fact) :
    evaluate check_fe2ad679a073_57 f = .opposed ↔ Opposed check_fe2ad679a073_57 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_57 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十二条（节选）　建设单位委托物业服务企业保修的，应当与物业服务企业另行签订委托协议。
条件义务
-/
def check_fe2ad679a073_72 : Clause := .duty "建设单位委托物业服务企业保修的" "" "与物业服务企业另行签订委托协议"
theorem rule_fe2ad679a073_72 (f : Key → Fact) :
    evaluate check_fe2ad679a073_72 f = .opposed ↔ Opposed check_fe2ad679a073_72 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第七十八条（节选）　业主、物业使用人违反临时管理规约、管理规约、物业使用规定和物业使用管理维修规定造成损害的，应当依法承担相应的法律责任。
条件义务
-/
def check_fe2ad679a073_78 : Clause := .duty "业主、物业使用人违反临时管理规约、管理规约、物业使用规定和物业使用管理维修规定造成损害的" "" "依法承担相应的法律责任"
theorem rule_fe2ad679a073_78 (f : Key → Fact) :
    evaluate check_fe2ad679a073_78 f = .opposed ↔ Opposed check_fe2ad679a073_78 f :=
  opposed_iff _ _
example : probes check_fe2ad679a073_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第七条（节选）　现有公路达不到标准的，应当进行提级改造。
条件义务
-/
def check_730129860432_7 : Clause := .duty "现有公路达不到标准的" "" "进行提级改造"
theorem rule_730129860432_7 (f : Key → Fact) :
    evaluate check_730129860432_7 f = .opposed ↔ Opposed check_730129860432_7 f :=
  opposed_iff _ _
example : probes check_730129860432_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十条（节选）　公路建设项目未经交工验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_730129860432_10 : Clause := .ban "公路建设项目未经交工验收或者验收不合格的" "" "交付使用"
theorem rule_730129860432_10 (f : Key → Fact) :
    evaluate check_730129860432_10 f = .opposed ↔ Opposed check_730129860432_10 f :=
  opposed_iff _ _
example : probes check_730129860432_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十四条（节选）　因技术原因无法及时修复的，公路管理机构应当协助公安机关采取交通管制措施。
条件义务
-/
def check_730129860432_14 : Clause := .duty "因技术原因无法及时修复的" "公路管理机构" "协助公安机关采取交通管制措施"
theorem rule_730129860432_14 (f : Key → Fact) :
    evaluate check_730129860432_14 f = .opposed ↔ Opposed check_730129860432_14 f :=
  opposed_iff _ _
example : probes check_730129860432_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第十六条（节选）　涉及国道、省道的，应当依法报经批准。
条件义务
-/
def check_730129860432_16 : Clause := .duty "涉及国道、省道的" "" "依法报经批准"
theorem rule_730129860432_16 (f : Key → Fact) :
    evaluate check_730129860432_16 f = .opposed ↔ Opposed check_730129860432_16 f :=
  opposed_iff _ _
example : probes check_730129860432_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十一条（节选）　经许可占用、挖掘公路的，应当按照省规定缴纳路产损失赔（补）偿费用。
条件义务
-/
def check_730129860432_21 : Clause := .duty "经许可占用、挖掘公路的" "" "按照省规定缴纳路产损失赔（补）偿费用"
theorem rule_730129860432_21 (f : Key → Fact) :
    evaluate check_730129860432_21 f = .opposed ↔ Opposed check_730129860432_21 f :=
  opposed_iff _ _
example : probes check_730129860432_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第二十二条（节选）　平交道口达不到公路工程技术标准的，应当改造或者封闭。
条件义务
-/
def check_730129860432_22 : Clause := .duty "平交道口达不到公路工程技术标准的" "" "改造或者封闭"
theorem rule_730129860432_22 (f : Key → Fact) :
    evaluate check_730129860432_22 f = .opposed ↔ Opposed check_730129860432_22 f :=
  opposed_iff _ _
example : probes check_730129860432_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第三十三条（节选）　对申请占用、挖掘收费公路的，公路管理机构应当征求收费公路经营管理者的意见。
条件义务
-/
def check_730129860432_33 : Clause := .duty "对申请占用、挖掘收费公路的" "公路管理机构" "征求收费公路经营管理者的意见"
theorem rule_730129860432_33 (f : Key → Fact) :
    evaluate check_730129860432_33 f = .opposed ↔ Opposed check_730129860432_33 f :=
  opposed_iff _ _
example : probes check_730129860432_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第九条（节选）　公安、农业农村和城市管理等有关部门应当及时处理举报，并将处理结果告知举报人。
并列义务
-/
def check_62377885dc7e_9 : Clause := .both "公安、农业农村和城市管理等有关部门" "及时处理举报" "将处理结果告知举报人"
theorem rule_62377885dc7e_9 (f : Key → Fact) :
    evaluate check_62377885dc7e_9 f = .opposed ↔ Opposed check_62377885dc7e_9 f :=
  opposed_iff _ _
example : probes check_62377885dc7e_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十二条（节选）　发现留验观察的犬只疑似感染狂犬病的，农业农村部门应当会同公安机关按照有关规定处理。
条件义务
-/
def check_62377885dc7e_22 : Clause := .duty "发现留验观察的犬只疑似感染狂犬病的" "农业农村部门" "会同公安机关按照有关规定处理"
theorem rule_62377885dc7e_22 (f : Key → Fact) :
    evaluate check_62377885dc7e_22 f = .opposed ↔ Opposed check_62377885dc7e_22 f :=
  opposed_iff _ _
example : probes check_62377885dc7e_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十四条（节选）　其他单位和个人发现犬只疑似感染狂犬病的，应当立即向农业农村部门报告。
条件义务
-/
def check_62377885dc7e_24 : Clause := .duty "其他单位和个人发现犬只疑似感染狂犬病的" "" "立即向农业农村部门报告"
theorem rule_62377885dc7e_24 (f : Key → Fact) :
    evaluate check_62377885dc7e_24 f = .opposed ↔ Opposed check_62377885dc7e_24 f :=
  opposed_iff _ _
example : probes check_62377885dc7e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第二十五条（节选）　市、县级市（区）人民政府应当统筹规划建设动物和动物产品无害化处理场所，并向社会公布。
并列义务
-/
def check_62377885dc7e_25 : Clause := .both "市、县级市（区）人民政府" "统筹规划建设动物和动物产品无害化处理场所" "向社会公布"
theorem rule_62377885dc7e_25 (f : Key → Fact) :
    evaluate check_62377885dc7e_25 f = .opposed ↔ Opposed check_62377885dc7e_25 f :=
  opposed_iff _ _
example : probes check_62377885dc7e_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第十六条（节选）　码头、泊位、作业区以及过船设施所有人、经营人应当按照规范要求设置、维护交通安全标志，并指定专人管理船舶停靠秩序。
并列义务
-/
def check_633b3e8c3d07_16 : Clause := .both "码头、泊位、作业区以及过船设施所有人、经营人" "按照规范要求设置、维护交通安全标志" "指定专人管理船舶停靠秩序"
theorem rule_633b3e8c3d07_16 (f : Key → Fact) :
    evaluate check_633b3e8c3d07_16 f = .opposed ↔ Opposed check_633b3e8c3d07_16 f :=
  opposed_iff _ _
example : probes check_633b3e8c3d07_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第二十条（节选）　港口、码头、船闸、水上服务区的所有人、经营人应当设置船舶污染物接收设施，并保证其处于良好的使用状态。
并列义务
-/
def check_633b3e8c3d07_20 : Clause := .both "港口、码头、船闸、水上服务区的所有人、经营人" "设置船舶污染物接收设施" "保证其处于良好的使用状态"
theorem rule_633b3e8c3d07_20 (f : Key → Fact) :
    evaluate check_633b3e8c3d07_20 f = .opposed ↔ Opposed check_633b3e8c3d07_20 f :=
  opposed_iff _ _
example : probes check_633b3e8c3d07_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第十三条（节选）　住房城乡建设部门应当制定、公布包含居住安全责任的房屋租赁合同示范文本，并引导房地产经纪机构、房屋租赁双方当事人使用。
并列义务
-/
def check_04ff206d1311_13 : Clause := .both "住房城乡建设部门" "制定、公布包含居住安全责任的房屋租赁合同示范文本" "引导房地产经纪机构、房屋租赁双方当事人使用"
theorem rule_04ff206d1311_13 (f : Key → Fact) :
    evaluate check_04ff206d1311_13 f = .opposed ↔ Opposed check_04ff206d1311_13 f :=
  opposed_iff _ _
example : probes check_04ff206d1311_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第二十条（节选）　房屋出租给两户以上承租人的，出租人应当在出租房屋内配置至少两具三公斤以上的干粉灭火器或者相应量的其他灭火器。
条件义务
-/
def check_04ff206d1311_20 : Clause := .duty "房屋出租给两户以上承租人的" "出租人" "在出租房屋内配置至少两具三公斤以上的干粉灭火器或者相应量的其他灭火器"
theorem rule_04ff206d1311_20 (f : Key → Fact) :
    evaluate check_04ff206d1311_20 f = .opposed ↔ Opposed check_04ff206d1311_20 f :=
  opposed_iff _ _
example : probes check_04ff206d1311_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第三十五条（节选）　不列入常务委员会会议议程的，应当自主任会议决定之日起两个月内向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_7b2fa61a8f39_35 : Clause := .duty "不列入常务委员会会议议程的" "" "自主任会议决定之日起两个月内向常务委员会会议报告或者向提案人说明"
theorem rule_7b2fa61a8f39_35 (f : Key → Fact) :
    evaluate check_7b2fa61a8f39_35 f = .opposed ↔ Opposed check_7b2fa61a8f39_35 f :=
  opposed_iff _ _
example : probes check_7b2fa61a8f39_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十二条（节选）　涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的，应当专门征求有关群体和组织的意见。
条件义务
-/
def check_7b2fa61a8f39_42 : Clause := .duty "涉及老年人、妇女、未成年人和残疾人等法律特殊保护群体权益的" "" "专门征求有关群体和组织的意见"
theorem rule_7b2fa61a8f39_42 (f : Key → Fact) :
    evaluate check_7b2fa61a8f39_42 f = .opposed ↔ Opposed check_7b2fa61a8f39_42 f :=
  opposed_iff _ _
example : probes check_7b2fa61a8f39_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十六条（节选）　对有关的专门委员会、常务委员会工作机构重要的审议或者审查意见没有采纳的，应当向有关的专门委员会、常务委员会工作机构反馈。
条件义务
-/
def check_7b2fa61a8f39_46 : Clause := .duty "对有关的专门委员会、常务委员会工作机构重要的审议或者审查意见没有采纳的" "" "向有关的专门委员会、常务委员会工作机构反馈"
theorem rule_7b2fa61a8f39_46 (f : Key → Fact) :
    evaluate check_7b2fa61a8f39_46 f = .opposed ↔ Opposed check_7b2fa61a8f39_46 f :=
  opposed_iff _ _
example : probes check_7b2fa61a8f39_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_7b2fa61a8f39_64 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_7b2fa61a8f39_64 (f : Key → Fact) :
    evaluate check_7b2fa61a8f39_64 f = .opposed ↔ Opposed check_7b2fa61a8f39_64 f :=
  opposed_iff _ _
example : probes check_7b2fa61a8f39_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第六十五条（节选）　地方性法规施行满两年的，实施地方性法规的主管机关应当向常务委员会书面报告地方性法规的实施情况。
条件义务
-/
def check_7b2fa61a8f39_65 : Clause := .duty "地方性法规施行满两年的" "实施地方性法规的主管机关" "向常务委员会书面报告地方性法规的实施情况"
theorem rule_7b2fa61a8f39_65 (f : Key → Fact) :
    evaluate check_7b2fa61a8f39_65 f = .opposed ↔ Opposed check_7b2fa61a8f39_65 f :=
  opposed_iff _ _
example : probes check_7b2fa61a8f39_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dc71fa1905
原文节选
第十五条（节选）　古建筑作为参观游览场所和经营活动场所的，应当履行相关法定程序。
条件义务
-/
def check_f7da12695197_15 : Clause := .duty "古建筑作为参观游览场所和经营活动场所的" "" "履行相关法定程序"
theorem rule_f7da12695197_15 (f : Key → Fact) :
    evaluate check_f7da12695197_15 f = .opposed ↔ Opposed check_f7da12695197_15 f :=
  opposed_iff _ _
example : probes check_f7da12695197_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第十九条（节选）　市、县级市（区）人民政府应当建立古村落保护奖励机制，并重点支持和推动任务较重的镇、村的古村落保护工作。
并列义务
-/
def check_4b4dd3722bfd_19 : Clause := .both "市、县级市（区）人民政府" "建立古村落保护奖励机制" "重点支持和推动任务较重的镇、村的古村落保护工作"
theorem rule_4b4dd3722bfd_19 (f : Key → Fact) :
    evaluate check_4b4dd3722bfd_19 f = .opposed ↔ Opposed check_4b4dd3722bfd_19 f :=
  opposed_iff _ _
example : probes check_4b4dd3722bfd_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第八条（节选）　编制或者修编城市总体规划、镇规划、村庄规划以及各项专业规划涉及地名的，应当征求地名主管部门的意见。
条件义务
-/
def check_6990b51241d3_8 : Clause := .duty "编制或者修编城市总体规划、镇规划、村庄规划以及各项专业规划涉及地名的" "" "征求地名主管部门的意见"
theorem rule_6990b51241d3_8 (f : Key → Fact) :
    evaluate check_6990b51241d3_8 f = .opposed ↔ Opposed check_6990b51241d3_8 f :=
  opposed_iff _ _
example : probes check_6990b51241d3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第十三条（节选）　相邻建筑物的间距超过规定标准的，应当预留备用的门牌号。
条件义务
-/
def check_6990b51241d3_13 : Clause := .duty "相邻建筑物的间距超过规定标准的" "" "预留备用的门牌号"
theorem rule_6990b51241d3_13 (f : Key → Fact) :
    evaluate check_6990b51241d3_13 f = .opposed ↔ Opposed check_6990b51241d3_13 f :=
  opposed_iff _ _
example : probes check_6990b51241d3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第二十条（节选）　设置单位、管理单位应当及时维护、更新地名标志，并保持地名标志的完好和规范。
并列义务
-/
def check_6990b51241d3_20 : Clause := .both "设置单位、管理单位" "及时维护、更新地名标志" "保持地名标志的完好和规范"
theorem rule_6990b51241d3_20 (f : Key → Fact) :
    evaluate check_6990b51241d3_20 f = .opposed ↔ Opposed check_6990b51241d3_20 f :=
  opposed_iff _ _
example : probes check_6990b51241d3_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第二十九条（节选）　市、县级市地名主管部门应当将吴文化地名保护列入市、县级市地名规划，并与历史文化名城、名镇、名村保护规划相衔接。
并列义务
-/
def check_6990b51241d3_29 : Clause := .both "市、县级市地名主管部门" "将吴文化地名保护列入市、县级市地名规划" "与历史文化名城、名镇、名村保护规划相衔接"
theorem rule_6990b51241d3_29 (f : Key → Fact) :
    evaluate check_6990b51241d3_29 f = .opposed ↔ Opposed check_6990b51241d3_29 f :=
  opposed_iff _ _
example : probes check_6990b51241d3_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三十一条（节选）　未被采用的，应当采取挂牌立碑等措施加以保护。
条件义务
-/
def check_6990b51241d3_31 : Clause := .duty "未被采用的" "" "采取挂牌立碑等措施加以保护"
theorem rule_6990b51241d3_31 (f : Key → Fact) :
    evaluate check_6990b51241d3_31 f = .opposed ↔ Opposed check_6990b51241d3_31 f :=
  opposed_iff _ _
example : probes check_6990b51241d3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三十二条（节选）　拆除或者迁移吴文化地名保护名录中地名所指称的地理实体的，有关部门应当事先会同地名主管部门制定地名保护方案。
条件义务
-/
def check_6990b51241d3_32 : Clause := .duty "拆除或者迁移吴文化地名保护名录中地名所指称的地理实体的" "有关部门" "事先会同地名主管部门制定地名保护方案"
theorem rule_6990b51241d3_32 (f : Key → Fact) :
    evaluate check_6990b51241d3_32 f = .opposed ↔ Opposed check_6990b51241d3_32 f :=
  opposed_iff _ _
example : probes check_6990b51241d3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第二十七条（节选）　出现损毁、污染的，所有人或者管理人应当及时修复、更换、清洗。
条件义务
-/
def check_de15729894bf_27 : Clause := .duty "出现损毁、污染的" "所有人或者管理人" "及时修复、更换、清洗"
theorem rule_de15729894bf_27 (f : Key → Fact) :
    evaluate check_de15729894bf_27 f = .opposed ↔ Opposed check_de15729894bf_27 f :=
  opposed_iff _ _
example : probes check_de15729894bf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第三十条（节选）　存在特殊消防设计情形的，市住房和城乡建设部门应当按照有关规定开展特殊消防设计专家评审。
条件义务
-/
def check_58fa8103b34b_30 : Clause := .duty "存在特殊消防设计情形的" "市住房和城乡建设部门" "按照有关规定开展特殊消防设计专家评审"
theorem rule_58fa8103b34b_30 (f : Key → Fact) :
    evaluate check_58fa8103b34b_30 f = .opposed ↔ Opposed check_58fa8103b34b_30 f :=
  opposed_iff _ _
example : probes check_58fa8103b34b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第二十三条（节选）　法律、法规对设计、监理等有资质要求的，应当由具有相应资质的单位承担。
条件义务
-/
def check_9df9532956e3_23 : Clause := .duty "法律、法规对设计、监理等有资质要求的" "" "由具有相应资质的单位承担"
theorem rule_9df9532956e3_23 (f : Key → Fact) :
    evaluate check_9df9532956e3_23 f = .opposed ↔ Opposed check_9df9532956e3_23 f :=
  opposed_iff _ _
example : probes check_9df9532956e3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第八条（节选）　起草涉及经营者经济活动的行政规范性文件以及具体政策措施的，应当依法开展公平竞争审查。
条件义务
-/
def check_e1b40d7d1d8a_8 : Clause := .duty "起草涉及经营者经济活动的行政规范性文件以及具体政策措施的" "" "依法开展公平竞争审查"
theorem rule_e1b40d7d1d8a_8 (f : Key → Fact) :
    evaluate check_e1b40d7d1d8a_8 f = .opposed ↔ Opposed check_e1b40d7d1d8a_8 f :=
  opposed_iff _ _
example : probes check_e1b40d7d1d8a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十一条（节选）　相关文件、决策、协议、决定未经合法性审查或者经审查不合法的，不得提交决策机关讨论。
条件禁止
-/
def check_e1b40d7d1d8a_11 : Clause := .ban "相关文件、决策、协议、决定未经合法性审查或者经审查不合法的" "" "提交决策机关讨论"
theorem rule_e1b40d7d1d8a_11 (f : Key → Fact) :
    evaluate check_e1b40d7d1d8a_11 f = .opposed ↔ Opposed check_e1b40d7d1d8a_11 f :=
  opposed_iff _ _
example : probes check_e1b40d7d1d8a_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第十八条（节选）　县级市、区人民政府有关部门应当依法做好有关突发事件应对管理工作，并指导、协助镇人民政府、街道办事处做好有关突发事件的应对管理工作。
并列义务
-/
def check_e1b40d7d1d8a_18 : Clause := .both "县级市、区人民政府有关部门" "依法做好有关突发事件应对管理工作" "指导、协助镇人民政府、街道办事处做好有关突发事件的应对管理工作"
theorem rule_e1b40d7d1d8a_18 (f : Key → Fact) :
    evaluate check_e1b40d7d1d8a_18 f = .opposed ↔ Opposed check_e1b40d7d1d8a_18 f :=
  opposed_iff _ _
example : probes check_e1b40d7d1d8a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市基层法治建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bc331e64b75
原文节选
第二十七条（节选）　县级市、区人民政府应当为村（社区）配备法律顾问，并加强对村（社区）法律顾问工作的指导。
并列义务
-/
def check_e1b40d7d1d8a_27 : Clause := .both "县级市、区人民政府" "为村（社区）配备法律顾问" "加强对村（社区）法律顾问工作的指导"
theorem rule_e1b40d7d1d8a_27 (f : Key → Fact) :
    evaluate check_e1b40d7d1d8a_27 f = .opposed ↔ Opposed check_e1b40d7d1d8a_27 f :=
  opposed_iff _ _
example : probes check_e1b40d7d1d8a_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十六条（节选）　古建筑保护管理责任人发生变更的，应当及时到吴中区文物部门办理保护管理责任转移手续。
条件义务
-/
def check_a43f45a88a07_16 : Clause := .duty "古建筑保护管理责任人发生变更的" "" "及时到吴中区文物部门办理保护管理责任转移手续"
theorem rule_a43f45a88a07_16 (f : Key → Fact) :
    evaluate check_a43f45a88a07_16 f = .opposed ↔ Opposed check_a43f45a88a07_16 f :=
  opposed_iff _ _
example : probes check_a43f45a88a07_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二十五条（节选）　市、吴中区自然资源和规划部门应当会同有关部门推进点状布局用地项目实施工作，并加强全过程动态监管。
并列义务
-/
def check_a43f45a88a07_25 : Clause := .both "市、吴中区自然资源和规划部门" "会同有关部门推进点状布局用地项目实施工作" "加强全过程动态监管"
theorem rule_a43f45a88a07_25 (f : Key → Fact) :
    evaluate check_a43f45a88a07_25 f = .opposed ↔ Opposed check_a43f45a88a07_25 f :=
  opposed_iff _ _
example : probes check_a43f45a88a07_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位应当支持本单位妇女组织开展妇女活动和维护妇女权益工作，并尽可能地给予经费、场地等支持。
并列义务
-/
def check_d1d6580b7926_7 : Clause := .both "国家机关、社会团体、企业事业单位" "支持本单位妇女组织开展妇女活动和维护妇女权益工作" "尽可能地给予经费、场地等支持"
theorem rule_d1d6580b7926_7 (f : Key → Fact) :
    evaluate check_d1d6580b7926_7 f = .opposed ↔ Opposed check_d1d6580b7926_7 f :=
  opposed_iff _ _
example : probes check_d1d6580b7926_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第三十八条（节选）　妇女因婚姻关系变更申请分户、财产变更登记等手续的，公安机关和其他登记机构应当依法办理。
条件义务
-/
def check_d1d6580b7926_38 : Clause := .duty "妇女因婚姻关系变更申请分户、财产变更登记等手续的" "公安机关和其他登记机构" "依法办理"
theorem rule_d1d6580b7926_38 (f : Key → Fact) :
    evaluate check_d1d6580b7926_38 f = .opposed ↔ Opposed check_d1d6580b7926_38 f :=
  opposed_iff _ _
example : probes check_d1d6580b7926_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第十五条（节选）　未经安全生产培训并考核合格的，不得担任安全生产管理人员。
条件禁止
-/
def check_a9176b608e05_15 : Clause := .ban "未经安全生产培训并考核合格的" "" "担任安全生产管理人员"
theorem rule_a9176b608e05_15 (f : Key → Fact) :
    evaluate check_a9176b608e05_15 f = .opposed ↔ Opposed check_a9176b608e05_15 f :=
  opposed_iff _ _
example : probes check_a9176b608e05_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二十四条（节选）　生产经营单位发生合并、分立的，依法承继相关权利、义务的生产经营单位应当履行安全生产主体责任。
条件义务
-/
def check_a9176b608e05_24 : Clause := .duty "生产经营单位发生合并、分立的" "依法承继相关权利、义务的生产经营单位" "履行安全生产主体责任"
theorem rule_a9176b608e05_24 (f : Key → Fact) :
    evaluate check_a9176b608e05_24 f = .opposed ↔ Opposed check_a9176b608e05_24 f :=
  opposed_iff _ _
example : probes check_a9176b608e05_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第三十七条（节选）　没收的危险物品存在泄漏、腐蚀、中毒、燃烧、爆炸等较大风险的，应当通过无害化、无毒化等适当方式予以安全处置。
条件义务
-/
def check_a9176b608e05_37 : Clause := .duty "没收的危险物品存在泄漏、腐蚀、中毒、燃烧、爆炸等较大风险的" "" "通过无害化、无毒化等适当方式予以安全处置"
theorem rule_a9176b608e05_37 (f : Key → Fact) :
    evaluate check_a9176b608e05_37 f = .opposed ↔ Opposed check_a9176b608e05_37 f :=
  opposed_iff _ _
example : probes check_a9176b608e05_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十条（节选）　保护管理责任人或者其他单位和个人筹集资金修缮文物保护单位的，当地人民政府应当给予奖励。
条件义务
-/
def check_2e2051e25932_10 : Clause := .duty "保护管理责任人或者其他单位和个人筹集资金修缮文物保护单位的" "当地人民政府" "给予奖励"
theorem rule_2e2051e25932_10 (f : Key → Fact) :
    evaluate check_2e2051e25932_10 f = .opposed ↔ Opposed check_2e2051e25932_10 f :=
  opposed_iff _ _
example : probes check_2e2051e25932_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第十九条（节选）　非国有文物收藏单位馆藏的珍贵文物交换、转让的，应当报核准的文物行政主管部门备案。
条件义务
-/
def check_2e2051e25932_19 : Clause := .duty "非国有文物收藏单位馆藏的珍贵文物交换、转让的" "" "报核准的文物行政主管部门备案"
theorem rule_2e2051e25932_19 (f : Key → Fact) :
    evaluate check_2e2051e25932_19 f = .opposed ↔ Opposed check_2e2051e25932_19 f :=
  opposed_iff _ _
example : probes check_2e2051e25932_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第十八条（节选）　巡游车经营者按照网约车计价规则收取运费的，应当按照网约车相关规定从事经营活动。
条件义务
-/
def check_b777bb285ffe_18 : Clause := .duty "巡游车经营者按照网约车计价规则收取运费的" "" "按照网约车相关规定从事经营活动"
theorem rule_b777bb285ffe_18 (f : Key → Fact) :
    evaluate check_b777bb285ffe_18 f = .opposed ↔ Opposed check_b777bb285ffe_18 f :=
  opposed_iff _ _
example : probes check_b777bb285ffe_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第十二条（节选）　镇人民政府、街道办事处、居民委员会、村民委员会或者企业事业单位、社会组织和个人投资建设居家养老服务设施的，市和县级市（区）人民政府应当给予建设补贴。
条件义务
-/
def check_1eea07e43284_12 : Clause := .duty "镇人民政府、街道办事处、居民委员会、村民委员会或者企业事业单位、社会组织和个人投资建设居家养老服务设施的" "市和县级市（区）人民政府" "给予建设补贴"
theorem rule_1eea07e43284_12 (f : Key → Fact) :
    evaluate check_1eea07e43284_12 f = .opposed ↔ Opposed check_1eea07e43284_12 f :=
  opposed_iff _ _
example : probes check_1eea07e43284_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第十三条（节选）　本市户籍的失能、半失能老年人家庭内需要进行无障碍设施改造或者配置基本生活辅助器具的，市和县级市（区）人民政府应当给予补贴。
条件义务
-/
def check_1eea07e43284_13 : Clause := .duty "本市户籍的失能、半失能老年人家庭内需要进行无障碍设施改造或者配置基本生活辅助器具的" "市和县级市（区）人民政府" "给予补贴"
theorem rule_1eea07e43284_13 (f : Key → Fact) :
    evaluate check_1eea07e43284_13 f = .opposed ↔ Opposed check_1eea07e43284_13 f :=
  opposed_iff _ _
example : probes check_1eea07e43284_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十条（节选）　移交市政设施行政主管部门接收管理的，所有人或者管理人应当将市政设施的有关技术基础资料及时移交市政设施行政主管部门。
条件义务
-/
def check_8cac99031325_10 : Clause := .duty "移交市政设施行政主管部门接收管理的" "所有人或者管理人" "将市政设施的有关技术基础资料及时移交市政设施行政主管部门"
theorem rule_8cac99031325_10 (f : Key → Fact) :
    evaluate check_8cac99031325_10 f = .opposed ↔ Opposed check_8cac99031325_10 f :=
  opposed_iff _ _
example : probes check_8cac99031325_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第三十条（节选）　在经营活动中发现金融消费者可能涉及非法金融活动的，应当依法履行风险提示义务。
条件义务
-/
def check_9dab65973c46_30 : Clause := .duty "在经营活动中发现金融消费者可能涉及非法金融活动的" "" "依法履行风险提示义务"
theorem rule_9dab65973c46_30 (f : Key → Fact) :
    evaluate check_9dab65973c46_30 f = .opposed ↔ Opposed check_9dab65973c46_30 f :=
  opposed_iff _ _
example : probes check_9dab65973c46_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第四条（节选）　慈善组织有业务主管单位的，业务主管单位应当对其进行指导、监督。
条件义务
-/
def check_e5161a844eab_4 : Clause := .duty "慈善组织有业务主管单位的" "业务主管单位" "对其进行指导、监督"
theorem rule_e5161a844eab_4 (f : Key → Fact) :
    evaluate check_e5161a844eab_4 f = .opposed ↔ Opposed check_e5161a844eab_4 f :=
  opposed_iff _ _
example : probes check_e5161a844eab_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第二十一条（节选）　房屋使用安全责任人、使用人发现房屋蚁害的，应当及时向白蚁防治管理机构报治。
条件义务
-/
def check_5d58f81c4c83_21 : Clause := .duty "房屋使用安全责任人、使用人发现房屋蚁害的" "" "及时向白蚁防治管理机构报治"
theorem rule_5d58f81c4c83_21 (f : Key → Fact) :
    evaluate check_5d58f81c4c83_21 f = .opposed ↔ Opposed check_5d58f81c4c83_21 f :=
  opposed_iff _ _
example : probes check_5d58f81c4c83_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强对排水工作的领导，并将排水工作纳入城乡规划以及国民经济和社会发展规划。
并列义务
-/
def check_6104692c48a8_5 : Clause := .both "市、县级市（区）人民政府" "加强对排水工作的领导" "将排水工作纳入城乡规划以及国民经济和社会发展规划"
theorem rule_6104692c48a8_5 (f : Key → Fact) :
    evaluate check_6104692c48a8_5 f = .opposed ↔ Opposed check_6104692c48a8_5 f :=
  opposed_iff _ _
example : probes check_6104692c48a8_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第七条（节选）　单位和个人在保护公共排水设施中作出显著贡献的，排水行政主管部门应当给予表彰、奖励。
条件义务
-/
def check_6104692c48a8_7 : Clause := .duty "单位和个人在保护公共排水设施中作出显著贡献的" "排水行政主管部门" "给予表彰、奖励"
theorem rule_6104692c48a8_7 (f : Key → Fact) :
    evaluate check_6104692c48a8_7 f = .opposed ↔ Opposed check_6104692c48a8_7 f :=
  opposed_iff _ _
example : probes check_6104692c48a8_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第九条（节选）　新建、改建住宅的，建设单位应当在住宅阳台（露台）设置污水管道。
条件义务
-/
def check_6104692c48a8_9 : Clause := .duty "新建、改建住宅的" "建设单位" "在住宅阳台（露台）设置污水管道"
theorem rule_6104692c48a8_9 (f : Key → Fact) :
    evaluate check_6104692c48a8_9 f = .opposed ↔ Opposed check_6104692c48a8_9 f :=
  opposed_iff _ _
example : probes check_6104692c48a8_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第十五条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向公共污水管道排放污水的，应当按照国家规定的条件、程序向排水行政主管部门申请领取污水排入排水管网许可证。
条件义务
-/
def check_6104692c48a8_15 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）向公共污水管道排放污水的" "" "按照国家规定的条件、程序向排水行政主管部门申请领取污水排入排水管网许可证"
theorem rule_6104692c48a8_15 (f : Key → Fact) :
    evaluate check_6104692c48a8_15 f = .opposed ↔ Opposed check_6104692c48a8_15 f :=
  opposed_iff _ _
example : probes check_6104692c48a8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十五条（节选）　数据处理者委托他人代为处理数据的，应当明确双方数据安全保护责任。
条件义务
-/
def check_d4fabcc0b2f3_55 : Clause := .duty "数据处理者委托他人代为处理数据的" "" "明确双方数据安全保护责任"
theorem rule_d4fabcc0b2f3_55 (f : Key → Fact) :
    evaluate check_d4fabcc0b2f3_55 f = .opposed ↔ Opposed check_d4fabcc0b2f3_55 f :=
  opposed_iff _ _
example : probes check_d4fabcc0b2f3_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三十七条（节选）　国家机关、人民团体、企业事业单位和社会组织应当将文明行为规范纳入本行业、本单位职业规范要求，并将文明行为规范培训纳入本单位入职培训和岗位培训内容。
并列义务
-/
def check_92cac1c3cecb_37 : Clause := .both "国家机关、人民团体、企业事业单位和社会组织" "将文明行为规范纳入本行业、本单位职业规范要求" "将文明行为规范培训纳入本单位入职培训和岗位培训内容"
theorem rule_92cac1c3cecb_37 (f : Key → Fact) :
    evaluate check_92cac1c3cecb_37 f = .opposed ↔ Opposed check_92cac1c3cecb_37 f :=
  opposed_iff _ _
example : probes check_92cac1c3cecb_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第四十一条（节选）　对参加各类公益活动的，有关单位应当给予支持并提供便利和保障。
条件义务
-/
def check_92cac1c3cecb_41 : Clause := .duty "对参加各类公益活动的" "有关单位" "给予支持并提供便利和保障"
theorem rule_92cac1c3cecb_41 (f : Key → Fact) :
    evaluate check_92cac1c3cecb_41 f = .opposed ↔ Opposed check_92cac1c3cecb_41 f :=
  opposed_iff _ _
example : probes check_92cac1c3cecb_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第二十三条（节选）　与旅游者签订旅游合同的旅行社委托其他旅行社出团的，应当征得旅游者的书面同意。
条件义务
-/
def check_9154d71e5356_23 : Clause := .duty "与旅游者签订旅游合同的旅行社委托其他旅行社出团的" "" "征得旅游者的书面同意"
theorem rule_9154d71e5356_23 (f : Key → Fact) :
    evaluate check_9154d71e5356_23 f = .opposed ↔ Opposed check_9154d71e5356_23 f :=
  opposed_iff _ _
example : probes check_9154d71e5356_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第四条（节选）　市和有关县级市、区人民政府应当加强对昆曲保护工作的领导，并将其纳入国民经济和社会发展规划、文化发展规划以及城乡建设规划。
并列义务
-/
def check_32129975602c_4 : Clause := .both "市和有关县级市、区人民政府" "加强对昆曲保护工作的领导" "将其纳入国民经济和社会发展规划、文化发展规划以及城乡建设规划"
theorem rule_32129975602c_4 (f : Key → Fact) :
    evaluate check_32129975602c_4 f = .opposed ↔ Opposed check_32129975602c_4 f :=
  opposed_iff _ _
example : probes check_32129975602c_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市昆曲保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5eab406ba
原文节选
第九条（节选）　市和有关县级市、区人民政府应当加强对昆曲演出团体、博物馆和昆曲传承、教育、研究等机构的扶持，并明确其相应的权利和义务。
并列义务
-/
def check_32129975602c_9 : Clause := .both "市和有关县级市、区人民政府" "加强对昆曲演出团体、博物馆和昆曲传承、教育、研究等机构的扶持" "明确其相应的权利和义务"
theorem rule_32129975602c_9 (f : Key → Fact) :
    evaluate check_32129975602c_9 f = .opposed ↔ Opposed check_32129975602c_9 f :=
  opposed_iff _ _
example : probes check_32129975602c_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第二十一条（节选）　工业和信息化部门应当会同有关部门制定车联网基础设施建设年度计划，并组织实施。
并列义务
-/
def check_e722230d3549_21 : Clause := .both "工业和信息化部门" "会同有关部门制定车联网基础设施建设年度计划" "组织实施"
theorem rule_e722230d3549_21 (f : Key → Fact) :
    evaluate check_e722230d3549_21 f = .opposed ↔ Opposed check_e722230d3549_21 f :=
  opposed_iff _ _
example : probes check_e722230d3549_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第三十九条（节选）　工业和信息化、公安、交通运输等部门应当按照各自职责制定智能车联网网络安全、数据安全事件应急预案，并组织应急演练和处置工作。
并列义务
-/
def check_e722230d3549_39 : Clause := .both "工业和信息化、公安、交通运输等部门" "按照各自职责制定智能车联网网络安全、数据安全事件应急预案" "组织应急演练和处置工作"
theorem rule_e722230d3549_39 (f : Key → Fact) :
    evaluate check_e722230d3549_39 f = .opposed ↔ Opposed check_e722230d3549_39 f :=
  opposed_iff _ _
example : probes check_e722230d3549_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十三条（节选）　河道整治涉及水源地、排污口、航道、渔业等管理活动的，应当征求生态环境、交通运输、农业农村等部门的意见。
条件义务
-/
def check_11feb2690c8f_23 : Clause := .duty "河道整治涉及水源地、排污口、航道、渔业等管理活动的" "" "征求生态环境、交通运输、农业农村等部门的意见"
theorem rule_11feb2690c8f_23 (f : Key → Fact) :
    evaluate check_11feb2690c8f_23 f = .opposed ↔ Opposed check_11feb2690c8f_23 f :=
  opposed_iff _ _
example : probes check_11feb2690c8f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第二十七条（节选）　河道管理范围内已有建（构）筑物危害堤防安全、影响河势稳定、阻碍行洪输水的，水行政主管部门应当依法组织整治。
条件义务
-/
def check_11feb2690c8f_27 : Clause := .duty "河道管理范围内已有建（构）筑物危害堤防安全、影响河势稳定、阻碍行洪输水的" "水行政主管部门" "依法组织整治"
theorem rule_11feb2690c8f_27 (f : Key → Fact) :
    evaluate check_11feb2690c8f_27 f = .opposed ↔ Opposed check_11feb2690c8f_27 f :=
  opposed_iff _ _
example : probes check_11feb2690c8f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第七条（节选）　公安机关及其消防机构应当加强消防法律、法规的宣传，并督促、指导、协助有关单位开展消防宣传教育培训工作。
并列义务
-/
def check_cc9c866624d6_7 : Clause := .both "公安机关及其消防机构" "加强消防法律、法规的宣传" "督促、指导、协助有关单位开展消防宣传教育培训工作"
theorem rule_cc9c866624d6_7 (f : Key → Fact) :
    evaluate check_cc9c866624d6_7 f = .opposed ↔ Opposed check_cc9c866624d6_7 f :=
  opposed_iff _ _
example : probes check_cc9c866624d6_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十二条（节选）　未经消防安全检查或者经检查不符合消防安全要求的，不得投入使用、营业。
条件禁止
-/
def check_cc9c866624d6_22 : Clause := .ban "未经消防安全检查或者经检查不符合消防安全要求的" "" "投入使用、营业"
theorem rule_cc9c866624d6_22 (f : Key → Fact) :
    evaluate check_cc9c866624d6_22 f = .opposed ↔ Opposed check_cc9c866624d6_22 f :=
  opposed_iff _ _
example : probes check_cc9c866624d6_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第二十九条（节选）　保险机构及其行业社团组织应当参与社会防灾防损和火灾风险管理工作，并积极参与消防公益事业。
并列义务
-/
def check_cc9c866624d6_29 : Clause := .both "保险机构及其行业社团组织" "参与社会防灾防损和火灾风险管理工作" "积极参与消防公益事业"
theorem rule_cc9c866624d6_29 (f : Key → Fact) :
    evaluate check_cc9c866624d6_29 f = .opposed ↔ Opposed check_cc9c866624d6_29 f :=
  opposed_iff _ _
example : probes check_cc9c866624d6_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第三十五条（节选）　志愿消防队以及其他单位和个人支援火灾扑救的，应当服从公安机关消防机构的统一指挥。
条件义务
-/
def check_cc9c866624d6_35 : Clause := .duty "志愿消防队以及其他单位和个人支援火灾扑救的" "" "服从公安机关消防机构的统一指挥"
theorem rule_cc9c866624d6_35 (f : Key → Fact) :
    evaluate check_cc9c866624d6_35 f = .opposed ↔ Opposed check_cc9c866624d6_35 f :=
  opposed_iff _ _
example : probes check_cc9c866624d6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强湿地保护法律、法规实施情况的监督检查，并定期向同级人民代表大会常务委员会报告。
并列义务
-/
def check_e1a12cb1528a_4 : Clause := .both "市、县级市（区）人民政府" "加强湿地保护法律、法规实施情况的监督检查" "定期向同级人民代表大会常务委员会报告"
theorem rule_e1a12cb1528a_4 (f : Key → Fact) :
    evaluate check_e1a12cb1528a_4 f = .opposed ↔ Opposed check_e1a12cb1528a_4 f :=
  opposed_iff _ _
example : probes check_e1a12cb1528a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第二十九条（节选）　审计部门应当定期对血站的收支情况进行审计，并依法将审计结果向社会公布。
并列义务
-/
def check_c99da1dd989b_29 : Clause := .both "审计部门" "定期对血站的收支情况进行审计" "依法将审计结果向社会公布"
theorem rule_c99da1dd989b_29 (f : Key → Fact) :
    evaluate check_c99da1dd989b_29 f = .opposed ↔ Opposed check_c99da1dd989b_29 f :=
  opposed_iff _ _
example : probes check_c99da1dd989b_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第十二条（节选）　申报生态补偿资金的，应当按照要求提交申报表、生态保护责任承诺书和相关材料。
条件义务
-/
def check_e4caa582a66f_12 : Clause := .duty "申报生态补偿资金的" "" "按照要求提交申报表、生态保护责任承诺书和相关材料"
theorem rule_e4caa582a66f_12 (f : Key → Fact) :
    evaluate check_e4caa582a66f_12 f = .opposed ↔ Opposed check_e4caa582a66f_12 f :=
  opposed_iff _ _
example : probes check_e4caa582a66f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生态补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66013072c
原文节选
第十八条（节选）　市、县级市（区）农林、水利（水务）、园林和绿化等有关部门应当对生态补偿范围的生态保护情况进行检查监督，并将涉及生态补偿的情况书面告知同级财政部门。
并列义务
-/
def check_e4caa582a66f_18 : Clause := .both "市、县级市（区）农林、水利（水务）、园林和绿化等有关部门" "对生态补偿范围的生态保护情况进行检查监督" "将涉及生态补偿的情况书面告知同级财政部门"
theorem rule_e4caa582a66f_18 (f : Key → Fact) :
    evaluate check_e4caa582a66f_18 f = .opposed ↔ Opposed check_e4caa582a66f_18 f :=
  opposed_iff _ _
example : probes check_e4caa582a66f_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第十九条（节选）　城市住宅区、农村居民点和单位实行生活垃圾内部驳运的，投放管理责任人不得将已分类的生活垃圾混合驳运。
条件禁止
-/
def check_bf401be61809_19 : Clause := .ban "城市住宅区、农村居民点和单位实行生活垃圾内部驳运的" "投放管理责任人" "将已分类的生活垃圾混合驳运"
theorem rule_bf401be61809_19 (f : Key → Fact) :
    evaluate check_bf401be61809_19 f = .opposed ↔ Opposed check_bf401be61809_19 f :=
  opposed_iff _ _
example : probes check_bf401be61809_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十三条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类规定的，应当要求生活垃圾分类投放管理责任人进行分类。
条件义务
-/
def check_bf401be61809_23 : Clause := .duty "生活垃圾收集、运输单位发现交付的生活垃圾不符合分类规定的" "" "要求生活垃圾分类投放管理责任人进行分类"
theorem rule_bf401be61809_23 (f : Key → Fact) :
    evaluate check_bf401be61809_23 f = .opposed ↔ Opposed check_bf401be61809_23 f :=
  opposed_iff _ _
example : probes check_bf401be61809_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第二十七条（节选）　生活垃圾处置单位发现生活垃圾收集、运输单位交付的生活垃圾不符合分类规定的，应当要求生活垃圾收集、运输单位进行分类。
条件义务
-/
def check_bf401be61809_27 : Clause := .duty "生活垃圾处置单位发现生活垃圾收集、运输单位交付的生活垃圾不符合分类规定的" "" "要求生活垃圾收集、运输单位进行分类"
theorem rule_bf401be61809_27 (f : Key → Fact) :
    evaluate check_bf401be61809_27 f = .opposed ↔ Opposed check_bf401be61809_27 f :=
  opposed_iff _ _
example : probes check_bf401be61809_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第三十一条（节选）　餐饮业、旅馆业等相关行业协会应当制定本行业生活垃圾减量工作措施，并组织会员单位实施。
并列义务
-/
def check_bf401be61809_31 : Clause := .both "餐饮业、旅馆业等相关行业协会" "制定本行业生活垃圾减量工作措施" "组织会员单位实施"
theorem rule_bf401be61809_31 (f : Key → Fact) :
    evaluate check_bf401be61809_31 f = .opposed ↔ Opposed check_bf401be61809_31 f :=
  opposed_iff _ _
example : probes check_bf401be61809_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第三十五条（节选）　快递企业在本市开展经营活动的，应当使用电子运单和环保箱（袋）、环保胶带等环保包装。
条件义务
-/
def check_bf401be61809_35 : Clause := .duty "快递企业在本市开展经营活动的" "" "使用电子运单和环保箱（袋）、环保胶带等环保包装"
theorem rule_bf401be61809_35 (f : Key → Fact) :
    evaluate check_bf401be61809_35 f = .opposed ↔ Opposed check_bf401be61809_35 f :=
  opposed_iff _ _
example : probes check_bf401be61809_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文节选
第四十二条（节选）　跨行政区域使用生活垃圾处置设施的，应当支付生活垃圾处置区域环境补偿费。
条件义务
-/
def check_bf401be61809_42 : Clause := .duty "跨行政区域使用生活垃圾处置设施的" "" "支付生活垃圾处置区域环境补偿费"
theorem rule_bf401be61809_42 (f : Key → Fact) :
    evaluate check_bf401be61809_42 f = .opposed ↔ Opposed check_bf401be61809_42 f :=
  opposed_iff _ _
example : probes check_bf401be61809_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第三十条（节选）　电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的，应当及时告知电梯使用单位和维护保养单位采取相应措施。
条件义务
-/
def check_e4260a4354b5_30 : Clause := .duty "电梯检验、检测机构在检验、检测中发现电梯存在事故隐患的" "" "及时告知电梯使用单位和维护保养单位采取相应措施"
theorem rule_e4260a4354b5_30 (f : Key → Fact) :
    evaluate check_e4260a4354b5_30 f = .opposed ↔ Opposed check_e4260a4354b5_30 f :=
  opposed_iff _ _
example : probes check_e4260a4354b5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市禁止开山采石条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
原文节选
第八条（节选）　市、县级市（区）人民政府应当加强对山体和环境整治工作的监督、检查，并安排一定的经费用于整治。
并列义务
-/
def check_c9844a72defe_8 : Clause := .both "市、县级市（区）人民政府" "加强对山体和环境整治工作的监督、检查" "安排一定的经费用于整治"
theorem rule_c9844a72defe_8 (f : Key → Fact) :
    evaluate check_c9844a72defe_8 f = .opposed ↔ Opposed check_c9844a72defe_8 f :=
  opposed_iff _ _
example : probes check_c9844a72defe_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四十条（节选）　精神障碍患者在社区康复期间病情复发的，社区康复机构应当帮助其转介至精神卫生医疗机构。
条件义务
-/
def check_d5bf01dbb330_40 : Clause := .duty "精神障碍患者在社区康复期间病情复发的" "社区康复机构" "帮助其转介至精神卫生医疗机构"
theorem rule_d5bf01dbb330_40 (f : Key → Fact) :
    evaluate check_d5bf01dbb330_40 f = .opposed ↔ Opposed check_d5bf01dbb330_40 f :=
  opposed_iff _ _
example : probes check_d5bf01dbb330_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第七条（节选）　实施节约用水技术改造项目取得显著成效的，本市各级人民政府应当给予政策优惠和经费补助。
条件义务
-/
def check_768ada05973f_7 : Clause := .duty "实施节约用水技术改造项目取得显著成效的" "本市各级人民政府" "给予政策优惠和经费补助"
theorem rule_768ada05973f_7 (f : Key → Fact) :
    evaluate check_768ada05973f_7 f = .opposed ↔ Opposed check_768ada05973f_7 f :=
  opposed_iff _ _
example : probes check_768ada05973f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十六条（节选）　不符合绿色建筑设计标准中的节约用水要求的，施工图设计文件审查机构不得出具施工图审查合格证书。
条件禁止
-/
def check_768ada05973f_16 : Clause := .ban "不符合绿色建筑设计标准中的节约用水要求的" "施工图设计文件审查机构" "出具施工图审查合格证书"
theorem rule_768ada05973f_16 (f : Key → Fact) :
    evaluate check_768ada05973f_16 f = .opposed ↔ Opposed check_768ada05973f_16 f :=
  opposed_iff _ _
example : probes check_768ada05973f_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十八条（节选）　已建项目未配套建设节约用水设施或者未安装节约用水设备的，应当在水行政主管部门规定的期限内建设节约用水设施或者安装节约用水设备。
条件义务
-/
def check_768ada05973f_18 : Clause := .duty "已建项目未配套建设节约用水设施或者未安装节约用水设备的" "" "在水行政主管部门规定的期限内建设节约用水设施或者安装节约用水设备"
theorem rule_768ada05973f_18 (f : Key → Fact) :
    evaluate check_768ada05973f_18 f = .opposed ↔ Opposed check_768ada05973f_18 f :=
  opposed_iff _ _
example : probes check_768ada05973f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十九条（节选）　计划用水单位超计划用水百分之三十以上的，应当及时进行水平衡测试。
条件义务
-/
def check_768ada05973f_19 : Clause := .duty "计划用水单位超计划用水百分之三十以上的" "" "及时进行水平衡测试"
theorem rule_768ada05973f_19 (f : Key → Fact) :
    evaluate check_768ada05973f_19 f = .opposed ↔ Opposed check_768ada05973f_19 f :=
  opposed_iff _ _
example : probes check_768ada05973f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十条（节选）　确需变更的，应当按照原审批程序报批。
条件义务
-/
def check_b805f67a0e0e_10 : Clause := .duty "确需变更的" "" "按照原审批程序报批"
theorem rule_b805f67a0e0e_10 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_10 f = .opposed ↔ Opposed check_b805f67a0e0e_10 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十二条（节选）　轨道交通沿线及车站周边用地尚未出让或者划拨的，自然资源和规划主管部门应当将整体设计要求纳入土地的规划条件。
条件义务
-/
def check_b805f67a0e0e_12 : Clause := .duty "轨道交通沿线及车站周边用地尚未出让或者划拨的" "自然资源和规划主管部门" "将整体设计要求纳入土地的规划条件"
theorem rule_b805f67a0e0e_12 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_12 f = .opposed ↔ Opposed check_b805f67a0e0e_12 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十六条（节选）　造成损失的，应当依法承担民事责任。
条件义务
-/
def check_b805f67a0e0e_16 : Clause := .duty "造成损失的" "" "依法承担民事责任"
theorem rule_b805f67a0e0e_16 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_16 f = .opposed ↔ Opposed check_b805f67a0e0e_16 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十四条（节选）　轨道交通经营单位发现建设、作业活动危及或者可能危及轨道交通设施安全的，应当劝阻并向住房和城乡建设主管部门报告。
条件义务
-/
def check_b805f67a0e0e_24 : Clause := .duty "轨道交通经营单位发现建设、作业活动危及或者可能危及轨道交通设施安全的" "" "劝阻并向住房和城乡建设主管部门报告"
theorem rule_b805f67a0e0e_24 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_24 f = .opposed ↔ Opposed check_b805f67a0e0e_24 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十六条（节选）　轨道交通经营单位在车站出入口周边物业范围内设置导向标志的，周边物业的所有人、使用人、管理人应当配合。
条件义务
-/
def check_b805f67a0e0e_26 : Clause := .duty "轨道交通经营单位在车站出入口周边物业范围内设置导向标志的" "周边物业的所有人、使用人、管理人" "配合"
theorem rule_b805f67a0e0e_26 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_26 f = .opposed ↔ Opposed check_b805f67a0e0e_26 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十八条（节选）　轨道交通因故障或者意外事件不能正常运行的，轨道交通经营单位应当对受影响的乘客按照原票价退还票款。
条件义务
-/
def check_b805f67a0e0e_28 : Clause := .duty "轨道交通因故障或者意外事件不能正常运行的" "轨道交通经营单位" "对受影响的乘客按照原票价退还票款"
theorem rule_b805f67a0e0e_28 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_28 f = .opposed ↔ Opposed check_b805f67a0e0e_28 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第二十九条（节选）　轨道交通经营单位应当执行批准的票价，并按照法定要求明码标价。
并列义务
-/
def check_b805f67a0e0e_29 : Clause := .both "轨道交通经营单位" "执行批准的票价" "按照法定要求明码标价"
theorem rule_b805f67a0e0e_29 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_29 f = .opposed ↔ Opposed check_b805f67a0e0e_29 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第三十五条（节选）　轨道交通经营单位应当根据安全检查和综合评估中发现的问题进行整改，并将整改情况书面报送交通运输主管部门。
并列义务
-/
def check_b805f67a0e0e_35 : Clause := .both "轨道交通经营单位" "根据安全检查和综合评估中发现的问题进行整改" "将整改情况书面报送交通运输主管部门"
theorem rule_b805f67a0e0e_35 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_35 f = .opposed ↔ Opposed check_b805f67a0e0e_35 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第四十五条（节选）　因节假日、大型群众性活动等原因引起客流量上升的，轨道交通经营单位应当及时增加运力。
条件义务
-/
def check_b805f67a0e0e_45 : Clause := .duty "因节假日、大型群众性活动等原因引起客流量上升的" "轨道交通经营单位" "及时增加运力"
theorem rule_b805f67a0e0e_45 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_45 f = .opposed ↔ Opposed check_b805f67a0e0e_45 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第四十六条（节选）　地铁、轻轨经营单位应当在车站设置急救箱等服务设施，并对车站工作人员进行急救知识和基本技能的培训。
并列义务
-/
def check_b805f67a0e0e_46 : Clause := .both "地铁、轻轨经营单位" "在车站设置急救箱等服务设施" "对车站工作人员进行急救知识和基本技能的培训"
theorem rule_b805f67a0e0e_46 (f : Key → Fact) :
    evaluate check_b805f67a0e0e_46 f = .opposed ↔ Opposed check_b805f67a0e0e_46 f :=
  opposed_iff _ _
example : probes check_b805f67a0e0e_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十三条（节选）　现有城市道路已经挤占非机动车道、人行道的，应当按照规定进行优化。
条件义务
-/
def check_8c99fac24514_13 : Clause := .duty "现有城市道路已经挤占非机动车道、人行道的" "" "按照规定进行优化"
theorem rule_8c99fac24514_13 (f : Key → Fact) :
    evaluate check_8c99fac24514_13 f = .opposed ↔ Opposed check_8c99fac24514_13 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十六条（节选）　社会公众对交通标志、交通标线、交通隔离栏、交通信号灯、道路交通拥堵问题等提出意见和建议的，公安机关交通管理部门应当按照有关规定及时作出处理。
条件义务
-/
def check_8c99fac24514_16 : Clause := .duty "社会公众对交通标志、交通标线、交通隔离栏、交通信号灯、道路交通拥堵问题等提出意见和建议的" "公安机关交通管理部门" "按照有关规定及时作出处理"
theorem rule_8c99fac24514_16 (f : Key → Fact) :
    evaluate check_8c99fac24514_16 f = .opposed ↔ Opposed check_8c99fac24514_16 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第十八条（节选）　已设置的城市道路路内停车泊位不符合设置标准、使用率低或者影响道路交通安全的，公安机关交通管理部门应当会同城市管理部门予以撤除。
条件义务
-/
def check_8c99fac24514_18 : Clause := .duty "已设置的城市道路路内停车泊位不符合设置标准、使用率低或者影响道路交通安全的" "公安机关交通管理部门" "会同城市管理部门予以撤除"
theorem rule_8c99fac24514_18 (f : Key → Fact) :
    evaluate check_8c99fac24514_18 f = .opposed ↔ Opposed check_8c99fac24514_18 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第二十条（节选）　公安机关交通管理部门应当审查安全工作方案，并制定、落实交通组织方案。
并列义务
-/
def check_8c99fac24514_20 : Clause := .both "公安机关交通管理部门" "审查安全工作方案" "制定、落实交通组织方案"
theorem rule_8c99fac24514_20 (f : Key → Fact) :
    evaluate check_8c99fac24514_20 f = .opposed ↔ Opposed check_8c99fac24514_20 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第二十二条（节选）　不符合机动车污染物排放标准的，公安机关交通管理部门不得办理机动车注册登记。
条件禁止
-/
def check_8c99fac24514_22 : Clause := .ban "不符合机动车污染物排放标准的" "公安机关交通管理部门" "办理机动车注册登记"
theorem rule_8c99fac24514_22 (f : Key → Fact) :
    evaluate check_8c99fac24514_22 f = .opposed ↔ Opposed check_8c99fac24514_22 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第二十八条（节选）　需要上道路行驶的，应当申领机动车号牌。
条件义务
-/
def check_8c99fac24514_28 : Clause := .duty "需要上道路行驶的" "" "申领机动车号牌"
theorem rule_8c99fac24514_28 (f : Key → Fact) :
    evaluate check_8c99fac24514_28 f = .opposed ↔ Opposed check_8c99fac24514_28 f :=
  opposed_iff _ _
example : probes check_8c99fac24514_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十条（节选）　一、二级客运站经营者应当按照规定在站前广场、售票厅、候车厅等场所安装、使用视频监控设备，并接入道路运输管理机构统一建立的监控系统。
并列义务
-/
def check_03489d847355_20 : Clause := .both "一、二级客运站经营者" "按照规定在站前广场、售票厅、候车厅等场所安装、使用视频监控设备" "接入道路运输管理机构统一建立的监控系统"
theorem rule_03489d847355_20 (f : Key → Fact) :
    evaluate check_03489d847355_20 f = .opposed ↔ Opposed check_03489d847355_20 f :=
  opposed_iff _ _
example : probes check_03489d847355_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十六条（节选）　机动车驾驶员培训经营者应当在道路运输管理机构批准的注册地经营，并在核定的教学场地开展教学活动。
并列义务
-/
def check_03489d847355_26 : Clause := .both "机动车驾驶员培训经营者" "在道路运输管理机构批准的注册地经营" "在核定的教学场地开展教学活动"
theorem rule_03489d847355_26 (f : Key → Fact) :
    evaluate check_03489d847355_26 f = .opposed ↔ Opposed check_03489d847355_26 f :=
  opposed_iff _ _
example : probes check_03489d847355_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第三十三条（节选）　道路运输管理机构在监督检查中发现有销售假冒伪劣配件行为的，应当移送工商部门依法处理。
条件义务
-/
def check_03489d847355_33 : Clause := .duty "道路运输管理机构在监督检查中发现有销售假冒伪劣配件行为的" "" "移送工商部门依法处理"
theorem rule_03489d847355_33 (f : Key → Fact) :
    evaluate check_03489d847355_33 f = .opposed ↔ Opposed check_03489d847355_33 f :=
  opposed_iff _ _
example : probes check_03489d847355_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第七条（节选）　市、沿江各县级市人民政府应当建立健全防洪工程管理机构，并保证管理机构的日常管理经费。
并列义务
-/
def check_0f3546ea7ea9_7 : Clause := .both "市、沿江各县级市人民政府" "建立健全防洪工程管理机构" "保证管理机构的日常管理经费"
theorem rule_0f3546ea7ea9_7 (f : Key → Fact) :
    evaluate check_0f3546ea7ea9_7 f = .opposed ↔ Opposed check_0f3546ea7ea9_7 f :=
  opposed_iff _ _
example : probes check_0f3546ea7ea9_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第十二条（节选）　市、沿江各县级市人民政府水行政主管部门应当依法设立沿江涵、闸、泵站的安全警戒区，并设置标志牌。
并列义务
-/
def check_0f3546ea7ea9_12 : Clause := .both "市、沿江各县级市人民政府水行政主管部门" "依法设立沿江涵、闸、泵站的安全警戒区" "设置标志牌"
theorem rule_0f3546ea7ea9_12 (f : Key → Fact) :
    evaluate check_0f3546ea7ea9_12 f = .opposed ↔ Opposed check_0f3546ea7ea9_12 f :=
  opposed_iff _ _
example : probes check_0f3546ea7ea9_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市阳澄湖水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
原文节选
第二十条（节选）　保护区内属于饮用水水源一级、二级保护区和准保护区的，应当遵守饮用水水源保护相关法律、法规的规定。
条件义务
-/
def check_82c769c05924_20 : Clause := .duty "保护区内属于饮用水水源一级、二级保护区和准保护区的" "" "遵守饮用水水源保护相关法律、法规的规定"
theorem rule_82c769c05924_20 (f : Key → Fact) :
    evaluate check_82c769c05924_20 f = .opposed ↔ Opposed check_82c769c05924_20 f :=
  opposed_iff _ _
example : probes check_82c769c05924_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第八条（节选）　市、县级市（区）人民政府应当在调查的基础上建立本级非物质文化遗产代表性项目名录，并向上一级文化主管部门推荐非物质文化遗产代表性项目。
并列义务
-/
def check_188240b1d970_8 : Clause := .both "市、县级市（区）人民政府" "在调查的基础上建立本级非物质文化遗产代表性项目名录" "向上一级文化主管部门推荐非物质文化遗产代表性项目"
theorem rule_188240b1d970_8 (f : Key → Fact) :
    evaluate check_188240b1d970_8 f = .opposed ↔ Opposed check_188240b1d970_8 f :=
  opposed_iff _ _
example : probes check_188240b1d970_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十条（节选）　保护单位、代表性传承人被举报或者经检查发现不履行义务的，文化主管部门应当及时进行评估。
条件义务
-/
def check_188240b1d970_10 : Clause := .duty "保护单位、代表性传承人被举报或者经检查发现不履行义务的" "文化主管部门" "及时进行评估"
theorem rule_188240b1d970_10 (f : Key → Fact) :
    evaluate check_188240b1d970_10 f = .opposed ↔ Opposed check_188240b1d970_10 f :=
  opposed_iff _ _
example : probes check_188240b1d970_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十二条（节选）　对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的，应当按照项目保护规划要求实行严格保护。
条件义务
-/
def check_188240b1d970_12 : Clause := .duty "对列入国家级、省级、市级、县级非物质文化遗产代表性项目名录的" "" "按照项目保护规划要求实行严格保护"
theorem rule_188240b1d970_12 (f : Key → Fact) :
    evaluate check_188240b1d970_12 f = .opposed ↔ Opposed check_188240b1d970_12 f :=
  opposed_iff _ _
example : probes check_188240b1d970_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第十四条（节选）　市、县级市（区）人民政府应当重点加强对濒临消失的非物质文化遗产代表性项目的保护，并建立濒临消失的非物质文化遗产代表性项目名录。
并列义务
-/
def check_188240b1d970_14 : Clause := .both "市、县级市（区）人民政府" "重点加强对濒临消失的非物质文化遗产代表性项目的保护" "建立濒临消失的非物质文化遗产代表性项目名录"
theorem rule_188240b1d970_14 (f : Key → Fact) :
    evaluate check_188240b1d970_14 f = .opposed ↔ Opposed check_188240b1d970_14 f :=
  opposed_iff _ _
example : probes check_188240b1d970_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《苏州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8c229099a
原文节选
第二十五条（节选）　未取得非物质文化遗产代表性项目保护单位、代表性传承人资格的，不得以保护单位、代表性传承人的名义开展传承、传播活动。
条件禁止
-/
def check_188240b1d970_25 : Clause := .ban "未取得非物质文化遗产代表性项目保护单位、代表性传承人资格的" "" "以保护单位、代表性传承人的名义开展传承、传播活动"
theorem rule_188240b1d970_25 (f : Key → Fact) :
    evaluate check_188240b1d970_25 f = .opposed ↔ Opposed check_188240b1d970_25 f :=
  opposed_iff _ _
example : probes check_188240b1d970_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
