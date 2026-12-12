import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第十七条（节选）　设区的市、县（市、区）人民政府人事行政部门批准设立人才中介服务机构，以及为人才中介服务机构办理变更、停业、终止手续后，应当报上一级人民政府人事行政部门备案。
事后履责分支核对
-/
def check_e0cc60f4ad96_17 : Rule := ⟨"设区的市、县（市、区）人民政府人事行政部门批准设立人才中介服务机构，以及为人才中介服务机构办理变更、停业、终止手续后", .after, "", .duty, "报上一级人民政府人事行政部门备案"⟩
theorem rule_e0cc60f4ad96_17 (e : Evidence) :
    favorable (review check_e0cc60f4ad96_17 e) ↔ supported check_e0cc60f4ad96_17 e :=
  review_iff check_e0cc60f4ad96_17 e
example : tests check_e0cc60f4ad96_17 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第二十八条（节选）　用人单位与应聘人员经过平等协商、达成一致后，应当签订书面的聘用合同，确立聘用关系。
事后履责分支核对
-/
def check_e0cc60f4ad96_28 : Rule := ⟨"用人单位与应聘人员经过平等协商、达成一致后", .after, "", .duty, "签订书面的聘用合同，确立聘用关系"⟩
theorem rule_e0cc60f4ad96_28 (e : Evidence) :
    favorable (review check_e0cc60f4ad96_28 e) ↔ supported check_e0cc60f4ad96_28 e :=
  review_iff check_e0cc60f4ad96_28 e
example : tests check_e0cc60f4ad96_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十条（节选）　常务委员会举行会议前，常务委员会组成人员应当围绕会议拟审议的主要事项开展调查研究，广泛听取社会公众的意见，做好审议发言准备。
事前履责分支核对
-/
def check_b7c33371cae0_10 : Rule := ⟨"常务委员会举行会议前", .before, "常务委员会组成人员", .duty, "围绕会议拟审议的主要事项开展调查研究，广泛听取社会公众的意见，做好审议发言准备"⟩
theorem rule_b7c33371cae0_10 (e : Evidence) :
    favorable (review check_b7c33371cae0_10 e) ↔ supported check_b7c33371cae0_10 e :=
  review_iff check_b7c33371cae0_10 e
example : tests check_b7c33371cae0_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十八条（节选）　代表大会选举或者通过的省级国家机关组成人员，依照法定程序产生后，应当进行宪法宣誓。
事后履责分支核对
-/
def check_0e2a86c0d302_48 : Rule := ⟨"代表大会选举或者通过的省级国家机关组成人员，依照法定程序产生后", .after, "", .duty, "进行宪法宣誓"⟩
theorem rule_0e2a86c0d302_48 (e : Evidence) :
    favorable (review check_0e2a86c0d302_48 e) ↔ supported check_0e2a86c0d302_48 e :=
  review_iff check_0e2a86c0d302_48 e
example : tests check_0e2a86c0d302_48 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第十一条（节选）　建设工程项目需要接入集中供热管网的，建设单位在编制建设工程项目设计方案时，应当与供热单位共同确定接入集中供热管网的接口管井位置等有关内容。
当时履责分支核对
-/
def check_e238e6cd1021_11 : Rule := ⟨"建设工程项目需要接入集中供热管网的，建设单位在编制建设工程项目设计方案时", .atEvent, "", .duty, "与供热单位共同确定接入集中供热管网的接口管井位置等有关内容"⟩
theorem rule_e238e6cd1021_11 (e : Evidence) :
    favorable (review check_e238e6cd1021_11 e) ↔ supported check_e238e6cd1021_11 e :=
  review_iff check_e238e6cd1021_11 e
example : tests check_e238e6cd1021_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
原文节选
第十三条（节选）　因城乡建设确需拆除全民阅读服务设施，或者改变其功能、用途的，应当重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_62cb0aeb1fbb_13 : Rule := ⟨"因城乡建设确需拆除全民阅读服务设施，或者改变其功能、用途的", .caseFact, "", .duty, "重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_62cb0aeb1fbb_13 (e : Evidence) :
    favorable (review check_62cb0aeb1fbb_13 e) ↔ supported check_62cb0aeb1fbb_13 e :=
  review_iff check_62cb0aeb1fbb_13 e
example : tests check_62cb0aeb1fbb_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第十一条（节选）　公共图书馆与其他设施合建的，应当有独立分区，符合公共图书馆的使用功能和环境要求。
条件履责分支核对
-/
def check_64d1420e8d2b_11 : Rule := ⟨"公共图书馆与其他设施合建的", .caseFact, "", .duty, "有独立分区，符合公共图书馆的使用功能和环境要求"⟩
theorem rule_64d1420e8d2b_11 (e : Evidence) :
    favorable (review check_64d1420e8d2b_11 e) ↔ supported check_64d1420e8d2b_11 e :=
  review_iff check_64d1420e8d2b_11 e
example : tests check_64d1420e8d2b_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb
原文节选
第四十条（节选）　对于探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科学技术人员已经勤勉尽责仍不能完成的，经项目主管部门组织专家论证后，可以允许该项目结题。
事后授权分支核对
-/
def check_2a89dd8dc4c4_40 : Rule := ⟨"对于探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科学技术人员已经勤勉尽责仍不能完成的，经项目主管部门组织专家论证后", .after, "", .permission, "允许该项目结题"⟩
theorem rule_2a89dd8dc4c4_40 (e : Evidence) :
    favorable (review check_2a89dd8dc4c4_40 e) ↔ supported check_2a89dd8dc4c4_40 e :=
  review_iff check_2a89dd8dc4c4_40 e
example : tests check_2a89dd8dc4c4_40 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第三十六条（节选）　制定机关根据备案审查工作机构的审查意见修改或者废止规范性文件的，应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，重新报送备案。
条件履责分支核对
-/
def check_53cb005f1437_36 : Rule := ⟨"制定机关根据备案审查工作机构的审查意见修改或者废止规范性文件的", .caseFact, "", .duty, "将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，重新报送备案"⟩
theorem rule_53cb005f1437_36 (e : Evidence) :
    favorable (review check_53cb005f1437_36 e) ↔ supported check_53cb005f1437_36 e :=
  review_iff check_53cb005f1437_36 e
example : tests check_53cb005f1437_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第三十七条（节选）　经沟通，制定机关不同意修改或者废止，或者未按照处理计划和时限修改或者废止规范性文件的，备案审查工作机构应当提请主任会议研究。
条件履责分支核对
-/
def check_53cb005f1437_37 : Rule := ⟨"经沟通，制定机关不同意修改或者废止，或者未按照处理计划和时限修改或者废止规范性文件的", .caseFact, "备案审查工作机构", .duty, "提请主任会议研究"⟩
theorem rule_53cb005f1437_37 (e : Evidence) :
    favorable (review check_53cb005f1437_37 e) ↔ supported check_53cb005f1437_37 e :=
  review_iff check_53cb005f1437_37 e
example : tests check_53cb005f1437_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十三条（节选）　提供的基本情况不实的，选举委员会或者大会主席团应当向选民或者代表通报。
条件履责分支核对
-/
def check_4d4f4eb0ccae_33 : Rule := ⟨"提供的基本情况不实的", .caseFact, "选举委员会或者大会主席团", .duty, "向选民或者代表通报"⟩
theorem rule_4d4f4eb0ccae_33 (e : Evidence) :
    favorable (review check_4d4f4eb0ccae_33 e) ↔ supported check_4d4f4eb0ccae_33 e :=
  review_iff check_4d4f4eb0ccae_33 e
example : tests check_4d4f4eb0ccae_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第十五条（节选）　因旧城区改造征收房屋，过半数的被征收人认为征收补偿方案不符合国家和本条例征收补偿规定的，设区的市、县（市、区）人民政府应当组织由被征收人和公众代表参加的听证会，采纳合理意见和建议，修改和完善征收补偿方案。
条件履责分支核对
-/
def check_26b4a3b2de48_15 : Rule := ⟨"因旧城区改造征收房屋，过半数的被征收人认为征收补偿方案不符合国家和本条例征收补偿规定的", .caseFact, "设区的市、县（市、区）人民政府", .duty, "组织由被征收人和公众代表参加的听证会，采纳合理意见和建议，修改和完善征收补偿方案"⟩
theorem rule_26b4a3b2de48_15 (e : Evidence) :
    favorable (review check_26b4a3b2de48_15 e) ↔ supported check_26b4a3b2de48_15 e :=
  review_iff check_26b4a3b2de48_15 e
example : tests check_26b4a3b2de48_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十九条（节选）　被征收人对补偿决定不服的，可以依法向上一级人民政府申请行政复议，或者依法向人民法院提起行政诉讼。
条件授权分支核对
-/
def check_26b4a3b2de48_29 : Rule := ⟨"被征收人对补偿决定不服的", .caseFact, "", .permission, "依法向上一级人民政府申请行政复议，或者依法向人民法院提起行政诉讼"⟩
theorem rule_26b4a3b2de48_29 (e : Evidence) :
    favorable (review check_26b4a3b2de48_29 e) ↔ supported check_26b4a3b2de48_29 e :=
  review_iff check_26b4a3b2de48_29 e
example : tests check_26b4a3b2de48_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_5801dd930fe3_55 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_5801dd930fe3_55 (e : Evidence) :
    favorable (review check_5801dd930fe3_55 e) ↔ supported check_5801dd930fe3_55 e :=
  review_iff check_5801dd930fe3_55 e
example : tests check_5801dd930fe3_55 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58
原文节选
第二十五条（节选）　发生地质灾害险情或者灾情，不宜采取工程治理措施的，当地人民政府应当组织受地质灾害威胁的村（居）民避让搬迁。
条件履责分支核对
-/
def check_97375abc40cf_25 : Rule := ⟨"发生地质灾害险情或者灾情，不宜采取工程治理措施的", .caseFact, "当地人民政府", .duty, "组织受地质灾害威胁的村（居）民避让搬迁"⟩
theorem rule_97375abc40cf_25 (e : Evidence) :
    favorable (review check_97375abc40cf_25 e) ↔ supported check_97375abc40cf_25 e :=
  review_iff check_97375abc40cf_25 e
example : tests check_97375abc40cf_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第二条（节选）　城乡居民在缴纳基本养老保险费后，可以在其基本养老保险关系所在地，参加补充养老保险。
事后授权分支核对
-/
def check_215eb8c8f34a_2 : Rule := ⟨"城乡居民在缴纳基本养老保险费后", .after, "", .permission, "在其基本养老保险关系所在地，参加补充养老保险"⟩
theorem rule_215eb8c8f34a_2 (e : Evidence) :
    favorable (review check_215eb8c8f34a_2 e) ↔ supported check_215eb8c8f34a_2 e :=
  review_iff check_215eb8c8f34a_2 e
example : tests check_215eb8c8f34a_2 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十二条（节选）　赡养人经劝导、督促，仍然拒绝为参保人提供资助的，村民委员会、居民委员会或者赡养人所在单位可以请求人民检察院督促赡养人履行赡养义务。
条件授权分支核对
-/
def check_215eb8c8f34a_12 : Rule := ⟨"赡养人经劝导、督促，仍然拒绝为参保人提供资助的", .caseFact, "村民委员会、居民委员会或者赡养人所在单位", .permission, "请求人民检察院督促赡养人履行赡养义务"⟩
theorem rule_215eb8c8f34a_12 (e : Evidence) :
    favorable (review check_215eb8c8f34a_12 e) ↔ supported check_215eb8c8f34a_12 e :=
  review_iff check_215eb8c8f34a_12 e
example : tests check_215eb8c8f34a_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十三条（节选）　因基本建设等需要临时用水的，应当到县级以上人民政府城市供水主管部门申请临时用水计划指标，持批准文件到城市供水单位办理有关手续。
条件履责分支核对
-/
def check_30a492a1f802_23 : Rule := ⟨"因基本建设等需要临时用水的", .caseFact, "", .duty, "到县级以上人民政府城市供水主管部门申请临时用水计划指标，持批准文件到城市供水单位办理有关手续"⟩
theorem rule_30a492a1f802_23 (e : Evidence) :
    favorable (review check_30a492a1f802_23 e) ↔ supported check_30a492a1f802_23 e :=
  review_iff check_30a492a1f802_23 e
example : tests check_30a492a1f802_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第十二条（节选）　以划拨方式取得土地使用权的，转让房地产时，应当按照国务院规定，报有批准权的人民政府审批。
当时履责分支核对
-/
def check_f9c337ff9d6b_12 : Rule := ⟨"以划拨方式取得土地使用权的，转让房地产时", .atEvent, "", .duty, "按照国务院规定，报有批准权的人民政府审批"⟩
theorem rule_f9c337ff9d6b_12 (e : Evidence) :
    favorable (review check_f9c337ff9d6b_12 e) ↔ supported check_f9c337ff9d6b_12 e :=
  review_iff check_f9c337ff9d6b_12 e
example : tests check_f9c337ff9d6b_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第二十四条（节选）　以出让方式取得的土地使用权，转让房地产后，受让人改变原土地使用权出让合同约定的土地用途的，必须取得原出让方和市、县（市）人民政府城市规划行政主管部门的同意，签订土地使用权出让合同变更协议或者重新签订土地使用权出让合同，相应调整土地使用权出让金。
条件履责分支核对
-/
def check_f9c337ff9d6b_24 : Rule := ⟨"以出让方式取得的土地使用权，转让房地产后，受让人改变原土地使用权出让合同约定的土地用途的", .caseFact, "", .duty, "取得原出让方和市、县（市）人民政府城市规划行政主管部门的同意，签订土地使用权出让合同变更协议或者重新签订土地使用权出让合同，相应调整土地使用权出让金"⟩
theorem rule_f9c337ff9d6b_24 (e : Evidence) :
    favorable (review check_f9c337ff9d6b_24 e) ↔ supported check_f9c337ff9d6b_24 e :=
  review_iff check_f9c337ff9d6b_24 e
example : tests check_f9c337ff9d6b_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第二十六条（节选）　活化利用历史建筑、工业遗产的，应当在保持现有传统格局、外观风貌、典型构件的基础上，区分不同情况，依法通过加建、改建和添加设施等方式适应现代生产生活需要。
条件履责分支核对
-/
def check_4f5332f62436_26 : Rule := ⟨"活化利用历史建筑、工业遗产的", .caseFact, "", .duty, "在保持现有传统格局、外观风貌、典型构件的基础上，区分不同情况，依法通过加建、改建和添加设施等方式适应现代生产生活需要"⟩
theorem rule_4f5332f62436_26 (e : Evidence) :
    favorable (review check_4f5332f62436_26 e) ↔ supported check_4f5332f62436_26 e :=
  review_iff check_4f5332f62436_26 e
example : tests check_4f5332f62436_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第十九条（节选）　延长工作时间或在休息日、法定休假日安排工作的，工会应当监督企业依照有关法律规定，付给职工相应的报酬或安排补休。
条件履责分支核对
-/
def check_0fb94d727ff2_19 : Rule := ⟨"延长工作时间或在休息日、法定休假日安排工作的", .caseFact, "工会", .duty, "监督企业依照有关法律规定，付给职工相应的报酬或安排补休"⟩
theorem rule_0fb94d727ff2_19 (e : Evidence) :
    favorable (review check_0fb94d727ff2_19 e) ↔ supported check_0fb94d727ff2_19 e :=
  review_iff check_0fb94d727ff2_19 e
example : tests check_0fb94d727ff2_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十一条（节选）　外商投资企业因劳资纠纷发生停工、怠工等事件时，工会应当与企业或有关方面协商解决职工提出的合理要求，尽快恢复正常生产秩序。
当时履责分支核对
-/
def check_0fb94d727ff2_31 : Rule := ⟨"外商投资企业因劳资纠纷发生停工、怠工等事件时", .atEvent, "工会", .duty, "与企业或有关方面协商解决职工提出的合理要求，尽快恢复正常生产秩序"⟩
theorem rule_0fb94d727ff2_31 (e : Evidence) :
    favorable (review check_0fb94d727ff2_31 e) ↔ supported check_0fb94d727ff2_31 e :=
  review_iff check_0fb94d727ff2_31 e
example : tests check_0fb94d727ff2_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd
原文节选
第十一条（节选）　依法获取的各类数据经过处理无法识别特定个人且不能复原的，或者经过特定数据提供者明确授权的，可以交易、交换或者以其他方式开发利用。
条件授权分支核对
-/
def check_353f3def5c6e_11 : Rule := ⟨"依法获取的各类数据经过处理无法识别特定个人且不能复原的，或者经过特定数据提供者明确授权的", .caseFact, "", .permission, "交易、交换或者以其他方式开发利用"⟩
theorem rule_353f3def5c6e_11 (e : Evidence) :
    favorable (review check_353f3def5c6e_11 e) ↔ supported check_353f3def5c6e_11 e :=
  review_iff check_353f3def5c6e_11 e
example : tests check_353f3def5c6e_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第三十九条（节选）　在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达到国家和本省规定的排放标准的，应当加装或者更换符合要求的污染控制装置。
条件履责分支核对
-/
def check_224eedd27f0b_39 : Rule := ⟨"在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达到国家和本省规定的排放标准的", .caseFact, "", .duty, "加装或者更换符合要求的污染控制装置"⟩
theorem rule_224eedd27f0b_39 (e : Evidence) :
    favorable (review check_224eedd27f0b_39 e) ↔ supported check_224eedd27f0b_39 e :=
  review_iff check_224eedd27f0b_39 e
example : tests check_224eedd27f0b_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十六条（节选）　用人单位不履行女职工权益保护专项集体合同，侵害女职工合法权益的，工会可以依法要求用人单位承担责任；
条件授权分支核对
-/
def check_3dd6d638f74d_26 : Rule := ⟨"用人单位不履行女职工权益保护专项集体合同，侵害女职工合法权益的", .caseFact, "工会", .permission, "依法要求用人单位承担责任"⟩
theorem rule_3dd6d638f74d_26 (e : Evidence) :
    favorable (review check_3dd6d638f74d_26 e) ↔ supported check_3dd6d638f74d_26 e :=
  review_iff check_3dd6d638f74d_26 e
example : tests check_3dd6d638f74d_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十六条（节选）　村（居）民自建房用作生产经营场所或者人员密集场所的，在办理相关许可前，应当经具备资格的专业机构出具房屋安全鉴定报告；
事前履责分支核对
-/
def check_d5ea0dcba52e_36 : Rule := ⟨"村（居）民自建房用作生产经营场所或者人员密集场所的，在办理相关许可前", .before, "", .duty, "经具备资格的专业机构出具房屋安全鉴定报告"⟩
theorem rule_d5ea0dcba52e_36 (e : Evidence) :
    favorable (review check_d5ea0dcba52e_36 e) ↔ supported check_d5ea0dcba52e_36 e :=
  review_iff check_d5ea0dcba52e_36 e
example : tests check_d5ea0dcba52e_36 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十二条（节选）　县级以上的各级人民代表大会常务委员会，乡、镇的人民代表大会主席团，对少数民族代表在执行代表职务时，应当在语言文字、生活习惯等方面给予必要的照顾和帮助。
当时履责分支核对
-/
def check_7c3410b654ad_42 : Rule := ⟨"县级以上的各级人民代表大会常务委员会，乡、镇的人民代表大会主席团，对少数民族代表在执行代表职务时", .atEvent, "", .duty, "在语言文字、生活习惯等方面给予必要的照顾和帮助"⟩
theorem rule_7c3410b654ad_42 (e : Evidence) :
    favorable (review check_7c3410b654ad_42 e) ↔ supported check_7c3410b654ad_42 e :=
  review_iff check_7c3410b654ad_42 e
example : tests check_7c3410b654ad_42 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第二十二条（节选）　发包方将农村土地发包给本集体经济组织以外的单位或者个人承包的，应当事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并报乡镇人民政府批准。
条件履责分支核对
-/
def check_75338733373c_22 : Rule := ⟨"发包方将农村土地发包给本集体经济组织以外的单位或者个人承包的", .caseFact, "", .duty, "事先经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并报乡镇人民政府批准"⟩
theorem rule_75338733373c_22 (e : Evidence) :
    favorable (review check_75338733373c_22 e) ↔ supported check_75338733373c_22 e :=
  review_iff check_75338733373c_22 e
example : tests check_75338733373c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第二十九条（节选）　影响原使用功能或者造成损坏的，应当进行修复，恢复原使用功能后返还。
条件履责分支核对
-/
def check_c3ed34ecc74f_29 : Rule := ⟨"影响原使用功能或者造成损坏的", .caseFact, "", .duty, "进行修复，恢复原使用功能后返还"⟩
theorem rule_c3ed34ecc74f_29 (e : Evidence) :
    favorable (review check_c3ed34ecc74f_29 e) ↔ supported check_c3ed34ecc74f_29 e :=
  review_iff check_c3ed34ecc74f_29 e
example : tests check_c3ed34ecc74f_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第二十三条（节选）　机关、团体、部队、企事业单位的职工及家属、军人及随军家属，占本居民委员会居民60%以上的，可以单独成立家属委员会。
条件授权分支核对
-/
def check_01a905e14c02_23 : Rule := ⟨"机关、团体、部队、企事业单位的职工及家属、军人及随军家属，占本居民委员会居民60%以上的", .caseFact, "", .permission, "单独成立家属委员会"⟩
theorem rule_01a905e14c02_23 (e : Evidence) :
    favorable (review check_01a905e14c02_23 e) ↔ supported check_01a905e14c02_23 e :=
  review_iff check_01a905e14c02_23 e
example : tests check_01a905e14c02_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十四条（节选）　突发事件发生时，有关部门或者单位应当做好妇女和婴幼儿权益的保障工作，保障女性卫生用品以及母婴用品的需求。
当时履责分支核对
-/
def check_fac3b17b4d69_54 : Rule := ⟨"突发事件发生时", .atEvent, "有关部门或者单位", .duty, "做好妇女和婴幼儿权益的保障工作，保障女性卫生用品以及母婴用品的需求"⟩
theorem rule_fac3b17b4d69_54 (e : Evidence) :
    favorable (review check_fac3b17b4d69_54 e) ↔ supported check_fac3b17b4d69_54 e :=
  review_iff check_fac3b17b4d69_54 e
example : tests check_fac3b17b4d69_54 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第十条（节选）　基层工会具备法人条件的，应当申请办理社会团体法人资格登记，工会主席为法定代表人。
条件履责分支核对
-/
def check_d71271ee31c6_10 : Rule := ⟨"基层工会具备法人条件的", .caseFact, "", .duty, "申请办理社会团体法人资格登记，工会主席为法定代表人"⟩
theorem rule_d71271ee31c6_10 (e : Evidence) :
    favorable (review check_d71271ee31c6_10 e) ↔ supported check_d71271ee31c6_10 e :=
  review_iff check_d71271ee31c6_10 e
example : tests check_d71271ee31c6_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第九条（节选）　国家机构以外的社会组织或者个人联合举办民办学校的，应当签订联合办学协议，明确各方的出资方式、出资比例和权利、义务等内容。
条件履责分支核对
-/
def check_047247a013ef_9 : Rule := ⟨"国家机构以外的社会组织或者个人联合举办民办学校的", .caseFact, "", .duty, "签订联合办学协议，明确各方的出资方式、出资比例和权利、义务等内容"⟩
theorem rule_047247a013ef_9 (e : Evidence) :
    favorable (review check_047247a013ef_9 e) ↔ supported check_047247a013ef_9 e :=
  review_iff check_047247a013ef_9 e
example : tests check_047247a013ef_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第八条（节选）　利用全民所有的水域、低洼地、盐碱地、荒滩地发展养殖业的，应当由县级以上人民政府核发养殖使用证，确认使用权。
条件履责分支核对
-/
def check_5926530a6f55_8 : Rule := ⟨"利用全民所有的水域、低洼地、盐碱地、荒滩地发展养殖业的", .caseFact, "", .duty, "由县级以上人民政府核发养殖使用证，确认使用权"⟩
theorem rule_5926530a6f55_8 (e : Evidence) :
    favorable (review check_5926530a6f55_8 e) ↔ supported check_5926530a6f55_8 e :=
  review_iff check_5926530a6f55_8 e
example : tests check_5926530a6f55_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十九条（节选）　县级以上人民政府征兵办公室根据需要对体格检查合格的应征公民进行抽查，抽查人数一般不少于征兵人数的三分之一，抽查发现不合格人数比例较高的，应当全部进行复查。
条件履责分支核对
-/
def check_a825328a09d5_19 : Rule := ⟨"县级以上人民政府征兵办公室根据需要对体格检查合格的应征公民进行抽查，抽查人数一般不少于征兵人数的三分之一，抽查发现不合格人数比例较高的", .caseFact, "", .duty, "全部进行复查"⟩
theorem rule_a825328a09d5_19 (e : Evidence) :
    favorable (review check_a825328a09d5_19 e) ↔ supported check_a825328a09d5_19 e :=
  review_iff check_a825328a09d5_19 e
example : tests check_a825328a09d5_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第十八条（节选）　律师确因特殊原因不能按时出庭，申请变更开庭时间的，人民法院应当予以考虑。
条件履责分支核对
-/
def check_772230c88c82_18 : Rule := ⟨"律师确因特殊原因不能按时出庭，申请变更开庭时间的", .caseFact, "人民法院", .duty, "予以考虑"⟩
theorem rule_772230c88c82_18 (e : Evidence) :
    favorable (review check_772230c88c82_18 e) ↔ supported check_772230c88c82_18 e :=
  review_iff check_772230c88c82_18 e
example : tests check_772230c88c82_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十五条（节选）　律师因依法执业受到干涉、阻挠、侮辱、诽谤或者打击迫害，向有关机关反映或者提出控告的，有关机关应当依法查处并自反映或者控告之日起三个月内将查处情况书面答复本人，同时通报当地司法行政机关和律师协会。
条件履责分支核对
-/
def check_772230c88c82_25 : Rule := ⟨"律师因依法执业受到干涉、阻挠、侮辱、诽谤或者打击迫害，向有关机关反映或者提出控告的", .caseFact, "有关机关", .duty, "依法查处并自反映或者控告之日起三个月内将查处情况书面答复本人，同时通报当地司法行政机关和律师协会"⟩
theorem rule_772230c88c82_25 (e : Evidence) :
    favorable (review check_772230c88c82_25 e) ↔ supported check_772230c88c82_25 e :=
  review_iff check_772230c88c82_25 e
example : tests check_772230c88c82_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第十条（节选）　政务服务实施机构因履行法定职责，需要采集法律、行政法规未作规定的数据的，应当取得被采集对象的同意；
条件履责分支核对
-/
def check_85f02f3fc469_10 : Rule := ⟨"政务服务实施机构因履行法定职责，需要采集法律、行政法规未作规定的数据的", .caseFact, "", .duty, "取得被采集对象的同意"⟩
theorem rule_85f02f3fc469_10 (e : Evidence) :
    favorable (review check_85f02f3fc469_10 e) ↔ supported check_85f02f3fc469_10 e :=
  review_iff check_85f02f3fc469_10 e
example : tests check_85f02f3fc469_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第二十条（节选）　无线电台（站）中止或者终止使用的，应当办理中止使用或者注销手续，并说明封存或者拆除无线电台（站）和天线等附属设备情况。
条件履责分支核对
-/
def check_86d81edf253f_20 : Rule := ⟨"无线电台（站）中止或者终止使用的", .caseFact, "", .duty, "办理中止使用或者注销手续，并说明封存或者拆除无线电台（站）和天线等附属设备情况"⟩
theorem rule_86d81edf253f_20 (e : Evidence) :
    favorable (review check_86d81edf253f_20 e) ↔ supported check_86d81edf253f_20 e :=
  review_iff check_86d81edf253f_20 e
example : tests check_86d81edf253f_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第八条（节选）　对暂不具备制定地方标准条件，又需要统一技术要求的，可以参照地方标准制定程序，制定地方标准化指导性技术文件。
条件授权分支核对
-/
def check_53ed42c2849c_8 : Rule := ⟨"对暂不具备制定地方标准条件，又需要统一技术要求的", .caseFact, "", .permission, "参照地方标准制定程序，制定地方标准化指导性技术文件"⟩
theorem rule_53ed42c2849c_8 (e : Evidence) :
    favorable (review check_53ed42c2849c_8 e) ↔ supported check_53ed42c2849c_8 e :=
  review_iff check_53ed42c2849c_8 e
example : tests check_53ed42c2849c_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十一条（节选）　本省制定的地方标准、团体标准、企业标准，经申请和具有相关资质的第三方机构评价，符合国内领先、国际先进要求的，可以在产品上使用山西标准标识。
条件授权分支核对
-/
def check_53ed42c2849c_31 : Rule := ⟨"本省制定的地方标准、团体标准、企业标准，经申请和具有相关资质的第三方机构评价，符合国内领先、国际先进要求的", .caseFact, "", .permission, "在产品上使用山西标准标识"⟩
theorem rule_53ed42c2849c_31 (e : Evidence) :
    favorable (review check_53ed42c2849c_31 e) ↔ supported check_53ed42c2849c_31 e :=
  review_iff check_53ed42c2849c_31 e
example : tests check_53ed42c2849c_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第三十七条（节选）　县级以上人民政府标准化行政主管部门及有关行政主管部门，发现有关社会团体、企业未按照有关规定开展标准化工作的，应当通过发送警示函、约谈等方式，督促其整改。
条件履责分支核对
-/
def check_53ed42c2849c_37 : Rule := ⟨"县级以上人民政府标准化行政主管部门及有关行政主管部门，发现有关社会团体、企业未按照有关规定开展标准化工作的", .caseFact, "", .duty, "通过发送警示函、约谈等方式，督促其整改"⟩
theorem rule_53ed42c2849c_37 (e : Evidence) :
    favorable (review check_53ed42c2849c_37 e) ↔ supported check_53ed42c2849c_37 e :=
  review_iff check_53ed42c2849c_37 e
example : tests check_53ed42c2849c_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第二十四条（节选）　未达到规定比例，残疾人联合会推荐适合就业的残疾人的，用人单位应当优先接收。
条件履责分支核对
-/
def check_1f7b732711b3_24 : Rule := ⟨"未达到规定比例，残疾人联合会推荐适合就业的残疾人的", .caseFact, "用人单位", .duty, "优先接收"⟩
theorem rule_1f7b732711b3_24 (e : Evidence) :
    favorable (review check_1f7b732711b3_24 e) ↔ supported check_1f7b732711b3_24 e :=
  review_iff check_1f7b732711b3_24 e
example : tests check_1f7b732711b3_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十七条（节选）　经营者提供商品以量值作为结算依据的，应当标明法定计量单位，配备和使用计量标准器具；
条件履责分支核对
-/
def check_1e40c6ff9d63_17 : Rule := ⟨"经营者提供商品以量值作为结算依据的", .caseFact, "", .duty, "标明法定计量单位，配备和使用计量标准器具"⟩
theorem rule_1e40c6ff9d63_17 (e : Evidence) :
    favorable (review check_1e40c6ff9d63_17 e) ↔ supported check_1e40c6ff9d63_17 e :=
  review_iff check_1e40c6ff9d63_17 e
example : tests check_1e40c6ff9d63_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第九条（节选）　对涉及国家安全事项建设项目，发展改革、自然资源、住房和城乡建设、市场监督管理、行政审批服务管理等部门受理建设项目申请时，发现申请人未向国家安全机关申请涉及国家安全事项建设项目许可的，应当告知申请人依法申请，并将情况及时通报国家安全机关。
条件履责分支核对
-/
def check_7d93b769f2d4_9 : Rule := ⟨"对涉及国家安全事项建设项目，发展改革、自然资源、住房和城乡建设、市场监督管理、行政审批服务管理等部门受理建设项目申请时，发现申请人未向国家安全机关申请涉及国家安全事项建设项目许可的", .caseFact, "", .duty, "告知申请人依法申请，并将情况及时通报国家安全机关"⟩
theorem rule_7d93b769f2d4_9 (e : Evidence) :
    favorable (review check_7d93b769f2d4_9 e) ↔ supported check_7d93b769f2d4_9 e :=
  review_iff check_7d93b769f2d4_9 e
example : tests check_7d93b769f2d4_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第二十二条（节选）　涉及国家安全事项建设项目投入使用后，项目使用人应当与作出许可决定的国家安全机关签订维护国家安全责任书，明确维护国家安全的义务和日常管理职责，协助、配合国家安全机关开展工作。
事后履责分支核对
-/
def check_7d93b769f2d4_22 : Rule := ⟨"涉及国家安全事项建设项目投入使用后", .after, "项目使用人", .duty, "与作出许可决定的国家安全机关签订维护国家安全责任书，明确维护国家安全的义务和日常管理职责，协助、配合国家安全机关开展工作"⟩
theorem rule_7d93b769f2d4_22 (e : Evidence) :
    favorable (review check_7d93b769f2d4_22 e) ↔ supported check_7d93b769f2d4_22 e :=
  review_iff check_7d93b769f2d4_22 e
example : tests check_7d93b769f2d4_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第九条（节选）　具有清真饮食习惯的少数民族人数较多的机关、团体、企业和学校、医院等事业单位，设有食堂的，应当设清真灶。
条件履责分支核对
-/
def check_81b35950058a_9 : Rule := ⟨"具有清真饮食习惯的少数民族人数较多的机关、团体、企业和学校、医院等事业单位，设有食堂的", .caseFact, "", .duty, "设清真灶"⟩
theorem rule_81b35950058a_9 (e : Evidence) :
    favorable (review check_81b35950058a_9 e) ↔ supported check_81b35950058a_9 e :=
  review_iff check_81b35950058a_9 e
example : tests check_81b35950058a_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十八条（节选）　生产清真食品的企业和个体工商户，在屠宰用于加工、制作清真食品的禽畜时，应当按照具有清真饮食习惯的少数民族的传统习俗进行。
当时履责分支核对
-/
def check_81b35950058a_18 : Rule := ⟨"生产清真食品的企业和个体工商户，在屠宰用于加工、制作清真食品的禽畜时", .atEvent, "", .duty, "按照具有清真饮食习惯的少数民族的传统习俗进行"⟩
theorem rule_81b35950058a_18 (e : Evidence) :
    favorable (review check_81b35950058a_18 e) ↔ supported check_81b35950058a_18 e :=
  review_iff check_81b35950058a_18 e
example : tests check_81b35950058a_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第十一条（节选）　对城镇燃气发展专项规划范围内的燃气设施建设工程项目，有关部门在立项审批、核发选址意见书、核发建设用地规划许可证或者乡村建设规划许可证时，应当就燃气设施建设是否符合城镇燃气发展专项规划征求燃气管理部门的意见。
当时履责分支核对
-/
def check_4af4c06e380b_11 : Rule := ⟨"对城镇燃气发展专项规划范围内的燃气设施建设工程项目，有关部门在立项审批、核发选址意见书、核发建设用地规划许可证或者乡村建设规划许可证时", .atEvent, "", .duty, "就燃气设施建设是否符合城镇燃气发展专项规划征求燃气管理部门的意见"⟩
theorem rule_4af4c06e380b_11 (e : Evidence) :
    favorable (review check_4af4c06e380b_11 e) ↔ supported check_4af4c06e380b_11 e :=
  review_iff check_4af4c06e380b_11 e
example : tests check_4af4c06e380b_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第十七条（节选）　建设项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，或者未经原审批部门重新审核同意的，建设单位不得开工建设。
条件禁令分支核对
-/
def check_56943767deaf_17 : Rule := ⟨"建设项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，或者未经原审批部门重新审核同意的", .caseFact, "建设单位", .ban, "开工建设"⟩
theorem rule_56943767deaf_17 (e : Evidence) :
    favorable (review check_56943767deaf_17 e) ↔ supported check_56943767deaf_17 e :=
  review_iff check_56943767deaf_17 e
example : tests check_56943767deaf_17 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第五十二条（节选）　建筑物、构筑物外表面采用玻璃幕墙等反光建筑材料的，应当符合国家有关规定和标准合理设计和选材，控制高反光率材料的使用，防止、减轻光污染。
条件履责分支核对
-/
def check_56943767deaf_52 : Rule := ⟨"建筑物、构筑物外表面采用玻璃幕墙等反光建筑材料的", .caseFact, "", .duty, "符合国家有关规定和标准合理设计和选材，控制高反光率材料的使用，防止、减轻光污染"⟩
theorem rule_56943767deaf_52 (e : Evidence) :
    favorable (review check_56943767deaf_52 e) ↔ supported check_56943767deaf_52 e :=
  review_iff check_56943767deaf_52 e
example : tests check_56943767deaf_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2
原文节选
第三十六条（节选）　利用算法对电动自行车即时配送进行调度的，应当充分考虑电动自行车行驶限速要求、路况、天气等因素，建立完善订单分配、时间预估、路线规划等算法规则；
条件履责分支核对
-/
def check_dadaa28b07cc_36 : Rule := ⟨"利用算法对电动自行车即时配送进行调度的", .caseFact, "", .duty, "充分考虑电动自行车行驶限速要求、路况、天气等因素，建立完善订单分配、时间预估、路线规划等算法规则"⟩
theorem rule_dadaa28b07cc_36 (e : Evidence) :
    favorable (review check_dadaa28b07cc_36 e) ↔ supported check_dadaa28b07cc_36 e :=
  review_iff check_dadaa28b07cc_36 e
example : tests check_dadaa28b07cc_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第三十一条（节选）　法人和非法人组织被列入严重失信主体的，应当依法对其法定代表人、实际控制人、主要负责人或者其他直接责任人员采取惩戒措施，并将相关失信行为纳入信用信息管理。
条件履责分支核对
-/
def check_6a9c7b1d79ed_31 : Rule := ⟨"法人和非法人组织被列入严重失信主体的", .caseFact, "", .duty, "依法对其法定代表人、实际控制人、主要负责人或者其他直接责任人员采取惩戒措施，并将相关失信行为纳入信用信息管理"⟩
theorem rule_6a9c7b1d79ed_31 (e : Evidence) :
    favorable (review check_6a9c7b1d79ed_31 e) ↔ supported check_6a9c7b1d79ed_31 e :=
  review_iff check_6a9c7b1d79ed_31 e
example : tests check_6a9c7b1d79ed_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第八条（节选）　在全省治理公共场所随地吐痰宣传周期间，各级爱国卫生运动委员会应当组织有关部门和单位，开展形式多样的宣传活动。
期间履责分支核对
-/
def check_9e62fb888857_8 : Rule := ⟨"在全省治理公共场所随地吐痰宣传周期间", .during, "各级爱国卫生运动委员会", .duty, "组织有关部门和单位，开展形式多样的宣传活动"⟩
theorem rule_9e62fb888857_8 (e : Evidence) :
    favorable (review check_9e62fb888857_8 e) ↔ supported check_9e62fb888857_8 e :=
  review_iff check_9e62fb888857_8 e
example : tests check_9e62fb888857_8 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第十九条（节选）　职工依法向有关部门提出控告的，工会应当提出意见给予支持并帮助。
条件履责分支核对
-/
def check_8ebf19f43179_19 : Rule := ⟨"职工依法向有关部门提出控告的", .caseFact, "工会", .duty, "提出意见给予支持并帮助"⟩
theorem rule_8ebf19f43179_19 (e : Evidence) :
    favorable (review check_8ebf19f43179_19 e) ↔ supported check_8ebf19f43179_19 e :=
  review_iff check_8ebf19f43179_19 e
example : tests check_8ebf19f43179_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十五条（节选）　私营企业工会开展活动，一般不占用工作时间，如确需占用工作时间的，应当事先征得企业同意。
条件履责分支核对
-/
def check_8ebf19f43179_25 : Rule := ⟨"私营企业工会开展活动，一般不占用工作时间，如确需占用工作时间的", .caseFact, "", .duty, "事先征得企业同意"⟩
theorem rule_8ebf19f43179_25 (e : Evidence) :
    favorable (review check_8ebf19f43179_25 e) ↔ supported check_8ebf19f43179_25 e :=
  review_iff check_8ebf19f43179_25 e
example : tests check_8ebf19f43179_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十四条（节选）　红色文化遗址已经完全损毁或者消失的，应当由县（市、区）人民政府设置纪念标志，建立档案；
条件履责分支核对
-/
def check_22c37e5f6dd7_14 : Rule := ⟨"红色文化遗址已经完全损毁或者消失的", .caseFact, "", .duty, "由县（市、区）人民政府设置纪念标志，建立档案"⟩
theorem rule_22c37e5f6dd7_14 (e : Evidence) :
    favorable (review check_22c37e5f6dd7_14 e) ↔ supported check_22c37e5f6dd7_14 e :=
  review_iff check_22c37e5f6dd7_14 e
example : tests check_22c37e5f6dd7_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第三十一条（节选）　利用红色文化遗址发展旅游的，其保护责任人应当聘请具有相应资质的机构编制红色文化遗址利用方案，并经核定公布该红色文化遗址的人民政府文物或者退役军人事务行政主管部门批准。
条件履责分支核对
-/
def check_22c37e5f6dd7_31 : Rule := ⟨"利用红色文化遗址发展旅游的", .caseFact, "其保护责任人", .duty, "聘请具有相应资质的机构编制红色文化遗址利用方案，并经核定公布该红色文化遗址的人民政府文物或者退役军人事务行政主管部门批准"⟩
theorem rule_22c37e5f6dd7_31 (e : Evidence) :
    favorable (review check_22c37e5f6dd7_31 e) ↔ supported check_22c37e5f6dd7_31 e :=
  review_iff check_22c37e5f6dd7_31 e
example : tests check_22c37e5f6dd7_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十条（节选）　获得见义勇为英雄、见义勇为模范称号的人员，在入学、就业时，学校、用人单位应当在同等条件下优先录取、录用。
当时履责分支核对
-/
def check_bc1593e02c5e_20 : Rule := ⟨"获得见义勇为英雄、见义勇为模范称号的人员，在入学、就业时", .atEvent, "学校、用人单位", .duty, "在同等条件下优先录取、录用"⟩
theorem rule_bc1593e02c5e_20 (e : Evidence) :
    favorable (review check_bc1593e02c5e_20 e) ↔ supported check_bc1593e02c5e_20 e :=
  review_iff check_bc1593e02c5e_20 e
example : tests check_bc1593e02c5e_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十一条（节选）　因见义勇为引起诉讼或者其他纠纷，本人或者其亲属请求法律援助的，法律援助机构应当提供法律援助。
条件履责分支核对
-/
def check_bc1593e02c5e_21 : Rule := ⟨"因见义勇为引起诉讼或者其他纠纷，本人或者其亲属请求法律援助的", .caseFact, "法律援助机构", .duty, "提供法律援助"⟩
theorem rule_bc1593e02c5e_21 (e : Evidence) :
    favorable (review check_bc1593e02c5e_21 e) ↔ supported check_bc1593e02c5e_21 e :=
  review_iff check_bc1593e02c5e_21 e
example : tests check_bc1593e02c5e_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第七条（节选）　省、设区的市人民代表大会有关专门委员会、县（市、区）人民代表大会常务委员会进行初步审查或者县级以上人民代表大会常务委员会有关工作机构研究提出意见时，应当邀请本级人大代表参加，并根据需要听取专家学者、利益相关方代表等的意见和建议。
当时履责分支核对
-/
def check_b4b156ea0d40_7 : Rule := ⟨"省、设区的市人民代表大会有关专门委员会、县（市、区）人民代表大会常务委员会进行初步审查或者县级以上人民代表大会常务委员会有关工作机构研究提出意见时", .atEvent, "", .duty, "邀请本级人大代表参加，并根据需要听取专家学者、利益相关方代表等的意见和建议"⟩
theorem rule_b4b156ea0d40_7 (e : Evidence) :
    favorable (review check_b4b156ea0d40_7 e) ↔ supported check_b4b156ea0d40_7 e :=
  review_iff check_b4b156ea0d40_7 e
example : tests check_b4b156ea0d40_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第二十条（节选）　在全省厉行勤俭节约、反对餐饮浪费宣传月期间，各级精神文明建设指导机构应当会同有关部门和单位，组织开展形式多样的宣传教育活动。
期间履责分支核对
-/
def check_d1ab33cc2c2b_20 : Rule := ⟨"在全省厉行勤俭节约、反对餐饮浪费宣传月期间", .during, "各级精神文明建设指导机构", .duty, "会同有关部门和单位，组织开展形式多样的宣传教育活动"⟩
theorem rule_d1ab33cc2c2b_20 (e : Evidence) :
    favorable (review check_d1ab33cc2c2b_20 e) ↔ supported check_d1ab33cc2c2b_20 e :=
  review_iff check_d1ab33cc2c2b_20 e
example : tests check_d1ab33cc2c2b_20 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十一条（节选）　申请设立风景名胜区的，应当根据风景名胜资源的分布状况、特点和价值，在风景名胜区规划纲要中初步划定核心景区、景区及其外围保护地带。
条件履责分支核对
-/
def check_3b799e172a21_11 : Rule := ⟨"申请设立风景名胜区的", .caseFact, "", .duty, "根据风景名胜资源的分布状况、特点和价值，在风景名胜区规划纲要中初步划定核心景区、景区及其外围保护地带"⟩
theorem rule_3b799e172a21_11 (e : Evidence) :
    favorable (review check_3b799e172a21_11 e) ↔ supported check_3b799e172a21_11 e :=
  review_iff check_3b799e172a21_11 e
example : tests check_3b799e172a21_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第十八条（节选）　风景名胜区规划报批前，编制单位应当通过召开座谈会、论证会、听证会，以及在报刊、网络等媒体上进行公示等方式，广泛征求有关部门、公众和专家的意见。
事前履责分支核对
-/
def check_3b799e172a21_18 : Rule := ⟨"风景名胜区规划报批前", .before, "编制单位", .duty, "通过召开座谈会、论证会、听证会，以及在报刊、网络等媒体上进行公示等方式，广泛征求有关部门、公众和专家的意见"⟩
theorem rule_3b799e172a21_18 (e : Evidence) :
    favorable (review check_3b799e172a21_18 e) ↔ supported check_3b799e172a21_18 e :=
  review_iff check_3b799e172a21_18 e
example : tests check_3b799e172a21_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
