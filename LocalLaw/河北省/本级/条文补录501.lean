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

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第十六条（节选）　有关部门和研究开发机构、高等院校、中等职业学校进行专业技术职称评聘时，应当将专利发明人、设计人的相关专利作为综合评价的重要内容。
阶段义务
-/
def check_d0d27f7af7c3_16 : Clause := .duty "有关部门和研究开发机构、高等院校、中等职业学校进行专业技术职称评聘时" "" "将专利发明人、设计人的相关专利作为综合评价的重要内容"
theorem rule_d0d27f7af7c3_16 (f : Key → Fact) :
    evaluate check_d0d27f7af7c3_16 f = .opposed ↔ Opposed check_d0d27f7af7c3_16 f :=
  opposed_iff _ _
example : probes check_d0d27f7af7c3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第十一条（节选）　提交建议、批评和意见时，应当同时提交与纸质件内容一致的电子文档。
阶段义务
-/
def check_4a7ff8c618e2_11 : Clause := .duty "提交建议、批评和意见时" "" "同时提交与纸质件内容一致的电子文档"
theorem rule_4a7ff8c618e2_11 (f : Key → Fact) :
    evaluate check_4a7ff8c618e2_11 f = .opposed ↔ Opposed check_4a7ff8c618e2_11 f :=
  opposed_iff _ _
example : probes check_4a7ff8c618e2_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十一条（节选）　专题询问时，司法机关有关负责人应当到场回答询问。
阶段义务
-/
def check_65abac0ec069_11 : Clause := .duty "专题询问时" "司法机关有关负责人" "到场回答询问"
theorem rule_65abac0ec069_11 (f : Key → Fact) :
    evaluate check_65abac0ec069_11 f = .opposed ↔ Opposed check_65abac0ec069_11 f :=
  opposed_iff _ _
example : probes check_65abac0ec069_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十五条（节选）　常务委员会组成人员半数以上对有关报告不满意时，报告机关应当重新报告。
阶段义务
-/
def check_f3694bfb8133_35 : Clause := .duty "常务委员会组成人员半数以上对有关报告不满意时" "报告机关" "重新报告"
theorem rule_f3694bfb8133_35 (f : Key → Fact) :
    evaluate check_f3694bfb8133_35 f = .opposed ↔ Opposed check_f3694bfb8133_35 f :=
  opposed_iff _ _
example : probes check_f3694bfb8133_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第二十条（节选）　单位或者个人发现人民防空工程可能危及地面建筑、交通安全等问题时，应当立即向当地人民防空主管部门报告。
阶段义务
-/
def check_a0f76a8a81c4_20 : Clause := .duty "单位或者个人发现人民防空工程可能危及地面建筑、交通安全等问题时" "" "立即向当地人民防空主管部门报告"
theorem rule_a0f76a8a81c4_20 (f : Key → Fact) :
    evaluate check_a0f76a8a81c4_20 f = .opposed ↔ Opposed check_a0f76a8a81c4_20 f :=
  opposed_iff _ _
example : probes check_a0f76a8a81c4_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第二十四条（节选）　接到举报后，应当及时调查处理。
阶段义务
-/
def check_5c978e7381f0_24 : Clause := .duty "接到举报后" "" "及时调查处理"
theorem rule_5c978e7381f0_24 (f : Key → Fact) :
    evaluate check_5c978e7381f0_24 f = .opposed ↔ Opposed check_5c978e7381f0_24 f :=
  opposed_iff _ _
example : probes check_5c978e7381f0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第五条（节选）　企业在作出涉及职工切身利益的决策和经营管理的重大决策时，应当依法保障职工的知情权、参与权、表达权、监督权。
阶段义务
-/
def check_0137303619b7_5 : Clause := .duty "企业在作出涉及职工切身利益的决策和经营管理的重大决策时" "" "依法保障职工的知情权、参与权、表达权、监督权"
theorem rule_0137303619b7_5 (f : Key → Fact) :
    evaluate check_0137303619b7_5 f = .opposed ↔ Opposed check_0137303619b7_5 f :=
  opposed_iff _ _
example : probes check_0137303619b7_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十九条（节选）　公司制企业董事会研究、决定涉及职工切身利益的事项时，应当听取和尊重职工董事反映的职工代表大会的意见。
阶段义务
-/
def check_0137303619b7_19 : Clause := .duty "公司制企业董事会研究、决定涉及职工切身利益的事项时" "" "听取和尊重职工董事反映的职工代表大会的意见"
theorem rule_0137303619b7_19 (f : Key → Fact) :
    evaluate check_0137303619b7_19 f = .opposed ↔ Opposed check_0137303619b7_19 f :=
  opposed_iff _ _
example : probes check_0137303619b7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第二十七条（节选）　职工代表出现缺额时，原选举单位应当及时补选。
阶段义务
-/
def check_0137303619b7_27 : Clause := .duty "职工代表出现缺额时" "原选举单位" "及时补选"
theorem rule_0137303619b7_27 (f : Key → Fact) :
    evaluate check_0137303619b7_27 f = .opposed ↔ Opposed check_0137303619b7_27 f :=
  opposed_iff _ _
example : probes check_0137303619b7_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第四十三条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织在制定涉及经营主体经济活动的规定时，应当进行公平竞争审查。
阶段义务
-/
def check_3fa898fd068d_43 : Clause := .duty "行政机关和法律、法规授权的具有管理公共事务职能的组织在制定涉及经营主体经济活动的规定时" "" "进行公平竞争审查"
theorem rule_3fa898fd068d_43 (f : Key → Fact) :
    evaluate check_3fa898fd068d_43 f = .opposed ↔ Opposed check_3fa898fd068d_43 f :=
  opposed_iff _ _
example : probes check_3fa898fd068d_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第十三条（节选）　县级以上人民政府土地行政主管部门在土地出让或者划拨时，应当将建设用地规划条件确定的绿色建筑等级要求纳入国有土地使用权出让合同或者国有土地划拨决定书。
阶段义务
-/
def check_a3771ea957b4_13 : Clause := .duty "县级以上人民政府土地行政主管部门在土地出让或者划拨时" "" "将建设用地规划条件确定的绿色建筑等级要求纳入国有土地使用权出让合同或者国有土地划拨决定书"
theorem rule_a3771ea957b4_13 (f : Key → Fact) :
    evaluate check_a3771ea957b4_13 f = .opposed ↔ Opposed check_a3771ea957b4_13 f :=
  opposed_iff _ _
example : probes check_a3771ea957b4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第十七条（节选）　建设单位组织设计、施工、监理等单位进行工程竣工验收时，应当对绿色建筑等级要求进行查验。
阶段义务
-/
def check_a3771ea957b4_17 : Clause := .duty "建设单位组织设计、施工、监理等单位进行工程竣工验收时" "" "对绿色建筑等级要求进行查验"
theorem rule_a3771ea957b4_17 (f : Key → Fact) :
    evaluate check_a3771ea957b4_17 f = .opposed ↔ Opposed check_a3771ea957b4_17 f :=
  opposed_iff _ _
example : probes check_a3771ea957b4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第三十四条（节选）　县级以上人民政府在安排支持经济社会发展相关资金时，应当优先考虑农业、制造业、服务业等数字化、网络化、智能化推广应用项目。
阶段义务
-/
def check_c9b994ca9f88_34 : Clause := .duty "县级以上人民政府在安排支持经济社会发展相关资金时" "" "优先考虑农业、制造业、服务业等数字化、网络化、智能化推广应用项目"
theorem rule_c9b994ca9f88_34 (f : Key → Fact) :
    evaluate check_c9b994ca9f88_34 f = .opposed ↔ Opposed check_c9b994ca9f88_34 f :=
  opposed_iff _ _
example : probes check_c9b994ca9f88_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第六十三条（节选）　接到投诉举报后，应当及时核实、处理。
阶段义务
-/
def check_12d8829bab6e_63 : Clause := .duty "接到投诉举报后" "" "及时核实、处理"
theorem rule_12d8829bab6e_63 (f : Key → Fact) :
    evaluate check_12d8829bab6e_63 f = .opposed ↔ Opposed check_12d8829bab6e_63 f :=
  opposed_iff _ _
example : probes check_12d8829bab6e_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十九条（节选）　拖拉机、联合收割机上道路行驶时，驾驶人员应当遵守道路交通安全法律、行政法规的规定。
阶段义务
-/
def check_f7dd40b06231_39 : Clause := .duty "拖拉机、联合收割机上道路行驶时" "驾驶人员" "遵守道路交通安全法律、行政法规的规定"
theorem rule_f7dd40b06231_39 (f : Key → Fact) :
    evaluate check_f7dd40b06231_39 f = .opposed ↔ Opposed check_f7dd40b06231_39 f :=
  opposed_iff _ _
example : probes check_f7dd40b06231_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第三十条（节选）　医调委收到医疗纠纷调解申请后，应当立即予以审查。
阶段义务
-/
def check_fe38963de0b1_30 : Clause := .duty "医调委收到医疗纠纷调解申请后" "" "立即予以审查"
theorem rule_fe38963de0b1_30 (f : Key → Fact) :
    evaluate check_fe38963de0b1_30 f = .opposed ↔ Opposed check_fe38963de0b1_30 f :=
  opposed_iff _ _
example : probes check_fe38963de0b1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第二十六条（节选）　医疗机构及其医务人员在接诊遭受或者疑似遭受家庭暴力的受害人时，应当做好其主诉、伤情和诊疗过程的记录。
阶段义务
-/
def check_5afa12e380ba_26 : Clause := .duty "医疗机构及其医务人员在接诊遭受或者疑似遭受家庭暴力的受害人时" "" "做好其主诉、伤情和诊疗过程的记录"
theorem rule_5afa12e380ba_26 (f : Key → Fact) :
    evaluate check_5afa12e380ba_26 f = .opposed ↔ Opposed check_5afa12e380ba_26 f :=
  opposed_iff _ _
example : probes check_5afa12e380ba_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十八条（节选）　设区的市人民代表大会常务委员会对市人民政府制定的规章审查完毕后，应当将审查情况书面报送省人民代表大会常务委员会。
阶段义务
-/
def check_947ea75fd192_28 : Clause := .duty "设区的市人民代表大会常务委员会对市人民政府制定的规章审查完毕后" "" "将审查情况书面报送省人民代表大会常务委员会"
theorem rule_947ea75fd192_28 (f : Key → Fact) :
    evaluate check_947ea75fd192_28 f = .opposed ↔ Opposed check_947ea75fd192_28 f :=
  opposed_iff _ _
example : probes check_947ea75fd192_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第二十八条（节选）　县级以上人民政府及其有关部门完成治理后，应当向上一级人民政府提出验收申请。
阶段义务
-/
def check_205d0eab00a0_28 : Clause := .duty "县级以上人民政府及其有关部门完成治理后" "" "向上一级人民政府提出验收申请"
theorem rule_205d0eab00a0_28 (f : Key → Fact) :
    evaluate check_205d0eab00a0_28 f = .opposed ↔ Opposed check_205d0eab00a0_28 f :=
  opposed_iff _ _
example : probes check_205d0eab00a0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门在对国土保护和治理工作进行监督检查时，被监督检查的企业事业单位和其他生产经营者应当如实提供有关情况和材料。
阶段义务
-/
def check_205d0eab00a0_47 : Clause := .duty "县级以上人民政府及其有关部门在对国土保护和治理工作进行监督检查时" "被监督检查的企业事业单位和其他生产经营者" "如实提供有关情况和材料"
theorem rule_205d0eab00a0_47 (f : Key → Fact) :
    evaluate check_205d0eab00a0_47 f = .opposed ↔ Opposed check_205d0eab00a0_47 f :=
  opposed_iff _ _
example : probes check_205d0eab00a0_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第六条（节选）　在省人大常委会举行会议时，应当邀请设区的市人大常委会、地区人大工作委员会和２至５名县级人大常委会的负责人列席会议。
阶段义务
-/
def check_595d2e57a812_6 : Clause := .duty "在省人大常委会举行会议时" "" "邀请设区的市人大常委会、地区人大工作委员会和２至５名县级人大常委会的负责人列席会议"
theorem rule_595d2e57a812_6 (f : Key → Fact) :
    evaluate check_595d2e57a812_6 f = .opposed ↔ Opposed check_595d2e57a812_6 f :=
  opposed_iff _ _
example : probes check_595d2e57a812_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十九条（节选）　省人大常委会各工作部门在起草地方性法规和决议、决定草案时，应当征求有关方面省人大代表的意见。
阶段义务
-/
def check_595d2e57a812_19 : Clause := .duty "省人大常委会各工作部门在起草地方性法规和决议、决定草案时" "" "征求有关方面省人大代表的意见"
theorem rule_595d2e57a812_19 (f : Key → Fact) :
    evaluate check_595d2e57a812_19 f = .opposed ↔ Opposed check_595d2e57a812_19 f :=
  opposed_iff _ _
example : probes check_595d2e57a812_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十五条（节选）　土壤污染重点监管单位生产经营用地的用途变更或者在其土地使用权收回、转让前，应当由土地使用权人按照规定进行土壤污染状况调查。
阶段义务
-/
def check_81c1a6dd6b79_55 : Clause := .duty "土壤污染重点监管单位生产经营用地的用途变更或者在其土地使用权收回、转让前" "" "由土地使用权人按照规定进行土壤污染状况调查"
theorem rule_81c1a6dd6b79_55 (f : Key → Fact) :
    evaluate check_81c1a6dd6b79_55 f = .opposed ↔ Opposed check_81c1a6dd6b79_55 f :=
  opposed_iff _ _
example : probes check_81c1a6dd6b79_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十八条（节选）　设区的市、自治县的人民代表大会常务委员会制定立法计划时，应当征求省人民代表大会常务委员会有关工作机构的意见。
阶段义务
-/
def check_acb76ce5812d_18 : Clause := .duty "设区的市、自治县的人民代表大会常务委员会制定立法计划时" "" "征求省人民代表大会常务委员会有关工作机构的意见"
theorem rule_acb76ce5812d_18 (f : Key → Fact) :
    evaluate check_acb76ce5812d_18 f = .opposed ↔ Opposed check_acb76ce5812d_18 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第三十八条（节选）　法规案经过常务委员会第一次审议后，常务委员会有关工作机构应当向法制委员会或者法制工作委员会提出法规草案修改建议文本。
阶段义务
-/
def check_acb76ce5812d_38 : Clause := .duty "法规案经过常务委员会第一次审议后" "常务委员会有关工作机构" "向法制委员会或者法制工作委员会提出法规草案修改建议文本"
theorem rule_acb76ce5812d_38 (f : Key → Fact) :
    evaluate check_acb76ce5812d_38 f = .opposed ↔ Opposed check_acb76ce5812d_38 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_acb76ce5812d_45 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_acb76ce5812d_45 (f : Key → Fact) :
    evaluate check_acb76ce5812d_45 f = .opposed ↔ Opposed check_acb76ce5812d_45 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十六条（节选）　报请批准地方性法规、自治条例和单行条例时，应当提交书面报告、文本、说明、立法依据和其他必要的资料。
阶段义务
-/
def check_acb76ce5812d_56 : Clause := .duty "报请批准地方性法规、自治条例和单行条例时" "" "提交书面报告、文本、说明、立法依据和其他必要的资料"
theorem rule_acb76ce5812d_56 (f : Key → Fact) :
    evaluate check_acb76ce5812d_56 f = .opposed ↔ Opposed check_acb76ce5812d_56 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十八条（节选）　地方性法规、自治条例和单行条例的部分条文被修改后，应当公布新的文本。
阶段义务
-/
def check_acb76ce5812d_78 : Clause := .duty "地方性法规、自治条例和单行条例的部分条文被修改后" "" "公布新的文本"
theorem rule_acb76ce5812d_78 (f : Key → Fact) :
    evaluate check_acb76ce5812d_78 f = .opposed ↔ Opposed check_acb76ce5812d_78 f :=
  opposed_iff _ _
example : probes check_acb76ce5812d_78 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十三条（节选）　利用已勘探凿成的废弃油井开采地热时，采矿权申请人应当办理地热资源采矿权登记手续。
阶段义务
-/
def check_a3371e1abf57_13 : Clause := .duty "利用已勘探凿成的废弃油井开采地热时" "采矿权申请人" "办理地热资源采矿权登记手续"
theorem rule_a3371e1abf57_13 (f : Key → Fact) :
    evaluate check_a3371e1abf57_13 f = .opposed ↔ Opposed check_a3371e1abf57_13 f :=
  opposed_iff _ _
example : probes check_a3371e1abf57_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第五条（节选）　在地质勘查中发现有文物、文化古迹或者具有重大科学文化价值的地质遗迹、地貌景观时，应当采取保护措施并及时报告有关部门。
阶段义务
-/
def check_edd9a7f1d50c_5 : Clause := .duty "在地质勘查中发现有文物、文化古迹或者具有重大科学文化价值的地质遗迹、地貌景观时" "" "采取保护措施并及时报告有关部门"
theorem rule_edd9a7f1d50c_5 (f : Key → Fact) :
    evaluate check_edd9a7f1d50c_5 f = .opposed ↔ Opposed check_edd9a7f1d50c_5 f :=
  opposed_iff _ _
example : probes check_edd9a7f1d50c_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第十条（节选）　地震安全性评价单位对建设工程进行地震安全性评价后，应当编制该建设工程的地震安全性评价报告。
阶段义务
-/
def check_55fbc00c655a_10 : Clause := .duty "地震安全性评价单位对建设工程进行地震安全性评价后" "" "编制该建设工程的地震安全性评价报告"
theorem rule_55fbc00c655a_10 (f : Key → Fact) :
    evaluate check_55fbc00c655a_10 f = .opposed ↔ Opposed check_55fbc00c655a_10 f :=
  opposed_iff _ _
example : probes check_55fbc00c655a_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十五条（节选）　镇、乡人民政府组织编制的镇总体规划、乡规划在报送城市或者县人民政府审批前，应当先经镇、乡人民代表大会审议。
阶段义务
-/
def check_0713ee63705a_15 : Clause := .duty "镇、乡人民政府组织编制的镇总体规划、乡规划在报送城市或者县人民政府审批前" "" "先经镇、乡人民代表大会审议"
theorem rule_0713ee63705a_15 (f : Key → Fact) :
    evaluate check_0713ee63705a_15 f = .opposed ↔ Opposed check_0713ee63705a_15 f :=
  opposed_iff _ _
example : probes check_0713ee63705a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十五条（节选）　编制地质灾害易发区的城乡规划时，应当组织进行地质灾害危险性评估。
阶段义务
-/
def check_0713ee63705a_25 : Clause := .duty "编制地质灾害易发区的城乡规划时" "" "组织进行地质灾害危险性评估"
theorem rule_0713ee63705a_25 (f : Key → Fact) :
    evaluate check_0713ee63705a_25 f = .opposed ↔ Opposed check_0713ee63705a_25 f :=
  opposed_iff _ _
example : probes check_0713ee63705a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第十一条（节选）　基本农田保护区划定后，县级以上人民政府应当与下一级人民政府签订基本农田保护责任书。
阶段义务
-/
def check_701435618c7e_11 : Clause := .duty "基本农田保护区划定后" "县级以上人民政府" "与下一级人民政府签订基本农田保护责任书"
theorem rule_701435618c7e_11 (f : Key → Fact) :
    evaluate check_701435618c7e_11 f = .opposed ↔ Opposed check_701435618c7e_11 f :=
  opposed_iff _ _
example : probes check_701435618c7e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十九条（节选）　装卸易产生扬尘的物料时，应当采取密闭或者喷淋等抑尘措施。
阶段义务
-/
def check_72943cdb3206_39 : Clause := .duty "装卸易产生扬尘的物料时" "" "采取密闭或者喷淋等抑尘措施"
theorem rule_72943cdb3206_39 (f : Key → Fact) :
    evaluate check_72943cdb3206_39 f = .opposed ↔ Opposed check_72943cdb3206_39 f :=
  opposed_iff _ _
example : probes check_72943cdb3206_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第五十七条（节选）　预警信息发布后，设区的市人民政府及其有关部门应当通过电视、广播、网络、短信等告知公众采取健康防护措施。
阶段义务
-/
def check_72943cdb3206_57 : Clause := .duty "预警信息发布后" "设区的市人民政府及其有关部门" "通过电视、广播、网络、短信等告知公众采取健康防护措施"
theorem rule_72943cdb3206_57 (f : Key → Fact) :
    evaluate check_72943cdb3206_57 f = .opposed ↔ Opposed check_72943cdb3206_57 f :=
  opposed_iff _ _
example : probes check_72943cdb3206_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十七条（节选）　出现可能影响学校安全的自然灾害、事故灾难、公共卫生事件和社会安全事件风险时，县级以上人民政府应当立即采取学校停课、暂避、疏散、管控等应对措施。
阶段义务
-/
def check_e731cc5329d4_57 : Clause := .duty "出现可能影响学校安全的自然灾害、事故灾难、公共卫生事件和社会安全事件风险时" "县级以上人民政府" "立即采取学校停课、暂避、疏散、管控等应对措施"
theorem rule_e731cc5329d4_57 (f : Key → Fact) :
    evaluate check_e731cc5329d4_57 f = .opposed ↔ Opposed check_e731cc5329d4_57 f :=
  opposed_iff _ _
example : probes check_e731cc5329d4_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第七十七条（节选）　生产经营单位发生生产安全事故后，事故现场的有关人员应当立即如实报告本单位负责人。
阶段义务
-/
def check_16c5d607e5bb_77 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场的有关人员" "立即如实报告本单位负责人"
theorem rule_16c5d607e5bb_77 (f : Key → Fact) :
    evaluate check_16c5d607e5bb_77 f = .opposed ↔ Opposed check_16c5d607e5bb_77 f :=
  opposed_iff _ _
example : probes check_16c5d607e5bb_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十一条（节选）　宗教活动场所建设完工后，应当向所在地的县级人民政府宗教事务部门申请登记。
阶段义务
-/
def check_111af4b3a8ea_21 : Clause := .duty "宗教活动场所建设完工后" "" "向所在地的县级人民政府宗教事务部门申请登记"
theorem rule_111af4b3a8ea_21 (f : Key → Fact) :
    evaluate check_111af4b3a8ea_21 f = .opposed ↔ Opposed check_111af4b3a8ea_21 f :=
  opposed_iff _ _
example : probes check_111af4b3a8ea_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十六条（节选）　清算期间，不得开展清算以外的活动。
阶段禁止
-/
def check_111af4b3a8ea_56 : Clause := .ban "清算期间" "" "开展清算以外的活动"
theorem rule_111af4b3a8ea_56 (f : Key → Fact) :
    evaluate check_111af4b3a8ea_56 f = .opposed ↔ Opposed check_111af4b3a8ea_56 f :=
  opposed_iff _ _
example : probes check_111af4b3a8ea_56 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十一条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_ba99343dfed8_41 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_ba99343dfed8_41 (f : Key → Fact) :
    evaluate check_ba99343dfed8_41 f = .opposed ↔ Opposed check_ba99343dfed8_41 f :=
  opposed_iff _ _
example : probes check_ba99343dfed8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十七条（节选）　各级人民代表大会代表迁出、调离本行政区域或者居住地、工作单位、联系方式等信息发生变化时，代表应当告知本级和原选举单位的人民代表大会常务委员会代表工作机构或者乡镇的人民代表大会主席团。
阶段义务
-/
def check_ba99343dfed8_47 : Clause := .duty "各级人民代表大会代表迁出、调离本行政区域或者居住地、工作单位、联系方式等信息发生变化时" "代表" "告知本级和原选举单位的人民代表大会常务委员会代表工作机构或者乡镇的人民代表大会主席团"
theorem rule_ba99343dfed8_47 (f : Key → Fact) :
    evaluate check_ba99343dfed8_47 f = .opposed ↔ Opposed check_ba99343dfed8_47 f :=
  opposed_iff _ _
example : probes check_ba99343dfed8_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十八条（节选）　常务委员会审议决算草案时，应当听取本级人民代表大会财政经济委员会或者常务委员会相关工作机构的审查报告。
阶段义务
-/
def check_8d5e0ad5b425_18 : Clause := .duty "常务委员会审议决算草案时" "" "听取本级人民代表大会财政经济委员会或者常务委员会相关工作机构的审查报告"
theorem rule_8d5e0ad5b425_18 (f : Key → Fact) :
    evaluate check_8d5e0ad5b425_18 f = .opposed ↔ Opposed check_8d5e0ad5b425_18 f :=
  opposed_iff _ _
example : probes check_8d5e0ad5b425_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第二十七条（节选）　常务委员会审议国民经济和社会发展计划、五年规划调整方案的议案时，应当听取人民代表大会财政经济委员会或者常务委员会相关工作机构的审查报告。
阶段义务
-/
def check_8d5e0ad5b425_27 : Clause := .duty "常务委员会审议国民经济和社会发展计划、五年规划调整方案的议案时" "" "听取人民代表大会财政经济委员会或者常务委员会相关工作机构的审查报告"
theorem rule_8d5e0ad5b425_27 (f : Key → Fact) :
    evaluate check_8d5e0ad5b425_27 f = .opposed ↔ Opposed check_8d5e0ad5b425_27 f :=
  opposed_iff _ _
example : probes check_8d5e0ad5b425_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第二十九条（节选）　常务委员会审议预算调整方案的议案时，应当听取人民代表大会财政经济委员会或者常务委员会相关工作机构的审查报告。
阶段义务
-/
def check_8d5e0ad5b425_29 : Clause := .duty "常务委员会审议预算调整方案的议案时" "" "听取人民代表大会财政经济委员会或者常务委员会相关工作机构的审查报告"
theorem rule_8d5e0ad5b425_29 (f : Key → Fact) :
    evaluate check_8d5e0ad5b425_29 f = .opposed ↔ Opposed check_8d5e0ad5b425_29 f :=
  opposed_iff _ _
example : probes check_8d5e0ad5b425_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二十条（节选）　在新建居民居住区或者进行老居住区改造时，必须把居民委员会的办公用房纳入居住区规划。
阶段义务
-/
def check_a2f8cfbacd3c_20 : Clause := .duty "在新建居民居住区或者进行老居住区改造时" "" "把居民委员会的办公用房纳入居住区规划"
theorem rule_a2f8cfbacd3c_20 (f : Key → Fact) :
    evaluate check_a2f8cfbacd3c_20 f = .opposed ↔ Opposed check_a2f8cfbacd3c_20 f :=
  opposed_iff _ _
example : probes check_a2f8cfbacd3c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十九条（节选）　国家机关研究起草或者修改有关劳动报酬、休息休假、劳动安全卫生、职业技能培训、社会保险福利、劳动争议处理等涉及职工切身利益的法规、规章以及重大政策、措施时，应当听取工会意见。
阶段义务
-/
def check_a3679e52960b_29 : Clause := .duty "国家机关研究起草或者修改有关劳动报酬、休息休假、劳动安全卫生、职业技能培训、社会保险福利、劳动争议处理等涉及职工切身利益的法规、规章以及重大政策、措施时" "" "听取工会意见"
theorem rule_a3679e52960b_29 (f : Key → Fact) :
    evaluate check_a3679e52960b_29 f = .opposed ↔ Opposed check_a3679e52960b_29 f :=
  opposed_iff _ _
example : probes check_a3679e52960b_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十四条（节选）　有关部门和单位在聘用专业技术人员时，应当优先选聘归侨、侨眷中的专业技术人员。
阶段义务
-/
def check_5f2a07c0d2c5_14 : Clause := .duty "有关部门和单位在聘用专业技术人员时" "" "优先选聘归侨、侨眷中的专业技术人员"
theorem rule_5f2a07c0d2c5_14 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_14 f = .opposed ↔ Opposed check_5f2a07c0d2c5_14 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十七条（节选）　未经县级以上人民政府批准，任何单位和个人不得挖掘或者迁移。
批准或同意等前提
-/
def check_5f2a07c0d2c5_17 : Clause := .ban "未经县级以上人民政府批准" "任何单位和个人" "挖掘或者迁移"
theorem rule_5f2a07c0d2c5_17 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_17 f = .opposed ↔ Opposed check_5f2a07c0d2c5_17 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十八条（节选）　获准离境后，应当允许其保留公职或者学籍一年。
阶段义务
-/
def check_5f2a07c0d2c5_18 : Clause := .duty "获准离境后" "" "允许其保留公职或者学籍一年"
theorem rule_5f2a07c0d2c5_18 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_18 f = .opposed ↔ Opposed check_5f2a07c0d2c5_18 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十九条（节选）　归侨、侨眷因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境时，公安机关应当根据申请人提供的有效证明及时办理。
阶段义务
-/
def check_5f2a07c0d2c5_19 : Clause := .duty "归侨、侨眷因境外直系亲属病危、死亡或者限期处理境外财产等特殊情况急需出境时" "公安机关" "根据申请人提供的有效证明及时办理"
theorem rule_5f2a07c0d2c5_19 (f : Key → Fact) :
    evaluate check_5f2a07c0d2c5_19 f = .opposed ↔ Opposed check_5f2a07c0d2c5_19 f :=
  opposed_iff _ _
example : probes check_5f2a07c0d2c5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第八条（节选）　项目批准后，项目审批部门应当及时向有关行政监督部门通报所批准的招标方案等情况。
阶段义务
-/
def check_8362e02d1fea_8 : Clause := .duty "项目批准后" "项目审批部门" "及时向有关行政监督部门通报所批准的招标方案等情况"
theorem rule_8362e02d1fea_8 (f : Key → Fact) :
    evaluate check_8362e02d1fea_8 f = .opposed ↔ Opposed check_8362e02d1fea_8 f :=
  opposed_iff _ _
example : probes check_8362e02d1fea_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第七条（节选）　学校在组织未成年学生参加勤工俭学、社会实践活动时，应当做好安全保护工作。
阶段义务
-/
def check_49adac10ca29_7 : Clause := .duty "学校在组织未成年学生参加勤工俭学、社会实践活动时" "" "做好安全保护工作"
theorem rule_49adac10ca29_7 (f : Key → Fact) :
    evaluate check_49adac10ca29_7 f = .opposed ↔ Opposed check_49adac10ca29_7 f :=
  opposed_iff _ _
example : probes check_49adac10ca29_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十八条（节选）　人民法院审理未成年人的父母或者其他监护人离婚、收养、财产继承案件时，应当保障和维护未成年人的财产权、继承权、受抚养权、受教育权和探视权、受探视权。
阶段义务
-/
def check_49adac10ca29_18 : Clause := .duty "人民法院审理未成年人的父母或者其他监护人离婚、收养、财产继承案件时" "" "保障和维护未成年人的财产权、继承权、受抚养权、受教育权和探视权、受探视权"
theorem rule_49adac10ca29_18 (f : Key → Fact) :
    evaluate check_49adac10ca29_18 f = .opposed ↔ Opposed check_49adac10ca29_18 f :=
  opposed_iff _ _
example : probes check_49adac10ca29_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第十五条（节选）　有十分之一以上的村民或者三分之一以上的村民代表提出书面提议时，应当召集村民会议。
阶段义务
-/
def check_63a381afcc3f_15 : Clause := .duty "有十分之一以上的村民或者三分之一以上的村民代表提出书面提议时" "" "召集村民会议"
theorem rule_63a381afcc3f_15 (f : Key → Fact) :
    evaluate check_63a381afcc3f_15 f = .opposed ↔ Opposed check_63a381afcc3f_15 f :=
  opposed_iff _ _
example : probes check_63a381afcc3f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第四十五条（节选）　用人单位在改制、重组、破产过程中，应当保障残疾职工的合法权益。
阶段义务
-/
def check_cfdf99c13294_45 : Clause := .duty "用人单位在改制、重组、破产过程中" "" "保障残疾职工的合法权益"
theorem rule_cfdf99c13294_45 (f : Key → Fact) :
    evaluate check_cfdf99c13294_45 f = .opposed ↔ Opposed check_cfdf99c13294_45 f :=
  opposed_iff _ _
example : probes check_cfdf99c13294_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第七条（节选）　未经依法批准，任何组织或者个人不得迁移气象台站。
批准或同意等前提
-/
def check_39d6bb55eb58_7 : Clause := .ban "未经依法批准" "任何组织或者个人" "迁移气象台站"
theorem rule_39d6bb55eb58_7 (f : Key → Fact) :
    evaluate check_39d6bb55eb58_7 f = .opposed ↔ Opposed check_39d6bb55eb58_7 f :=
  opposed_iff _ _
example : probes check_39d6bb55eb58_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第二十二条（节选）　具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时，必须使用符合国家气象技术标准的气象资料。
阶段义务
-/
def check_39d6bb55eb58_22 : Clause := .duty "具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时" "" "使用符合国家气象技术标准的气象资料"
theorem rule_39d6bb55eb58_22 (f : Key → Fact) :
    evaluate check_39d6bb55eb58_22 f = .opposed ↔ Opposed check_39d6bb55eb58_22 f :=
  opposed_iff _ _
example : probes check_39d6bb55eb58_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十七条（节选）　未经许可，任何单位和个人不得擅自在河道管理范围内采砂。
批准或同意等前提
-/
def check_68cbbe0d7045_27 : Clause := .ban "未经许可" "任何单位和个人" "擅自在河道管理范围内采砂"
theorem rule_68cbbe0d7045_27 (f : Key → Fact) :
    evaluate check_68cbbe0d7045_27 f = .opposed ↔ Opposed check_68cbbe0d7045_27 f :=
  opposed_iff _ _
example : probes check_68cbbe0d7045_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第二十一条（节选）　劳动行政主管部门、矿山企业主管部门和有关部门接到报告后，应当按照国家有关规定逐级上报。
阶段义务
-/
def check_c27ae4528192_21 : Clause := .duty "劳动行政主管部门、矿山企业主管部门和有关部门接到报告后" "" "按照国家有关规定逐级上报"
theorem rule_c27ae4528192_21 (f : Key → Fact) :
    evaluate check_c27ae4528192_21 f = .opposed ↔ Opposed check_c27ae4528192_21 f :=
  opposed_iff _ _
example : probes check_c27ae4528192_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十八条（节选）　机动车遇有盲人、行走不便的残疾人、孕妇、老年人或者儿童时，应当停车让行。
阶段义务
-/
def check_50416c5d08e1_28 : Clause := .duty "机动车遇有盲人、行走不便的残疾人、孕妇、老年人或者儿童时" "" "停车让行"
theorem rule_50416c5d08e1_28 (f : Key → Fact) :
    evaluate check_50416c5d08e1_28 f = .opposed ↔ Opposed check_50416c5d08e1_28 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第三十一条（节选）　机动车在积水、泥泞或者易产生扬尘的道路行驶遇有行人和车辆时，应当减速慢行。
阶段义务
-/
def check_50416c5d08e1_31 : Clause := .duty "机动车在积水、泥泞或者易产生扬尘的道路行驶遇有行人和车辆时" "" "减速慢行"
theorem rule_50416c5d08e1_31 (f : Key → Fact) :
    evaluate check_50416c5d08e1_31 f = .opposed ↔ Opposed check_50416c5d08e1_31 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第三十八条（节选）　拖拉机在道路上掉头、转弯时，驾驶人应当示意。
阶段义务
-/
def check_50416c5d08e1_38 : Clause := .duty "拖拉机在道路上掉头、转弯时" "驾驶人" "示意"
theorem rule_50416c5d08e1_38 (f : Key → Fact) :
    evaluate check_50416c5d08e1_38 f = .opposed ↔ Opposed check_50416c5d08e1_38 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四十四条（节选）　在高速公路行驶的机动车发生故障或者遇有载运物遗洒、飘散和驾驶人、乘车人突发疾病等紧急情况需要立即停车处理时，应当在右侧路肩上或者应急车道内停车。
阶段义务
-/
def check_50416c5d08e1_44 : Clause := .duty "在高速公路行驶的机动车发生故障或者遇有载运物遗洒、飘散和驾驶人、乘车人突发疾病等紧急情况需要立即停车处理时" "" "在右侧路肩上或者应急车道内停车"
theorem rule_50416c5d08e1_44 (f : Key → Fact) :
    evaluate check_50416c5d08e1_44 f = .opposed ↔ Opposed check_50416c5d08e1_44 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十三条（节选）　交通事故现场勘查后，当事人应当在公安机关交通管理部门的组织下清理现场。
阶段义务
-/
def check_50416c5d08e1_53 : Clause := .duty "交通事故现场勘查后" "当事人" "在公安机关交通管理部门的组织下清理现场"
theorem rule_50416c5d08e1_53 (f : Key → Fact) :
    evaluate check_50416c5d08e1_53 f = .opposed ↔ Opposed check_50416c5d08e1_53 f :=
  opposed_iff _ _
example : probes check_50416c5d08e1_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十三条（节选）　防御洪水方案经批准后，有关地区、部门和单位必须执行。
阶段义务
-/
def check_b1dc87ef592f_33 : Clause := .duty "防御洪水方案经批准后" "有关地区、部门和单位" "执行"
theorem rule_b1dc87ef592f_33 (f : Key → Fact) :
    evaluate check_b1dc87ef592f_33 f = .opposed ↔ Opposed check_b1dc87ef592f_33 f :=
  opposed_iff _ _
example : probes check_b1dc87ef592f_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第十八条（节选）　工会劳动法律监督委员会实施现场调查时，应当由两名以上委员同时在场。
阶段义务
-/
def check_2d720dfe8d41_18 : Clause := .duty "工会劳动法律监督委员会实施现场调查时" "" "由两名以上委员同时在场"
theorem rule_2d720dfe8d41_18 (f : Key → Fact) :
    evaluate check_2d720dfe8d41_18 f = .opposed ↔ Opposed check_2d720dfe8d41_18 f :=
  opposed_iff _ _
example : probes check_2d720dfe8d41_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第十三条（节选）　招标人对投标申请人进行资格审查时，应当审查投标申请人的资质等级、财务状况、经营业绩、信用状况和设备等情况。
阶段义务
-/
def check_71241f330ea1_13 : Clause := .duty "招标人对投标申请人进行资格审查时" "" "审查投标申请人的资质等级、财务状况、经营业绩、信用状况和设备等情况"
theorem rule_71241f330ea1_13 (f : Key → Fact) :
    evaluate check_71241f330ea1_13 f = .opposed ↔ Opposed check_71241f330ea1_13 f :=
  opposed_iff _ _
example : probes check_71241f330ea1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第三十六条（节选）　建设单位在编制工程概算时，应当确定建设工程安全作业环境及安全施工措施所需费用。
阶段义务
-/
def check_71241f330ea1_36 : Clause := .duty "建设单位在编制工程概算时" "" "确定建设工程安全作业环境及安全施工措施所需费用"
theorem rule_71241f330ea1_36 (f : Key → Fact) :
    evaluate check_71241f330ea1_36 f = .opposed ↔ Opposed check_71241f330ea1_36 f :=
  opposed_iff _ _
example : probes check_71241f330ea1_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十三条（节选）　新兵起运时，县级以上人民政府应当组织欢送。
阶段义务
-/
def check_e6db9c955604_43 : Clause := .duty "新兵起运时" "县级以上人民政府" "组织欢送"
theorem rule_e6db9c955604_43 (f : Key → Fact) :
    evaluate check_e6db9c955604_43 f = .opposed ↔ Opposed check_e6db9c955604_43 f :=
  opposed_iff _ _
example : probes check_e6db9c955604_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十三条（节选）　律师接受犯罪嫌疑人、被告人委托后，不得接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人。
阶段禁止
-/
def check_bc4e25ffa328_33 : Clause := .ban "律师接受犯罪嫌疑人、被告人委托后" "" "接受同一案件或者未同案处理但实施的犯罪存在关联的其他犯罪嫌疑人、被告人的委托担任辩护人"
theorem rule_bc4e25ffa328_33 (f : Key → Fact) :
    evaluate check_bc4e25ffa328_33 f = .opposed ↔ Opposed check_bc4e25ffa328_33 f :=
  opposed_iff _ _
example : probes check_bc4e25ffa328_33 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十七条（节选）　志愿服务组织招募志愿者时，应当公告志愿服务项目和志愿者的条件、数量、服务内容、保障和风险等信息。
阶段义务
-/
def check_7e0768fe959d_17 : Clause := .duty "志愿服务组织招募志愿者时" "" "公告志愿服务项目和志愿者的条件、数量、服务内容、保障和风险等信息"
theorem rule_7e0768fe959d_17 (f : Key → Fact) :
    evaluate check_7e0768fe959d_17 f = .opposed ↔ Opposed check_7e0768fe959d_17 f :=
  opposed_iff _ _
example : probes check_7e0768fe959d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十条（节选）　未经志愿者、志愿服务对象本人同意，志愿服务组织不得泄露志愿者、志愿服务对象的个人信息。
批准或同意等前提
-/
def check_7e0768fe959d_20 : Clause := .ban "未经志愿者、志愿服务对象本人同意" "志愿服务组织" "泄露志愿者、志愿服务对象的个人信息"
theorem rule_7e0768fe959d_20 (f : Key → Fact) :
    evaluate check_7e0768fe959d_20 f = .opposed ↔ Opposed check_7e0768fe959d_20 f :=
  opposed_iff _ _
example : probes check_7e0768fe959d_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第二十条（节选）　经认定登记的技术合同发生变更或者终止时，当事人应当向原技术合同认定登记机构办理变更登记或者注销登记手续。
阶段义务
-/
def check_e3ca36c8df5f_20 : Clause := .duty "经认定登记的技术合同发生变更或者终止时" "当事人" "向原技术合同认定登记机构办理变更登记或者注销登记手续"
theorem rule_e3ca36c8df5f_20 (f : Key → Fact) :
    evaluate check_e3ca36c8df5f_20 f = .opposed ↔ Opposed check_e3ca36c8df5f_20 f :=
  opposed_iff _ _
example : probes check_e3ca36c8df5f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第二十三条（节选）　人力资源和社会保障部门接到有关跨省市社会保障卡一卡通事项的投诉举报后，应当及时转相关省市依法办理。
阶段义务
-/
def check_e02e09e1c7c2_23 : Clause := .duty "人力资源和社会保障部门接到有关跨省市社会保障卡一卡通事项的投诉举报后" "" "及时转相关省市依法办理"
theorem rule_e02e09e1c7c2_23 (f : Key → Fact) :
    evaluate check_e02e09e1c7c2_23 f = .opposed ↔ Opposed check_e02e09e1c7c2_23 f :=
  opposed_iff _ _
example : probes check_e02e09e1c7c2_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十条（节选）　新闻记者进行采访时，应当出示记者证。
阶段义务
-/
def check_8a75f6250797_20 : Clause := .duty "新闻记者进行采访时" "" "出示记者证"
theorem rule_8a75f6250797_20 (f : Key → Fact) :
    evaluate check_8a75f6250797_20 f = .opposed ↔ Opposed check_8a75f6250797_20 f :=
  opposed_iff _ _
example : probes check_8a75f6250797_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第八条（节选）　发展改革、国土资源、住房与城乡建设、交通运输、环保等主管部门在编制相关规划时，应当考虑旅游项目、旅游公共服务设施、旅游交通线路的空间布局和建设用地要求。
阶段义务
-/
def check_a2d6edecef1c_8 : Clause := .duty "发展改革、国土资源、住房与城乡建设、交通运输、环保等主管部门在编制相关规划时" "" "考虑旅游项目、旅游公共服务设施、旅游交通线路的空间布局和建设用地要求"
theorem rule_a2d6edecef1c_8 (f : Key → Fact) :
    evaluate check_a2d6edecef1c_8 f = .opposed ↔ Opposed check_a2d6edecef1c_8 f :=
  opposed_iff _ _
example : probes check_a2d6edecef1c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十八条（节选）　如果被提名的候选人得票相等并超过规定的候选人名额时，应当对票数相等的候选人再次投票。
阶段义务
-/
def check_861609c9625e_18 : Clause := .duty "如果被提名的候选人得票相等并超过规定的候选人名额时" "" "对票数相等的候选人再次投票"
theorem rule_861609c9625e_18 (f : Key → Fact) :
    evaluate check_861609c9625e_18 f = .opposed ↔ Opposed check_861609c9625e_18 f :=
  opposed_iff _ _
example : probes check_861609c9625e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第三十七条（节选）　财会人员离任时，应当在民主理财小组的监督下办清交接手续。
阶段义务
-/
def check_59bcded3f42a_37 : Clause := .duty "财会人员离任时" "" "在民主理财小组的监督下办清交接手续"
theorem rule_59bcded3f42a_37 (f : Key → Fact) :
    evaluate check_59bcded3f42a_37 f = .opposed ↔ Opposed check_59bcded3f42a_37 f :=
  opposed_iff _ _
example : probes check_59bcded3f42a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_eba6ccc7c2d7_24 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者档案馆移交档案"
theorem rule_eba6ccc7c2d7_24 (f : Key → Fact) :
    evaluate check_eba6ccc7c2d7_24 f = .opposed ↔ Opposed check_eba6ccc7c2d7_24 f :=
  opposed_iff _ _
example : probes check_eba6ccc7c2d7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第十二条（节选）　男女双方在结婚登记时，应当持有婚前医学检查证明或者医学鉴定证明。
阶段义务
-/
def check_78aeaaba71f9_12 : Clause := .duty "男女双方在结婚登记时" "" "持有婚前医学检查证明或者医学鉴定证明"
theorem rule_78aeaaba71f9_12 (f : Key → Fact) :
    evaluate check_78aeaaba71f9_12 f = .opposed ↔ Opposed check_78aeaaba71f9_12 f :=
  opposed_iff _ _
example : probes check_78aeaaba71f9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十二条（节选）　改造完成后，应当按照民用建筑节能工程验收规范进行验收。
阶段义务
-/
def check_b8f215997880_32 : Clause := .duty "改造完成后" "" "按照民用建筑节能工程验收规范进行验收"
theorem rule_b8f215997880_32 (f : Key → Fact) :
    evaluate check_b8f215997880_32 f = .opposed ↔ Opposed check_b8f215997880_32 f :=
  opposed_iff _ _
example : probes check_b8f215997880_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十八条（节选）　未经上级气象主管机构批准，不得中止气象探测。
批准或同意等前提
-/
def check_e597296f2b7a_18 : Clause := .ban "未经上级气象主管机构批准" "" "中止气象探测"
theorem rule_e597296f2b7a_18 (f : Key → Fact) :
    evaluate check_e597296f2b7a_18 f = .opposed ↔ Opposed check_e597296f2b7a_18 f :=
  opposed_iff _ _
example : probes check_e597296f2b7a_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十九条（节选）　水利工程管理范围内的建设项目开工前，建设单位必须将立项、设计、用地等有关文件和施工安排报送水行政主管部门。
阶段义务
-/
def check_7c2b09fcee1e_19 : Clause := .duty "水利工程管理范围内的建设项目开工前" "建设单位" "将立项、设计、用地等有关文件和施工安排报送水行政主管部门"
theorem rule_7c2b09fcee1e_19 (f : Key → Fact) :
    evaluate check_7c2b09fcee1e_19 f = .opposed ↔ Opposed check_7c2b09fcee1e_19 f :=
  opposed_iff _ _
example : probes check_7c2b09fcee1e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十九条（节选）　水文机构为编制水文情报预报需要使用其他部门和单位设立的水文信息采集站点的资料时，有关部门和单位应当无偿、及时提供。
阶段义务
-/
def check_27b0267123e0_19 : Clause := .duty "水文机构为编制水文情报预报需要使用其他部门和单位设立的水文信息采集站点的资料时" "有关部门和单位" "无偿、及时提供"
theorem rule_27b0267123e0_19 (f : Key → Fact) :
    evaluate check_27b0267123e0_19 f = .opposed ↔ Opposed check_27b0267123e0_19 f :=
  opposed_iff _ _
example : probes check_27b0267123e0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十一条（节选）　未经批准，任何单位和个人不得擅自引进、释放或者丢弃外来物种。
批准或同意等前提
-/
def check_6f3c9167d9fc_41 : Clause := .ban "未经批准" "任何单位和个人" "擅自引进、释放或者丢弃外来物种"
theorem rule_6f3c9167d9fc_41 (f : Key → Fact) :
    evaluate check_6f3c9167d9fc_41 f = .opposed ↔ Opposed check_6f3c9167d9fc_41 f :=
  opposed_iff _ _
example : probes check_6f3c9167d9fc_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第三十二条（节选）　公安边防机关在实施行政处罚时，应当向被处罚人告知其依法享有的申请行政复议或者提起行政诉讼的权利。
阶段义务
-/
def check_5fe9abf6c46b_32 : Clause := .duty "公安边防机关在实施行政处罚时" "" "向被处罚人告知其依法享有的申请行政复议或者提起行政诉讼的权利"
theorem rule_5fe9abf6c46b_32 (f : Key → Fact) :
    evaluate check_5fe9abf6c46b_32 f = .opposed ↔ Opposed check_5fe9abf6c46b_32 f :=
  opposed_iff _ _
example : probes check_5fe9abf6c46b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第二十条（节选）　法律援助机构指派办理未成年人案件时，应当指派熟悉未成年人身心特点、熟悉未成年人法律业务的法律援助人员为未成年人提供法律援助服务。
阶段义务
-/
def check_78fa0e06bc4f_20 : Clause := .duty "法律援助机构指派办理未成年人案件时" "" "指派熟悉未成年人身心特点、熟悉未成年人法律业务的法律援助人员为未成年人提供法律援助服务"
theorem rule_78fa0e06bc4f_20 (f : Key → Fact) :
    evaluate check_78fa0e06bc4f_20 f = .opposed ↔ Opposed check_78fa0e06bc4f_20 f :=
  opposed_iff _ _
example : probes check_78fa0e06bc4f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第十九条（节选）　测绘人员进行测绘活动时，应当持有测绘作业证件。
阶段义务
-/
def check_cd176c1254da_19 : Clause := .duty "测绘人员进行测绘活动时" "" "持有测绘作业证件"
theorem rule_cd176c1254da_19 (f : Key → Fact) :
    evaluate check_cd176c1254da_19 f = .opposed ↔ Opposed check_cd176c1254da_19 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十七条（节选）　未经批准，任何组织和个人不得以任何方式对外提供涉密测绘成果。
批准或同意等前提
-/
def check_cd176c1254da_27 : Clause := .ban "未经批准" "任何组织和个人" "以任何方式对外提供涉密测绘成果"
theorem rule_cd176c1254da_27 (f : Key → Fact) :
    evaluate check_cd176c1254da_27 f = .opposed ↔ Opposed check_cd176c1254da_27 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第十二条（节选）　在编制、修改海洋功能区划和海域使用规划时，海洋行政主管部门应当采取听证会、座谈会等方式征求有关部门、专家和管理相对人的意见。
阶段义务
-/
def check_67c069c82dd8_12 : Clause := .duty "在编制、修改海洋功能区划和海域使用规划时" "海洋行政主管部门" "采取听证会、座谈会等方式征求有关部门、专家和管理相对人的意见"
theorem rule_67c069c82dd8_12 (f : Key → Fact) :
    evaluate check_67c069c82dd8_12 f = .opposed ↔ Opposed check_67c069c82dd8_12 f :=
  opposed_iff _ _
example : probes check_67c069c82dd8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十二条（节选）　海域使用权人在使用海域时，不得毁坏海岸防护设施、沿海防护林和贝壳堤、沙丘等自然地貌。
阶段禁止
-/
def check_67c069c82dd8_32 : Clause := .ban "海域使用权人在使用海域时" "" "毁坏海岸防护设施、沿海防护林和贝壳堤、沙丘等自然地貌"
theorem rule_67c069c82dd8_32 (f : Key → Fact) :
    evaluate check_67c069c82dd8_32 f = .opposed ↔ Opposed check_67c069c82dd8_32 f :=
  opposed_iff _ _
example : probes check_67c069c82dd8_32 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十八条（节选）　发生海洋环境污染事故或者海洋灾害时，省人民政府和沿海市、县（市）人民政府应当依照国家有关规定向社会公告。
阶段义务
-/
def check_67c069c82dd8_38 : Clause := .duty "发生海洋环境污染事故或者海洋灾害时" "省人民政府和沿海市、县（市）人民政府" "依照国家有关规定向社会公告"
theorem rule_67c069c82dd8_38 (f : Key → Fact) :
    evaluate check_67c069c82dd8_38 f = .opposed ↔ Opposed check_67c069c82dd8_38 f :=
  opposed_iff _ _
example : probes check_67c069c82dd8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十五条（节选）　餐饮业经营者承办宴庆等活动时，不得强制消费者接受其指定的服务。
阶段禁止
-/
def check_e832468b6ebf_35 : Clause := .ban "餐饮业经营者承办宴庆等活动时" "" "强制消费者接受其指定的服务"
theorem rule_e832468b6ebf_35 (f : Key → Fact) :
    evaluate check_e832468b6ebf_35 f = .opposed ↔ Opposed check_e832468b6ebf_35 f :=
  opposed_iff _ _
example : probes check_e832468b6ebf_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十三条（节选）　有关行政部门和消费者权益保护委员会在调解消费权益争议时，不得向消费者或者经营者收取或者变相收取费用。
阶段禁止
-/
def check_e832468b6ebf_53 : Clause := .ban "有关行政部门和消费者权益保护委员会在调解消费权益争议时" "" "向消费者或者经营者收取或者变相收取费用"
theorem rule_e832468b6ebf_53 (f : Key → Fact) :
    evaluate check_e832468b6ebf_53 f = .opposed ↔ Opposed check_e832468b6ebf_53 f :=
  opposed_iff _ _
example : probes check_e832468b6ebf_53 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十四条（节选）　公众聚集场所投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查。
阶段义务
-/
def check_7f6d626aee9b_34 : Clause := .duty "公众聚集场所投入使用、营业前" "建设单位或者使用单位" "依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查"
theorem rule_7f6d626aee9b_34 (f : Key → Fact) :
    evaluate check_7f6d626aee9b_34 f = .opposed ↔ Opposed check_7f6d626aee9b_34 f :=
  opposed_iff _ _
example : probes check_7f6d626aee9b_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十九条（节选）　国家综合性消防救援队、专职消防队在执行火灾扑救、应急救援任务时，交通管理指挥人员应当保证消防车、消防艇迅速通行。
阶段义务
-/
def check_7f6d626aee9b_59 : Clause := .duty "国家综合性消防救援队、专职消防队在执行火灾扑救、应急救援任务时" "交通管理指挥人员" "保证消防车、消防艇迅速通行"
theorem rule_7f6d626aee9b_59 (f : Key → Fact) :
    evaluate check_7f6d626aee9b_59 f = .opposed ↔ Opposed check_7f6d626aee9b_59 f :=
  opposed_iff _ _
example : probes check_7f6d626aee9b_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十条（节选）　未经消防救援机构批准，任何单位和个人不得进入、清理、破坏火灾现场。
批准或同意等前提
-/
def check_7f6d626aee9b_60 : Clause := .ban "未经消防救援机构批准" "任何单位和个人" "进入、清理、破坏火灾现场"
theorem rule_7f6d626aee9b_60 (f : Key → Fact) :
    evaluate check_7f6d626aee9b_60 f = .opposed ↔ Opposed check_7f6d626aee9b_60 f :=
  opposed_iff _ _
example : probes check_7f6d626aee9b_60 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第十八条（节选）　听取意见时，提出机关应当协助组织。
阶段义务
-/
def check_a2ba1dbb9968_18 : Clause := .duty "听取意见时" "提出机关" "协助组织"
theorem rule_a2ba1dbb9968_18 (f : Key → Fact) :
    evaluate check_a2ba1dbb9968_18 f = .opposed ↔ Opposed check_a2ba1dbb9968_18 f :=
  opposed_iff _ _
example : probes check_a2ba1dbb9968_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十一条（节选）　省人民政府交通运输、发展改革部门按照省人民政府的要求具体编制全省港口布局规划时，应当征求省人民政府自然资源等有关部门、海事管理机构、有关军事机关和港口所在地设区的市人民政府的意见。
阶段义务
-/
def check_eec7fa385f1c_11 : Clause := .duty "省人民政府交通运输、发展改革部门按照省人民政府的要求具体编制全省港口布局规划时" "" "征求省人民政府自然资源等有关部门、海事管理机构、有关军事机关和港口所在地设区的市人民政府的意见"
theorem rule_eec7fa385f1c_11 (f : Key → Fact) :
    evaluate check_eec7fa385f1c_11 f = .opposed ↔ Opposed check_eec7fa385f1c_11 f :=
  opposed_iff _ _
example : probes check_eec7fa385f1c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第二十五条（节选）　港口作业非道路移动机械经检测合格后，应当在非道路移动机械信息管理平台上进行信息编码登记。
阶段义务
-/
def check_abfd3a490c9c_25 : Clause := .duty "港口作业非道路移动机械经检测合格后" "" "在非道路移动机械信息管理平台上进行信息编码登记"
theorem rule_abfd3a490c9c_25 (f : Key → Fact) :
    evaluate check_abfd3a490c9c_25 f = .opposed ↔ Opposed check_abfd3a490c9c_25 f :=
  opposed_iff _ _
example : probes check_abfd3a490c9c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第二十三条（节选）　县级以上人民政府价格主管部门在确定和调整管道燃气销售价格时，应当征求管道燃气用户、管道燃气经营者和燃气管理部门等有关方面的意见。
阶段义务
-/
def check_b321c6bf1871_23 : Clause := .duty "县级以上人民政府价格主管部门在确定和调整管道燃气销售价格时" "" "征求管道燃气用户、管道燃气经营者和燃气管理部门等有关方面的意见"
theorem rule_b321c6bf1871_23 (f : Key → Fact) :
    evaluate check_b321c6bf1871_23 f = .opposed ↔ Opposed check_b321c6bf1871_23 f :=
  opposed_iff _ _
example : probes check_b321c6bf1871_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十七条（节选）　接到举报后，应当依法查处。
阶段义务
-/
def check_a9ba5b68939c_27 : Clause := .duty "接到举报后" "" "依法查处"
theorem rule_a9ba5b68939c_27 (f : Key → Fact) :
    evaluate check_a9ba5b68939c_27 f = .opposed ↔ Opposed check_a9ba5b68939c_27 f :=
  opposed_iff _ _
example : probes check_a9ba5b68939c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第三十二条（节选）　发生事故所需限电数量超出限电序位表容量时，电网调度机构应当按照国家有关安全和应急管理的规定进行处置。
阶段义务
-/
def check_7cba8fe9d43a_32 : Clause := .duty "发生事故所需限电数量超出限电序位表容量时" "电网调度机构" "按照国家有关安全和应急管理的规定进行处置"
theorem rule_7cba8fe9d43a_32 (f : Key → Fact) :
    evaluate check_7cba8fe9d43a_32 f = .opposed ↔ Opposed check_7cba8fe9d43a_32 f :=
  opposed_iff _ _
example : probes check_7cba8fe9d43a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十三条（节选）　县级以上人民政府及其知识产权主管部门、管理部门和相关部门对其设立的研发平台开展知识产权评价时，应当针对专利、计算机软件、集成电路布图设计、植物新品种等不同客体分类设计评价标准、分别制定支持政策。
阶段义务
-/
def check_e6bc2931737d_23 : Clause := .duty "县级以上人民政府及其知识产权主管部门、管理部门和相关部门对其设立的研发平台开展知识产权评价时" "" "针对专利、计算机软件、集成电路布图设计、植物新品种等不同客体分类设计评价标准、分别制定支持政策"
theorem rule_e6bc2931737d_23 (f : Key → Fact) :
    evaluate check_e6bc2931737d_23 f = .opposed ↔ Opposed check_e6bc2931737d_23 f :=
  opposed_iff _ _
example : probes check_e6bc2931737d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第四十六条（节选）　主办方、承办方接到投诉后，应当及时处理。
阶段义务
-/
def check_e6bc2931737d_46 : Clause := .duty "主办方、承办方接到投诉后" "" "及时处理"
theorem rule_e6bc2931737d_46 (f : Key → Fact) :
    evaluate check_e6bc2931737d_46 f = .opposed ↔ Opposed check_e6bc2931737d_46 f :=
  opposed_iff _ _
example : probes check_e6bc2931737d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第四十五条（节选）　社会信用信息工作主管部门处理异议申请期间，应当对异议信息进行标注。
阶段义务
-/
def check_c80fa973b298_45 : Clause := .duty "社会信用信息工作主管部门处理异议申请期间" "" "对异议信息进行标注"
theorem rule_c80fa973b298_45 (f : Key → Fact) :
    evaluate check_c80fa973b298_45 f = .opposed ↔ Opposed check_c80fa973b298_45 f :=
  opposed_iff _ _
example : probes check_c80fa973b298_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第五十二条（节选）　水产原种场、良种场销售亲本或者后备亲本时，应当提供有关技术资料和档案资料。
阶段义务
-/
def check_072129e34398_52 : Clause := .duty "水产原种场、良种场销售亲本或者后备亲本时" "" "提供有关技术资料和档案资料"
theorem rule_072129e34398_52 (f : Key → Fact) :
    evaluate check_072129e34398_52 f = .opposed ↔ Opposed check_072129e34398_52 f :=
  opposed_iff _ _
example : probes check_072129e34398_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第三十七条（节选）　科技计划项目验收时，项目承担单位应当按照相关标准和规范及时提交科技报告。
阶段义务
-/
def check_cbd3cffa2f55_37 : Clause := .duty "科技计划项目验收时" "项目承担单位" "按照相关标准和规范及时提交科技报告"
theorem rule_cbd3cffa2f55_37 (f : Key → Fact) :
    evaluate check_cbd3cffa2f55_37 f = .opposed ↔ Opposed check_cbd3cffa2f55_37 f :=
  opposed_iff _ _
example : probes check_cbd3cffa2f55_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三十二条（节选）　有关乡（镇）人民政府、街道办事处、村民委员会、居民委员会和企业、事业单位及相关人员接到预警信息后，应当配合县级以上人民政府及其有关部门做好突发事件应对工作。
阶段义务
-/
def check_1479882e7e1d_32 : Clause := .duty "有关乡（镇）人民政府、街道办事处、村民委员会、居民委员会和企业、事业单位及相关人员接到预警信息后" "" "配合县级以上人民政府及其有关部门做好突发事件应对工作"
theorem rule_1479882e7e1d_32 (f : Key → Fact) :
    evaluate check_1479882e7e1d_32 f = .opposed ↔ Opposed check_1479882e7e1d_32 f :=
  opposed_iff _ _
example : probes check_1479882e7e1d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省终身教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f26bfa3fa0ba0
原文节选
第三十三条（节选）　工作人员履行监督检查职责时，应当出示行政执法证件。
阶段义务
-/
def check_1b439d67e303_33 : Clause := .duty "工作人员履行监督检查职责时" "" "出示行政执法证件"
theorem rule_1b439d67e303_33 (f : Key → Fact) :
    evaluate check_1b439d67e303_33 f = .opposed ↔ Opposed check_1b439d67e303_33 f :=
  opposed_iff _ _
example : probes check_1b439d67e303_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十七条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_9227b2ae6c0c_27 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_9227b2ae6c0c_27 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_27 f = .opposed ↔ Opposed check_9227b2ae6c0c_27 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十二条（节选）　活动结束后，主办单位或者个人应当及时清理现场。
阶段义务
-/
def check_9227b2ae6c0c_32 : Clause := .duty "活动结束后" "主办单位或者个人" "及时清理现场"
theorem rule_9227b2ae6c0c_32 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_32 f = .opposed ↔ Opposed check_9227b2ae6c0c_32 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第二十六条（节选）　项目建设单位组织开展咨询、设计、施工、监理、验收等活动时，应当落实建设项目节水设施要求。
阶段义务
-/
def check_353a25516855_26 : Clause := .duty "项目建设单位组织开展咨询、设计、施工、监理、验收等活动时" "" "落实建设项目节水设施要求"
theorem rule_353a25516855_26 (f : Key → Fact) :
    evaluate check_353a25516855_26 f = .opposed ↔ Opposed check_353a25516855_26 f :=
  opposed_iff _ _
example : probes check_353a25516855_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十八条（节选）　用于贸易结算的电话计费器、里程计价器、电能表、水表、燃气表、热量表等计量器具安装使用前，应当经县级以上计量行政主管部门指定的检定机构进行首次强制检定。
阶段义务
-/
def check_e319d6a5d829_18 : Clause := .duty "用于贸易结算的电话计费器、里程计价器、电能表、水表、燃气表、热量表等计量器具安装使用前" "" "经县级以上计量行政主管部门指定的检定机构进行首次强制检定"
theorem rule_e319d6a5d829_18 (f : Key → Fact) :
    evaluate check_e319d6a5d829_18 f = .opposed ↔ Opposed check_e319d6a5d829_18 f :=
  opposed_iff _ _
example : probes check_e319d6a5d829_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第三十七条（节选）　在计量纠纷处理期间，当事人不得改变与计量纠纷有关的计量器具和其他物品的状态。
阶段禁止
-/
def check_e319d6a5d829_37 : Clause := .ban "在计量纠纷处理期间" "当事人" "改变与计量纠纷有关的计量器具和其他物品的状态"
theorem rule_e319d6a5d829_37 (f : Key → Fact) :
    evaluate check_e319d6a5d829_37 f = .opposed ↔ Opposed check_e319d6a5d829_37 f :=
  opposed_iff _ _
example : probes check_e319d6a5d829_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第四十一条（节选）　在选聘党的基层组织、社区和村专职工作人员时，应当注重从优秀退役军人中选取。
阶段义务
-/
def check_9542cafb405c_41 : Clause := .duty "在选聘党的基层组织、社区和村专职工作人员时" "" "注重从优秀退役军人中选取"
theorem rule_9542cafb405c_41 (f : Key → Fact) :
    evaluate check_9542cafb405c_41 f = .opposed ↔ Opposed check_9542cafb405c_41 f :=
  opposed_iff _ _
example : probes check_9542cafb405c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第三十七条（节选）　道路货物运输经营者在受理法律、行政法规规定的限运、凭证运输货物时，应当查验并确认有关手续齐全有效后方可运输。
阶段义务
-/
def check_58bf283e4050_37 : Clause := .duty "道路货物运输经营者在受理法律、行政法规规定的限运、凭证运输货物时" "" "查验并确认有关手续齐全有效后方可运输"
theorem rule_58bf283e4050_37 (f : Key → Fact) :
    evaluate check_58bf283e4050_37 f = .opposed ↔ Opposed check_58bf283e4050_37 f :=
  opposed_iff _ _
example : probes check_58bf283e4050_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第四十六条（节选）　为汽车租赁车辆购买交强险、第三者责任险等相关保险时，应当按照车辆登记的使用性质对应的保险费率投保。
阶段义务
-/
def check_58bf283e4050_46 : Clause := .duty "为汽车租赁车辆购买交强险、第三者责任险等相关保险时" "" "按照车辆登记的使用性质对应的保险费率投保"
theorem rule_58bf283e4050_46 (f : Key → Fact) :
    evaluate check_58bf283e4050_46 f = .opposed ↔ Opposed check_58bf283e4050_46 f :=
  opposed_iff _ _
example : probes check_58bf283e4050_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第五十一条（节选）　文物主管部门、行政执法机构接到举报后，应当及时进行调查处理。
阶段义务
-/
def check_ef59704e481b_51 : Clause := .duty "文物主管部门、行政执法机构接到举报后" "" "及时进行调查处理"
theorem rule_ef59704e481b_51 (f : Key → Fact) :
    evaluate check_ef59704e481b_51 f = .opposed ↔ Opposed check_ef59704e481b_51 f :=
  opposed_iff _ _
example : probes check_ef59704e481b_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第四条（节选）　进入汛期后，各级防汛指挥机构应当迅即启动人员避险转移准备工作。
阶段义务
-/
def check_959df57371de_4 : Clause := .duty "进入汛期后" "各级防汛指挥机构" "迅即启动人员避险转移准备工作"
theorem rule_959df57371de_4 (f : Key → Fact) :
    evaluate check_959df57371de_4 f = .opposed ↔ Opposed check_959df57371de_4 f :=
  opposed_iff _ _
example : probes check_959df57371de_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第十条（节选）　进入汛期后，乡镇人民政府、街道办事处、村民委员会、居民委员会应当在办公场所喷涂或者张贴防汛避险人员转移预案。
阶段义务
-/
def check_959df57371de_10 : Clause := .duty "进入汛期后" "乡镇人民政府、街道办事处、村民委员会、居民委员会" "在办公场所喷涂或者张贴防汛避险人员转移预案"
theorem rule_959df57371de_10 (f : Key → Fact) :
    evaluate check_959df57371de_10 f = .opposed ↔ Opposed check_959df57371de_10 f :=
  opposed_iff _ _
example : probes check_959df57371de_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十四条（节选）　规划未经批准前，不得在风景名胜区内进行各类建设活动。
阶段禁止
-/
def check_f177ee929501_24 : Clause := .ban "规划未经批准前" "" "在风景名胜区内进行各类建设活动"
theorem rule_f177ee929501_24 (f : Key → Fact) :
    evaluate check_f177ee929501_24 f = .opposed ↔ Opposed check_f177ee929501_24 f :=
  opposed_iff _ _
example : probes check_f177ee929501_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十二条（节选）　县级人民政府确定的登记部门受理申请后，应当进行现场核查。
阶段义务
-/
def check_aa22771d1c87_22 : Clause := .duty "县级人民政府确定的登记部门受理申请后" "" "进行现场核查"
theorem rule_aa22771d1c87_22 (f : Key → Fact) :
    evaluate check_aa22771d1c87_22 f = .opposed ↔ Opposed check_aa22771d1c87_22 f :=
  opposed_iff _ _
example : probes check_aa22771d1c87_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十五条（节选）　小作坊生产加工的食品首次出厂前，应当经有资质的食品检验机构检验合格后方可销售。
阶段义务
-/
def check_aa22771d1c87_25 : Clause := .duty "小作坊生产加工的食品首次出厂前" "" "经有资质的食品检验机构检验合格后方可销售"
theorem rule_aa22771d1c87_25 (f : Key → Fact) :
    evaluate check_aa22771d1c87_25 f = .opposed ↔ Opposed check_aa22771d1c87_25 f :=
  opposed_iff _ _
example : probes check_aa22771d1c87_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第二十八条（节选）　县级人民政府确定的登记部门受理申请后，应当进行现场核查。
阶段义务
-/
def check_aa22771d1c87_28 : Clause := .duty "县级人民政府确定的登记部门受理申请后" "" "进行现场核查"
theorem rule_aa22771d1c87_28 (f : Key → Fact) :
    evaluate check_aa22771d1c87_28 f = .opposed ↔ Opposed check_aa22771d1c87_28 f :=
  opposed_iff _ _
example : probes check_aa22771d1c87_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第十三条（节选）　未经批准，任何单位和个人不得在自然保护区修筑对自然资源和生态环境有影响的设施。
批准或同意等前提
-/
def check_98953e5f8e97_13 : Clause := .ban "未经批准" "任何单位和个人" "在自然保护区修筑对自然资源和生态环境有影响的设施"
theorem rule_98953e5f8e97_13 (f : Key → Fact) :
    evaluate check_98953e5f8e97_13 f = .opposed ↔ Opposed check_98953e5f8e97_13 f :=
  opposed_iff _ _
example : probes check_98953e5f8e97_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
