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

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
原文节选
第十六条（节选）　不具备修缮能力的，桥西区人民政府应当给予指导和帮助。
条件义务
-/
def check_31bb5a12b321_16 : Clause := .duty "不具备修缮能力的" "桥西区人民政府" "给予指导和帮助"
theorem rule_31bb5a12b321_16 (f : Key → Fact) :
    evaluate check_31bb5a12b321_16 f = .opposed ↔ Opposed check_31bb5a12b321_16 f :=
  opposed_iff _ _
example : probes check_31bb5a12b321_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第六条（节选）　市、县级人民政府应当将地下水管理和保护纳入本级国民经济和社会发展规划，并将所需经费列入本级财政预算。
并列义务
-/
def check_cbef9b900c60_6 : Clause := .both "市、县级人民政府" "将地下水管理和保护纳入本级国民经济和社会发展规划" "将所需经费列入本级财政预算"
theorem rule_cbef9b900c60_6 (f : Key → Fact) :
    evaluate check_cbef9b900c60_6 f = .opposed ↔ Opposed check_cbef9b900c60_6 f :=
  opposed_iff _ _
example : probes check_cbef9b900c60_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第十三条（节选）　对建筑物、构筑物进行修缮、重新装修的，应当符合本市规定的城市容貌标准。
条件义务
-/
def check_7241e41a0088_13 : Clause := .duty "对建筑物、构筑物进行修缮、重新装修的" "" "符合本市规定的城市容貌标准"
theorem rule_7241e41a0088_13 (f : Key → Fact) :
    evaluate check_7241e41a0088_13 f = .opposed ↔ Opposed check_7241e41a0088_13 f :=
  opposed_iff _ _
example : probes check_7241e41a0088_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
原文节选
第三十五条（节选）　饲养宠物的，不得影响环境卫生。
条件禁止
-/
def check_7241e41a0088_35 : Clause := .ban "饲养宠物的" "" "影响环境卫生"
theorem rule_7241e41a0088_35 (f : Key → Fact) :
    evaluate check_7241e41a0088_35 f = .opposed ↔ Opposed check_7241e41a0088_35 f :=
  opposed_iff _ _
example : probes check_7241e41a0088_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第八条（节选）　市、县自然资源和规划行政主管部门应当会同城市园林绿化行政主管部门依据城市总体规划和城市绿地系统规划合理划定城市绿线，并纳入控制性详细规划。
并列义务
-/
def check_61063d1d4b35_8 : Clause := .both "市、县自然资源和规划行政主管部门" "会同城市园林绿化行政主管部门依据城市总体规划和城市绿地系统规划合理划定城市绿线" "纳入控制性详细规划"
theorem rule_61063d1d4b35_8 (f : Key → Fact) :
    evaluate check_61063d1d4b35_8 f = .opposed ↔ Opposed check_61063d1d4b35_8 f :=
  opposed_iff _ _
example : probes check_61063d1d4b35_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十一条（节选）　对已经造成山体裸露的，应当按照属地原则由市、县级人民政府组织相关部门限期进行生态修复。
条件义务
-/
def check_61063d1d4b35_11 : Clause := .duty "对已经造成山体裸露的" "" "按照属地原则由市、县级人民政府组织相关部门限期进行生态修复"
theorem rule_61063d1d4b35_11 (f : Key → Fact) :
    evaluate check_61063d1d4b35_11 f = .opposed ↔ Opposed check_61063d1d4b35_11 f :=
  opposed_iff _ _
example : probes check_61063d1d4b35_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第十四条（节选）　建设工程项目配套的绿化面积因特定条件限制达不到规定标准的，建设单位或者产权单位应当按照原审批程序及就近等值（含土地价值）原则报批后进行异地补建。
条件义务
-/
def check_61063d1d4b35_14 : Clause := .duty "建设工程项目配套的绿化面积因特定条件限制达不到规定标准的" "建设单位或者产权单位" "按照原审批程序及就近等值（含土地价值）原则报批后进行异地补建"
theorem rule_61063d1d4b35_14 (f : Key → Fact) :
    evaluate check_61063d1d4b35_14 f = .opposed ↔ Opposed check_61063d1d4b35_14 f :=
  opposed_iff _ _
example : probes check_61063d1d4b35_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第二十七条（节选）　用地单位应当按照要求落实处置、保护措施，并接受城市园林绿化行政主管部门的监督。
并列义务
-/
def check_61063d1d4b35_27 : Clause := .both "用地单位" "按照要求落实处置、保护措施" "接受城市园林绿化行政主管部门的监督"
theorem rule_61063d1d4b35_27 (f : Key → Fact) :
    evaluate check_61063d1d4b35_27 f = .opposed ↔ Opposed check_61063d1d4b35_27 f :=
  opposed_iff _ _
example : probes check_61063d1d4b35_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第十条（节选）　市、县级有关部门和单位应当将安全生产教育内容纳入国家公职人员教育培训计划，并将安全生产事故警示教育作为教育培训的重要内容。
并列义务
-/
def check_6bddf5aebdfd_10 : Clause := .both "市、县级有关部门和单位" "将安全生产教育内容纳入国家公职人员教育培训计划" "将安全生产事故警示教育作为教育培训的重要内容"
theorem rule_6bddf5aebdfd_10 (f : Key → Fact) :
    evaluate check_6bddf5aebdfd_10 f = .opposed ↔ Opposed check_6bddf5aebdfd_10 f :=
  opposed_iff _ _
example : probes check_6bddf5aebdfd_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十四条（节选）　市、县级人民政府应当组织对有关部门和下级人民政府安全生产履职情况进行巡查，并将巡查结果作为有关负责人考核、奖惩和使用的重要参考。
并列义务
-/
def check_6bddf5aebdfd_34 : Clause := .both "市、县级人民政府" "组织对有关部门和下级人民政府安全生产履职情况进行巡查" "将巡查结果作为有关负责人考核、奖惩和使用的重要参考"
theorem rule_6bddf5aebdfd_34 (f : Key → Fact) :
    evaluate check_6bddf5aebdfd_34 f = .opposed ↔ Opposed check_6bddf5aebdfd_34 f :=
  opposed_iff _ _
example : probes check_6bddf5aebdfd_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十七条（节选）　因特殊情况不能及时垫付的，医疗机构不得拒绝救治。
条件禁止
-/
def check_6bddf5aebdfd_37 : Clause := .ban "因特殊情况不能及时垫付的" "医疗机构" "拒绝救治"
theorem rule_6bddf5aebdfd_37 (f : Key → Fact) :
    evaluate check_6bddf5aebdfd_37 f = .opposed ↔ Opposed check_6bddf5aebdfd_37 f :=
  opposed_iff _ _
example : probes check_6bddf5aebdfd_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
原文节选
第十条（节选）　发生严重违章确需扣留车辆或者发生重大交通事故的，公安机关交通管理部门应当协助保护快件安全并及时通知车辆所属企业转运快件。
条件义务
-/
def check_8b7e3df0e11c_10 : Clause := .duty "发生严重违章确需扣留车辆或者发生重大交通事故的" "公安机关交通管理部门" "协助保护快件安全并及时通知车辆所属企业转运快件"
theorem rule_8b7e3df0e11c_10 (f : Key → Fact) :
    evaluate check_8b7e3df0e11c_10 f = .opposed ↔ Opposed check_8b7e3df0e11c_10 f :=
  opposed_iff _ _
example : probes check_8b7e3df0e11c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第十六条（节选）　市、县（区）城市管理主管部门、公安机关交通管理部门、消防救援机构应当共同依法编制道路临时停车泊位施划方案，并进行道路交通环境影响评价。
并列义务
-/
def check_7ffe1730425c_16 : Clause := .both "市、县（区）城市管理主管部门、公安机关交通管理部门、消防救援机构" "共同依法编制道路临时停车泊位施划方案" "进行道路交通环境影响评价"
theorem rule_7ffe1730425c_16 (f : Key → Fact) :
    evaluate check_7ffe1730425c_16 f = .opposed ↔ Opposed check_7ffe1730425c_16 f :=
  opposed_iff _ _
example : probes check_7ffe1730425c_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第二十七条（节选）　因工程建设确需迁建、扩建、改建、拆除原有河道和水库工程设施的，建设单位应当承担所需费用和损失补偿。
条件义务
-/
def check_2d43a677dec4_27 : Clause := .duty "因工程建设确需迁建、扩建、改建、拆除原有河道和水库工程设施的" "建设单位" "承担所需费用和损失补偿"
theorem rule_2d43a677dec4_27 (f : Key → Fact) :
    evaluate check_2d43a677dec4_27 f = .opposed ↔ Opposed check_2d43a677dec4_27 f :=
  opposed_iff _ _
example : probes check_2d43a677dec4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第四十九条（节选）　业主或者业主委员会对公示信息有异议的，物业服务人应当及时予以答复。
条件义务
-/
def check_499e39475d2a_49 : Clause := .duty "业主或者业主委员会对公示信息有异议的" "物业服务人" "及时予以答复"
theorem rule_499e39475d2a_49 (f : Key → Fact) :
    evaluate check_499e39475d2a_49 f = .opposed ↔ Opposed check_499e39475d2a_49 f :=
  opposed_iff _ _
example : probes check_499e39475d2a_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第五十五条（节选）　市住房和城乡建设主管部门应当对物业服务人进行信用评价，并记入市物业服务人信用信息管理平台。
并列义务
-/
def check_499e39475d2a_55 : Clause := .both "市住房和城乡建设主管部门" "对物业服务人进行信用评价" "记入市物业服务人信用信息管理平台"
theorem rule_499e39475d2a_55 (f : Key → Fact) :
    evaluate check_499e39475d2a_55 f = .opposed ↔ Opposed check_499e39475d2a_55 f :=
  opposed_iff _ _
example : probes check_499e39475d2a_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
原文节选
第十一条（节选）　既有住宅小区、公共建筑、公共设施等现有的生活垃圾收集设施不符合生活垃圾分类要求的，应当予以更新改造。
条件义务
-/
def check_1f51a4a674b7_11 : Clause := .duty "既有住宅小区、公共建筑、公共设施等现有的生活垃圾收集设施不符合生活垃圾分类要求的" "" "予以更新改造"
theorem rule_1f51a4a674b7_11 (f : Key → Fact) :
    evaluate check_1f51a4a674b7_11 f = .opposed ↔ Opposed check_1f51a4a674b7_11 f :=
  opposed_iff _ _
example : probes check_1f51a4a674b7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第五条（节选）　蔚州镇人民政府应当按照规定权限依法行使有关行政执法权，并配合做好蔚县历史文化名城保护工作。
并列义务
-/
def check_87f7cfd59687_5 : Clause := .both "蔚州镇人民政府" "按照规定权限依法行使有关行政执法权" "配合做好蔚县历史文化名城保护工作"
theorem rule_87f7cfd59687_5 (f : Key → Fact) :
    evaluate check_87f7cfd59687_5 f = .opposed ↔ Opposed check_87f7cfd59687_5 f :=
  opposed_iff _ _
example : probes check_87f7cfd59687_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第十三条（节选）　蔚县人民政府应当定期进行保护名录评估，并依据评估情况及时进行调整。
并列义务
-/
def check_87f7cfd59687_13 : Clause := .both "蔚县人民政府" "定期进行保护名录评估" "依据评估情况及时进行调整"
theorem rule_87f7cfd59687_13 (f : Key → Fact) :
    evaluate check_87f7cfd59687_13 f = .opposed ↔ Opposed check_87f7cfd59687_13 f :=
  opposed_iff _ _
example : probes check_87f7cfd59687_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第十七条（节选）　在历史文化街区的核心保护范围内进行必要的市政基础设施、公共服务设施以及按照保护规划进行风貌恢复建设的，应当严格保护历史格局、街巷肌理和传统风貌。
条件义务
-/
def check_87f7cfd59687_17 : Clause := .duty "在历史文化街区的核心保护范围内进行必要的市政基础设施、公共服务设施以及按照保护规划进行风貌恢复建设的" "" "严格保护历史格局、街巷肌理和传统风貌"
theorem rule_87f7cfd59687_17 (f : Key → Fact) :
    evaluate check_87f7cfd59687_17 f = .opposed ↔ Opposed check_87f7cfd59687_17 f :=
  opposed_iff _ _
example : probes check_87f7cfd59687_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二十四条（节选）　保护责任人不具备维护和修缮能力的，市、蔚县人民政府应当采取维护、修缮等保护措施。
条件义务
-/
def check_87f7cfd59687_24 : Clause := .duty "保护责任人不具备维护和修缮能力的" "市、蔚县人民政府" "采取维护、修缮等保护措施"
theorem rule_87f7cfd59687_24 (f : Key → Fact) :
    evaluate check_87f7cfd59687_24 f = .opposed ↔ Opposed check_87f7cfd59687_24 f :=
  opposed_iff _ _
example : probes check_87f7cfd59687_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
