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

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十七条（节选）　风险评估工作开展末达到省人民政府相关规定要求的，不得审批移民安置规划大纲。
条件禁止
-/
def check_eec87d4dc73c_17 : Clause := .ban "风险评估工作开展末达到省人民政府相关规定要求的" "" "审批移民安置规划大纲"
theorem rule_eec87d4dc73c_17 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_17 f = .opposed ↔ Opposed check_eec87d4dc73c_17 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十八条（节选）　经批准的移民安置规划确需调整或者修改的，应当按照规定重新报批。
条件义务
-/
def check_eec87d4dc73c_18 : Clause := .duty "经批准的移民安置规划确需调整或者修改的" "" "按照规定重新报批"
theorem rule_eec87d4dc73c_18 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_18 f = .opposed ↔ Opposed check_eec87d4dc73c_18 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十一条（节选）　没有听取意见或者弄虚作假的，有关部门不得审批或者审核移民安置规划大纲和移民安置规划。
条件禁止
-/
def check_eec87d4dc73c_21 : Clause := .ban "没有听取意见或者弄虚作假的" "有关部门" "审批或者审核移民安置规划大纲和移民安置规划"
theorem rule_eec87d4dc73c_21 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_21 f = .opposed ↔ Opposed check_eec87d4dc73c_21 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第二十九条（节选）　移民集中安置的，县（市、区）人民政府应当组织开展安置点、城（集）镇基础设施及相关配套工程建设。
条件义务
-/
def check_eec87d4dc73c_29 : Clause := .duty "移民集中安置的" "县（市、区）人民政府" "组织开展安置点、城（集）镇基础设施及相关配套工程建设"
theorem rule_eec87d4dc73c_29 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_29 f = .opposed ↔ Opposed check_eec87d4dc73c_29 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十五条（节选）　移民安置未经验收或者验收不合格的，不得对大中型水利水电工程进行截流验收、蓄水验收和竣工验收。
条件禁止
-/
def check_eec87d4dc73c_35 : Clause := .ban "移民安置未经验收或者验收不合格的" "" "对大中型水利水电工程进行截流验收、蓄水验收和竣工验收"
theorem rule_eec87d4dc73c_35 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_35 f = .opposed ↔ Opposed check_eec87d4dc73c_35 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十条（节选）　未编制移民后期扶持规划或者后期扶持规划未经批准的，有关单位不得拨付移民后期扶持项目资金。
条件禁止
-/
def check_eec87d4dc73c_40 : Clause := .ban "未编制移民后期扶持规划或者后期扶持规划未经批准的" "有关单位" "拨付移民后期扶持项目资金"
theorem rule_eec87d4dc73c_40 (f : Key → Fact) :
    evaluate check_eec87d4dc73c_40 f = .opposed ↔ Opposed check_eec87d4dc73c_40 f :=
  opposed_iff _ _
example : probes check_eec87d4dc73c_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十七条（节选）　登记信息发生变更的，非道路移动机械所有人应当及时进行变更登记。
条件义务
-/
def check_f8489137bad8_47 : Clause := .duty "登记信息发生变更的" "非道路移动机械所有人" "及时进行变更登记"
theorem rule_f8489137bad8_47 (f : Key → Fact) :
    evaluate check_f8489137bad8_47 f = .opposed ↔ Opposed check_f8489137bad8_47 f :=
  opposed_iff _ _
example : probes check_f8489137bad8_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第十条（节选）　确需变更调整的，应当按照原批准程序重新报批。
条件义务
-/
def check_a918762fe453_10 : Clause := .duty "确需变更调整的" "" "按照原批准程序重新报批"
theorem rule_a918762fe453_10 (f : Key → Fact) :
    evaluate check_a918762fe453_10 f = .opposed ↔ Opposed check_a918762fe453_10 f :=
  opposed_iff _ _
example : probes check_a918762fe453_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第六十三条（节选）　任何单位和个人应当支持、配合事故救援，并提供必要的便利条件。
并列义务
-/
def check_57de30009e03_63 : Clause := .both "任何单位和个人" "支持、配合事故救援" "提供必要的便利条件"
theorem rule_57de30009e03_63 (f : Key → Fact) :
    evaluate check_57de30009e03_63 f = .opposed ↔ Opposed check_57de30009e03_63 f :=
  opposed_iff _ _
example : probes check_57de30009e03_63 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十三条（节选）　拟申请筹备设立宗教活动场所的建筑设施属于捐赠的，应当由捐赠方出具合法证明并按照规定办理捐赠文书。
条件义务
-/
def check_41b71eea06fb_23 : Clause := .duty "拟申请筹备设立宗教活动场所的建筑设施属于捐赠的" "" "由捐赠方出具合法证明并按照规定办理捐赠文书"
theorem rule_41b71eea06fb_23 (f : Key → Fact) :
    evaluate check_41b71eea06fb_23 f = .opposed ↔ Opposed check_41b71eea06fb_23 f :=
  opposed_iff _ _
example : probes check_41b71eea06fb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十六条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事宗教活动。
条件禁止
-/
def check_41b71eea06fb_36 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事宗教活动"
theorem rule_41b71eea06fb_36 (f : Key → Fact) :
    evaluate check_41b71eea06fb_36 f = .opposed ↔ Opposed check_41b71eea06fb_36 f :=
  opposed_iff _ _
example : probes check_41b71eea06fb_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十三条（节选）　不具备财务管理机构或者会计人员设置条件的，应当委托经批准设立从事会计代理记账业务的中介机构代理记账。
条件义务
-/
def check_41b71eea06fb_63 : Clause := .duty "不具备财务管理机构或者会计人员设置条件的" "" "委托经批准设立从事会计代理记账业务的中介机构代理记账"
theorem rule_41b71eea06fb_63 (f : Key → Fact) :
    evaluate check_41b71eea06fb_63 f = .opposed ↔ Opposed check_41b71eea06fb_63 f :=
  opposed_iff _ _
example : probes check_41b71eea06fb_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十七条（节选）　对参加活动确有困难的，应当提供有效的支持和帮助。
条件义务
-/
def check_d190300b76ac_27 : Clause := .duty "对参加活动确有困难的" "" "提供有效的支持和帮助"
theorem rule_d190300b76ac_27 (f : Key → Fact) :
    evaluate check_d190300b76ac_27 f = .opposed ↔ Opposed check_d190300b76ac_27 f :=
  opposed_iff _ _
example : probes check_d190300b76ac_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第十八条（节选）　当事人对劳动关系存在争议的，社会保险行政部门应当书面告知当事人向劳动人事争议仲裁委员会申请仲裁。
条件义务
-/
def check_0b3ea3538ae3_18 : Clause := .duty "当事人对劳动关系存在争议的" "社会保险行政部门" "书面告知当事人向劳动人事争议仲裁委员会申请仲裁"
theorem rule_0b3ea3538ae3_18 (f : Key → Fact) :
    evaluate check_0b3ea3538ae3_18 f = .opposed ↔ Opposed check_0b3ea3538ae3_18 f :=
  opposed_iff _ _
example : probes check_0b3ea3538ae3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十四条（节选）　职工在两个或者两个以上用人单位同时就业的，各用人单位应当分别为职工缴纳工伤保险费。
条件义务
-/
def check_0b3ea3538ae3_24 : Clause := .duty "职工在两个或者两个以上用人单位同时就业的" "各用人单位" "分别为职工缴纳工伤保险费"
theorem rule_0b3ea3538ae3_24 (f : Key → Fact) :
    evaluate check_0b3ea3538ae3_24 f = .opposed ↔ Opposed check_0b3ea3538ae3_24 f :=
  opposed_iff _ _
example : probes check_0b3ea3538ae3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第二十八条（节选）　工伤职工因伤情严重或者情况特殊需延长停工留薪期的，应当在期满前十五日内向劳动能力鉴定机构申请确认。
条件义务
-/
def check_0b3ea3538ae3_28 : Clause := .duty "工伤职工因伤情严重或者情况特殊需延长停工留薪期的" "" "在期满前十五日内向劳动能力鉴定机构申请确认"
theorem rule_0b3ea3538ae3_28 (f : Key → Fact) :
    evaluate check_0b3ea3538ae3_28 f = .opposed ↔ Opposed check_0b3ea3538ae3_28 f :=
  opposed_iff _ _
example : probes check_0b3ea3538ae3_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十一条（节选）　职工因工作遭受事故伤害或者患职业病的，用人单位应当采取措施使其得到及时救治并垫付相关费用。
条件义务
-/
def check_0b3ea3538ae3_31 : Clause := .duty "职工因工作遭受事故伤害或者患职业病的" "用人单位" "采取措施使其得到及时救治并垫付相关费用"
theorem rule_0b3ea3538ae3_31 (f : Key → Fact) :
    evaluate check_0b3ea3538ae3_31 f = .opposed ↔ Opposed check_0b3ea3538ae3_31 f :=
  opposed_iff _ _
example : probes check_0b3ea3538ae3_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十一条（节选）　常务委员会应当建立常务委员会主任会议组成人员分工联系人大街道工委制度，并明确与人大街道工委进行日常工作联系的工作机构。
并列义务
-/
def check_ea068b789041_11 : Clause := .both "常务委员会" "建立常务委员会主任会议组成人员分工联系人大街道工委制度" "明确与人大街道工委进行日常工作联系的工作机构"
theorem rule_ea068b789041_11 (f : Key → Fact) :
    evaluate check_ea068b789041_11 f = .opposed ↔ Opposed check_ea068b789041_11 f :=
  opposed_iff _ _
example : probes check_ea068b789041_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十一条（节选）　企业基本信息发生变更的，应当及时告知省人民政府住房城乡建设主管部门。
条件义务
-/
def check_c7d575a98049_11 : Clause := .duty "企业基本信息发生变更的" "" "及时告知省人民政府住房城乡建设主管部门"
theorem rule_c7d575a98049_11 (f : Key → Fact) :
    evaluate check_c7d575a98049_11 f = .opposed ↔ Opposed check_c7d575a98049_11 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十一条（节选）　因监理责任造成损失的，监理单位应当依法承担相应的赔偿责任。
条件义务
-/
def check_c7d575a98049_21 : Clause := .duty "因监理责任造成损失的" "监理单位" "依法承担相应的赔偿责任"
theorem rule_c7d575a98049_21 (f : Key → Fact) :
    evaluate check_c7d575a98049_21 f = .opposed ↔ Opposed check_c7d575a98049_21 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十六条（节选）　建设单位对工程质量和工期要求超过国家规定标准的，应当给予承包方相应的补偿或者奖励。
条件义务
-/
def check_c7d575a98049_26 : Clause := .duty "建设单位对工程质量和工期要求超过国家规定标准的" "" "给予承包方相应的补偿或者奖励"
theorem rule_c7d575a98049_26 (f : Key → Fact) :
    evaluate check_c7d575a98049_26 f = .opposed ↔ Opposed check_c7d575a98049_26 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十五条（节选）　建设单位需要自己定货采购的，应当在合同中明确其责任和要求。
条件义务
-/
def check_c7d575a98049_35 : Clause := .duty "建设单位需要自己定货采购的" "" "在合同中明确其责任和要求"
theorem rule_c7d575a98049_35 (f : Key → Fact) :
    evaluate check_c7d575a98049_35 f = .opposed ↔ Opposed check_c7d575a98049_35 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十六条（节选）　建设工程勘察、设计单位应当按照国家和省有关工程勘察、设计技术标准、规范和规程进行设计，并对勘察、设计技术成果负责。
并列义务
-/
def check_c7d575a98049_36 : Clause := .both "建设工程勘察、设计单位" "按照国家和省有关工程勘察、设计技术标准、规范和规程进行设计" "对勘察、设计技术成果负责"
theorem rule_c7d575a98049_36 (f : Key → Fact) :
    evaluate check_c7d575a98049_36 f = .opposed ↔ Opposed check_c7d575a98049_36 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十八条（节选）　建设构配件、商品混凝土生产企业应当严格按照产品质量标准进行生产，并对其生产的产品质量负责。
并列义务
-/
def check_c7d575a98049_38 : Clause := .both "建设构配件、商品混凝土生产企业" "严格按照产品质量标准进行生产" "对其生产的产品质量负责"
theorem rule_c7d575a98049_38 (f : Key → Fact) :
    evaluate check_c7d575a98049_38 f = .opposed ↔ Opposed check_c7d575a98049_38 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十九条（节选）　未经竣工验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_c7d575a98049_39 : Clause := .ban "未经竣工验收或者验收不合格的" "" "交付使用"
theorem rule_c7d575a98049_39 (f : Key → Fact) :
    evaluate check_c7d575a98049_39 f = .opposed ↔ Opposed check_c7d575a98049_39 f :=
  opposed_iff _ _
example : probes check_c7d575a98049_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十六条（节选）　建设工程勘察、设计文件内容需要作重大修改的，建设单位应当按照国家有关规定报送批准或者审查。
条件义务
-/
def check_0173abf23bc5_26 : Clause := .duty "建设工程勘察、设计文件内容需要作重大修改的" "建设单位" "按照国家有关规定报送批准或者审查"
theorem rule_0173abf23bc5_26 (f : Key → Fact) :
    evaluate check_0173abf23bc5_26 f = .opposed ↔ Opposed check_0173abf23bc5_26 f :=
  opposed_iff _ _
example : probes check_0173abf23bc5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十七条（节选）　建设工程勘察、设计单位应当参与建设工程质量事故分析，并对因设计造成的质量事故提出相应的技术处理方案。
并列义务
-/
def check_0173abf23bc5_27 : Clause := .both "建设工程勘察、设计单位" "参与建设工程质量事故分析" "对因设计造成的质量事故提出相应的技术处理方案"
theorem rule_0173abf23bc5_27 (f : Key → Fact) :
    evaluate check_0173abf23bc5_27 f = .opposed ↔ Opposed check_0173abf23bc5_27 f :=
  opposed_iff _ _
example : probes check_0173abf23bc5_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三十一条（节选）　省外建设工程勘察、设计单位在本省承揽勘察、设计业务的，应当通过四川政务服务网提交企业基本信息。
条件义务
-/
def check_0173abf23bc5_31 : Clause := .duty "省外建设工程勘察、设计单位在本省承揽勘察、设计业务的" "" "通过四川政务服务网提交企业基本信息"
theorem rule_0173abf23bc5_31 (f : Key → Fact) :
    evaluate check_0173abf23bc5_31 f = .opposed ↔ Opposed check_0173abf23bc5_31 f :=
  opposed_iff _ _
example : probes check_0173abf23bc5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十七条（节选）　征集地和户籍所在地不一致的，应当将有关信息同时提供给户籍所在地的退役军人事务部门。
条件义务
-/
def check_426e0aff018a_27 : Clause := .duty "征集地和户籍所在地不一致的" "" "将有关信息同时提供给户籍所在地的退役军人事务部门"
theorem rule_426e0aff018a_27 (f : Key → Fact) :
    evaluate check_426e0aff018a_27 f = .opposed ↔ Opposed check_426e0aff018a_27 f :=
  opposed_iff _ _
example : probes check_426e0aff018a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第三十二条（节选）　征集地和户籍所在地不一致的，应当将有关信息同时提供给户籍所在地的退役军人事务部门。
条件义务
-/
def check_426e0aff018a_32 : Clause := .duty "征集地和户籍所在地不一致的" "" "将有关信息同时提供给户籍所在地的退役军人事务部门"
theorem rule_426e0aff018a_32 (f : Key → Fact) :
    evaluate check_426e0aff018a_32 f = .opposed ↔ Opposed check_426e0aff018a_32 f :=
  opposed_iff _ _
example : probes check_426e0aff018a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十九条（节选）　志愿服务活动经费的使用有约定的，应当按照约定使用。
条件义务
-/
def check_1daca8618902_29 : Clause := .duty "志愿服务活动经费的使用有约定的" "" "按照约定使用"
theorem rule_1daca8618902_29 (f : Key → Fact) :
    evaluate check_1daca8618902_29 f = .opposed ↔ Opposed check_1daca8618902_29 f :=
  opposed_iff _ _
example : probes check_1daca8618902_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十八条（节选）　有侵占、挪用等违法占有志愿服务活动的财产和经费行为的，有关部门应当依法追究相关人员的法律责任。
条件义务
-/
def check_1daca8618902_38 : Clause := .duty "有侵占、挪用等违法占有志愿服务活动的财产和经费行为的" "有关部门" "依法追究相关人员的法律责任"
theorem rule_1daca8618902_38 (f : Key → Fact) :
    evaluate check_1daca8618902_38 f = .opposed ↔ Opposed check_1daca8618902_38 f :=
  opposed_iff _ _
example : probes check_1daca8618902_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第十九条（节选）　申请事项属于政务服务部门职权范围、材料齐全、符合法定形式的，政务服务部门应当当场向申请人出具加盖印章、注明受理日期的书面凭证。
条件义务
-/
def check_30b9508c6962_19 : Clause := .duty "申请事项属于政务服务部门职权范围、材料齐全、符合法定形式的" "政务服务部门" "当场向申请人出具加盖印章、注明受理日期的书面凭证"
theorem rule_30b9508c6962_19 (f : Key → Fact) :
    evaluate check_30b9508c6962_19 f = .opposed ↔ Opposed check_30b9508c6962_19 f :=
  opposed_iff _ _
example : probes check_30b9508c6962_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十一条（节选）　申请人通过电子政务大厅提出申请的，政务服务部门应当通过电子政务大厅告知申请人需要补正的全部材料。
条件义务
-/
def check_30b9508c6962_21 : Clause := .duty "申请人通过电子政务大厅提出申请的" "政务服务部门" "通过电子政务大厅告知申请人需要补正的全部材料"
theorem rule_30b9508c6962_21 (f : Key → Fact) :
    evaluate check_30b9508c6962_21 f = .opposed ↔ Opposed check_30b9508c6962_21 f :=
  opposed_iff _ _
example : probes check_30b9508c6962_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十二条（节选）　依法只需要对申请材料的形式要件进行审核的，政务服务部门应当当场作出行政许可或者非行政许可审批决定。
条件义务
-/
def check_30b9508c6962_22 : Clause := .duty "依法只需要对申请材料的形式要件进行审核的" "政务服务部门" "当场作出行政许可或者非行政许可审批决定"
theorem rule_30b9508c6962_22 (f : Key → Fact) :
    evaluate check_30b9508c6962_22 f = .opposed ↔ Opposed check_30b9508c6962_22 f :=
  opposed_iff _ _
example : probes check_30b9508c6962_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十四条（节选）　需事后录入的，应当经政务服务管理机构和行政效能电子监察部门同意。
条件义务
-/
def check_30b9508c6962_24 : Clause := .duty "需事后录入的" "" "经政务服务管理机构和行政效能电子监察部门同意"
theorem rule_30b9508c6962_24 (f : Key → Fact) :
    evaluate check_30b9508c6962_24 f = .opposed ↔ Opposed check_30b9508c6962_24 f :=
  opposed_iff _ _
example : probes check_30b9508c6962_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二十五条（节选）　因项目特殊情况需要延长审计期限的，应当报经审计计划下达机关批准。
条件义务
-/
def check_cf9894ad5548_25 : Clause := .duty "因项目特殊情况需要延长审计期限的" "" "报经审计计划下达机关批准"
theorem rule_cf9894ad5548_25 (f : Key → Fact) :
    evaluate check_cf9894ad5548_25 f = .opposed ↔ Opposed check_cf9894ad5548_25 f :=
  opposed_iff _ _
example : probes check_cf9894ad5548_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第十四条（节选）　散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件专用车辆确需在交通管理限制路段通行、停靠的，应当按照公安机关交通管理部门规定的时间、路线、速度通行。
条件义务
-/
def check_94f90ffcbcdb_14 : Clause := .duty "散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件专用车辆确需在交通管理限制路段通行、停靠的" "" "按照公安机关交通管理部门规定的时间、路线、速度通行"
theorem rule_94f90ffcbcdb_14 (f : Key → Fact) :
    evaluate check_94f90ffcbcdb_14 f = .opposed ↔ Opposed check_94f90ffcbcdb_14 f :=
  opposed_iff _ _
example : probes check_94f90ffcbcdb_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十六条（节选）　县级以上地方各级人民政府应当依法最大限度向社会有序开放公共数据，并推动企业登记监管、卫生、交通运输、气象等高价值数据优先开放。
并列义务
-/
def check_183c35c39f87_26 : Clause := .both "县级以上地方各级人民政府" "依法最大限度向社会有序开放公共数据" "推动企业登记监管、卫生、交通运输、气象等高价值数据优先开放"
theorem rule_183c35c39f87_26 (f : Key → Fact) :
    evaluate check_183c35c39f87_26 f = .opposed ↔ Opposed check_183c35c39f87_26 f :=
  opposed_iff _ _
example : probes check_183c35c39f87_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第二十九条（节选）　自然人、法人和非法人组织申请有条件开放公共数据的，应当签订数据利用承诺书。
条件义务
-/
def check_183c35c39f87_29 : Clause := .duty "自然人、法人和非法人组织申请有条件开放公共数据的" "" "签订数据利用承诺书"
theorem rule_183c35c39f87_29 (f : Key → Fact) :
    evaluate check_183c35c39f87_29 f = .opposed ↔ Opposed check_183c35c39f87_29 f :=
  opposed_iff _ _
example : probes check_183c35c39f87_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十条（节选）　使用开放的公共数据形成研究报告、学术论文、知识产权、数据服务、应用产品等成果的，应当在成果中注明数据来源。
条件义务
-/
def check_183c35c39f87_30 : Clause := .duty "使用开放的公共数据形成研究报告、学术论文、知识产权、数据服务、应用产品等成果的" "" "在成果中注明数据来源"
theorem rule_183c35c39f87_30 (f : Key → Fact) :
    evaluate check_183c35c39f87_30 f = .opposed ↔ Opposed check_183c35c39f87_30 f :=
  opposed_iff _ _
example : probes check_183c35c39f87_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第三十九条（节选）　自然人、法人和非法人组织应当依法开展数据交易、流通、合作等活动，并对数据实施保护和管理。
并列义务
-/
def check_183c35c39f87_39 : Clause := .both "自然人、法人和非法人组织" "依法开展数据交易、流通、合作等活动" "对数据实施保护和管理"
theorem rule_183c35c39f87_39 (f : Key → Fact) :
    evaluate check_183c35c39f87_39 f = .opposed ↔ Opposed check_183c35c39f87_39 f :=
  opposed_iff _ _
example : probes check_183c35c39f87_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第二十五条（节选）　规划建设特色旅游商品购物区的，应当设置方便旅游者进出景区的通道。
条件义务
-/
def check_c49cfdfca5ba_25 : Clause := .duty "规划建设特色旅游商品购物区的" "" "设置方便旅游者进出景区的通道"
theorem rule_c49cfdfca5ba_25 (f : Key → Fact) :
    evaluate check_c49cfdfca5ba_25 f = .opposed ↔ Opposed check_c49cfdfca5ba_25 f :=
  opposed_iff _ _
example : probes check_c49cfdfca5ba_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第六十二条（节选）　高风险旅游项目经营者应当事先明确告知旅游者参加高风险旅游项目的注意事项、参与风险和禁忌事项，并对旅游者进行必要的安全培训。
并列义务
-/
def check_c49cfdfca5ba_62 : Clause := .both "高风险旅游项目经营者" "事先明确告知旅游者参加高风险旅游项目的注意事项、参与风险和禁忌事项" "对旅游者进行必要的安全培训"
theorem rule_c49cfdfca5ba_62 (f : Key → Fact) :
    evaluate check_c49cfdfca5ba_62 f = .opposed ↔ Opposed check_c49cfdfca5ba_62 f :=
  opposed_iff _ _
example : probes check_c49cfdfca5ba_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第六十三条（节选）　旅游经营者及其从业人员租用客运车辆、船舶的，应当选择具有相应资质的交通运输企业。
条件义务
-/
def check_c49cfdfca5ba_63 : Clause := .duty "旅游经营者及其从业人员租用客运车辆、船舶的" "" "选择具有相应资质的交通运输企业"
theorem rule_c49cfdfca5ba_63 (f : Key → Fact) :
    evaluate check_c49cfdfca5ba_63 f = .opposed ↔ Opposed check_c49cfdfca5ba_63 f :=
  opposed_iff _ _
example : probes check_c49cfdfca5ba_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十二条（节选）　发现涉嫌引诱、胁迫、教唆未成年人违法犯罪的，应当立即向公安机关报告。
条件义务
-/
def check_fc14fff78fca_22 : Clause := .duty "发现涉嫌引诱、胁迫、教唆未成年人违法犯罪的" "" "立即向公安机关报告"
theorem rule_fc14fff78fca_22 (f : Key → Fact) :
    evaluate check_fc14fff78fca_22 f = .opposed ↔ Opposed check_fc14fff78fca_22 f :=
  opposed_iff _ _
example : probes check_fc14fff78fca_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第五十九条（节选）　通过查询或者其他方式发现其工作人员具有上述行为的，应当及时解聘。
条件义务
-/
def check_fc14fff78fca_59 : Clause := .duty "通过查询或者其他方式发现其工作人员具有上述行为的" "" "及时解聘"
theorem rule_fc14fff78fca_59 (f : Key → Fact) :
    evaluate check_fc14fff78fca_59 f = .opposed ↔ Opposed check_fc14fff78fca_59 f :=
  opposed_iff _ _
example : probes check_fc14fff78fca_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第九十一条（节选）　民政部门承担临时监护或者长期监护职责的，财政、教育、卫生健康、公安等有关部门应当根据各自职责予以配合。
条件义务
-/
def check_fc14fff78fca_91 : Clause := .duty "民政部门承担临时监护或者长期监护职责的" "财政、教育、卫生健康、公安等有关部门" "根据各自职责予以配合"
theorem rule_fc14fff78fca_91 (f : Key → Fact) :
    evaluate check_fc14fff78fca_91 f = .opposed ↔ Opposed check_fc14fff78fca_91 f :=
  opposed_iff _ _
example : probes check_fc14fff78fca_91 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十八条（节选）　十分之一以上有选举权的村民或者五分之一以上村民代表联名向村民委员会书面提出要求罢免村务公开监督小组成员的，村民委员会应当召集村民会议或者村民代表会议决定。
条件义务
-/
def check_818dbe345820_18 : Clause := .duty "十分之一以上有选举权的村民或者五分之一以上村民代表联名向村民委员会书面提出要求罢免村务公开监督小组成员的" "村民委员会" "召集村民会议或者村民代表会议决定"
theorem rule_818dbe345820_18 (f : Key → Fact) :
    evaluate check_818dbe345820_18 f = .opposed ↔ Opposed check_818dbe345820_18 f :=
  opposed_iff _ _
example : probes check_818dbe345820_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十九条（节选）　村务公开监督小组、村民民主理财小组职数出现缺额的，村民委员会应当及时召集村民会议或者村民代表会议进行补选。
条件义务
-/
def check_818dbe345820_19 : Clause := .duty "村务公开监督小组、村民民主理财小组职数出现缺额的" "村民委员会" "及时召集村民会议或者村民代表会议进行补选"
theorem rule_818dbe345820_19 (f : Key → Fact) :
    evaluate check_818dbe345820_19 f = .opposed ↔ Opposed check_818dbe345820_19 f :=
  opposed_iff _ _
example : probes check_818dbe345820_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第二十二条（节选）　对违反组务公开规定的，应当及时予以纠正。
条件义务
-/
def check_818dbe345820_22 : Clause := .duty "对违反组务公开规定的" "" "及时予以纠正"
theorem rule_818dbe345820_22 (f : Key → Fact) :
    evaluate check_818dbe345820_22 f = .opposed ↔ Opposed check_818dbe345820_22 f :=
  opposed_iff _ _
example : probes check_818dbe345820_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十四条（节选）　村民选举委员会成员发生变动的，村民选举委员会应当及时予以公告。
条件义务
-/
def check_68b2532774be_14 : Clause := .duty "村民选举委员会成员发生变动的" "村民选举委员会" "及时予以公告"
theorem rule_68b2532774be_14 (f : Key → Fact) :
    evaluate check_68b2532774be_14 f = .opposed ↔ Opposed check_68b2532774be_14 f :=
  opposed_iff _ _
example : probes check_68b2532774be_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十九条（节选）　选举日因故推迟超过三十日的，应当对登记参加选举的村民名单重新核实并公布。
条件义务
-/
def check_68b2532774be_19 : Clause := .duty "选举日因故推迟超过三十日的" "" "对登记参加选举的村民名单重新核实并公布"
theorem rule_68b2532774be_19 (f : Key → Fact) :
    evaluate check_68b2532774be_19 f = .opposed ↔ Opposed check_68b2532774be_19 f :=
  opposed_iff _ _
example : probes check_68b2532774be_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十五条（节选）　村民委员会成员候选人自愿放弃候选人资格的，应当向村民选举委员会提出书面申请。
条件义务
-/
def check_68b2532774be_25 : Clause := .duty "村民委员会成员候选人自愿放弃候选人资格的" "" "向村民选举委员会提出书面申请"
theorem rule_68b2532774be_25 (f : Key → Fact) :
    evaluate check_68b2532774be_25 f = .opposed ↔ Opposed check_68b2532774be_25 f :=
  opposed_iff _ _
example : probes check_68b2532774be_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十一条（节选）　村民选举委员会应当当场确认选票是否有效，并将选票封存。
并列义务
-/
def check_68b2532774be_31 : Clause := .both "村民选举委员会" "当场确认选票是否有效" "将选票封存"
theorem rule_68b2532774be_31 (f : Key → Fact) :
    evaluate check_68b2532774be_31 f = .opposed ↔ Opposed check_68b2532774be_31 f :=
  opposed_iff _ _
example : probes check_68b2532774be_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十五条（节选）　候选人外的其他村民当选的，村民选举委员会应当报乡、民族乡、镇和县级村民委员会换届选举工作指导小组依法进行资格审查后予以确认。
条件义务
-/
def check_68b2532774be_35 : Clause := .duty "候选人外的其他村民当选的" "村民选举委员会" "报乡、民族乡、镇和县级村民委员会换届选举工作指导小组依法进行资格审查后予以确认"
theorem rule_68b2532774be_35 (f : Key → Fact) :
    evaluate check_68b2532774be_35 f = .opposed ↔ Opposed check_68b2532774be_35 f :=
  opposed_iff _ _
example : probes check_68b2532774be_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第五条（节选）　乡（镇）人民政府应当按照规定做好本行政区域内村镇供水管理的有关工作，并确定相应的管理人员。
并列义务
-/
def check_1bf635de57c3_5 : Clause := .both "乡（镇）人民政府" "按照规定做好本行政区域内村镇供水管理的有关工作" "确定相应的管理人员"
theorem rule_1bf635de57c3_5 (f : Key → Fact) :
    evaluate check_1bf635de57c3_5 f = .opposed ↔ Opposed check_1bf635de57c3_5 f :=
  opposed_iff _ _
example : probes check_1bf635de57c3_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得投入运行。
条件禁止
-/
def check_1bf635de57c3_13 : Clause := .ban "未经验收或者验收不合格的" "" "投入运行"
theorem rule_1bf635de57c3_13 (f : Key → Fact) :
    evaluate check_1bf635de57c3_13 f = .opposed ↔ Opposed check_1bf635de57c3_13 f :=
  opposed_iff _ _
example : probes check_1bf635de57c3_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第四十二条（节选）　经核准的供水水价需要变更的，应当依照法定的权限和程序重新报批。
条件义务
-/
def check_1bf635de57c3_42 : Clause := .duty "经核准的供水水价需要变更的" "" "依照法定的权限和程序重新报批"
theorem rule_1bf635de57c3_42 (f : Key → Fact) :
    evaluate check_1bf635de57c3_42 f = .opposed ↔ Opposed check_1bf635de57c3_42 f :=
  opposed_iff _ _
example : probes check_1bf635de57c3_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十二条（节选）　因科学研究、品种选育、文化交流、种质资源更新等特殊情况需要采集或者采伐的，应当按照规定报国务院林业草原主管部门或者省人民政府林业草原主管部门批准。
条件义务
-/
def check_87c33af3c91a_12 : Clause := .duty "因科学研究、品种选育、文化交流、种质资源更新等特殊情况需要采集或者采伐的" "" "按照规定报国务院林业草原主管部门或者省人民政府林业草原主管部门批准"
theorem rule_87c33af3c91a_12 (f : Key → Fact) :
    evaluate check_87c33af3c91a_12 f = .opposed ↔ Opposed check_87c33af3c91a_12 f :=
  opposed_iff _ _
example : probes check_87c33af3c91a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第十九条（节选）　委托服务内容涉及国家秘密的，应当委托具备相应保密资质的档案服务企业。
条件义务
-/
def check_0228fd29d47e_19 : Clause := .duty "委托服务内容涉及国家秘密的" "" "委托具备相应保密资质的档案服务企业"
theorem rule_0228fd29d47e_19 (f : Key → Fact) :
    evaluate check_0228fd29d47e_19 f = .opposed ↔ Opposed check_0228fd29d47e_19 f :=
  opposed_iff _ _
example : probes check_0228fd29d47e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十五条（节选）　县级以上地方各级档案主管部门应当按照国家有关规定汇集国家所有的具有永久保存价值的档案目录数据，并上传列入全省档案目录中。
并列义务
-/
def check_0228fd29d47e_35 : Clause := .both "县级以上地方各级档案主管部门" "按照国家有关规定汇集国家所有的具有永久保存价值的档案目录数据" "上传列入全省档案目录中"
theorem rule_0228fd29d47e_35 (f : Key → Fact) :
    evaluate check_0228fd29d47e_35 f = .opposed ↔ Opposed check_0228fd29d47e_35 f :=
  opposed_iff _ _
example : probes check_0228fd29d47e_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十五条（节选）　发生档案损毁、信息泄露等情形的，应当及时向县级以上地方档案主管部门报告。
条件义务
-/
def check_0228fd29d47e_45 : Clause := .duty "发生档案损毁、信息泄露等情形的" "" "及时向县级以上地方档案主管部门报告"
theorem rule_0228fd29d47e_45 (f : Key → Fact) :
    evaluate check_0228fd29d47e_45 f = .opposed ↔ Opposed check_0228fd29d47e_45 f :=
  opposed_iff _ _
example : probes check_0228fd29d47e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十四条（节选）　在森林防火区成片造林的，应当同时配套建设森林防火设施。
条件义务
-/
def check_b96fa3783d71_24 : Clause := .duty "在森林防火区成片造林的" "" "同时配套建设森林防火设施"
theorem rule_b96fa3783d71_24 (f : Key → Fact) :
    evaluate check_b96fa3783d71_24 f = .opposed ↔ Opposed check_b96fa3783d71_24 f :=
  opposed_iff _ _
example : probes check_b96fa3783d71_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十五条（节选）　确需砍伐林木的，应当依法报县级以上地方人民政府林业行政主管部门批准。
条件义务
-/
def check_b96fa3783d71_25 : Clause := .duty "确需砍伐林木的" "" "依法报县级以上地方人民政府林业行政主管部门批准"
theorem rule_b96fa3783d71_25 (f : Key → Fact) :
    evaluate check_b96fa3783d71_25 f = .opposed ↔ Opposed check_b96fa3783d71_25 f :=
  opposed_iff _ _
example : probes check_b96fa3783d71_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第三十一条（节选）　经检疫发现检疫对象和其他危险性病、虫、杂草的，必须按省植物检疫机构的意见处理。
条件义务
-/
def check_e3255757ff90_31 : Clause := .duty "经检疫发现检疫对象和其他危险性病、虫、杂草的" "" "按省植物检疫机构的意见处理"
theorem rule_e3255757ff90_31 (f : Key → Fact) :
    evaluate check_e3255757ff90_31 f = .opposed ↔ Opposed check_e3255757ff90_31 f :=
  opposed_iff _ _
example : probes check_e3255757ff90_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第九条（节选）　对不违背上述原则和规定的，应当予以批准。
条件义务
-/
def check_b079fe003397_9 : Clause := .duty "对不违背上述原则和规定的" "" "予以批准"
theorem rule_b079fe003397_9 (f : Key → Fact) :
    evaluate check_b079fe003397_9 f = .opposed ↔ Opposed check_b079fe003397_9 f :=
  opposed_iff _ _
example : probes check_b079fe003397_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十五条（节选）　有关部门、企业事业单位制定的其他突发事件应急预案中涉及气象灾害防御的，应当与本行政区域的气象灾害应急预案相衔接。
条件义务
-/
def check_4be96bf117c6_15 : Clause := .duty "有关部门、企业事业单位制定的其他突发事件应急预案中涉及气象灾害防御的" "" "与本行政区域的气象灾害应急预案相衔接"
theorem rule_4be96bf117c6_15 (f : Key → Fact) :
    evaluate check_4be96bf117c6_15 f = .opposed ↔ Opposed check_4be96bf117c6_15 f :=
  opposed_iff _ _
example : probes check_4be96bf117c6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十四条（节选）　船舶需要护航的，应当向航务海事管理机构书面提出护航申请。
条件义务
-/
def check_034771c40f9d_24 : Clause := .duty "船舶需要护航的" "" "向航务海事管理机构书面提出护航申请"
theorem rule_034771c40f9d_24 (f : Key → Fact) :
    evaluate check_034771c40f9d_24 f = .opposed ↔ Opposed check_034771c40f9d_24 f :=
  opposed_iff _ _
example : probes check_034771c40f9d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十八条（节选）　因工程建设、施工或者挖砂采石造成航道碍航、断航或者航道、航道设施损毁的，建设、施工或者挖砂采石单位应当及时予以恢复或者予以赔偿。
条件义务
-/
def check_034771c40f9d_38 : Clause := .duty "因工程建设、施工或者挖砂采石造成航道碍航、断航或者航道、航道设施损毁的" "建设、施工或者挖砂采石单位" "及时予以恢复或者予以赔偿"
theorem rule_034771c40f9d_38 (f : Key → Fact) :
    evaluate check_034771c40f9d_38 f = .opposed ↔ Opposed check_034771c40f9d_38 f :=
  opposed_iff _ _
example : probes check_034771c40f9d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三条（节选）　县级以上地方人民政府应当将水文事业纳入本级国民经济和社会发展规划，并依照相关规定将水文工作纳入水资源管理制度和河湖长制的目标责任考核。
并列义务
-/
def check_4a58e0a5b1a2_3 : Clause := .both "县级以上地方人民政府" "将水文事业纳入本级国民经济和社会发展规划" "依照相关规定将水文工作纳入水资源管理制度和河湖长制的目标责任考核"
theorem rule_4a58e0a5b1a2_3 (f : Key → Fact) :
    evaluate check_4a58e0a5b1a2_3 f = .opposed ↔ Opposed check_4a58e0a5b1a2_3 f :=
  opposed_iff _ _
example : probes check_4a58e0a5b1a2_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第九条（节选）　县级以上地方各级人民政府应当加强水利基础设施建设，并将其纳入本级国民经济和社会发展计划。
并列义务
-/
def check_f870708159c4_9 : Clause := .both "县级以上地方各级人民政府" "加强水利基础设施建设" "将其纳入本级国民经济和社会发展计划"
theorem rule_f870708159c4_9 (f : Key → Fact) :
    evaluate check_f870708159c4_9 f = .opposed ↔ Opposed check_f870708159c4_9 f :=
  opposed_iff _ _
example : probes check_f870708159c4_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第十七条（节选）　未开展规划水资源论证或者论证认定不符合水资源刚性约束控制要求的，规划审批机关不得批准相关规划。
条件禁止
-/
def check_f870708159c4_17 : Clause := .ban "未开展规划水资源论证或者论证认定不符合水资源刚性约束控制要求的" "规划审批机关" "批准相关规划"
theorem rule_f870708159c4_17 (f : Key → Fact) :
    evaluate check_f870708159c4_17 f = .opposed ↔ Opposed check_f870708159c4_17 f :=
  opposed_iff _ _
example : probes check_f870708159c4_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十三条（节选）　已建工程未设置生态流量泄放和监测设施的，应当在规定时限内完成建设。
条件义务
-/
def check_f870708159c4_33 : Clause := .duty "已建工程未设置生态流量泄放和监测设施的" "" "在规定时限内完成建设"
theorem rule_f870708159c4_33 (f : Key → Fact) :
    evaluate check_f870708159c4_33 f = .opposed ↔ Opposed check_f870708159c4_33 f :=
  opposed_iff _ _
example : probes check_f870708159c4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十六条（节选）　县级以上地方各级人民政府水行政主管部门应当制定主要江河流域和跨流域（区域）调水工程的水资源调度方案，并与上级主管部门相关调度方案协调一致。
并列义务
-/
def check_f870708159c4_36 : Clause := .both "县级以上地方各级人民政府水行政主管部门" "制定主要江河流域和跨流域（区域）调水工程的水资源调度方案" "与上级主管部门相关调度方案协调一致"
theorem rule_f870708159c4_36 (f : Key → Fact) :
    evaluate check_f870708159c4_36 f = .opposed ↔ Opposed check_f870708159c4_36 f :=
  opposed_iff _ _
example : probes check_f870708159c4_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十二条（节选）　建设项目需要取水的，应当进行水资源论证。
条件义务
-/
def check_f870708159c4_42 : Clause := .duty "建设项目需要取水的" "" "进行水资源论证"
theorem rule_f870708159c4_42 (f : Key → Fact) :
    evaluate check_f870708159c4_42 f = .opposed ↔ Opposed check_f870708159c4_42 f :=
  opposed_iff _ _
example : probes check_f870708159c4_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十七条（节选）　重点取水户和重点监控用水单位应当建设远程在线取用水计量监测设施，并将监测数据实时接入县级以上水行政主管部门建设的水资源监测信息系统。
并列义务
-/
def check_f870708159c4_47 : Clause := .both "重点取水户和重点监控用水单位" "建设远程在线取用水计量监测设施" "将监测数据实时接入县级以上水行政主管部门建设的水资源监测信息系统"
theorem rule_f870708159c4_47 (f : Key → Fact) :
    evaluate check_f870708159c4_47 f = .opposed ↔ Opposed check_f870708159c4_47 f :=
  opposed_iff _ _
example : probes check_f870708159c4_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第八条（节选）　确需取消、变更和转让的，必须报经原审批机构核准。
条件义务
-/
def check_5395ba9b949f_8 : Clause := .duty "确需取消、变更和转让的" "" "报经原审批机构核准"
theorem rule_5395ba9b949f_8 (f : Key → Fact) :
    evaluate check_5395ba9b949f_8 f = .opposed ↔ Opposed check_5395ba9b949f_8 f :=
  opposed_iff _ _
example : probes check_5395ba9b949f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十三条（节选）　因工程施工造成航道中断、恶化或航道设施损毁的，建设单位应当承担补偿或赔偿责任。
条件义务
-/
def check_5395ba9b949f_23 : Clause := .duty "因工程施工造成航道中断、恶化或航道设施损毁的" "建设单位" "承担补偿或赔偿责任"
theorem rule_5395ba9b949f_23 (f : Key → Fact) :
    evaluate check_5395ba9b949f_23 f = .opposed ↔ Opposed check_5395ba9b949f_23 f :=
  opposed_iff _ _
example : probes check_5395ba9b949f_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十八条（节选）　申请船员适任证书考试的人员应当具备国家规定的资格和资历，并按规定程序向航务管理机构提出申请。
并列义务
-/
def check_5395ba9b949f_38 : Clause := .both "申请船员适任证书考试的人员" "具备国家规定的资格和资历" "按规定程序向航务管理机构提出申请"
theorem rule_5395ba9b949f_38 (f : Key → Fact) :
    evaluate check_5395ba9b949f_38 f = .opposed ↔ Opposed check_5395ba9b949f_38 f :=
  opposed_iff _ _
example : probes check_5395ba9b949f_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十条（节选）　公示牌所载信息发生变化的，应当及时更新。
条件义务
-/
def check_f73a5d331b4b_30 : Clause := .duty "公示牌所载信息发生变化的" "" "及时更新"
theorem rule_f73a5d331b4b_30 (f : Key → Fact) :
    evaluate check_f73a5d331b4b_30 f = .opposed ↔ Opposed check_f73a5d331b4b_30 f :=
  opposed_iff _ _
example : probes check_f73a5d331b4b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b32afa95762a
原文节选
第十七条（节选）　经申请地法律援助机构认定符合法律援助条件的，应当在三日内移送事由发生地法律援助机构办理。
条件义务
-/
def check_7debec27dd99_17 : Clause := .duty "经申请地法律援助机构认定符合法律援助条件的" "" "在三日内移送事由发生地法律援助机构办理"
theorem rule_7debec27dd99_17 (f : Key → Fact) :
    evaluate check_7debec27dd99_17 f = .opposed ↔ Opposed check_7debec27dd99_17 f :=
  opposed_iff _ _
example : probes check_7debec27dd99_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第八条（节选）　卫星导航定位基准站的建设和运行维护单位应当建立数据安全保障制度，并遵守保密法律、行政法规的规定。
并列义务
-/
def check_1e26ca2df728_8 : Clause := .both "卫星导航定位基准站的建设和运行维护单位" "建立数据安全保障制度" "遵守保密法律、行政法规的规定"
theorem rule_1e26ca2df728_8 (f : Key → Fact) :
    evaluate check_1e26ca2df728_8 f = .opposed ↔ Opposed check_1e26ca2df728_8 f :=
  opposed_iff _ _
example : probes check_1e26ca2df728_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第二十五条（节选）　测绘地理信息主管部门审查同意的，应当以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求。
条件义务
-/
def check_1e26ca2df728_25 : Clause := .duty "测绘地理信息主管部门审查同意的" "" "以书面形式告知测绘成果的秘密等级、保密要求以及相关著作权保护要求"
theorem rule_1e26ca2df728_25 (f : Key → Fact) :
    evaluate check_1e26ca2df728_25 f = .opposed ↔ Opposed check_1e26ca2df728_25 f :=
  opposed_iff _ _
example : probes check_1e26ca2df728_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735015415a1c7c
原文节选
第四十三条（节选）　地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的，应当遵守法律、行政法规关于个人信息保护的规定。
条件义务
-/
def check_1e26ca2df728_43 : Clause := .duty "地理信息生产、利用单位和互联网地图服务提供者收集、使用用户个人信息的" "" "遵守法律、行政法规关于个人信息保护的规定"
theorem rule_1e26ca2df728_43 (f : Key → Fact) :
    evaluate check_1e26ca2df728_43 f = .opposed ↔ Opposed check_1e26ca2df728_43 f :=
  opposed_iff _ _
example : probes check_1e26ca2df728_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十四条（节选）　经营者从事代理、专营、专卖、厂家直销、特约经销、特约维修等活动的，应当持有与商品或者服务提供者签订的合法有效的证明文件。
条件义务
-/
def check_4ba3cd5029e6_14 : Clause := .duty "经营者从事代理、专营、专卖、厂家直销、特约经销、特约维修等活动的" "" "持有与商品或者服务提供者签订的合法有效的证明文件"
theorem rule_4ba3cd5029e6_14 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_14 f = .opposed ↔ Opposed check_4ba3cd5029e6_14 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十三条（节选）　给消费者造成人身伤害以及其他不良后果的，应当承担相应民事责任。
条件义务
-/
def check_4ba3cd5029e6_23 : Clause := .duty "给消费者造成人身伤害以及其他不良后果的" "" "承担相应民事责任"
theorem rule_4ba3cd5029e6_23 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_23 f = .opposed ↔ Opposed check_4ba3cd5029e6_23 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十四条（节选）　非因不可抗力使约定无法履行的，应当给予经济补偿。
条件义务
-/
def check_4ba3cd5029e6_24 : Clause := .duty "非因不可抗力使约定无法履行的" "" "给予经济补偿"
theorem rule_4ba3cd5029e6_24 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_24 f = .opposed ↔ Opposed check_4ba3cd5029e6_24 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十五条（节选）　不能设立保障设施的，应当设立醒目警示标志。
条件义务
-/
def check_4ba3cd5029e6_25 : Clause := .duty "不能设立保障设施的" "" "设立醒目警示标志"
theorem rule_4ba3cd5029e6_25 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_25 f = .opposed ↔ Opposed check_4ba3cd5029e6_25 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二十九条（节选）　因故改变活动内容的，应当事前告知消费者。
条件义务
-/
def check_4ba3cd5029e6_29 : Clause := .duty "因故改变活动内容的" "" "事前告知消费者"
theorem rule_4ba3cd5029e6_29 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_29 f = .opposed ↔ Opposed check_4ba3cd5029e6_29 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十二条（节选）　提供农业生产资料、农业生产技术及信息服务的经营者因过错给消费者农业生产造成损失的，应当依法承担相应赔偿责任。
条件义务
-/
def check_4ba3cd5029e6_42 : Clause := .duty "提供农业生产资料、农业生产技术及信息服务的经营者因过错给消费者农业生产造成损失的" "" "依法承担相应赔偿责任"
theorem rule_4ba3cd5029e6_42 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_42 f = .opposed ↔ Opposed check_4ba3cd5029e6_42 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十一条（节选）　经营者无法证明的，应当承担相应的责任。
条件义务
-/
def check_4ba3cd5029e6_61 : Clause := .duty "经营者无法证明的" "" "承担相应的责任"
theorem rule_4ba3cd5029e6_61 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_61 f = .opposed ↔ Opposed check_4ba3cd5029e6_61 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十三条（节选）　损害消费者合法权益的企业分立或者合并的，变更后承受其权利义务的企业应当承担赔偿责任。
条件义务
-/
def check_4ba3cd5029e6_63 : Clause := .duty "损害消费者合法权益的企业分立或者合并的" "变更后承受其权利义务的企业" "承担赔偿责任"
theorem rule_4ba3cd5029e6_63 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_63 f = .opposed ↔ Opposed check_4ba3cd5029e6_63 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十五条（节选）　经营者提供商品或者服务有欺诈行为的，应当按照消费者的要求增加赔偿。
条件义务
-/
def check_4ba3cd5029e6_65 : Clause := .duty "经营者提供商品或者服务有欺诈行为的" "" "按照消费者的要求增加赔偿"
theorem rule_4ba3cd5029e6_65 (f : Key → Fact) :
    evaluate check_4ba3cd5029e6_65 f = .opposed ↔ Opposed check_4ba3cd5029e6_65 f :=
  opposed_iff _ _
example : probes check_4ba3cd5029e6_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十八条（节选）　起火单位应当组织扑救初起火灾，并如实向消防救援人员提供火灾现场有关信息。
并列义务
-/
def check_f0d06874fe7c_58 : Clause := .both "起火单位" "组织扑救初起火灾" "如实向消防救援人员提供火灾现场有关信息"
theorem rule_f0d06874fe7c_58 (f : Key → Fact) :
    evaluate check_f0d06874fe7c_58 f = .opposed ↔ Opposed check_f0d06874fe7c_58 f :=
  opposed_iff _ _
example : probes check_f0d06874fe7c_58 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第六十一条（节选）　起火单位和有关人员应当保护灾后现场，并如实提供与火灾调查有关的情况。
并列义务
-/
def check_f0d06874fe7c_61 : Clause := .both "起火单位和有关人员" "保护灾后现场" "如实提供与火灾调查有关的情况"
theorem rule_f0d06874fe7c_61 (f : Key → Fact) :
    evaluate check_f0d06874fe7c_61 f = .opposed ↔ Opposed check_f0d06874fe7c_61 f :=
  opposed_iff _ _
example : probes check_f0d06874fe7c_61 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第八条（节选）　涉及安全控制区域或者国家规定的其他涉及国家安全事项的建设项目的，国家安全机关应当参与国土空间规划委员会的规划审议。
条件义务
-/
def check_728a3ac85c09_8 : Clause := .duty "涉及安全控制区域或者国家规定的其他涉及国家安全事项的建设项目的" "国家安全机关" "参与国土空间规划委员会的规划审议"
theorem rule_728a3ac85c09_8 (f : Key → Fact) :
    evaluate check_728a3ac85c09_8 f = .opposed ↔ Opposed check_728a3ac85c09_8 f :=
  opposed_iff _ _
example : probes check_728a3ac85c09_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十三条（节选）　涉及国家安全事项的建设项目需要设置国家安全防范设施、设备的，应当与主体工程同时设计、同时建设、同时投入使用。
条件义务
-/
def check_728a3ac85c09_13 : Clause := .duty "涉及国家安全事项的建设项目需要设置国家安全防范设施、设备的" "" "与主体工程同时设计、同时建设、同时投入使用"
theorem rule_728a3ac85c09_13 (f : Key → Fact) :
    evaluate check_728a3ac85c09_13 f = .opposed ↔ Opposed check_728a3ac85c09_13 f :=
  opposed_iff _ _
example : probes check_728a3ac85c09_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十四条（节选）　涉及国家安全防范设施、设备管线预埋以及电磁屏蔽结构等隐蔽工程的，建设单位应当在隐蔽以前及时通知国家安全机关进行核验。
条件义务
-/
def check_728a3ac85c09_14 : Clause := .duty "涉及国家安全防范设施、设备管线预埋以及电磁屏蔽结构等隐蔽工程的" "建设单位" "在隐蔽以前及时通知国家安全机关进行核验"
theorem rule_728a3ac85c09_14 (f : Key → Fact) :
    evaluate check_728a3ac85c09_14 f = .opposed ↔ Opposed check_728a3ac85c09_14 f :=
  opposed_iff _ _
example : probes check_728a3ac85c09_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十五条（节选）　被许可人变更安全控制区域内的建设项目名称、功能、用途、地址、设计方案以及项目投资人、所有人等要素的，应当在变更前向作出许可决定的国家安全机关提出申请。
条件义务
-/
def check_728a3ac85c09_15 : Clause := .duty "被许可人变更安全控制区域内的建设项目名称、功能、用途、地址、设计方案以及项目投资人、所有人等要素的" "" "在变更前向作出许可决定的国家安全机关提出申请"
theorem rule_728a3ac85c09_15 (f : Key → Fact) :
    evaluate check_728a3ac85c09_15 f = .opposed ↔ Opposed check_728a3ac85c09_15 f :=
  opposed_iff _ _
example : probes check_728a3ac85c09_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第九条（节选）　非居民用户的主要负责人应当将燃气安全纳入本单位的安全生产工作，并对本单位燃气使用安全负责。
并列义务
-/
def check_ce5c5d4d2554_9 : Clause := .both "非居民用户的主要负责人" "将燃气安全纳入本单位的安全生产工作" "对本单位燃气使用安全负责"
theorem rule_ce5c5d4d2554_9 (f : Key → Fact) :
    evaluate check_ce5c5d4d2554_9 f = .opposed ↔ Opposed check_ce5c5d4d2554_9 f :=
  opposed_iff _ _
example : probes check_ce5c5d4d2554_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第十八条（节选）　新建、改建房屋建筑需配套建设燃气设施的，建设单位应当会同燃气经营企业确定包括燃气供应方式、配套设施建设安排等内容的燃气供应方案。
条件义务
-/
def check_ce5c5d4d2554_18 : Clause := .duty "新建、改建房屋建筑需配套建设燃气设施的" "建设单位" "会同燃气经营企业确定包括燃气供应方式、配套设施建设安排等内容的燃气供应方案"
theorem rule_ce5c5d4d2554_18 (f : Key → Fact) :
    evaluate check_ce5c5d4d2554_18 f = .opposed ↔ Opposed check_ce5c5d4d2554_18 f :=
  opposed_iff _ _
example : probes check_ce5c5d4d2554_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第三十九条（节选）　县级以上地方人民政府市场监管部门应当加强对生产、销售环节燃气燃烧器具、连接管等燃气相关产品质量的监督管理，并向社会公布监督检查结果。
并列义务
-/
def check_ce5c5d4d2554_39 : Clause := .both "县级以上地方人民政府市场监管部门" "加强对生产、销售环节燃气燃烧器具、连接管等燃气相关产品质量的监督管理" "向社会公布监督检查结果"
theorem rule_ce5c5d4d2554_39 (f : Key → Fact) :
    evaluate check_ce5c5d4d2554_39 f = .opposed ↔ Opposed check_ce5c5d4d2554_39 f :=
  opposed_iff _ _
example : probes check_ce5c5d4d2554_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十一条（节选）　新建房屋建筑使用管道燃气的，建设单位应当按照国家规定安装燃气泄漏报警和切断装置。
条件义务
-/
def check_ce5c5d4d2554_41 : Clause := .duty "新建房屋建筑使用管道燃气的" "建设单位" "按照国家规定安装燃气泄漏报警和切断装置"
theorem rule_ce5c5d4d2554_41 (f : Key → Fact) :
    evaluate check_ce5c5d4d2554_41 f = .opposed ↔ Opposed check_ce5c5d4d2554_41 f :=
  opposed_iff _ _
example : probes check_ce5c5d4d2554_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第六十条（节选）　燃气经营企业发现燃气用户违反安全用气规定或者存在安全隐患的，应当及时告知燃气用户并提出书面整改建议。
条件义务
-/
def check_ce5c5d4d2554_60 : Clause := .duty "燃气经营企业发现燃气用户违反安全用气规定或者存在安全隐患的" "" "及时告知燃气用户并提出书面整改建议"
theorem rule_ce5c5d4d2554_60 (f : Key → Fact) :
    evaluate check_ce5c5d4d2554_60 f = .opposed ↔ Opposed check_ce5c5d4d2554_60 f :=
  opposed_iff _ _
example : probes check_ce5c5d4d2554_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十三条（节选）　预收物业费的，不得超过合同有效期的剩余期限。
条件禁止
-/
def check_c3961b007c34_63 : Clause := .ban "预收物业费的" "" "超过合同有效期的剩余期限"
theorem rule_c3961b007c34_63 (f : Key → Fact) :
    evaluate check_c3961b007c34_63 f = .opposed ↔ Opposed check_c3961b007c34_63 f :=
  opposed_iff _ _
example : probes check_c3961b007c34_63 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十一条（节选）　建设单位出租（售）车位（库）的，应当至少提前十五日在物业服务区域显著位置和通过互联网方式公示拟出租（售）车位（库）的数量、相关证明文件和租售价格及承租（购买）人条件等信息。
条件义务
-/
def check_c3961b007c34_81 : Clause := .duty "建设单位出租（售）车位（库）的" "" "至少提前十五日在物业服务区域显著位置和通过互联网方式公示拟出租（售）车位（库）的数量、相关证明文件和租售价格及承租（购买）人条件等信息"
theorem rule_c3961b007c34_81 (f : Key → Fact) :
    evaluate check_c3961b007c34_81 f = .opposed ↔ Opposed check_c3961b007c34_81 f :=
  opposed_iff _ _
example : probes check_c3961b007c34_81 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十八条（节选）　房屋灭失的，应当返还建筑物及其附属设施的维修资金账户中对应房屋的结余资金。
条件义务
-/
def check_c3961b007c34_88 : Clause := .duty "房屋灭失的" "" "返还建筑物及其附属设施的维修资金账户中对应房屋的结余资金"
theorem rule_c3961b007c34_88 (f : Key → Fact) :
    evaluate check_c3961b007c34_88 f = .opposed ↔ Opposed check_c3961b007c34_88 f :=
  opposed_iff _ _
example : probes check_c3961b007c34_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第九十六条（节选）　县（市、区）人民政府有关行政主管部门接到投诉、举报的，应当及时依法处理。
条件义务
-/
def check_c3961b007c34_96 : Clause := .duty "县（市、区）人民政府有关行政主管部门接到投诉、举报的" "" "及时依法处理"
theorem rule_c3961b007c34_96 (f : Key → Fact) :
    evaluate check_c3961b007c34_96 f = .opposed ↔ Opposed check_c3961b007c34_96 f :=
  opposed_iff _ _
example : probes check_c3961b007c34_96 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第四十九条（节选）　需要调整区域范围的，应当按照原划定的程序进行。
条件义务
-/
def check_e344322d1fe5_49 : Clause := .duty "需要调整区域范围的" "" "按照原划定的程序进行"
theorem rule_e344322d1fe5_49 (f : Key → Fact) :
    evaluate check_e344322d1fe5_49 f = .opposed ↔ Opposed check_e344322d1fe5_49 f :=
  opposed_iff _ _
example : probes check_e344322d1fe5_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第二十八条（节选）　经营主体终止经营或者经营期满不再经营的，应当履行法定和约定义务。
条件义务
-/
def check_2bb447e90871_28 : Clause := .duty "经营主体终止经营或者经营期满不再经营的" "" "履行法定和约定义务"
theorem rule_2bb447e90871_28 (f : Key → Fact) :
    evaluate check_2bb447e90871_28 f = .opposed ↔ Opposed check_2bb447e90871_28 f :=
  opposed_iff _ _
example : probes check_2bb447e90871_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第十八条（节选）　发现有明显不良生态环境影响的，应当及时提出并落实改进措施。
条件义务
-/
def check_138321ee86d2_18 : Clause := .duty "发现有明显不良生态环境影响的" "" "及时提出并落实改进措施"
theorem rule_138321ee86d2_18 (f : Key → Fact) :
    evaluate check_138321ee86d2_18 f = .opposed ↔ Opposed check_138321ee86d2_18 f :=
  opposed_iff _ _
example : probes check_138321ee86d2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十四条（节选）　具备电信线路入地条件的，电信业务经营者不得在城市规划区建设用地范围内建设架空电信线路。
条件禁止
-/
def check_6a83c535926b_14 : Clause := .ban "具备电信线路入地条件的" "电信业务经营者" "在城市规划区建设用地范围内建设架空电信线路"
theorem rule_6a83c535926b_14 (f : Key → Fact) :
    evaluate check_6a83c535926b_14 f = .opposed ↔ Opposed check_6a83c535926b_14 f :=
  opposed_iff _ _
example : probes check_6a83c535926b_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十五条（节选）　需要在居住区设置的，应当优先设置在非居住建筑物上。
条件义务
-/
def check_6a83c535926b_15 : Clause := .duty "需要在居住区设置的" "" "优先设置在非居住建筑物上"
theorem rule_6a83c535926b_15 (f : Key → Fact) :
    evaluate check_6a83c535926b_15 f = .opposed ↔ Opposed check_6a83c535926b_15 f :=
  opposed_iff _ _
example : probes check_6a83c535926b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十八条（节选）　城镇新建居民住宅小区和住宅建筑的施工图设计文件不符合光纤到户国家强制性标准的，施工图审查机构应当退回建设单位重新修改。
条件义务
-/
def check_6a83c535926b_18 : Clause := .duty "城镇新建居民住宅小区和住宅建筑的施工图设计文件不符合光纤到户国家强制性标准的" "施工图审查机构" "退回建设单位重新修改"
theorem rule_6a83c535926b_18 (f : Key → Fact) :
    evaluate check_6a83c535926b_18 f = .opposed ↔ Opposed check_6a83c535926b_18 f :=
  opposed_iff _ _
example : probes check_6a83c535926b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十七条（节选）　后建设施造成先建设施损坏或者使用价值降低的，应当依法补偿。
条件义务
-/
def check_6a83c535926b_27 : Clause := .duty "后建设施造成先建设施损坏或者使用价值降低的" "" "依法补偿"
theorem rule_6a83c535926b_27 (f : Key → Fact) :
    evaluate check_6a83c535926b_27 f = .opposed ↔ Opposed check_6a83c535926b_27 f :=
  opposed_iff _ _
example : probes check_6a83c535926b_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第十五条（节选）　原电梯制造单位不再具有相应资质的，应当由取得相应许可的单位实施改造、修理。
条件义务
-/
def check_435a94e3f23a_15 : Clause := .duty "原电梯制造单位不再具有相应资质的" "" "由取得相应许可的单位实施改造、修理"
theorem rule_435a94e3f23a_15 (f : Key → Fact) :
    evaluate check_435a94e3f23a_15 f = .opposed ↔ Opposed check_435a94e3f23a_15 f :=
  opposed_iff _ _
example : probes check_435a94e3f23a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第四十五条（节选）　电梯发生事故的，电梯管理单位应当及时向电梯所在地县（市、区）人民政府市场监管部门和有关部门报告。
条件义务
-/
def check_435a94e3f23a_45 : Clause := .duty "电梯发生事故的" "电梯管理单位" "及时向电梯所在地县（市、区）人民政府市场监管部门和有关部门报告"
theorem rule_435a94e3f23a_45 (f : Key → Fact) :
    evaluate check_435a94e3f23a_45 f = .opposed ↔ Opposed check_435a94e3f23a_45 f :=
  opposed_iff _ _
example : probes check_435a94e3f23a_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第十三条（节选）　电子商务平台经营者发现平台内食盐经营者有违法行为的，应当依法采取必要的处置措施并立即报告市场监管部门或者盐业主管部门。
条件义务
-/
def check_1e9cd5f54d14_13 : Clause := .duty "电子商务平台经营者发现平台内食盐经营者有违法行为的" "" "依法采取必要的处置措施并立即报告市场监管部门或者盐业主管部门"
theorem rule_1e9cd5f54d14_13 (f : Key → Fact) :
    evaluate check_1e9cd5f54d14_13 f = .opposed ↔ Opposed check_1e9cd5f54d14_13 f :=
  opposed_iff _ _
example : probes check_1e9cd5f54d14_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第七条（节选）　国家另有发放卡、证、电子二维码等要求的，应当推进与社会保障卡融合使用。
条件义务
-/
def check_8b2d32049fc0_7 : Clause := .duty "国家另有发放卡、证、电子二维码等要求的" "" "推进与社会保障卡融合使用"
theorem rule_8b2d32049fc0_7 (f : Key → Fact) :
    evaluate check_8b2d32049fc0_7 f = .opposed ↔ Opposed check_8b2d32049fc0_7 f :=
  opposed_iff _ _
example : probes check_8b2d32049fc0_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十六条（节选）　作为失信信息记录的，应当告知失信主体事由、依据以及依法享有的权利。
条件义务
-/
def check_cce8bf4aba01_36 : Clause := .duty "作为失信信息记录的" "" "告知失信主体事由、依据以及依法享有的权利"
theorem rule_cce8bf4aba01_36 (f : Key → Fact) :
    evaluate check_cce8bf4aba01_36 f = .opposed ↔ Opposed check_cce8bf4aba01_36 f :=
  opposed_iff _ _
example : probes check_cce8bf4aba01_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十二条（节选）　信用主体提出异议的，应当予以核实并在规定时限内反馈结果。
条件义务
-/
def check_cce8bf4aba01_42 : Clause := .duty "信用主体提出异议的" "" "予以核实并在规定时限内反馈结果"
theorem rule_cce8bf4aba01_42 (f : Key → Fact) :
    evaluate check_cce8bf4aba01_42 f = .opposed ↔ Opposed check_cce8bf4aba01_42 f :=
  opposed_iff _ _
example : probes check_cce8bf4aba01_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第四十三条（节选）　法人、非法人组织等被认定为严重失信主体的，应当依照国家有关规定将其法定代表人、主要负责人、实际控制人纳入失信记录。
条件义务
-/
def check_cce8bf4aba01_43 : Clause := .duty "法人、非法人组织等被认定为严重失信主体的" "" "依照国家有关规定将其法定代表人、主要负责人、实际控制人纳入失信记录"
theorem rule_cce8bf4aba01_43 (f : Key → Fact) :
    evaluate check_cce8bf4aba01_43 f = .opposed ↔ Opposed check_cce8bf4aba01_43 f :=
  opposed_iff _ _
example : probes check_cce8bf4aba01_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第十七条（节选）　心理咨询人员发现接受咨询的人员可能患有精神障碍的，应当建议其到符合法律规定的医疗机构就诊。
条件义务
-/
def check_04f118b6afa8_17 : Clause := .duty "心理咨询人员发现接受咨询的人员可能患有精神障碍的" "" "建议其到符合法律规定的医疗机构就诊"
theorem rule_04f118b6afa8_17 (f : Key → Fact) :
    evaluate check_04f118b6afa8_17 f = .opposed ↔ Opposed check_04f118b6afa8_17 f :=
  opposed_iff _ _
example : probes check_04f118b6afa8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二十二条（节选）　监护人履责有困难的，村（居）民委员会应当协助其接受定期门诊治疗和社区随访。
条件义务
-/
def check_04f118b6afa8_22 : Clause := .duty "监护人履责有困难的" "村（居）民委员会" "协助其接受定期门诊治疗和社区随访"
theorem rule_04f118b6afa8_22 (f : Key → Fact) :
    evaluate check_04f118b6afa8_22 f = .opposed ↔ Opposed check_04f118b6afa8_22 f :=
  opposed_iff _ _
example : probes check_04f118b6afa8_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十五条（节选）　县级以上地方红十字会通过互联网开展公开募捐活动的，应当在国务院民政部门统一或者指定的信息平台发布公开募捐信息。
条件义务
-/
def check_1228c84fcc44_25 : Clause := .duty "县级以上地方红十字会通过互联网开展公开募捐活动的" "" "在国务院民政部门统一或者指定的信息平台发布公开募捐信息"
theorem rule_1228c84fcc44_25 (f : Key → Fact) :
    evaluate check_1228c84fcc44_25 f = .opposed ↔ Opposed check_1228c84fcc44_25 f :=
  opposed_iff _ _
example : probes check_1228c84fcc44_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十六条（节选）　捐赠人匿名或者放弃接受捐赠票据的，应当做好相关记录。
条件义务
-/
def check_1228c84fcc44_26 : Clause := .duty "捐赠人匿名或者放弃接受捐赠票据的" "" "做好相关记录"
theorem rule_1228c84fcc44_26 (f : Key → Fact) :
    evaluate check_1228c84fcc44_26 f = .opposed ↔ Opposed check_1228c84fcc44_26 f :=
  opposed_iff _ _
example : probes check_1228c84fcc44_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十七条（节选）　捐赠人捐赠本企业产品的，应当依法承担产品质量责任和义务。
条件义务
-/
def check_1228c84fcc44_27 : Clause := .duty "捐赠人捐赠本企业产品的" "" "依法承担产品质量责任和义务"
theorem rule_1228c84fcc44_27 (f : Key → Fact) :
    evaluate check_1228c84fcc44_27 f = .opposed ↔ Opposed check_1228c84fcc44_27 f :=
  opposed_iff _ _
example : probes check_1228c84fcc44_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十三条（节选）　确需变更的，必须经原批准机关审批。
条件义务
-/
def check_1da57659e7a6_13 : Clause := .duty "确需变更的" "" "经原批准机关审批"
theorem rule_1da57659e7a6_13 (f : Key → Fact) :
    evaluate check_1da57659e7a6_13 f = .opposed ↔ Opposed check_1da57659e7a6_13 f :=
  opposed_iff _ _
example : probes check_1da57659e7a6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十八条（节选）　因勘察设计、架设线路、铺设管道、修渠筑路等工程建设需要修剪、移植、砍伐林木、损毁绿地的，必须按规定向有关主管部门办理审批手续。
条件义务
-/
def check_1da57659e7a6_28 : Clause := .duty "因勘察设计、架设线路、铺设管道、修渠筑路等工程建设需要修剪、移植、砍伐林木、损毁绿地的" "" "按规定向有关主管部门办理审批手续"
theorem rule_1da57659e7a6_28 (f : Key → Fact) :
    evaluate check_1da57659e7a6_28 f = .opposed ↔ Opposed check_1da57659e7a6_28 f :=
  opposed_iff _ _
example : probes check_1da57659e7a6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十六条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府应当组织交通运输等主管部门在老鹰水库饮用水水源保护区内的县乡公路、省道、国道、高速公路设置交通警示标志牌，并按照相关规定设置必要的防护设施。
并列义务
-/
def check_e9444439b58a_26 : Clause := .both "成都市、资阳市以及水源所在地的县（市、区）人民政府" "组织交通运输等主管部门在老鹰水库饮用水水源保护区内的县乡公路、省道、国道、高速公路设置交通警示标志牌" "按照相关规定设置必要的防护设施"
theorem rule_e9444439b58a_26 (f : Key → Fact) :
    evaluate check_e9444439b58a_26 f = .opposed ↔ Opposed check_e9444439b58a_26 f :=
  opposed_iff _ _
example : probes check_e9444439b58a_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十一条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府应当鼓励、支持金融机构针对老鹰水库饮用水水源保护建立绿色信贷服务体系，并通过财政补贴、投资补助等方式支持库区生态保护项目发展。
并列义务
-/
def check_e9444439b58a_31 : Clause := .both "成都市、资阳市以及水源所在地的县（市、区）人民政府" "鼓励、支持金融机构针对老鹰水库饮用水水源保护建立绿色信贷服务体系" "通过财政补贴、投资补助等方式支持库区生态保护项目发展"
theorem rule_e9444439b58a_31 (f : Key → Fact) :
    evaluate check_e9444439b58a_31 f = .opposed ↔ Opposed check_e9444439b58a_31 f :=
  opposed_iff _ _
example : probes check_e9444439b58a_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十六条（节选）　对劝阻或者制止无效的，应当及时向有关部门报告。
条件义务
-/
def check_e9444439b58a_36 : Clause := .duty "对劝阻或者制止无效的" "" "及时向有关部门报告"
theorem rule_e9444439b58a_36 (f : Key → Fact) :
    evaluate check_e9444439b58a_36 f = .opposed ↔ Opposed check_e9444439b58a_36 f :=
  opposed_iff _ _
example : probes check_e9444439b58a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十七条（节选）　环境保护行政主管部门应当对自然保护区的环境质量定期进行抽测，并公布结果。
并列义务
-/
def check_b90efb018fd0_27 : Clause := .both "环境保护行政主管部门" "对自然保护区的环境质量定期进行抽测" "公布结果"
theorem rule_b90efb018fd0_27 (f : Key → Fact) :
    evaluate check_b90efb018fd0_27 f = .opposed ↔ Opposed check_b90efb018fd0_27 f :=
  opposed_iff _ _
example : probes check_b90efb018fd0_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第三十五条（节选）　同一航道上建有多梯级通航建筑物的，交通运输主管部门应当建立联合调度机制。
条件义务
-/
def check_ffaa3a4b6ce0_35 : Clause := .duty "同一航道上建有多梯级通航建筑物的" "交通运输主管部门" "建立联合调度机制"
theorem rule_ffaa3a4b6ce0_35 (f : Key → Fact) :
    evaluate check_ffaa3a4b6ce0_35 f = .opposed ↔ Opposed check_ffaa3a4b6ce0_35 f :=
  opposed_iff _ _
example : probes check_ffaa3a4b6ce0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十五条（节选）　因蚕种质量给使用者造成经济损失的，应当承担赔偿责任。
条件义务
-/
def check_d25c6b33b03c_25 : Clause := .duty "因蚕种质量给使用者造成经济损失的" "" "承担赔偿责任"
theorem rule_d25c6b33b03c_25 (f : Key → Fact) :
    evaluate check_d25c6b33b03c_25 f = .opposed ↔ Opposed check_d25c6b33b03c_25 f :=
  opposed_iff _ _
example : probes check_d25c6b33b03c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第八条（节选）　使用真实姓名或者单位名称投诉、举报的，应当为其保密并反馈处理结果。
条件义务
-/
def check_1f564556526d_8 : Clause := .duty "使用真实姓名或者单位名称投诉、举报的" "" "为其保密并反馈处理结果"
theorem rule_1f564556526d_8 (f : Key → Fact) :
    evaluate check_1f564556526d_8 f = .opposed ↔ Opposed check_1f564556526d_8 f :=
  opposed_iff _ _
example : probes check_1f564556526d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第三十条（节选）　行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系或者有其他情形可能影响公正处理的，应当申请回避。
条件义务
-/
def check_1f564556526d_30 : Clause := .duty "行政执法监督人员本人或者其近亲属与办理的监督事项有利害关系或者有其他情形可能影响公正处理的" "" "申请回避"
theorem rule_1f564556526d_30 (f : Key → Fact) :
    evaluate check_1f564556526d_30 f = .opposed ↔ Opposed check_1f564556526d_30 f :=
  opposed_iff _ _
example : probes check_1f564556526d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第三十九条（节选）　行政执法机关应当向同级人民政府和上一级主管机关报送行政执法统计情况，并按规定公开。
并列义务
-/
def check_1f564556526d_39 : Clause := .both "行政执法机关" "向同级人民政府和上一级主管机关报送行政执法统计情况" "按规定公开"
theorem rule_1f564556526d_39 (f : Key → Fact) :
    evaluate check_1f564556526d_39 f = .opposed ↔ Opposed check_1f564556526d_39 f :=
  opposed_iff _ _
example : probes check_1f564556526d_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第八条（节选）　制造、修理计量器具的单位和个人应当具有符合国家规定的生产设施、检验条件、技术人员等，并满足安全要求。
并列义务
-/
def check_1cb93e0d50bb_8 : Clause := .both "制造、修理计量器具的单位和个人" "具有符合国家规定的生产设施、检验条件、技术人员等" "满足安全要求"
theorem rule_1cb93e0d50bb_8 (f : Key → Fact) :
    evaluate check_1cb93e0d50bb_8 f = .opposed ↔ Opposed check_1cb93e0d50bb_8 f :=
  opposed_iff _ _
example : probes check_1cb93e0d50bb_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
