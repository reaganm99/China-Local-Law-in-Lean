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

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十七条（节选）　修复、复制、拓印、拍摄馆藏文物的，应当遵守文物保护相关法律、法规和技术规范。
条件义务
-/
def check_b8ccdbd0218a_37 : Clause := .duty "修复、复制、拓印、拍摄馆藏文物的" "" "遵守文物保护相关法律、法规和技术规范"
theorem rule_b8ccdbd0218a_37 (f : Key → Fact) :
    evaluate check_b8ccdbd0218a_37 f = .opposed ↔ Opposed check_b8ccdbd0218a_37 f :=
  opposed_iff _ _
example : probes check_b8ccdbd0218a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三十九条（节选）　安排旅游者购物的，应当明确购物的地点、次数和时间。
条件义务
-/
def check_d1eefdaebe9d_39 : Clause := .duty "安排旅游者购物的" "" "明确购物的地点、次数和时间"
theorem rule_d1eefdaebe9d_39 (f : Key → Fact) :
    evaluate check_d1eefdaebe9d_39 f = .opposed ↔ Opposed check_d1eefdaebe9d_39 f :=
  opposed_iff _ _
example : probes check_d1eefdaebe9d_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十一条（节选）　取得无线电频率使用许可的，应当按照国家规定缴纳无线电频率占用费。
条件义务
-/
def check_86d81edf253f_11 : Clause := .duty "取得无线电频率使用许可的" "" "按照国家规定缴纳无线电频率占用费"
theorem rule_86d81edf253f_11 (f : Key → Fact) :
    evaluate check_86d81edf253f_11 f = .opposed ↔ Opposed check_86d81edf253f_11 f :=
  opposed_iff _ _
example : probes check_86d81edf253f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十五条（节选）　申请人同时提出无线电频率使用和无线电台（站）设置、使用许可申请的，无线电管理机构应当合并受理。
条件义务
-/
def check_86d81edf253f_15 : Clause := .duty "申请人同时提出无线电频率使用和无线电台（站）设置、使用许可申请的" "无线电管理机构" "合并受理"
theorem rule_86d81edf253f_15 (f : Key → Fact) :
    evaluate check_86d81edf253f_15 f = .opposed ↔ Opposed check_86d81edf253f_15 f :=
  opposed_iff _ _
example : probes check_86d81edf253f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第二十四条（节选）　销售、使用、维修无线电发射设备的，不得改变无线电发射设备型号核准证核定的技术指标。
条件禁止
-/
def check_86d81edf253f_24 : Clause := .ban "销售、使用、维修无线电发射设备的" "" "改变无线电发射设备型号核准证核定的技术指标"
theorem rule_86d81edf253f_24 (f : Key → Fact) :
    evaluate check_86d81edf253f_24 f = .opposed ↔ Opposed check_86d81edf253f_24 f :=
  opposed_iff _ _
example : probes check_86d81edf253f_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第三十六条（节选）　受理投诉的无线电管理机构应当及时处理，并将处理情况告知投诉人。
并列义务
-/
def check_86d81edf253f_36 : Clause := .both "受理投诉的无线电管理机构" "及时处理" "将处理情况告知投诉人"
theorem rule_86d81edf253f_36 (f : Key → Fact) :
    evaluate check_86d81edf253f_36 f = .opposed ↔ Opposed check_86d81edf253f_36 f :=
  opposed_iff _ _
example : probes check_86d81edf253f_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第十五条（节选）　学校对未成年学生实施教育惩戒或者处分的，应当听取未成年学生及其父母或者其他监护人的陈述和申辩。
条件义务
-/
def check_cb49d8ffcad8_15 : Clause := .duty "学校对未成年学生实施教育惩戒或者处分的" "" "听取未成年学生及其父母或者其他监护人的陈述和申辩"
theorem rule_cb49d8ffcad8_15 (f : Key → Fact) :
    evaluate check_cb49d8ffcad8_15 f = .opposed ↔ Opposed check_cb49d8ffcad8_15 f :=
  opposed_iff _ _
example : probes check_cb49d8ffcad8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二十五条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_cb49d8ffcad8_25 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_cb49d8ffcad8_25 (f : Key → Fact) :
    evaluate check_cb49d8ffcad8_25 f = .opposed ↔ Opposed check_cb49d8ffcad8_25 f :=
  opposed_iff _ _
example : probes check_cb49d8ffcad8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第四十九条（节选）　发现未成年人身体受到伤害的，应当先送至医疗机构救治。
条件义务
-/
def check_cb49d8ffcad8_49 : Clause := .duty "发现未成年人身体受到伤害的" "" "先送至医疗机构救治"
theorem rule_cb49d8ffcad8_49 (f : Key → Fact) :
    evaluate check_cb49d8ffcad8_49 f = .opposed ↔ Opposed check_cb49d8ffcad8_49 f :=
  opposed_iff _ _
example : probes check_cb49d8ffcad8_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十二条（节选）　办案人员到未成年被害人及其亲属、未成年证人所在学校、单位、居住地调查取证的，应当避免驾驶警车、穿着制服或者采取其他可能暴露被害人身份、影响被害人名誉、隐私的方式。
条件义务
-/
def check_cb49d8ffcad8_52 : Clause := .duty "办案人员到未成年被害人及其亲属、未成年证人所在学校、单位、居住地调查取证的" "" "避免驾驶警车、穿着制服或者采取其他可能暴露被害人身份、影响被害人名誉、隐私的方式"
theorem rule_cb49d8ffcad8_52 (f : Key → Fact) :
    evaluate check_cb49d8ffcad8_52 f = .opposed ↔ Opposed check_cb49d8ffcad8_52 f :=
  opposed_iff _ _
example : probes check_cb49d8ffcad8_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十三条（节选）　公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的，应当向该单位提出建议。
条件义务
-/
def check_cb49d8ffcad8_53 : Clause := .duty "公安机关、人民检察院、人民法院和司法行政部门发现有关单位未尽到未成年人教育、管理、救助、看护等保护职责的" "" "向该单位提出建议"
theorem rule_cb49d8ffcad8_53 (f : Key → Fact) :
    evaluate check_cb49d8ffcad8_53 f = .opposed ↔ Opposed check_cb49d8ffcad8_53 f :=
  opposed_iff _ _
example : probes check_cb49d8ffcad8_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十一条（节选）　机关运行保障项目需要进行政府采购或者招标投标的，应当按照有关法律、法规的规定执行。
条件义务
-/
def check_4f43aa8b1966_11 : Clause := .duty "机关运行保障项目需要进行政府采购或者招标投标的" "" "按照有关法律、法规的规定执行"
theorem rule_4f43aa8b1966_11 (f : Key → Fact) :
    evaluate check_4f43aa8b1966_11 f = .opposed ↔ Opposed check_4f43aa8b1966_11 f :=
  opposed_iff _ _
example : probes check_4f43aa8b1966_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十二条（节选）　涉及资产处置的，应当经财政部门同意。
条件义务
-/
def check_4f43aa8b1966_12 : Clause := .duty "涉及资产处置的" "" "经财政部门同意"
theorem rule_4f43aa8b1966_12 (f : Key → Fact) :
    evaluate check_4f43aa8b1966_12 f = .opposed ↔ Opposed check_4f43aa8b1966_12 f :=
  opposed_iff _ _
example : probes check_4f43aa8b1966_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第二十条（节选）　利用各级机关占有、使用的土地进行项目建设的，应当经同级机关事务管理部门同意。
条件义务
-/
def check_4f43aa8b1966_20 : Clause := .duty "利用各级机关占有、使用的土地进行项目建设的" "" "经同级机关事务管理部门同意"
theorem rule_4f43aa8b1966_20 (f : Key → Fact) :
    evaluate check_4f43aa8b1966_20 f = .opposed ↔ Opposed check_4f43aa8b1966_20 f :=
  opposed_iff _ _
example : probes check_4f43aa8b1966_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第十一条（节选）　村民选举委员会成员被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_f0dd1ae32a6b_11 : Clause := .duty "村民选举委员会成员被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_f0dd1ae32a6b_11 (f : Key → Fact) :
    evaluate check_f0dd1ae32a6b_11 f = .opposed ↔ Opposed check_f0dd1ae32a6b_11 f :=
  opposed_iff _ _
example : probes check_f0dd1ae32a6b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十五条（节选）　村民选举委员会应当在选举日的二日前张榜公布候选人名单，并公布选举的时间和地点。
并列义务
-/
def check_f0dd1ae32a6b_25 : Clause := .both "村民选举委员会" "在选举日的二日前张榜公布候选人名单" "公布选举的时间和地点"
theorem rule_f0dd1ae32a6b_25 (f : Key → Fact) :
    evaluate check_f0dd1ae32a6b_25 f = .opposed ↔ Opposed check_f0dd1ae32a6b_25 f :=
  opposed_iff _ _
example : probes check_f0dd1ae32a6b_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第三十一条（节选）　县级以上档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的，应当责令限期整改。
条件义务
-/
def check_41982529919a_31 : Clause := .duty "县级以上档案主管部门发现档案馆和机关、团体、企业事业单位以及其他组织存在档案安全隐患的" "" "责令限期整改"
theorem rule_41982529919a_31 (f : Key → Fact) :
    evaluate check_41982529919a_31 f = .opposed ↔ Opposed check_41982529919a_31 f :=
  opposed_iff _ _
example : probes check_41982529919a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第十九条（节选）　确需调整或者修编的，应当按照原审批程序办理。
条件义务
-/
def check_11f5a6be7026_19 : Clause := .duty "确需调整或者修编的" "" "按照原审批程序办理"
theorem rule_11f5a6be7026_19 (f : Key → Fact) :
    evaluate check_11f5a6be7026_19 f = .opposed ↔ Opposed check_11f5a6be7026_19 f :=
  opposed_iff _ _
example : probes check_11f5a6be7026_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第三十条（节选）　未经有关部门验收合格的，不得向公众开放。
条件禁止
-/
def check_11f5a6be7026_30 : Clause := .ban "未经有关部门验收合格的" "" "向公众开放"
theorem rule_11f5a6be7026_30 (f : Key → Fact) :
    evaluate check_11f5a6be7026_30 f = .opposed ↔ Opposed check_11f5a6be7026_30 f :=
  opposed_iff _ _
example : probes check_11f5a6be7026_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第十九条（节选）　教育机构拒绝招收的，有关部门应当督促其招收。
条件义务
-/
def check_1f7b732711b3_19 : Clause := .duty "教育机构拒绝招收的" "有关部门" "督促其招收"
theorem rule_1f7b732711b3_19 (f : Key → Fact) :
    evaluate check_1f7b732711b3_19 f = .opposed ↔ Opposed check_1f7b732711b3_19 f :=
  opposed_iff _ _
example : probes check_1f7b732711b3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第二十条（节选）　县级以上人民政府应当在财政预算中单列一定比例的经费用于残疾人特殊教育，并从教育费附加中安排必要的资金确保发展残疾人特殊教育。
并列义务
-/
def check_1f7b732711b3_20 : Clause := .both "县级以上人民政府" "在财政预算中单列一定比例的经费用于残疾人特殊教育" "从教育费附加中安排必要的资金确保发展残疾人特殊教育"
theorem rule_1f7b732711b3_20 (f : Key → Fact) :
    evaluate check_1f7b732711b3_20 f = .opposed ↔ Opposed check_1f7b732711b3_20 f :=
  opposed_iff _ _
example : probes check_1f7b732711b3_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第三十一条（节选）　公共文化体育设施需要收取使用费用的，应当对残疾人免费或者优惠。
条件义务
-/
def check_1f7b732711b3_31 : Clause := .duty "公共文化体育设施需要收取使用费用的" "" "对残疾人免费或者优惠"
theorem rule_1f7b732711b3_31 (f : Key → Fact) :
    evaluate check_1f7b732711b3_31 f = .opposed ↔ Opposed check_1f7b732711b3_31 f :=
  opposed_iff _ _
example : probes check_1f7b732711b3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第四十二条（节选）　安装使用可再生能源设施设备的，县级以上人民政府应当给予一定支持。
条件义务
-/
def check_fe8bf1208709_42 : Clause := .duty "安装使用可再生能源设施设备的" "县级以上人民政府" "给予一定支持"
theorem rule_fe8bf1208709_42 (f : Key → Fact) :
    evaluate check_fe8bf1208709_42 f = .opposed ↔ Opposed check_fe8bf1208709_42 f :=
  opposed_iff _ _
example : probes check_fe8bf1208709_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af
原文节选
第二十二条（节选）　县级以上气象主管部门应当参加防雷安全设施的设计审查和工程竣工验收，并定期对防雷安全设施进行检测。
并列义务
-/
def check_01531b6967f5_22 : Clause := .both "县级以上气象主管部门" "参加防雷安全设施的设计审查和工程竣工验收" "定期对防雷安全设施进行检测"
theorem rule_01531b6967f5_22 (f : Key → Fact) :
    evaluate check_01531b6967f5_22 f = .opposed ↔ Opposed check_01531b6967f5_22 f :=
  opposed_iff _ _
example : probes check_01531b6967f5_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第十五条（节选）　城镇生活污水实际处理量达到设计能力百分之八十的，应当根据实际情况新建或者扩建污水处理厂。
条件义务
-/
def check_13905b1b4cad_15 : Clause := .duty "城镇生活污水实际处理量达到设计能力百分之八十的" "" "根据实际情况新建或者扩建污水处理厂"
theorem rule_13905b1b4cad_15 (f : Key → Fact) :
    evaluate check_13905b1b4cad_15 f = .opposed ↔ Opposed check_13905b1b4cad_15 f :=
  opposed_iff _ _
example : probes check_13905b1b4cad_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第二十条（节选）　向工业集聚区污水集中处理设施排放废水的，应当先进行预处理并达到行业水污染物排放标准。
条件义务
-/
def check_13905b1b4cad_20 : Clause := .duty "向工业集聚区污水集中处理设施排放废水的" "" "先进行预处理并达到行业水污染物排放标准"
theorem rule_13905b1b4cad_20 (f : Key → Fact) :
    evaluate check_13905b1b4cad_20 f = .opposed ↔ Opposed check_13905b1b4cad_20 f :=
  opposed_iff _ _
example : probes check_13905b1b4cad_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十八条（节选）　取水许可申请批准后需要凿井的，凿井施工单位应当向施工所在地县级人民政府水行政主管部门提交凿井方案和相关证明。
条件义务
-/
def check_1afa8a0a96d5_28 : Clause := .duty "取水许可申请批准后需要凿井的" "凿井施工单位" "向施工所在地县级人民政府水行政主管部门提交凿井方案和相关证明"
theorem rule_1afa8a0a96d5_28 (f : Key → Fact) :
    evaluate check_1afa8a0a96d5_28 f = .opposed ↔ Opposed check_1afa8a0a96d5_28 f :=
  opposed_iff _ _
example : probes check_1afa8a0a96d5_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十一条（节选）　取用水资源需要办理取水许可申请的，应当依法缴纳水资源税。
条件义务
-/
def check_1afa8a0a96d5_31 : Clause := .duty "取用水资源需要办理取水许可申请的" "" "依法缴纳水资源税"
theorem rule_1afa8a0a96d5_31 (f : Key → Fact) :
    evaluate check_1afa8a0a96d5_31 f = .opposed ↔ Opposed check_1afa8a0a96d5_31 f :=
  opposed_iff _ _
example : probes check_1afa8a0a96d5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第十一条（节选）　在泉域保护范围内新建、改建、扩建建设项目的，建设单位应当在开工前取得泉域所在地设区的市人民政府水行政主管部门或者集中审批部门批准的泉域水资源影响评价报告。
条件义务
-/
def check_24e5e4512db4_11 : Clause := .duty "在泉域保护范围内新建、改建、扩建建设项目的" "建设单位" "在开工前取得泉域所在地设区的市人民政府水行政主管部门或者集中审批部门批准的泉域水资源影响评价报告"
theorem rule_24e5e4512db4_11 (f : Key → Fact) :
    evaluate check_24e5e4512db4_11 f = .opposed ↔ Opposed check_24e5e4512db4_11 f :=
  opposed_iff _ _
example : probes check_24e5e4512db4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第九条（节选）　经营者以商业广告、销售推介、实物样品或者通知、声明、店堂告示等方式向消费者作出承诺的，应当履行承诺。
条件义务
-/
def check_1e40c6ff9d63_9 : Clause := .duty "经营者以商业广告、销售推介、实物样品或者通知、声明、店堂告示等方式向消费者作出承诺的" "" "履行承诺"
theorem rule_1e40c6ff9d63_9 (f : Key → Fact) :
    evaluate check_1e40c6ff9d63_9 f = .opposed ↔ Opposed check_1e40c6ff9d63_9 f :=
  opposed_iff _ _
example : probes check_1e40c6ff9d63_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第二十一条（节选）　经营者以收取押金的方式提供商品或者服务的，应当与消费者明确约定退还押金的方式、程序和时限。
条件义务
-/
def check_1e40c6ff9d63_21 : Clause := .duty "经营者以收取押金的方式提供商品或者服务的" "" "与消费者明确约定退还押金的方式、程序和时限"
theorem rule_1e40c6ff9d63_21 (f : Key → Fact) :
    evaluate check_1e40c6ff9d63_21 f = .opposed ↔ Opposed check_1e40c6ff9d63_21 f :=
  opposed_iff _ _
example : probes check_1e40c6ff9d63_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十四条（节选）　使用人改变建筑物使用性质的，应当符合相应的消防安全要求。
条件义务
-/
def check_926a84e4ae54_24 : Clause := .duty "使用人改变建筑物使用性质的" "" "符合相应的消防安全要求"
theorem rule_926a84e4ae54_24 (f : Key → Fact) :
    evaluate check_926a84e4ae54_24 f = .opposed ↔ Opposed check_926a84e4ae54_24 f :=
  opposed_iff _ _
example : probes check_926a84e4ae54_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十七条（节选）　专职消防队队员因公受伤、致残、患重大疾病或者死亡的，应当按照国家和省有关规定享受抚恤和社会保障待遇。
条件义务
-/
def check_926a84e4ae54_47 : Clause := .duty "专职消防队队员因公受伤、致残、患重大疾病或者死亡的" "" "按照国家和省有关规定享受抚恤和社会保障待遇"
theorem rule_926a84e4ae54_47 (f : Key → Fact) :
    evaluate check_926a84e4ae54_47 f = .opposed ↔ Opposed check_926a84e4ae54_47 f :=
  opposed_iff _ _
example : probes check_926a84e4ae54_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第十九条（节选）　被许可人变更涉及国家安全事项建设项目的名称、功能、用途、地址、设计方案以及项目投资人、所有人等事项的，应当在变更前向作出许可决定的设区的市国家安全机关提出申请。
条件义务
-/
def check_7d93b769f2d4_19 : Clause := .duty "被许可人变更涉及国家安全事项建设项目的名称、功能、用途、地址、设计方案以及项目投资人、所有人等事项的" "" "在变更前向作出许可决定的设区的市国家安全机关提出申请"
theorem rule_7d93b769f2d4_19 (f : Key → Fact) :
    evaluate check_7d93b769f2d4_19 f = .opposed ↔ Opposed check_7d93b769f2d4_19 f :=
  opposed_iff _ _
example : probes check_7d93b769f2d4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十六条（节选）　任何单位和个人发现涉及国家安全事项建设项目在建设、管理、使用等活动中有违反国家安全管理相关规定的，应当及时向国家安全机关举报。
条件义务
-/
def check_7d93b769f2d4_26 : Clause := .duty "任何单位和个人发现涉及国家安全事项建设项目在建设、管理、使用等活动中有违反国家安全管理相关规定的" "" "及时向国家安全机关举报"
theorem rule_7d93b769f2d4_26 (f : Key → Fact) :
    evaluate check_7d93b769f2d4_26 f = .opposed ↔ Opposed check_7d93b769f2d4_26 f :=
  opposed_iff _ _
example : probes check_7d93b769f2d4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第三十七条（节选）　建设工程施工可能影响燃气设施安全的，建设单位、施工单位应当与燃气经营企业协商采取相应的安全保护措施。
条件义务
-/
def check_4af4c06e380b_37 : Clause := .duty "建设工程施工可能影响燃气设施安全的" "建设单位、施工单位" "与燃气经营企业协商采取相应的安全保护措施"
theorem rule_4af4c06e380b_37 (f : Key → Fact) :
    evaluate check_4af4c06e380b_37 f = .opposed ↔ Opposed check_4af4c06e380b_37 f :=
  opposed_iff _ _
example : probes check_4af4c06e380b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第三十八条（节选）　因建设工程施工确需改装、迁移或者拆除燃气设施的，建设单位和施工单位应当会同燃气经营企业制定相应的安全施工方案。
条件义务
-/
def check_4af4c06e380b_38 : Clause := .duty "因建设工程施工确需改装、迁移或者拆除燃气设施的" "建设单位和施工单位" "会同燃气经营企业制定相应的安全施工方案"
theorem rule_4af4c06e380b_38 (f : Key → Fact) :
    evaluate check_4af4c06e380b_38 f = .opposed ↔ Opposed check_4af4c06e380b_38 f :=
  opposed_iff _ _
example : probes check_4af4c06e380b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第三十二条（节选）　物业服务企业将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_17b1f4937134_32 : Clause := .duty "物业服务企业将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_17b1f4937134_32 (f : Key → Fact) :
    evaluate check_17b1f4937134_32 f = .opposed ↔ Opposed check_17b1f4937134_32 f :=
  opposed_iff _ _
example : probes check_17b1f4937134_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694
原文节选
第四十一条（节选）　物业服务企业受委托经营业主共有部分、使用住宅专项维修资金的，应当在物业服务区域内显著位置持续公示上一年度业主共有部分的经营与收益情况、住宅专项维修资金使用情况。
条件义务
-/
def check_17b1f4937134_41 : Clause := .duty "物业服务企业受委托经营业主共有部分、使用住宅专项维修资金的" "" "在物业服务区域内显著位置持续公示上一年度业主共有部分的经营与收益情况、住宅专项维修资金使用情况"
theorem rule_17b1f4937134_41 (f : Key → Fact) :
    evaluate check_17b1f4937134_41 f = .opposed ↔ Opposed check_17b1f4937134_41 f :=
  opposed_iff _ _
example : probes check_17b1f4937134_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第十一条（节选）　生态环境主管部门应当根据相关技术规范组织对环境影响跟踪评价报告进行评估，并反馈规划编制机关和审批机关。
并列义务
-/
def check_56943767deaf_11 : Clause := .both "生态环境主管部门" "根据相关技术规范组织对环境影响跟踪评价报告进行评估" "反馈规划编制机关和审批机关"
theorem rule_56943767deaf_11 (f : Key → Fact) :
    evaluate check_56943767deaf_11 f = .opposed ↔ Opposed check_56943767deaf_11 f :=
  opposed_iff _ _
example : probes check_56943767deaf_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第四十一条（节选）　对城镇生活污水处理设施不正常运营或者不能稳定达标排放的，省人民政府应当督促当地人民政府限期整改。
条件义务
-/
def check_56943767deaf_41 : Clause := .duty "对城镇生活污水处理设施不正常运营或者不能稳定达标排放的" "省人民政府" "督促当地人民政府限期整改"
theorem rule_56943767deaf_41 (f : Key → Fact) :
    evaluate check_56943767deaf_41 f = .opposed ↔ Opposed check_56943767deaf_41 f :=
  opposed_iff _ _
example : probes check_56943767deaf_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府及其有关部门应当加强电动自行车停放场所、充换电设施等基础设施建设，并加大基础设施维护的投入。
并列义务
-/
def check_dadaa28b07cc_22 : Clause := .both "设区的市、县（市、区）人民政府及其有关部门" "加强电动自行车停放场所、充换电设施等基础设施建设" "加大基础设施维护的投入"
theorem rule_dadaa28b07cc_22 (f : Key → Fact) :
    evaluate check_dadaa28b07cc_22 f = .opposed ↔ Opposed check_dadaa28b07cc_22 f :=
  opposed_iff _ _
example : probes check_dadaa28b07cc_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第二十三条（节选）　新建住宅小区的，建设单位应当按照规划和有关标准建设电动自行车停放场所和充换电设施。
条件义务
-/
def check_dadaa28b07cc_23 : Clause := .duty "新建住宅小区的" "建设单位" "按照规划和有关标准建设电动自行车停放场所和充换电设施"
theorem rule_dadaa28b07cc_23 (f : Key → Fact) :
    evaluate check_dadaa28b07cc_23 f = .opposed ↔ Opposed check_dadaa28b07cc_23 f :=
  opposed_iff _ _
example : probes check_dadaa28b07cc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第十三条（节选）　要求保密的，省地质矿产主管部门应当予以保密。
条件义务
-/
def check_d758c040305c_13 : Clause := .duty "要求保密的" "省地质矿产主管部门" "予以保密"
theorem rule_d758c040305c_13 (f : Key → Fact) :
    evaluate check_d758c040305c_13 f = .opposed ↔ Opposed check_d758c040305c_13 f :=
  opposed_iff _ _
example : probes check_d758c040305c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十二条（节选）　采矿权人在采矿许可证有效期内需要变更矿区范围、改变开采矿种、开采方式、企业名称或者经依法批准转让采矿权的，应当向原发证机关申请办理变更登记手续。
条件义务
-/
def check_d758c040305c_22 : Clause := .duty "采矿权人在采矿许可证有效期内需要变更矿区范围、改变开采矿种、开采方式、企业名称或者经依法批准转让采矿权的" "" "向原发证机关申请办理变更登记手续"
theorem rule_d758c040305c_22 (f : Key → Fact) :
    evaluate check_d758c040305c_22 f = .opposed ↔ Opposed check_d758c040305c_22 f :=
  opposed_iff _ _
example : probes check_d758c040305c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十四条（节选）　抵押国家和地方人民政府出资勘查所形成的采矿权的，应当向原发证机关提交采矿权价款的评估结果和确认文件。
条件义务
-/
def check_d758c040305c_24 : Clause := .duty "抵押国家和地方人民政府出资勘查所形成的采矿权的" "" "向原发证机关提交采矿权价款的评估结果和确认文件"
theorem rule_d758c040305c_24 (f : Key → Fact) :
    evaluate check_d758c040305c_24 f = .opposed ↔ Opposed check_d758c040305c_24 f :=
  opposed_iff _ _
example : probes check_d758c040305c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第九条（节选）　下级人民政府及其有关部门因不履行法定义务或者约定义务被依法追究责任的，上级人民政府应当将相关信息纳入政务失信记录。
条件义务
-/
def check_6a9c7b1d79ed_9 : Clause := .duty "下级人民政府及其有关部门因不履行法定义务或者约定义务被依法追究责任的" "上级人民政府" "将相关信息纳入政务失信记录"
theorem rule_6a9c7b1d79ed_9 (f : Key → Fact) :
    evaluate check_6a9c7b1d79ed_9 f = .opposed ↔ Opposed check_6a9c7b1d79ed_9 f :=
  opposed_iff _ _
example : probes check_6a9c7b1d79ed_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十九条（节选）　公共信用信息存在错误、遗漏或者侵犯信用主体合法权益等情形的，应当及时更正或者删除。
条件义务
-/
def check_6a9c7b1d79ed_39 : Clause := .duty "公共信用信息存在错误、遗漏或者侵犯信用主体合法权益等情形的" "" "及时更正或者删除"
theorem rule_6a9c7b1d79ed_39 (f : Key → Fact) :
    evaluate check_6a9c7b1d79ed_39 f = .opposed ↔ Opposed check_6a9c7b1d79ed_39 f :=
  opposed_iff _ _
example : probes check_6a9c7b1d79ed_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第四十条（节选）　非公共信用信息收集单位核查属实的，应当及时更正或者删除。
条件义务
-/
def check_6a9c7b1d79ed_40 : Clause := .duty "非公共信用信息收集单位核查属实的" "" "及时更正或者删除"
theorem rule_6a9c7b1d79ed_40 (f : Key → Fact) :
    evaluate check_6a9c7b1d79ed_40 f = .opposed ↔ Opposed check_6a9c7b1d79ed_40 f :=
  opposed_iff _ _
example : probes check_6a9c7b1d79ed_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第十三条（节选）　经法定程序拆除或者改变用途的，应当不低于原有标准就近补建或者置换。
条件义务
-/
def check_c63211af4537_13 : Clause := .duty "经法定程序拆除或者改变用途的" "" "不低于原有标准就近补建或者置换"
theorem rule_c63211af4537_13 (f : Key → Fact) :
    evaluate check_c63211af4537_13 f = .opposed ↔ Opposed check_c63211af4537_13 f :=
  opposed_iff _ _
example : probes check_c63211af4537_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第六条（节选）　禁毒委员会成员单位应当按照各自职责开展禁毒工作，并向本级禁毒委员会报告工作。
并列义务
-/
def check_71629d58bdc4_6 : Clause := .both "禁毒委员会成员单位" "按照各自职责开展禁毒工作" "向本级禁毒委员会报告工作"
theorem rule_71629d58bdc4_6 (f : Key → Fact) :
    evaluate check_71629d58bdc4_6 f = .opposed ↔ Opposed check_71629d58bdc4_6 f :=
  opposed_iff _ _
example : probes check_71629d58bdc4_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十五条（节选）　公安机关查处交通运输经营单位驾驶人员吸毒的，应当通报其所在单位。
条件义务
-/
def check_71629d58bdc4_25 : Clause := .duty "公安机关查处交通运输经营单位驾驶人员吸毒的" "" "通报其所在单位"
theorem rule_71629d58bdc4_25 (f : Key → Fact) :
    evaluate check_71629d58bdc4_25 f = .opposed ↔ Opposed check_71629d58bdc4_25 f :=
  opposed_iff _ _
example : probes check_71629d58bdc4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十条（节选）　私营企业确因工作需要延长工作时间的，应当与工会和职工协商。
条件义务
-/
def check_8ebf19f43179_20 : Clause := .duty "私营企业确因工作需要延长工作时间的" "" "与工会和职工协商"
theorem rule_8ebf19f43179_20 (f : Key → Fact) :
    evaluate check_8ebf19f43179_20 f = .opposed ↔ Opposed check_8ebf19f43179_20 f :=
  opposed_iff _ _
example : probes check_8ebf19f43179_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十八条（节选）　私营企业不支持职工依法组建工会的，应当从职工提出组建工会之日起每月按职工工资总额的2%向上一级工会缴纳工会筹备金。
条件义务
-/
def check_8ebf19f43179_28 : Clause := .duty "私营企业不支持职工依法组建工会的" "" "从职工提出组建工会之日起每月按职工工资总额的2%向上一级工会缴纳工会筹备金"
theorem rule_8ebf19f43179_28 (f : Key → Fact) :
    evaluate check_8ebf19f43179_28 f = .opposed ↔ Opposed check_8ebf19f43179_28 f :=
  opposed_iff _ _
example : probes check_8ebf19f43179_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三十条（节选）　涉及国家秘密的，应当遵守国家有关保密规定。
条件义务
-/
def check_3b529a425401_30 : Clause := .duty "涉及国家秘密的" "" "遵守国家有关保密规定"
theorem rule_3b529a425401_30 (f : Key → Fact) :
    evaluate check_3b529a425401_30 f = .opposed ↔ Opposed check_3b529a425401_30 f :=
  opposed_iff _ _
example : probes check_3b529a425401_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第三十四条（节选）　有事实证明突发事件不可能发生或者危险已经解除的，发布预警信息的人民政府或者有关部门应当立即解除警报、终止预警期、解除已经采取的有关措施。
条件义务
-/
def check_3b529a425401_34 : Clause := .duty "有事实证明突发事件不可能发生或者危险已经解除的" "发布预警信息的人民政府或者有关部门" "立即解除警报、终止预警期、解除已经采取的有关措施"
theorem rule_3b529a425401_34 (f : Key → Fact) :
    evaluate check_3b529a425401_34 f = .opposed ↔ Opposed check_3b529a425401_34 f :=
  opposed_iff _ _
example : probes check_3b529a425401_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第三十八条（节选）　因执行粮食应急处置措施给他人造成损失的，县级以上人民政府应当按照规定予以公平、合理补偿。
条件义务
-/
def check_1921ee1cca1e_38 : Clause := .duty "因执行粮食应急处置措施给他人造成损失的" "县级以上人民政府" "按照规定予以公平、合理补偿"
theorem rule_1921ee1cca1e_38 (f : Key → Fact) :
    evaluate check_1921ee1cca1e_38 f = .opposed ↔ Opposed check_1921ee1cca1e_38 f :=
  opposed_iff _ _
example : probes check_1921ee1cca1e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十四条（节选）　捐赠人匿名或者放弃捐赠票据的，应当做好相关记录。
条件义务
-/
def check_ff18f64d3188_24 : Clause := .duty "捐赠人匿名或者放弃捐赠票据的" "" "做好相关记录"
theorem rule_ff18f64d3188_24 (f : Key → Fact) :
    evaluate check_ff18f64d3188_24 f = .opposed ↔ Opposed check_ff18f64d3188_24 f :=
  opposed_iff _ _
example : probes check_ff18f64d3188_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第十六条（节选）　社会调查机构和其他组织应当对所提供的统计数据质量负责，并执行有关保密规定。
并列义务
-/
def check_53e5fc70fc1e_16 : Clause := .both "社会调查机构和其他组织" "对所提供的统计数据质量负责" "执行有关保密规定"
theorem rule_53e5fc70fc1e_16 (f : Key → Fact) :
    evaluate check_53e5fc70fc1e_16 f = .opposed ↔ Opposed check_53e5fc70fc1e_16 f :=
  opposed_iff _ _
example : probes check_53e5fc70fc1e_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4
原文节选
第二十七条（节选）　委托物业服务人或者专业服务单位进行维护和保养的，应当在服务合同中载明符合绿色建筑运行要求的服务内容。
条件义务
-/
def check_604cbc00275b_27 : Clause := .duty "委托物业服务人或者专业服务单位进行维护和保养的" "" "在服务合同中载明符合绿色建筑运行要求的服务内容"
theorem rule_604cbc00275b_27 (f : Key → Fact) :
    evaluate check_604cbc00275b_27 f = .opposed ↔ Opposed check_604cbc00275b_27 f :=
  opposed_iff _ _
example : probes check_604cbc00275b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第十三条（节选）　未取得计划用水量或者未按照有关规定申请核定增加的，不得擅自取用水。
条件禁止
-/
def check_5aade6f0fe33_13 : Clause := .ban "未取得计划用水量或者未按照有关规定申请核定增加的" "" "擅自取用水"
theorem rule_5aade6f0fe33_13 (f : Key → Fact) :
    evaluate check_5aade6f0fe33_13 f = .opposed ↔ Opposed check_5aade6f0fe33_13 f :=
  opposed_iff _ _
example : probes check_5aade6f0fe33_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第十五条（节选）　行政执法机关在行政执法过程中发现违法行为涉嫌犯罪的，应当及时将案件移送侦查机关处理。
条件义务
-/
def check_c7eb78371378_15 : Clause := .duty "行政执法机关在行政执法过程中发现违法行为涉嫌犯罪的" "" "及时将案件移送侦查机关处理"
theorem rule_c7eb78371378_15 (f : Key → Fact) :
    evaluate check_c7eb78371378_15 f = .opposed ↔ Opposed check_c7eb78371378_15 f :=
  opposed_iff _ _
example : probes check_c7eb78371378_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第十七条（节选）　国家规定统一着执法服装、佩戴执法标识的，应当按照规定着装、佩戴标识。
条件义务
-/
def check_c7eb78371378_17 : Clause := .duty "国家规定统一着执法服装、佩戴执法标识的" "" "按照规定着装、佩戴标识"
theorem rule_c7eb78371378_17 (f : Key → Fact) :
    evaluate check_c7eb78371378_17 f = .opposed ↔ Opposed check_c7eb78371378_17 f :=
  opposed_iff _ _
example : probes check_c7eb78371378_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第十二条（节选）　任何单位和个人发现正在实施见义勇为行为的，应当立即报告公安机关。
条件义务
-/
def check_bc1593e02c5e_12 : Clause := .duty "任何单位和个人发现正在实施见义勇为行为的" "" "立即报告公安机关"
theorem rule_bc1593e02c5e_12 (f : Key → Fact) :
    evaluate check_bc1593e02c5e_12 f = .opposed ↔ Opposed check_bc1593e02c5e_12 f :=
  opposed_iff _ _
example : probes check_bc1593e02c5e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十六条（节选）　设区的市、县（市、区）人民政府应当设立见义勇为专项资金，并确保见义勇为人员保护和奖励工作的需要。
并列义务
-/
def check_bc1593e02c5e_26 : Clause := .both "设区的市、县（市、区）人民政府" "设立见义勇为专项资金" "确保见义勇为人员保护和奖励工作的需要"
theorem rule_bc1593e02c5e_26 (f : Key → Fact) :
    evaluate check_bc1593e02c5e_26 f = .opposed ↔ Opposed check_bc1593e02c5e_26 f :=
  opposed_iff _ _
example : probes check_bc1593e02c5e_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第二十一条（节选）　辅警因工受伤、致残的，应当依照《工伤保险条例》等有关规定享受相关待遇。
条件义务
-/
def check_ffd170fc038b_21 : Clause := .duty "辅警因工受伤、致残的" "" "依照《工伤保险条例》等有关规定享受相关待遇"
theorem rule_ffd170fc038b_21 (f : Key → Fact) :
    evaluate check_ffd170fc038b_21 f = .opposed ↔ Opposed check_ffd170fc038b_21 f :=
  opposed_iff _ _
example : probes check_ffd170fc038b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e
原文节选
第二十二条（节选）　辅警履行职责有显著成绩和突出贡献的，县级以上人民政府或者公安机关应当给予表彰和奖励。
条件义务
-/
def check_ffd170fc038b_22 : Clause := .duty "辅警履行职责有显著成绩和突出贡献的" "县级以上人民政府或者公安机关" "给予表彰和奖励"
theorem rule_ffd170fc038b_22 (f : Key → Fact) :
    evaluate check_ffd170fc038b_22 f = .opposed ↔ Opposed check_ffd170fc038b_22 f :=
  opposed_iff _ _
example : probes check_ffd170fc038b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十九条（节选）　通信线路跨越或者穿越公路、铁路、桥梁、城市道路、城市管网、城市绿化、涵洞、地下通道、电力管网、河道、林地、矿山基础设施等设施的，有关单位应当提供便利。
条件义务
-/
def check_c877cf91a0ca_19 : Clause := .duty "通信线路跨越或者穿越公路、铁路、桥梁、城市道路、城市管网、城市绿化、涵洞、地下通道、电力管网、河道、林地、矿山基础设施等设施的" "有关单位" "提供便利"
theorem rule_c877cf91a0ca_19 (f : Key → Fact) :
    evaluate check_c877cf91a0ca_19 f = .opposed ↔ Opposed check_c877cf91a0ca_19 f :=
  opposed_iff _ _
example : probes check_c877cf91a0ca_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第二十二条（节选）　电信业务经营者新建、改建、扩建通信管道、杆路、铁塔等通信设施的，应当按照国家有关规定实行统一建设或者联合建设。
条件义务
-/
def check_c877cf91a0ca_22 : Clause := .duty "电信业务经营者新建、改建、扩建通信管道、杆路、铁塔等通信设施的" "" "按照国家有关规定实行统一建设或者联合建设"
theorem rule_c877cf91a0ca_22 (f : Key → Fact) :
    evaluate check_c877cf91a0ca_22 f = .opposed ↔ Opposed check_c877cf91a0ca_22 f :=
  opposed_iff _ _
example : probes check_c877cf91a0ca_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第三十三条（节选）　可能对通信服务造成重大影响的，应当向省通信管理部门及其所属管理机构报告。
条件义务
-/
def check_c877cf91a0ca_33 : Clause := .duty "可能对通信服务造成重大影响的" "" "向省通信管理部门及其所属管理机构报告"
theorem rule_c877cf91a0ca_33 (f : Key → Fact) :
    evaluate check_c877cf91a0ca_33 f = .opposed ↔ Opposed check_c877cf91a0ca_33 f :=
  opposed_iff _ _
example : probes check_c877cf91a0ca_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第三条（节选）　从事道路运输经营和道路运输相关业务的，应当依法经营、诚实信用、公平竞争、安全便捷、环保节能。
条件义务
-/
def check_299b4f41a4cb_3 : Clause := .duty "从事道路运输经营和道路运输相关业务的" "" "依法经营、诚实信用、公平竞争、安全便捷、环保节能"
theorem rule_299b4f41a4cb_3 (f : Key → Fact) :
    evaluate check_299b4f41a4cb_3 f = .opposed ↔ Opposed check_299b4f41a4cb_3 f :=
  opposed_iff _ _
example : probes check_299b4f41a4cb_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第十三条（节选）　旅游客运经营者应当与旅游包车人签订旅游包车合同，并随车携带。
并列义务
-/
def check_299b4f41a4cb_13 : Clause := .both "旅游客运经营者" "与旅游包车人签订旅游包车合同" "随车携带"
theorem rule_299b4f41a4cb_13 (f : Key → Fact) :
    evaluate check_299b4f41a4cb_13 f = .opposed ↔ Opposed check_299b4f41a4cb_13 f :=
  opposed_iff _ _
example : probes check_299b4f41a4cb_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第十八条（节选）　新建、改建、扩建公路的，应当与农村客运站、候车亭、招呼站等设施统一规划、同步设计、同步建设、同步验收。
条件义务
-/
def check_299b4f41a4cb_18 : Clause := .duty "新建、改建、扩建公路的" "" "与农村客运站、候车亭、招呼站等设施统一规划、同步设计、同步建设、同步验收"
theorem rule_299b4f41a4cb_18 (f : Key → Fact) :
    evaluate check_299b4f41a4cb_18 f = .opposed ↔ Opposed check_299b4f41a4cb_18 f :=
  opposed_iff _ _
example : probes check_299b4f41a4cb_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第二十六条（节选）　机动车驾驶员培训机构在道路上培训的，应当按照公安机关交通管理部门指定的路线、时间进行。
条件义务
-/
def check_299b4f41a4cb_26 : Clause := .duty "机动车驾驶员培训机构在道路上培训的" "" "按照公安机关交通管理部门指定的路线、时间进行"
theorem rule_299b4f41a4cb_26 (f : Key → Fact) :
    evaluate check_299b4f41a4cb_26 f = .opposed ↔ Opposed check_299b4f41a4cb_26 f :=
  opposed_iff _ _
example : probes check_299b4f41a4cb_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十五条（节选）　聚餐、宴席和个人外出用餐的，应当合理点餐、适量取餐、文明用餐、打包剩餐。
条件义务
-/
def check_d1ab33cc2c2b_15 : Clause := .duty "聚餐、宴席和个人外出用餐的" "" "合理点餐、适量取餐、文明用餐、打包剩餐"
theorem rule_d1ab33cc2c2b_15 (f : Key → Fact) :
    evaluate check_d1ab33cc2c2b_15 f = .opposed ↔ Opposed check_d1ab33cc2c2b_15 f :=
  opposed_iff _ _
example : probes check_d1ab33cc2c2b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十七条（节选）　发现未成年人进入不适宜未成年人活动场所的，应当及时劝离。
条件义务
-/
def check_e2e5ce352c7f_17 : Clause := .duty "发现未成年人进入不适宜未成年人活动场所的" "" "及时劝离"
theorem rule_e2e5ce352c7f_17 (f : Key → Fact) :
    evaluate check_e2e5ce352c7f_17 f = .opposed ↔ Opposed check_e2e5ce352c7f_17 f :=
  opposed_iff _ _
example : probes check_e2e5ce352c7f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十七条（节选）　公安机关、人民检察院、人民法院在办理案件中发现义务教育阶段学生辍学的，应当及时通报教育行政部门。
条件义务
-/
def check_e2e5ce352c7f_27 : Clause := .duty "公安机关、人民检察院、人民法院在办理案件中发现义务教育阶段学生辍学的" "" "及时通报教育行政部门"
theorem rule_e2e5ce352c7f_27 (f : Key → Fact) :
    evaluate check_e2e5ce352c7f_27 f = .opposed ↔ Opposed check_e2e5ce352c7f_27 f :=
  opposed_iff _ _
example : probes check_e2e5ce352c7f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第二十八条（节选）　有关单位应当依法及时受理，并为举报人保密。
并列义务
-/
def check_cbf45a24c78a_28 : Clause := .both "有关单位" "依法及时受理" "为举报人保密"
theorem rule_cbf45a24c78a_28 (f : Key → Fact) :
    evaluate check_cbf45a24c78a_28 f = .opposed ↔ Opposed check_cbf45a24c78a_28 f :=
  opposed_iff _ _
example : probes check_cbf45a24c78a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十六条（节选）　风景名胜区详细规划未经批准的，任何单位和个人不得在该详细规划的规划范围内进行各类建设活动。
条件禁止
-/
def check_3b799e172a21_16 : Clause := .ban "风景名胜区详细规划未经批准的" "任何单位和个人" "在该详细规划的规划范围内进行各类建设活动"
theorem rule_3b799e172a21_16 (f : Key → Fact) :
    evaluate check_3b799e172a21_16 f = .opposed ↔ Opposed check_3b799e172a21_16 f :=
  opposed_iff _ _
example : probes check_3b799e172a21_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第二十五条（节选）　省人民政府建设行政主管部门应当加强对风景名胜区规划实施情况的监督检查，并将景区内资源保护与利用的情况报送省人民政府及其有关部门。
并列义务
-/
def check_3b799e172a21_25 : Clause := .both "省人民政府建设行政主管部门" "加强对风景名胜区规划实施情况的监督检查" "将景区内资源保护与利用的情况报送省人民政府及其有关部门"
theorem rule_3b799e172a21_25 (f : Key → Fact) :
    evaluate check_3b799e172a21_25 f = .opposed ↔ Opposed check_3b799e172a21_25 f :=
  opposed_iff _ _
example : probes check_3b799e172a21_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第三十六条（节选）　在风景名胜区内的寺庙、道观等宗教活动场所和文物保护单位的保护范围及建设控制地带从事工程建设的，应当严格遵守本章的有关规定。
条件义务
-/
def check_3b799e172a21_36 : Clause := .duty "在风景名胜区内的寺庙、道观等宗教活动场所和文物保护单位的保护范围及建设控制地带从事工程建设的" "" "严格遵守本章的有关规定"
theorem rule_3b799e172a21_36 (f : Key → Fact) :
    evaluate check_3b799e172a21_36 f = .opposed ↔ Opposed check_3b799e172a21_36 f :=
  opposed_iff _ _
example : probes check_3b799e172a21_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第十三条（节选）　高速公路经营者委托养护作业单位实施高速公路养护工程施工的，应当依法采用公开招标等方式并签订养护工程施工合同。
条件义务
-/
def check_bc3d1024eb4a_13 : Clause := .duty "高速公路经营者委托养护作业单位实施高速公路养护工程施工的" "" "依法采用公开招标等方式并签订养护工程施工合同"
theorem rule_bc3d1024eb4a_13 (f : Key → Fact) :
    evaluate check_bc3d1024eb4a_13 f = .opposed ↔ Opposed check_bc3d1024eb4a_13 f :=
  opposed_iff _ _
example : probes check_bc3d1024eb4a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第二十九条（节选）　高速公路服务区经营者应当依法经营、诚实守信、文明服务，并公开服务内容、标准、价格。
并列义务
-/
def check_bc3d1024eb4a_29 : Clause := .both "高速公路服务区经营者" "依法经营、诚实守信、文明服务" "公开服务内容、标准、价格"
theorem rule_bc3d1024eb4a_29 (f : Key → Fact) :
    evaluate check_bc3d1024eb4a_29 f = .opposed ↔ Opposed check_bc3d1024eb4a_29 f :=
  opposed_iff _ _
example : probes check_bc3d1024eb4a_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十八条（节选）　经许可从事超限运输的，应当随车携带超限运输车辆通行证。
条件义务
-/
def check_bc3d1024eb4a_38 : Clause := .duty "经许可从事超限运输的" "" "随车携带超限运输车辆通行证"
theorem rule_bc3d1024eb4a_38 (f : Key → Fact) :
    evaluate check_bc3d1024eb4a_38 f = .opposed ↔ Opposed check_bc3d1024eb4a_38 f :=
  opposed_iff _ _
example : probes check_bc3d1024eb4a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第十四条（节选）　未经论证或者经论证不符合水资源强制性约束控制指标的，规划审批机关不得批准该规划。
条件禁止
-/
def check_e0ce3311300c_14 : Clause := .ban "未经论证或者经论证不符合水资源强制性约束控制指标的" "规划审批机关" "批准该规划"
theorem rule_e0ce3311300c_14 (f : Key → Fact) :
    evaluate check_e0ce3311300c_14 f = .opposed ↔ Opposed check_e0ce3311300c_14 f :=
  opposed_iff _ _
example : probes check_e0ce3311300c_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
