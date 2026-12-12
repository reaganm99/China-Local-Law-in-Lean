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

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四十二条（节选）　发现事故隐患或者安全生产违法行为的，有关部门应当及时依法处理。
条件义务
-/
def check_a76a38920ba6_42 : Clause := .duty "发现事故隐患或者安全生产违法行为的" "有关部门" "及时依法处理"
theorem rule_a76a38920ba6_42 (f : Key → Fact) :
    evaluate check_a76a38920ba6_42 f = .opposed ↔ Opposed check_a76a38920ba6_42 f :=
  opposed_iff _ _
example : probes check_a76a38920ba6_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第五十一条（节选）　提供安全生产技术、管理服务的机构应当依法从事安全生产技术、管理服务，并对服务结果负责。
并列义务
-/
def check_a76a38920ba6_51 : Clause := .both "提供安全生产技术、管理服务的机构" "依法从事安全生产技术、管理服务" "对服务结果负责"
theorem rule_a76a38920ba6_51 (f : Key → Fact) :
    evaluate check_a76a38920ba6_51 f = .opposed ↔ Opposed check_a76a38920ba6_51 f :=
  opposed_iff _ _
example : probes check_a76a38920ba6_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第九条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_2a1150c521ab_9 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_2a1150c521ab_9 (f : Key → Fact) :
    evaluate check_2a1150c521ab_9 f = .opposed ↔ Opposed check_2a1150c521ab_9 f :=
  opposed_iff _ _
example : probes check_2a1150c521ab_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第四十三条（节选）　对选民登记后有迁入、迁出、参军、死亡等变动的，应当予以补登或者除名。
条件义务
-/
def check_2a1150c521ab_43 : Clause := .duty "对选民登记后有迁入、迁出、参军、死亡等变动的" "" "予以补登或者除名"
theorem rule_2a1150c521ab_43 (f : Key → Fact) :
    evaluate check_2a1150c521ab_43 f = .opposed ↔ Opposed check_2a1150c521ab_43 f :=
  opposed_iff _ _
example : probes check_2a1150c521ab_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十二条（节选）　因特殊情况需要调整公共文化设施建设用地的，应当重新确定建设用地。
条件义务
-/
def check_e5e70d0fa486_12 : Clause := .duty "因特殊情况需要调整公共文化设施建设用地的" "" "重新确定建设用地"
theorem rule_e5e70d0fa486_12 (f : Key → Fact) :
    evaluate check_e5e70d0fa486_12 f = .opposed ↔ Opposed check_e5e70d0fa486_12 f :=
  opposed_iff _ _
example : probes check_e5e70d0fa486_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十五条（节选）　已经建成的居民住宅区未配套建设公共文化设施并且有建设条件的，应当按照有关规定予以补建。
条件义务
-/
def check_e5e70d0fa486_15 : Clause := .duty "已经建成的居民住宅区未配套建设公共文化设施并且有建设条件的" "" "按照有关规定予以补建"
theorem rule_e5e70d0fa486_15 (f : Key → Fact) :
    evaluate check_e5e70d0fa486_15 f = .opposed ↔ Opposed check_e5e70d0fa486_15 f :=
  opposed_iff _ _
example : probes check_e5e70d0fa486_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第二十九条（节选）　公共文化设施开放收取费用的，应当每月定期向中小学生免费开放。
条件义务
-/
def check_e5e70d0fa486_29 : Clause := .duty "公共文化设施开放收取费用的" "" "每月定期向中小学生免费开放"
theorem rule_e5e70d0fa486_29 (f : Key → Fact) :
    evaluate check_e5e70d0fa486_29 f = .opposed ↔ Opposed check_e5e70d0fa486_29 f :=
  opposed_iff _ _
example : probes check_e5e70d0fa486_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第十六条（节选）　农村集体经济组织成员结婚后在新居住地取得承包地的，新居住地的集体经济组织应当书面告知原居住地的集体经济组织。
条件义务
-/
def check_209bd84f4ce5_16 : Clause := .duty "农村集体经济组织成员结婚后在新居住地取得承包地的" "新居住地的集体经济组织" "书面告知原居住地的集体经济组织"
theorem rule_209bd84f4ce5_16 (f : Key → Fact) :
    evaluate check_209bd84f4ce5_16 f = .opposed ↔ Opposed check_209bd84f4ce5_16 f :=
  opposed_iff _ _
example : probes check_209bd84f4ce5_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第十九条（节选）　因公共利益需要依法收回国家所有由农民集体使用的土地的，应当给予合理补偿。
条件义务
-/
def check_209bd84f4ce5_19 : Clause := .duty "因公共利益需要依法收回国家所有由农民集体使用的土地的" "" "给予合理补偿"
theorem rule_209bd84f4ce5_19 (f : Key → Fact) :
    evaluate check_209bd84f4ce5_19 f = .opposed ↔ Opposed check_209bd84f4ce5_19 f :=
  opposed_iff _ _
example : probes check_209bd84f4ce5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第二十三条（节选）　流转合同中有违反法律法规的，应当及时予以纠正。
条件义务
-/
def check_209bd84f4ce5_23 : Clause := .duty "流转合同中有违反法律法规的" "" "及时予以纠正"
theorem rule_209bd84f4ce5_23 (f : Key → Fact) :
    evaluate check_209bd84f4ce5_23 f = .opposed ↔ Opposed check_209bd84f4ce5_23 f :=
  opposed_iff _ _
example : probes check_209bd84f4ce5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第五条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、终止妊娠六个月内的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_dc0456dfb0b0_5 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、终止妊娠六个月内的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_dc0456dfb0b0_5 (f : Key → Fact) :
    evaluate check_dc0456dfb0b0_5 f = .opposed ↔ Opposed check_dc0456dfb0b0_5 f :=
  opposed_iff _ _
example : probes check_dc0456dfb0b0_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第二十三条（节选）　公安机关等办案机关、家庭暴力受害人及其代理人要求出具医学诊断证明的，医疗机构应当提供。
条件义务
-/
def check_dc0456dfb0b0_23 : Clause := .duty "公安机关等办案机关、家庭暴力受害人及其代理人要求出具医学诊断证明的" "医疗机构" "提供"
theorem rule_dc0456dfb0b0_23 (f : Key → Fact) :
    evaluate check_dc0456dfb0b0_23 f = .opposed ↔ Opposed check_dc0456dfb0b0_23 f :=
  opposed_iff _ _
example : probes check_dc0456dfb0b0_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十七条（节选）　规划纲要经中期评估需要调整或者国民经济和社会发展计划、预算在执行过程中需要作部分调整的，人民政府应当将调整方案提请本级人大常委会审查和批准。
条件义务
-/
def check_5da8a2c44507_27 : Clause := .duty "规划纲要经中期评估需要调整或者国民经济和社会发展计划、预算在执行过程中需要作部分调整的" "人民政府" "将调整方案提请本级人大常委会审查和批准"
theorem rule_5da8a2c44507_27 (f : Key → Fact) :
    evaluate check_5da8a2c44507_27 f = .opposed ↔ Opposed check_5da8a2c44507_27 f :=
  opposed_iff _ _
example : probes check_5da8a2c44507_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四十条（节选）　人大常委会发现规范性文件存在合法性、明显不适当等问题的，应当依法启动督促纠错程序或者纠正、撤销程序。
条件义务
-/
def check_5da8a2c44507_40 : Clause := .duty "人大常委会发现规范性文件存在合法性、明显不适当等问题的" "" "依法启动督促纠错程序或者纠正、撤销程序"
theorem rule_5da8a2c44507_40 (f : Key → Fact) :
    evaluate check_5da8a2c44507_40 f = .opposed ↔ Opposed check_5da8a2c44507_40 f :=
  opposed_iff _ _
example : probes check_5da8a2c44507_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十三条（节选）　提出质询案的人大常委会组成人员要求撤回质询案的，必须本人签名。
条件义务
-/
def check_5da8a2c44507_53 : Clause := .duty "提出质询案的人大常委会组成人员要求撤回质询案的" "" "本人签名"
theorem rule_5da8a2c44507_53 (f : Key → Fact) :
    evaluate check_5da8a2c44507_53 f = .opposed ↔ Opposed check_5da8a2c44507_53 f :=
  opposed_iff _ _
example : probes check_5da8a2c44507_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十一条（节选）　提供材料的有关单位和个人要求对材料来源保密的，特定问题调查委员会应当予以保密。
条件义务
-/
def check_5da8a2c44507_61 : Clause := .duty "提供材料的有关单位和个人要求对材料来源保密的" "特定问题调查委员会" "予以保密"
theorem rule_5da8a2c44507_61 (f : Key → Fact) :
    evaluate check_5da8a2c44507_61 f = .opposed ↔ Opposed check_5da8a2c44507_61 f :=
  opposed_iff _ _
example : probes check_5da8a2c44507_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十三条（节选）　特定问题调查委员会成员对调查结论和处理建议有不同意见的，应当在调查报告中写明。
条件义务
-/
def check_5da8a2c44507_63 : Clause := .duty "特定问题调查委员会成员对调查结论和处理建议有不同意见的" "" "在调查报告中写明"
theorem rule_5da8a2c44507_63 (f : Key → Fact) :
    evaluate check_5da8a2c44507_63 f = .opposed ↔ Opposed check_5da8a2c44507_63 f :=
  opposed_iff _ _
example : probes check_5da8a2c44507_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十一条（节选）　审议意见中存在问题、提出工作建议的，应当分别形成问题清单、工作建议清单。
条件义务
-/
def check_5da8a2c44507_71 : Clause := .duty "审议意见中存在问题、提出工作建议的" "" "分别形成问题清单、工作建议清单"
theorem rule_5da8a2c44507_71 (f : Key → Fact) :
    evaluate check_5da8a2c44507_71 f = .opposed ↔ Opposed check_5da8a2c44507_71 f :=
  opposed_iff _ _
example : probes check_5da8a2c44507_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十一条（节选）　赔偿请求人当面递交赔偿申请书或者其他申请材料的，赔偿义务机关应当当场出具加盖本单位专用印章并注明收讫日期的书面凭证。
条件义务
-/
def check_c9128369c006_11 : Clause := .duty "赔偿请求人当面递交赔偿申请书或者其他申请材料的" "赔偿义务机关" "当场出具加盖本单位专用印章并注明收讫日期的书面凭证"
theorem rule_c9128369c006_11 (f : Key → Fact) :
    evaluate check_c9128369c006_11 f = .opposed ↔ Opposed check_c9128369c006_11 f :=
  opposed_iff _ _
example : probes check_c9128369c006_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十二条（节选）　赔偿请求人仍坚持提出赔偿申请的，赔偿义务机关应当在七日内作出不予受理的决定。
条件义务
-/
def check_c9128369c006_12 : Clause := .duty "赔偿请求人仍坚持提出赔偿申请的" "赔偿义务机关" "在七日内作出不予受理的决定"
theorem rule_c9128369c006_12 (f : Key → Fact) :
    evaluate check_c9128369c006_12 f = .opposed ↔ Opposed check_c9128369c006_12 f :=
  opposed_iff _ _
example : probes check_c9128369c006_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第二十一条（节选）　人身权和财产权分别被不同国家机关侵犯的，应当分别向侵犯人身权或者财产权的国家机关申请国家赔偿。
条件义务
-/
def check_c9128369c006_21 : Clause := .duty "人身权和财产权分别被不同国家机关侵犯的" "" "分别向侵犯人身权或者财产权的国家机关申请国家赔偿"
theorem rule_c9128369c006_21 (f : Key → Fact) :
    evaluate check_c9128369c006_21 f = .opposed ↔ Opposed check_c9128369c006_21 f :=
  opposed_iff _ _
example : probes check_c9128369c006_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十一条（节选）　已经受理的，应当驳回起诉。
条件义务
-/
def check_c9128369c006_31 : Clause := .duty "已经受理的" "" "驳回起诉"
theorem rule_c9128369c006_31 (f : Key → Fact) :
    evaluate check_c9128369c006_31 f = .opposed ↔ Opposed check_c9128369c006_31 f :=
  opposed_iff _ _
example : probes check_c9128369c006_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十五条（节选）　赔偿请求人与赔偿义务机关经调解达成协议的，人民法院应当制作行政赔偿调解书。
条件义务
-/
def check_c9128369c006_35 : Clause := .duty "赔偿请求人与赔偿义务机关经调解达成协议的" "人民法院" "制作行政赔偿调解书"
theorem rule_c9128369c006_35 (f : Key → Fact) :
    evaluate check_c9128369c006_35 f = .opposed ↔ Opposed check_c9128369c006_35 f :=
  opposed_iff _ _
example : probes check_c9128369c006_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十条（节选）　赔偿请求人和赔偿义务机关对侵权事实、损害后果、侵权事实与损害后果的因果关系、赔偿数额以及国家免责事由等有争议的，赔偿委员会应当组织赔偿请求人与赔偿义务机关质证。
条件义务
-/
def check_c9128369c006_40 : Clause := .duty "赔偿请求人和赔偿义务机关对侵权事实、损害后果、侵权事实与损害后果的因果关系、赔偿数额以及国家免责事由等有争议的" "赔偿委员会" "组织赔偿请求人与赔偿义务机关质证"
theorem rule_c9128369c006_40 (f : Key → Fact) :
    evaluate check_c9128369c006_40 f = .opposed ↔ Opposed check_c9128369c006_40 f :=
  opposed_iff _ _
example : probes check_c9128369c006_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十二条（节选）　有证据表明撤回申请不是赔偿请求人真实意思表示的，赔偿委员会应当作出不予准许的决定。
条件义务
-/
def check_c9128369c006_42 : Clause := .duty "有证据表明撤回申请不是赔偿请求人真实意思表示的" "赔偿委员会" "作出不予准许的决定"
theorem rule_c9128369c006_42 (f : Key → Fact) :
    evaluate check_c9128369c006_42 f = .opposed ↔ Opposed check_c9128369c006_42 f :=
  opposed_iff _ _
example : probes check_c9128369c006_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第四十五条（节选）　能够返还财产或者恢复原状的，应当返还财产或者恢复原状。
条件义务
-/
def check_c9128369c006_45 : Clause := .duty "能够返还财产或者恢复原状的" "" "返还财产或者恢复原状"
theorem rule_c9128369c006_45 (f : Key → Fact) :
    evaluate check_c9128369c006_45 f = .opposed ↔ Opposed check_c9128369c006_45 f :=
  opposed_iff _ _
example : probes check_c9128369c006_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五十六条（节选）　赔偿义务机关的上一级机关或者同级监察机关作出的审查结果认定行使职权的工作人员有国家赔偿法第十六条或者第三十一条规定情形的，赔偿义务机关应当自收到审查结果之日起三个月内作出追偿决定。
条件义务
-/
def check_c9128369c006_56 : Clause := .duty "赔偿义务机关的上一级机关或者同级监察机关作出的审查结果认定行使职权的工作人员有国家赔偿法第十六条或者第三十一条规定情形的" "赔偿义务机关" "自收到审查结果之日起三个月内作出追偿决定"
theorem rule_c9128369c006_56 (f : Key → Fact) :
    evaluate check_c9128369c006_56 f = .opposed ↔ Opposed check_c9128369c006_56 f :=
  opposed_iff _ _
example : probes check_c9128369c006_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国国旗法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673c7f4180798
原文节选
第十一条（节选）　重大庆祝纪念活动、大型文化体育活动等举行升旗仪式的，应当在开幕时举行。
条件义务
-/
def check_493407d72339_11 : Clause := .duty "重大庆祝纪念活动、大型文化体育活动等举行升旗仪式的" "" "在开幕时举行"
theorem rule_493407d72339_11 (f : Key → Fact) :
    evaluate check_493407d72339_11 f = .opposed ↔ Opposed check_493407d72339_11 f :=
  opposed_iff _ _
example : probes check_493407d72339_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十四条（节选）　归侨、侨眷的私有房屋确需征收的，应当按照国务院《国有土地上房屋征收与补偿条例》及本市国有土地上房屋征收的有关规定执行。
条件义务
-/
def check_9c2f813d52fd_14 : Clause := .duty "归侨、侨眷的私有房屋确需征收的" "" "按照国务院《国有土地上房屋征收与补偿条例》及本市国有土地上房屋征收的有关规定执行"
theorem rule_9c2f813d52fd_14 (f : Key → Fact) :
    evaluate check_9c2f813d52fd_14 f = .opposed ↔ Opposed check_9c2f813d52fd_14 f :=
  opposed_iff _ _
example : probes check_9c2f813d52fd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第十九条（节选）　归侨、侨眷的给据邮件丢失、损毁、内件短少的，邮政部门应当依法赔偿。
条件义务
-/
def check_9c2f813d52fd_19 : Clause := .duty "归侨、侨眷的给据邮件丢失、损毁、内件短少的" "邮政部门" "依法赔偿"
theorem rule_9c2f813d52fd_19 (f : Key → Fact) :
    evaluate check_9c2f813d52fd_19 f = .opposed ↔ Opposed check_9c2f813d52fd_19 f :=
  opposed_iff _ _
example : probes check_9c2f813d52fd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十二条（节选）　历史文化名镇、传统街区所在地区县（自治县）人民政府应当会同市规划、建设、文物行政部门共同编制专门的保护规划，并按法定程序报市人民政府批准后实施。
并列义务
-/
def check_03ddb6e88d9a_12 : Clause := .both "历史文化名镇、传统街区所在地区县（自治县）人民政府" "会同市规划、建设、文物行政部门共同编制专门的保护规划" "按法定程序报市人民政府批准后实施"
theorem rule_03ddb6e88d9a_12 (f : Key → Fact) :
    evaluate check_03ddb6e88d9a_12 f = .opposed ↔ Opposed check_03ddb6e88d9a_12 f :=
  opposed_iff _ _
example : probes check_03ddb6e88d9a_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第十五条（节选）　如因情况发生变化确需更改的，应当经村民会议、村民代表会议或者村民小组会议讨论决定。
条件义务
-/
def check_ec5f7c1f0bbc_15 : Clause := .duty "如因情况发生变化确需更改的" "" "经村民会议、村民代表会议或者村民小组会议讨论决定"
theorem rule_ec5f7c1f0bbc_15 (f : Key → Fact) :
    evaluate check_ec5f7c1f0bbc_15 f = .opposed ↔ Opposed check_ec5f7c1f0bbc_15 f :=
  opposed_iff _ _
example : probes check_ec5f7c1f0bbc_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第二十条（节选）　没有条件住院分娩的，应当由经过培训、具备相应接生能力的接生人员消毒接生。
条件义务
-/
def check_e957d3c4857e_20 : Clause := .duty "没有条件住院分娩的" "" "由经过培训、具备相应接生能力的接生人员消毒接生"
theorem rule_e957d3c4857e_20 (f : Key → Fact) :
    evaluate check_e957d3c4857e_20 f = .opposed ↔ Opposed check_e957d3c4857e_20 f :=
  opposed_iff _ _
example : probes check_e957d3c4857e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十一条（节选）　鉴定委员会成员中与当事人有利害关系的，应当回避。
条件义务
-/
def check_e957d3c4857e_31 : Clause := .duty "鉴定委员会成员中与当事人有利害关系的" "" "回避"
theorem rule_e957d3c4857e_31 (f : Key → Fact) :
    evaluate check_e957d3c4857e_31 f = .opposed ↔ Opposed check_e957d3c4857e_31 f :=
  opposed_iff _ _
example : probes check_e957d3c4857e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十一条（节选）　生产建设单位没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。
条件义务
-/
def check_8216a44c56b8_21 : Clause := .duty "生产建设单位没有能力编制水土保持方案的" "" "委托具备相应技术条件的机构编制"
theorem rule_8216a44c56b8_21 (f : Key → Fact) :
    evaluate check_8216a44c56b8_21 f = .opposed ↔ Opposed check_8216a44c56b8_21 f :=
  opposed_iff _ _
example : probes check_8216a44c56b8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第七条（节选）　对开发利用荒芜水面、荒滩和宜渔低洼荒地从事养殖业的，各级人民政府应当在资金、物资、技术等方面给予扶持。
条件义务
-/
def check_d8770e9b5b00_7 : Clause := .duty "对开发利用荒芜水面、荒滩和宜渔低洼荒地从事养殖业的" "各级人民政府" "在资金、物资、技术等方面给予扶持"
theorem rule_d8770e9b5b00_7 (f : Key → Fact) :
    evaluate check_d8770e9b5b00_7 f = .opposed ↔ Opposed check_d8770e9b5b00_7 f :=
  opposed_iff _ _
example : probes check_d8770e9b5b00_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十二条（节选）　生产、经营渔药的，必须依法取得生产、经营许可证。
条件义务
-/
def check_d8770e9b5b00_12 : Clause := .duty "生产、经营渔药的" "" "依法取得生产、经营许可证"
theorem rule_d8770e9b5b00_12 (f : Key → Fact) :
    evaluate check_d8770e9b5b00_12 f = .opposed ↔ Opposed check_d8770e9b5b00_12 f :=
  opposed_iff _ _
example : probes check_d8770e9b5b00_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第三十二条（节选）　工业废水和城市生活污水排入渔业水域的，应当符合国家规定的标准。
条件义务
-/
def check_d8770e9b5b00_32 : Clause := .duty "工业废水和城市生活污水排入渔业水域的" "" "符合国家规定的标准"
theorem rule_d8770e9b5b00_32 (f : Key → Fact) :
    evaluate check_d8770e9b5b00_32 f = .opposed ↔ Opposed check_d8770e9b5b00_32 f :=
  opposed_iff _ _
example : probes check_d8770e9b5b00_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第八条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_bdcd4dad9c90_8 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_bdcd4dad9c90_8 (f : Key → Fact) :
    evaluate check_bdcd4dad9c90_8 f = .opposed ↔ Opposed check_bdcd4dad9c90_8 f :=
  opposed_iff _ _
example : probes check_bdcd4dad9c90_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第十二条（节选）　参加人已经集合的，应当负责解散。
条件义务
-/
def check_bdcd4dad9c90_12 : Clause := .duty "参加人已经集合的" "" "负责解散"
theorem rule_bdcd4dad9c90_12 (f : Key → Fact) :
    evaluate check_bdcd4dad9c90_12 f = .opposed ↔ Opposed check_bdcd4dad9c90_12 f :=
  opposed_iff _ _
example : probes check_bdcd4dad9c90_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十五条（节选）　审计机关通过政务信息系统和数据共享平台取得的电子数据等资料能够满足需要的，不得要求被审计单位重复提供。
条件禁止
-/
def check_81c1be8200d1_25 : Clause := .ban "审计机关通过政务信息系统和数据共享平台取得的电子数据等资料能够满足需要的" "" "要求被审计单位重复提供"
theorem rule_81c1be8200d1_25 (f : Key → Fact) :
    evaluate check_81c1be8200d1_25 f = .opposed ↔ Opposed check_81c1be8200d1_25 f :=
  opposed_iff _ _
example : probes check_81c1be8200d1_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十八条（节选）　审计人员将电子数据分析结果作为审计证据的，应当进行必要的核实。
条件义务
-/
def check_81c1be8200d1_28 : Clause := .duty "审计人员将电子数据分析结果作为审计证据的" "" "进行必要的核实"
theorem rule_81c1be8200d1_28 (f : Key → Fact) :
    evaluate check_81c1be8200d1_28 f = .opposed ↔ Opposed check_81c1be8200d1_28 f :=
  opposed_iff _ _
example : probes check_81c1be8200d1_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第三十条（节选）　设立经营性家庭教育服务机构或者提供经营性家庭教育服务的，应当向工商部门申请登记。
条件义务
-/
def check_c88e19429304_30 : Clause := .duty "设立经营性家庭教育服务机构或者提供经营性家庭教育服务的" "" "向工商部门申请登记"
theorem rule_c88e19429304_30 (f : Key → Fact) :
    evaluate check_c88e19429304_30 f = .opposed ↔ Opposed check_c88e19429304_30 f :=
  opposed_iff _ _
example : probes check_c88e19429304_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第十三条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_5dc78122069b_13 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_5dc78122069b_13 (f : Key → Fact) :
    evaluate check_5dc78122069b_13 f = .opposed ↔ Opposed check_5dc78122069b_13 f :=
  opposed_iff _ _
example : probes check_5dc78122069b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十一条（节选）　公司董事会中没有职工代表的，应当有工会代表列席董事会会议。
条件义务
-/
def check_bbaa37f8d789_21 : Clause := .duty "公司董事会中没有职工代表的" "" "有工会代表列席董事会会议"
theorem rule_bbaa37f8d789_21 (f : Key → Fact) :
    evaluate check_bbaa37f8d789_21 f = .opposed ↔ Opposed check_bbaa37f8d789_21 f :=
  opposed_iff _ _
example : probes check_bbaa37f8d789_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十六条（节选）　出现污损、残缺的，管理单位应当及时清洗或者修复。
条件义务
-/
def check_2d3be3925d68_16 : Clause := .duty "出现污损、残缺的" "管理单位" "及时清洗或者修复"
theorem rule_2d3be3925d68_16 (f : Key → Fact) :
    evaluate check_2d3be3925d68_16 f = .opposed ↔ Opposed check_2d3be3925d68_16 f :=
  opposed_iff _ _
example : probes check_2d3be3925d68_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第二十八条（节选）　由此给被许可人的合法权益造成损害的，作出许可的审批部门应当依法给予赔偿。
条件义务
-/
def check_2d3be3925d68_28 : Clause := .duty "由此给被许可人的合法权益造成损害的" "作出许可的审批部门" "依法给予赔偿"
theorem rule_2d3be3925d68_28 (f : Key → Fact) :
    evaluate check_2d3be3925d68_28 f = .opposed ↔ Opposed check_2d3be3925d68_28 f :=
  opposed_iff _ _
example : probes check_2d3be3925d68_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第二十二条（节选）　已经开挖的，应当停止施工。
条件义务
-/
def check_c13323a40263_22 : Clause := .duty "已经开挖的" "" "停止施工"
theorem rule_c13323a40263_22 (f : Key → Fact) :
    evaluate check_c13323a40263_22 f = .opposed ↔ Opposed check_c13323a40263_22 f :=
  opposed_iff _ _
example : probes check_c13323a40263_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十五条（节选）　自建排水管道接入城市排水管网或者因建设工程施工需要迁移、改建、占（跨）压城市排水设施的，应当向城市管理主管部门申请办理接改沟许可。
条件义务
-/
def check_c13323a40263_45 : Clause := .duty "自建排水管道接入城市排水管网或者因建设工程施工需要迁移、改建、占（跨）压城市排水设施的" "" "向城市管理主管部门申请办理接改沟许可"
theorem rule_c13323a40263_45 (f : Key → Fact) :
    evaluate check_c13323a40263_45 f = .opposed ↔ Opposed check_c13323a40263_45 f :=
  opposed_iff _ _
example : probes check_c13323a40263_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十八条（节选）　单位和个人损坏市政设施的，应当依法承担赔偿责任。
条件义务
-/
def check_c13323a40263_58 : Clause := .duty "单位和个人损坏市政设施的" "" "依法承担赔偿责任"
theorem rule_c13323a40263_58 (f : Key → Fact) :
    evaluate check_c13323a40263_58 f = .opposed ↔ Opposed check_c13323a40263_58 f :=
  opposed_iff _ _
example : probes check_c13323a40263_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第十六条（节选）　有关单位作出可能对社会稳定、公共安全等造成较大影响的重大决策事项的，应当在决策前按照规定开展重大决策合法性审查、社会稳定风险评估、网络舆情风险评估、宏观政策取向一致性评估、公平竞争审查等审查评估。
条件义务
-/
def check_0efdf1de99bd_16 : Clause := .duty "有关单位作出可能对社会稳定、公共安全等造成较大影响的重大决策事项的" "" "在决策前按照规定开展重大决策合法性审查、社会稳定风险评估、网络舆情风险评估、宏观政策取向一致性评估、公平竞争审查等审查评估"
theorem rule_0efdf1de99bd_16 (f : Key → Fact) :
    evaluate check_0efdf1de99bd_16 f = .opposed ↔ Opposed check_0efdf1de99bd_16 f :=
  opposed_iff _ _
example : probes check_0efdf1de99bd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第十六条（节选）　建筑工程实行招标发包的，发包单位应当将建筑工程发包给依法中标的承包单位。
条件义务
-/
def check_9502480e74c6_16 : Clause := .duty "建筑工程实行招标发包的" "发包单位" "将建筑工程发包给依法中标的承包单位"
theorem rule_9502480e74c6_16 (f : Key → Fact) :
    evaluate check_9502480e74c6_16 f = .opposed ↔ Opposed check_9502480e74c6_16 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十六条（节选）　建设工程勘察、设计单位必须按照国家和市有关工程勘察、设计的法律、法规、规章和技术标准、规范和规程进行勘察和设计，并对勘察、设计技术成果负责。
并列义务
-/
def check_9502480e74c6_36 : Clause := .both "建设工程勘察、设计单位" "按照国家和市有关工程勘察、设计的法律、法规、规章和技术标准、规范和规程进行勘察和设计" "对勘察、设计技术成果负责"
theorem rule_9502480e74c6_36 (f : Key → Fact) :
    evaluate check_9502480e74c6_36 f = .opposed ↔ Opposed check_9502480e74c6_36 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十八条（节选）　建筑构配件、预拌混凝土生产企业必须严格按照产品质量标准进行生产，并对其生产的产品质量负责。
并列义务
-/
def check_9502480e74c6_38 : Clause := .both "建筑构配件、预拌混凝土生产企业" "严格按照产品质量标准进行生产" "对其生产的产品质量负责"
theorem rule_9502480e74c6_38 (f : Key → Fact) :
    evaluate check_9502480e74c6_38 f = .opposed ↔ Opposed check_9502480e74c6_38 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十七条（节选）　没有设计方案或者设计方案未经批准的，不得擅自施工。
条件禁止
-/
def check_9502480e74c6_47 : Clause := .ban "没有设计方案或者设计方案未经批准的" "" "擅自施工"
theorem rule_9502480e74c6_47 (f : Key → Fact) :
    evaluate check_9502480e74c6_47 f = .opposed ↔ Opposed check_9502480e74c6_47 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第四十八条（节选）　有条件的，应当对现场实行封闭管理。
条件义务
-/
def check_9502480e74c6_48 : Clause := .duty "有条件的" "" "对现场实行封闭管理"
theorem rule_9502480e74c6_48 (f : Key → Fact) :
    evaluate check_9502480e74c6_48 f = .opposed ↔ Opposed check_9502480e74c6_48 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十六条（节选）　建筑工程未经竣工验收或者竣工验收不合格的，不得投入使用。
条件禁止
-/
def check_9502480e74c6_56 : Clause := .ban "建筑工程未经竣工验收或者竣工验收不合格的" "" "投入使用"
theorem rule_9502480e74c6_56 (f : Key → Fact) :
    evaluate check_9502480e74c6_56 f = .opposed ↔ Opposed check_9502480e74c6_56 f :=
  opposed_iff _ _
example : probes check_9502480e74c6_56 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十一条（节选）　在改建、扩建时涉及建筑围护结构和用能系统的，应当按照建筑节能强制性标准要求采取建筑节能措施。
条件义务
-/
def check_16d9b2888cc0_11 : Clause := .duty "在改建、扩建时涉及建筑围护结构和用能系统的" "" "按照建筑节能强制性标准要求采取建筑节能措施"
theorem rule_16d9b2888cc0_11 (f : Key → Fact) :
    evaluate check_16d9b2888cc0_11 f = .opposed ↔ Opposed check_16d9b2888cc0_11 f :=
  opposed_iff _ _
example : probes check_16d9b2888cc0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第十四条（节选）　按照合同约定由建设单位采购相关材料、产品、设备和构配件的，建设单位应当保证符合建筑节能强制性标准和施工图设计文件要求。
条件义务
-/
def check_16d9b2888cc0_14 : Clause := .duty "按照合同约定由建设单位采购相关材料、产品、设备和构配件的" "建设单位" "保证符合建筑节能强制性标准和施工图设计文件要求"
theorem rule_16d9b2888cc0_14 (f : Key → Fact) :
    evaluate check_16d9b2888cc0_14 f = .opposed ↔ Opposed check_16d9b2888cc0_14 f :=
  opposed_iff _ _
example : probes check_16d9b2888cc0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第十六条（节选）　采用邀请招标发包的，应当保证有三个及以上符合条件的建设工程勘察、设计投标单位。
条件义务
-/
def check_5bd4a108cdc1_16 : Clause := .duty "采用邀请招标发包的" "" "保证有三个及以上符合条件的建设工程勘察、设计投标单位"
theorem rule_5bd4a108cdc1_16 (f : Key → Fact) :
    evaluate check_5bd4a108cdc1_16 f = .opposed ↔ Opposed check_5bd4a108cdc1_16 f :=
  opposed_iff _ _
example : probes check_5bd4a108cdc1_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十八条（节选）　建设工程勘察、设计单位应当按规定时间向住房城乡建设主管部门报送季度和年度报表，并对报表的真实性负责。
并列义务
-/
def check_5bd4a108cdc1_38 : Clause := .both "建设工程勘察、设计单位" "按规定时间向住房城乡建设主管部门报送季度和年度报表" "对报表的真实性负责"
theorem rule_5bd4a108cdc1_38 (f : Key → Fact) :
    evaluate check_5bd4a108cdc1_38 f = .opposed ↔ Opposed check_5bd4a108cdc1_38 f :=
  opposed_iff _ _
example : probes check_5bd4a108cdc1_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第八条（节选）　开发区名称、位置、面积、类型等需要调整的，应当按照设立程序报请批准。
条件义务
-/
def check_319d75fe0530_8 : Clause := .duty "开发区名称、位置、面积、类型等需要调整的" "" "按照设立程序报请批准"
theorem rule_319d75fe0530_8 (f : Key → Fact) :
    evaluate check_319d75fe0530_8 f = .opposed ↔ Opposed check_319d75fe0530_8 f :=
  opposed_iff _ _
example : probes check_319d75fe0530_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十条（节选）　志愿服务组织接受境外资助的，应当按照有关规定备案。
条件义务
-/
def check_b0e86174e2ee_30 : Clause := .duty "志愿服务组织接受境外资助的" "" "按照有关规定备案"
theorem rule_b0e86174e2ee_30 (f : Key → Fact) :
    evaluate check_b0e86174e2ee_30 f = .opposed ↔ Opposed check_b0e86174e2ee_30 f :=
  opposed_iff _ _
example : probes check_b0e86174e2ee_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十八条（节选）　户外广告设施倒塌、脱落、坠落等造成他人损害的，应当依法承担相应法律责任。
条件义务
-/
def check_48c03fe9e630_28 : Clause := .duty "户外广告设施倒塌、脱落、坠落等造成他人损害的" "" "依法承担相应法律责任"
theorem rule_48c03fe9e630_28 (f : Key → Fact) :
    evaluate check_48c03fe9e630_28 f = .opposed ↔ Opposed check_48c03fe9e630_28 f :=
  opposed_iff _ _
example : probes check_48c03fe9e630_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十三条（节选）　采用自行招标的，招标人应当具有与招标项目规模和复杂程度相适应的技术、经济等方面的专业人员。
条件义务
-/
def check_52e643524797_13 : Clause := .duty "采用自行招标的" "招标人" "具有与招标项目规模和复杂程度相适应的技术、经济等方面的专业人员"
theorem rule_52e643524797_13 (f : Key → Fact) :
    evaluate check_52e643524797_13 f = .opposed ↔ Opposed check_52e643524797_13 f :=
  opposed_iff _ _
example : probes check_52e643524797_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十三条（节选）　评标委员会发现招标文件内容违反有关强制性规定或者招标文件存在重大缺陷导致评标无法进行的，应当停止评标并向招标人提供书面情况说明。
条件义务
-/
def check_52e643524797_43 : Clause := .duty "评标委员会发现招标文件内容违反有关强制性规定或者招标文件存在重大缺陷导致评标无法进行的" "" "停止评标并向招标人提供书面情况说明"
theorem rule_52e643524797_43 (f : Key → Fact) :
    evaluate check_52e643524797_43 f = .opposed ↔ Opposed check_52e643524797_43 f :=
  opposed_iff _ _
example : probes check_52e643524797_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十三条（节选）　市、区县（自治县）发展改革部门在招标投标活动监管过程中发现违纪违法线索的，应当依法向纪检监察机关、司法机关等移送。
条件义务
-/
def check_52e643524797_63 : Clause := .duty "市、区县（自治县）发展改革部门在招标投标活动监管过程中发现违纪违法线索的" "" "依法向纪检监察机关、司法机关等移送"
theorem rule_52e643524797_63 (f : Key → Fact) :
    evaluate check_52e643524797_63 f = .opposed ↔ Opposed check_52e643524797_63 f :=
  opposed_iff _ _
example : probes check_52e643524797_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第十一条（节选）　经考核不合格、未按规定履职或者有其他违法违纪行为的，应当按程序解任或者解聘。
条件义务
-/
def check_c2f43f6bf354_11 : Clause := .duty "经考核不合格、未按规定履职或者有其他违法违纪行为的" "" "按程序解任或者解聘"
theorem rule_c2f43f6bf354_11 (f : Key → Fact) :
    evaluate check_c2f43f6bf354_11 f = .opposed ↔ Opposed check_c2f43f6bf354_11 f :=
  opposed_iff _ _
example : probes check_c2f43f6bf354_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十五条（节选）　国家机关、人民团体采购云计算服务的，应当选取通过国家云计算服务安全评估的云平台。
条件义务
-/
def check_6bd4072b5580_25 : Clause := .duty "国家机关、人民团体采购云计算服务的" "" "选取通过国家云计算服务安全评估的云平台"
theorem rule_6bd4072b5580_25 (f : Key → Fact) :
    evaluate check_6bd4072b5580_25 f = .opposed ↔ Opposed check_6bd4072b5580_25 f :=
  opposed_iff _ _
example : probes check_6bd4072b5580_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第二十九条（节选）　个人信息处理者利用个人信息进行自动化决策的，应当确保决策的透明度和处理结果的公平、公正。
条件义务
-/
def check_6bd4072b5580_29 : Clause := .duty "个人信息处理者利用个人信息进行自动化决策的" "" "确保决策的透明度和处理结果的公平、公正"
theorem rule_6bd4072b5580_29 (f : Key → Fact) :
    evaluate check_6bd4072b5580_29 f = .opposed ↔ Opposed check_6bd4072b5580_29 f :=
  opposed_iff _ _
example : probes check_6bd4072b5580_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三十二条（节选）　数据处理者向境外提供在中华人民共和国境内运营中收集和产生的重要数据和个人信息的，应当按照法律、法规和国家有关规定进行安全评估。
条件义务
-/
def check_6bd4072b5580_32 : Clause := .duty "数据处理者向境外提供在中华人民共和国境内运营中收集和产生的重要数据和个人信息的" "" "按照法律、法规和国家有关规定进行安全评估"
theorem rule_6bd4072b5580_32 (f : Key → Fact) :
    evaluate check_6bd4072b5580_32 f = .opposed ↔ Opposed check_6bd4072b5580_32 f :=
  opposed_iff _ _
example : probes check_6bd4072b5580_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第五十五条（节选）　需要移送行政机关或者司法机关处理的，应当及时移送。
条件义务
-/
def check_5d1e7e210deb_55 : Clause := .duty "需要移送行政机关或者司法机关处理的" "" "及时移送"
theorem rule_5d1e7e210deb_55 (f : Key → Fact) :
    evaluate check_5d1e7e210deb_55 f = .opposed ↔ Opposed check_5d1e7e210deb_55 f :=
  opposed_iff _ _
example : probes check_5d1e7e210deb_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十六条（节选）　国家和本市已经制定旅游合同示范文本的，应当优先使用旅游合同示范文本。
条件义务
-/
def check_f9de6045d20c_36 : Clause := .duty "国家和本市已经制定旅游合同示范文本的" "" "优先使用旅游合同示范文本"
theorem rule_f9de6045d20c_36 (f : Key → Fact) :
    evaluate check_f9de6045d20c_36 f = .opposed ↔ Opposed check_f9de6045d20c_36 f :=
  opposed_iff _ _
example : probes check_f9de6045d20c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十九条（节选）　组织出境旅游的，应当按照国家有关规定选择相应资质的旅行社。
条件义务
-/
def check_f9de6045d20c_39 : Clause := .duty "组织出境旅游的" "" "按照国家有关规定选择相应资质的旅行社"
theorem rule_f9de6045d20c_39 (f : Key → Fact) :
    evaluate check_f9de6045d20c_39 f = .opposed ↔ Opposed check_f9de6045d20c_39 f :=
  opposed_iff _ _
example : probes check_f9de6045d20c_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第四十一条（节选）　旅行社从事网络旅游经营的，应当书面告知其所在区县（自治县）旅游主管部门。
条件义务
-/
def check_f9de6045d20c_41 : Clause := .duty "旅行社从事网络旅游经营的" "" "书面告知其所在区县（自治县）旅游主管部门"
theorem rule_f9de6045d20c_41 (f : Key → Fact) :
    evaluate check_f9de6045d20c_41 f = .opposed ↔ Opposed check_f9de6045d20c_41 f :=
  opposed_iff _ _
example : probes check_f9de6045d20c_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第五十条（节选）　旅行社安排导游、领队为团队旅游提供服务的，不得要求导游、领队垫付或者向导游、领队收取任何费用。
条件禁止
-/
def check_f9de6045d20c_50 : Clause := .ban "旅行社安排导游、领队为团队旅游提供服务的" "" "要求导游、领队垫付或者向导游、领队收取任何费用"
theorem rule_f9de6045d20c_50 (f : Key → Fact) :
    evaluate check_f9de6045d20c_50 f = .opposed ↔ Opposed check_f9de6045d20c_50 f :=
  opposed_iff _ _
example : probes check_f9de6045d20c_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十六条（节选）　符合安装要求的，相关部门应当予以支持。
条件义务
-/
def check_9b47cd5a9146_16 : Clause := .duty "符合安装要求的" "相关部门" "予以支持"
theorem rule_9b47cd5a9146_16 (f : Key → Fact) :
    evaluate check_9b47cd5a9146_16 f = .opposed ↔ Opposed check_9b47cd5a9146_16 f :=
  opposed_iff _ _
example : probes check_9b47cd5a9146_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十六条（节选）　利用智能网联汽车开展测绘活动的，应当依法取得相应等级的导航电子地图制作等测绘资质或者委托具有相应测绘资质的单位实施。
条件义务
-/
def check_9b47cd5a9146_36 : Clause := .duty "利用智能网联汽车开展测绘活动的" "" "依法取得相应等级的导航电子地图制作等测绘资质或者委托具有相应测绘资质的单位实施"
theorem rule_9b47cd5a9146_36 (f : Key → Fact) :
    evaluate check_9b47cd5a9146_36 f = .opposed ↔ Opposed check_9b47cd5a9146_36 f :=
  opposed_iff _ _
example : probes check_9b47cd5a9146_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二十九条（节选）　受处分后有改正表现的，学校应当在其毕业前将处分记录从个人档案中消除。
条件义务
-/
def check_3319b6f498f7_29 : Clause := .duty "受处分后有改正表现的" "学校" "在其毕业前将处分记录从个人档案中消除"
theorem rule_3319b6f498f7_29 (f : Key → Fact) :
    evaluate check_3319b6f498f7_29 f = .opposed ↔ Opposed check_3319b6f498f7_29 f :=
  opposed_iff _ _
example : probes check_3319b6f498f7_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三十六条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
条件义务
-/
def check_3319b6f498f7_36 : Clause := .duty "对难以判明是否已成年的" "" "要求其出示身份证件"
theorem rule_3319b6f498f7_36 (f : Key → Fact) :
    evaluate check_3319b6f498f7_36 f = .opposed ↔ Opposed check_3319b6f498f7_36 f :=
  opposed_iff _ _
example : probes check_3319b6f498f7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十三条（节选）　未成年人违反治安管理法律法规被处以行政拘留或者采取强制性教育措施的，应当在专门场所执行。
条件义务
-/
def check_3319b6f498f7_43 : Clause := .duty "未成年人违反治安管理法律法规被处以行政拘留或者采取强制性教育措施的" "" "在专门场所执行"
theorem rule_3319b6f498f7_43 (f : Key → Fact) :
    evaluate check_3319b6f498f7_43 f = .opposed ↔ Opposed check_3319b6f498f7_43 f :=
  opposed_iff _ _
example : probes check_3319b6f498f7_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十四条（节选）　无法通知或者通知后不到场的，应当通知未成年人所在学校、村民委员会、居民委员会或者人民团体、法律援助机构派人到场。
条件义务
-/
def check_3319b6f498f7_44 : Clause := .duty "无法通知或者通知后不到场的" "" "通知未成年人所在学校、村民委员会、居民委员会或者人民团体、法律援助机构派人到场"
theorem rule_3319b6f498f7_44 (f : Key → Fact) :
    evaluate check_3319b6f498f7_44 f = .opposed ↔ Opposed check_3319b6f498f7_44 f :=
  opposed_iff _ _
example : probes check_3319b6f498f7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四十五条（节选）　未成年被告人没有委托辩护人的，人民法院应当为其指定辩护人。
条件义务
-/
def check_3319b6f498f7_45 : Clause := .duty "未成年被告人没有委托辩护人的" "人民法院" "为其指定辩护人"
theorem rule_3319b6f498f7_45 (f : Key → Fact) :
    evaluate check_3319b6f498f7_45 f = .opposed ↔ Opposed check_3319b6f498f7_45 f :=
  opposed_iff _ _
example : probes check_3319b6f498f7_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第十四条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_8932e57a0540_14 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_8932e57a0540_14 (f : Key → Fact) :
    evaluate check_8932e57a0540_14 f = .opposed ↔ Opposed check_8932e57a0540_14 f :=
  opposed_iff _ _
example : probes check_8932e57a0540_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二十三条（节选）　供水单位应当在村镇供水工程保护范围设立明显标志和安全防护设施，并定期巡查。
并列义务
-/
def check_c4c5ea623b58_23 : Clause := .both "供水单位" "在村镇供水工程保护范围设立明显标志和安全防护设施" "定期巡查"
theorem rule_c4c5ea623b58_23 (f : Key → Fact) :
    evaluate check_c4c5ea623b58_23 f = .opposed ↔ Opposed check_c4c5ea623b58_23 f :=
  opposed_iff _ _
example : probes check_c4c5ea623b58_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第二十五条（节选）　因其他工程建设造成村镇供水工程运行管护费用增加的，建设单位应当进行补偿。
条件义务
-/
def check_c4c5ea623b58_25 : Clause := .duty "因其他工程建设造成村镇供水工程运行管护费用增加的" "建设单位" "进行补偿"
theorem rule_c4c5ea623b58_25 (f : Key → Fact) :
    evaluate check_c4c5ea623b58_25 f = .opposed ↔ Opposed check_c4c5ea623b58_25 f :=
  opposed_iff _ _
example : probes check_c4c5ea623b58_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第三十九条（节选）　用水户逾期不交纳水费的，应当按照合同约定支付违约金。
条件义务
-/
def check_c4c5ea623b58_39 : Clause := .duty "用水户逾期不交纳水费的" "" "按照合同约定支付违约金"
theorem rule_c4c5ea623b58_39 (f : Key → Fact) :
    evaluate check_c4c5ea623b58_39 f = .opposed ↔ Opposed check_c4c5ea623b58_39 f :=
  opposed_iff _ _
example : probes check_c4c5ea623b58_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十六条（节选）　因施工质量导致竣工验收不合格的，农村建筑工匠或者施工企业应当负责整改。
条件义务
-/
def check_1130839cb8ba_26 : Clause := .duty "因施工质量导致竣工验收不合格的" "农村建筑工匠或者施工企业" "负责整改"
theorem rule_1130839cb8ba_26 (f : Key → Fact) :
    evaluate check_1130839cb8ba_26 f = .opposed ↔ Opposed check_1130839cb8ba_26 f :=
  opposed_iff _ _
example : probes check_1130839cb8ba_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第十七条（节选）　未完成档案移交的，责任人员不得擅自离岗。
条件禁止
-/
def check_c2fc4ef72123_17 : Clause := .ban "未完成档案移交的" "责任人员" "擅自离岗"
theorem rule_c2fc4ef72123_17 (f : Key → Fact) :
    evaluate check_c2fc4ef72123_17 f = .opposed ↔ Opposed check_c2fc4ef72123_17 f :=
  opposed_iff _ _
example : probes check_c2fc4ef72123_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十一条（节选）　对到期不宜开放的，应当一并说明相关理由。
条件义务
-/
def check_c2fc4ef72123_21 : Clause := .duty "对到期不宜开放的" "" "一并说明相关理由"
theorem rule_c2fc4ef72123_21 (f : Key → Fact) :
    evaluate check_c2fc4ef72123_21 f = .opposed ↔ Opposed check_c2fc4ef72123_21 f :=
  opposed_iff _ _
example : probes check_c2fc4ef72123_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第二十二条（节选）　利用档案涉及知识产权、个人信息的，应当遵守有关法律、行政法规的规定。
条件义务
-/
def check_c2fc4ef72123_22 : Clause := .duty "利用档案涉及知识产权、个人信息的" "" "遵守有关法律、行政法规的规定"
theorem rule_c2fc4ef72123_22 (f : Key → Fact) :
    evaluate check_c2fc4ef72123_22 f = .opposed ↔ Opposed check_c2fc4ef72123_22 f :=
  opposed_iff _ _
example : probes check_c2fc4ef72123_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第三十一条（节选）　属于珍贵红色档案的，档案主管部门和有关主管部门应当给予指导、提供必要的支持。
条件义务
-/
def check_c2fc4ef72123_31 : Clause := .duty "属于珍贵红色档案的" "档案主管部门和有关主管部门" "给予指导、提供必要的支持"
theorem rule_c2fc4ef72123_31 (f : Key → Fact) :
    evaluate check_c2fc4ef72123_31 f = .opposed ↔ Opposed check_c2fc4ef72123_31 f :=
  opposed_iff _ _
example : probes check_c2fc4ef72123_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第十二条（节选）　林区内的铁路、公路经营管理单位应当负责本单位所属林地的防火工作，并配合当地人民政府做好铁路、公路沿线森林火灾危险地段的防火工作。
并列义务
-/
def check_d4537728a74d_12 : Clause := .both "林区内的铁路、公路经营管理单位" "负责本单位所属林地的防火工作" "配合当地人民政府做好铁路、公路沿线森林火灾危险地段的防火工作"
theorem rule_d4537728a74d_12 (f : Key → Fact) :
    evaluate check_d4537728a74d_12 f = .opposed ↔ Opposed check_d4537728a74d_12 f :=
  opposed_iff _ _
example : probes check_d4537728a74d_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二十四条（节选）　需要砍伐林木的，应当依法报林业主管部门批准。
条件义务
-/
def check_d4537728a74d_24 : Clause := .duty "需要砍伐林木的" "" "依法报林业主管部门批准"
theorem rule_d4537728a74d_24 (f : Key → Fact) :
    evaluate check_d4537728a74d_24 f = .opposed ↔ Opposed check_d4537728a74d_24 f :=
  opposed_iff _ _
example : probes check_d4537728a74d_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第四条（节选）　市、区县（自治县）残疾人组织应当每年开展残疾人状况的统计调查和分析，并向本级人民政府报告。
并列义务
-/
def check_f2bf49c1e2d0_4 : Clause := .both "市、区县（自治县）残疾人组织" "每年开展残疾人状况的统计调查和分析" "向本级人民政府报告"
theorem rule_f2bf49c1e2d0_4 (f : Key → Fact) :
    evaluate check_f2bf49c1e2d0_4 f = .opposed ↔ Opposed check_f2bf49c1e2d0_4 f :=
  opposed_iff _ _
example : probes check_f2bf49c1e2d0_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128277c076a3a
原文节选
第六条（节选）　市、区县（自治县）人民政府应当将残疾人综合服务设施建设纳入公益性建设项目，并在立项、规划、资金和税费减免等方面给予支持。
并列义务
-/
def check_f2bf49c1e2d0_6 : Clause := .both "市、区县（自治县）人民政府" "将残疾人综合服务设施建设纳入公益性建设项目" "在立项、规划、资金和税费减免等方面给予支持"
theorem rule_f2bf49c1e2d0_6 (f : Key → Fact) :
    evaluate check_f2bf49c1e2d0_6 f = .opposed ↔ Opposed check_f2bf49c1e2d0_6 f :=
  opposed_iff _ _
example : probes check_f2bf49c1e2d0_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第九条（节选）　公民在火葬区死亡的，必须实行火葬。
条件义务
-/
def check_30103694f75a_9 : Clause := .duty "公民在火葬区死亡的" "" "实行火葬"
theorem rule_30103694f75a_9 (f : Key → Fact) :
    evaluate check_30103694f75a_9 f = .opposed ↔ Opposed check_30103694f75a_9 f :=
  opposed_iff _ _
example : probes check_30103694f75a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第二十一条（节选）　民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等条件已符合贷款审批条件的，金融机构不得违法再要求法定代表人、股东、实际控制人、董事、监事、高级管理人员等民营经济组织经营者及其近亲属提供担保。
条件禁止
-/
def check_b9136bcbbbc2_21 : Clause := .ban "民营经济组织正常生产经营活动产生的现金流量以及提供的担保物价值等条件已符合贷款审批条件的" "金融机构" "违法再要求法定代表人、股东、实际控制人、董事、监事、高级管理人员等民营经济组织经营者及其近亲属提供担保"
theorem rule_b9136bcbbbc2_21 (f : Key → Fact) :
    evaluate check_b9136bcbbbc2_21 f = .opposed ↔ Opposed check_b9136bcbbbc2_21 f :=
  opposed_iff _ _
example : probes check_b9136bcbbbc2_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十一条（节选）　市级有关部门应当按照职责分工依法编制政府性基金、政府部门涉企保证金、行政事业性收费、实行政府定价的经营服务性收费目录清单，并向社会公开。
并列义务
-/
def check_b9136bcbbbc2_51 : Clause := .both "市级有关部门" "按照职责分工依法编制政府性基金、政府部门涉企保证金、行政事业性收费、实行政府定价的经营服务性收费目录清单" "向社会公开"
theorem rule_b9136bcbbbc2_51 (f : Key → Fact) :
    evaluate check_b9136bcbbbc2_51 f = .opposed ↔ Opposed check_b9136bcbbbc2_51 f :=
  opposed_iff _ _
example : probes check_b9136bcbbbc2_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十四条（节选）　对违法行为依法需要实施行政处罚或者采取其他措施的，应当与违法行为的事实、性质、情节以及社会危害程度相当。
条件义务
-/
def check_b9136bcbbbc2_54 : Clause := .duty "对违法行为依法需要实施行政处罚或者采取其他措施的" "" "与违法行为的事实、性质、情节以及社会危害程度相当"
theorem rule_b9136bcbbbc2_54 (f : Key → Fact) :
    evaluate check_b9136bcbbbc2_54 f = .opposed ↔ Opposed check_b9136bcbbbc2_54 f :=
  opposed_iff _ _
example : probes check_b9136bcbbbc2_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第二十一条（节选）　市、区县（自治县）有关部门制定的突发事件应急预案中涉及气象灾害防御的，应当与气象灾害应急预案相互衔接。
条件义务
-/
def check_655ed2704514_21 : Clause := .duty "市、区县（自治县）有关部门制定的突发事件应急预案中涉及气象灾害防御的" "" "与气象灾害应急预案相互衔接"
theorem rule_655ed2704514_21 (f : Key → Fact) :
    evaluate check_655ed2704514_21 f = .opposed ↔ Opposed check_655ed2704514_21 f :=
  opposed_iff _ _
example : probes check_655ed2704514_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第十八条（节选）　因特殊情况确需夜航的，应当在夜航前二十四小时报海事管理机构批准。
条件义务
-/
def check_9ab1719119f5_18 : Clause := .duty "因特殊情况确需夜航的" "" "在夜航前二十四小时报海事管理机构批准"
theorem rule_9ab1719119f5_18 (f : Key → Fact) :
    evaluate check_9ab1719119f5_18 f = .opposed ↔ Opposed check_9ab1719119f5_18 f :=
  opposed_iff _ _
example : probes check_9ab1719119f5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三十条（节选）　其所有人、经营人应当立即向遇险地海事管理机构报告，并做好现场保护工作。
并列义务
-/
def check_9ab1719119f5_30 : Clause := .both "其所有人、经营人" "立即向遇险地海事管理机构报告" "做好现场保护工作"
theorem rule_9ab1719119f5_30 (f : Key → Fact) :
    evaluate check_9ab1719119f5_30 f = .opposed ↔ Opposed check_9ab1719119f5_30 f :=
  opposed_iff _ _
example : probes check_9ab1719119f5_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十九条（节选）　市水文机构为编制水文情报预报需要使用其他相关资料的，交通、气象、测绘、电力等有关部门和单位应当无偿提供。
条件义务
-/
def check_0a720ed8e961_19 : Clause := .duty "市水文机构为编制水文情报预报需要使用其他相关资料的" "交通、气象、测绘、电力等有关部门和单位" "无偿提供"
theorem rule_0a720ed8e961_19 (f : Key → Fact) :
    evaluate check_0a720ed8e961_19 f = .opposed ↔ Opposed check_0a720ed8e961_19 f :=
  opposed_iff _ _
example : probes check_0a720ed8e961_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第二十六条（节选）　国家机关决策和防震减灾、国防建设、公共安全、环境保护等公益事业需要使用水文监测资料和成果的，应当无偿提供。
条件义务
-/
def check_0a720ed8e961_26 : Clause := .duty "国家机关决策和防震减灾、国防建设、公共安全、环境保护等公益事业需要使用水文监测资料和成果的" "" "无偿提供"
theorem rule_0a720ed8e961_26 (f : Key → Fact) :
    evaluate check_0a720ed8e961_26 f = .opposed ↔ Opposed check_0a720ed8e961_26 f :=
  opposed_iff _ _
example : probes check_0a720ed8e961_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第二十九条（节选）　工业园区等区域内的项目对水生态环境存在安全隐患的，应当建立车间、工厂和园区三级环境风险防范体系。
条件义务
-/
def check_a2ce1adef102_29 : Clause := .duty "工业园区等区域内的项目对水生态环境存在安全隐患的" "" "建立车间、工厂和园区三级环境风险防范体系"
theorem rule_a2ce1adef102_29 (f : Key → Fact) :
    evaluate check_a2ce1adef102_29 f = .opposed ↔ Opposed check_a2ce1adef102_29 f :=
  opposed_iff _ _
example : probes check_a2ce1adef102_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第十三条（节选）　市、区县（自治县）水行政主管部门应当向社会公布水资源监测站点设置情况，并定期公布监测结果。
并列义务
-/
def check_53a67d8c3adb_13 : Clause := .both "市、区县（自治县）水行政主管部门" "向社会公布水资源监测站点设置情况" "定期公布监测结果"
theorem rule_53a67d8c3adb_13 (f : Key → Fact) :
    evaluate check_53a67d8c3adb_13 f = .opposed ↔ Opposed check_53a67d8c3adb_13 f :=
  opposed_iff _ _
example : probes check_53a67d8c3adb_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十六条（节选）　已建项目未配套节水设施的，应当进行节水设施的配套建设。
条件义务
-/
def check_53a67d8c3adb_36 : Clause := .duty "已建项目未配套节水设施的" "" "进行节水设施的配套建设"
theorem rule_53a67d8c3adb_36 (f : Key → Fact) :
    evaluate check_53a67d8c3adb_36 f = .opposed ↔ Opposed check_53a67d8c3adb_36 f :=
  opposed_iff _ _
example : probes check_53a67d8c3adb_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十二条（节选）　实行实名制管理的，应当按照国家和本市有关规定开展售票、查验以及信息记录等工作。
条件义务
-/
def check_fe14586dbbc0_32 : Clause := .duty "实行实名制管理的" "" "按照国家和本市有关规定开展售票、查验以及信息记录等工作"
theorem rule_fe14586dbbc0_32 (f : Key → Fact) :
    evaluate check_fe14586dbbc0_32 f = .opposed ↔ Opposed check_fe14586dbbc0_32 f :=
  opposed_iff _ _
example : probes check_fe14586dbbc0_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十三条（节选）　财产被征用或者征用后毁损、灭失的，应当给予合理补偿。
条件义务
-/
def check_fe14586dbbc0_33 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "" "给予合理补偿"
theorem rule_fe14586dbbc0_33 (f : Key → Fact) :
    evaluate check_fe14586dbbc0_33 f = .opposed ↔ Opposed check_fe14586dbbc0_33 f :=
  opposed_iff _ _
example : probes check_fe14586dbbc0_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第二十八条（节选）　河道采砂许可涉及其他部门的，应当征求有关部门的意见。
条件义务
-/
def check_d67616795869_28 : Clause := .duty "河道采砂许可涉及其他部门的" "" "征求有关部门的意见"
theorem rule_d67616795869_28 (f : Key → Fact) :
    evaluate check_d67616795869_28 f = .opposed ↔ Opposed check_d67616795869_28 f :=
  opposed_iff _ _
example : probes check_d67616795869_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第二十三条（节选）　公示牌所载信息发生变化的，应当及时更新。
条件义务
-/
def check_f39c581669da_23 : Clause := .duty "公示牌所载信息发生变化的" "" "及时更新"
theorem rule_f39c581669da_23 (f : Key → Fact) :
    evaluate check_f39c581669da_23 f = .opposed ↔ Opposed check_f39c581669da_23 f :=
  opposed_iff _ _
example : probes check_f39c581669da_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第十六条（节选）　经申请地法律援助机构认定符合法律援助条件的，应当在三日内移送事由发生地法律援助机构办理。
条件义务
-/
def check_f6e3715d753a_16 : Clause := .duty "经申请地法律援助机构认定符合法律援助条件的" "" "在三日内移送事由发生地法律援助机构办理"
theorem rule_f6e3715d753a_16 (f : Key → Fact) :
    evaluate check_f6e3715d753a_16 f = .opposed ↔ Opposed check_f6e3715d753a_16 f :=
  opposed_iff _ _
example : probes check_f6e3715d753a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十二条（节选）　新建、改建、扩建卫星导航定位基准站的，建设单位应当按照国家有关规定备案。
条件义务
-/
def check_df27ece25c7e_12 : Clause := .duty "新建、改建、扩建卫星导航定位基准站的" "建设单位" "按照国家有关规定备案"
theorem rule_df27ece25c7e_12 (f : Key → Fact) :
    evaluate check_df27ece25c7e_12 f = .opposed ↔ Opposed check_df27ece25c7e_12 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十五条（节选）　有关部门或者单位建设的信息化系统涉及地理信息的，应当使用地理信息公共服务平台等地理空间信息基础设施提供的地理信息数据。
条件义务
-/
def check_df27ece25c7e_15 : Clause := .duty "有关部门或者单位建设的信息化系统涉及地理信息的" "" "使用地理信息公共服务平台等地理空间信息基础设施提供的地理信息数据"
theorem rule_df27ece25c7e_15 (f : Key → Fact) :
    evaluate check_df27ece25c7e_15 f = .opposed ↔ Opposed check_df27ece25c7e_15 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十一条（节选）　有关管理部门、建设单位和权属单位应当在各自职责范围内开展城市管线和地下空间测绘、数据库及专业管线信息系统建设，并协助规划自然资源主管部门及时更新维护综合管理信息系统。
并列义务
-/
def check_df27ece25c7e_21 : Clause := .both "有关管理部门、建设单位和权属单位" "在各自职责范围内开展城市管线和地下空间测绘、数据库及专业管线信息系统建设" "协助规划自然资源主管部门及时更新维护综合管理信息系统"
theorem rule_df27ece25c7e_21 (f : Key → Fact) :
    evaluate check_df27ece25c7e_21 f = .opposed ↔ Opposed check_df27ece25c7e_21 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第二十九条（节选）　测绘地理信息成果符合国家和本市规定的，有关部门不得要求重复测绘。
条件禁止
-/
def check_df27ece25c7e_29 : Clause := .ban "测绘地理信息成果符合国家和本市规定的" "有关部门" "要求重复测绘"
theorem rule_df27ece25c7e_29 (f : Key → Fact) :
    evaluate check_df27ece25c7e_29 f = .opposed ↔ Opposed check_df27ece25c7e_29 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第三十条（节选）　测绘地理信息项目实行招投标或者政府采购的，应当依照有关法律法规进行。
条件义务
-/
def check_df27ece25c7e_30 : Clause := .duty "测绘地理信息项目实行招投标或者政府采购的" "" "依照有关法律法规进行"
theorem rule_df27ece25c7e_30 (f : Key → Fact) :
    evaluate check_df27ece25c7e_30 f = .opposed ↔ Opposed check_df27ece25c7e_30 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第四十二条（节选）　生产制作附有国界线或者乡镇（街道）以上行政区域界线的示意性地图图形的音像制品、标牌、广告以及玩具、纪念品、工艺品等物品的，应当使用依法公布的标准画法图。
条件义务
-/
def check_df27ece25c7e_42 : Clause := .duty "生产制作附有国界线或者乡镇（街道）以上行政区域界线的示意性地图图形的音像制品、标牌、广告以及玩具、纪念品、工艺品等物品的" "" "使用依法公布的标准画法图"
theorem rule_df27ece25c7e_42 (f : Key → Fact) :
    evaluate check_df27ece25c7e_42 f = .opposed ↔ Opposed check_df27ece25c7e_42 f :=
  opposed_iff _ _
example : probes check_df27ece25c7e_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十九条（节选）　经营者未在规定或者约定的期限内修复的，应当提供同类商品供消费者在维修期间使用。
条件义务
-/
def check_04601ef9c3f2_19 : Clause := .duty "经营者未在规定或者约定的期限内修复的" "" "提供同类商品供消费者在维修期间使用"
theorem rule_04601ef9c3f2_19 (f : Key → Fact) :
    evaluate check_04601ef9c3f2_19 f = .opposed ↔ Opposed check_04601ef9c3f2_19 f :=
  opposed_iff _ _
example : probes check_04601ef9c3f2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第三十八条（节选）　消费者根据与经营者达成的仲裁协议向仲裁机构申请仲裁的，仲裁机构应当及时作出裁决。
条件义务
-/
def check_04601ef9c3f2_38 : Clause := .duty "消费者根据与经营者达成的仲裁协议向仲裁机构申请仲裁的" "仲裁机构" "及时作出裁决"
theorem rule_04601ef9c3f2_38 (f : Key → Fact) :
    evaluate check_04601ef9c3f2_38 f = .opposed ↔ Opposed check_04601ef9c3f2_38 f :=
  opposed_iff _ _
example : probes check_04601ef9c3f2_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第二十五条（节选）　确需调整的，应当按照法定程序报批。
条件义务
-/
def check_e044c29a15fc_25 : Clause := .duty "确需调整的" "" "按照法定程序报批"
theorem rule_e044c29a15fc_25 (f : Key → Fact) :
    evaluate check_e044c29a15fc_25 f = .opposed ↔ Opposed check_e044c29a15fc_25 f :=
  opposed_iff _ _
example : probes check_e044c29a15fc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第三十二条（节选）　同一建筑物由两个以上单位管理或者使用的，应当明确各方的消防安全责任。
条件义务
-/
def check_e044c29a15fc_32 : Clause := .duty "同一建筑物由两个以上单位管理或者使用的" "" "明确各方的消防安全责任"
theorem rule_e044c29a15fc_32 (f : Key → Fact) :
    evaluate check_e044c29a15fc_32 f = .opposed ↔ Opposed check_e044c29a15fc_32 f :=
  opposed_iff _ _
example : probes check_e044c29a15fc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十七条（节选）　修建道路以及停电、停水、截断通信线路可能影响消防队灭火救援的，有关单位应当事先通知相关区县（自治县）消防救援机构。
条件义务
-/
def check_e044c29a15fc_57 : Clause := .duty "修建道路以及停电、停水、截断通信线路可能影响消防队灭火救援的" "有关单位" "事先通知相关区县（自治县）消防救援机构"
theorem rule_e044c29a15fc_57 (f : Key → Fact) :
    evaluate check_e044c29a15fc_57 f = .opposed ↔ Opposed check_e044c29a15fc_57 f :=
  opposed_iff _ _
example : probes check_e044c29a15fc_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十八条（节选）　财产被征用或者征用后毁损、灭失的，区县（自治县）人民政府应当按照有关规定给予补偿。
条件义务
-/
def check_e044c29a15fc_58 : Clause := .duty "财产被征用或者征用后毁损、灭失的" "区县（自治县）人民政府" "按照有关规定给予补偿"
theorem rule_e044c29a15fc_58 (f : Key → Fact) :
    evaluate check_e044c29a15fc_58 f = .opposed ↔ Opposed check_e044c29a15fc_58 f :=
  opposed_iff _ _
example : probes check_e044c29a15fc_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第十六条（节选）　价格认定机构确需留存认定物品的，应当征得提出机关同意并办理交接手续。
条件义务
-/
def check_8bf2674a0b5d_16 : Clause := .duty "价格认定机构确需留存认定物品的" "" "征得提出机关同意并办理交接手续"
theorem rule_8bf2674a0b5d_16 (f : Key → Fact) :
    evaluate check_8bf2674a0b5d_16 f = .opposed ↔ Opposed check_8bf2674a0b5d_16 f :=
  opposed_iff _ _
example : probes check_8bf2674a0b5d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第十一条（节选）　未获得燃气经营许可的，不得从事液化气经营活动。
条件禁止
-/
def check_cd55c1200222_11 : Clause := .ban "未获得燃气经营许可的" "" "从事液化气经营活动"
theorem rule_cd55c1200222_11 (f : Key → Fact) :
    evaluate check_cd55c1200222_11 f = .opposed ↔ Opposed check_cd55c1200222_11 f :=
  opposed_iff _ _
example : probes check_cd55c1200222_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第六条（节选）　市、区县（自治县）人民政府应当将湿地保护管理经费列入财政预算，并建立湿地生态补偿机制。
并列义务
-/
def check_9640681e89ec_6 : Clause := .both "市、区县（自治县）人民政府" "将湿地保护管理经费列入财政预算" "建立湿地生态补偿机制"
theorem rule_9640681e89ec_6 (f : Key → Fact) :
    evaluate check_9640681e89ec_6 f = .opposed ↔ Opposed check_9640681e89ec_6 f :=
  opposed_iff _ _
example : probes check_9640681e89ec_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第二十三条（节选）　湿地公园总体规划变更、调整的，应当报原批准机关审批。
条件义务
-/
def check_9640681e89ec_23 : Clause := .duty "湿地公园总体规划变更、调整的" "" "报原批准机关审批"
theorem rule_9640681e89ec_23 (f : Key → Fact) :
    evaluate check_9640681e89ec_23 f = .opposed ↔ Opposed check_9640681e89ec_23 f :=
  opposed_iff _ _
example : probes check_9640681e89ec_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第十一条（节选）　未成年人燃放烟花爆竹的，应当由监护人或者其他成年人陪同看护。
条件义务
-/
def check_2ec2ddb23cfc_11 : Clause := .duty "未成年人燃放烟花爆竹的" "" "由监护人或者其他成年人陪同看护"
theorem rule_2ec2ddb23cfc_11 (f : Key → Fact) :
    evaluate check_2ec2ddb23cfc_11 f = .opposed ↔ Opposed check_2ec2ddb23cfc_11 f :=
  opposed_iff _ _
example : probes check_2ec2ddb23cfc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第十五条（节选）　业主设立业主大会的，应当在街道办事处、乡（镇）人民政府的指导下进行。
条件义务
-/
def check_53b44a05d5c7_15 : Clause := .duty "业主设立业主大会的" "" "在街道办事处、乡（镇）人民政府的指导下进行"
theorem rule_53b44a05d5c7_15 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_15 f = .opposed ↔ Opposed check_53b44a05d5c7_15 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第二十二条（节选）　推选业主代表参加业主大会会议的，业主代表应当提前就业主大会会议拟讨论的事项征求其所代表的业主的意见。
条件义务
-/
def check_53b44a05d5c7_22 : Clause := .duty "推选业主代表参加业主大会会议的" "业主代表" "提前就业主大会会议拟讨论的事项征求其所代表的业主的意见"
theorem rule_53b44a05d5c7_22 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_22 f = .opposed ↔ Opposed check_53b44a05d5c7_22 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第三十七条（节选）　业主委员会成员出现空缺的，应当及时按照业主委员会产生办法完成增补。
条件义务
-/
def check_53b44a05d5c7_37 : Clause := .duty "业主委员会成员出现空缺的" "" "及时按照业主委员会产生办法完成增补"
theorem rule_53b44a05d5c7_37 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_37 f = .opposed ↔ Opposed check_53b44a05d5c7_37 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第四十四条（节选）　物业中有住宅项目的，建设单位应当通过公开招标的方式选聘物业服务企业。
条件义务
-/
def check_53b44a05d5c7_44 : Clause := .duty "物业中有住宅项目的" "建设单位" "通过公开招标的方式选聘物业服务企业"
theorem rule_53b44a05d5c7_44 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_44 f = .opposed ↔ Opposed check_53b44a05d5c7_44 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第六十一条（节选）　业主、业主委员会对公示内容有异议的，物业服务企业应当及时答复。
条件义务
-/
def check_53b44a05d5c7_61 : Clause := .duty "业主、业主委员会对公示内容有异议的" "物业服务企业" "及时答复"
theorem rule_53b44a05d5c7_61 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_61 f = .opposed ↔ Opposed check_53b44a05d5c7_61 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十三条（节选）　业主大会或者业主委员会自行管理共有资金的，应当每半年公布一次自行管理账目。
条件义务
-/
def check_53b44a05d5c7_83 : Clause := .duty "业主大会或者业主委员会自行管理共有资金的" "" "每半年公布一次自行管理账目"
theorem rule_53b44a05d5c7_83 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_83 f = .opposed ↔ Opposed check_53b44a05d5c7_83 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_83 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十七条（节选）　一个物业管理区域内有两个以上独立产权单位的，应当设立物业专项维修资金。
条件义务
-/
def check_53b44a05d5c7_87 : Clause := .duty "一个物业管理区域内有两个以上独立产权单位的" "" "设立物业专项维修资金"
theorem rule_53b44a05d5c7_87 (f : Key → Fact) :
    evaluate check_53b44a05d5c7_87 f = .opposed ↔ Opposed check_53b44a05d5c7_87 f :=
  opposed_iff _ _
example : probes check_53b44a05d5c7_87 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第十九条（节选）　销售、转让旧有特种设备的，应当向购买者或者受让者提供完整的安全技术档案、原使用单位的注销使用登记证书。
条件义务
-/
def check_27101f8a98b3_19 : Clause := .duty "销售、转让旧有特种设备的" "" "向购买者或者受让者提供完整的安全技术档案、原使用单位的注销使用登记证书"
theorem rule_27101f8a98b3_19 (f : Key → Fact) :
    evaluate check_27101f8a98b3_19 f = .opposed ↔ Opposed check_27101f8a98b3_19 f :=
  opposed_iff _ _
example : probes check_27101f8a98b3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十一条（节选）　特种设备安装在公众聚集场所的，使用单位应当将安全使用说明、安全注意事项和警示标志置于易于为公众注意的显著位置。
条件义务
-/
def check_27101f8a98b3_21 : Clause := .duty "特种设备安装在公众聚集场所的" "使用单位" "将安全使用说明、安全注意事项和警示标志置于易于为公众注意的显著位置"
theorem rule_27101f8a98b3_21 (f : Key → Fact) :
    evaluate check_27101f8a98b3_21 f = .opposed ↔ Opposed check_27101f8a98b3_21 f :=
  opposed_iff _ _
example : probes check_27101f8a98b3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十八条（节选）　建设单位应当按照建筑工程质量要求修建与增设电梯有关的基础、井道、连廊和围护结构等附属设施，并保证施工现场安全。
并列义务
-/
def check_27101f8a98b3_38 : Clause := .both "建设单位" "按照建筑工程质量要求修建与增设电梯有关的基础、井道、连廊和围护结构等附属设施" "保证施工现场安全"
theorem rule_27101f8a98b3_38 (f : Key → Fact) :
    evaluate check_27101f8a98b3_38 f = .opposed ↔ Opposed check_27101f8a98b3_38 f :=
  opposed_iff _ _
example : probes check_27101f8a98b3_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
