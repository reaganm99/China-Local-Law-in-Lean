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

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十六条（节选）　承办单位办结本单位承办的代表建议、批评和意见后，应当及时向市人大常委会代表工作机构书面报告本单位办理代表建议、批评和意见的情况。
阶段义务
-/
def check_254a9fbecb2d_26 : Clause := .duty "承办单位办结本单位承办的代表建议、批评和意见后" "" "及时向市人大常委会代表工作机构书面报告本单位办理代表建议、批评和意见的情况"
theorem rule_254a9fbecb2d_26 (f : Key → Fact) :
    evaluate check_254a9fbecb2d_26 f = .opposed ↔ Opposed check_254a9fbecb2d_26 f :=
  opposed_iff _ _
example : probes check_254a9fbecb2d_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第十九条（节选）　委托调解的国家机关在人民调解委员会调解纠纷期间，应当给予必要的协助。
阶段义务
-/
def check_059b6c9e0ed7_19 : Clause := .duty "委托调解的国家机关在人民调解委员会调解纠纷期间" "" "给予必要的协助"
theorem rule_059b6c9e0ed7_19 (f : Key → Fact) :
    evaluate check_059b6c9e0ed7_19 f = .opposed ↔ Opposed check_059b6c9e0ed7_19 f :=
  opposed_iff _ _
example : probes check_059b6c9e0ed7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第八十四条（节选）　突发公共事件应对期间，业主大会、业主委员会、物业服务企业应当服从、配合执行镇（乡）人民政府、街道办事处和居（村）民委员会依法采取的各项应急管理措施。
阶段义务
-/
def check_b4d71d310d83_84 : Clause := .duty "突发公共事件应对期间" "业主大会、业主委员会、物业服务企业" "服从、配合执行镇（乡）人民政府、街道办事处和居（村）民委员会依法采取的各项应急管理措施"
theorem rule_b4d71d310d83_84 (f : Key → Fact) :
    evaluate check_b4d71d310d83_84 f = .opposed ↔ Opposed check_b4d71d310d83_84 f :=
  opposed_iff _ _
example : probes check_b4d71d310d83_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十四条（节选）　未经信息权利人许可或授权，任何单位和个人不得擅自删除、修改信息网络系统中存储的信息。
批准或同意等前提
-/
def check_ee8ab006d478_24 : Clause := .ban "未经信息权利人许可或授权" "任何单位和个人" "擅自删除、修改信息网络系统中存储的信息"
theorem rule_ee8ab006d478_24 (f : Key → Fact) :
    evaluate check_ee8ab006d478_24 f = .opposed ↔ Opposed check_ee8ab006d478_24 f :=
  opposed_iff _ _
example : probes check_ee8ab006d478_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第六条（节选）　城市总体规划或者县（市）域总体规划经依法修改后，应当及时调整相关的公共停车场专项规划。
阶段义务
-/
def check_26dac7a75827_6 : Clause := .duty "城市总体规划或者县（市）域总体规划经依法修改后" "" "及时调整相关的公共停车场专项规划"
theorem rule_26dac7a75827_6 (f : Key → Fact) :
    evaluate check_26dac7a75827_6 f = .opposed ↔ Opposed check_26dac7a75827_6 f :=
  opposed_iff _ _
example : probes check_26dac7a75827_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第二十条（节选）　停车场竣工后，建设单位应当组织有关单位进行竣工验收。
阶段义务
-/
def check_26dac7a75827_20 : Clause := .duty "停车场竣工后" "建设单位" "组织有关单位进行竣工验收"
theorem rule_26dac7a75827_20 (f : Key → Fact) :
    evaluate check_26dac7a75827_20 f = .opposed ↔ Opposed check_26dac7a75827_20 f :=
  opposed_iff _ _
example : probes check_26dac7a75827_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十三条（节选）　公安机关交通管理部门会同城市管理部门设置或者撤除道路停车泊位时，应当充分听取相关单位和市民的意见。
阶段义务
-/
def check_26dac7a75827_33 : Clause := .duty "公安机关交通管理部门会同城市管理部门设置或者撤除道路停车泊位时" "" "充分听取相关单位和市民的意见"
theorem rule_26dac7a75827_33 (f : Key → Fact) :
    evaluate check_26dac7a75827_33 f = .opposed ↔ Opposed check_26dac7a75827_33 f :=
  opposed_iff _ _
example : probes check_26dac7a75827_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十四条（节选）　自然资源和规划部门在审查建设工程设计方案时，应当征求体育主管部门的意见。
阶段义务
-/
def check_9278970dc434_14 : Clause := .duty "自然资源和规划部门在审查建设工程设计方案时" "" "征求体育主管部门的意见"
theorem rule_9278970dc434_14 (f : Key → Fact) :
    evaluate check_9278970dc434_14 f = .opposed ↔ Opposed check_9278970dc434_14 f :=
  opposed_iff _ _
example : probes check_9278970dc434_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十三条（节选）　取得公共汽车客运线路经营权的经营者在投入营运前，应当取得市或县（市）公共汽车客运管理机构核发的经营许可证。
阶段义务
-/
def check_0c395085d9ab_13 : Clause := .duty "取得公共汽车客运线路经营权的经营者在投入营运前" "" "取得市或县（市）公共汽车客运管理机构核发的经营许可证"
theorem rule_0c395085d9ab_13 (f : Key → Fact) :
    evaluate check_0c395085d9ab_13 f = .opposed ↔ Opposed check_0c395085d9ab_13 f :=
  opposed_iff _ _
example : probes check_0c395085d9ab_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第二十二条（节选）　公共汽车车票价格确定前，价格主管部门应当按照有关规定组织听证。
阶段义务
-/
def check_0c395085d9ab_22 : Clause := .duty "公共汽车车票价格确定前" "价格主管部门" "按照有关规定组织听证"
theorem rule_0c395085d9ab_22 (f : Key → Fact) :
    evaluate check_0c395085d9ab_22 f = .opposed ↔ Opposed check_0c395085d9ab_22 f :=
  opposed_iff _ _
example : probes check_0c395085d9ab_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第十条（节选）　市和县（市）有关部门编制生活垃圾治理专项规划时，应当会同再生资源回收主管部门明确再生资源回收站点、分拣中心等的布局、规模和标准。
阶段义务
-/
def check_d560f8826a40_10 : Clause := .duty "市和县（市）有关部门编制生活垃圾治理专项规划时" "" "会同再生资源回收主管部门明确再生资源回收站点、分拣中心等的布局、规模和标准"
theorem rule_d560f8826a40_10 (f : Key → Fact) :
    evaluate check_d560f8826a40_10 f = .opposed ↔ Opposed check_d560f8826a40_10 f :=
  opposed_iff _ _
example : probes check_d560f8826a40_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第十四条（节选）　市场监督管理部门在核准市场主体登记后，应当通过省级共享平台将再生资源回收经营者相关信息共享给再生资源回收主管等相关部门。
阶段义务
-/
def check_d560f8826a40_14 : Clause := .duty "市场监督管理部门在核准市场主体登记后" "" "通过省级共享平台将再生资源回收经营者相关信息共享给再生资源回收主管等相关部门"
theorem rule_d560f8826a40_14 (f : Key → Fact) :
    evaluate check_d560f8826a40_14 f = .opposed ↔ Opposed check_d560f8826a40_14 f :=
  opposed_iff _ _
example : probes check_d560f8826a40_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十四条（节选）　生产经营出租房出租前，出租人应当确保其出租的厂房、仓库、经营场所以及相关设施、设备符合规定的消防安全条件并与相应的火灾危险性类别相匹配。
阶段义务
-/
def check_51ede8742c23_14 : Clause := .duty "生产经营出租房出租前" "出租人" "确保其出租的厂房、仓库、经营场所以及相关设施、设备符合规定的消防安全条件并与相应的火灾危险性类别相匹配"
theorem rule_51ede8742c23_14 (f : Key → Fact) :
    evaluate check_51ede8742c23_14 f = .opposed ↔ Opposed check_51ede8742c23_14 f :=
  opposed_iff _ _
example : probes check_51ede8742c23_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第二十八条（节选）　乘客租乘出租汽车去偏僻地区或者夜间出城时，应当配合驾驶员到就近的治安管理机构或者派出所办理登记手续。
阶段义务
-/
def check_3235b669d0ec_28 : Clause := .duty "乘客租乘出租汽车去偏僻地区或者夜间出城时" "" "配合驾驶员到就近的治安管理机构或者派出所办理登记手续"
theorem rule_3235b669d0ec_28 (f : Key → Fact) :
    evaluate check_3235b669d0ec_28 f = .opposed ↔ Opposed check_3235b669d0ec_28 f :=
  opposed_iff _ _
example : probes check_3235b669d0ec_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第十二条（节选）　年度立法计划制定后，不得随意调整和变更。
阶段禁止
-/
def check_ff1c158752a9_12 : Clause := .ban "年度立法计划制定后" "" "随意调整和变更"
theorem rule_ff1c158752a9_12 (f : Key → Fact) :
    evaluate check_ff1c158752a9_12 f = .opposed ↔ Opposed check_ff1c158752a9_12 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十条（节选）　地方性法规公布后，应当在市人民代表大会常务委员会公报上全文刊登。
阶段义务
-/
def check_ff1c158752a9_50 : Clause := .duty "地方性法规公布后" "" "在市人民代表大会常务委员会公报上全文刊登"
theorem rule_ff1c158752a9_50 (f : Key → Fact) :
    evaluate check_ff1c158752a9_50 f = .opposed ↔ Opposed check_ff1c158752a9_50 f :=
  opposed_iff _ _
example : probes check_ff1c158752a9_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十六条（节选）　市历史文化名村保护规划报送审批前，应当先经所在地区（县、市）人民代表大会常务委员会审议。
阶段义务
-/
def check_584f3ba643b1_36 : Clause := .duty "市历史文化名村保护规划报送审批前" "" "先经所在地区（县、市）人民代表大会常务委员会审议"
theorem rule_584f3ba643b1_36 (f : Key → Fact) :
    evaluate check_584f3ba643b1_36 f = .opposed ↔ Opposed check_584f3ba643b1_36 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第四十三条（节选）　区（县、市）住房和城乡建设主管部门审查时，应当征求同级自然资源和规划、文物主管部门的意见。
阶段义务
-/
def check_584f3ba643b1_43 : Clause := .duty "区（县、市）住房和城乡建设主管部门审查时" "" "征求同级自然资源和规划、文物主管部门的意见"
theorem rule_584f3ba643b1_43 (f : Key → Fact) :
    evaluate check_584f3ba643b1_43 f = .opposed ↔ Opposed check_584f3ba643b1_43 f :=
  opposed_iff _ _
example : probes check_584f3ba643b1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十二条（节选）　市、县（市）编制国土空间总体规划时，应当充分考虑相关开发区的区域定位、资源分布、发展空间等因素。
阶段义务
-/
def check_b3a1bd18e58b_12 : Clause := .duty "市、县（市）编制国土空间总体规划时" "" "充分考虑相关开发区的区域定位、资源分布、发展空间等因素"
theorem rule_b3a1bd18e58b_12 (f : Key → Fact) :
    evaluate check_b3a1bd18e58b_12 f = .opposed ↔ Opposed check_b3a1bd18e58b_12 f :=
  opposed_iff _ _
example : probes check_b3a1bd18e58b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十三条（节选）　市、县（市）国土空间总体规划报送审批前，应当先经本级人民代表大会常务委员会审议。
阶段义务
-/
def check_b3a1bd18e58b_13 : Clause := .duty "市、县（市）国土空间总体规划报送审批前" "" "先经本级人民代表大会常务委员会审议"
theorem rule_b3a1bd18e58b_13 (f : Key → Fact) :
    evaluate check_b3a1bd18e58b_13 f = .opposed ↔ Opposed check_b3a1bd18e58b_13 f :=
  opposed_iff _ _
example : probes check_b3a1bd18e58b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五十三条（节选）　建设项目竣工后，建设单位或者个人应当依法向自然资源和规划主管部门申请建设工程竣工规划核实。
阶段义务
-/
def check_b3a1bd18e58b_53 : Clause := .duty "建设项目竣工后" "建设单位或者个人" "依法向自然资源和规划主管部门申请建设工程竣工规划核实"
theorem rule_b3a1bd18e58b_53 (f : Key → Fact) :
    evaluate check_b3a1bd18e58b_53 f = .opposed ↔ Opposed check_b3a1bd18e58b_53 f :=
  opposed_iff _ _
example : probes check_b3a1bd18e58b_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十四条（节选）　危险房屋在治理期间或者恢复正常使用前，不得挪作他用。
阶段禁止
-/
def check_2106932b6914_44 : Clause := .ban "危险房屋在治理期间或者恢复正常使用前" "" "挪作他用"
theorem rule_2106932b6914_44 (f : Key → Fact) :
    evaluate check_2106932b6914_44 f = .opposed ↔ Opposed check_2106932b6914_44 f :=
  opposed_iff _ _
example : probes check_2106932b6914_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第七条（节选）　自然资源和规划部门组织编制国土空间详细规划时，应当保障排水和再生水利用专项规划和实施方案中公共排水和再生水利用设施用地的空间落实。
阶段义务
-/
def check_6ce645655e0c_7 : Clause := .duty "自然资源和规划部门组织编制国土空间详细规划时" "" "保障排水和再生水利用专项规划和实施方案中公共排水和再生水利用设施用地的空间落实"
theorem rule_6ce645655e0c_7 (f : Key → Fact) :
    evaluate check_6ce645655e0c_7 f = .opposed ↔ Opposed check_6ce645655e0c_7 f :=
  opposed_iff _ _
example : probes check_6ce645655e0c_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第九条（节选）　市、县（市）自然资源和规划及相关部门编制国土空间详细规划以及生态空间、道路等专项规划时，应当落实雨水源头减排建设要求和控制指标。
阶段义务
-/
def check_6ce645655e0c_9 : Clause := .duty "市、县（市）自然资源和规划及相关部门编制国土空间详细规划以及生态空间、道路等专项规划时" "" "落实雨水源头减排建设要求和控制指标"
theorem rule_6ce645655e0c_9 (f : Key → Fact) :
    evaluate check_6ce645655e0c_9 f = .opposed ↔ Opposed check_6ce645655e0c_9 f :=
  opposed_iff _ _
example : probes check_6ce645655e0c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第三十条（节选）　在养护维修作业时，公安机关交通管理部门、市政设施管理部门应当提供便利。
阶段义务
-/
def check_6ce645655e0c_30 : Clause := .duty "在养护维修作业时" "公安机关交通管理部门、市政设施管理部门" "提供便利"
theorem rule_6ce645655e0c_30 (f : Key → Fact) :
    evaluate check_6ce645655e0c_30 f = .opposed ↔ Opposed check_6ce645655e0c_30 f :=
  opposed_iff _ _
example : probes check_6ce645655e0c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第十六条（节选）　城市更新项目列入年度实施计划前，应当确定实施主体。
阶段义务
-/
def check_f29068d5e79f_16 : Clause := .duty "城市更新项目列入年度实施计划前" "" "确定实施主体"
theorem rule_f29068d5e79f_16 (f : Key → Fact) :
    evaluate check_f29068d5e79f_16 f = .opposed ↔ Opposed check_f29068d5e79f_16 f :=
  opposed_iff _ _
example : probes check_f29068d5e79f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十八条（节选）　自然资源和规划部门在核发选址意见书、出具规划条件、审查建设工程设计方案前，应当征求同级文广旅游、住房和城乡建设部门的意见。
阶段义务
-/
def check_f29068d5e79f_38 : Clause := .duty "自然资源和规划部门在核发选址意见书、出具规划条件、审查建设工程设计方案前" "" "征求同级文广旅游、住房和城乡建设部门的意见"
theorem rule_f29068d5e79f_38 (f : Key → Fact) :
    evaluate check_f29068d5e79f_38 f = .opposed ↔ Opposed check_f29068d5e79f_38 f :=
  opposed_iff _ _
example : probes check_f29068d5e79f_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十条（节选）　新建、改（扩）建道路时，应当按照规范种植适宜的行道树。
阶段义务
-/
def check_ff74d3ef57ae_20 : Clause := .duty "新建、改（扩）建道路时" "" "按照规范种植适宜的行道树"
theorem rule_ff74d3ef57ae_20 (f : Key → Fact) :
    evaluate check_ff74d3ef57ae_20 f = .opposed ↔ Opposed check_ff74d3ef57ae_20 f :=
  opposed_iff _ _
example : probes check_ff74d3ef57ae_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十四条（节选）　城市绿地建设工程竣工验收合格后，建设单位应当按照绿地养护技术规范与施工单位约定施工养护期。
阶段义务
-/
def check_ff74d3ef57ae_24 : Clause := .duty "城市绿地建设工程竣工验收合格后" "建设单位" "按照绿地养护技术规范与施工单位约定施工养护期"
theorem rule_ff74d3ef57ae_24 (f : Key → Fact) :
    evaluate check_ff74d3ef57ae_24 f = .opposed ↔ Opposed check_ff74d3ef57ae_24 f :=
  opposed_iff _ _
example : probes check_ff74d3ef57ae_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第十三条（节选）　城乡规划部门在审查建设项目设计方案时，应当征求民政部门的意见。
阶段义务
-/
def check_ee6df81f37b6_13 : Clause := .duty "城乡规划部门在审查建设项目设计方案时" "" "征求民政部门的意见"
theorem rule_ee6df81f37b6_13 (f : Key → Fact) :
    evaluate check_ee6df81f37b6_13 f = .opposed ↔ Opposed check_ee6df81f37b6_13 f :=
  opposed_iff _ _
example : probes check_ee6df81f37b6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十四条（节选）　因工作需要调动时，应当征得聘请其为监督员的工会的同意。
阶段义务
-/
def check_832f856add25_14 : Clause := .duty "因工作需要调动时" "" "征得聘请其为监督员的工会的同意"
theorem rule_832f856add25_14 (f : Key → Fact) :
    evaluate check_832f856add25_14 f = .opposed ↔ Opposed check_832f856add25_14 f :=
  opposed_iff _ _
example : probes check_832f856add25_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十三条（节选）　新建、改建、扩建市政设施后，建设单位应当按照市政设施工程技术标准组织竣工验收。
阶段义务
-/
def check_d9814042bbfa_13 : Clause := .duty "新建、改建、扩建市政设施后" "建设单位" "按照市政设施工程技术标准组织竣工验收"
theorem rule_d9814042bbfa_13 (f : Key → Fact) :
    evaluate check_d9814042bbfa_13 f = .opposed ↔ Opposed check_d9814042bbfa_13 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二十五条（节选）　旧城改造时，管线单位应当与道路改造、建设同步实施管线迁移改造。
阶段义务
-/
def check_d9814042bbfa_25 : Clause := .duty "旧城改造时" "管线单位" "与道路改造、建设同步实施管线迁移改造"
theorem rule_d9814042bbfa_25 (f : Key → Fact) :
    evaluate check_d9814042bbfa_25 f = .opposed ↔ Opposed check_d9814042bbfa_25 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第三十六条（节选）　车辆、船只通过城市桥涵时，应当遵守限载、限高、限宽、限长和限速等相关规定。
阶段义务
-/
def check_d9814042bbfa_36 : Clause := .duty "车辆、船只通过城市桥涵时" "" "遵守限载、限高、限宽、限长和限速等相关规定"
theorem rule_d9814042bbfa_36 (f : Key → Fact) :
    evaluate check_d9814042bbfa_36 f = .opposed ↔ Opposed check_d9814042bbfa_36 f :=
  opposed_iff _ _
example : probes check_d9814042bbfa_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十五条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动时，应当为志愿者提供人身意外伤害等保险。
阶段义务
-/
def check_47fe2886eb36_35 : Clause := .duty "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动时" "" "为志愿者提供人身意外伤害等保险"
theorem rule_47fe2886eb36_35 (f : Key → Fact) :
    evaluate check_47fe2886eb36_35 f = .opposed ↔ Opposed check_47fe2886eb36_35 f :=
  opposed_iff _ _
example : probes check_47fe2886eb36_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第四十二条（节选）　有关方面接到投诉、举报后，应当及时受理、处理并将处理结果向投诉人、举报人反馈。
阶段义务
-/
def check_47fe2886eb36_42 : Clause := .duty "有关方面接到投诉、举报后" "" "及时受理、处理并将处理结果向投诉人、举报人反馈"
theorem rule_47fe2886eb36_42 (f : Key → Fact) :
    evaluate check_47fe2886eb36_42 f = .opposed ↔ Opposed check_47fe2886eb36_42 f :=
  opposed_iff _ _
example : probes check_47fe2886eb36_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第三十三条（节选）　民政部门对社会广泛关注的慈善热点难点问题、公众投诉举报较多的慈善组织进行监督检查时，应当邀请慈善行业监督员参与。
阶段义务
-/
def check_f432637d663b_33 : Clause := .duty "民政部门对社会广泛关注的慈善热点难点问题、公众投诉举报较多的慈善组织进行监督检查时" "" "邀请慈善行业监督员参与"
theorem rule_f432637d663b_33 (f : Key → Fact) :
    evaluate check_f432637d663b_33 f = .opposed ↔ Opposed check_f432637d663b_33 f :=
  opposed_iff _ _
example : probes check_f432637d663b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第三十条（节选）　单位和个人使用历史建筑和传统建筑时，不得对其造成损坏。
阶段禁止
-/
def check_8d7238f19493_30 : Clause := .ban "单位和个人使用历史建筑和传统建筑时" "" "对其造成损坏"
theorem rule_8d7238f19493_30 (f : Key → Fact) :
    evaluate check_8d7238f19493_30 f = .opposed ↔ Opposed check_8d7238f19493_30 f :=
  opposed_iff _ _
example : probes check_8d7238f19493_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第十八条（节选）　教育督导机构约谈被督导单位主要负责人时，应当作出书面记录并将约谈情况报送被督导单位的主管部门或者同级人民政府。
阶段义务
-/
def check_d3bba3643b31_18 : Clause := .duty "教育督导机构约谈被督导单位主要负责人时" "" "作出书面记录并将约谈情况报送被督导单位的主管部门或者同级人民政府"
theorem rule_d3bba3643b31_18 (f : Key → Fact) :
    evaluate check_d3bba3643b31_18 f = .opposed ↔ Opposed check_d3bba3643b31_18 f :=
  opposed_iff _ _
example : probes check_d3bba3643b31_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十九条（节选）　政务咨询投诉举报机构受理投诉、举报后，应当按照部门职责分工及时移交有关行政主管部门处理。
阶段义务
-/
def check_c76c2ac3b521_29 : Clause := .duty "政务咨询投诉举报机构受理投诉、举报后" "" "按照部门职责分工及时移交有关行政主管部门处理"
theorem rule_c76c2ac3b521_29 (f : Key → Fact) :
    evaluate check_c76c2ac3b521_29 f = .opposed ↔ Opposed check_c76c2ac3b521_29 f :=
  opposed_iff _ _
example : probes check_c76c2ac3b521_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第十三条（节选）　档案工作人员调离岗位时，应当办理档案工作交接手续。
阶段义务
-/
def check_3cae32e0732e_13 : Clause := .duty "档案工作人员调离岗位时" "" "办理档案工作交接手续"
theorem rule_3cae32e0732e_13 (f : Key → Fact) :
    evaluate check_3cae32e0732e_13 f = .opposed ↔ Opposed check_3cae32e0732e_13 f :=
  opposed_iff _ _
example : probes check_3cae32e0732e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第四十二条（节选）　档案行政执法人员执行行政处罚时，应当出具处罚决定书。
阶段义务
-/
def check_3cae32e0732e_42 : Clause := .duty "档案行政执法人员执行行政处罚时" "" "出具处罚决定书"
theorem rule_3cae32e0732e_42 (f : Key → Fact) :
    evaluate check_3cae32e0732e_42 f = .opposed ↔ Opposed check_3cae32e0732e_42 f :=
  opposed_iff _ _
example : probes check_3cae32e0732e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c1e1b4cbd
原文节选
第十六条（节选）　未经批准，任何单位和个人不得擅自建立公墓、骨灰存放处、公益性墓地。
批准或同意等前提
-/
def check_75aea8d96bfc_16 : Clause := .ban "未经批准" "任何单位和个人" "擅自建立公墓、骨灰存放处、公益性墓地"
theorem rule_75aea8d96bfc_16 (f : Key → Fact) :
    evaluate check_75aea8d96bfc_16 f = .opposed ↔ Opposed check_75aea8d96bfc_16 f :=
  opposed_iff _ _
example : probes check_75aea8d96bfc_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十五条（节选）　实施义务教育的民办学校终止时，教育行政部门应当安排在校学生继续接受教育。
阶段义务
-/
def check_3ee3c60b51c1_35 : Clause := .duty "实施义务教育的民办学校终止时" "教育行政部门" "安排在校学生继续接受教育"
theorem rule_3ee3c60b51c1_35 (f : Key → Fact) :
    evaluate check_3ee3c60b51c1_35 f = .opposed ↔ Opposed check_3ee3c60b51c1_35 f :=
  opposed_iff _ _
example : probes check_3ee3c60b51c1_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第三十条（节选）　建设单位按照有关规定报送项目可行性研究报告或者项目申请书时，应当对涉及的利用气候资源情况分析以及对生态环境的影响分析的真实性负责。
阶段义务
-/
def check_ef22c24a3374_30 : Clause := .duty "建设单位按照有关规定报送项目可行性研究报告或者项目申请书时" "" "对涉及的利用气候资源情况分析以及对生态环境的影响分析的真实性负责"
theorem rule_ef22c24a3374_30 (f : Key → Fact) :
    evaluate check_ef22c24a3374_30 f = .opposed ↔ Opposed check_ef22c24a3374_30 f :=
  opposed_iff _ _
example : probes check_ef22c24a3374_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处收到气象台站发布的气象灾害预警信息后，应当及时向本辖区公众传播。
阶段义务
-/
def check_8699ace607c4_18 : Clause := .duty "乡（镇）人民政府、街道办事处收到气象台站发布的气象灾害预警信息后" "" "及时向本辖区公众传播"
theorem rule_8699ace607c4_18 (f : Key → Fact) :
    evaluate check_8699ace607c4_18 f = .opposed ↔ Opposed check_8699ace607c4_18 f :=
  opposed_iff _ _
example : probes check_8699ace607c4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十五条（节选）　对拟提拔使用人员进行考察时，应当考察其法律素质。
阶段义务
-/
def check_ad434c1bc0a2_25 : Clause := .duty "对拟提拔使用人员进行考察时" "" "考察其法律素质"
theorem rule_ad434c1bc0a2_25 (f : Key → Fact) :
    evaluate check_ad434c1bc0a2_25 f = .opposed ↔ Opposed check_ad434c1bc0a2_25 f :=
  opposed_iff _ _
example : probes check_ad434c1bc0a2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第十八条（节选）　献血者献血时，应当出具居民身份证或者其他有效的身份证明。
阶段义务
-/
def check_34e2718ac47e_18 : Clause := .duty "献血者献血时" "" "出具居民身份证或者其他有效的身份证明"
theorem rule_34e2718ac47e_18 (f : Key → Fact) :
    evaluate check_34e2718ac47e_18 f = .opposed ↔ Opposed check_34e2718ac47e_18 f :=
  opposed_iff _ _
example : probes check_34e2718ac47e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第二十四条（节选）　公民医疗临床用血时，应当按照国家和省有关规定缴纳血液采集、储存、分离、检验等费用。
阶段义务
-/
def check_34e2718ac47e_24 : Clause := .duty "公民医疗临床用血时" "" "按照国家和省有关规定缴纳血液采集、储存、分离、检验等费用"
theorem rule_34e2718ac47e_24 (f : Key → Fact) :
    evaluate check_34e2718ac47e_24 f = .opposed ↔ Opposed check_34e2718ac47e_24 f :=
  opposed_iff _ _
example : probes check_34e2718ac47e_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十六条（节选）　商事登记完成后，环境保护主管部门和其他负有环境保护监督管理职责的部门应当加强对相关商事主体的监管。
阶段义务
-/
def check_2acdb610d04e_16 : Clause := .duty "商事登记完成后" "环境保护主管部门和其他负有环境保护监督管理职责的部门" "加强对相关商事主体的监管"
theorem rule_2acdb610d04e_16 (f : Key → Fact) :
    evaluate check_2acdb610d04e_16 f = .opposed ↔ Opposed check_2acdb610d04e_16 f :=
  opposed_iff _ _
example : probes check_2acdb610d04e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十八条（节选）　任何单位和个人被环境保护主管部门书面告知后，不得继续向环境影响评价文件未依法经审批部门审查或者审查后未予批准且产生污染的企业事业单位和其他生产经营者提供生产经营场所。
阶段禁止
-/
def check_2acdb610d04e_18 : Clause := .ban "任何单位和个人被环境保护主管部门书面告知后" "" "继续向环境影响评价文件未依法经审批部门审查或者审查后未予批准且产生污染的企业事业单位和其他生产经营者提供生产经营场所"
theorem rule_2acdb610d04e_18 (f : Key → Fact) :
    evaluate check_2acdb610d04e_18 f = .opposed ↔ Opposed check_2acdb610d04e_18 f :=
  opposed_iff _ _
example : probes check_2acdb610d04e_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第二十五条（节选）　在建设用于商业经营的建筑物时，应当按照规划要求和实际需要预留餐饮业专用烟道和废气、废水、噪声等污染防治设施的安装位置。
阶段义务
-/
def check_2acdb610d04e_25 : Clause := .duty "在建设用于商业经营的建筑物时" "" "按照规划要求和实际需要预留餐饮业专用烟道和废气、废水、噪声等污染防治设施的安装位置"
theorem rule_2acdb610d04e_25 (f : Key → Fact) :
    evaluate check_2acdb610d04e_25 f = .opposed ↔ Opposed check_2acdb610d04e_25 f :=
  opposed_iff _ _
example : probes check_2acdb610d04e_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十三条（节选）　城市建成区范围内的三江河道整治完毕后，水行政主管部门或者相关建设单位应当将三江河道的沿河栏杆、公共绿地等设施移交市政设施、园林绿化行政主管部门管理。
阶段义务
-/
def check_786be5bc8a2a_13 : Clause := .duty "城市建成区范围内的三江河道整治完毕后" "水行政主管部门或者相关建设单位" "将三江河道的沿河栏杆、公共绿地等设施移交市政设施、园林绿化行政主管部门管理"
theorem rule_786be5bc8a2a_13 (f : Key → Fact) :
    evaluate check_786be5bc8a2a_13 f = .opposed ↔ Opposed check_786be5bc8a2a_13 f :=
  opposed_iff _ _
example : probes check_786be5bc8a2a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十八条（节选）　有关行政主管部门在依法批准前，应当征求水行政主管部门的意见。
阶段义务
-/
def check_786be5bc8a2a_18 : Clause := .duty "有关行政主管部门在依法批准前" "" "征求水行政主管部门的意见"
theorem rule_786be5bc8a2a_18 (f : Key → Fact) :
    evaluate check_786be5bc8a2a_18 f = .opposed ↔ Opposed check_786be5bc8a2a_18 f :=
  opposed_iff _ _
example : probes check_786be5bc8a2a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文节选
第四条（节选）　新建住宅小区以及其他建设项目在规划、建设时，应当明确并落实电动自行车相对集中充电设施的配置要求。
阶段义务
-/
def check_4f342117b5fa_4 : Clause := .duty "新建住宅小区以及其他建设项目在规划、建设时" "" "明确并落实电动自行车相对集中充电设施的配置要求"
theorem rule_4f342117b5fa_4 (f : Key → Fact) :
    evaluate check_4f342117b5fa_4 f = .opposed ↔ Opposed check_4f342117b5fa_4 f :=
  opposed_iff _ _
example : probes check_4f342117b5fa_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第十五条（节选）　公共管理机构认定失信行为时，应当同时告知信用主体有申请异议和信用修复的权利以及申请的途径。
阶段义务
-/
def check_ad1ef6f1b9bd_15 : Clause := .duty "公共管理机构认定失信行为时" "" "同时告知信用主体有申请异议和信用修复的权利以及申请的途径"
theorem rule_ad1ef6f1b9bd_15 (f : Key → Fact) :
    evaluate check_ad1ef6f1b9bd_15 f = .opposed ↔ Opposed check_ad1ef6f1b9bd_15 f :=
  opposed_iff _ _
example : probes check_ad1ef6f1b9bd_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十七条（节选）　信用服务机构提供信用服务时，不得强迫或者变相强迫信用主体接受关联业务。
阶段禁止
-/
def check_ad1ef6f1b9bd_37 : Clause := .ban "信用服务机构提供信用服务时" "" "强迫或者变相强迫信用主体接受关联业务"
theorem rule_ad1ef6f1b9bd_37 (f : Key → Fact) :
    evaluate check_ad1ef6f1b9bd_37 f = .opposed ↔ Opposed check_ad1ef6f1b9bd_37 f :=
  opposed_iff _ _
example : probes check_ad1ef6f1b9bd_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十二条（节选）　精神障碍者病情控制后，应当及时解除有关措施。
阶段义务
-/
def check_37398e1d1bef_32 : Clause := .duty "精神障碍者病情控制后" "" "及时解除有关措施"
theorem rule_37398e1d1bef_32 (f : Key → Fact) :
    evaluate check_37398e1d1bef_32 f = .opposed ↔ Opposed check_37398e1d1bef_32 f :=
  opposed_iff _ _
example : probes check_37398e1d1bef_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十三条（节选）　建设行政主管部门在施工图设计文件审查备案、核发施工许可证和工程项目竣工验收备案时，应当对建设工程执行建筑节能标准情况进行监督检查。
阶段义务
-/
def check_1787aa1f89ec_23 : Clause := .duty "建设行政主管部门在施工图设计文件审查备案、核发施工许可证和工程项目竣工验收备案时" "" "对建设工程执行建筑节能标准情况进行监督检查"
theorem rule_1787aa1f89ec_23 (f : Key → Fact) :
    evaluate check_1787aa1f89ec_23 f = .opposed ↔ Opposed check_1787aa1f89ec_23 f :=
  opposed_iff _ _
example : probes check_1787aa1f89ec_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第二十八条（节选）　有关方面接到投诉、举报后，应当及时受理、处理并将处理结果向投诉人、举报人反馈。
阶段义务
-/
def check_e4bc445c2a98_28 : Clause := .duty "有关方面接到投诉、举报后" "" "及时受理、处理并将处理结果向投诉人、举报人反馈"
theorem rule_e4bc445c2a98_28 (f : Key → Fact) :
    evaluate check_e4bc445c2a98_28 f = .opposed ↔ Opposed check_e4bc445c2a98_28 f :=
  opposed_iff _ _
example : probes check_e4bc445c2a98_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十二条（节选）　开发建设单位从事城市房地产开发建设时，应当对开发区域采取必要的防洪排涝措施。
阶段义务
-/
def check_80df588a594a_12 : Clause := .duty "开发建设单位从事城市房地产开发建设时" "" "对开发区域采取必要的防洪排涝措施"
theorem rule_80df588a594a_12 (f : Key → Fact) :
    evaluate check_80df588a594a_12 f = .opposed ↔ Opposed check_80df588a594a_12 f :=
  opposed_iff _ _
example : probes check_80df588a594a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十一条（节选）　急救人员到达现场后，应当按照院前医疗急救服务规范立即对患者进行救治。
阶段义务
-/
def check_459dbc8a5f25_21 : Clause := .duty "急救人员到达现场后" "" "按照院前医疗急救服务规范立即对患者进行救治"
theorem rule_459dbc8a5f25_21 (f : Key → Fact) :
    evaluate check_459dbc8a5f25_21 f = .opposed ↔ Opposed check_459dbc8a5f25_21 f :=
  opposed_iff _ _
example : probes check_459dbc8a5f25_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第四十条（节选）　使用期限届满后，不得上道路行驶。
阶段禁止
-/
def check_019cb12078a6_40 : Clause := .ban "使用期限届满后" "" "上道路行驶"
theorem rule_019cb12078a6_40 (f : Key → Fact) :
    evaluate check_019cb12078a6_40 f = .opposed ↔ Opposed check_019cb12078a6_40 f :=
  opposed_iff _ _
example : probes check_019cb12078a6_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第十一条（节选）　项目保护单位或者代表性传承人资格被取消后，市和区县（市）人民政府应当依照有关规定重新认定该项目的项目保护单位或者代表性传承人。
阶段义务
-/
def check_518174251823_11 : Clause := .duty "项目保护单位或者代表性传承人资格被取消后" "市和区县（市）人民政府" "依照有关规定重新认定该项目的项目保护单位或者代表性传承人"
theorem rule_518174251823_11 (f : Key → Fact) :
    evaluate check_518174251823_11 f = .opposed ↔ Opposed check_518174251823_11 f :=
  opposed_iff _ _
example : probes check_518174251823_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
