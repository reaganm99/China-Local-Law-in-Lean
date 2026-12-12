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

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十条（节选）　工程建设方案未经有管辖权的人民政府水行政主管部门根据防洪要求审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_b1dc87ef592f_20 : Clause := .ban "工程建设方案未经有管辖权的人民政府水行政主管部门根据防洪要求审查同意的" "建设单位" "开工建设"
theorem rule_b1dc87ef592f_20 (f : Key → Fact) :
    evaluate check_b1dc87ef592f_20 f = .opposed ↔ Opposed check_b1dc87ef592f_20 f :=
  opposed_iff _ _
example : probes check_b1dc87ef592f_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十五条（节选）　洪水影响评价报告未经有管辖权的人民政府水行政主管部门审查批准的，建设单位不得开工建设。
条件禁止
-/
def check_b1dc87ef592f_25 : Clause := .ban "洪水影响评价报告未经有管辖权的人民政府水行政主管部门审查批准的" "建设单位" "开工建设"
theorem rule_b1dc87ef592f_25 (f : Key → Fact) :
    evaluate check_b1dc87ef592f_25 f = .opposed ↔ Opposed check_b1dc87ef592f_25 f :=
  opposed_iff _ _
example : probes check_b1dc87ef592f_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401688344f182191d
原文节选
第十九条（节选）　工会劳动法律监督委员会经调查认为用人单位存在违反劳动法律法规行为的，应当提请同级工会向用人单位发出《工会劳动法律监督意见书》。
条件义务
-/
def check_2d720dfe8d41_19 : Clause := .duty "工会劳动法律监督委员会经调查认为用人单位存在违反劳动法律法规行为的" "" "提请同级工会向用人单位发出《工会劳动法律监督意见书》"
theorem rule_2d720dfe8d41_19 (f : Key → Fact) :
    evaluate check_2d720dfe8d41_19 f = .opposed ↔ Opposed check_2d720dfe8d41_19 f :=
  opposed_iff _ _
example : probes check_2d720dfe8d41_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第三十条（节选）　有关部门发现涉黑涉恶违法犯罪线索的，应当及时移送公安机关。
条件义务
-/
def check_64f30e7d3c81_30 : Clause := .duty "有关部门发现涉黑涉恶违法犯罪线索的" "" "及时移送公安机关"
theorem rule_64f30e7d3c81_30 (f : Key → Fact) :
    evaluate check_64f30e7d3c81_30 f = .opposed ↔ Opposed check_64f30e7d3c81_30 f :=
  opposed_iff _ _
example : probes check_64f30e7d3c81_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第四十八条（节选）　志愿者参与平安建设志愿服务活动受到恐吓威胁、滋事骚扰、跟踪尾随、攻击辱骂、财产损失的，公安机关应当依法处理并采取相关保护措施。
条件义务
-/
def check_64f30e7d3c81_48 : Clause := .duty "志愿者参与平安建设志愿服务活动受到恐吓威胁、滋事骚扰、跟踪尾随、攻击辱骂、财产损失的" "公安机关" "依法处理并采取相关保护措施"
theorem rule_64f30e7d3c81_48 (f : Key → Fact) :
    evaluate check_64f30e7d3c81_48 f = .opposed ↔ Opposed check_64f30e7d3c81_48 f :=
  opposed_iff _ _
example : probes check_64f30e7d3c81_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二十八条（节选）　因总监理工程师下达错误的指令给建设、勘察、设计、施工单位造成经济损失的，监理单位应当依法承担赔偿责任。
条件义务
-/
def check_71241f330ea1_28 : Clause := .duty "因总监理工程师下达错误的指令给建设、勘察、设计、施工单位造成经济损失的" "监理单位" "依法承担赔偿责任"
theorem rule_71241f330ea1_28 (f : Key → Fact) :
    evaluate check_71241f330ea1_28 f = .opposed ↔ Opposed check_71241f330ea1_28 f :=
  opposed_iff _ _
example : probes check_71241f330ea1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十条（节选）　受理申请的人民法院不同意的，应当书面说明理由和法律依据。
条件义务
-/
def check_bc4e25ffa328_10 : Clause := .duty "受理申请的人民法院不同意的" "" "书面说明理由和法律依据"
theorem rule_bc4e25ffa328_10 (f : Key → Fact) :
    evaluate check_bc4e25ffa328_10 f = .opposed ↔ Opposed check_bc4e25ffa328_10 f :=
  opposed_iff _ _
example : probes check_bc4e25ffa328_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十七条（节选）　决定调整日期的，应当及时通知律师。
条件义务
-/
def check_bc4e25ffa328_17 : Clause := .duty "决定调整日期的" "" "及时通知律师"
theorem rule_bc4e25ffa328_17 (f : Key → Fact) :
    evaluate check_bc4e25ffa328_17 f = .opposed ↔ Opposed check_bc4e25ffa328_17 f :=
  opposed_iff _ _
example : probes check_bc4e25ffa328_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十三条（节选）　志愿服务组织接受境外经费资助的，应当依法向民政部门备案。
条件义务
-/
def check_7e0768fe959d_43 : Clause := .duty "志愿服务组织接受境外经费资助的" "" "依法向民政部门备案"
theorem rule_7e0768fe959d_43 (f : Key → Fact) :
    evaluate check_7e0768fe959d_43 f = .opposed ↔ Opposed check_7e0768fe959d_43 f :=
  opposed_iff _ _
example : probes check_7e0768fe959d_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第十九条（节选）　法律、行政法规对收集、使用数据的目的、范围有规定的，应当在法律、行政法规规定的目的和范围内收集、使用数据。
条件义务
-/
def check_85c95cf21135_19 : Clause := .duty "法律、行政法规对收集、使用数据的目的、范围有规定的" "" "在法律、行政法规规定的目的和范围内收集、使用数据"
theorem rule_85c95cf21135_19 (f : Key → Fact) :
    evaluate check_85c95cf21135_19 f = .opposed ↔ Opposed check_85c95cf21135_19 f :=
  opposed_iff _ _
example : probes check_85c95cf21135_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第九条（节选）　因特殊情况确需调整、变更的，应当按照原批准程序报批。
条件义务
-/
def check_a2d6edecef1c_9 : Clause := .duty "因特殊情况确需调整、变更的" "" "按照原批准程序报批"
theorem rule_a2d6edecef1c_9 (f : Key → Fact) :
    evaluate check_a2d6edecef1c_9 f = .opposed ↔ Opposed check_a2d6edecef1c_9 f :=
  opposed_iff _ _
example : probes check_a2d6edecef1c_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十七条（节选）　车友会、俱乐部以及其他召集旅游者的单位和个人未取得旅行社业务经营许可的，不得从事旅行社业务。
条件禁止
-/
def check_a2d6edecef1c_27 : Clause := .ban "车友会、俱乐部以及其他召集旅游者的单位和个人未取得旅行社业务经营许可的" "" "从事旅行社业务"
theorem rule_a2d6edecef1c_27 (f : Key → Fact) :
    evaluate check_a2d6edecef1c_27 f = .opposed ↔ Opposed check_a2d6edecef1c_27 f :=
  opposed_iff _ _
example : probes check_a2d6edecef1c_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十六条（节选）　所有人或者使用人向在用柴油车添加车用氮氧化物还原剂的，应当符合有关标准和要求。
条件义务
-/
def check_a72f1bb9e6b2_16 : Clause := .duty "所有人或者使用人向在用柴油车添加车用氮氧化物还原剂的" "" "符合有关标准和要求"
theorem rule_a72f1bb9e6b2_16 (f : Key → Fact) :
    evaluate check_a72f1bb9e6b2_16 f = .opposed ↔ Opposed check_a72f1bb9e6b2_16 f :=
  opposed_iff _ _
example : probes check_a72f1bb9e6b2_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第三十八条（节选）　村民委员会成员职务终止或者暂行中止的，村民委员会应当及时向乡级人民政府和县级人民政府民政部门备案。
条件义务
-/
def check_861609c9625e_38 : Clause := .duty "村民委员会成员职务终止或者暂行中止的" "村民委员会" "及时向乡级人民政府和县级人民政府民政部门备案"
theorem rule_861609c9625e_38 (f : Key → Fact) :
    evaluate check_861609c9625e_38 f = .opposed ↔ Opposed check_861609c9625e_38 f :=
  opposed_iff _ _
example : probes check_861609c9625e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第十九条（节选）　因拆迁给单位或者个人造成经济损失的，应当按照国家和省的有关规定予以补偿。
条件义务
-/
def check_b963c3a0416f_19 : Clause := .duty "因拆迁给单位或者个人造成经济损失的" "" "按照国家和省的有关规定予以补偿"
theorem rule_b963c3a0416f_19 (f : Key → Fact) :
    evaluate check_b963c3a0416f_19 f = .opposed ↔ Opposed check_b963c3a0416f_19 f :=
  opposed_iff _ _
example : probes check_b963c3a0416f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十一条（节选）　重大活动和突发事件档案以专题方式进行管理且具备建设条件的，重大活动和突发事件的办理部门应当开展档案专题数据库建设。
条件义务
-/
def check_eba6ccc7c2d7_21 : Clause := .duty "重大活动和突发事件档案以专题方式进行管理且具备建设条件的" "重大活动和突发事件的办理部门" "开展档案专题数据库建设"
theorem rule_eba6ccc7c2d7_21 (f : Key → Fact) :
    evaluate check_eba6ccc7c2d7_21 f = .opposed ↔ Opposed check_eba6ccc7c2d7_21 f :=
  opposed_iff _ _
example : probes check_eba6ccc7c2d7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十九条（节选）　发现档案安全隐患的，应当及时采取补救措施。
条件义务
-/
def check_eba6ccc7c2d7_29 : Clause := .duty "发现档案安全隐患的" "" "及时采取补救措施"
theorem rule_eba6ccc7c2d7_29 (f : Key → Fact) :
    evaluate check_eba6ccc7c2d7_29 f = .opposed ↔ Opposed check_eba6ccc7c2d7_29 f :=
  opposed_iff _ _
example : probes check_eba6ccc7c2d7_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织需要向国内外的单位或者个人赠送、交换、出售属于国家所有的档案的复制件的，应当经国家档案主管部门或者省级档案主管部门依据职权审查批准。
条件义务
-/
def check_eba6ccc7c2d7_32 : Clause := .duty "档案馆和机关、团体、企业事业单位以及其他组织需要向国内外的单位或者个人赠送、交换、出售属于国家所有的档案的复制件的" "" "经国家档案主管部门或者省级档案主管部门依据职权审查批准"
theorem rule_eba6ccc7c2d7_32 (f : Key → Fact) :
    evaluate check_eba6ccc7c2d7_32 f = .opposed ↔ Opposed check_eba6ccc7c2d7_32 f :=
  opposed_iff _ _
example : probes check_eba6ccc7c2d7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十七条（节选）　机关、团体、企业事业单位和其他组织以及公民利用国家档案馆保管的未开放档案的，应当经保管该档案的国家档案馆同意。
条件义务
-/
def check_eba6ccc7c2d7_37 : Clause := .duty "机关、团体、企业事业单位和其他组织以及公民利用国家档案馆保管的未开放档案的" "" "经保管该档案的国家档案馆同意"
theorem rule_eba6ccc7c2d7_37 (f : Key → Fact) :
    evaluate check_eba6ccc7c2d7_37 f = .opposed ↔ Opposed check_eba6ccc7c2d7_37 f :=
  opposed_iff _ _
example : probes check_eba6ccc7c2d7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五十三条（节选）　发现有档案违法行为的，应当依法予以处理。
条件义务
-/
def check_eba6ccc7c2d7_53 : Clause := .duty "发现有档案违法行为的" "" "依法予以处理"
theorem rule_eba6ccc7c2d7_53 (f : Key → Fact) :
    evaluate check_eba6ccc7c2d7_53 f = .opposed ↔ Opposed check_eba6ccc7c2d7_53 f :=
  opposed_iff _ _
example : probes check_eba6ccc7c2d7_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
原文节选
第二十五条（节选）　因特殊情况需要减少、免除当年训练任务或调整专业训练比例的，必须报经省人民政府和省军区批准。
条件义务
-/
def check_7b8bcce6671f_25 : Clause := .duty "因特殊情况需要减少、免除当年训练任务或调整专业训练比例的" "" "报经省人民政府和省军区批准"
theorem rule_7b8bcce6671f_25 (f : Key → Fact) :
    evaluate check_7b8bcce6671f_25 f = .opposed ↔ Opposed check_7b8bcce6671f_25 f :=
  opposed_iff _ _
example : probes check_7b8bcce6671f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十八条（节选）　按照合同约定由建设单位采购墙体材料、保温材料、门窗、采暖制冷系统和照明设备的，建设单位应当保证其符合施工图设计文件要求。
条件义务
-/
def check_b8f215997880_18 : Clause := .duty "按照合同约定由建设单位采购墙体材料、保温材料、门窗、采暖制冷系统和照明设备的" "建设单位" "保证其符合施工图设计文件要求"
theorem rule_b8f215997880_18 (f : Key → Fact) :
    evaluate check_b8f215997880_18 f = .opposed ↔ Opposed check_b8f215997880_18 f :=
  opposed_iff _ _
example : probes check_b8f215997880_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四十四条（节选）　民用建筑具备实行分户用热计量条件的，供热单位应当按照最终用户用热量收费。
条件义务
-/
def check_b8f215997880_44 : Clause := .duty "民用建筑具备实行分户用热计量条件的" "供热单位" "按照最终用户用热量收费"
theorem rule_b8f215997880_44 (f : Key → Fact) :
    evaluate check_b8f215997880_44 f = .opposed ↔ Opposed check_b8f215997880_44 f :=
  opposed_iff _ _
example : probes check_b8f215997880_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十一条（节选）　按照国家有关规定需要签订装饰装修管理服务协议的，应当签订协议。
条件义务
-/
def check_a922e41480ae_11 : Clause := .duty "按照国家有关规定需要签订装饰装修管理服务协议的" "" "签订协议"
theorem rule_a922e41480ae_11 (f : Key → Fact) :
    evaluate check_a922e41480ae_11 f = .opposed ↔ Opposed check_a922e41480ae_11 f :=
  opposed_iff _ _
example : probes check_a922e41480ae_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第十九条（节选）　民用机场所在地有关人民政府应当在机场净空保护区域内控制和减少易吸引鸟禽捕食、栖息、繁衍的养殖场、屠宰场、晾晒场、露天垃圾场、垃圾分拣场等，并配合民用机场运营人向机场周边村民、居民宣传放养鸟类对飞行安全的危害。
并列义务
-/
def check_31b9e74b77e8_19 : Clause := .both "民用机场所在地有关人民政府" "在机场净空保护区域内控制和减少易吸引鸟禽捕食、栖息、繁衍的养殖场、屠宰场、晾晒场、露天垃圾场、垃圾分拣场等" "配合民用机场运营人向机场周边村民、居民宣传放养鸟类对飞行安全的危害"
theorem rule_31b9e74b77e8_19 (f : Key → Fact) :
    evaluate check_31b9e74b77e8_19 f = .opposed ↔ Opposed check_31b9e74b77e8_19 f :=
  opposed_iff _ _
example : probes check_31b9e74b77e8_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第五十条（节选）　对违法行为依法需要实施行政处罚或者采取其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
条件义务
-/
def check_f6a8a87281b7_50 : Clause := .duty "对违法行为依法需要实施行政处罚或者采取其他措施的" "" "与违法行为的事实、性质、情节以及社会危害程度相当"
theorem rule_f6a8a87281b7_50 (f : Key → Fact) :
    evaluate check_f6a8a87281b7_50 f = .opposed ↔ Opposed check_f6a8a87281b7_50 f :=
  opposed_iff _ _
example : probes check_f6a8a87281b7_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第十六条（节选）　确需迁移或者撤销的，应当按照国家有关规定执行。
条件义务
-/
def check_e597296f2b7a_16 : Clause := .duty "确需迁移或者撤销的" "" "按照国家有关规定执行"
theorem rule_e597296f2b7a_16 (f : Key → Fact) :
    evaluate check_e597296f2b7a_16 f = .opposed ↔ Opposed check_e597296f2b7a_16 f :=
  opposed_iff _ _
example : probes check_e597296f2b7a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第四条（节选）　各级人民政府应当提高对水利投入的总体水平，并加大对水利工程维修、维护和管理的投入比例。
并列义务
-/
def check_7c2b09fcee1e_4 : Clause := .both "各级人民政府" "提高对水利投入的总体水平" "加大对水利工程维修、维护和管理的投入比例"
theorem rule_7c2b09fcee1e_4 (f : Key → Fact) :
    evaluate check_7c2b09fcee1e_4 f = .opposed ↔ Opposed check_7c2b09fcee1e_4 f :=
  opposed_iff _ _
example : probes check_7c2b09fcee1e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十三条（节选）　需要变更的，必须经原批准部门同意。
条件义务
-/
def check_7c2b09fcee1e_13 : Clause := .duty "需要变更的" "" "经原批准部门同意"
theorem rule_7c2b09fcee1e_13 (f : Key → Fact) :
    evaluate check_7c2b09fcee1e_13 f = .opposed ↔ Opposed check_7c2b09fcee1e_13 f :=
  opposed_iff _ _
example : probes check_7c2b09fcee1e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第二十三条（节选）　未经审定或者审定不合格的，不得使用。
条件禁止
-/
def check_27b0267123e0_23 : Clause := .ban "未经审定或者审定不合格的" "" "使用"
theorem rule_27b0267123e0_23 (f : Key → Fact) :
    evaluate check_27b0267123e0_23 f = .opposed ↔ Opposed check_27b0267123e0_23 f :=
  opposed_iff _ _
example : probes check_27b0267123e0_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十七条（节选）　被检查单位应当如实反映情况，并提供必要的资料。
并列义务
-/
def check_2fc163dd2369_57 : Clause := .both "被检查单位" "如实反映情况" "提供必要的资料"
theorem rule_2fc163dd2369_57 (f : Key → Fact) :
    evaluate check_2fc163dd2369_57 f = .opposed ↔ Opposed check_2fc163dd2369_57 f :=
  opposed_iff _ _
example : probes check_2fc163dd2369_57 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第六十一条（节选）　举报线索经查证属实的，有关部门应当按照规定对举报人给予奖励。
条件义务
-/
def check_2fc163dd2369_61 : Clause := .duty "举报线索经查证属实的" "有关部门" "按照规定对举报人给予奖励"
theorem rule_2fc163dd2369_61 (f : Key → Fact) :
    evaluate check_2fc163dd2369_61 f = .opposed ↔ Opposed check_2fc163dd2369_61 f :=
  opposed_iff _ _
example : probes check_2fc163dd2369_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第六十二条（节选）　法律规定的机关和社会组织申请负有水生态环境保护监督管理职责的部门为其提起公益诉讼提供监测数据、污染损害取证等方面协助的，负有水生态环境保护监督管理职责的部门应当予以支持。
条件义务
-/
def check_2fc163dd2369_62 : Clause := .duty "法律规定的机关和社会组织申请负有水生态环境保护监督管理职责的部门为其提起公益诉讼提供监测数据、污染损害取证等方面协助的" "负有水生态环境保护监督管理职责的部门" "予以支持"
theorem rule_2fc163dd2369_62 (f : Key → Fact) :
    evaluate check_2fc163dd2369_62 f = .opposed ↔ Opposed check_2fc163dd2369_62 f :=
  opposed_iff _ _
example : probes check_2fc163dd2369_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第五十一条（节选）　河（湖）长相关信息发生变更的，应当及时更新公示牌。
条件义务
-/
def check_35e914854612_51 : Clause := .duty "河（湖）长相关信息发生变更的" "" "及时更新公示牌"
theorem rule_35e914854612_51 (f : Key → Fact) :
    evaluate check_35e914854612_51 f = .opposed ↔ Opposed check_35e914854612_51 f :=
  opposed_iff _ _
example : probes check_35e914854612_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十一条（节选）　证件丢失或者损毁的，应当及时向公安边防机关申请补领。
条件义务
-/
def check_5fe9abf6c46b_11 : Clause := .duty "证件丢失或者损毁的" "" "及时向公安边防机关申请补领"
theorem rule_5fe9abf6c46b_11 (f : Key → Fact) :
    evaluate check_5fe9abf6c46b_11 f = .opposed ↔ Opposed check_5fe9abf6c46b_11 f :=
  opposed_iff _ _
example : probes check_5fe9abf6c46b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第三十五条（节选）　人民法院同意延期开庭的，应当及时通知法律援助人员。
条件义务
-/
def check_78fa0e06bc4f_35 : Clause := .duty "人民法院同意延期开庭的" "" "及时通知法律援助人员"
theorem rule_78fa0e06bc4f_35 (f : Key → Fact) :
    evaluate check_78fa0e06bc4f_35 f = .opposed ↔ Opposed check_78fa0e06bc4f_35 f :=
  opposed_iff _ _
example : probes check_78fa0e06bc4f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第四十二条（节选）　受援人反映情况属实的，法律援助机构应当按照有关规定更换法律援助人员。
条件义务
-/
def check_78fa0e06bc4f_42 : Clause := .duty "受援人反映情况属实的" "法律援助机构" "按照有关规定更换法律援助人员"
theorem rule_78fa0e06bc4f_42 (f : Key → Fact) :
    evaluate check_78fa0e06bc4f_42 f = .opposed ↔ Opposed check_78fa0e06bc4f_42 f :=
  opposed_iff _ _
example : probes check_78fa0e06bc4f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第二十七条（节选）　有关部门、单位应当制定领导干部学法用法个性清单，并动态调整。
并列义务
-/
def check_413d8c4abd9b_27 : Clause := .both "有关部门、单位" "制定领导干部学法用法个性清单" "动态调整"
theorem rule_413d8c4abd9b_27 (f : Key → Fact) :
    evaluate check_413d8c4abd9b_27 f = .opposed ↔ Opposed check_413d8c4abd9b_27 f :=
  opposed_iff _ _
example : probes check_413d8c4abd9b_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十六条（节选）　经审查同意的，自然资源主管部门应当以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求。
条件义务
-/
def check_cd176c1254da_26 : Clause := .duty "经审查同意的" "自然资源主管部门" "以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求"
theorem rule_cd176c1254da_26 (f : Key → Fact) :
    evaluate check_cd176c1254da_26 f = .opposed ↔ Opposed check_cd176c1254da_26 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十八条（节选）　确需复制、转让、转借测绘成果的，应当取得该测绘成果提供部门或者权利人书面同意。
条件义务
-/
def check_cd176c1254da_28 : Clause := .duty "确需复制、转让、转借测绘成果的" "" "取得该测绘成果提供部门或者权利人书面同意"
theorem rule_cd176c1254da_28 (f : Key → Fact) :
    evaluate check_cd176c1254da_28 f = .opposed ↔ Opposed check_cd176c1254da_28 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第三十八条（节选）　确需建设的，建设单位应当按照国家有关规定报国务院自然资源主管部门或者省人民政府自然资源主管部门备案。
条件义务
-/
def check_cd176c1254da_38 : Clause := .duty "确需建设的" "建设单位" "按照国家有关规定报国务院自然资源主管部门或者省人民政府自然资源主管部门备案"
theorem rule_cd176c1254da_38 (f : Key → Fact) :
    evaluate check_cd176c1254da_38 f = .opposed ↔ Opposed check_cd176c1254da_38 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第三十九条（节选）　县级以上人民政府自然资源主管部门应当按照规定检查和维护永久性测量标志，并建立健全测量标志保护档案。
并列义务
-/
def check_cd176c1254da_39 : Clause := .both "县级以上人民政府自然资源主管部门" "按照规定检查和维护永久性测量标志" "建立健全测量标志保护档案"
theorem rule_cd176c1254da_39 (f : Key → Fact) :
    evaluate check_cd176c1254da_39 f = .opposed ↔ Opposed check_cd176c1254da_39 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第四十二条（节选）　工程建设单位应当承担永久性测量标志迁建所需的费用，并协助做好重建永久性测量标志的相关工作。
并列义务
-/
def check_cd176c1254da_42 : Clause := .both "工程建设单位" "承担永久性测量标志迁建所需的费用" "协助做好重建永久性测量标志的相关工作"
theorem rule_cd176c1254da_42 (f : Key → Fact) :
    evaluate check_cd176c1254da_42 f = .opposed ↔ Opposed check_cd176c1254da_42 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第四十四条（节选）　测绘项目所在地的自然资源主管部门应当按规定对测绘项目备案，并为测绘单位提供便利服务。
并列义务
-/
def check_cd176c1254da_44 : Clause := .both "测绘项目所在地的自然资源主管部门" "按规定对测绘项目备案" "为测绘单位提供便利服务"
theorem rule_cd176c1254da_44 (f : Key → Fact) :
    evaluate check_cd176c1254da_44 f = .opposed ↔ Opposed check_cd176c1254da_44 f :=
  opposed_iff _ _
example : probes check_cd176c1254da_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十六条（节选）　转让海域使用权的，应当符合法律、行政法规规定的条件。
条件义务
-/
def check_67c069c82dd8_26 : Clause := .duty "转让海域使用权的" "" "符合法律、行政法规规定的条件"
theorem rule_67c069c82dd8_26 (f : Key → Fact) :
    evaluate check_67c069c82dd8_26 f = .opposed ↔ Opposed check_67c069c82dd8_26 f :=
  opposed_iff _ _
example : probes check_67c069c82dd8_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十三条（节选）　进行海上堤坝、跨海桥梁、海上娱乐及运动、景观开发工程建设的，应当采取有效措施防止对海岸的侵蚀或者淤积。
条件义务
-/
def check_67c069c82dd8_33 : Clause := .duty "进行海上堤坝、跨海桥梁、海上娱乐及运动、景观开发工程建设的" "" "采取有效措施防止对海岸的侵蚀或者淤积"
theorem rule_67c069c82dd8_33 (f : Key → Fact) :
    evaluate check_67c069c82dd8_33 f = .opposed ↔ Opposed check_67c069c82dd8_33 f :=
  opposed_iff _ _
example : probes check_67c069c82dd8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五条（节选）　县级以上人民政府及其有关行政部门应当支持消费者权益保护委员会履行法定职责，并给予必要的经费等支持。
并列义务
-/
def check_e832468b6ebf_5 : Clause := .both "县级以上人民政府及其有关行政部门" "支持消费者权益保护委员会履行法定职责" "给予必要的经费等支持"
theorem rule_e832468b6ebf_5 (f : Key → Fact) :
    evaluate check_e832468b6ebf_5 f = .opposed ↔ Opposed check_e832468b6ebf_5 f :=
  opposed_iff _ _
example : probes check_e832468b6ebf_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十八条（节选）　金融机构对非本机构工作人员在其营业场所内从事宣传推介、销售等活动侵害消费者合法权益的，应当承担法律责任。
条件义务
-/
def check_e832468b6ebf_38 : Clause := .duty "金融机构对非本机构工作人员在其营业场所内从事宣传推介、销售等活动侵害消费者合法权益的" "" "承担法律责任"
theorem rule_e832468b6ebf_38 (f : Key → Fact) :
    evaluate check_e832468b6ebf_38 f = .opposed ↔ Opposed check_e832468b6ebf_38 f :=
  opposed_iff _ _
example : probes check_e832468b6ebf_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第四十一条（节选）　公用事业服务经营者提供升级服务项目的，应当保证提供基础服务项目。
条件义务
-/
def check_e832468b6ebf_41 : Clause := .duty "公用事业服务经营者提供升级服务项目的" "" "保证提供基础服务项目"
theorem rule_e832468b6ebf_41 (f : Key → Fact) :
    evaluate check_e832468b6ebf_41 f = .opposed ↔ Opposed check_e832468b6ebf_41 f :=
  opposed_iff _ _
example : probes check_e832468b6ebf_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十四条（节选）　消费者向有关行政部门、消费者权益保护委员会投诉的，应当提供真实身份信息和联系方式。
条件义务
-/
def check_e832468b6ebf_54 : Clause := .duty "消费者向有关行政部门、消费者权益保护委员会投诉的" "" "提供真实身份信息和联系方式"
theorem rule_e832468b6ebf_54 (f : Key → Fact) :
    evaluate check_e832468b6ebf_54 f = .opposed ↔ Opposed check_e832468b6ebf_54 f :=
  opposed_iff _ _
example : probes check_e832468b6ebf_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十条（节选）　未经审查或者审查不合格的，不得施工。
条件禁止
-/
def check_7f6d626aee9b_30 : Clause := .ban "未经审查或者审查不合格的" "" "施工"
theorem rule_7f6d626aee9b_30 (f : Key → Fact) :
    evaluate check_7f6d626aee9b_30 f = .opposed ↔ Opposed check_7f6d626aee9b_30 f :=
  opposed_iff _ _
example : probes check_7f6d626aee9b_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十六条（节选）　燃气经营者接到单位或者个人报告燃气安全事故隐患的，应当立即组织排除隐患。
条件义务
-/
def check_7f6d626aee9b_46 : Clause := .duty "燃气经营者接到单位或者个人报告燃气安全事故隐患的" "" "立即组织排除隐患"
theorem rule_7f6d626aee9b_46 (f : Key → Fact) :
    evaluate check_7f6d626aee9b_46 f = .opposed ↔ Opposed check_7f6d626aee9b_46 f :=
  opposed_iff _ _
example : probes check_7f6d626aee9b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第六十五条（节选）　火灾隐患消除的，消防救援机构应当依法作出解除查封决定。
条件义务
-/
def check_7f6d626aee9b_65 : Clause := .duty "火灾隐患消除的" "消防救援机构" "依法作出解除查封决定"
theorem rule_7f6d626aee9b_65 (f : Key → Fact) :
    evaluate check_7f6d626aee9b_65 f = .opposed ↔ Opposed check_7f6d626aee9b_65 f :=
  opposed_iff _ _
example : probes check_7f6d626aee9b_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第十七条（节选）　需要提出机关配合的，提出机关应当配合。
条件义务
-/
def check_a2ba1dbb9968_17 : Clause := .duty "需要提出机关配合的" "提出机关" "配合"
theorem rule_a2ba1dbb9968_17 (f : Key → Fact) :
    evaluate check_a2ba1dbb9968_17 f = .opposed ↔ Opposed check_a2ba1dbb9968_17 f :=
  opposed_iff _ _
example : probes check_a2ba1dbb9968_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二十一条（节选）　进口、出口水产苗种、亲体以及从境外引进水生生物物种的，应当经省人民政府渔业行政主管部门审批。
条件义务
-/
def check_02a90266dee8_21 : Clause := .duty "进口、出口水产苗种、亲体以及从境外引进水生生物物种的" "" "经省人民政府渔业行政主管部门审批"
theorem rule_02a90266dee8_21 (f : Key → Fact) :
    evaluate check_02a90266dee8_21 f = .opposed ↔ Opposed check_02a90266dee8_21 f :=
  opposed_iff _ _
example : probes check_02a90266dee8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第二十六条（节选）　未取得捕捞许可证的，不得从事捕捞作业。
条件禁止
-/
def check_02a90266dee8_26 : Clause := .ban "未取得捕捞许可证的" "" "从事捕捞作业"
theorem rule_02a90266dee8_26 (f : Key → Fact) :
    evaluate check_02a90266dee8_26 f = .opposed ↔ Opposed check_02a90266dee8_26 f :=
  opposed_iff _ _
example : probes check_02a90266dee8_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十一条（节选）　制造、改造、购置海洋捕捞渔业船舶的，应当按照国家有关规定取得渔业船网工具指标批准书。
条件义务
-/
def check_aadfa7586b43_11 : Clause := .duty "制造、改造、购置海洋捕捞渔业船舶的" "" "按照国家有关规定取得渔业船网工具指标批准书"
theorem rule_aadfa7586b43_11 (f : Key → Fact) :
    evaluate check_aadfa7586b43_11 f = .opposed ↔ Opposed check_aadfa7586b43_11 f :=
  opposed_iff _ _
example : probes check_aadfa7586b43_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十七条（节选）　制造、改造渔业船舶的，应当在开工制造、改造前由渔业船舶所有者或者经营者依法向渔业船舶检验机构申报初次检验。
条件义务
-/
def check_aadfa7586b43_17 : Clause := .duty "制造、改造渔业船舶的" "" "在开工制造、改造前由渔业船舶所有者或者经营者依法向渔业船舶检验机构申报初次检验"
theorem rule_aadfa7586b43_17 (f : Key → Fact) :
    evaluate check_aadfa7586b43_17 f = .opposed ↔ Opposed check_aadfa7586b43_17 f :=
  opposed_iff _ _
example : probes check_aadfa7586b43_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十三条（节选）　渔业船舶的证书、证件因故损毁或者遗失的，船舶所有者或者经营者应当按照国家有关规定办理补办手续。
条件义务
-/
def check_aadfa7586b43_23 : Clause := .duty "渔业船舶的证书、证件因故损毁或者遗失的" "船舶所有者或者经营者" "按照国家有关规定办理补办手续"
theorem rule_aadfa7586b43_23 (f : Key → Fact) :
    evaluate check_aadfa7586b43_23 f = .opposed ↔ Opposed check_aadfa7586b43_23 f :=
  opposed_iff _ _
example : probes check_aadfa7586b43_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第十七条（节选）　港口所在地设区的市人民政府港口行政管理部门应当征求本级人民政府有关部门和海事管理机构的意见，并自受理申请之日起二十个工作日内报省人民政府交通运输主管部门。
并列义务
-/
def check_eec7fa385f1c_17 : Clause := .both "港口所在地设区的市人民政府港口行政管理部门" "征求本级人民政府有关部门和海事管理机构的意见" "自受理申请之日起二十个工作日内报省人民政府交通运输主管部门"
theorem rule_eec7fa385f1c_17 (f : Key → Fact) :
    evaluate check_eec7fa385f1c_17 f = .opposed ↔ Opposed check_eec7fa385f1c_17 f :=
  opposed_iff _ _
example : probes check_eec7fa385f1c_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十一条（节选）　确实无法避开主要水生生物保护区域或者对水生生物造成不利影响的，应当采取保护、修复和补偿等措施。
条件义务
-/
def check_abfd3a490c9c_11 : Clause := .duty "确实无法避开主要水生生物保护区域或者对水生生物造成不利影响的" "" "采取保护、修复和补偿等措施"
theorem rule_abfd3a490c9c_11 (f : Key → Fact) :
    evaluate check_abfd3a490c9c_11 f = .opposed ↔ Opposed check_abfd3a490c9c_11 f :=
  opposed_iff _ _
example : probes check_abfd3a490c9c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第四十七条（节选）　举报人实名举报并提供有效联系方式的，处理举报事项的部门应当及时反馈处理结果等情况。
条件义务
-/
def check_abfd3a490c9c_47 : Clause := .duty "举报人实名举报并提供有效联系方式的" "处理举报事项的部门" "及时反馈处理结果等情况"
theorem rule_abfd3a490c9c_47 (f : Key → Fact) :
    evaluate check_abfd3a490c9c_47 f = .opposed ↔ Opposed check_abfd3a490c9c_47 f :=
  opposed_iff _ _
example : probes check_abfd3a490c9c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第十四条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_b321c6bf1871_14 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_b321c6bf1871_14 (f : Key → Fact) :
    evaluate check_b321c6bf1871_14 f = .opposed ↔ Opposed check_b321c6bf1871_14 f :=
  opposed_iff _ _
example : probes check_b321c6bf1871_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第二十一条（节选）　设区的市、县（市）人民政府应当授权有关部门作为实施机构负责管道燃气特许经营有关实施工作，并明确具体授权范围。
并列义务
-/
def check_b321c6bf1871_21 : Clause := .both "设区的市、县（市）人民政府" "授权有关部门作为实施机构负责管道燃气特许经营有关实施工作" "明确具体授权范围"
theorem rule_b321c6bf1871_21 (f : Key → Fact) :
    evaluate check_b321c6bf1871_21 f = .opposed ↔ Opposed check_b321c6bf1871_21 f :=
  opposed_iff _ _
example : probes check_b321c6bf1871_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第十三条（节选）　有关部门应当对垃圾、粪便及时清运，并逐步做到垃圾、粪便的无害化处理和综合利用。
并列义务
-/
def check_b40629d06a8d_13 : Clause := .both "有关部门" "对垃圾、粪便及时清运" "逐步做到垃圾、粪便的无害化处理和综合利用"
theorem rule_b40629d06a8d_13 (f : Key → Fact) :
    evaluate check_b40629d06a8d_13 f = .opposed ↔ Opposed check_b40629d06a8d_13 f :=
  opposed_iff _ _
example : probes check_b40629d06a8d_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第四十一条（节选）　医疗机构应当建立科室和医师临床用血评价及公示制度，并将临床用血情况纳入科室和医务人员工作考核指标体系。
并列义务
-/
def check_f605177db084_41 : Clause := .both "医疗机构" "建立科室和医师临床用血评价及公示制度" "将临床用血情况纳入科室和医务人员工作考核指标体系"
theorem rule_f605177db084_41 (f : Key → Fact) :
    evaluate check_f605177db084_41 f = .opposed ↔ Opposed check_f605177db084_41 f :=
  opposed_iff _ _
example : probes check_f605177db084_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第四十五条（节选）　企业事业单位应当依法制定突发环境事件应急预案，并报生态环境主管部门和有关部门备案。
并列义务
-/
def check_11bc839b1335_45 : Clause := .both "企业事业单位" "依法制定突发环境事件应急预案" "报生态环境主管部门和有关部门备案"
theorem rule_11bc839b1335_45 (f : Key → Fact) :
    evaluate check_11bc839b1335_45 f = .opposed ↔ Opposed check_11bc839b1335_45 f :=
  opposed_iff _ _
example : probes check_11bc839b1335_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第四十六条（节选）　各县（市、区）人民政府应当制定本级管控方案，并组织实施。
并列义务
-/
def check_11bc839b1335_46 : Clause := .both "各县（市、区）人民政府" "制定本级管控方案" "组织实施"
theorem rule_11bc839b1335_46 (f : Key → Fact) :
    evaluate check_11bc839b1335_46 f = .opposed ↔ Opposed check_11bc839b1335_46 f :=
  opposed_iff _ _
example : probes check_11bc839b1335_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第五十一条（节选）　设置入海排污口或者向海域排放陆源污染物的，应当符合海洋功能区划和海洋生态环境保护规划。
条件义务
-/
def check_11bc839b1335_51 : Clause := .duty "设置入海排污口或者向海域排放陆源污染物的" "" "符合海洋功能区划和海洋生态环境保护规划"
theorem rule_11bc839b1335_51 (f : Key → Fact) :
    evaluate check_11bc839b1335_51 f = .opposed ↔ Opposed check_11bc839b1335_51 f :=
  opposed_iff _ _
example : probes check_11bc839b1335_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第二十二条（节选）　电信业务经营者需要进入设置电信设施的场所进行电信设施维护、管理和保护活动的，该场所的所有者或者管理者应当给予配合。
条件义务
-/
def check_a9ba5b68939c_22 : Clause := .duty "电信业务经营者需要进入设置电信设施的场所进行电信设施维护、管理和保护活动的" "该场所的所有者或者管理者" "给予配合"
theorem rule_a9ba5b68939c_22 (f : Key → Fact) :
    evaluate check_a9ba5b68939c_22 f = .opposed ↔ Opposed check_a9ba5b68939c_22 f :=
  opposed_iff _ _
example : probes check_a9ba5b68939c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第二十一条（节选）　对于不实行土地征收给有关当事人合法权益造成损失的，电力建设单位应当依法给予补偿。
条件义务
-/
def check_7cba8fe9d43a_21 : Clause := .duty "对于不实行土地征收给有关当事人合法权益造成损失的" "电力建设单位" "依法给予补偿"
theorem rule_7cba8fe9d43a_21 (f : Key → Fact) :
    evaluate check_7cba8fe9d43a_21 f = .opposed ↔ Opposed check_7cba8fe9d43a_21 f :=
  opposed_iff _ _
example : probes check_7cba8fe9d43a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第四十九条（节选）　供电企业发现重要电力用户未采取应急安全保护措施或者存在其他用电安全隐患的，应当书面告知用户并督促整改。
条件义务
-/
def check_7cba8fe9d43a_49 : Clause := .duty "供电企业发现重要电力用户未采取应急安全保护措施或者存在其他用电安全隐患的" "" "书面告知用户并督促整改"
theorem rule_7cba8fe9d43a_49 (f : Key → Fact) :
    evaluate check_7cba8fe9d43a_49 f = .opposed ↔ Opposed check_7cba8fe9d43a_49 f :=
  opposed_iff _ _
example : probes check_7cba8fe9d43a_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第十条（节选）　通过电子商务平台进行销售的，应当在披露的商品信息中包含强制性产品认证的相关信息。
条件义务
-/
def check_5929cc01053f_10 : Clause := .duty "通过电子商务平台进行销售的" "" "在披露的商品信息中包含强制性产品认证的相关信息"
theorem rule_5929cc01053f_10 (f : Key → Fact) :
    evaluate check_5929cc01053f_10 f = .opposed ↔ Opposed check_5929cc01053f_10 f :=
  opposed_iff _ _
example : probes check_5929cc01053f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十条（节选）　号牌丢失或者毁损的，电动自行车所有人应当向登记地公安机关交通管理部门申请补领或者换领。
条件义务
-/
def check_5929cc01053f_20 : Clause := .duty "号牌丢失或者毁损的" "电动自行车所有人" "向登记地公安机关交通管理部门申请补领或者换领"
theorem rule_5929cc01053f_20 (f : Key → Fact) :
    evaluate check_5929cc01053f_20 f = .opposed ↔ Opposed check_5929cc01053f_20 f :=
  opposed_iff _ _
example : probes check_5929cc01053f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第九条（节选）　设区的市人民政府应当将其确定的畜禽定点屠宰厂（点）名单及时向社会公布，并报省人民政府备案。
并列义务
-/
def check_66b50374a6d6_9 : Clause := .both "设区的市人民政府" "将其确定的畜禽定点屠宰厂（点）名单及时向社会公布" "报省人民政府备案"
theorem rule_66b50374a6d6_9 (f : Key → Fact) :
    evaluate check_66b50374a6d6_9 f = .opposed ↔ Opposed check_66b50374a6d6_9 f :=
  opposed_iff _ _
example : probes check_66b50374a6d6_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第十一条（节选）　未完成的，应当核减其勘查面积。
条件义务
-/
def check_b5e7776a47e1_11 : Clause := .duty "未完成的" "" "核减其勘查面积"
theorem rule_b5e7776a47e1_11 (f : Key → Fact) :
    evaluate check_b5e7776a47e1_11 f = .opposed ↔ Opposed check_b5e7776a47e1_11 f :=
  opposed_iff _ _
example : probes check_b5e7776a47e1_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十四条（节选）　采矿权人需要变更矿区范围、开采矿种和方式、企业名称、法定代表人以及经批准转让采矿权等事项的，必须向原颁发采矿许可证的机关办理变更登记手续。
条件义务
-/
def check_b5e7776a47e1_24 : Clause := .duty "采矿权人需要变更矿区范围、开采矿种和方式、企业名称、法定代表人以及经批准转让采矿权等事项的" "" "向原颁发采矿许可证的机关办理变更登记手续"
theorem rule_b5e7776a47e1_24 (f : Key → Fact) :
    evaluate check_b5e7776a47e1_24 f = .opposed ↔ Opposed check_b5e7776a47e1_24 f :=
  opposed_iff _ _
example : probes check_b5e7776a47e1_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第四十七条（节选）　信用主体向省社会信用信息管理机构申请删除其表彰奖励、志愿服务和慈善捐赠等信息的，省社会信用信息管理机构应当及时删除。
条件义务
-/
def check_c80fa973b298_47 : Clause := .duty "信用主体向省社会信用信息管理机构申请删除其表彰奖励、志愿服务和慈善捐赠等信息的" "省社会信用信息管理机构" "及时删除"
theorem rule_c80fa973b298_47 (f : Key → Fact) :
    evaluate check_c80fa973b298_47 f = .opposed ↔ Opposed check_c80fa973b298_47 f :=
  opposed_iff _ _
example : probes check_c80fa973b298_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第二十五条（节选）　处于非义务教育阶段的社区矫正对象有继续就学意愿的，教育部门应当予以鼓励和支持。
条件义务
-/
def check_6a4ee9848080_25 : Clause := .duty "处于非义务教育阶段的社区矫正对象有继续就学意愿的" "教育部门" "予以鼓励和支持"
theorem rule_6a4ee9848080_25 (f : Key → Fact) :
    evaluate check_6a4ee9848080_25 f = .opposed ↔ Opposed check_6a4ee9848080_25 f :=
  opposed_iff _ _
example : probes check_6a4ee9848080_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第八条（节选）　各级人民政府应当对志愿人员进行指导、培训，并提供必要的工作条件。
并列义务
-/
def check_4797477adf6c_8 : Clause := .both "各级人民政府" "对志愿人员进行指导、培训" "提供必要的工作条件"
theorem rule_4797477adf6c_8 (f : Key → Fact) :
    evaluate check_4797477adf6c_8 f = .opposed ↔ Opposed check_4797477adf6c_8 f :=
  opposed_iff _ _
example : probes check_4797477adf6c_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十条（节选）　单位和个人持有国家尚未登记保存的农作物种质资源的，应当按照国家有关规定送交国家种质资源库（圃）登记保存。
条件义务
-/
def check_072129e34398_10 : Clause := .duty "单位和个人持有国家尚未登记保存的农作物种质资源的" "" "按照国家有关规定送交国家种质资源库（圃）登记保存"
theorem rule_072129e34398_10 (f : Key → Fact) :
    evaluate check_072129e34398_10 f = .opposed ↔ Opposed check_072129e34398_10 f :=
  opposed_iff _ _
example : probes check_072129e34398_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第十四条（节选）　因科研等特殊情况需要采集或者采伐的，应当经国务院或者省人民政府农业农村、林业草原主管部门批准。
条件义务
-/
def check_072129e34398_14 : Clause := .duty "因科研等特殊情况需要采集或者采伐的" "" "经国务院或者省人民政府农业农村、林业草原主管部门批准"
theorem rule_072129e34398_14 (f : Key → Fact) :
    evaluate check_072129e34398_14 f = .opposed ↔ Opposed check_072129e34398_14 f :=
  opposed_iff _ _
example : probes check_072129e34398_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十八条（节选）　开展品种试验和测定的单位应当具备国家和本省规定的条件和能力，并对数据的真实性负责。
并列义务
-/
def check_072129e34398_28 : Clause := .both "开展品种试验和测定的单位" "具备国家和本省规定的条件和能力" "对数据的真实性负责"
theorem rule_072129e34398_28 (f : Key → Fact) :
    evaluate check_072129e34398_28 f = .opposed ↔ Opposed check_072129e34398_28 f :=
  opposed_iff _ _
example : probes check_072129e34398_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十九条（节选）　省人民政府农业农村、林业草原主管部门应当按照市场需求确定推广品种，并向社会发布。
并列义务
-/
def check_072129e34398_29 : Clause := .both "省人民政府农业农村、林业草原主管部门" "按照市场需求确定推广品种" "向社会发布"
theorem rule_072129e34398_29 (f : Key → Fact) :
    evaluate check_072129e34398_29 f = .opposed ↔ Opposed check_072129e34398_29 f :=
  opposed_iff _ _
example : probes check_072129e34398_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第四十条（节选）　通过协议定价的，应当在本单位公示科技成果名称和拟交易价格。
条件义务
-/
def check_cbd3cffa2f55_40 : Clause := .duty "通过协议定价的" "" "在本单位公示科技成果名称和拟交易价格"
theorem rule_cbd3cffa2f55_40 (f : Key → Fact) :
    evaluate check_cbd3cffa2f55_40 f = .opposed ↔ Opposed check_cbd3cffa2f55_40 f :=
  opposed_iff _ _
example : probes check_cbd3cffa2f55_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第六十一条（节选）　在省内设立科学技术研究开发机构、科技成果中试孵化和产业基地的，应当按规定在资金等方面给予支持。
条件义务
-/
def check_cbd3cffa2f55_61 : Clause := .duty "在省内设立科学技术研究开发机构、科技成果中试孵化和产业基地的" "" "按规定在资金等方面给予支持"
theorem rule_cbd3cffa2f55_61 (f : Key → Fact) :
    evaluate check_cbd3cffa2f55_61 f = .opposed ↔ Opposed check_cbd3cffa2f55_61 f :=
  opposed_iff _ _
example : probes check_cbd3cffa2f55_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十二条（节选）　委托出租、承租的，应当包含受托人的姓名、有效身份证件的种类和号码、联系方式。
条件义务
-/
def check_4158a3f5597b_12 : Clause := .duty "委托出租、承租的" "" "包含受托人的姓名、有效身份证件的种类和号码、联系方式"
theorem rule_4158a3f5597b_12 (f : Key → Fact) :
    evaluate check_4158a3f5597b_12 f = .opposed ↔ Opposed check_4158a3f5597b_12 f :=
  opposed_iff _ _
example : probes check_4158a3f5597b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第二十一条（节选）　供电、供水、燃气经营企业发现租赁房屋安全隐患的，应当告知出租人或者承租人及时采取措施消除隐患。
条件义务
-/
def check_4158a3f5597b_21 : Clause := .duty "供电、供水、燃气经营企业发现租赁房屋安全隐患的" "" "告知出租人或者承租人及时采取措施消除隐患"
theorem rule_4158a3f5597b_21 (f : Key → Fact) :
    evaluate check_4158a3f5597b_21 f = .opposed ↔ Opposed check_4158a3f5597b_21 f :=
  opposed_iff _ _
example : probes check_4158a3f5597b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第十四条（节选）　经评估认为需要修改的，应当及时修订。
条件义务
-/
def check_1479882e7e1d_14 : Clause := .duty "经评估认为需要修改的" "" "及时修订"
theorem rule_1479882e7e1d_14 (f : Key → Fact) :
    evaluate check_1479882e7e1d_14 f = .opposed ↔ Opposed check_1479882e7e1d_14 f :=
  opposed_iff _ _
example : probes check_1479882e7e1d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三十四条（节选）　突发事件由上级人民政府组织处置的，事发地人民政府应当做好先期处置工作。
条件义务
-/
def check_1479882e7e1d_34 : Clause := .duty "突发事件由上级人民政府组织处置的" "事发地人民政府" "做好先期处置工作"
theorem rule_1479882e7e1d_34 (f : Key → Fact) :
    evaluate check_1479882e7e1d_34 f = .opposed ↔ Opposed check_1479882e7e1d_34 f :=
  opposed_iff _ _
example : probes check_1479882e7e1d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三十八条（节选）　财产被征用或者征用后毁损、灭失的，应当依法给予补偿。
条件义务
-/
def check_1479882e7e1d_38 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "依法给予补偿"
theorem rule_1479882e7e1d_38 (f : Key → Fact) :
    evaluate check_1479882e7e1d_38 f = .opposed ↔ Opposed check_1479882e7e1d_38 f :=
  opposed_iff _ _
example : probes check_1479882e7e1d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第十条（节选）　统计资料能够通过行政记录取得的，不得组织实施调查。
条件禁止
-/
def check_874a5b5acecb_10 : Clause := .ban "统计资料能够通过行政记录取得的" "" "组织实施调查"
theorem rule_874a5b5acecb_10 (f : Key → Fact) :
    evaluate check_874a5b5acecb_10 f = .opposed ↔ Opposed check_874a5b5acecb_10 f :=
  opposed_iff _ _
example : probes check_874a5b5acecb_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十二条（节选）　因特殊情况确需变更的，应当依照法律规定办理审批手续。
条件义务
-/
def check_9227b2ae6c0c_22 : Clause := .duty "因特殊情况确需变更的" "" "依照法律规定办理审批手续"
theorem rule_9227b2ae6c0c_22 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_22 f = .opposed ↔ Opposed check_9227b2ae6c0c_22 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十一条（节选）　城市围栏、墙体以及高架道路、轨道交通等市政公用设施适宜采取垂直绿化的，应当实施垂直绿化。
条件义务
-/
def check_9227b2ae6c0c_31 : Clause := .duty "城市围栏、墙体以及高架道路、轨道交通等市政公用设施适宜采取垂直绿化的" "" "实施垂直绿化"
theorem rule_9227b2ae6c0c_31 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_31 f = .opposed ↔ Opposed check_9227b2ae6c0c_31 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十五条（节选）　为保证管线的安全使用需要修剪树木的，应当按照兼顾管线安全使用和树木正常生长的原则进行修剪。
条件义务
-/
def check_9227b2ae6c0c_35 : Clause := .duty "为保证管线的安全使用需要修剪树木的" "" "按照兼顾管线安全使用和树木正常生长的原则进行修剪"
theorem rule_9227b2ae6c0c_35 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_35 f = .opposed ↔ Opposed check_9227b2ae6c0c_35 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十六条（节选）　其他人员自愿参加义务植树的，应当予以鼓励。
条件义务
-/
def check_9227b2ae6c0c_36 : Clause := .duty "其他人员自愿参加义务植树的" "" "予以鼓励"
theorem rule_9227b2ae6c0c_36 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_36 f = .opposed ↔ Opposed check_9227b2ae6c0c_36 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第四十四条（节选）　新建、改建、扩建建设工程项目影响古树名木生长的，应当采取避让和保护措施。
条件义务
-/
def check_9227b2ae6c0c_44 : Clause := .duty "新建、改建、扩建建设工程项目影响古树名木生长的" "" "采取避让和保护措施"
theorem rule_9227b2ae6c0c_44 (f : Key → Fact) :
    evaluate check_9227b2ae6c0c_44 f = .opposed ↔ Opposed check_9227b2ae6c0c_44 f :=
  opposed_iff _ _
example : probes check_9227b2ae6c0c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第十九条（节选）　老年人按照规定申请将户口迁移到其配偶或者赡养人常住户口所在地的，公安机关应当依法为其办理户口迁移手续。
条件义务
-/
def check_278e2a2c3dd0_19 : Clause := .duty "老年人按照规定申请将户口迁移到其配偶或者赡养人常住户口所在地的" "公安机关" "依法为其办理户口迁移手续"
theorem rule_278e2a2c3dd0_19 (f : Key → Fact) :
    evaluate check_278e2a2c3dd0_19 f = .opposed ↔ Opposed check_278e2a2c3dd0_19 f :=
  opposed_iff _ _
example : probes check_278e2a2c3dd0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第五十一条（节选）　未充分利用的，应当相应核减其取水许可量。
条件义务
-/
def check_353a25516855_51 : Clause := .duty "未充分利用的" "" "相应核减其取水许可量"
theorem rule_353a25516855_51 (f : Key → Fact) :
    evaluate check_353a25516855_51 f = .opposed ↔ Opposed check_353a25516855_51 f :=
  opposed_iff _ _
example : probes check_353a25516855_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第十八条（节选）　依照法律、行政法规收取费用的，应当按照公布的法定项目和标准收费。
条件义务
-/
def check_2575c7f92102_18 : Clause := .duty "依照法律、行政法规收取费用的" "" "按照公布的法定项目和标准收费"
theorem rule_2575c7f92102_18 (f : Key → Fact) :
    evaluate check_2575c7f92102_18 f = .opposed ↔ Opposed check_2575c7f92102_18 f :=
  opposed_iff _ _
example : probes check_2575c7f92102_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第二十二条（节选）　机关、群团组织、事业单位接收安置转业军官、安排工作的军士和义务兵的，应当按照国家有关规定给予编制保障。
条件义务
-/
def check_9542cafb405c_22 : Clause := .duty "机关、群团组织、事业单位接收安置转业军官、安排工作的军士和义务兵的" "" "按照国家有关规定给予编制保障"
theorem rule_9542cafb405c_22 (f : Key → Fact) :
    evaluate check_9542cafb405c_22 f = .opposed ↔ Opposed check_9542cafb405c_22 f :=
  opposed_iff _ _
example : probes check_9542cafb405c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第四十七条（节选）　用人单位应当依法为退役军人办理社会保险登记手续，并按时足额缴纳社会保险费。
并列义务
-/
def check_9542cafb405c_47 : Clause := .both "用人单位" "依法为退役军人办理社会保险登记手续" "按时足额缴纳社会保险费"
theorem rule_9542cafb405c_47 (f : Key → Fact) :
    evaluate check_9542cafb405c_47 f = .opposed ↔ Opposed check_9542cafb405c_47 f :=
  opposed_iff _ _
example : probes check_9542cafb405c_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十一条（节选）　客运经营者提供校车服务的，应当按照校车管理的相关法律、行政法规规定进行管理。
条件义务
-/
def check_58bf283e4050_11 : Clause := .duty "客运经营者提供校车服务的" "" "按照校车管理的相关法律、行政法规规定进行管理"
theorem rule_58bf283e4050_11 (f : Key → Fact) :
    evaluate check_58bf283e4050_11 f = .opposed ↔ Opposed check_58bf283e4050_11 f :=
  opposed_iff _ _
example : probes check_58bf283e4050_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第二十条（节选）　新开通城市公共汽电车客运线路涉及道路交通安全的，应当征求沿途县级以上人民政府公安机关交通管理部门意见。
条件义务
-/
def check_58bf283e4050_20 : Clause := .duty "新开通城市公共汽电车客运线路涉及道路交通安全的" "" "征求沿途县级以上人民政府公安机关交通管理部门意见"
theorem rule_58bf283e4050_20 (f : Key → Fact) :
    evaluate check_58bf283e4050_20 f = .opposed ↔ Opposed check_58bf283e4050_20 f :=
  opposed_iff _ _
example : probes check_58bf283e4050_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第二十三条（节选）　县级行政区域内的等外公路需要开通农村客运班车的，县级人民政府交通运输主管部门应当会同当地公安机关交通管理部门提出通用车型、载客人数、通行时间、通行限速等安全控制事项。
条件义务
-/
def check_58bf283e4050_23 : Clause := .duty "县级行政区域内的等外公路需要开通农村客运班车的" "县级人民政府交通运输主管部门" "会同当地公安机关交通管理部门提出通用车型、载客人数、通行时间、通行限速等安全控制事项"
theorem rule_58bf283e4050_23 (f : Key → Fact) :
    evaluate check_58bf283e4050_23 f = .opposed ↔ Opposed check_58bf283e4050_23 f :=
  opposed_iff _ _
example : probes check_58bf283e4050_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第十二条（节选）　邮政普遍服务营业场所地址发生变更的，邮政企业应当向邮政管理部门备案并予以公告。
条件义务
-/
def check_65ee4754b1f2_12 : Clause := .duty "邮政普遍服务营业场所地址发生变更的" "邮政企业" "向邮政管理部门备案并予以公告"
theorem rule_65ee4754b1f2_12 (f : Key → Fact) :
    evaluate check_65ee4754b1f2_12 f = .opposed ↔ Opposed check_65ee4754b1f2_12 f :=
  opposed_iff _ _
example : probes check_65ee4754b1f2_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第十六条（节选）　邮政企业应当确保服务时限和邮件安全，并及时足额兑付邮政汇款。
并列义务
-/
def check_65ee4754b1f2_16 : Clause := .both "邮政企业" "确保服务时限和邮件安全" "及时足额兑付邮政汇款"
theorem rule_65ee4754b1f2_16 (f : Key → Fact) :
    evaluate check_65ee4754b1f2_16 f = .opposed ↔ Opposed check_65ee4754b1f2_16 f :=
  opposed_iff _ _
example : probes check_65ee4754b1f2_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第二十七条（节选）　快递业务经营许可证记载事项发生变化的，应当到作出行政许可决定的邮政管理部门办理变更手续。
条件义务
-/
def check_65ee4754b1f2_27 : Clause := .duty "快递业务经营许可证记载事项发生变化的" "" "到作出行政许可决定的邮政管理部门办理变更手续"
theorem rule_65ee4754b1f2_27 (f : Key → Fact) :
    evaluate check_65ee4754b1f2_27 f = .opposed ↔ Opposed check_65ee4754b1f2_27 f :=
  opposed_iff _ _
example : probes check_65ee4754b1f2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第四十二条（节选）　发生严重违章确需扣留车辆或者发生重大交通事故的，公安机关交通管理部门应当协助保护邮件、快件安全并及时通知车辆所属企业转运邮件、快件。
条件义务
-/
def check_65ee4754b1f2_42 : Clause := .duty "发生严重违章确需扣留车辆或者发生重大交通事故的" "公安机关交通管理部门" "协助保护邮件、快件安全并及时通知车辆所属企业转运邮件、快件"
theorem rule_65ee4754b1f2_42 (f : Key → Fact) :
    evaluate check_65ee4754b1f2_42 f = .opposed ↔ Opposed check_65ee4754b1f2_42 f :=
  opposed_iff _ _
example : probes check_65ee4754b1f2_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第九条（节选）　文物主管部门应当建立长城保护志愿者工作制度，并对公益活动和志愿者服务给予支持和指导。
并列义务
-/
def check_ef59704e481b_9 : Clause := .both "文物主管部门" "建立长城保护志愿者工作制度" "对公益活动和志愿者服务给予支持和指导"
theorem rule_ef59704e481b_9 (f : Key → Fact) :
    evaluate check_ef59704e481b_9 f = .opposed ↔ Opposed check_ef59704e481b_9 f :=
  opposed_iff _ _
example : probes check_ef59704e481b_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十条（节选）　工程建设涉及到长城的，应当绕过长城。
条件义务
-/
def check_ef59704e481b_30 : Clause := .duty "工程建设涉及到长城的" "" "绕过长城"
theorem rule_ef59704e481b_30 (f : Key → Fact) :
    evaluate check_ef59704e481b_30 f = .opposed ↔ Opposed check_ef59704e481b_30 f :=
  opposed_iff _ _
example : probes check_ef59704e481b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十四条（节选）　各级负责长城国家文化公园管理的机构应当制定相应的运行管理制度，并组织实施。
并列义务
-/
def check_ef59704e481b_34 : Clause := .both "各级负责长城国家文化公园管理的机构" "制定相应的运行管理制度" "组织实施"
theorem rule_ef59704e481b_34 (f : Key → Fact) :
    evaluate check_ef59704e481b_34 f = .opposed ↔ Opposed check_ef59704e481b_34 f :=
  opposed_iff _ _
example : probes check_ef59704e481b_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第二十五条（节选）　实施扩面转移的，应当以适当方式向上级人民政府或者防汛指挥机构报备。
条件义务
-/
def check_959df57371de_25 : Clause := .duty "实施扩面转移的" "" "以适当方式向上级人民政府或者防汛指挥机构报备"
theorem rule_959df57371de_25 (f : Key → Fact) :
    evaluate check_959df57371de_25 f = .opposed ↔ Opposed check_959df57371de_25 f :=
  opposed_iff _ _
example : probes check_959df57371de_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第三十条（节选）　对自行安置确有困难的，当地人民政府应当启用预案确定的集中安置场所和临时避险场所安置。
条件义务
-/
def check_959df57371de_30 : Clause := .duty "对自行安置确有困难的" "当地人民政府" "启用预案确定的集中安置场所和临时避险场所安置"
theorem rule_959df57371de_30 (f : Key → Fact) :
    evaluate check_959df57371de_30 f = .opposed ↔ Opposed check_959df57371de_30 f :=
  opposed_iff _ _
example : probes check_959df57371de_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第十一条（节选）　确需中止或者终止的，应当按照国家和本省有关规定办理批准手续。
条件义务
-/
def check_61f683a2d737_11 : Clause := .duty "确需中止或者终止的" "" "按照国家和本省有关规定办理批准手续"
theorem rule_61f683a2d737_11 (f : Key → Fact) :
    evaluate check_61f683a2d737_11 f = .opposed ↔ Opposed check_61f683a2d737_11 f :=
  opposed_iff _ _
example : probes check_61f683a2d737_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十三条（节选）　县级以上人民政府自然资源主管部门应当加强非煤矿山建设工程设计文件的专家论证工作，并对设计文件实施情况进行监督管理。
并列义务
-/
def check_7508e01623e8_13 : Clause := .both "县级以上人民政府自然资源主管部门" "加强非煤矿山建设工程设计文件的专家论证工作" "对设计文件实施情况进行监督管理"
theorem rule_7508e01623e8_13 (f : Key → Fact) :
    evaluate check_7508e01623e8_13 f = .opposed ↔ Opposed check_7508e01623e8_13 f :=
  opposed_iff _ _
example : probes check_7508e01623e8_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十七条（节选）　施工单位应当按照批准的安全设施设计施工，并对安全设施的工程质量负责。
并列义务
-/
def check_7508e01623e8_17 : Clause := .both "施工单位" "按照批准的安全设施设计施工" "对安全设施的工程质量负责"
theorem rule_7508e01623e8_17 (f : Key → Fact) :
    evaluate check_7508e01623e8_17 f = .opposed ↔ Opposed check_7508e01623e8_17 f :=
  opposed_iff _ _
example : probes check_7508e01623e8_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第二十一条（节选）　非煤矿山企业不具备安全生产条件、未依法取得安全生产许可证的，不得从事生产活动。
条件禁止
-/
def check_7508e01623e8_21 : Clause := .ban "非煤矿山企业不具备安全生产条件、未依法取得安全生产许可证的" "" "从事生产活动"
theorem rule_7508e01623e8_21 (f : Key → Fact) :
    evaluate check_7508e01623e8_21 f = .opposed ↔ Opposed check_7508e01623e8_21 f :=
  opposed_iff _ _
example : probes check_7508e01623e8_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第三十七条（节选）　已采用外来有害植物进行植被恢复的，应当采取人工铲除、生物化学方法等措施及时清理。
条件义务
-/
def check_7508e01623e8_37 : Clause := .duty "已采用外来有害植物进行植被恢复的" "" "采取人工铲除、生物化学方法等措施及时清理"
theorem rule_7508e01623e8_37 (f : Key → Fact) :
    evaluate check_7508e01623e8_37 f = .opposed ↔ Opposed check_7508e01623e8_37 f :=
  opposed_iff _ _
example : probes check_7508e01623e8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第四十五条（节选）　接到举报的部门应当及时调查处理，并为举报人保密。
并列义务
-/
def check_7508e01623e8_45 : Clause := .both "接到举报的部门" "及时调查处理" "为举报人保密"
theorem rule_7508e01623e8_45 (f : Key → Fact) :
    evaluate check_7508e01623e8_45 f = .opposed ↔ Opposed check_7508e01623e8_45 f :=
  opposed_iff _ _
example : probes check_7508e01623e8_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第九条（节选）　县级以上人民政府文化主管部门应当建立档案和相关数据库，并将电子档案报上一级人民政府文化主管部门备份。
并列义务
-/
def check_0930f9e5febf_9 : Clause := .both "县级以上人民政府文化主管部门" "建立档案和相关数据库" "将电子档案报上一级人民政府文化主管部门备份"
theorem rule_0930f9e5febf_9 (f : Key → Fact) :
    evaluate check_0930f9e5febf_9 f = .opposed ↔ Opposed check_0930f9e5febf_9 f :=
  opposed_iff _ _
example : probes check_0930f9e5febf_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第十八条（节选）　未成年人的父母分居或者离异的，应当相互配合做好未成年子女的预防犯罪教育。
条件义务
-/
def check_b7359f663cf3_18 : Clause := .duty "未成年人的父母分居或者离异的" "" "相互配合做好未成年子女的预防犯罪教育"
theorem rule_b7359f663cf3_18 (f : Key → Fact) :
    evaluate check_b7359f663cf3_18 f = .opposed ↔ Opposed check_b7359f663cf3_18 f :=
  opposed_iff _ _
example : probes check_b7359f663cf3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十六条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_b7359f663cf3_36 : Clause := .duty "对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_b7359f663cf3_36 (f : Key → Fact) :
    evaluate check_b7359f663cf3_36 f = .opposed ↔ Opposed check_b7359f663cf3_36 f :=
  opposed_iff _ _
example : probes check_b7359f663cf3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十七条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
条件义务
-/
def check_b7359f663cf3_37 : Clause := .duty "对难以判明是否是未成年人的" "" "要求其出示身份证件"
theorem rule_b7359f663cf3_37 (f : Key → Fact) :
    evaluate check_b7359f663cf3_37 f = .opposed ↔ Opposed check_b7359f663cf3_37 f :=
  opposed_iff _ _
example : probes check_b7359f663cf3_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第十六条（节选）　登记证、备案卡有效期满需要延续的，应当在有效期满前三十日内向原发证机关提出申请。
条件义务
-/
def check_aa22771d1c87_16 : Clause := .duty "登记证、备案卡有效期满需要延续的" "" "在有效期满前三十日内向原发证机关提出申请"
theorem rule_aa22771d1c87_16 (f : Key → Fact) :
    evaluate check_aa22771d1c87_16 f = .opposed ↔ Opposed check_aa22771d1c87_16 f :=
  opposed_iff _ _
example : probes check_aa22771d1c87_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第十九条（节选）　小作坊、小餐饮、小摊点等从事食品网络经营的，应当遵守国家食品网络经营相关管理规定。
条件义务
-/
def check_aa22771d1c87_19 : Clause := .duty "小作坊、小餐饮、小摊点等从事食品网络经营的" "" "遵守国家食品网络经营相关管理规定"
theorem rule_aa22771d1c87_19 (f : Key → Fact) :
    evaluate check_aa22771d1c87_19 f = .opposed ↔ Opposed check_aa22771d1c87_19 f :=
  opposed_iff _ _
example : probes check_aa22771d1c87_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十三条（节选）　雄安新区管理委员会应当对规划实施情况定期组织评估，并向原审批机关提出评估报告。
并列义务
-/
def check_c3cbbfd622d8_13 : Clause := .both "雄安新区管理委员会" "对规划实施情况定期组织评估" "向原审批机关提出评估报告"
theorem rule_c3cbbfd622d8_13 (f : Key → Fact) :
    evaluate check_c3cbbfd622d8_13 f = .opposed ↔ Opposed check_c3cbbfd622d8_13 f :=
  opposed_iff _ _
example : probes check_c3cbbfd622d8_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第二十三条（节选）　需要停运作业的，应当报雄安新区交通运输主管部门批准。
条件义务
-/
def check_0c61d0d66c1f_23 : Clause := .duty "需要停运作业的" "" "报雄安新区交通运输主管部门批准"
theorem rule_0c61d0d66c1f_23 (f : Key → Fact) :
    evaluate check_0c61d0d66c1f_23 f = .opposed ↔ Opposed check_0c61d0d66c1f_23 f :=
  opposed_iff _ _
example : probes check_0c61d0d66c1f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第三十一条（节选）　运力达到极限出现乘客大量积压的，当地交通运输主管部门应当及时协调增加其他客运运力。
条件义务
-/
def check_0c61d0d66c1f_31 : Clause := .duty "运力达到极限出现乘客大量积压的" "当地交通运输主管部门" "及时协调增加其他客运运力"
theorem rule_0c61d0d66c1f_31 (f : Key → Fact) :
    evaluate check_0c61d0d66c1f_31 f = .opposed ↔ Opposed check_0c61d0d66c1f_31 f :=
  opposed_iff _ _
example : probes check_0c61d0d66c1f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第五十二条（节选）　接到举报的部门应当依法及时处理，并保护举报人的合法权益。
并列义务
-/
def check_98953e5f8e97_52 : Clause := .both "接到举报的部门" "依法及时处理" "保护举报人的合法权益"
theorem rule_98953e5f8e97_52 (f : Key → Fact) :
    evaluate check_98953e5f8e97_52 f = .opposed ↔ Opposed check_98953e5f8e97_52 f :=
  opposed_iff _ _
example : probes check_98953e5f8e97_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
