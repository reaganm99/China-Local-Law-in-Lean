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

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十七条（节选）　省人民政府及其有关部门应当支持天府新区创建国际医疗先行区，并在大型医用设备配置方面给予政策支持。
并列义务
-/
def check_58ca21d3338a_47 : Clause := .both "省人民政府及其有关部门" "支持天府新区创建国际医疗先行区" "在大型医用设备配置方面给予政策支持"
theorem rule_58ca21d3338a_47 (f : Key → Fact) :
    evaluate check_58ca21d3338a_47 f = .opposed ↔ Opposed check_58ca21d3338a_47 f :=
  opposed_iff _ _
example : probes check_58ca21d3338a_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十六条（节选）　金融机构根据中小企业授权依法查询有关公共数据的，数据主管机构应当依法予以支持。
条件义务
-/
def check_34ba5e16deec_16 : Clause := .duty "金融机构根据中小企业授权依法查询有关公共数据的" "数据主管机构" "依法予以支持"
theorem rule_34ba5e16deec_16 (f : Key → Fact) :
    evaluate check_34ba5e16deec_16 f = .opposed ↔ Opposed check_34ba5e16deec_16 f :=
  opposed_iff _ _
example : probes check_34ba5e16deec_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十条（节选）　县级以上地方各级人民政府及其有关部门应当鼓励和支持金融机构为中小企业提供以应收账款、知识产权、收益权、股权、碳排放权、排污权、产品订单、存货、机器设备等为担保财产的担保融资，并推动相关担保财产的评估作价机制建设。
并列义务
-/
def check_34ba5e16deec_20 : Clause := .both "县级以上地方各级人民政府及其有关部门" "鼓励和支持金融机构为中小企业提供以应收账款、知识产权、收益权、股权、碳排放权、排污权、产品订单、存货、机器设备等为担保财产的担保融资" "推动相关担保财产的评估作价机制建设"
theorem rule_34ba5e16deec_20 (f : Key → Fact) :
    evaluate check_34ba5e16deec_20 f = .opposed ↔ Opposed check_34ba5e16deec_20 f :=
  opposed_iff _ _
example : probes check_34ba5e16deec_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十五条（节选）　县级以上地方各级人民政府及其有关部门应当支持高等学校毕业生、退役军人、返乡农民工和失业人员、残疾人员等参与创业，并按照有关规定落实税收优惠、创业补贴和收费减免等政策。
并列义务
-/
def check_34ba5e16deec_25 : Clause := .both "县级以上地方各级人民政府及其有关部门" "支持高等学校毕业生、退役军人、返乡农民工和失业人员、残疾人员等参与创业" "按照有关规定落实税收优惠、创业补贴和收费减免等政策"
theorem rule_34ba5e16deec_25 (f : Key → Fact) :
    evaluate check_34ba5e16deec_25 f = .opposed ↔ Opposed check_34ba5e16deec_25 f :=
  opposed_iff _ _
example : probes check_34ba5e16deec_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十八条（节选）　有关部门应当及时提供、推送相关信息，并增强政策解读与咨询服务的综合化、精准化、专业化水平。
并列义务
-/
def check_34ba5e16deec_48 : Clause := .both "有关部门" "及时提供、推送相关信息" "增强政策解读与咨询服务的综合化、精准化、专业化水平"
theorem rule_34ba5e16deec_48 (f : Key → Fact) :
    evaluate check_34ba5e16deec_48 f = .opposed ↔ Opposed check_34ba5e16deec_48 f :=
  opposed_iff _ _
example : probes check_34ba5e16deec_48 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十九条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_2b47bed82cb9_49 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_2b47bed82cb9_49 (f : Key → Fact) :
    evaluate check_2b47bed82cb9_49 f = .opposed ↔ Opposed check_2b47bed82cb9_49 f :=
  opposed_iff _ _
example : probes check_2b47bed82cb9_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第十条（节选）　选举委员会组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_9dd5f7b353fc_10 : Clause := .duty "选举委员会组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_9dd5f7b353fc_10 (f : Key → Fact) :
    evaluate check_9dd5f7b353fc_10 f = .opposed ↔ Opposed check_9dd5f7b353fc_10 f :=
  opposed_iff _ _
example : probes check_9dd5f7b353fc_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十七条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_9dd5f7b353fc_57 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_9dd5f7b353fc_57 (f : Key → Fact) :
    evaluate check_9dd5f7b353fc_57 f = .opposed ↔ Opposed check_9dd5f7b353fc_57 f :=
  opposed_iff _ _
example : probes check_9dd5f7b353fc_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十四条（节选）　公路建设项目实行代建制的，应当通过公开招标方式选择代建管理单位。
条件义务
-/
def check_2767d51d3de0_14 : Clause := .duty "公路建设项目实行代建制的" "" "通过公开招标方式选择代建管理单位"
theorem rule_2767d51d3de0_14 (f : Key → Fact) :
    evaluate check_2767d51d3de0_14 f = .opposed ↔ Opposed check_2767d51d3de0_14 f :=
  opposed_iff _ _
example : probes check_2767d51d3de0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十五条（节选）　交通行政主管部门应当配合建设行政主管部门加强公路工程建设从业单位的资质和从业人员的资格管理，并具体负责公路工程建设从业单位的资质和从业人员的资格初审以及动态管理工作。
并列义务
-/
def check_2767d51d3de0_15 : Clause := .both "交通行政主管部门" "配合建设行政主管部门加强公路工程建设从业单位的资质和从业人员的资格管理" "具体负责公路工程建设从业单位的资质和从业人员的资格初审以及动态管理工作"
theorem rule_2767d51d3de0_15 (f : Key → Fact) :
    evaluate check_2767d51d3de0_15 f = .opposed ↔ Opposed check_2767d51d3de0_15 f :=
  opposed_iff _ _
example : probes check_2767d51d3de0_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十九条（节选）　经批准将公路调整为城市道路的，公路管理机构应当及时向城市建设管理部门办理该路段的管理和养护移交手续。
条件义务
-/
def check_2767d51d3de0_19 : Clause := .duty "经批准将公路调整为城市道路的" "公路管理机构" "及时向城市建设管理部门办理该路段的管理和养护移交手续"
theorem rule_2767d51d3de0_19 (f : Key → Fact) :
    evaluate check_2767d51d3de0_19 f = .opposed ↔ Opposed check_2767d51d3de0_19 f :=
  opposed_iff _ _
example : probes check_2767d51d3de0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第四十五条（节选）　损毁特别严重的，事件发生地人民政府应当及时组织抢修。
条件义务
-/
def check_2767d51d3de0_45 : Clause := .duty "损毁特别严重的" "事件发生地人民政府" "及时组织抢修"
theorem rule_2767d51d3de0_45 (f : Key → Fact) :
    evaluate check_2767d51d3de0_45 f = .opposed ↔ Opposed check_2767d51d3de0_45 f :=
  opposed_iff _ _
example : probes check_2767d51d3de0_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二条（节选）　在四川省行政区域内从事农业技术推广活动的，应当遵守本实施办法。
条件义务
-/
def check_ad07597c7608_2 : Clause := .duty "在四川省行政区域内从事农业技术推广活动的" "" "遵守本实施办法"
theorem rule_ad07597c7608_2 (f : Key → Fact) :
    evaluate check_ad07597c7608_2 f = .opposed ↔ Opposed check_ad07597c7608_2 f :=
  opposed_iff _ _
example : probes check_ad07597c7608_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第二十一条（节选）　农业劳动者和农业生产经营组织在生产中应用先进农业技术的，有关部门和单位应当在技术培训、资金、物资和销售等方面给予扶持。
条件义务
-/
def check_ad07597c7608_21 : Clause := .duty "农业劳动者和农业生产经营组织在生产中应用先进农业技术的" "有关部门和单位" "在技术培训、资金、物资和销售等方面给予扶持"
theorem rule_ad07597c7608_21 (f : Key → Fact) :
    evaluate check_ad07597c7608_21 f = .opposed ↔ Opposed check_ad07597c7608_21 f :=
  opposed_iff _ _
example : probes check_ad07597c7608_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第十二条（节选）　农村集体经济组织成员结婚后在新居住地取得承包地的，新居住地的农村集体经济组织应当及时书面告知原居住地的农村集体经济组织。
条件义务
-/
def check_80fe59cdfa5f_12 : Clause := .duty "农村集体经济组织成员结婚后在新居住地取得承包地的" "新居住地的农村集体经济组织" "及时书面告知原居住地的农村集体经济组织"
theorem rule_80fe59cdfa5f_12 (f : Key → Fact) :
    evaluate check_80fe59cdfa5f_12 f = .opposed ↔ Opposed check_80fe59cdfa5f_12 f :=
  opposed_iff _ _
example : probes check_80fe59cdfa5f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第四条（节选）　农民专业合作社成立中国共产党组织的，应当为党组织活动提供必要条件。
条件义务
-/
def check_9c84d3cee64d_4 : Clause := .duty "农民专业合作社成立中国共产党组织的" "" "为党组织活动提供必要条件"
theorem rule_9c84d3cee64d_4 (f : Key → Fact) :
    evaluate check_9c84d3cee64d_4 f = .opposed ↔ Opposed check_9c84d3cee64d_4 f :=
  opposed_iff _ _
example : probes check_9c84d3cee64d_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国反恐怖主义法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c848b64d3bdb
原文节选
第二十三条（节选）　对身份不明或者拒绝查验有效身份证件的，不得提供服务。
条件禁止
-/
def check_2734ba00ba2a_23 : Clause := .ban "对身份不明或者拒绝查验有效身份证件的" "" "提供服务"
theorem rule_2734ba00ba2a_23 (f : Key → Fact) :
    evaluate check_2734ba00ba2a_23 f = .opposed ↔ Opposed check_2734ba00ba2a_23 f :=
  opposed_iff _ _
example : probes check_2734ba00ba2a_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十二条（节选）　本级人民政府、监察委员会、人民法院、人民检察院提出向常务委员会报告专项工作的，应当在每年十一月底前。
条件义务
-/
def check_c8f68368cb0a_12 : Clause := .duty "本级人民政府、监察委员会、人民法院、人民检察院提出向常务委员会报告专项工作的" "" "在每年十一月底前"
theorem rule_c8f68368cb0a_12 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_12 f = .opposed ↔ Opposed check_c8f68368cb0a_12 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十九条（节选）　报告人发生变更的，报告机关应当于常务委员会会议举行前及时向常务委员会报告。
条件义务
-/
def check_c8f68368cb0a_19 : Clause := .duty "报告人发生变更的" "报告机关" "于常务委员会会议举行前及时向常务委员会报告"
theorem rule_c8f68368cb0a_19 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_19 f = .opposed ↔ Opposed check_c8f68368cb0a_19 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十一条（节选）　规划纲要经中期评估需要调整的，人民政府应当将调整方案提请常务委员会审查和批准。
条件义务
-/
def check_c8f68368cb0a_41 : Clause := .duty "规划纲要经中期评估需要调整的" "人民政府" "将调整方案提请常务委员会审查和批准"
theorem rule_c8f68368cb0a_41 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_41 f = .opposed ↔ Opposed check_c8f68368cb0a_41 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八十三条（节选）　调查委员会成员对调查结论、处理建议有不同意见的，应当在调查报告中写明。
条件义务
-/
def check_c8f68368cb0a_83 : Clause := .duty "调查委员会成员对调查结论、处理建议有不同意见的" "" "在调查报告中写明"
theorem rule_c8f68368cb0a_83 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_83 f = .opposed ↔ Opposed check_c8f68368cb0a_83 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八十八条（节选）　不提请审议的，应当向常务委员会报告并向提案人说明。
条件义务
-/
def check_c8f68368cb0a_88 : Clause := .duty "不提请审议的" "" "向常务委员会报告并向提案人说明"
theorem rule_c8f68368cb0a_88 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_88 f = .opposed ↔ Opposed check_c8f68368cb0a_88 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十三条（节选）　经审查确属不当的，应当依法予以处理。
条件义务
-/
def check_c8f68368cb0a_93 : Clause := .duty "经审查确属不当的" "" "依法予以处理"
theorem rule_c8f68368cb0a_93 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_93 f = .opposed ↔ Opposed check_c8f68368cb0a_93 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_93 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十四条（节选）　追究被监督国家机关责任的，应当同时追究其主要负责人和有关责任人员的责任。
条件义务
-/
def check_c8f68368cb0a_94 : Clause := .duty "追究被监督国家机关责任的" "" "同时追究其主要负责人和有关责任人员的责任"
theorem rule_c8f68368cb0a_94 (f : Key → Fact) :
    evaluate check_c8f68368cb0a_94 f = .opposed ↔ Opposed check_c8f68368cb0a_94 f :=
  opposed_iff _ _
example : probes check_c8f68368cb0a_94 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十条（节选）　已划入的永久基本农田符合国家规定调整情形的，应当依法及时调整并补充划定。
条件义务
-/
def check_151546df6503_20 : Clause := .duty "已划入的永久基本农田符合国家规定调整情形的" "" "依法及时调整并补充划定"
theorem rule_151546df6503_20 (f : Key → Fact) :
    evaluate check_151546df6503_20 f = .opposed ↔ Opposed check_151546df6503_20 f :=
  opposed_iff _ _
example : probes check_151546df6503_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十二条（节选）　涉及占用永久基本农田的，占用单位应当对所占用永久基本农田进行耕作层剥离再利用。
条件义务
-/
def check_151546df6503_22 : Clause := .duty "涉及占用永久基本农田的" "占用单位" "对所占用永久基本农田进行耕作层剥离再利用"
theorem rule_151546df6503_22 (f : Key → Fact) :
    evaluate check_151546df6503_22 f = .opposed ↔ Opposed check_151546df6503_22 f :=
  opposed_iff _ _
example : probes check_151546df6503_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十四条（节选）　市（州）、县（市、区）人民政府拟征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估。
条件义务
-/
def check_151546df6503_34 : Clause := .duty "市（州）、县（市、区）人民政府拟征收土地的" "" "开展拟征收土地现状调查和社会稳定风险评估"
theorem rule_151546df6503_34 (f : Key → Fact) :
    evaluate check_151546df6503_34 f = .opposed ↔ Opposed check_151546df6503_34 f :=
  opposed_iff _ _
example : probes check_151546df6503_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第三十七条（节选）　个别确实难以达成征地补偿安置协议的，市（州）、县（市、区）人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_151546df6503_37 : Clause := .duty "个别确实难以达成征地补偿安置协议的" "市（州）、县（市、区）人民政府" "在申请征收土地时如实说明"
theorem rule_151546df6503_37 (f : Key → Fact) :
    evaluate check_151546df6503_37 f = .opposed ↔ Opposed check_151546df6503_37 f :=
  opposed_iff _ _
example : probes check_151546df6503_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十六条（节选）　居民委员会自建办公用房的，自然资源、住房和城乡建设等有关部门应当予以支持。
条件义务
-/
def check_28a1b24ab163_16 : Clause := .duty "居民委员会自建办公用房的" "自然资源、住房和城乡建设等有关部门" "予以支持"
theorem rule_28a1b24ab163_16 (f : Key → Fact) :
    evaluate check_28a1b24ab163_16 f = .opposed ↔ Opposed check_28a1b24ab163_16 f :=
  opposed_iff _ _
example : probes check_28a1b24ab163_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十条（节选）　受害妇女求助或者知情人举报的，居民委员会、村民委员会、所在单位或者公安机关应当及时劝阻、制止、调解。
条件义务
-/
def check_b7a8eaecd83d_40 : Clause := .duty "受害妇女求助或者知情人举报的" "居民委员会、村民委员会、所在单位或者公安机关" "及时劝阻、制止、调解"
theorem rule_b7a8eaecd83d_40 (f : Key → Fact) :
    evaluate check_b7a8eaecd83d_40 f = .opposed ↔ Opposed check_b7a8eaecd83d_40 f :=
  opposed_iff _ _
example : probes check_b7a8eaecd83d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十一条（节选）　女大学生、中专生毕业后需要把户口迁回原籍的，户口管理机关和居民委员会、村民委员会不得拒绝。
条件禁止
-/
def check_b7a8eaecd83d_41 : Clause := .ban "女大学生、中专生毕业后需要把户口迁回原籍的" "户口管理机关和居民委员会、村民委员会" "拒绝"
theorem rule_b7a8eaecd83d_41 (f : Key → Fact) :
    evaluate check_b7a8eaecd83d_41 f = .opposed ↔ Opposed check_b7a8eaecd83d_41 f :=
  opposed_iff _ _
example : probes check_b7a8eaecd83d_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十七条（节选）　文物保护单位不具备国家规定的安全标准的，不得向社会开放。
条件禁止
-/
def check_3c5f79f45f1b_17 : Clause := .ban "文物保护单位不具备国家规定的安全标准的" "" "向社会开放"
theorem rule_3c5f79f45f1b_17 (f : Key → Fact) :
    evaluate check_3c5f79f45f1b_17 f = .opposed ↔ Opposed check_3c5f79f45f1b_17 f :=
  opposed_iff _ _
example : probes check_3c5f79f45f1b_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第二十六条（节选）　国有文物收藏单位应当每年对收藏的文物组织清点，并将清点情况逐级报省文物行政主管部门备案。
并列义务
-/
def check_3c5f79f45f1b_26 : Clause := .both "国有文物收藏单位" "每年对收藏的文物组织清点" "将清点情况逐级报省文物行政主管部门备案"
theorem rule_3c5f79f45f1b_26 (f : Key → Fact) :
    evaluate check_3c5f79f45f1b_26 f = .opposed ↔ Opposed check_3c5f79f45f1b_26 f :=
  opposed_iff _ _
example : probes check_3c5f79f45f1b_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十二条（节选）　其他评议对象连续两次被评议为不称职的，应当予以解聘。
条件义务
-/
def check_e485c6895669_32 : Clause := .duty "其他评议对象连续两次被评议为不称职的" "" "予以解聘"
theorem rule_e485c6895669_32 (f : Key → Fact) :
    evaluate check_e485c6895669_32 f = .opposed ↔ Opposed check_e485c6895669_32 f :=
  opposed_iff _ _
example : probes check_e485c6895669_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十一条（节选）　鉴定委员会成员中与当事人有利害关系的，应当回避。
条件义务
-/
def check_9d360930a176_31 : Clause := .duty "鉴定委员会成员中与当事人有利害关系的" "" "回避"
theorem rule_9d360930a176_31 (f : Key → Fact) :
    evaluate check_9d360930a176_31 f = .opposed ↔ Opposed check_9d360930a176_31 f :=
  opposed_iff _ _
example : probes check_9d360930a176_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十三条（节选）　民办学校受教育者因退学、转学或者其他原因离开学校的，学校应当根据有关规定或双方的协议退还相应费用。
条件义务
-/
def check_2d6dc5288e99_23 : Clause := .duty "民办学校受教育者因退学、转学或者其他原因离开学校的" "学校" "根据有关规定或双方的协议退还相应费用"
theorem rule_2d6dc5288e99_23 (f : Key → Fact) :
    evaluate check_2d6dc5288e99_23 f = .opposed ↔ Opposed check_2d6dc5288e99_23 f :=
  opposed_iff _ _
example : probes check_2d6dc5288e99_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十八条（节选）　民办学校应当依法进行税务登记，并在终止时依法办理注销税务登记手续。
并列义务
-/
def check_2d6dc5288e99_28 : Clause := .both "民办学校" "依法进行税务登记" "在终止时依法办理注销税务登记手续"
theorem rule_2d6dc5288e99_28 (f : Key → Fact) :
    evaluate check_2d6dc5288e99_28 f = .opposed ↔ Opposed check_2d6dc5288e99_28 f :=
  opposed_iff _ _
example : probes check_2d6dc5288e99_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第三十条（节选）　县级人民政府与民办学校签订协议委托其承担部分义务教育任务的，应当按照当地实施义务教育的公办学校生均教育经费标准拨付相应的教育经费。
条件义务
-/
def check_2d6dc5288e99_30 : Clause := .duty "县级人民政府与民办学校签订协议委托其承担部分义务教育任务的" "" "按照当地实施义务教育的公办学校生均教育经费标准拨付相应的教育经费"
theorem rule_2d6dc5288e99_30 (f : Key → Fact) :
    evaluate check_2d6dc5288e99_30 f = .opposed ↔ Opposed check_2d6dc5288e99_30 f :=
  opposed_iff _ _
example : probes check_2d6dc5288e99_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第二十三条（节选）　灌充施放系留气球或升空气球的单位和个人必须经市、州以上气象主管机构的技术资格认定，并执行省气象主管机构制定的技术规范。
并列义务
-/
def check_d23a15aa40df_23 : Clause := .both "灌充施放系留气球或升空气球的单位和个人" "经市、州以上气象主管机构的技术资格认定" "执行省气象主管机构制定的技术规范"
theorem rule_d23a15aa40df_23 (f : Key → Fact) :
    evaluate check_d23a15aa40df_23 f = .opposed ↔ Opposed check_d23a15aa40df_23 f :=
  opposed_iff _ _
example : probes check_d23a15aa40df_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第十九条（节选）　开垦荒坡地的，应当采取水土保持措施。
条件义务
-/
def check_6442fbee8fb4_19 : Clause := .duty "开垦荒坡地的" "" "采取水土保持措施"
theorem rule_6442fbee8fb4_19 (f : Key → Fact) :
    evaluate check_6442fbee8fb4_19 f = .opposed ↔ Opposed check_6442fbee8fb4_19 f :=
  opposed_iff _ _
example : probes check_6442fbee8fb4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第二十七条（节选）　开办生产建设项目或者从事其他生产建设活动造成水土流失的，应当进行治理。
条件义务
-/
def check_6442fbee8fb4_27 : Clause := .duty "开办生产建设项目或者从事其他生产建设活动造成水土流失的" "" "进行治理"
theorem rule_6442fbee8fb4_27 (f : Key → Fact) :
    evaluate check_6442fbee8fb4_27 f = .opposed ↔ Opposed check_6442fbee8fb4_27 f :=
  opposed_iff _ _
example : probes check_6442fbee8fb4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三十一条（节选）　不具备监测条件和能力的，应当委托具备相应水土保持监测资质的机构进行监测。
条件义务
-/
def check_6442fbee8fb4_31 : Clause := .duty "不具备监测条件和能力的" "" "委托具备相应水土保持监测资质的机构进行监测"
theorem rule_6442fbee8fb4_31 (f : Key → Fact) :
    evaluate check_6442fbee8fb4_31 f = .opposed ↔ Opposed check_6442fbee8fb4_31 f :=
  opposed_iff _ _
example : probes check_6442fbee8fb4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十五条（节选）　利用江河、湖泊从事集约化养殖的，必须符合经批准的水功能区划。
条件义务
-/
def check_86573cdf3649_15 : Clause := .duty "利用江河、湖泊从事集约化养殖的" "" "符合经批准的水功能区划"
theorem rule_86573cdf3649_15 (f : Key → Fact) :
    evaluate check_86573cdf3649_15 f = .opposed ↔ Opposed check_86573cdf3649_15 f :=
  opposed_iff _ _
example : probes check_86573cdf3649_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十八条（节选）　引进水生动物、水生植物进行人工养殖的，养殖单位和个人必须加强管理。
条件义务
-/
def check_9fa4ccb2e777_28 : Clause := .duty "引进水生动物、水生植物进行人工养殖的" "养殖单位和个人" "加强管理"
theorem rule_9fa4ccb2e777_28 (f : Key → Fact) :
    evaluate check_9fa4ccb2e777_28 f = .opposed ↔ Opposed check_9fa4ccb2e777_28 f :=
  opposed_iff _ _
example : probes check_9fa4ccb2e777_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第三十条（节选）　行政机关及其工作人员因违法行使职权造成公民、法人或其他组织合法权益受到损害的，应当承担相应的法律责任。
条件义务
-/
def check_c96271d04ce1_30 : Clause := .duty "行政机关及其工作人员因违法行使职权造成公民、法人或其他组织合法权益受到损害的" "" "承担相应的法律责任"
theorem rule_c96271d04ce1_30 (f : Key → Fact) :
    evaluate check_c96271d04ce1_30 f = .opposed ↔ Opposed check_c96271d04ce1_30 f :=
  opposed_iff _ _
example : probes check_c96271d04ce1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十五条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_085d916a94dc_15 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_085d916a94dc_15 (f : Key → Fact) :
    evaluate check_085d916a94dc_15 f = .opposed ↔ Opposed check_085d916a94dc_15 f :=
  opposed_iff _ _
example : probes check_085d916a94dc_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十三条（节选）　乘车人与驾驶人共同饮酒的，应当劝阻驾驶人酒后驾驶机动车。
条件义务
-/
def check_89eb25c392be_43 : Clause := .duty "乘车人与驾驶人共同饮酒的" "" "劝阻驾驶人酒后驾驶机动车"
theorem rule_89eb25c392be_43 (f : Key → Fact) :
    evaluate check_89eb25c392be_43 f = .opposed ↔ Opposed check_89eb25c392be_43 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十八条（节选）　因救护条件不足无法正常实施救治的，应当护送伤员到有条件的医疗机构救治。
条件义务
-/
def check_89eb25c392be_48 : Clause := .duty "因救护条件不足无法正常实施救治的" "" "护送伤员到有条件的医疗机构救治"
theorem rule_89eb25c392be_48 (f : Key → Fact) :
    evaluate check_89eb25c392be_48 f = .opposed ↔ Opposed check_89eb25c392be_48 f :=
  opposed_iff _ _
example : probes check_89eb25c392be_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十二条（节选）　猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护陆生野生动物的，应当向县级人民政府野生动物保护主管部门申请狩猎证。
条件义务
-/
def check_03e2e02345c9_22 : Clause := .duty "猎捕有重要生态、科学、社会价值的陆生野生动物和省重点保护陆生野生动物的" "" "向县级人民政府野生动物保护主管部门申请狩猎证"
theorem rule_03e2e02345c9_22 (f : Key → Fact) :
    evaluate check_03e2e02345c9_22 f = .opposed ↔ Opposed check_03e2e02345c9_22 f :=
  opposed_iff _ _
example : probes check_03e2e02345c9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第二十五条（节选）　人工繁育国家重点保护野生动物或者有重要生态、科学、社会价值的陆生野生动物的，应当按照国家有关规定执行。
条件义务
-/
def check_03e2e02345c9_25 : Clause := .duty "人工繁育国家重点保护野生动物或者有重要生态、科学、社会价值的陆生野生动物的" "" "按照国家有关规定执行"
theorem rule_03e2e02345c9_25 (f : Key → Fact) :
    evaluate check_03e2e02345c9_25 f = .opposed ↔ Opposed check_03e2e02345c9_25 f :=
  opposed_iff _ _
example : probes check_03e2e02345c9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三十一条（节选）　公众展示展演野生动物及其制品的，应当按照国家有关规定执行。
条件义务
-/
def check_03e2e02345c9_31 : Clause := .duty "公众展示展演野生动物及其制品的" "" "按照国家有关规定执行"
theorem rule_03e2e02345c9_31 (f : Key → Fact) :
    evaluate check_03e2e02345c9_31 f = .opposed ↔ Opposed check_03e2e02345c9_31 f :=
  opposed_iff _ _
example : probes check_03e2e02345c9_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第七条（节选）　确需改变的，应当报原批准机关批准。
条件义务
-/
def check_5b0557a60770_7 : Clause := .duty "确需改变的" "" "报原批准机关批准"
theorem rule_5b0557a60770_7 (f : Key → Fact) :
    evaluate check_5b0557a60770_7 f = .opposed ↔ Opposed check_5b0557a60770_7 f :=
  opposed_iff _ _
example : probes check_5b0557a60770_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第七条（节选）　确需填堵、废除或者覆盖的，应当通过充分论证后由有管辖权的水行政主管部门审查同意并报城市人民政府批准。
条件义务
-/
def check_45377f78dd0a_7 : Clause := .duty "确需填堵、废除或者覆盖的" "" "通过充分论证后由有管辖权的水行政主管部门审查同意并报城市人民政府批准"
theorem rule_45377f78dd0a_7 (f : Key → Fact) :
    evaluate check_45377f78dd0a_7 f = .opposed ↔ Opposed check_45377f78dd0a_7 f :=
  opposed_iff _ _
example : probes check_45377f78dd0a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十六条（节选）　确需调整或者修改的，应当按照规划制定程序报原批准机关批准。
条件义务
-/
def check_bd567fc22f64_16 : Clause := .duty "确需调整或者修改的" "" "按照规划制定程序报原批准机关批准"
theorem rule_bd567fc22f64_16 (f : Key → Fact) :
    evaluate check_bd567fc22f64_16 f = .opposed ↔ Opposed check_bd567fc22f64_16 f :=
  opposed_iff _ _
example : probes check_bd567fc22f64_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0c329ac2641
原文节选
第十二条（节选）　在医疗活动中采用现代医学诊疗技术的，应当有利于保持和发挥中医药特色和优势。
条件义务
-/
def check_269e820c5cf3_12 : Clause := .duty "在医疗活动中采用现代医学诊疗技术的" "" "有利于保持和发挥中医药特色和优势"
theorem rule_269e820c5cf3_12 (f : Key → Fact) :
    evaluate check_269e820c5cf3_12 f = .opposed ↔ Opposed check_269e820c5cf3_12 f :=
  opposed_iff _ _
example : probes check_269e820c5cf3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第六十七条（节选）　有关单位应当及时进行调查核实，并依法予以处理。
并列义务
-/
def check_4f55605d201f_67 : Clause := .both "有关单位" "及时进行调查核实" "依法予以处理"
theorem rule_4f55605d201f_67 (f : Key → Fact) :
    evaluate check_4f55605d201f_67 f = .opposed ↔ Opposed check_4f55605d201f_67 f :=
  opposed_iff _ _
example : probes check_4f55605d201f_67 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第十三条（节选）　依据电子技术监控设备记录的数据对交通运输违法行为实施行政处罚的，应当按照《中华人民共和国行政处罚法》等法律法规的规定依法实施。
条件义务
-/
def check_97e1d47f77c0_13 : Clause := .duty "依据电子技术监控设备记录的数据对交通运输违法行为实施行政处罚的" "" "按照《中华人民共和国行政处罚法》等法律法规的规定依法实施"
theorem rule_97e1d47f77c0_13 (f : Key → Fact) :
    evaluate check_97e1d47f77c0_13 f = .opposed ↔ Opposed check_97e1d47f77c0_13 f :=
  opposed_iff _ _
example : probes check_97e1d47f77c0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第十八条（节选）　当事人提出的事实、理由或者证据成立的，执法机构应当采纳。
条件义务
-/
def check_97e1d47f77c0_18 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "执法机构" "采纳"
theorem rule_97e1d47f77c0_18 (f : Key → Fact) :
    evaluate check_97e1d47f77c0_18 f = .opposed ↔ Opposed check_97e1d47f77c0_18 f :=
  opposed_iff _ _
example : probes check_97e1d47f77c0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第二十四条（节选）　交通运输主管部门在行政管理或者执法活动中发现所查处的案件不属于本部门管辖的，应当及时将案件以及证据、财物等移送有管辖权的其他部门。
条件义务
-/
def check_97e1d47f77c0_24 : Clause := .duty "交通运输主管部门在行政管理或者执法活动中发现所查处的案件不属于本部门管辖的" "" "及时将案件以及证据、财物等移送有管辖权的其他部门"
theorem rule_97e1d47f77c0_24 (f : Key → Fact) :
    evaluate check_97e1d47f77c0_24 f = .opposed ↔ Opposed check_97e1d47f77c0_24 f :=
  opposed_iff _ _
example : probes check_97e1d47f77c0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第六条（节选）　代表对所提建议、批评和意见要求保密或者代表所提建议、批评和意见有可能使代表或者他人受到打击报复的，相关单位应当予以保密。
条件义务
-/
def check_fd90b509d8b8_6 : Clause := .duty "代表对所提建议、批评和意见要求保密或者代表所提建议、批评和意见有可能使代表或者他人受到打击报复的" "相关单位" "予以保密"
theorem rule_fd90b509d8b8_6 (f : Key → Fact) :
    evaluate check_fd90b509d8b8_6 f = .opposed ↔ Opposed check_fd90b509d8b8_6 f :=
  opposed_iff _ _
example : probes check_fd90b509d8b8_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第十九条（节选）　代表建议、批评和意见需要两个以上单位共同研究办理的，应当确定主办单位、协办单位或者分别办理单位。
条件义务
-/
def check_fd90b509d8b8_19 : Clause := .duty "代表建议、批评和意见需要两个以上单位共同研究办理的" "" "确定主办单位、协办单位或者分别办理单位"
theorem rule_fd90b509d8b8_19 (f : Key → Fact) :
    evaluate check_fd90b509d8b8_19 f = .opposed ↔ Opposed check_fd90b509d8b8_19 f :=
  opposed_iff _ _
example : probes check_fd90b509d8b8_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十条（节选）　由省人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的，省人民政府有关部门应当参与配合。
条件义务
-/
def check_1760ab9b4aa8_20 : Clause := .duty "由省人民代表大会有关的专门委员会或者常务委员会工作机构牵头起草地方性法规草案的" "省人民政府有关部门" "参与配合"
theorem rule_1760ab9b4aa8_20 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_20 f = .opposed ↔ Opposed check_1760ab9b4aa8_20 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十四条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_1760ab9b4aa8_24 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_1760ab9b4aa8_24 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_24 f = .opposed ↔ Opposed check_1760ab9b4aa8_24 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1760ab9b4aa8_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1760ab9b4aa8_36 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_36 f = .opposed ↔ Opposed check_1760ab9b4aa8_36 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十五条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_1760ab9b4aa8_45 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_1760ab9b4aa8_45 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_45 f = .opposed ↔ Opposed check_1760ab9b4aa8_45 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第八十条（节选）　省人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_1760ab9b4aa8_80 : Clause := .duty "省人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_1760ab9b4aa8_80 (f : Key → Fact) :
    evaluate check_1760ab9b4aa8_80 f = .opposed ↔ Opposed check_1760ab9b4aa8_80 f :=
  opposed_iff _ _
example : probes check_1760ab9b4aa8_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十三条（节选）　提请任命新设机构领导人职务的，应当附上级机关批准设立该机构的文件。
条件义务
-/
def check_18882679a19f_13 : Clause := .duty "提请任命新设机构领导人职务的" "" "附上级机关批准设立该机构的文件"
theorem rule_18882679a19f_13 (f : Key → Fact) :
    evaluate check_18882679a19f_13 f = .opposed ↔ Opposed check_18882679a19f_13 f :=
  opposed_iff _ _
example : probes check_18882679a19f_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十六条（节选）　不提请审议的，应当向常委会报告并向提案人说明。
条件义务
-/
def check_18882679a19f_26 : Clause := .duty "不提请审议的" "" "向常委会报告并向提案人说明"
theorem rule_18882679a19f_26 (f : Key → Fact) :
    evaluate check_18882679a19f_26 f = .opposed ↔ Opposed check_18882679a19f_26 f :=
  opposed_iff _ _
example : probes check_18882679a19f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十条（节选）　因病或者其他特殊原因不能出席会议的，应当在会议召开前及时通过常务委员会办公厅向常务委员会主任或者主持日常工作的副主任书面请假。
条件义务
-/
def check_ccd1be703674_10 : Clause := .duty "因病或者其他特殊原因不能出席会议的" "" "在会议召开前及时通过常务委员会办公厅向常务委员会主任或者主持日常工作的副主任书面请假"
theorem rule_ccd1be703674_10 (f : Key → Fact) :
    evaluate check_ccd1be703674_10 f = .opposed ↔ Opposed check_ccd1be703674_10 f :=
  opposed_iff _ _
example : probes check_ccd1be703674_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十八条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ccd1be703674_18 : Clause := .duty "不提请常务委员会会议审议的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ccd1be703674_18 (f : Key → Fact) :
    evaluate check_ccd1be703674_18 f = .opposed ↔ Opposed check_ccd1be703674_18 f :=
  opposed_iff _ _
example : probes check_ccd1be703674_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十三条（节选）　提供证明材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_9e9f764b8b56_63 : Clause := .duty "提供证明材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_9e9f764b8b56_63 (f : Key → Fact) :
    evaluate check_9e9f764b8b56_63 f = .opposed ↔ Opposed check_9e9f764b8b56_63 f :=
  opposed_iff _ _
example : probes check_9e9f764b8b56_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十八条（节选）　有两名以上人民调解员共同参加调解的，人民调解委员会应当确定一人主持调解。
条件义务
-/
def check_93e482a949c5_18 : Clause := .duty "有两名以上人民调解员共同参加调解的" "人民调解委员会" "确定一人主持调解"
theorem rule_93e482a949c5_18 (f : Key → Fact) :
    evaluate check_93e482a949c5_18 f = .opposed ↔ Opposed check_93e482a949c5_18 f :=
  opposed_iff _ _
example : probes check_93e482a949c5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十七条（节选）　人民调解员依法调解矛盾纠纷受到非法干涉、打击报复或者人身安全受到威胁的，当地人民政府及其司法行政、公安等有关部门应当依法对其提供保护。
条件义务
-/
def check_93e482a949c5_27 : Clause := .duty "人民调解员依法调解矛盾纠纷受到非法干涉、打击报复或者人身安全受到威胁的" "当地人民政府及其司法行政、公安等有关部门" "依法对其提供保护"
theorem rule_93e482a949c5_27 (f : Key → Fact) :
    evaluate check_93e482a949c5_27 f = .opposed ↔ Opposed check_93e482a949c5_27 f :=
  opposed_iff _ _
example : probes check_93e482a949c5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第七条（节选）　因失实报道或者传播虚假信息致使企业或者企业经营者权益受到损害的，应当依法承担法律责任。
条件义务
-/
def check_858059421c4d_7 : Clause := .duty "因失实报道或者传播虚假信息致使企业或者企业经营者权益受到损害的" "" "依法承担法律责任"
theorem rule_858059421c4d_7 (f : Key → Fact) :
    evaluate check_858059421c4d_7 f = .opposed ↔ Opposed check_858059421c4d_7 f :=
  opposed_iff _ _
example : probes check_858059421c4d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十七条（节选）　任何单位和个人在企业技术创新活动中故意泄露、窃取企业商业、技术秘密的，应当依法承担相应的法律责任。
条件义务
-/
def check_6672fb9fa0a5_27 : Clause := .duty "任何单位和个人在企业技术创新活动中故意泄露、窃取企业商业、技术秘密的" "" "依法承担相应的法律责任"
theorem rule_6672fb9fa0a5_27 (f : Key → Fact) :
    evaluate check_6672fb9fa0a5_27 f = .opposed ↔ Opposed check_6672fb9fa0a5_27 f :=
  opposed_iff _ _
example : probes check_6672fb9fa0a5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第二十一条（节选）　县级以上地方人民政府应当从财政扶持、金融支持、公共服务等方面支持中小企业发展，并根据实际情况在本级预算中安排中小企业发展专项资金。
并列义务
-/
def check_09cb5b8524e2_21 : Clause := .both "县级以上地方人民政府" "从财政扶持、金融支持、公共服务等方面支持中小企业发展" "根据实际情况在本级预算中安排中小企业发展专项资金"
theorem rule_09cb5b8524e2_21 (f : Key → Fact) :
    evaluate check_09cb5b8524e2_21 f = .opposed ↔ Opposed check_09cb5b8524e2_21 f :=
  opposed_iff _ _
example : probes check_09cb5b8524e2_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十七条（节选）　行政机关在行政审批过程中委托开展技术性服务的，应当通过竞争性方式选择中介服务机构并支付中介服务费。
条件义务
-/
def check_09cb5b8524e2_37 : Clause := .duty "行政机关在行政审批过程中委托开展技术性服务的" "" "通过竞争性方式选择中介服务机构并支付中介服务费"
theorem rule_09cb5b8524e2_37 (f : Key → Fact) :
    evaluate check_09cb5b8524e2_37 f = .opposed ↔ Opposed check_09cb5b8524e2_37 f :=
  opposed_iff _ _
example : probes check_09cb5b8524e2_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十九条（节选）　市场主体因自然灾害、事故灾难或者公共卫生事件等突发事件造成生产经营困难的，县级以上地方人民政府及其有关部门应当根据市场主体损失情况及时制定救助、安置及推动经济社会稳定持续发展的相关措施并组织实施。
条件义务
-/
def check_09cb5b8524e2_39 : Clause := .duty "市场主体因自然灾害、事故灾难或者公共卫生事件等突发事件造成生产经营困难的" "县级以上地方人民政府及其有关部门" "根据市场主体损失情况及时制定救助、安置及推动经济社会稳定持续发展的相关措施并组织实施"
theorem rule_09cb5b8524e2_39 (f : Key → Fact) :
    evaluate check_09cb5b8524e2_39 f = .opposed ↔ Opposed check_09cb5b8524e2_39 f :=
  opposed_iff _ _
example : probes check_09cb5b8524e2_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十五条（节选）　各部门已经建立电子印章系统的，应当实现互认互通。
条件义务
-/
def check_09cb5b8524e2_55 : Clause := .duty "各部门已经建立电子印章系统的" "" "实现互认互通"
theorem rule_09cb5b8524e2_55 (f : Key → Fact) :
    evaluate check_09cb5b8524e2_55 f = .opposed ↔ Opposed check_09cb5b8524e2_55 f :=
  opposed_iff _ _
example : probes check_09cb5b8524e2_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第六十条（节选）　未经审查或者经审查具有排除、限制竞争效果的，不得出台或者提交决策机关审议。
条件禁止
-/
def check_09cb5b8524e2_60 : Clause := .ban "未经审查或者经审查具有排除、限制竞争效果的" "" "出台或者提交决策机关审议"
theorem rule_09cb5b8524e2_60 (f : Key → Fact) :
    evaluate check_09cb5b8524e2_60 f = .opposed ↔ Opposed check_09cb5b8524e2_60 f :=
  opposed_iff _ _
example : probes check_09cb5b8524e2_60 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第十条（节选）　相关主管部门接到投诉或者举报的，应当依法调查、处理。
条件义务
-/
def check_2faf9ab3acd2_10 : Clause := .duty "相关主管部门接到投诉或者举报的" "" "依法调查、处理"
theorem rule_2faf9ab3acd2_10 (f : Key → Fact) :
    evaluate check_2faf9ab3acd2_10 f = .opposed ↔ Opposed check_2faf9ab3acd2_10 f :=
  opposed_iff _ _
example : probes check_2faf9ab3acd2_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三十三条（节选）　传统村落村民经批准异地建造住宅的，应当与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议。
条件义务
-/
def check_2faf9ab3acd2_33 : Clause := .duty "传统村落村民经批准异地建造住宅的" "" "与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议"
theorem rule_2faf9ab3acd2_33 (f : Key → Fact) :
    evaluate check_2faf9ab3acd2_33 f = .opposed ↔ Opposed check_2faf9ab3acd2_33 f :=
  opposed_iff _ _
example : probes check_2faf9ab3acd2_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省促进川菜发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d11678a005b
原文节选
第二十二条（节选）　县级以上地方人民政府商务部门应当根据实际建立本地川菜特色菜品名录，并向社会公布。
并列义务
-/
def check_330e0bd7a221_22 : Clause := .both "县级以上地方人民政府商务部门" "根据实际建立本地川菜特色菜品名录" "向社会公布"
theorem rule_330e0bd7a221_22 (f : Key → Fact) :
    evaluate check_330e0bd7a221_22 f = .opposed ↔ Opposed check_330e0bd7a221_22 f :=
  opposed_iff _ _
example : probes check_330e0bd7a221_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第四条（节选）　单位或者个人向境外的组织、个人转让或者许可其实施科技成果的，应当遵守相关法律、行政法规以及国家有关规定。
条件义务
-/
def check_f0cd6d75015f_4 : Clause := .duty "单位或者个人向境外的组织、个人转让或者许可其实施科技成果的" "" "遵守相关法律、行政法规以及国家有关规定"
theorem rule_f0cd6d75015f_4 (f : Key → Fact) :
    evaluate check_f0cd6d75015f_4 f = .opposed ↔ Opposed check_f0cd6d75015f_4 f :=
  opposed_iff _ _
example : probes check_f0cd6d75015f_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十一条（节选）　县级以上地方人民政府文化主管部门应当对公共图书馆志愿服务给予必要的指导和支持，并建立管理评价、教育培训和激励保障机制。
并列义务
-/
def check_34b61cae5968_41 : Clause := .both "县级以上地方人民政府文化主管部门" "对公共图书馆志愿服务给予必要的指导和支持" "建立管理评价、教育培训和激励保障机制"
theorem rule_34b61cae5968_41 (f : Key → Fact) :
    evaluate check_34b61cae5968_41 f = .opposed ↔ Opposed check_34b61cae5968_41 f :=
  opposed_iff _ _
example : probes check_34b61cae5968_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第三条（节选）　公共消防设施不足、未按照规划建设或者不适应城乡发展要求的，应当增建、改建、配置或者进行技术改造。
条件义务
-/
def check_bb0f49ef4a59_3 : Clause := .duty "公共消防设施不足、未按照规划建设或者不适应城乡发展要求的" "" "增建、改建、配置或者进行技术改造"
theorem rule_bb0f49ef4a59_3 (f : Key → Fact) :
    evaluate check_bb0f49ef4a59_3 f = .opposed ↔ Opposed check_bb0f49ef4a59_3 f :=
  opposed_iff _ _
example : probes check_bb0f49ef4a59_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第二十三条（节选）　消防救援机构在消防监督检查中发现公共消防设施不符合消防安全要求的，应当按照规定书面报告本级人民政府。
条件义务
-/
def check_bb0f49ef4a59_23 : Clause := .duty "消防救援机构在消防监督检查中发现公共消防设施不符合消防安全要求的" "" "按照规定书面报告本级人民政府"
theorem rule_bb0f49ef4a59_23 (f : Key → Fact) :
    evaluate check_bb0f49ef4a59_23 f = .opposed ↔ Opposed check_bb0f49ef4a59_23 f :=
  opposed_iff _ _
example : probes check_bb0f49ef4a59_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第三条（节选）　少数民族自愿改革丧葬习俗的，任何单位和个人不得干涉。
条件禁止
-/
def check_1c5f20a953df_3 : Clause := .ban "少数民族自愿改革丧葬习俗的" "任何单位和个人" "干涉"
theorem rule_1c5f20a953df_3 (f : Key → Fact) :
    evaluate check_1c5f20a953df_3 f = .opposed ↔ Opposed check_1c5f20a953df_3 f :=
  opposed_iff _ _
example : probes check_1c5f20a953df_3 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第十五条（节选）　涉及人身安全、农产品质量安全和环境保护技术要求的，应当符合强制执行的技术规范。
条件义务
-/
def check_bd4995be051a_15 : Clause := .duty "涉及人身安全、农产品质量安全和环境保护技术要求的" "" "符合强制执行的技术规范"
theorem rule_bd4995be051a_15 (f : Key → Fact) :
    evaluate check_bd4995be051a_15 f = .opposed ↔ Opposed check_bd4995be051a_15 f :=
  opposed_iff _ _
example : probes check_bd4995be051a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第二十八条（节选）　公安、交通运输等部门应当为农业机械跨行政区域作业提供便利和服务，并依法实施安全监督管理。
并列义务
-/
def check_bd4995be051a_28 : Clause := .both "公安、交通运输等部门" "为农业机械跨行政区域作业提供便利和服务" "依法实施安全监督管理"
theorem rule_bd4995be051a_28 (f : Key → Fact) :
    evaluate check_bd4995be051a_28 f = .opposed ↔ Opposed check_bd4995be051a_28 f :=
  opposed_iff _ _
example : probes check_bd4995be051a_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第三十八条（节选）　涉及农用地转为建设用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_bd4995be051a_38 : Clause := .duty "涉及农用地转为建设用地的" "" "依法办理农用地转用审批手续"
theorem rule_bd4995be051a_38 (f : Key → Fact) :
    evaluate check_bd4995be051a_38 f = .opposed ↔ Opposed check_bd4995be051a_38 f :=
  opposed_iff _ _
example : probes check_bd4995be051a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十五条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_a98e25c936a4_25 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_a98e25c936a4_25 (f : Key → Fact) :
    evaluate check_a98e25c936a4_25 f = .opposed ↔ Opposed check_a98e25c936a4_25 f :=
  opposed_iff _ _
example : probes check_a98e25c936a4_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第四十七条（节选）　县（市、区）人民政府应当组织有关部门和乡（镇）人民政府定期排查农村公路急弯、陡坡、交叉口、临崖、临水等危险路段、事故多发路段的安全隐患，并加强隐患整治。
并列义务
-/
def check_a98e25c936a4_47 : Clause := .both "县（市、区）人民政府" "组织有关部门和乡（镇）人民政府定期排查农村公路急弯、陡坡、交叉口、临崖、临水等危险路段、事故多发路段的安全隐患" "加强隐患整治"
theorem rule_a98e25c936a4_47 (f : Key → Fact) :
    evaluate check_a98e25c936a4_47 f = .opposed ↔ Opposed check_a98e25c936a4_47 f :=
  opposed_iff _ _
example : probes check_a98e25c936a4_47 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三十九条（节选）　未进行贫困影响评估或者未明确扶助补偿办法的，不得出台重要政策、审批重大项目。
条件禁止
-/
def check_e3cbfb10407a_39 : Clause := .ban "未进行贫困影响评估或者未明确扶助补偿办法的" "" "出台重要政策、审批重大项目"
theorem rule_e3cbfb10407a_39 (f : Key → Fact) :
    evaluate check_e3cbfb10407a_39 f = .opposed ↔ Opposed check_e3cbfb10407a_39 f :=
  opposed_iff _ _
example : probes check_e3cbfb10407a_39 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十条（节选）　有关单位应当及时进行调查核实，并依法予以处理。
并列义务
-/
def check_e3cbfb10407a_50 : Clause := .both "有关单位" "及时进行调查核实" "依法予以处理"
theorem rule_e3cbfb10407a_50 (f : Key → Fact) :
    evaluate check_e3cbfb10407a_50 f = .opposed ↔ Opposed check_e3cbfb10407a_50 f :=
  opposed_iff _ _
example : probes check_e3cbfb10407a_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省农药管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe0bd062551b
原文节选
第十二条（节选）　申请农药登记的，应当进行登记试验。
条件义务
-/
def check_feb8921bf9fd_12 : Clause := .duty "申请农药登记的" "" "进行登记试验"
theorem rule_feb8921bf9fd_12 (f : Key → Fact) :
    evaluate check_feb8921bf9fd_12 f = .opposed ↔ Opposed check_feb8921bf9fd_12 f :=
  opposed_iff _ _
example : probes check_feb8921bf9fd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第二十九条（节选）　证件遗失的，应当及时声明并向原登记机关申请补发。
条件义务
-/
def check_c250768a7f1e_29 : Clause := .duty "证件遗失的" "" "及时声明并向原登记机关申请补发"
theorem rule_c250768a7f1e_29 (f : Key → Fact) :
    evaluate check_c250768a7f1e_29 f = .opposed ↔ Opposed check_c250768a7f1e_29 f :=
  opposed_iff _ _
example : probes check_c250768a7f1e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第五十五条（节选）　患者及其家属对医疗行为有异议的，应当通过合法途径表达自己的意见和要求。
条件义务
-/
def check_c250768a7f1e_55 : Clause := .duty "患者及其家属对医疗行为有异议的" "" "通过合法途径表达自己的意见和要求"
theorem rule_c250768a7f1e_55 (f : Key → Fact) :
    evaluate check_c250768a7f1e_55 f = .opposed ↔ Opposed check_c250768a7f1e_55 f :=
  opposed_iff _ _
example : probes check_c250768a7f1e_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第八条（节选）　华侨因合理紧急事由请求加急办理出入境证件的，公安机关出入境管理机构应当及时办理。
条件义务
-/
def check_3b792411e3e0_8 : Clause := .duty "华侨因合理紧急事由请求加急办理出入境证件的" "公安机关出入境管理机构" "及时办理"
theorem rule_3b792411e3e0_8 (f : Key → Fact) :
    evaluate check_3b792411e3e0_8 f = .opposed ↔ Opposed check_3b792411e3e0_8 f :=
  opposed_iff _ _
example : probes check_3b792411e3e0_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十八条（节选）　符合条件的，市级人民政府负责侨务工作的机构应当核发相关证明文件。
条件义务
-/
def check_3b792411e3e0_18 : Clause := .duty "符合条件的" "市级人民政府负责侨务工作的机构" "核发相关证明文件"
theorem rule_3b792411e3e0_18 (f : Key → Fact) :
    evaluate check_3b792411e3e0_18 f = .opposed ↔ Opposed check_3b792411e3e0_18 f :=
  opposed_iff _ _
example : probes check_3b792411e3e0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十条（节选）　华侨在本省就业并与用人单位形成劳动人事关系的，用人单位应当依法为其办理社会保险。
条件义务
-/
def check_3b792411e3e0_20 : Clause := .duty "华侨在本省就业并与用人单位形成劳动人事关系的" "用人单位" "依法为其办理社会保险"
theorem rule_3b792411e3e0_20 (f : Key → Fact) :
    evaluate check_3b792411e3e0_20 f = .opposed ↔ Opposed check_3b792411e3e0_20 f :=
  opposed_iff _ _
example : probes check_3b792411e3e0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第二十五条（节选）　因征收集体所有的土地导致华侨的宅基地使用权、土地承包经营权、土地经营权消灭或者影响其行使的，应当依法给予补偿。
条件义务
-/
def check_3b792411e3e0_25 : Clause := .duty "因征收集体所有的土地导致华侨的宅基地使用权、土地承包经营权、土地经营权消灭或者影响其行使的" "" "依法给予补偿"
theorem rule_3b792411e3e0_25 (f : Key → Fact) :
    evaluate check_3b792411e3e0_25 f = .opposed ↔ Opposed check_3b792411e3e0_25 f :=
  opposed_iff _ _
example : probes check_3b792411e3e0_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第十三条（节选）　对实名举报并提供相关事实和证据的，监督检查部门应当将处理结果告知举报人。
条件义务
-/
def check_4b3d5bda42de_13 : Clause := .duty "对实名举报并提供相关事实和证据的" "监督检查部门" "将处理结果告知举报人"
theorem rule_4b3d5bda42de_13 (f : Key → Fact) :
    evaluate check_4b3d5bda42de_13 f = .opposed ↔ Opposed check_4b3d5bda42de_13 f :=
  opposed_iff _ _
example : probes check_4b3d5bda42de_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第二十一条（节选）　古树名木日常养护责任人应当按照养护规范做好日常养护工作，并防止对古树名木的人为损害。
并列义务
-/
def check_b4d576b45b1a_21 : Clause := .both "古树名木日常养护责任人" "按照养护规范做好日常养护工作" "防止对古树名木的人为损害"
theorem rule_b4d576b45b1a_21 (f : Key → Fact) :
    evaluate check_b4d576b45b1a_21 f = .opposed ↔ Opposed check_b4d576b45b1a_21 f :=
  opposed_iff _ _
example : probes check_b4d576b45b1a_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第十二条（节选）　司法鉴定机构申请变更登记事项的，应当依法及时办理变更登记手续。
条件义务
-/
def check_7268988f6dfc_12 : Clause := .duty "司法鉴定机构申请变更登记事项的" "" "依法及时办理变更登记手续"
theorem rule_7268988f6dfc_12 (f : Key → Fact) :
    evaluate check_7268988f6dfc_12 f = .opposed ↔ Opposed check_7268988f6dfc_12 f :=
  opposed_iff _ _
example : probes check_7268988f6dfc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第十九条（节选）　司法鉴定人申请变更登记事项的，应当依法及时办理变更登记手续。
条件义务
-/
def check_7268988f6dfc_19 : Clause := .duty "司法鉴定人申请变更登记事项的" "" "依法及时办理变更登记手续"
theorem rule_7268988f6dfc_19 (f : Key → Fact) :
    evaluate check_7268988f6dfc_19 f = .opposed ↔ Opposed check_7268988f6dfc_19 f :=
  opposed_iff _ _
example : probes check_7268988f6dfc_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二十六条（节选）　司法鉴定机构决定受理的，应当与委托人签订司法鉴定委托书。
条件义务
-/
def check_7268988f6dfc_26 : Clause := .duty "司法鉴定机构决定受理的" "" "与委托人签订司法鉴定委托书"
theorem rule_7268988f6dfc_26 (f : Key → Fact) :
    evaluate check_7268988f6dfc_26 f = .opposed ↔ Opposed check_7268988f6dfc_26 f :=
  opposed_iff _ _
example : probes check_7268988f6dfc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四十四条（节选）　市（州）司法行政部门以及县（市、区）司法行政部门接到投诉的，应当按照有关规定直接处理。
条件义务
-/
def check_7268988f6dfc_44 : Clause := .duty "市（州）司法行政部门以及县（市、区）司法行政部门接到投诉的" "" "按照有关规定直接处理"
theorem rule_7268988f6dfc_44 (f : Key → Fact) :
    evaluate check_7268988f6dfc_44 f = .opposed ↔ Opposed check_7268988f6dfc_44 f :=
  opposed_iff _ _
example : probes check_7268988f6dfc_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第四十六条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将审查结果反馈移送机关。
条件义务
-/
def check_7247cfc6f78e_46 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将审查结果反馈移送机关"
theorem rule_7247cfc6f78e_46 (f : Key → Fact) :
    evaluate check_7247cfc6f78e_46 f = .opposed ↔ Opposed check_7247cfc6f78e_46 f :=
  opposed_iff _ _
example : probes check_7247cfc6f78e_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第六十二条（节选）　属于重点排污单位的医疗机构应当安装污水自动在线监控设施，并与当地生态环境部门联网。
并列义务
-/
def check_2776517efd7d_62 : Clause := .both "属于重点排污单位的医疗机构" "安装污水自动在线监控设施" "与当地生态环境部门联网"
theorem rule_2776517efd7d_62 (f : Key → Fact) :
    evaluate check_2776517efd7d_62 f = .opposed ↔ Opposed check_2776517efd7d_62 f :=
  opposed_iff _ _
example : probes check_2776517efd7d_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第八十六条（节选）　嘉陵江流域县级以上地方人民政府应当制定港口岸电设施和船舶受电设施建设和改造计划，并组织实施。
并列义务
-/
def check_2776517efd7d_86 : Clause := .both "嘉陵江流域县级以上地方人民政府" "制定港口岸电设施和船舶受电设施建设和改造计划" "组织实施"
theorem rule_2776517efd7d_86 (f : Key → Fact) :
    evaluate check_2776517efd7d_86 f = .opposed ↔ Opposed check_2776517efd7d_86 f :=
  opposed_iff _ _
example : probes check_2776517efd7d_86 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第十七条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_4c3f3d7c25e8_17 : Clause := .ban "举报人举报所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_4c3f3d7c25e8_17 (f : Key → Fact) :
    evaluate check_4c3f3d7c25e8_17 f = .opposed ↔ Opposed check_4c3f3d7c25e8_17 f :=
  opposed_iff _ _
example : probes check_4c3f3d7c25e8_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第六条（节选）　拟采用邀请招标的，应当符合规定的条件并作出书面说明。
条件义务
-/
def check_14484e8f536d_6 : Clause := .duty "拟采用邀请招标的" "" "符合规定的条件并作出书面说明"
theorem rule_14484e8f536d_6 (f : Key → Fact) :
    evaluate check_14484e8f536d_6 f = .opposed ↔ Opposed check_14484e8f536d_6 f :=
  opposed_iff _ _
example : probes check_14484e8f536d_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十条（节选）　与被监理工程的施工承包单位以及建筑材料、设备供应单位之间有隶属关系或者其他利害关系的，不得承担该项目的监理业务。
条件禁止
-/
def check_14484e8f536d_20 : Clause := .ban "与被监理工程的施工承包单位以及建筑材料、设备供应单位之间有隶属关系或者其他利害关系的" "" "承担该项目的监理业务"
theorem rule_14484e8f536d_20 (f : Key → Fact) :
    evaluate check_14484e8f536d_20 f = .opposed ↔ Opposed check_14484e8f536d_20 f :=
  opposed_iff _ _
example : probes check_14484e8f536d_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第二十四条（节选）　房地产价格评估机构及其注册执业人员应当独立、客观、公正地开展评估工作，并对出具的评估报告承担法律责任。
并列义务
-/
def check_22082081f069_24 : Clause := .both "房地产价格评估机构及其注册执业人员" "独立、客观、公正地开展评估工作" "对出具的评估报告承担法律责任"
theorem rule_22082081f069_24 (f : Key → Fact) :
    evaluate check_22082081f069_24 f = .opposed ↔ Opposed check_22082081f069_24 f :=
  opposed_iff _ _
example : probes check_22082081f069_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第二十八条（节选）　因房屋征收评估、复核评估、鉴定工作需要查询被征收房屋和用于产权调换房屋权属以及相关房地产交易信息的，房地产管理部门及其他相关部门应当提供便利。
条件义务
-/
def check_22082081f069_28 : Clause := .duty "因房屋征收评估、复核评估、鉴定工作需要查询被征收房屋和用于产权调换房屋权属以及相关房地产交易信息的" "房地产管理部门及其他相关部门" "提供便利"
theorem rule_22082081f069_28 (f : Key → Fact) :
    evaluate check_22082081f069_28 f = .opposed ↔ Opposed check_22082081f069_28 f :=
  opposed_iff _ _
example : probes check_22082081f069_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十七条（节选）　征收房屋造成停产停业损失的，应当根据房屋被征收前的效益、停产停业期限等因素给予补偿。
条件义务
-/
def check_22082081f069_37 : Clause := .duty "征收房屋造成停产停业损失的" "" "根据房屋被征收前的效益、停产停业期限等因素给予补偿"
theorem rule_22082081f069_37 (f : Key → Fact) :
    evaluate check_22082081f069_37 f = .opposed ↔ Opposed check_22082081f069_37 f :=
  opposed_iff _ _
example : probes check_22082081f069_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四十九条（节选）　末按规定公布的，不得作为征收补偿的依据。
条件禁止
-/
def check_22082081f069_49 : Clause := .ban "末按规定公布的" "" "作为征收补偿的依据"
theorem rule_22082081f069_49 (f : Key → Fact) :
    evaluate check_22082081f069_49 f = .opposed ↔ Opposed check_22082081f069_49 f :=
  opposed_iff _ _
example : probes check_22082081f069_49 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第八条（节选）　经检查确认有土地违法行为或者其土地违法行为未被依法处理的，不得办理土地审批手续和发给土地使用权证书。
条件禁止
-/
def check_adafe324f6f5_8 : Clause := .ban "经检查确认有土地违法行为或者其土地违法行为未被依法处理的" "" "办理土地审批手续和发给土地使用权证书"
theorem rule_adafe324f6f5_8 (f : Key → Fact) :
    evaluate check_adafe324f6f5_8 f = .opposed ↔ Opposed check_adafe324f6f5_8 f :=
  opposed_iff _ _
example : probes check_adafe324f6f5_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十五条（节选）　企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的，应当采取相应的土壤污染防治措施。
条件义务
-/
def check_bc2c28dcaf05_25 : Clause := .duty "企业事业单位和其他生产经营者拆除设施、设备或者建筑物、构筑物的" "" "采取相应的土壤污染防治措施"
theorem rule_bc2c28dcaf05_25 (f : Key → Fact) :
    evaluate check_bc2c28dcaf05_25 f = .opposed ↔ Opposed check_bc2c28dcaf05_25 f :=
  opposed_iff _ _
example : probes check_bc2c28dcaf05_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十九条（节选）　转运的污染土壤属于危险废物的，修复施工单位应当依照法律、法规和相关标准进行转移、处置。
条件义务
-/
def check_bc2c28dcaf05_49 : Clause := .duty "转运的污染土壤属于危险废物的" "修复施工单位" "依照法律、法规和相关标准进行转移、处置"
theorem rule_bc2c28dcaf05_49 (f : Key → Fact) :
    evaluate check_bc2c28dcaf05_49 f = .opposed ↔ Opposed check_bc2c28dcaf05_49 f :=
  opposed_iff _ _
example : probes check_bc2c28dcaf05_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第十二条（节选）　地方志编纂涉及有争议重要事项的，应当向本级人民政府和上级负责地方志工作的机构请示。
条件义务
-/
def check_aae3b2e48026_12 : Clause := .duty "地方志编纂涉及有争议重要事项的" "" "向本级人民政府和上级负责地方志工作的机构请示"
theorem rule_aae3b2e48026_12 (f : Key → Fact) :
    evaluate check_aae3b2e48026_12 f = .opposed ↔ Opposed check_aae3b2e48026_12 f :=
  opposed_iff _ _
example : probes check_aae3b2e48026_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第二十六条（节选）　企业应当按照规定在成本（费用）中列支安全生产费用，并将防灾避险人员安全转移经费纳入安全生产费用使用范围并规范管理。
并列义务
-/
def check_8e7ec063d542_26 : Clause := .both "企业" "按照规定在成本（费用）中列支安全生产费用" "将防灾避险人员安全转移经费纳入安全生产费用使用范围并规范管理"
theorem rule_8e7ec063d542_26 (f : Key → Fact) :
    evaluate check_8e7ec063d542_26 f = .opposed ↔ Opposed check_8e7ec063d542_26 f :=
  opposed_iff _ _
example : probes check_8e7ec063d542_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第五十三条（节选）　其他部门或者村（居）民委员会接到报告的，应当立即转报当地人民政府。
条件义务
-/
def check_8e7ec063d542_53 : Clause := .duty "其他部门或者村（居）民委员会接到报告的" "" "立即转报当地人民政府"
theorem rule_8e7ec063d542_53 (f : Key → Fact) :
    evaluate check_8e7ec063d542_53 f = .opposed ↔ Opposed check_8e7ec063d542_53 f :=
  opposed_iff _ _
example : probes check_8e7ec063d542_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第二十四条（节选）　建设项目可能诱发地质灾害的，建设单位应当制定防治方案并组织实施。
条件义务
-/
def check_875e9e82cd67_24 : Clause := .duty "建设项目可能诱发地质灾害的" "建设单位" "制定防治方案并组织实施"
theorem rule_875e9e82cd67_24 (f : Key → Fact) :
    evaluate check_875e9e82cd67_24 f = .opposed ↔ Opposed check_875e9e82cd67_24 f :=
  opposed_iff _ _
example : probes check_875e9e82cd67_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三十六条（节选）　城镇居民经批准饲养宠物和信鸽的，不得影响环境卫生和周围居民正常生活。
条件禁止
-/
def check_3b3cf57934b0_36 : Clause := .ban "城镇居民经批准饲养宠物和信鸽的" "" "影响环境卫生和周围居民正常生活"
theorem rule_3b3cf57934b0_36 (f : Key → Fact) :
    evaluate check_3b3cf57934b0_36 f = .opposed ↔ Opposed check_3b3cf57934b0_36 f :=
  opposed_iff _ _
example : probes check_3b3cf57934b0_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十六条（节选）　在城市、镇规划区内进行建（构）筑物、道路、管线、管沟和其他工程建设的，建设单位或者个人应当依法向城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。
条件义务
-/
def check_8797dac80494_46 : Clause := .duty "在城市、镇规划区内进行建（构）筑物、道路、管线、管沟和其他工程建设的" "建设单位或者个人" "依法向城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证"
theorem rule_8797dac80494_46 (f : Key → Fact) :
    evaluate check_8797dac80494_46 f = .opposed ↔ Opposed check_8797dac80494_46 f :=
  opposed_iff _ _
example : probes check_8797dac80494_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六十八条（节选）　城市、县、镇人民政府修改近期建设规划的，应当将修改后的近期建设规划报总体规划审批机关备案。
条件义务
-/
def check_8797dac80494_68 : Clause := .duty "城市、县、镇人民政府修改近期建设规划的" "" "将修改后的近期建设规划报总体规划审批机关备案"
theorem rule_8797dac80494_68 (f : Key → Fact) :
    evaluate check_8797dac80494_68 f = .opposed ↔ Opposed check_8797dac80494_68 f :=
  opposed_iff _ _
example : probes check_8797dac80494_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十三条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_c9d1e62c7bd2_23 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_c9d1e62c7bd2_23 (f : Key → Fact) :
    evaluate check_c9d1e62c7bd2_23 f = .opposed ↔ Opposed check_c9d1e62c7bd2_23 f :=
  opposed_iff _ _
example : probes check_c9d1e62c7bd2_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十五条（节选）　新建、改建、扩建的建筑物对水压要求超过城市供水水压标准的，建设单位应当配套建设二次供水设施。
条件义务
-/
def check_c9d1e62c7bd2_25 : Clause := .duty "新建、改建、扩建的建筑物对水压要求超过城市供水水压标准的" "建设单位" "配套建设二次供水设施"
theorem rule_c9d1e62c7bd2_25 (f : Key → Fact) :
    evaluate check_c9d1e62c7bd2_25 f = .opposed ↔ Opposed check_c9d1e62c7bd2_25 f :=
  opposed_iff _ _
example : probes check_c9d1e62c7bd2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第五十条（节选）　非居民用户需要新增城市供水管网覆盖范围内的用水计划的，应当向县级以上地方人民政府城市供水行政主管部门提出申请。
条件义务
-/
def check_c9d1e62c7bd2_50 : Clause := .duty "非居民用户需要新增城市供水管网覆盖范围内的用水计划的" "" "向县级以上地方人民政府城市供水行政主管部门提出申请"
theorem rule_c9d1e62c7bd2_50 (f : Key → Fact) :
    evaluate check_c9d1e62c7bd2_50 f = .opposed ↔ Opposed check_c9d1e62c7bd2_50 f :=
  opposed_iff _ _
example : probes check_c9d1e62c7bd2_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十四条（节选）　居民选举委员会成员发生变动的，居民选举委员会应当及时予以公告。
条件义务
-/
def check_460ad363fe79_14 : Clause := .duty "居民选举委员会成员发生变动的" "居民选举委员会" "及时予以公告"
theorem rule_460ad363fe79_14 (f : Key → Fact) :
    evaluate check_460ad363fe79_14 f = .opposed ↔ Opposed check_460ad363fe79_14 f :=
  opposed_iff _ _
example : probes check_460ad363fe79_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十七条（节选）　选举日因故推迟超过三十日的，应当对登记参加选举的居民名单、户的代表或者新一届居民代表名单重新核实并公布。
条件义务
-/
def check_460ad363fe79_17 : Clause := .duty "选举日因故推迟超过三十日的" "" "对登记参加选举的居民名单、户的代表或者新一届居民代表名单重新核实并公布"
theorem rule_460ad363fe79_17 (f : Key → Fact) :
    evaluate check_460ad363fe79_17 f = .opposed ↔ Opposed check_460ad363fe79_17 f :=
  opposed_iff _ _
example : probes check_460ad363fe79_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十三条（节选）　居民委员会成员候选人自愿放弃候选人资格的，应当向居民选举委员会提出书面申请。
条件义务
-/
def check_460ad363fe79_23 : Clause := .duty "居民委员会成员候选人自愿放弃候选人资格的" "" "向居民选举委员会提出书面申请"
theorem rule_460ad363fe79_23 (f : Key → Fact) :
    evaluate check_460ad363fe79_23 f = .opposed ↔ Opposed check_460ad363fe79_23 f :=
  opposed_iff _ _
example : probes check_460ad363fe79_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十九条（节选）　居民选举委员会应当当场确认选票是否有效，并将选票封存。
并列义务
-/
def check_460ad363fe79_29 : Clause := .both "居民选举委员会" "当场确认选票是否有效" "将选票封存"
theorem rule_460ad363fe79_29 (f : Key → Fact) :
    evaluate check_460ad363fe79_29 f = .opposed ↔ Opposed check_460ad363fe79_29 f :=
  opposed_iff _ _
example : probes check_460ad363fe79_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十三条（节选）　候选人外的其他居民当选的，居民选举委员会应当报街道和县级居民委员会换届选举工作指导小组依法进行资格审查后予以确认。
条件义务
-/
def check_460ad363fe79_33 : Clause := .duty "候选人外的其他居民当选的" "居民选举委员会" "报街道和县级居民委员会换届选举工作指导小组依法进行资格审查后予以确认"
theorem rule_460ad363fe79_33 (f : Key → Fact) :
    evaluate check_460ad363fe79_33 f = .opposed ↔ Opposed check_460ad363fe79_33 f :=
  opposed_iff _ _
example : probes check_460ad363fe79_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十一条（节选）　执法部门查处违法行为发现案件不属于本部门管辖的，应当及时移送有管辖权的部门。
条件义务
-/
def check_4e3d0b87b23a_11 : Clause := .duty "执法部门查处违法行为发现案件不属于本部门管辖的" "" "及时移送有管辖权的部门"
theorem rule_4e3d0b87b23a_11 (f : Key → Fact) :
    evaluate check_4e3d0b87b23a_11 f = .opposed ↔ Opposed check_4e3d0b87b23a_11 f :=
  opposed_iff _ _
example : probes check_4e3d0b87b23a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十三条（节选）　当事人无法查明或者在规定期限内未接受处理的，应当予以公告。
条件义务
-/
def check_4e3d0b87b23a_23 : Clause := .duty "当事人无法查明或者在规定期限内未接受处理的" "" "予以公告"
theorem rule_4e3d0b87b23a_23 (f : Key → Fact) :
    evaluate check_4e3d0b87b23a_23 f = .opposed ↔ Opposed check_4e3d0b87b23a_23 f :=
  opposed_iff _ _
example : probes check_4e3d0b87b23a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十四条（节选）　当事人提出的事实、理由或者证据成立的，执法部门应当采纳。
条件义务
-/
def check_4e3d0b87b23a_24 : Clause := .duty "当事人提出的事实、理由或者证据成立的" "执法部门" "采纳"
theorem rule_4e3d0b87b23a_24 (f : Key → Fact) :
    evaluate check_4e3d0b87b23a_24 f = .opposed ↔ Opposed check_4e3d0b87b23a_24 f :=
  opposed_iff _ _
example : probes check_4e3d0b87b23a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第三十八条（节选）　执法部门查处违法行为需要相关部门认定、鉴定或者提供有关资料的，相关部门应当及时作出认定、鉴定结论和提供资料。
条件义务
-/
def check_4e3d0b87b23a_38 : Clause := .duty "执法部门查处违法行为需要相关部门认定、鉴定或者提供有关资料的" "相关部门" "及时作出认定、鉴定结论和提供资料"
theorem rule_4e3d0b87b23a_38 (f : Key → Fact) :
    evaluate check_4e3d0b87b23a_38 f = .opposed ↔ Opposed check_4e3d0b87b23a_38 f :=
  opposed_iff _ _
example : probes check_4e3d0b87b23a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
