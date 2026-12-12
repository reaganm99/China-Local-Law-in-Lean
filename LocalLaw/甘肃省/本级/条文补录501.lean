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

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第十条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_27fb002d2d23_10 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_27fb002d2d23_10 (f : Key → Fact) :
    evaluate check_27fb002d2d23_10 f = .opposed ↔ Opposed check_27fb002d2d23_10 f :=
  opposed_iff _ _
example : probes check_27fb002d2d23_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十五条（节选）　未经批准，不得调整预算。
批准或同意等前提
-/
def check_1c91a4cc3275_25 : Clause := .ban "未经批准" "" "调整预算"
theorem rule_1c91a4cc3275_25 (f : Key → Fact) :
    evaluate check_1c91a4cc3275_25 f = .opposed ↔ Opposed check_1c91a4cc3275_25 f :=
  opposed_iff _ _
example : probes check_1c91a4cc3275_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第七条（节选）　举行听证会时，听证机构应当根据本规则制定具体的听证方案。
阶段义务
-/
def check_a407cbedce81_7 : Clause := .duty "举行听证会时" "听证机构" "根据本规则制定具体的听证方案"
theorem rule_a407cbedce81_7 (f : Key → Fact) :
    evaluate check_a407cbedce81_7 f = .opposed ↔ Opposed check_a407cbedce81_7 f :=
  opposed_iff _ _
example : probes check_a407cbedce81_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十四条（节选）　举行听证会时，应当邀请新闻媒体参加。
阶段义务
-/
def check_a407cbedce81_14 : Clause := .duty "举行听证会时" "" "邀请新闻媒体参加"
theorem rule_a407cbedce81_14 (f : Key → Fact) :
    evaluate check_a407cbedce81_14 f = .opposed ↔ Opposed check_a407cbedce81_14 f :=
  opposed_iff _ _
example : probes check_a407cbedce81_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_12b985e4e692_30 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_12b985e4e692_30 (f : Key → Fact) :
    evaluate check_12b985e4e692_30 f = .opposed ↔ Opposed check_12b985e4e692_30 f :=
  opposed_iff _ _
example : probes check_12b985e4e692_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第十五条（节选）　做出定价决定时，应当充分考虑听证会的意见。
阶段义务
-/
def check_1773282985a8_15 : Clause := .duty "做出定价决定时" "" "充分考虑听证会的意见"
theorem rule_1773282985a8_15 (f : Key → Fact) :
    evaluate check_1773282985a8_15 f = .opposed ↔ Opposed check_1773282985a8_15 f :=
  opposed_iff _ _
example : probes check_1773282985a8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第三十一条（节选）　市场监督管理部门的工作人员在履行价格监督检查职能时，应当出示行政执法证件。
阶段义务
-/
def check_1773282985a8_31 : Clause := .duty "市场监督管理部门的工作人员在履行价格监督检查职能时" "" "出示行政执法证件"
theorem rule_1773282985a8_31 (f : Key → Fact) :
    evaluate check_1773282985a8_31 f = .opposed ↔ Opposed check_1773282985a8_31 f :=
  opposed_iff _ _
example : probes check_1773282985a8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十五条（节选）　财政、审计、税务等有关部门和人民银行分支机构、银保监派出机构依法对单位会计资料实施监督检查后，应当出具检查结论。
阶段义务
-/
def check_e3ba323f7c05_25 : Clause := .duty "财政、审计、税务等有关部门和人民银行分支机构、银保监派出机构依法对单位会计资料实施监督检查后" "" "出具检查结论"
theorem rule_e3ba323f7c05_25 (f : Key → Fact) :
    evaluate check_e3ba323f7c05_25 f = .opposed ↔ Opposed check_e3ba323f7c05_25 f :=
  opposed_iff _ _
example : probes check_e3ba323f7c05_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十三条（节选）　电力执法人员履行监督检查职责时，应当出示由人民政府核发的行政执法证件。
阶段义务
-/
def check_ceb74e470c72_43 : Clause := .duty "电力执法人员履行监督检查职责时" "" "出示由人民政府核发的行政执法证件"
theorem rule_ceb74e470c72_43 (f : Key → Fact) :
    evaluate check_ceb74e470c72_43 f = .opposed ↔ Opposed check_ceb74e470c72_43 f :=
  opposed_iff _ _
example : probes check_ceb74e470c72_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十四条（节选）　编制五年立法规划、年度立法计划或者对地方性法规草案征求意见时，应当召开由专家学者、有关国家机关工作人员和利益相关方的代表及其他公众参加的论证会。
阶段义务
-/
def check_cd1a8c50214a_14 : Clause := .duty "编制五年立法规划、年度立法计划或者对地方性法规草案征求意见时" "" "召开由专家学者、有关国家机关工作人员和利益相关方的代表及其他公众参加的论证会"
theorem rule_cd1a8c50214a_14 (f : Key → Fact) :
    evaluate check_cd1a8c50214a_14 f = .opposed ↔ Opposed check_cd1a8c50214a_14 f :=
  opposed_iff _ _
example : probes check_cd1a8c50214a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第三十六条（节选）　公安机关赔偿损失后，应当责令有故意或者重大过失的警务辅助人员依法承担赔偿责任。
阶段义务
-/
def check_0038ef84349d_36 : Clause := .duty "公安机关赔偿损失后" "" "责令有故意或者重大过失的警务辅助人员依法承担赔偿责任"
theorem rule_0038ef84349d_36 (f : Key → Fact) :
    evaluate check_0038ef84349d_36 f = .opposed ↔ Opposed check_0038ef84349d_36 f :=
  opposed_iff _ _
example : probes check_0038ef84349d_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第六十条（节选）　收费公路发生重、特大交通事故或者其他突发事件时，收费公路经营管理单位应当为执行救护、救援、抢险等现场处置任务的车辆提供优先通行便利。
阶段义务
-/
def check_85b302223cfa_60 : Clause := .duty "收费公路发生重、特大交通事故或者其他突发事件时" "收费公路经营管理单位" "为执行救护、救援、抢险等现场处置任务的车辆提供优先通行便利"
theorem rule_85b302223cfa_60 (f : Key → Fact) :
    evaluate check_85b302223cfa_60 f = .opposed ↔ Opposed check_85b302223cfa_60 f :=
  opposed_iff _ _
example : probes check_85b302223cfa_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第九条（节选）　县级以上人民政府在编制国土空间总体规划和详细规划时，应当按照国家和本省相关标准分区分级规划养老服务设施用地。
阶段义务
-/
def check_cc23b9ca1c1b_9 : Clause := .duty "县级以上人民政府在编制国土空间总体规划和详细规划时" "" "按照国家和本省相关标准分区分级规划养老服务设施用地"
theorem rule_cc23b9ca1c1b_9 (f : Key → Fact) :
    evaluate check_cc23b9ca1c1b_9 f = .opposed ↔ Opposed check_cc23b9ca1c1b_9 f :=
  opposed_iff _ _
example : probes check_cc23b9ca1c1b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第二十三条（节选）　老年人患病住院治疗期间，子女所在单位应当给予陪护假。
阶段义务
-/
def check_cc23b9ca1c1b_23 : Clause := .duty "老年人患病住院治疗期间" "子女所在单位" "给予陪护假"
theorem rule_cc23b9ca1c1b_23 (f : Key → Fact) :
    evaluate check_cc23b9ca1c1b_23 f = .opposed ↔ Opposed check_cc23b9ca1c1b_23 f :=
  opposed_iff _ _
example : probes check_cc23b9ca1c1b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第十一条（节选）　省人民政府确定或者调整农村扶贫开发工作重点范围时，应当对少数民族地区、革命老区、自然灾害频发区等地区的扶贫对象给予倾斜。
阶段义务
-/
def check_d2f1038df957_11 : Clause := .duty "省人民政府确定或者调整农村扶贫开发工作重点范围时" "" "对少数民族地区、革命老区、自然灾害频发区等地区的扶贫对象给予倾斜"
theorem rule_d2f1038df957_11 (f : Key → Fact) :
    evaluate check_d2f1038df957_11 f = .opposed ↔ Opposed check_d2f1038df957_11 f :=
  opposed_iff _ _
example : probes check_d2f1038df957_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第四十条（节选）　县级以上人民政府在安排一般性转移支付和专项转移支付资金时，应当向国家和省级确定的贫困县倾斜。
阶段义务
-/
def check_d2f1038df957_40 : Clause := .duty "县级以上人民政府在安排一般性转移支付和专项转移支付资金时" "" "向国家和省级确定的贫困县倾斜"
theorem rule_d2f1038df957_40 (f : Key → Fact) :
    evaluate check_d2f1038df957_40 f = .opposed ↔ Opposed check_d2f1038df957_40 f :=
  opposed_iff _ _
example : probes check_d2f1038df957_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第二十一条（节选）　农村集体经济组织以出售、置换、报废等方式处置资产时，应当按照法定权限与程序进行。
阶段义务
-/
def check_2af2d57af4c8_21 : Clause := .duty "农村集体经济组织以出售、置换、报废等方式处置资产时" "" "按照法定权限与程序进行"
theorem rule_2af2d57af4c8_21 (f : Key → Fact) :
    evaluate check_2af2d57af4c8_21 f = .opposed ↔ Opposed check_2af2d57af4c8_21 f :=
  opposed_iff _ _
example : probes check_2af2d57af4c8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第二十九条（节选）　其他动物疫情发生时，县（市、区）人民政府农业农村或者畜牧兽医主管部门应当采取控制和扑灭措施。
阶段义务
-/
def check_d2738782f38e_29 : Clause := .duty "其他动物疫情发生时" "县（市、区）人民政府农业农村或者畜牧兽医主管部门" "采取控制和扑灭措施"
theorem rule_d2738782f38e_29 (f : Key → Fact) :
    evaluate check_d2738782f38e_29 f = .opposed ↔ Opposed check_d2738782f38e_29 f :=
  opposed_iff _ _
example : probes check_d2738782f38e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十四条（节选）　妇女联合会接到家庭暴力投诉、反映或者求助后，应当根据家庭暴力受害人的请求跟进有关部门、单位处理情况。
阶段义务
-/
def check_861fa29a8974_24 : Clause := .duty "妇女联合会接到家庭暴力投诉、反映或者求助后" "" "根据家庭暴力受害人的请求跟进有关部门、单位处理情况"
theorem rule_861fa29a8974_24 (f : Key → Fact) :
    evaluate check_861fa29a8974_24 f = .opposed ↔ Opposed check_861fa29a8974_24 f :=
  opposed_iff _ _
example : probes check_861fa29a8974_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十二条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结论书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_d8449a05defa_42 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结论书面或者口头反馈审查要求、审查建议提起人"
theorem rule_d8449a05defa_42 (f : Key → Fact) :
    evaluate check_d8449a05defa_42 f = .opposed ↔ Opposed check_d8449a05defa_42 f :=
  opposed_iff _ _
example : probes check_d8449a05defa_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十七条（节选）　工商行政管理部门和其他有关行政主管部门查处利用合同进行违法活动时，公安、邮政、电信、交通、金融等有关部门应当按国家有关规定予以配合。
阶段义务
-/
def check_997b5354c23e_17 : Clause := .duty "工商行政管理部门和其他有关行政主管部门查处利用合同进行违法活动时" "公安、邮政、电信、交通、金融等有关部门" "按国家有关规定予以配合"
theorem rule_997b5354c23e_17 (f : Key → Fact) :
    evaluate check_997b5354c23e_17 f = .opposed ↔ Opposed check_997b5354c23e_17 f :=
  opposed_iff _ _
example : probes check_997b5354c23e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十七条（节选）　提出立法建议项目时，应当送交立法项目建议书。
阶段义务
-/
def check_32091514bb1a_17 : Clause := .duty "提出立法建议项目时" "" "送交立法项目建议书"
theorem rule_32091514bb1a_17 (f : Key → Fact) :
    evaluate check_32091514bb1a_17 f = .opposed ↔ Opposed check_32091514bb1a_17 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十七条（节选）　法规草案起草任务完成后，起草单位应当将法规草案送审稿、说明和参考资料分别送省人民代表大会常务委员会有关工作机构和法制工作机构征求意见。
阶段义务
-/
def check_32091514bb1a_37 : Clause := .duty "法规草案起草任务完成后" "起草单位" "将法规草案送审稿、说明和参考资料分别送省人民代表大会常务委员会有关工作机构和法制工作机构征求意见"
theorem rule_32091514bb1a_37 (f : Key → Fact) :
    evaluate check_32091514bb1a_37 f = .opposed ↔ Opposed check_32091514bb1a_37 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十条（节选）　设区的市、自治州、嘉峪关市、自治县的年度立法计划在正式确定前，应当与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见。
阶段义务
-/
def check_32091514bb1a_70 : Clause := .duty "设区的市、自治州、嘉峪关市、自治县的年度立法计划在正式确定前" "" "与省人民代表大会常务委员会法制工作机构和有关工作机构沟通并征求意见"
theorem rule_32091514bb1a_70 (f : Key → Fact) :
    evaluate check_32091514bb1a_70 f = .opposed ↔ Opposed check_32091514bb1a_70 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第七十一条（节选）　地方性法规草案、自治条例和单行条例草案在提请表决前，应当将法规草案文本和有关资料送省人民政府有关部门、省人民代表大会有关专门委员会和法制委员会、常务委员会有关工作机构和法制工作机构征求意见。
阶段义务
-/
def check_32091514bb1a_71 : Clause := .duty "地方性法规草案、自治条例和单行条例草案在提请表决前" "" "将法规草案文本和有关资料送省人民政府有关部门、省人民代表大会有关专门委员会和法制委员会、常务委员会有关工作机构和法制工作机构征求意见"
theorem rule_32091514bb1a_71 (f : Key → Fact) :
    evaluate check_32091514bb1a_71 f = .opposed ↔ Opposed check_32091514bb1a_71 f :=
  opposed_iff _ _
example : probes check_32091514bb1a_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十条（节选）　房地产开发项目施工完成后，房地产开发企业应当向县级以上人民政府自然资源主管部门申请规划条件核实。
阶段义务
-/
def check_bd49e22160c2_10 : Clause := .duty "房地产开发项目施工完成后" "房地产开发企业" "向县级以上人民政府自然资源主管部门申请规划条件核实"
theorem rule_bd49e22160c2_10 (f : Key → Fact) :
    evaluate check_bd49e22160c2_10 f = .opposed ↔ Opposed check_bd49e22160c2_10 f :=
  opposed_iff _ _
example : probes check_bd49e22160c2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十五条（节选）　涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或者转移时，不动产登记机构应当征求同级宗教事务部门的意见。
阶段义务
-/
def check_4bc68c1b298e_65 : Clause := .duty "涉及宗教团体、宗教院校、宗教活动场所土地使用权变更或者转移时" "不动产登记机构" "征求同级宗教事务部门的意见"
theorem rule_4bc68c1b298e_65 (f : Key → Fact) :
    evaluate check_4bc68c1b298e_65 f = .opposed ↔ Opposed check_4bc68c1b298e_65 f :=
  opposed_iff _ _
example : probes check_4bc68c1b298e_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十四条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_261e897a005c_34 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_261e897a005c_34 (f : Key → Fact) :
    evaluate check_261e897a005c_34 f = .opposed ↔ Opposed check_261e897a005c_34 f :=
  opposed_iff _ _
example : probes check_261e897a005c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三十五条（节选）　各选区在公布正式代表候选人名单时，应当同时公布投票选举的时间和地点。
阶段义务
-/
def check_c41837ddbaee_35 : Clause := .duty "各选区在公布正式代表候选人名单时" "" "同时公布投票选举的时间和地点"
theorem rule_c41837ddbaee_35 (f : Key → Fact) :
    evaluate check_c41837ddbaee_35 f = .opposed ↔ Opposed check_c41837ddbaee_35 f :=
  opposed_iff _ _
example : probes check_c41837ddbaee_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四十一条（节选）　自然资源主管部门和其他相关部门在接到投诉举报信息后，应当依法处理并将处理情况告知投诉举报人。
阶段义务
-/
def check_b31370d62281_41 : Clause := .duty "自然资源主管部门和其他相关部门在接到投诉举报信息后" "" "依法处理并将处理情况告知投诉举报人"
theorem rule_b31370d62281_41 (f : Key → Fact) :
    evaluate check_b31370d62281_41 f = .opposed ↔ Opposed check_b31370d62281_41 f :=
  opposed_iff _ _
example : probes check_b31370d62281_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第四十二条（节选）　自然资源主管部门在查处重大复杂或者疑难土地违法案件时，应当分别在立案后的七日之内和结案后的三十日之内报上一级自然资源主管部门备案。
阶段义务
-/
def check_b31370d62281_42 : Clause := .duty "自然资源主管部门在查处重大复杂或者疑难土地违法案件时" "" "分别在立案后的七日之内和结案后的三十日之内报上一级自然资源主管部门备案"
theorem rule_b31370d62281_42 (f : Key → Fact) :
    evaluate check_b31370d62281_42 f = .opposed ↔ Opposed check_b31370d62281_42 f :=
  opposed_iff _ _
example : probes check_b31370d62281_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十五条（节选）　公共场所发生突发事件时，应当优先救护未成年人。
阶段义务
-/
def check_48f5db816f89_45 : Clause := .duty "公共场所发生突发事件时" "" "优先救护未成年人"
theorem rule_48f5db816f89_45 (f : Key → Fact) :
    evaluate check_48f5db816f89_45 f = .opposed ↔ Opposed check_48f5db816f89_45 f :=
  opposed_iff _ _
example : probes check_48f5db816f89_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第二十一条（节选）　发生暴发性、危险性等重大林业有害生物灾害时，当地人民政府应当及时组织除治。
阶段义务
-/
def check_f705b04fed9c_21 : Clause := .duty "发生暴发性、危险性等重大林业有害生物灾害时" "当地人民政府" "及时组织除治"
theorem rule_f705b04fed9c_21 (f : Key → Fact) :
    evaluate check_f705b04fed9c_21 f = .opposed ↔ Opposed check_f705b04fed9c_21 f :=
  opposed_iff _ _
example : probes check_f705b04fed9c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十五条（节选）　公安机关在办理新生儿户籍登记时，应当查验出生医学证明。
阶段义务
-/
def check_27584b7c4922_15 : Clause := .duty "公安机关在办理新生儿户籍登记时" "" "查验出生医学证明"
theorem rule_27584b7c4922_15 (f : Key → Fact) :
    evaluate check_27584b7c4922_15 f = .opposed ↔ Opposed check_27584b7c4922_15 f :=
  opposed_iff _ _
example : probes check_27584b7c4922_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十条（节选）　在自治州、自治县成立每逢十周年时，应当优先安排建设项目。
阶段义务
-/
def check_7db03e26753f_10 : Clause := .duty "在自治州、自治县成立每逢十周年时" "" "优先安排建设项目"
theorem rule_7db03e26753f_10 (f : Key → Fact) :
    evaluate check_7db03e26753f_10 f = .opposed ↔ Opposed check_7db03e26753f_10 f :=
  opposed_iff _ _
example : probes check_7db03e26753f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十五条（节选）　省国土资源行政部门审批在民族自治地方矿产资源的采矿权时，应当事先征求民族自治地方人民政府的意见。
阶段义务
-/
def check_7db03e26753f_15 : Clause := .duty "省国土资源行政部门审批在民族自治地方矿产资源的采矿权时" "" "事先征求民族自治地方人民政府的意见"
theorem rule_7db03e26753f_15 (f : Key → Fact) :
    evaluate check_7db03e26753f_15 f = .opposed ↔ Opposed check_7db03e26753f_15 f :=
  opposed_iff _ _
example : probes check_7db03e26753f_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十九条（节选）　民族自治地方因实施生态环境保护措施而使财政收入减少、群众生产生活受到较大影响时，上级国家机关应当给予合理补偿。
阶段义务
-/
def check_7db03e26753f_19 : Clause := .duty "民族自治地方因实施生态环境保护措施而使财政收入减少、群众生产生活受到较大影响时" "上级国家机关" "给予合理补偿"
theorem rule_7db03e26753f_19 (f : Key → Fact) :
    evaluate check_7db03e26753f_19 f = .opposed ↔ Opposed check_7db03e26753f_19 f :=
  opposed_iff _ _
example : probes check_7db03e26753f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十四条（节选）　在民族自治地方的企业、事业单位招聘人员时，应当招聘一定比例的当地少数民族人员。
阶段义务
-/
def check_7db03e26753f_24 : Clause := .duty "在民族自治地方的企业、事业单位招聘人员时" "" "招聘一定比例的当地少数民族人员"
theorem rule_7db03e26753f_24 (f : Key → Fact) :
    evaluate check_7db03e26753f_24 f = .opposed ↔ Opposed check_7db03e26753f_24 f :=
  opposed_iff _ _
example : probes check_7db03e26753f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第十三条（节选）　经批准的规划需要修改时，必须按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_0c3c655e3f95_13 : Clause := .duty "经批准的规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_0c3c655e3f95_13 (f : Key → Fact) :
    evaluate check_0c3c655e3f95_13 f = .opposed ↔ Opposed check_0c3c655e3f95_13 f :=
  opposed_iff _ _
example : probes check_0c3c655e3f95_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第十六条（节选）　未经国务院渔业行政主管部门批准，任何单位或者个人不得在水产种质资源保护区内从事捕捞活动。
批准或同意等前提
-/
def check_390c586843c6_16 : Clause := .ban "未经国务院渔业行政主管部门批准" "任何单位或者个人" "在水产种质资源保护区内从事捕捞活动"
theorem rule_390c586843c6_16 (f : Key → Fact) :
    evaluate check_390c586843c6_16 f = .opposed ↔ Opposed check_390c586843c6_16 f :=
  opposed_iff _ _
example : probes check_390c586843c6_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第二十七条（节选）　省人民政府林业草原主管部门在批准修复方案前，应当征求省人民政府自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门意见。
阶段义务
-/
def check_33c0bf768101_27 : Clause := .duty "省人民政府林业草原主管部门在批准修复方案前" "" "征求省人民政府自然资源、水行政、住房城乡建设、生态环境、农业农村等有关部门意见"
theorem rule_33c0bf768101_27 (f : Key → Fact) :
    evaluate check_33c0bf768101_27 f = .opposed ↔ Opposed check_33c0bf768101_27 f :=
  opposed_iff _ _
example : probes check_33c0bf768101_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第二十八条（节选）　一般湿地修复完成后，应当及时报所在地县级以上人民政府林业草原等主管部门验收。
阶段义务
-/
def check_33c0bf768101_28 : Clause := .duty "一般湿地修复完成后" "" "及时报所在地县级以上人民政府林业草原等主管部门验收"
theorem rule_33c0bf768101_28 (f : Key → Fact) :
    evaluate check_33c0bf768101_28 f = .opposed ↔ Opposed check_33c0bf768101_28 f :=
  opposed_iff _ _
example : probes check_33c0bf768101_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十一条（节选）　矿山企业在矿山闭坑前，应当向矿山企业的主管部门提出闭坑报告。
阶段义务
-/
def check_921601252106_11 : Clause := .duty "矿山企业在矿山闭坑前" "" "向矿山企业的主管部门提出闭坑报告"
theorem rule_921601252106_11 (f : Key → Fact) :
    evaluate check_921601252106_11 f = .opposed ↔ Opposed check_921601252106_11 f :=
  opposed_iff _ _
example : probes check_921601252106_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十八条（节选）　矿山发生重伤、死亡事故后，矿山企业必须在24小时内向管理矿山企业的主管部门和矿山所在地劳动行政主管部门以及公安、监察、检察等有关部门和工会组织作出报告。
阶段义务
-/
def check_921601252106_18 : Clause := .duty "矿山发生重伤、死亡事故后" "矿山企业" "在24小时内向管理矿山企业的主管部门和矿山所在地劳动行政主管部门以及公安、监察、检察等有关部门和工会组织作出报告"
theorem rule_921601252106_18 (f : Key → Fact) :
    evaluate check_921601252106_18 f = .opposed ↔ Opposed check_921601252106_18 f :=
  opposed_iff _ _
example : probes check_921601252106_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第二十一条（节选）　事故调查组在向发生事故的矿山企业和有关单位、有关人员了解有关情况和索取有关资料时，有关单位和个人必须如实提供。
阶段义务
-/
def check_921601252106_21 : Clause := .duty "事故调查组在向发生事故的矿山企业和有关单位、有关人员了解有关情况和索取有关资料时" "有关单位和个人" "如实提供"
theorem rule_921601252106_21 (f : Key → Fact) :
    evaluate check_921601252106_21 f = .opposed ↔ Opposed check_921601252106_21 f :=
  opposed_iff _ _
example : probes check_921601252106_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十三条（节选）　治理者完成治理任务后，应当向县级以上人民政府受理治理申请的林业和草原主管部门提出验收申请。
阶段义务
-/
def check_1355fee6d584_13 : Clause := .duty "治理者完成治理任务后" "" "向县级以上人民政府受理治理申请的林业和草原主管部门提出验收申请"
theorem rule_1355fee6d584_13 (f : Key → Fact) :
    evaluate check_1355fee6d584_13 f = .opposed ↔ Opposed check_1355fee6d584_13 f :=
  opposed_iff _ _
example : probes check_1355fee6d584_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十五条（节选）　生态环境主管部门在审批生态环境影响报告时，应当就报告中有关防沙治沙的内容征求同级林业和草原主管部门的意见。
阶段义务
-/
def check_1355fee6d584_15 : Clause := .duty "生态环境主管部门在审批生态环境影响报告时" "" "就报告中有关防沙治沙的内容征求同级林业和草原主管部门的意见"
theorem rule_1355fee6d584_15 (f : Key → Fact) :
    evaluate check_1355fee6d584_15 f = .opposed ↔ Opposed check_1355fee6d584_15 f :=
  opposed_iff _ _
example : probes check_1355fee6d584_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十九条（节选）　水库在泄洪前，水库管理机构应当及时向防汛指挥机构和下游人民政府通报水情。
阶段义务
-/
def check_1f2c3ed51a00_29 : Clause := .duty "水库在泄洪前" "水库管理机构" "及时向防汛指挥机构和下游人民政府通报水情"
theorem rule_1f2c3ed51a00_29 (f : Key → Fact) :
    evaluate check_1f2c3ed51a00_29 f = .opposed ↔ Opposed check_1f2c3ed51a00_29 f :=
  opposed_iff _ _
example : probes check_1f2c3ed51a00_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第二十七条（节选）　劳动者进行失业登记时，应当出示身份证件、如实提供就业经历等相关信息。
阶段义务
-/
def check_dfe0c77d9a1e_27 : Clause := .duty "劳动者进行失业登记时" "" "出示身份证件、如实提供就业经历等相关信息"
theorem rule_dfe0c77d9a1e_27 (f : Key → Fact) :
    evaluate check_dfe0c77d9a1e_27 f = .opposed ↔ Opposed check_dfe0c77d9a1e_27 f :=
  opposed_iff _ _
example : probes check_dfe0c77d9a1e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第三十条（节选）　选举结果公布后，应当当众封存选票、签章。
阶段义务
-/
def check_844369fb9bf6_30 : Clause := .duty "选举结果公布后" "" "当众封存选票、签章"
theorem rule_844369fb9bf6_30 (f : Key → Fact) :
    evaluate check_844369fb9bf6_30 f = .opposed ↔ Opposed check_844369fb9bf6_30 f :=
  opposed_iff _ _
example : probes check_844369fb9bf6_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三十五条（节选）　市场监督管理部门接受投诉、举报后，应当及时处理。
阶段义务
-/
def check_78669e779933_35 : Clause := .duty "市场监督管理部门接受投诉、举报后" "" "及时处理"
theorem rule_78669e779933_35 (f : Key → Fact) :
    evaluate check_78669e779933_35 f = .opposed ↔ Opposed check_78669e779933_35 f :=
  opposed_iff _ _
example : probes check_78669e779933_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第十条（节选）　建筑工程开工前，建设单位应当按国家有关规定向工程所在地县级以上人民政府建设行政主管部门申请领取施工许可证。
阶段义务
-/
def check_29f5b95a65f5_10 : Clause := .duty "建筑工程开工前" "建设单位" "按国家有关规定向工程所在地县级以上人民政府建设行政主管部门申请领取施工许可证"
theorem rule_29f5b95a65f5_10 (f : Key → Fact) :
    evaluate check_29f5b95a65f5_10 f = .opposed ↔ Opposed check_29f5b95a65f5_10 f :=
  opposed_iff _ _
example : probes check_29f5b95a65f5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第三十三条（节选）　建筑工程建成后，建设单位应当及时申请组织竣工验收。
阶段义务
-/
def check_29f5b95a65f5_33 : Clause := .duty "建筑工程建成后" "建设单位" "及时申请组织竣工验收"
theorem rule_29f5b95a65f5_33 (f : Key → Fact) :
    evaluate check_29f5b95a65f5_33 f = .opposed ↔ Opposed check_29f5b95a65f5_33 f :=
  opposed_iff _ _
example : probes check_29f5b95a65f5_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十六条（节选）　超限高层建筑工程设计文件编制完成后，建设单位应当向省人民政府住房城乡建设行政主管部门申请抗震设防专项审查。
阶段义务
-/
def check_87475d177329_26 : Clause := .duty "超限高层建筑工程设计文件编制完成后" "建设单位" "向省人民政府住房城乡建设行政主管部门申请抗震设防专项审查"
theorem rule_87475d177329_26 (f : Key → Fact) :
    evaluate check_87475d177329_26 f = .opposed ↔ Opposed check_87475d177329_26 f :=
  opposed_iff _ _
example : probes check_87475d177329_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第二十条（节选）　执法机构实施行政处罚时，应当使用全省统一格式的建设行政执法文书。
阶段义务
-/
def check_92de523f6f46_20 : Clause := .duty "执法机构实施行政处罚时" "" "使用全省统一格式的建设行政执法文书"
theorem rule_92de523f6f46_20 (f : Key → Fact) :
    evaluate check_92de523f6f46_20 f = .opposed ↔ Opposed check_92de523f6f46_20 f :=
  opposed_iff _ _
example : probes check_92de523f6f46_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第三十条（节选）　选举结果公布后，应当当众封存选票、签章。
阶段义务
-/
def check_6171613955d9_30 : Clause := .duty "选举结果公布后" "" "当众封存选票、签章"
theorem rule_6171613955d9_30 (f : Key → Fact) :
    evaluate check_6171613955d9_30 f = .opposed ↔ Opposed check_6171613955d9_30 f :=
  opposed_iff _ _
example : probes check_6171613955d9_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十一条（节选）　县级以上人民政府确定的重点建设工程、重大科学技术研究、重要技术改造和设备更新等项目进行验收时，应当有同级档案主管部门和项目主管部门档案机构的工作人员参加。
阶段义务
-/
def check_bc9a48e43f00_21 : Clause := .duty "县级以上人民政府确定的重点建设工程、重大科学技术研究、重要技术改造和设备更新等项目进行验收时" "" "有同级档案主管部门和项目主管部门档案机构的工作人员参加"
theorem rule_bc9a48e43f00_21 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_21 f = .opposed ↔ Opposed check_bc9a48e43f00_21 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十二条（节选）　综合档案馆向社会征集历史档案、地方特色档案、少数民族档案、人物档案等对国家和社会具有保存价值的档案时，有关单位和个人应当支持和配合。
阶段义务
-/
def check_bc9a48e43f00_22 : Clause := .duty "综合档案馆向社会征集历史档案、地方特色档案、少数民族档案、人物档案等对国家和社会具有保存价值的档案时" "有关单位和个人" "支持和配合"
theorem rule_bc9a48e43f00_22 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_22 f = .opposed ↔ Opposed check_bc9a48e43f00_22 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十四条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者同级档案馆移交档案。
阶段义务
-/
def check_bc9a48e43f00_24 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者同级档案馆移交档案"
theorem rule_bc9a48e43f00_24 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_24 f = .opposed ↔ Opposed check_bc9a48e43f00_24 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十二条（节选）　向档案馆移交传统载体档案时，应当同步移交档案数字化成果。
阶段义务
-/
def check_bc9a48e43f00_42 : Clause := .duty "向档案馆移交传统载体档案时" "" "同步移交档案数字化成果"
theorem rule_bc9a48e43f00_42 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_42 f = .opposed ↔ Opposed check_bc9a48e43f00_42 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十八条（节选）　档案主管部门根据违法线索进行检查时，有关单位和个人应当配合。
阶段义务
-/
def check_bc9a48e43f00_48 : Clause := .duty "档案主管部门根据违法线索进行检查时" "有关单位和个人" "配合"
theorem rule_bc9a48e43f00_48 (f : Key → Fact) :
    evaluate check_bc9a48e43f00_48 f = .opposed ↔ Opposed check_bc9a48e43f00_48 f :=
  opposed_iff _ _
example : probes check_bc9a48e43f00_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第六条（节选）　县级以上人民政府和有关部门在制定涉及残疾人权益和事业的公共政策时，应当听取残疾人组织和残疾人代表的意见及建议。
阶段义务
-/
def check_f9605f80d088_6 : Clause := .duty "县级以上人民政府和有关部门在制定涉及残疾人权益和事业的公共政策时" "" "听取残疾人组织和残疾人代表的意见及建议"
theorem rule_f9605f80d088_6 (f : Key → Fact) :
    evaluate check_f9605f80d088_6 f = .opposed ↔ Opposed check_f9605f80d088_6 f :=
  opposed_iff _ _
example : probes check_f9605f80d088_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第三十三条（节选）　生产建设活动结束后，应当及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被。
阶段义务
-/
def check_bf5fd5d5fa35_33 : Clause := .duty "生产建设活动结束后" "" "及时在取土场、开挖面和存放地的裸露土地上植树种草、恢复植被"
theorem rule_bf5fd5d5fa35_33 (f : Key → Fact) :
    evaluate check_bf5fd5d5fa35_33 f = .opposed ↔ Opposed check_bf5fd5d5fa35_33 f :=
  opposed_iff _ _
example : probes check_bf5fd5d5fa35_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第二十九条（节选）　检验合格后，船舶检验机构应当按照规定签发船舶检验证书。
阶段义务
-/
def check_644bd831af48_29 : Clause := .duty "检验合格后" "船舶检验机构" "按照规定签发船舶检验证书"
theorem rule_644bd831af48_29 (f : Key → Fact) :
    evaluate check_644bd831af48_29 f = .opposed ↔ Opposed check_644bd831af48_29 f :=
  opposed_iff _ _
example : probes check_644bd831af48_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十七条（节选）　建设项目经批准后，建设单位应当将施工安排告知有管辖权的水行政主管部门。
阶段义务
-/
def check_e2029201b2bb_27 : Clause := .duty "建设项目经批准后" "建设单位" "将施工安排告知有管辖权的水行政主管部门"
theorem rule_e2029201b2bb_27 (f : Key → Fact) :
    evaluate check_e2029201b2bb_27 f = .opposed ↔ Opposed check_e2029201b2bb_27 f :=
  opposed_iff _ _
example : probes check_e2029201b2bb_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十三条（节选）　测绘人员从事测绘活动时，应当持有国家统一规定的测绘作业证件。
阶段义务
-/
def check_7426b1d4b6c0_23 : Clause := .duty "测绘人员从事测绘活动时" "" "持有国家统一规定的测绘作业证件"
theorem rule_7426b1d4b6c0_23 (f : Key → Fact) :
    evaluate check_7426b1d4b6c0_23 f = .opposed ↔ Opposed check_7426b1d4b6c0_23 f :=
  opposed_iff _ _
example : probes check_7426b1d4b6c0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十条（节选）　在发生或者可能发生信息泄露、丢失的情况时，应当立即采取补救措施。
阶段义务
-/
def check_f0d85173c229_20 : Clause := .duty "在发生或者可能发生信息泄露、丢失的情况时" "" "立即采取补救措施"
theorem rule_f0d85173c229_20 (f : Key → Fact) :
    evaluate check_f0d85173c229_20 f = .opposed ↔ Opposed check_f0d85173c229_20 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十八条（节选）　价格变动时，应当及时调整。
阶段义务
-/
def check_f0d85173c229_28 : Clause := .duty "价格变动时" "" "及时调整"
theorem rule_f0d85173c229_28 (f : Key → Fact) :
    evaluate check_f0d85173c229_28 f = .opposed ↔ Opposed check_f0d85173c229_28 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第四十条（节选）　餐饮业的经营者承办婚宴等活动时，不得强制消费者接受其指定的服务。
阶段禁止
-/
def check_f0d85173c229_40 : Clause := .ban "餐饮业的经营者承办婚宴等活动时" "" "强制消费者接受其指定的服务"
theorem rule_f0d85173c229_40 (f : Key → Fact) :
    evaluate check_f0d85173c229_40 f = .opposed ↔ Opposed check_f0d85173c229_40 f :=
  opposed_iff _ _
example : probes check_f0d85173c229_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第十四条（节选）　价格认定机构办理价格认定事项时，应当指定两名以上价格认定人员承办。
阶段义务
-/
def check_1aced5cf45ae_14 : Clause := .duty "价格认定机构办理价格认定事项时" "" "指定两名以上价格认定人员承办"
theorem rule_1aced5cf45ae_14 (f : Key → Fact) :
    evaluate check_1aced5cf45ae_14 f = .opposed ↔ Opposed check_1aced5cf45ae_14 f :=
  opposed_iff _ _
example : probes check_1aced5cf45ae_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第七条（节选）　组织开展认定工作时，不得收取任何费用。
阶段禁止
-/
def check_8507c6f5107d_7 : Clause := .ban "组织开展认定工作时" "" "收取任何费用"
theorem rule_8507c6f5107d_7 (f : Key → Fact) :
    evaluate check_8507c6f5107d_7 f = .opposed ↔ Opposed check_8507c6f5107d_7 f :=
  opposed_iff _ _
example : probes check_8507c6f5107d_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门在规划或者审批可能影响电网设施运营的新建建筑物、构筑物时，应当征求电力管理部门及电网企业的意见。
阶段义务
-/
def check_24a561237054_27 : Clause := .duty "县级以上人民政府及其有关部门在规划或者审批可能影响电网设施运营的新建建筑物、构筑物时" "" "征求电力管理部门及电网企业的意见"
theorem rule_24a561237054_27 (f : Key → Fact) :
    evaluate check_24a561237054_27 f = .opposed ↔ Opposed check_24a561237054_27 f :=
  opposed_iff _ _
example : probes check_24a561237054_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第七条（节选）　经批准的规划需要修改时，应当按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_ae6cbba6408a_7 : Clause := .duty "经批准的规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_ae6cbba6408a_7 (f : Key → Fact) :
    evaluate check_ae6cbba6408a_7 f = .opposed ↔ Opposed check_ae6cbba6408a_7 f :=
  opposed_iff _ _
example : probes check_ae6cbba6408a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二十四条（节选）　未经信用主体书面授权，任何单位和个人不得查询其非公开的市场信用信息。
批准或同意等前提
-/
def check_8569de9331d4_24 : Clause := .ban "未经信用主体书面授权" "任何单位和个人" "查询其非公开的市场信用信息"
theorem rule_8569de9331d4_24 (f : Key → Fact) :
    evaluate check_8569de9331d4_24 f = .opposed ↔ Opposed check_8569de9331d4_24 f :=
  opposed_iff _ _
example : probes check_8569de9331d4_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十四条（节选）　自然灾害发生后，受灾地区县级以上人民政府应当为当年冬寒或者次年春荒遇到生活困难的受灾人员提供基本生活救助。
阶段义务
-/
def check_341d47226214_24 : Clause := .duty "自然灾害发生后" "受灾地区县级以上人民政府" "为当年冬寒或者次年春荒遇到生活困难的受灾人员提供基本生活救助"
theorem rule_341d47226214_24 (f : Key → Fact) :
    evaluate check_341d47226214_24 f = .opposed ↔ Opposed check_341d47226214_24 f :=
  opposed_iff _ _
example : probes check_341d47226214_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十条（节选）　住房救助对象的住房因公共利益需要被征收或者征用时，应当按照有关规定优先给予住房保障。
阶段义务
-/
def check_341d47226214_40 : Clause := .duty "住房救助对象的住房因公共利益需要被征收或者征用时" "" "按照有关规定优先给予住房保障"
theorem rule_341d47226214_40 (f : Key → Fact) :
    evaluate check_341d47226214_40 f = .opposed ↔ Opposed check_341d47226214_40 f :=
  opposed_iff _ _
example : probes check_341d47226214_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十二条（节选）　受理窗口、经办机构、民政部门在接到求助后，应当及时办理或者转交其他社会救助管理部门办理。
阶段义务
-/
def check_341d47226214_62 : Clause := .duty "受理窗口、经办机构、民政部门在接到求助后" "" "及时办理或者转交其他社会救助管理部门办理"
theorem rule_341d47226214_62 (f : Key → Fact) :
    evaluate check_341d47226214_62 f = .opposed ↔ Opposed check_341d47226214_62 f :=
  opposed_iff _ _
example : probes check_341d47226214_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十一条（节选）　红色资源管理部门和网信、公安等有关部门接到举报后，应当依法及时处理。
阶段义务
-/
def check_746700117999_11 : Clause := .duty "红色资源管理部门和网信、公安等有关部门接到举报后" "" "依法及时处理"
theorem rule_746700117999_11 (f : Key → Fact) :
    evaluate check_746700117999_11 f = .opposed ↔ Opposed check_746700117999_11 f :=
  opposed_iff _ _
example : probes check_746700117999_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十八条（节选）　统计执法监督检查人员调离统计工作岗位时，应当交回执法证。
阶段义务
-/
def check_2072d20e77dd_28 : Clause := .duty "统计执法监督检查人员调离统计工作岗位时" "" "交回执法证"
theorem rule_2072d20e77dd_28 (f : Key → Fact) :
    evaluate check_2072d20e77dd_28 f = .opposed ↔ Opposed check_2072d20e77dd_28 f :=
  opposed_iff _ _
example : probes check_2072d20e77dd_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第七条（节选）　未经批准，任何单位和个人不得举办职业学校和职业培训机构。
批准或同意等前提
-/
def check_19d7ba6ff740_7 : Clause := .ban "未经批准" "任何单位和个人" "举办职业学校和职业培训机构"
theorem rule_19d7ba6ff740_7 (f : Key → Fact) :
    evaluate check_19d7ba6ff740_7 f = .opposed ↔ Opposed check_19d7ba6ff740_7 f :=
  opposed_iff _ _
example : probes check_19d7ba6ff740_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c7104668
原文节选
第十一条（节选）　建设单位在项目竣工验收时，应当对节能审查意见的落实情况进行报送。
阶段义务
-/
def check_458f84237c09_11 : Clause := .duty "建设单位在项目竣工验收时" "" "对节能审查意见的落实情况进行报送"
theorem rule_458f84237c09_11 (f : Key → Fact) :
    evaluate check_458f84237c09_11 f = .opposed ↔ Opposed check_458f84237c09_11 f :=
  opposed_iff _ _
example : probes check_458f84237c09_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二十八条（节选）　作业活动结束后，应当限期恢复植被。
阶段义务
-/
def check_5b8b8f54d7cc_28 : Clause := .duty "作业活动结束后" "" "限期恢复植被"
theorem rule_5b8b8f54d7cc_28 (f : Key → Fact) :
    evaluate check_5b8b8f54d7cc_28 f = .opposed ↔ Opposed check_5b8b8f54d7cc_28 f :=
  opposed_iff _ _
example : probes check_5b8b8f54d7cc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第六十六条（节选）　清扫车、洒水车、垃圾运输车等在城市中心区域作业时，应当避开城市道路交通流量高峰期。
阶段义务
-/
def check_00d78b626194_66 : Clause := .duty "清扫车、洒水车、垃圾运输车等在城市中心区域作业时" "" "避开城市道路交通流量高峰期"
theorem rule_00d78b626194_66 (f : Key → Fact) :
    evaluate check_00d78b626194_66 f = .opposed ↔ Opposed check_00d78b626194_66 f :=
  opposed_iff _ _
example : probes check_00d78b626194_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五十二条（节选）　地震灾害发生后，省人民政府应当及时组织开展地震灾害损失调查评估工作。
阶段义务
-/
def check_6f8d478bc6cb_52 : Clause := .duty "地震灾害发生后" "省人民政府" "及时组织开展地震灾害损失调查评估工作"
theorem rule_6f8d478bc6cb_52 (f : Key → Fact) :
    evaluate check_6f8d478bc6cb_52 f = .opposed ↔ Opposed check_6f8d478bc6cb_52 f :=
  opposed_iff _ _
example : probes check_6f8d478bc6cb_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第五十五条（节选）　重大、较大、一般地震发生后，省人民政府应当组织有关部门和地震灾区人民政府编制地震灾后恢复重建规划。
阶段义务
-/
def check_6f8d478bc6cb_55 : Clause := .duty "重大、较大、一般地震发生后" "省人民政府" "组织有关部门和地震灾区人民政府编制地震灾后恢复重建规划"
theorem rule_6f8d478bc6cb_55 (f : Key → Fact) :
    evaluate check_6f8d478bc6cb_55 f = .opposed ↔ Opposed check_6f8d478bc6cb_55 f :=
  opposed_iff _ _
example : probes check_6f8d478bc6cb_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十二条（节选）　县级以上人民政府编制和实施国土空间规划时，应当对与非物质文化遗产代表性项目相关联的建（构）筑物、场所、遗迹、附属物及其环境采取保护措施。
阶段义务
-/
def check_3ff8b573fae6_52 : Clause := .duty "县级以上人民政府编制和实施国土空间规划时" "" "对与非物质文化遗产代表性项目相关联的建（构）筑物、场所、遗迹、附属物及其环境采取保护措施"
theorem rule_3ff8b573fae6_52 (f : Key → Fact) :
    evaluate check_3ff8b573fae6_52 f = .opposed ↔ Opposed check_3ff8b573fae6_52 f :=
  opposed_iff _ _
example : probes check_3ff8b573fae6_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第十二条（节选）　县级以上人大财政经济委员会对预算草案初步方案进行初步审查时，应当邀请部分本级人大代表、常委会组成人员、人大有关专门委员会或者常委会有关工作机构、有关专家以及利益相关方代表参加。
阶段义务
-/
def check_82d8b8c1f167_12 : Clause := .duty "县级以上人大财政经济委员会对预算草案初步方案进行初步审查时" "" "邀请部分本级人大代表、常委会组成人员、人大有关专门委员会或者常委会有关工作机构、有关专家以及利益相关方代表参加"
theorem rule_82d8b8c1f167_12 (f : Key → Fact) :
    evaluate check_82d8b8c1f167_12 f = .opposed ↔ Opposed check_82d8b8c1f167_12 f :=
  opposed_iff _ _
example : probes check_82d8b8c1f167_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第三十六条（节选）　期限届满后，应当将其从黑名单中移除。
阶段义务
-/
def check_7331dedaea1a_36 : Clause := .duty "期限届满后" "" "将其从黑名单中移除"
theorem rule_7331dedaea1a_36 (f : Key → Fact) :
    evaluate check_7331dedaea1a_36 f = .opposed ↔ Opposed check_7331dedaea1a_36 f :=
  opposed_iff _ _
example : probes check_7331dedaea1a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第十七条（节选）　鼠疫发生后，当地卫生计生行政部门应当逐级做好疫情报告工作。
阶段义务
-/
def check_56fc0a052800_17 : Clause := .duty "鼠疫发生后" "当地卫生计生行政部门" "逐级做好疫情报告工作"
theorem rule_56fc0a052800_17 (f : Key → Fact) :
    evaluate check_56fc0a052800_17 f = .opposed ↔ Opposed check_56fc0a052800_17 f :=
  opposed_iff _ _
example : probes check_56fc0a052800_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十条（节选）　未经国务院批准，不得改变保护区的性质和范围。
批准或同意等前提
-/
def check_1e1f4e18ed9e_10 : Clause := .ban "未经国务院批准" "" "改变保护区的性质和范围"
theorem rule_1e1f4e18ed9e_10 (f : Key → Fact) :
    evaluate check_1e1f4e18ed9e_10 f = .opposed ↔ Opposed check_1e1f4e18ed9e_10 f :=
  opposed_iff _ _
example : probes check_1e1f4e18ed9e_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
