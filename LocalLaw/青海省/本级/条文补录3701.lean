import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第七条（节选）　省人大常委会组成人员进行专题调查或视察时，应当就地邀请省人大代表参加座谈和个别走访，听取代表的意见。
当时履责分支核对
-/
def check_aab7dead4818_7 : Rule := ⟨"省人大常委会组成人员进行专题调查或视察时", .atEvent, "", .duty, "就地邀请省人大代表参加座谈和个别走访，听取代表的意见"⟩
theorem rule_aab7dead4818_7 (e : Evidence) :
    favorable (review check_aab7dead4818_7 e) ↔ supported check_aab7dead4818_7 e :=
  review_iff check_aab7dead4818_7 e
example : tests check_aab7dead4818_7 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见较多或者有重大意见分歧的，可以经两次常务委员会会议审议后交付下次常务委员会会议表决；
条件授权分支核对
-/
def check_e847b4816944_32 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见较多或者有重大意见分歧的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付下次常务委员会会议表决"⟩
theorem rule_e847b4816944_32 (e : Evidence) :
    favorable (review check_e847b4816944_32 e) ↔ supported check_e847b4816944_32 e :=
  review_iff check_e847b4816944_32 e
example : tests check_e847b4816944_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第四十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e847b4816944_40 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e847b4816944_40 (e : Evidence) :
    favorable (review check_e847b4816944_40 e) ↔ supported check_e847b4816944_40 e :=
  review_iff check_e847b4816944_40 e
example : tests check_e847b4816944_40 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十九条（节选）　交付常务委员会会议表决的议案，有修正案的，应当先表决修正案。
条件履责分支核对
-/
def check_e2000a668a9f_49 : Rule := ⟨"交付常务委员会会议表决的议案，有修正案的", .caseFact, "", .duty, "先表决修正案"⟩
theorem rule_e2000a668a9f_49 (e : Evidence) :
    favorable (review check_e2000a668a9f_49 e) ↔ supported check_e2000a668a9f_49 e :=
  review_iff check_e2000a668a9f_49 e
example : tests check_e2000a668a9f_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十九条（节选）　对人民调解委员会主持达成的调解协议予以检查，发现违背法律、法规、规章和政策的，应当予以纠正。
条件履责分支核对
-/
def check_b40bb51e2733_39 : Rule := ⟨"对人民调解委员会主持达成的调解协议予以检查，发现违背法律、法规、规章和政策的", .caseFact, "", .duty, "予以纠正"⟩
theorem rule_b40bb51e2733_39 (e : Evidence) :
    favorable (review check_b40bb51e2733_39 e) ↔ supported check_b40bb51e2733_39 e :=
  review_iff check_b40bb51e2733_39 e
example : tests check_b40bb51e2733_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二十三条（节选）　企业方确因生产经营状况发生重大变化，导致企业利润降低或者亏损时，可以向职工方提出不增加工资或者降低工资的协商意见。
当时授权分支核对
-/
def check_2e4dd505878b_23 : Rule := ⟨"企业方确因生产经营状况发生重大变化，导致企业利润降低或者亏损时", .atEvent, "", .permission, "向职工方提出不增加工资或者降低工资的协商意见"⟩
theorem rule_2e4dd505878b_23 (e : Evidence) :
    favorable (review check_2e4dd505878b_23 e) ↔ supported check_2e4dd505878b_23 e :=
  review_iff check_2e4dd505878b_23 e
example : tests check_2e4dd505878b_23 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第二十五条（节选）　既有居民住宅区体育设施未达到建设标准的，县级以上人民政府应当结合老旧小区改造，统筹配建体育设施。
条件履责分支核对
-/
def check_525242599ec7_25 : Rule := ⟨"既有居民住宅区体育设施未达到建设标准的", .caseFact, "县级以上人民政府", .duty, "结合老旧小区改造，统筹配建体育设施"⟩
theorem rule_525242599ec7_25 (e : Evidence) :
    favorable (review check_525242599ec7_25 e) ↔ supported check_525242599ec7_25 e :=
  review_iff check_525242599ec7_25 e
example : tests check_525242599ec7_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十五条（节选）　县级以上人民政府住房城乡建设、自然资源等主管部门在审批临近公路的建设项目、建设用地时，应当依照本条例规定，注明建筑物、构筑物与公路的控制距离，并书面告知交通运输主管部门。
当时履责分支核对
-/
def check_15f3f914075c_25 : Rule := ⟨"县级以上人民政府住房城乡建设、自然资源等主管部门在审批临近公路的建设项目、建设用地时", .atEvent, "", .duty, "依照本条例规定，注明建筑物、构筑物与公路的控制距离，并书面告知交通运输主管部门"⟩
theorem rule_15f3f914075c_25 (e : Evidence) :
    favorable (review check_15f3f914075c_25 e) ↔ supported check_15f3f914075c_25 e :=
  review_iff check_15f3f914075c_25 e
example : tests check_15f3f914075c_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第十二条（节选）　人力资源社会保障部门发现用人单位有违反劳动保障法律、法规和规章行为，需要进行调查处理的，应当及时立案。
条件履责分支核对
-/
def check_8f6298c8bfef_12 : Rule := ⟨"人力资源社会保障部门发现用人单位有违反劳动保障法律、法规和规章行为，需要进行调查处理的", .caseFact, "", .duty, "及时立案"⟩
theorem rule_8f6298c8bfef_12 (e : Evidence) :
    favorable (review check_8f6298c8bfef_12 e) ↔ supported check_8f6298c8bfef_12 e :=
  review_iff check_8f6298c8bfef_12 e
example : tests check_8f6298c8bfef_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十二条（节选）　有关部门、单位不履行反家庭暴力工作职责，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件授权分支核对
-/
def check_a22419e101fd_32 : Rule := ⟨"有关部门、单位不履行反家庭暴力工作职责，致使社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "依法提起公益诉讼"⟩
theorem rule_a22419e101fd_32 (e : Evidence) :
    favorable (review check_a22419e101fd_32 e) ↔ supported check_a22419e101fd_32 e :=
  review_iff check_a22419e101fd_32 e
example : tests check_a22419e101fd_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第三十四条（节选）　被申请人违反人身安全保护令，被人民法院列入失信被执行人名单的，有关部门或者机构应当依法将其失信信息纳入信用信息共享平台，实施失信惩戒。
条件履责分支核对
-/
def check_a22419e101fd_34 : Rule := ⟨"被申请人违反人身安全保护令，被人民法院列入失信被执行人名单的", .caseFact, "有关部门或者机构", .duty, "依法将其失信信息纳入信用信息共享平台，实施失信惩戒"⟩
theorem rule_a22419e101fd_34 (e : Evidence) :
    favorable (review check_a22419e101fd_34 e) ↔ supported check_a22419e101fd_34 e :=
  review_iff check_a22419e101fd_34 e
example : tests check_a22419e101fd_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第三十一条（节选）　备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_b29b9a103b77_31 : Rule := ⟨"备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_b29b9a103b77_31 (e : Evidence) :
    favorable (review check_b29b9a103b77_31 e) ↔ supported check_b29b9a103b77_31 e :=
  review_iff check_b29b9a103b77_31 e
example : tests check_b29b9a103b77_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第十六条（节选）　因旧城区改建需要征收房屋，超过半数的被征收人认为征收补偿方案不符合国家相关规定的，市、县级人民政府应当组织由被征收人和公众代表参加的听证会，并根据听证会情况修改征收补偿方案。
条件履责分支核对
-/
def check_4379b9a28128_16 : Rule := ⟨"因旧城区改建需要征收房屋，超过半数的被征收人认为征收补偿方案不符合国家相关规定的", .caseFact, "市、县级人民政府", .duty, "组织由被征收人和公众代表参加的听证会，并根据听证会情况修改征收补偿方案"⟩
theorem rule_4379b9a28128_16 (e : Evidence) :
    favorable (review check_4379b9a28128_16 e) ↔ supported check_4379b9a28128_16 e :=
  review_iff check_4379b9a28128_16 e
example : tests check_4379b9a28128_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第十七条（节选）　市、县级人民政府作出房屋征收决定前，应当按照有关规定就房屋征收的合法性、合理性、可行性、可控性等方面进行社会稳定风险评估，形成评估报告，并根据评估报告制定相应的风险防范措施和处置预案。
事前履责分支核对
-/
def check_4379b9a28128_17 : Rule := ⟨"市、县级人民政府作出房屋征收决定前", .before, "", .duty, "按照有关规定就房屋征收的合法性、合理性、可行性、可控性等方面进行社会稳定风险评估，形成评估报告，并根据评估报告制定相应的风险防范措施和处置预案"⟩
theorem rule_4379b9a28128_17 (e : Evidence) :
    favorable (review check_4379b9a28128_17 e) ↔ supported check_4379b9a28128_17 e :=
  review_iff check_4379b9a28128_17 e
example : tests check_4379b9a28128_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第三十二条（节选）　以房屋设定抵押权的，房地产权利人应当持房屋权属证书、合同及相关的证明文件，向房产、土地行政主管部门办理登记手续。
条件履责分支核对
-/
def check_fbe7b8f32a14_32 : Rule := ⟨"以房屋设定抵押权的", .caseFact, "房地产权利人", .duty, "持房屋权属证书、合同及相关的证明文件，向房产、土地行政主管部门办理登记手续"⟩
theorem rule_fbe7b8f32a14_32 (e : Evidence) :
    favorable (review check_fbe7b8f32a14_32 e) ↔ supported check_fbe7b8f32a14_32 e :=
  review_iff check_fbe7b8f32a14_32 e
example : tests check_fbe7b8f32a14_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第三十六条（节选）　经省人民政府确定，县级以上地方人民政府由一个部门负责房地产管理工作的，可以统一管理房地产权属登记。
条件授权分支核对
-/
def check_fbe7b8f32a14_36 : Rule := ⟨"经省人民政府确定，县级以上地方人民政府由一个部门负责房地产管理工作的", .caseFact, "", .permission, "统一管理房地产权属登记"⟩
theorem rule_fbe7b8f32a14_36 (e : Evidence) :
    favorable (review check_fbe7b8f32a14_36 e) ↔ supported check_fbe7b8f32a14_36 e :=
  review_iff check_fbe7b8f32a14_36 e
example : tests check_fbe7b8f32a14_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十三条（节选）　经常务委员会会议表决，决算草案未获批准的，主任会议应当提出对决算问题的决议案，提请常务委员会会议审议决定。
条件履责分支核对
-/
def check_29cdf146ee94_23 : Rule := ⟨"经常务委员会会议表决，决算草案未获批准的", .caseFact, "主任会议", .duty, "提出对决算问题的决议案，提请常务委员会会议审议决定"⟩
theorem rule_29cdf146ee94_23 (e : Evidence) :
    favorable (review check_29cdf146ee94_23 e) ↔ supported check_29cdf146ee94_23 e :=
  review_iff check_29cdf146ee94_23 e
example : tests check_29cdf146ee94_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十七条（节选）　常务委员会会议审议议案和有关报告时，本级人民政府或者有关部门、人民法院或者人民检察院应当派有关负责人到会听取意见，回答询问。
当时履责分支核对
-/
def check_29cdf146ee94_37 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、人民法院或者人民检察院", .duty, "派有关负责人到会听取意见，回答询问"⟩
theorem rule_29cdf146ee94_37 (e : Evidence) :
    favorable (review check_29cdf146ee94_37 e) ↔ supported check_29cdf146ee94_37 e :=
  review_iff check_29cdf146ee94_37 e
example : tests check_29cdf146ee94_37 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十九条（节选）　情节严重的，可以责成有关机关作出书面检查，或者提请常务委员会依照其他法定监督方式实施监督。
条件授权分支核对
-/
def check_29cdf146ee94_59 : Rule := ⟨"情节严重的", .caseFact, "", .permission, "责成有关机关作出书面检查，或者提请常务委员会依照其他法定监督方式实施监督"⟩
theorem rule_29cdf146ee94_59 (e : Evidence) :
    favorable (review check_29cdf146ee94_59 e) ↔ supported check_29cdf146ee94_59 e :=
  review_iff check_29cdf146ee94_59 e
example : tests check_29cdf146ee94_59 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第六十六条（节选）　城乡规划主管部门作出停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地的城市、县人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
条件授权分支核对
-/
def check_06da40a84176_66 : Rule := ⟨"城乡规划主管部门作出停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", .caseFact, "建设工程所在地的城市、县人民政府", .permission, "责成有关部门采取查封施工现场、强制拆除等措施"⟩
theorem rule_06da40a84176_66 (e : Evidence) :
    favorable (review check_06da40a84176_66 e) ↔ supported check_06da40a84176_66 e :=
  review_iff check_06da40a84176_66 e
example : tests check_06da40a84176_66 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十九条（节选）　董事会、监事会中的职工代表行使各项职权时，应当表达职工的意愿，定期向职工大会或者职工代表大会报告工作，主动接受职工的监督。
当时履责分支核对
-/
def check_caa763980188_39 : Rule := ⟨"董事会、监事会中的职工代表行使各项职权时", .atEvent, "", .duty, "表达职工的意愿，定期向职工大会或者职工代表大会报告工作，主动接受职工的监督"⟩
theorem rule_caa763980188_39 (e : Evidence) :
    favorable (review check_caa763980188_39 e) ↔ supported check_caa763980188_39 e :=
  review_iff check_caa763980188_39 e
example : tests check_caa763980188_39 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第十七条（节选）　归侨、侨眷申请出境，在获得前往国家和地区的入境签证之前，其所在单位不得令其先行停职、停薪、退职、免职、或者腾退住房以及做出损害其权益的规定。
事前禁令分支核对
-/
def check_34be0b939556_17 : Rule := ⟨"归侨、侨眷申请出境，在获得前往国家和地区的入境签证之前", .before, "其所在单位", .ban, "令其先行停职、停薪、退职、免职、或者腾退住房以及做出损害其权益的规定"⟩
theorem rule_34be0b939556_17 (e : Evidence) :
    favorable (review check_34be0b939556_17 e) ↔ supported check_34be0b939556_17 e :=
  review_iff check_34be0b939556_17 e
example : tests check_34be0b939556_17 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三十九条（节选）　被评议对象一次被评议为不称职的，应当向村民会议或者村民代表会议作出解释和说明，并提出改进措施；
条件履责分支核对
-/
def check_655de84c6799_39 : Rule := ⟨"被评议对象一次被评议为不称职的", .caseFact, "", .duty, "向村民会议或者村民代表会议作出解释和说明，并提出改进措施"⟩
theorem rule_655de84c6799_39 (e : Evidence) :
    favorable (review check_655de84c6799_39 e) ↔ supported check_655de84c6799_39 e :=
  review_iff check_655de84c6799_39 e
example : tests check_655de84c6799_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十四条（节选）　县级以上红十字会接收的捐赠款物有结余或者捐赠协议未约定用途的，应当经执行委员会研究，用于目的相同或者相近的公益项目，并向社会公开。
条件履责分支核对
-/
def check_47495c5b81e5_14 : Rule := ⟨"县级以上红十字会接收的捐赠款物有结余或者捐赠协议未约定用途的", .caseFact, "", .duty, "经执行委员会研究，用于目的相同或者相近的公益项目，并向社会公开"⟩
theorem rule_47495c5b81e5_14 (e : Evidence) :
    favorable (review check_47495c5b81e5_14 e) ↔ supported check_47495c5b81e5_14 e :=
  review_iff check_47495c5b81e5_14 e
example : tests check_47495c5b81e5_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二十三条（节选）　全部使用国有资金、国有资金控股或者占主导地位的项目，以及省人民政府确定的重点建设项目，公开招标的，应当在有形建筑市场内进行。
条件履责分支核对
-/
def check_37664d9b87a1_23 : Rule := ⟨"全部使用国有资金、国有资金控股或者占主导地位的项目，以及省人民政府确定的重点建设项目，公开招标的", .caseFact, "", .duty, "在有形建筑市场内进行"⟩
theorem rule_37664d9b87a1_23 (e : Evidence) :
    favorable (review check_37664d9b87a1_23 e) ↔ supported check_37664d9b87a1_23 e :=
  review_iff check_37664d9b87a1_23 e
example : tests check_37664d9b87a1_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二十九条（节选）　票数相等不能确定当选人的，应当对得票相等的人进行再次投票，以得票多的当选。
条件履责分支核对
-/
def check_a93a589f7836_29 : Rule := ⟨"票数相等不能确定当选人的", .caseFact, "", .duty, "对得票相等的人进行再次投票，以得票多的当选"⟩
theorem rule_a93a589f7836_29 (e : Evidence) :
    favorable (review check_a93a589f7836_29 e) ↔ supported check_a93a589f7836_29 e :=
  review_iff check_a93a589f7836_29 e
example : tests check_a93a589f7836_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第三十二条（节选）　气象行政执法人员在监督检查升放气球活动时，发现现场无专人值守的，气象主管机构可以依法对升放气球及使用的设施、设备、器材采取查封或者扣押措施。
条件授权分支核对
-/
def check_88d50fc3e043_32 : Rule := ⟨"气象行政执法人员在监督检查升放气球活动时，发现现场无专人值守的", .caseFact, "气象主管机构", .permission, "依法对升放气球及使用的设施、设备、器材采取查封或者扣押措施"⟩
theorem rule_88d50fc3e043_32 (e : Evidence) :
    favorable (review check_88d50fc3e043_32 e) ↔ supported check_88d50fc3e043_32 e :=
  review_iff check_88d50fc3e043_32 e
example : tests check_88d50fc3e043_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十二条（节选）　水库、水闸等水利工程部分功能、基本功能丧失或者严重影响生态环境，确需降等使用或者报废的，应当按照国家有关规定执行。
条件履责分支核对
-/
def check_a5ccae2ed23d_22 : Rule := ⟨"水库、水闸等水利工程部分功能、基本功能丧失或者严重影响生态环境，确需降等使用或者报废的", .caseFact, "", .duty, "按照国家有关规定执行"⟩
theorem rule_a5ccae2ed23d_22 (e : Evidence) :
    favorable (review check_a5ccae2ed23d_22 e) ↔ supported check_a5ccae2ed23d_22 e :=
  review_iff check_a5ccae2ed23d_22 e
example : tests check_a5ccae2ed23d_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第五十九条（节选）　消防救援机构接到消防安全违法行为的举报和投诉后，应当及时处理，并将处理情况告知举报或者投诉人。
事后履责分支核对
-/
def check_355d2b53d59e_59 : Rule := ⟨"消防救援机构接到消防安全违法行为的举报和投诉后", .after, "", .duty, "及时处理，并将处理情况告知举报或者投诉人"⟩
theorem rule_355d2b53d59e_59 (e : Evidence) :
    favorable (review check_355d2b53d59e_59 e) ↔ supported check_355d2b53d59e_59 e :=
  review_iff check_355d2b53d59e_59 e
example : tests check_355d2b53d59e_59 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第十七条（节选）　安全控制区域内的建筑物、构筑物以及场地出租、转让或者以其他方式提供给境外机构、组织和个人的，相关部门办理手续时，应当征求国家安全机关意见。
当时履责分支核对
-/
def check_74002ef5e9ea_17 : Rule := ⟨"安全控制区域内的建筑物、构筑物以及场地出租、转让或者以其他方式提供给境外机构、组织和个人的，相关部门办理手续时", .atEvent, "", .duty, "征求国家安全机关意见"⟩
theorem rule_74002ef5e9ea_17 (e : Evidence) :
    favorable (review check_74002ef5e9ea_17 e) ↔ supported check_74002ef5e9ea_17 e :=
  review_iff check_74002ef5e9ea_17 e
example : tests check_74002ef5e9ea_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十六条（节选）　湟水流域市（州）级以上人民政府生态环境主管部门依照本条例第十五条规定，对有关地区暂停受理或者审批建设项目环境影响评价文件的，应当报告同级人民政府，并通报有关地方人民政府。
条件履责分支核对
-/
def check_886bc59cec07_16 : Rule := ⟨"湟水流域市（州）级以上人民政府生态环境主管部门依照本条例第十五条规定，对有关地区暂停受理或者审批建设项目环境影响评价文件的", .caseFact, "", .duty, "报告同级人民政府，并通报有关地方人民政府"⟩
theorem rule_886bc59cec07_16 (e : Evidence) :
    favorable (review check_886bc59cec07_16 e) ↔ supported check_886bc59cec07_16 e :=
  review_iff check_886bc59cec07_16 e
example : tests check_886bc59cec07_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第三十条（节选）　因发生污染事故或者其他突发事件，造成或者可能造成湿地污染和破坏的，有关单位和个人应当采取措施消除危害，防止危害扩大，并依法向事件发生地有关人民政府或者生态环境、林业草原、自然资源、水行政、应急等有关部门报告。
条件履责分支核对
-/
def check_5b2da4494e73_30 : Rule := ⟨"因发生污染事故或者其他突发事件，造成或者可能造成湿地污染和破坏的", .caseFact, "有关单位和个人", .duty, "采取措施消除危害，防止危害扩大，并依法向事件发生地有关人民政府或者生态环境、林业草原、自然资源、水行政、应急等有关部门报告"⟩
theorem rule_5b2da4494e73_30 (e : Evidence) :
    favorable (review check_5b2da4494e73_30 e) ↔ supported check_5b2da4494e73_30 e :=
  review_iff check_5b2da4494e73_30 e
example : tests check_5b2da4494e73_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第三十六条（节选）　在采矿许可证有效期内，采矿权人变更矿区范围，主要开采矿种、开采方式、矿山企业名称或者依法转让采矿权的，应当到原审批发证机关申请办理变更登记手续。
条件履责分支核对
-/
def check_06a1ef19c08b_36 : Rule := ⟨"在采矿许可证有效期内，采矿权人变更矿区范围，主要开采矿种、开采方式、矿山企业名称或者依法转让采矿权的", .caseFact, "", .duty, "到原审批发证机关申请办理变更登记手续"⟩
theorem rule_06a1ef19c08b_36 (e : Evidence) :
    favorable (review check_06a1ef19c08b_36 e) ↔ supported check_06a1ef19c08b_36 e :=
  review_iff check_06a1ef19c08b_36 e
example : tests check_06a1ef19c08b_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第十九条（节选）　县级以上人民政府对行政执法行为存在突出问题或者被制发行政执法监督决定书的，可以约谈其负责人或者相关责任人，提出整改要求，明确整改时限；
条件授权分支核对
-/
def check_5b672b06cc6b_19 : Rule := ⟨"县级以上人民政府对行政执法行为存在突出问题或者被制发行政执法监督决定书的", .caseFact, "", .permission, "约谈其负责人或者相关责任人，提出整改要求，明确整改时限"⟩
theorem rule_5b672b06cc6b_19 (e : Evidence) :
    favorable (review check_5b672b06cc6b_19 e) ↔ supported check_5b672b06cc6b_19 e :=
  review_iff check_5b672b06cc6b_19 e
example : tests check_5b672b06cc6b_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十六条（节选）　行政机构考录、调配工作人员前，应当由机构编制工作部门依据该行政机构规格、编制定额和领导职数的要求进行审核，符合条件的核发《编制审核通知单》。
事前履责分支核对
-/
def check_889904a46535_26 : Rule := ⟨"行政机构考录、调配工作人员前", .before, "", .duty, "由机构编制工作部门依据该行政机构规格、编制定额和领导职数的要求进行审核，符合条件的核发《编制审核通知单》"⟩
theorem rule_889904a46535_26 (e : Evidence) :
    favorable (review check_889904a46535_26 e) ↔ supported check_889904a46535_26 e :=
  review_iff check_889904a46535_26 e
example : tests check_889904a46535_26 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十六条（节选）　新建、改建、扩建城镇道路时，应当综合考虑给水、排水、燃气、供热、电力、通信、广播电视等各类地下管网建设，统筹推进道路与地下管网一体化建设。
当时履责分支核对
-/
def check_c25e3eea7ada_16 : Rule := ⟨"新建、改建、扩建城镇道路时", .atEvent, "", .duty, "综合考虑给水、排水、燃气、供热、电力、通信、广播电视等各类地下管网建设，统筹推进道路与地下管网一体化建设"⟩
theorem rule_c25e3eea7ada_16 (e : Evidence) :
    favorable (review check_c25e3eea7ada_16 e) ↔ supported check_c25e3eea7ada_16 e :=
  review_iff check_c25e3eea7ada_16 e
example : tests check_c25e3eea7ada_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
