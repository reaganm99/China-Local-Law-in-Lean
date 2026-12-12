import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第九条（节选）　有关国家机关接到检举或者控告后，应当及时受理，依法查处。
事后履责分支核对
-/
def check_98ff8c4e68c3_9 : Rule := ⟨"有关国家机关接到检举或者控告后", .after, "", .duty, "及时受理，依法查处"⟩
theorem rule_98ff8c4e68c3_9 (e : Evidence) :
    favorable (review check_98ff8c4e68c3_9 e) ↔ supported check_98ff8c4e68c3_9 e :=
  review_iff check_98ff8c4e68c3_9 e
example : tests check_98ff8c4e68c3_9 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第五条（节选）　拟提请或者提请省人民代表大会常务委员会会议审议的地方性法规案有关问题存在重大意见分歧、涉及利益关系重大调整或者涉及全省经济社会发展和民生领域的重大问题，需要进行听证的，听证机构应当举行立法听证会，听取有关基层和群体代表、部门、人民团体、专家、本省各级人民代表大会代表和社会有关方面的意见。
条件履责分支核对
-/
def check_a853768c455c_5 : Rule := ⟨"拟提请或者提请省人民代表大会常务委员会会议审议的地方性法规案有关问题存在重大意见分歧、涉及利益关系重大调整或者涉及全省经济社会发展和民生领域的重大问题，需要进行听证的", .caseFact, "听证机构", .duty, "举行立法听证会，听取有关基层和群体代表、部门、人民团体、专家、本省各级人民代表大会代表和社会有关方面的意见"⟩
theorem rule_a853768c455c_5 (e : Evidence) :
    favorable (review check_a853768c455c_5 e) ↔ supported check_a853768c455c_5 e :=
  review_iff check_a853768c455c_5 e
example : tests check_a853768c455c_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十三条（节选）　听证机构选择陈述人时，应当体现广泛性和代表性，根据行业特点、专业知识、地域分布、报名顺序等因素确定。
当时履责分支核对
-/
def check_a853768c455c_13 : Rule := ⟨"听证机构选择陈述人时", .atEvent, "", .duty, "体现广泛性和代表性，根据行业特点、专业知识、地域分布、报名顺序等因素确定"⟩
theorem rule_a853768c455c_13 (e : Evidence) :
    favorable (review check_a853768c455c_13 e) ↔ supported check_a853768c455c_13 e :=
  review_iff check_a853768c455c_13 e
example : tests check_a853768c455c_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第十九条（节选）　常务委员会组成人员同时担任省人民代表大会专门委员会组成人员的，应当积极从事专门委员会的工作，遵守专门委员会的工作规则和制度。
条件履责分支核对
-/
def check_5938445851bf_19 : Rule := ⟨"常务委员会组成人员同时担任省人民代表大会专门委员会组成人员的", .caseFact, "", .duty, "积极从事专门委员会的工作，遵守专门委员会的工作规则和制度"⟩
theorem rule_5938445851bf_19 (e : Evidence) :
    favorable (review check_5938445851bf_19 e) ↔ supported check_5938445851bf_19 e :=
  review_iff check_5938445851bf_19 e
example : tests check_5938445851bf_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十六条（节选）　省人民代表大会常务委员会审议重大事项时，认为需要提交省人民代表大会讨论、决定的，应当依法提请省人民代表大会讨论、决定。
条件履责分支核对
-/
def check_015d39ae1895_16 : Rule := ⟨"省人民代表大会常务委员会审议重大事项时，认为需要提交省人民代表大会讨论、决定的", .caseFact, "", .duty, "依法提请省人民代表大会讨论、决定"⟩
theorem rule_015d39ae1895_16 (e : Evidence) :
    favorable (review check_015d39ae1895_16 e) ↔ supported check_015d39ae1895_16 e :=
  review_iff check_015d39ae1895_16 e
example : tests check_015d39ae1895_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十六条（节选）　常务委员会分组会议对议案或者有关报告进行审议时，应当通知有关部门派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_0328901fc30f_26 : Rule := ⟨"常务委员会分组会议对议案或者有关报告进行审议时", .atEvent, "", .duty, "通知有关部门派人到会，听取意见，回答询问"⟩
theorem rule_0328901fc30f_26 (e : Evidence) :
    favorable (review check_0328901fc30f_26 e) ↔ supported check_0328901fc30f_26 e :=
  review_iff check_0328901fc30f_26 e
example : tests check_0328901fc30f_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第二十条（节选）　国有独资企业、国有独资公司再出资设立境外企业，在办理境外的相关法律手续之前，应当将拟设立境外企业的章程报国有资产监督管理机构备案。
事前履责分支核对
-/
def check_d4ffc7ba2a70_20 : Rule := ⟨"国有独资企业、国有独资公司再出资设立境外企业，在办理境外的相关法律手续之前", .before, "", .duty, "将拟设立境外企业的章程报国有资产监督管理机构备案"⟩
theorem rule_d4ffc7ba2a70_20 (e : Evidence) :
    favorable (review check_d4ffc7ba2a70_20 e) ↔ supported check_d4ffc7ba2a70_20 e :=
  review_iff check_d4ffc7ba2a70_20 e
example : tests check_d4ffc7ba2a70_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第十六条（节选）　同一行政机关对企业实施多项监督检查的，应当合并进行，减少检查次数。
条件履责分支核对
-/
def check_369c706ad985_16 : Rule := ⟨"同一行政机关对企业实施多项监督检查的", .caseFact, "", .duty, "合并进行，减少检查次数"⟩
theorem rule_369c706ad985_16 (e : Evidence) :
    favorable (review check_369c706ad985_16 e) ↔ supported check_369c706ad985_16 e :=
  review_iff check_369c706ad985_16 e
example : tests check_369c706ad985_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第三十九条（节选）　老旧城区、社区全民健身设施未达到国家有关标准的，县（市、区）人民政府应当在保障安全、合法利用的前提下，依托旧厂房、仓库、老旧商业设施和空闲用地等闲置资源，逐步补建全民健身设施。
条件履责分支核对
-/
def check_e295a5e49ce0_39 : Rule := ⟨"老旧城区、社区全民健身设施未达到国家有关标准的", .caseFact, "县（市、区）人民政府", .duty, "在保障安全、合法利用的前提下，依托旧厂房、仓库、老旧商业设施和空闲用地等闲置资源，逐步补建全民健身设施"⟩
theorem rule_e295a5e49ce0_39 (e : Evidence) :
    favorable (review check_e295a5e49ce0_39 e) ↔ supported check_e295a5e49ce0_39 e :=
  review_iff check_e295a5e49ce0_39 e
example : tests check_e295a5e49ce0_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十四条（节选）　法律服务行业协会及其工作人员未依照本条例规定正确履行公共法律服务职责的，应当及时改正；
条件履责分支核对
-/
def check_ff516fa19743_44 : Rule := ⟨"法律服务行业协会及其工作人员未依照本条例规定正确履行公共法律服务职责的", .caseFact, "", .duty, "及时改正"⟩
theorem rule_ff516fa19743_44 (e : Evidence) :
    favorable (review check_ff516fa19743_44 e) ↔ supported check_ff516fa19743_44 e :=
  review_iff check_ff516fa19743_44 e
example : tests check_ff516fa19743_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十五条（节选）　对新建的城镇居住区配套社区养老服务设施，房地产开发项目建设条件意见书确定养老服务设施权属归政府的，建设单位应当按照约定的移交方式，自竣工验收合格之日起三个月内将设施以及有关建设资料全部无偿移交所在地县（市、区）人民政府民政部门，用于开展非营利性养老服务。
条件履责分支核对
-/
def check_04240c5e77a3_15 : Rule := ⟨"对新建的城镇居住区配套社区养老服务设施，房地产开发项目建设条件意见书确定养老服务设施权属归政府的", .caseFact, "建设单位", .duty, "按照约定的移交方式，自竣工验收合格之日起三个月内将设施以及有关建设资料全部无偿移交所在地县（市、区）人民政府民政部门，用于开展非营利性养老服务"⟩
theorem rule_04240c5e77a3_15 (e : Evidence) :
    favorable (review check_04240c5e77a3_15 e) ↔ supported check_04240c5e77a3_15 e :=
  review_iff check_04240c5e77a3_15 e
example : tests check_04240c5e77a3_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第十八条（节选）　拖拉机、联合收割机等实行牌证管理的农业机械投入使用前，必须到县级农业机械化主管部门办理注册登记手续，领取农业机械号牌、行驶证。
事前履责分支核对
-/
def check_cac238dd912a_18 : Rule := ⟨"拖拉机、联合收割机等实行牌证管理的农业机械投入使用前", .before, "", .duty, "到县级农业机械化主管部门办理注册登记手续，领取农业机械号牌、行驶证"⟩
theorem rule_cac238dd912a_18 (e : Evidence) :
    favorable (review check_cac238dd912a_18 e) ↔ supported check_cac238dd912a_18 e :=
  review_iff check_cac238dd912a_18 e
example : tests check_cac238dd912a_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第二十七条（节选）　在质量缺陷责任期内，发生施工质量问题的，施工单位应当履行修复义务。
条件履责分支核对
-/
def check_c8ff79c0c7bf_27 : Rule := ⟨"在质量缺陷责任期内，发生施工质量问题的", .caseFact, "施工单位", .duty, "履行修复义务"⟩
theorem rule_c8ff79c0c7bf_27 (e : Evidence) :
    favorable (review check_c8ff79c0c7bf_27 e) ↔ supported check_c8ff79c0c7bf_27 e :=
  review_iff check_c8ff79c0c7bf_27 e
example : tests check_c8ff79c0c7bf_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十六条（节选）　农民专业合作社在进行年终盈余分配前，应当准确核算全年的收入和支出，清理财产和债权、债务。
事前履责分支核对
-/
def check_902dd3cdc014_26 : Rule := ⟨"农民专业合作社在进行年终盈余分配前", .before, "", .duty, "准确核算全年的收入和支出，清理财产和债权、债务"⟩
theorem rule_902dd3cdc014_26 (e : Evidence) :
    favorable (review check_902dd3cdc014_26 e) ↔ supported check_902dd3cdc014_26 e :=
  review_iff check_902dd3cdc014_26 e
example : tests check_902dd3cdc014_26 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二十二条（节选）　仲裁庭开庭时，仲裁员和记录人员应当着装整齐，佩戴仲裁徽章。
当时履责分支核对
-/
def check_ad20becafe1b_22 : Rule := ⟨"仲裁庭开庭时", .atEvent, "仲裁员和记录人员", .duty, "着装整齐，佩戴仲裁徽章"⟩
theorem rule_ad20becafe1b_22 (e : Evidence) :
    favorable (review check_ad20becafe1b_22 e) ↔ supported check_ad20becafe1b_22 e :=
  review_iff check_ad20becafe1b_22 e
example : tests check_ad20becafe1b_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五十三条（节选）　因劳务派遣单位关闭、破产或者其他原因致使被派遣劳动者劳动合同终止或者解除，用工单位继续使用该被派遣劳动者的，应当与该劳动者订立劳动合同。
条件履责分支核对
-/
def check_7912c8cb29ce_53 : Rule := ⟨"因劳务派遣单位关闭、破产或者其他原因致使被派遣劳动者劳动合同终止或者解除，用工单位继续使用该被派遣劳动者的", .caseFact, "", .duty, "与该劳动者订立劳动合同"⟩
theorem rule_7912c8cb29ce_53 (e : Evidence) :
    favorable (review check_7912c8cb29ce_53 e) ↔ supported check_7912c8cb29ce_53 e :=
  review_iff check_7912c8cb29ce_53 e
example : tests check_7912c8cb29ce_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五十七条（节选）　劳动合同期满，劳动者在用人单位安排下继续提供劳动，用人单位自劳动合同期满之日起超过一个月未满一年未与劳动者续订劳动合同的，应当向劳动者每月支付二倍的工资。
条件履责分支核对
-/
def check_7912c8cb29ce_57 : Rule := ⟨"劳动合同期满，劳动者在用人单位安排下继续提供劳动，用人单位自劳动合同期满之日起超过一个月未满一年未与劳动者续订劳动合同的", .caseFact, "", .duty, "向劳动者每月支付二倍的工资"⟩
theorem rule_7912c8cb29ce_57 (e : Evidence) :
    favorable (review check_7912c8cb29ce_57 e) ↔ supported check_7912c8cb29ce_57 e :=
  review_iff check_7912c8cb29ce_57 e
example : tests check_7912c8cb29ce_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第二十四条（节选）　对规范性文件进行审查，发现存在与党中央的重大决策部署不相符或者与国家的重大改革方向不一致问题的，应当提出意见。
条件履责分支核对
-/
def check_3e603cd6703c_24 : Rule := ⟨"对规范性文件进行审查，发现存在与党中央的重大决策部署不相符或者与国家的重大改革方向不一致问题的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_3e603cd6703c_24 (e : Evidence) :
    favorable (review check_3e603cd6703c_24 e) ↔ supported check_3e603cd6703c_24 e :=
  review_iff check_3e603cd6703c_24 e
example : tests check_3e603cd6703c_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十条（节选）　对符合法定条件的，商品房销售管理部门应当自受理之日起十日内，依法作出准予许可的书面决定，并向房地产开发企业颁发商品房预售许可证明；
条件履责分支核对
-/
def check_7ee3cbba4920_10 : Rule := ⟨"对符合法定条件的", .caseFact, "商品房销售管理部门", .duty, "自受理之日起十日内，依法作出准予许可的书面决定，并向房地产开发企业颁发商品房预售许可证明"⟩
theorem rule_7ee3cbba4920_10 (e : Evidence) :
    favorable (review check_7ee3cbba4920_10 e) ↔ supported check_7ee3cbba4920_10 e :=
  review_iff check_7ee3cbba4920_10 e
example : tests check_7ee3cbba4920_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第二十四条（节选）　被征收房屋属于公共租赁住房、公房管理部门直管住宅公房或者单位自管住宅公房的，在租赁关系存续期间，被征收人未与承租人达成解除租赁协议但符合房屋承租规定的，作出房屋征收决定的人民政府应当对被征收人实行房屋产权调换的补偿方式。
条件履责分支核对
-/
def check_344b89e5164a_24 : Rule := ⟨"被征收房屋属于公共租赁住房、公房管理部门直管住宅公房或者单位自管住宅公房的，在租赁关系存续期间，被征收人未与承租人达成解除租赁协议但符合房屋承租规定的", .caseFact, "作出房屋征收决定的人民政府", .duty, "对被征收人实行房屋产权调换的补偿方式"⟩
theorem rule_344b89e5164a_24 (e : Evidence) :
    favorable (review check_344b89e5164a_24 e) ↔ supported check_344b89e5164a_24 e :=
  review_iff check_344b89e5164a_24 e
example : tests check_344b89e5164a_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第八条（节选）　凡国有森林资源集中连片、林地面积达到二百公顷以上的，或者国有森林资源具备一定规模，且林地内具有自然历史遗迹需要保护的，可以申请设立国有林场。
条件授权分支核对
-/
def check_da28f18c756f_8 : Rule := ⟨"凡国有森林资源集中连片、林地面积达到二百公顷以上的，或者国有森林资源具备一定规模，且林地内具有自然历史遗迹需要保护的", .caseFact, "", .permission, "申请设立国有林场"⟩
theorem rule_da28f18c756f_8 (e : Evidence) :
    favorable (review check_da28f18c756f_8 e) ↔ supported check_da28f18c756f_8 e :=
  review_iff check_da28f18c756f_8 e
example : tests check_da28f18c756f_8 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十一条（节选）　土地整治项目实施过程中，根据项目设计需要剥离耕作层表土的，应当先进行表土剥离，剥离的表土用于耕地质量建设。
条件履责分支核对
-/
def check_e93f5c3223c4_21 : Rule := ⟨"土地整治项目实施过程中，根据项目设计需要剥离耕作层表土的", .caseFact, "", .duty, "先进行表土剥离，剥离的表土用于耕地质量建设"⟩
theorem rule_e93f5c3223c4_21 (e : Evidence) :
    favorable (review check_e93f5c3223c4_21 e) ↔ supported check_e93f5c3223c4_21 e :=
  review_iff check_e93f5c3223c4_21 e
example : tests check_e93f5c3223c4_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第二条（节选）　在本省行政区域内从事地震监测活动，以及在地震监测设施与地震观测环境保护范围内从事工程建设或者其他可能影响地震监测设施与地震观测环境活动的，应当遵守本条例。
条件履责分支核对
-/
def check_ea48909bb21a_2 : Rule := ⟨"在本省行政区域内从事地震监测活动，以及在地震监测设施与地震观测环境保护范围内从事工程建设或者其他可能影响地震监测设施与地震观测环境活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_ea48909bb21a_2 (e : Evidence) :
    favorable (review check_ea48909bb21a_2 e) ↔ supported check_ea48909bb21a_2 e :=
  review_iff check_ea48909bb21a_2 e
example : tests check_ea48909bb21a_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十四条（节选）　对不符合建设条件，属于建设单位原因的，建设单位应当对规划设计方案予以调整。
条件履责分支核对
-/
def check_3bf4cc48da8f_14 : Rule := ⟨"对不符合建设条件，属于建设单位原因的", .caseFact, "建设单位", .duty, "对规划设计方案予以调整"⟩
theorem rule_3bf4cc48da8f_14 (e : Evidence) :
    favorable (review check_3bf4cc48da8f_14 e) ↔ supported check_3bf4cc48da8f_14 e :=
  review_iff check_3bf4cc48da8f_14 e
example : tests check_3bf4cc48da8f_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十七条（节选）　房地产开发项目开工前，供水、供电、供气、供暖等企业应当为开发企业提供联合报装服务，对配套基础设施的技术要求、建设标准、质量管控、移交事项等予以明确。
事前履责分支核对
-/
def check_3bf4cc48da8f_17 : Rule := ⟨"房地产开发项目开工前", .before, "供水、供电、供气、供暖等企业", .duty, "为开发企业提供联合报装服务，对配套基础设施的技术要求、建设标准、质量管控、移交事项等予以明确"⟩
theorem rule_3bf4cc48da8f_17 (e : Evidence) :
    favorable (review check_3bf4cc48da8f_17 e) ↔ supported check_3bf4cc48da8f_17 e :=
  review_iff check_3bf4cc48da8f_17 e
example : tests check_3bf4cc48da8f_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十五条（节选）　女方丧失生育能力的，在离婚处理子女抚养问题时，应当在最有利于未成年人子女的条件下，优先考虑女方的抚养要求。
当时履责分支核对
-/
def check_4a21d4f72ac0_55 : Rule := ⟨"女方丧失生育能力的，在离婚处理子女抚养问题时", .atEvent, "", .duty, "在最有利于未成年人子女的条件下，优先考虑女方的抚养要求"⟩
theorem rule_4a21d4f72ac0_55 (e : Evidence) :
    favorable (review check_4a21d4f72ac0_55 e) ↔ supported check_4a21d4f72ac0_55 e :=
  review_iff check_4a21d4f72ac0_55 e
example : tests check_4a21d4f72ac0_55 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十五条（节选）　新建的城镇居住区配套幼儿园，房地产开发项目建设条件意见书确定幼儿园权属归所在地县（市、区）人民政府的，建设单位应当按照约定的移交方式，自竣工验收合格之日起三个月内将园舍、场地、附属配套设施以及相关资料等全部无偿移交所在地县（市、区）人民政府教育行政部门。
条件履责分支核对
-/
def check_1aa457435d95_15 : Rule := ⟨"新建的城镇居住区配套幼儿园，房地产开发项目建设条件意见书确定幼儿园权属归所在地县（市、区）人民政府的", .caseFact, "建设单位", .duty, "按照约定的移交方式，自竣工验收合格之日起三个月内将园舍、场地、附属配套设施以及相关资料等全部无偿移交所在地县（市、区）人民政府教育行政部门"⟩
theorem rule_1aa457435d95_15 (e : Evidence) :
    favorable (review check_1aa457435d95_15 e) ↔ supported check_1aa457435d95_15 e :=
  review_iff check_1aa457435d95_15 e
example : tests check_1aa457435d95_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十七条（节选）　已建成的城镇居住区未按照规划建设配套幼儿园，或者已建幼儿园不能满足需求的，设区的市、县（市、区）人民政府应当补建、改建、就近新建或者通过置换、购置等方式予以解决。
条件履责分支核对
-/
def check_1aa457435d95_17 : Rule := ⟨"已建成的城镇居住区未按照规划建设配套幼儿园，或者已建幼儿园不能满足需求的", .caseFact, "设区的市、县（市、区）人民政府", .duty, "补建、改建、就近新建或者通过置换、购置等方式予以解决"⟩
theorem rule_1aa457435d95_17 (e : Evidence) :
    favorable (review check_1aa457435d95_17 e) ↔ supported check_1aa457435d95_17 e :=
  review_iff check_1aa457435d95_17 e
example : tests check_1aa457435d95_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第四十九条（节选）　负有安全生产监督管理职责的部门在依法查处安全生产违法行为过程中，发现生产经营单位及其人员涉嫌安全生产犯罪的，应当依法移送司法机关处理；
条件履责分支核对
-/
def check_f2944509df6c_49 : Rule := ⟨"负有安全生产监督管理职责的部门在依法查处安全生产违法行为过程中，发现生产经营单位及其人员涉嫌安全生产犯罪的", .caseFact, "", .duty, "依法移送司法机关处理"⟩
theorem rule_f2944509df6c_49 (e : Evidence) :
    favorable (review check_f2944509df6c_49 e) ↔ supported check_f2944509df6c_49 e :=
  review_iff check_f2944509df6c_49 e
example : tests check_f2944509df6c_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第五十二条（节选）　因安全生产违法行为造成重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的，人民检察院可以提起公益诉讼。
条件授权分支核对
-/
def check_f2944509df6c_52 : Rule := ⟨"因安全生产违法行为造成重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "提起公益诉讼"⟩
theorem rule_f2944509df6c_52 (e : Evidence) :
    favorable (review check_f2944509df6c_52 e) ↔ supported check_f2944509df6c_52 e :=
  review_iff check_f2944509df6c_52 e
example : tests check_f2944509df6c_52 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第十九条（节选）　宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县（市、区）宗教事务部门审查同意后，可以到登记管理机关办理法人登记。
事后授权分支核对
-/
def check_7c497a7af6eb_19 : Rule := ⟨"宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县（市、区）宗教事务部门审查同意后", .after, "", .permission, "到登记管理机关办理法人登记"⟩
theorem rule_7c497a7af6eb_19 (e : Evidence) :
    favorable (review check_7c497a7af6eb_19 e) ↔ supported check_7c497a7af6eb_19 e :=
  review_iff check_7c497a7af6eb_19 e
example : tests check_7c497a7af6eb_19 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十七条（节选）　在农、林、牧、渔业生产用地范围内，改变用地性质，占用土地建设永久性建筑物、构筑物的，应当依照土地管理法第四十四条和本办法第二十四条的规定，办理建设用地审批手续。
条件履责分支核对
-/
def check_feb9c044a4c4_47 : Rule := ⟨"在农、林、牧、渔业生产用地范围内，改变用地性质，占用土地建设永久性建筑物、构筑物的", .caseFact, "", .duty, "依照土地管理法第四十四条和本办法第二十四条的规定，办理建设用地审批手续"⟩
theorem rule_feb9c044a4c4_47 (e : Evidence) :
    favorable (review check_feb9c044a4c4_47 e) ↔ supported check_feb9c044a4c4_47 e :=
  review_iff check_feb9c044a4c4_47 e
example : tests check_feb9c044a4c4_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第十六条（节选）　各级工会按照规定建立女职工委员会，女会员人数不足十人的，可以设女职工委员。
条件授权分支核对
-/
def check_b99f33e7e036_16 : Rule := ⟨"各级工会按照规定建立女职工委员会，女会员人数不足十人的", .caseFact, "", .permission, "设女职工委员"⟩
theorem rule_b99f33e7e036_16 (e : Evidence) :
    favorable (review check_b99f33e7e036_16 e) ↔ supported check_b99f33e7e036_16 e :=
  review_iff check_b99f33e7e036_16 e
example : tests check_b99f33e7e036_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十六条（节选）　用人单位拒不整改的，县级以上总工会可以向同级人民政府人力资源社会保障等部门发出劳动法律监督建议书。
条件授权分支核对
-/
def check_b99f33e7e036_26 : Rule := ⟨"用人单位拒不整改的", .caseFact, "县级以上总工会", .permission, "向同级人民政府人力资源社会保障等部门发出劳动法律监督建议书"⟩
theorem rule_b99f33e7e036_26 (e : Evidence) :
    favorable (review check_b99f33e7e036_26 e) ↔ supported check_b99f33e7e036_26 e :=
  review_iff check_b99f33e7e036_26 e
example : tests check_b99f33e7e036_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第四十三条（节选）　审计机关依法作出的审计结果能够满足其他监督检查部门履行职责需要的，其他监督检查部门应当加以利用，避免重复检查。
条件履责分支核对
-/
def check_a35c85e95ada_43 : Rule := ⟨"审计机关依法作出的审计结果能够满足其他监督检查部门履行职责需要的", .caseFact, "其他监督检查部门", .duty, "加以利用，避免重复检查"⟩
theorem rule_a35c85e95ada_43 (e : Evidence) :
    favorable (review check_a35c85e95ada_43 e) ↔ supported check_a35c85e95ada_43 e :=
  review_iff check_a35c85e95ada_43 e
example : tests check_a35c85e95ada_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第三十九条（节选）　志愿者因提供志愿服务受伤、致残或者死亡，符合见义勇为人员确认、工伤认定、烈士评定条件的，县级以上人民政府和有关部门应当依照法律、法规的规定及时予以确认、认定、评定，并落实有关待遇。
条件履责分支核对
-/
def check_bc1e5508ad48_39 : Rule := ⟨"志愿者因提供志愿服务受伤、致残或者死亡，符合见义勇为人员确认、工伤认定、烈士评定条件的", .caseFact, "县级以上人民政府和有关部门", .duty, "依照法律、法规的规定及时予以确认、认定、评定，并落实有关待遇"⟩
theorem rule_bc1e5508ad48_39 (e : Evidence) :
    favorable (review check_bc1e5508ad48_39 e) ↔ supported check_bc1e5508ad48_39 e :=
  review_iff check_bc1e5508ad48_39 e
example : tests check_bc1e5508ad48_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十四条（节选）　经认定登记的技术合同，当事人协商变更、解除或者被依法撤销、确认无效的，应当向原技术合同认定登记机构办理变更登记或者注销登记。
条件履责分支核对
-/
def check_65ecae6791f3_24 : Rule := ⟨"经认定登记的技术合同，当事人协商变更、解除或者被依法撤销、确认无效的", .caseFact, "", .duty, "向原技术合同认定登记机构办理变更登记或者注销登记"⟩
theorem rule_65ecae6791f3_24 (e : Evidence) :
    favorable (review check_65ecae6791f3_24 e) ↔ supported check_65ecae6791f3_24 e :=
  review_iff check_65ecae6791f3_24 e
example : tests check_65ecae6791f3_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十四条（节选）　不可移动文物跨越县（市、区）行政区域的，毗邻的设区的市、县（市、区）人民政府应当落实属地管理责任，建立沟通协作机制，共同做好文物保护工作。
条件履责分支核对
-/
def check_bf4fbe9dcf81_24 : Rule := ⟨"不可移动文物跨越县（市、区）行政区域的", .caseFact, "毗邻的设区的市、县（市、区）人民政府", .duty, "落实属地管理责任，建立沟通协作机制，共同做好文物保护工作"⟩
theorem rule_bf4fbe9dcf81_24 (e : Evidence) :
    favorable (review check_bf4fbe9dcf81_24 e) ↔ supported check_bf4fbe9dcf81_24 e :=
  review_iff check_bf4fbe9dcf81_24 e
example : tests check_bf4fbe9dcf81_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十九条（节选）　进行占地二万平方米以上的大型基本建设工程，或者在文物保护单位保护范围、建设控制地带内进行建设工程，未按照本条例第二十八条规定进行考古调查、勘探的，建设单位应当事先报请省人民政府文物行政部门组织在工程范围内可能埋藏文物的地方进行考古调查、勘探。
条件履责分支核对
-/
def check_bf4fbe9dcf81_29 : Rule := ⟨"进行占地二万平方米以上的大型基本建设工程，或者在文物保护单位保护范围、建设控制地带内进行建设工程，未按照本条例第二十八条规定进行考古调查、勘探的", .caseFact, "建设单位", .duty, "事先报请省人民政府文物行政部门组织在工程范围内可能埋藏文物的地方进行考古调查、勘探"⟩
theorem rule_bf4fbe9dcf81_29 (e : Evidence) :
    favorable (review check_bf4fbe9dcf81_29 e) ↔ supported check_bf4fbe9dcf81_29 e :=
  review_iff check_bf4fbe9dcf81_29 e
example : tests check_bf4fbe9dcf81_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第五十三条（节选）　未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院可以督促其提起诉讼，或者通过帮助申请法律援助、提供咨询服务、提交书面意见、协助调查取证等方式支持其提起诉讼。
条件授权分支核对
-/
def check_bb709dcc5de3_53 : Rule := ⟨"未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的", .caseFact, "人民检察院", .permission, "督促其提起诉讼，或者通过帮助申请法律援助、提供咨询服务、提交书面意见、协助调查取证等方式支持其提起诉讼"⟩
theorem rule_bb709dcc5de3_53 (e : Evidence) :
    favorable (review check_bb709dcc5de3_53 e) ↔ supported check_bb709dcc5de3_53 e :=
  review_iff check_bb709dcc5de3_53 e
example : tests check_bb709dcc5de3_53 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第二十四条（节选）　街道办事处所辖区域内和经济开发区等功能区内的村民委员会，或者撤销村民委员会设立的居民委员会,其农村集体产权制度改革未完成的，应当执行本条例。
条件履责分支核对
-/
def check_73c4da83116c_24 : Rule := ⟨"街道办事处所辖区域内和经济开发区等功能区内的村民委员会，或者撤销村民委员会设立的居民委员会,其农村集体产权制度改革未完成的", .caseFact, "", .duty, "执行本条例"⟩
theorem rule_73c4da83116c_24 (e : Evidence) :
    favorable (review check_73c4da83116c_24 e) ↔ supported check_73c4da83116c_24 e :=
  review_iff check_73c4da83116c_24 e
example : tests check_73c4da83116c_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第十三条（节选）　各级人民政府和有关部门依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，应当平等对待民营经济组织。
当时履责分支核对
-/
def check_84990a8038d7_13 : Rule := ⟨"各级人民政府和有关部门依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时", .atEvent, "", .duty, "平等对待民营经济组织"⟩
theorem rule_84990a8038d7_13 (e : Evidence) :
    favorable (review check_84990a8038d7_13 e) ↔ supported check_84990a8038d7_13 e :=
  review_iff check_84990a8038d7_13 e
example : tests check_84990a8038d7_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十四条（节选）　气象设施遭受破坏的，气象主管机构应当采取措施，组织力量修复，并向本级人民政府和上一级气象主管机构报告。
条件履责分支核对
-/
def check_ccd185ade6df_14 : Rule := ⟨"气象设施遭受破坏的", .caseFact, "气象主管机构", .duty, "采取措施，组织力量修复，并向本级人民政府和上一级气象主管机构报告"⟩
theorem rule_ccd185ade6df_14 (e : Evidence) :
    favorable (review check_ccd185ade6df_14 e) ↔ supported check_ccd185ade6df_14 e :=
  review_iff check_ccd185ade6df_14 e
example : tests check_ccd185ade6df_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十六条（节选）　调水期内，入南水北调干渠及调蓄湖泊的支流水体水质劣于国家地表水环境质量标准Ⅲ类标准的，所在地县级人民政府应当查明原因，采取相应减少污染物排放等措施，保证水质尽快恢复。
条件履责分支核对
-/
def check_8979e7549857_56 : Rule := ⟨"调水期内，入南水北调干渠及调蓄湖泊的支流水体水质劣于国家地表水环境质量标准Ⅲ类标准的", .caseFact, "所在地县级人民政府", .duty, "查明原因，采取相应减少污染物排放等措施，保证水质尽快恢复"⟩
theorem rule_8979e7549857_56 (e : Evidence) :
    favorable (review check_8979e7549857_56 e) ↔ supported check_8979e7549857_56 e :=
  review_iff check_8979e7549857_56 e
example : tests check_8979e7549857_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十一条（节选）　编制重大建设项目布局规划、开发区和新区等规划以及工业、农业、畜牧业、林业、能源、自然资源开发等专项规划，涉及水资源开发利用的，应当进行规划水资源论证，编制规划水资源论证报告书。
条件履责分支核对
-/
def check_c2914e3a6f34_11 : Rule := ⟨"编制重大建设项目布局规划、开发区和新区等规划以及工业、农业、畜牧业、林业、能源、自然资源开发等专项规划，涉及水资源开发利用的", .caseFact, "", .duty, "进行规划水资源论证，编制规划水资源论证报告书"⟩
theorem rule_c2914e3a6f34_11 (e : Evidence) :
    favorable (review check_c2914e3a6f34_11 e) ↔ supported check_c2914e3a6f34_11 e :=
  review_iff check_c2914e3a6f34_11 e
example : tests check_c2914e3a6f34_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十三条（节选）　新建、改建、扩建航道时，与航道有关的工程、设施不符合国家规定的通航标准和技术规范的，县级以上人民政府应当组织进行改造，并依法予以补偿。
条件履责分支核对
-/
def check_be691cf34257_13 : Rule := ⟨"新建、改建、扩建航道时，与航道有关的工程、设施不符合国家规定的通航标准和技术规范的", .caseFact, "县级以上人民政府", .duty, "组织进行改造，并依法予以补偿"⟩
theorem rule_be691cf34257_13 (e : Evidence) :
    favorable (review check_be691cf34257_13 e) ↔ supported check_be691cf34257_13 e :=
  review_iff check_be691cf34257_13 e
example : tests check_be691cf34257_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十七条（节选）　从事水上旅客运输、危险货物运输的，应当建立和实施船舶安全营运和防污染管理体系，按照有关旅客、船舶安全和防污染的强制保险规定参加相应的保险，并取得规定的保险文书或者财务担保证明。
条件履责分支核对
-/
def check_be691cf34257_47 : Rule := ⟨"从事水上旅客运输、危险货物运输的", .caseFact, "", .duty, "建立和实施船舶安全营运和防污染管理体系，按照有关旅客、船舶安全和防污染的强制保险规定参加相应的保险，并取得规定的保险文书或者财务担保证明"⟩
theorem rule_be691cf34257_47 (e : Evidence) :
    favorable (review check_be691cf34257_47 e) ↔ supported check_be691cf34257_47 e :=
  review_iff check_be691cf34257_47 e
example : tests check_be691cf34257_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十条（节选）　在办理法律援助案件过程中，异地调查取证、非诉讼调解、文书送达、申请执行等有困难，需要异地法律援助机构予以协助的，异地法律援助机构应当予以协助。
条件履责分支核对
-/
def check_5df19917c446_20 : Rule := ⟨"在办理法律援助案件过程中，异地调查取证、非诉讼调解、文书送达、申请执行等有困难，需要异地法律援助机构予以协助的", .caseFact, "异地法律援助机构", .duty, "予以协助"⟩
theorem rule_5df19917c446_20 (e : Evidence) :
    favorable (review check_5df19917c446_20 e) ↔ supported check_5df19917c446_20 e :=
  review_iff check_5df19917c446_20 e
example : tests check_5df19917c446_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第三条（节选）　在本省毗邻海域持续使用特定海域三个月以上的排他性用海活动以及进行海域使用监督管理的，应当遵守本条例。
条件履责分支核对
-/
def check_26f07fd0c6c7_3 : Rule := ⟨"在本省毗邻海域持续使用特定海域三个月以上的排他性用海活动以及进行海域使用监督管理的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_26f07fd0c6c7_3 (e : Evidence) :
    favorable (review check_26f07fd0c6c7_3 e) ↔ supported check_26f07fd0c6c7_3 e :=
  review_iff check_26f07fd0c6c7_3 e
example : tests check_26f07fd0c6c7_3 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第二十二条（节选）　重大工程建设项目需要使用海域的，有关主管部门在审查项目建议书或者进行可行性论证时，应当征求有审核海域使用权的海洋行政主管部门的意见。
当时履责分支核对
-/
def check_26f07fd0c6c7_22 : Rule := ⟨"重大工程建设项目需要使用海域的，有关主管部门在审查项目建议书或者进行可行性论证时", .atEvent, "", .duty, "征求有审核海域使用权的海洋行政主管部门的意见"⟩
theorem rule_26f07fd0c6c7_22 (e : Evidence) :
    favorable (review check_26f07fd0c6c7_22 e) ↔ supported check_26f07fd0c6c7_22 e :=
  review_iff check_26f07fd0c6c7_22 e
example : tests check_26f07fd0c6c7_22 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第五十八条（节选）　未如实履行告知或者风险提示义务，给消费者造成损害的，应当依法予以赔偿。
条件履责分支核对
-/
def check_4ff885f9e29d_58 : Rule := ⟨"未如实履行告知或者风险提示义务，给消费者造成损害的", .caseFact, "", .duty, "依法予以赔偿"⟩
theorem rule_4ff885f9e29d_58 (e : Evidence) :
    favorable (review check_4ff885f9e29d_58 e) ↔ supported check_4ff885f9e29d_58 e :=
  review_iff check_4ff885f9e29d_58 e
example : tests check_4ff885f9e29d_58 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十三条（节选）　广告经营者和发布者设计、制作、发布关系消费者生命健康商品或者服务的虚假广告，造成消费者损害的，应当与提供该商品或者服务的经营者承担连带责任。
条件履责分支核对
-/
def check_4ff885f9e29d_73 : Rule := ⟨"广告经营者和发布者设计、制作、发布关系消费者生命健康商品或者服务的虚假广告，造成消费者损害的", .caseFact, "", .duty, "与提供该商品或者服务的经营者承担连带责任"⟩
theorem rule_4ff885f9e29d_73 (e : Evidence) :
    favorable (review check_4ff885f9e29d_73 e) ↔ supported check_4ff885f9e29d_73 e :=
  review_iff check_4ff885f9e29d_73 e
example : tests check_4ff885f9e29d_73 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第四十三条（节选）　占用物业服务区域内业主共有的道路或者其他场地停放汽车的，应当交纳车位场地使用费，收费标准由业主大会综合考虑车库租赁费的价格等因素确定。
条件履责分支核对
-/
def check_4a45af942e52_43 : Rule := ⟨"占用物业服务区域内业主共有的道路或者其他场地停放汽车的", .caseFact, "", .duty, "交纳车位场地使用费，收费标准由业主大会综合考虑车库租赁费的价格等因素确定"⟩
theorem rule_4a45af942e52_43 (e : Evidence) :
    favorable (review check_4a45af942e52_43 e) ↔ supported check_4a45af942e52_43 e :=
  review_iff check_4a45af942e52_43 e
example : tests check_4a45af942e52_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十三条（节选）　随班就读特殊需要学生不足五名的，教育行政部门应当根据需要统筹建设资源教室。
条件履责分支核对
-/
def check_8055cd1bac91_43 : Rule := ⟨"随班就读特殊需要学生不足五名的", .caseFact, "教育行政部门", .duty, "根据需要统筹建设资源教室"⟩
theorem rule_8055cd1bac91_43 (e : Evidence) :
    favorable (review check_8055cd1bac91_43 e) ↔ supported check_8055cd1bac91_43 e :=
  review_iff check_8055cd1bac91_43 e
example : tests check_8055cd1bac91_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十二条（节选）　新建、改建、扩建电力设施需要损毁农作物、修剪或者砍伐树木等植物的，电力设施建设单位应当与所有人或者管理人达成协议，并按照国家和省有关规定给予一次性补偿。
条件履责分支核对
-/
def check_eb386d22c9e8_22 : Rule := ⟨"新建、改建、扩建电力设施需要损毁农作物、修剪或者砍伐树木等植物的", .caseFact, "电力设施建设单位", .duty, "与所有人或者管理人达成协议，并按照国家和省有关规定给予一次性补偿"⟩
theorem rule_eb386d22c9e8_22 (e : Evidence) :
    favorable (review check_eb386d22c9e8_22 e) ↔ supported check_eb386d22c9e8_22 e :=
  review_iff check_eb386d22c9e8_22 e
example : tests check_eb386d22c9e8_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第二十八条（节选）　省级和省级各预算部门、单位预算的主要科目，如果有决算数与预算数相差较大的，应当在决算草案报告中作出说明。
条件履责分支核对
-/
def check_effea198ecce_28 : Rule := ⟨"省级和省级各预算部门、单位预算的主要科目，如果有决算数与预算数相差较大的", .caseFact, "", .duty, "在决算草案报告中作出说明"⟩
theorem rule_effea198ecce_28 (e : Evidence) :
    favorable (review check_effea198ecce_28 e) ↔ supported check_effea198ecce_28 e :=
  review_iff check_effea198ecce_28 e
example : tests check_effea198ecce_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十七条（节选）　对有失信记录的信用主体（以下统称失信主体）实施信用惩戒措施的，应当遵循合理、关联原则，与信用主体违法或者违约行为的性质、情节和社会危害程度相适应。
条件履责分支核对
-/
def check_f9a29fdd18d4_27 : Rule := ⟨"对有失信记录的信用主体（以下统称失信主体）实施信用惩戒措施的", .caseFact, "", .duty, "遵循合理、关联原则，与信用主体违法或者违约行为的性质、情节和社会危害程度相适应"⟩
theorem rule_f9a29fdd18d4_27 (e : Evidence) :
    favorable (review check_f9a29fdd18d4_27 e) ↔ supported check_f9a29fdd18d4_27 e :=
  review_iff check_f9a29fdd18d4_27 e
example : tests check_f9a29fdd18d4_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十六条（节选）　对被告人或者罪犯的委托调查评估完成后，被告人或者罪犯出现监护人丧失监护能力、异地就业就学或者其他可能影响调查评估意见的情形，需要重新委托调查评估的，社区矫正决定机关应当向受委托的社区矫正机构、有关社会组织说明原因，并明确重新调查的事项。
条件履责分支核对
-/
def check_510e976a94a3_16 : Rule := ⟨"对被告人或者罪犯的委托调查评估完成后，被告人或者罪犯出现监护人丧失监护能力、异地就业就学或者其他可能影响调查评估意见的情形，需要重新委托调查评估的", .caseFact, "社区矫正决定机关", .duty, "向受委托的社区矫正机构、有关社会组织说明原因，并明确重新调查的事项"⟩
theorem rule_510e976a94a3_16 (e : Evidence) :
    favorable (review check_510e976a94a3_16 e) ↔ supported check_510e976a94a3_16 e :=
  review_iff check_510e976a94a3_16 e
example : tests check_510e976a94a3_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二十八条（节选）　胶东调水工程沿线抗旱以及其他应急调水，或者因防汛、排涝等使用调水工程的，受益地区人民政府应当按照补偿成本的原则支付费用。
条件履责分支核对
-/
def check_9575b7730ced_28 : Rule := ⟨"胶东调水工程沿线抗旱以及其他应急调水，或者因防汛、排涝等使用调水工程的", .caseFact, "受益地区人民政府", .duty, "按照补偿成本的原则支付费用"⟩
theorem rule_9575b7730ced_28 (e : Evidence) :
    favorable (review check_9575b7730ced_28 e) ↔ supported check_9575b7730ced_28 e :=
  review_iff check_9575b7730ced_28 e
example : tests check_9575b7730ced_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十二条（节选）　著作权行政管理部门在调解著作权纠纷的过程中，发现有著作权法第四十七条所列侵权行为的，应当依法作出处理。
条件履责分支核对
-/
def check_db26ec271489_32 : Rule := ⟨"著作权行政管理部门在调解著作权纠纷的过程中，发现有著作权法第四十七条所列侵权行为的", .caseFact, "", .duty, "依法作出处理"⟩
theorem rule_db26ec271489_32 (e : Evidence) :
    favorable (review check_db26ec271489_32 e) ↔ supported check_db26ec271489_32 e :=
  review_iff check_db26ec271489_32 e
example : tests check_db26ec271489_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第二十六条（节选）　行政执法监督机关在实施行政执法监督过程中，发现行政执法机关的行政执法行为违法或者不当等比例较高的，可以约请该行政执法机关的相关负责人进行谈话。
条件授权分支核对
-/
def check_127d0f78f220_26 : Rule := ⟨"行政执法监督机关在实施行政执法监督过程中，发现行政执法机关的行政执法行为违法或者不当等比例较高的", .caseFact, "", .permission, "约请该行政执法机关的相关负责人进行谈话"⟩
theorem rule_127d0f78f220_26 (e : Evidence) :
    favorable (review check_127d0f78f220_26 e) ↔ supported check_127d0f78f220_26 e :=
  review_iff check_127d0f78f220_26 e
example : tests check_127d0f78f220_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第三十一条（节选）　对已经批准的规划，其实施范围、适用期限、规模、结构和布局等需要进行重大调整或者修订的，规划编制机关应当重新或者补充进行生态环境影响评价。
条件履责分支核对
-/
def check_93c4d81f64b3_31 : Rule := ⟨"对已经批准的规划，其实施范围、适用期限、规模、结构和布局等需要进行重大调整或者修订的", .caseFact, "规划编制机关", .duty, "重新或者补充进行生态环境影响评价"⟩
theorem rule_93c4d81f64b3_31 (e : Evidence) :
    favorable (review check_93c4d81f64b3_31 e) ↔ supported check_93c4d81f64b3_31 e :=
  review_iff check_93c4d81f64b3_31 e
example : tests check_93c4d81f64b3_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二条（节选）　在本省行政区域内从事计量活动和实施计量监督管理活动的，应当遵守本条例。
条件履责分支核对
-/
def check_aa7b921a7565_2 : Rule := ⟨"在本省行政区域内从事计量活动和实施计量监督管理活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_aa7b921a7565_2 (e : Evidence) :
    favorable (review check_aa7b921a7565_2 e) ↔ supported check_aa7b921a7565_2 e :=
  review_iff check_aa7b921a7565_2 e
example : tests check_aa7b921a7565_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第二条（节选）　在本省行政区域内从事资源综合利用及相关活动的，必须遵守本条例。
条件履责分支核对
-/
def check_6f95209abc2d_2 : Rule := ⟨"在本省行政区域内从事资源综合利用及相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_6f95209abc2d_2 (e : Evidence) :
    favorable (review check_6f95209abc2d_2 e) ↔ supported check_6f95209abc2d_2 e :=
  review_iff check_6f95209abc2d_2 e
example : tests check_6f95209abc2d_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十二条（节选）　规划和建设公路、铁路、桥梁、城市道路、城市轨道等公共交通设施的，有关部门、建设单位应当事先告知通信主管部门或者项目所在地的相关电信业务经营者，协商通信管线预留和配套设施建设等相关事宜。
条件履责分支核对
-/
def check_4df7a8190f50_12 : Rule := ⟨"规划和建设公路、铁路、桥梁、城市道路、城市轨道等公共交通设施的", .caseFact, "有关部门、建设单位", .duty, "事先告知通信主管部门或者项目所在地的相关电信业务经营者，协商通信管线预留和配套设施建设等相关事宜"⟩
theorem rule_4df7a8190f50_12 (e : Evidence) :
    favorable (review check_4df7a8190f50_12 e) ↔ supported check_4df7a8190f50_12 e :=
  review_iff check_4df7a8190f50_12 e
example : tests check_4df7a8190f50_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十五条（节选）　通信基础设施建设项目涉及公路、铁路、河道、航道、水库、桥梁、涵道、城市道路、城市管网、电力管网、城市绿化带等的，建设单位应当与相关所有人、管理人或者使用人协商，依法办理相关手续。
条件履责分支核对
-/
def check_4df7a8190f50_15 : Rule := ⟨"通信基础设施建设项目涉及公路、铁路、河道、航道、水库、桥梁、涵道、城市道路、城市管网、电力管网、城市绿化带等的", .caseFact, "建设单位", .duty, "与相关所有人、管理人或者使用人协商，依法办理相关手续"⟩
theorem rule_4df7a8190f50_15 (e : Evidence) :
    favorable (review check_4df7a8190f50_15 e) ↔ supported check_4df7a8190f50_15 e :=
  review_iff check_4df7a8190f50_15 e
example : tests check_4df7a8190f50_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十三条（节选）　暂停或者终止班线经营的，应当经原许可机关同意，并于暂停或者终止班线经营十日前在班线途经各客运站发布通知。
条件履责分支核对
-/
def check_9086c9792e3b_13 : Rule := ⟨"暂停或者终止班线经营的", .caseFact, "", .duty, "经原许可机关同意，并于暂停或者终止班线经营十日前在班线途经各客运站发布通知"⟩
theorem rule_9086c9792e3b_13 (e : Evidence) :
    favorable (review check_9086c9792e3b_13 e) ↔ supported check_9086c9792e3b_13 e :=
  review_iff check_9086c9792e3b_13 e
example : tests check_9086c9792e3b_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十四条（节选）　县境内或者毗邻县间至少有一端在乡（镇）、行政村的线路，行驶道路经有关部门验收合格且班线的起讫点设置客运站或者固定发车点的，可以开行农村客运班线。
条件授权分支核对
-/
def check_9086c9792e3b_14 : Rule := ⟨"县境内或者毗邻县间至少有一端在乡（镇）、行政村的线路，行驶道路经有关部门验收合格且班线的起讫点设置客运站或者固定发车点的", .caseFact, "", .permission, "开行农村客运班线"⟩
theorem rule_9086c9792e3b_14 (e : Evidence) :
    favorable (review check_9086c9792e3b_14 e) ↔ supported check_9086c9792e3b_14 e :=
  review_iff check_9086c9792e3b_14 e
example : tests check_9086c9792e3b_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第三十三条（节选）　从事道路客运站经营的，应当具备法律、行政法规规定的条件，在取得营业执照后向县级以上人民政府交通运输主管部门或者其他有关部门提出申请，依法取得相应的行政许可。
条件履责分支核对
-/
def check_9086c9792e3b_33 : Rule := ⟨"从事道路客运站经营的", .caseFact, "", .duty, "具备法律、行政法规规定的条件，在取得营业执照后向县级以上人民政府交通运输主管部门或者其他有关部门提出申请，依法取得相应的行政许可"⟩
theorem rule_9086c9792e3b_33 (e : Evidence) :
    favorable (review check_9086c9792e3b_33 e) ↔ supported check_9086c9792e3b_33 e :=
  review_iff check_9086c9792e3b_33 e
example : tests check_9086c9792e3b_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第十七条（节选）　新建、改建高速公路、一级公路或者城市道路中的快速路，需要与铁路交叉的，应当采取立体交叉方式，并优先选择下穿铁路的方案。
条件履责分支核对
-/
def check_643007594580_17 : Rule := ⟨"新建、改建高速公路、一级公路或者城市道路中的快速路，需要与铁路交叉的", .caseFact, "", .duty, "采取立体交叉方式，并优先选择下穿铁路的方案"⟩
theorem rule_643007594580_17 (e : Evidence) :
    favorable (review check_643007594580_17 e) ↔ supported check_643007594580_17 e :=
  review_iff check_643007594580_17 e
example : tests check_643007594580_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十八条（节选）　在铁路线路安全保护区的邻近区域采用彩钢瓦、铁皮、塑料薄膜等轻质材料搭建板房、彩钢棚、塑料大棚和铺设防尘网、防晒网的，其产权人或者管理人应当加强管理，采取必要的安全防护措施，防止因掉落、脱落、飘浮影响铁路运输安全。
条件履责分支核对
-/
def check_643007594580_28 : Rule := ⟨"在铁路线路安全保护区的邻近区域采用彩钢瓦、铁皮、塑料薄膜等轻质材料搭建板房、彩钢棚、塑料大棚和铺设防尘网、防晒网的", .caseFact, "其产权人或者管理人", .duty, "加强管理，采取必要的安全防护措施，防止因掉落、脱落、飘浮影响铁路运输安全"⟩
theorem rule_643007594580_28 (e : Evidence) :
    favorable (review check_643007594580_28 e) ↔ supported check_643007594580_28 e :=
  review_iff check_643007594580_28 e
example : tests check_643007594580_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十条（节选）　铁路线路安全保护区与公路建筑控制区、河道管理范围、水利工程管理和保护范围、航道保护范围或者石油、电力以及其他重要设施保护区重叠的，各相关部门应当建立安全保护沟通协调机制，共同制定安全防护方案，落实安全保护措施。
条件履责分支核对
-/
def check_643007594580_30 : Rule := ⟨"铁路线路安全保护区与公路建筑控制区、河道管理范围、水利工程管理和保护范围、航道保护范围或者石油、电力以及其他重要设施保护区重叠的", .caseFact, "各相关部门", .duty, "建立安全保护沟通协调机制，共同制定安全防护方案，落实安全保护措施"⟩
theorem rule_643007594580_30 (e : Evidence) :
    favorable (review check_643007594580_30 e) ↔ supported check_643007594580_30 e :=
  review_iff check_643007594580_30 e
example : tests check_643007594580_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第二十条（节选）　已经编制完成的城乡规划，不符合风景名胜区总体规划的，应当进行修改和调整。
条件履责分支核对
-/
def check_9e65b85b63f3_20 : Rule := ⟨"已经编制完成的城乡规划，不符合风景名胜区总体规划的", .caseFact, "", .duty, "进行修改和调整"⟩
theorem rule_9e65b85b63f3_20 (e : Evidence) :
    favorable (review check_9e65b85b63f3_20 e) ↔ supported check_9e65b85b63f3_20 e :=
  review_iff check_9e65b85b63f3_20 e
example : tests check_9e65b85b63f3_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五十条（节选）　食品生产企业制定企业标准，其食品安全指标严于食品安全国家标准或者地方标准的，应当报省人民政府卫生健康部门备案。
条件履责分支核对
-/
def check_715ec9a2c2e1_50 : Rule := ⟨"食品生产企业制定企业标准，其食品安全指标严于食品安全国家标准或者地方标准的", .caseFact, "", .duty, "报省人民政府卫生健康部门备案"⟩
theorem rule_715ec9a2c2e1_50 (e : Evidence) :
    favorable (review check_715ec9a2c2e1_50 e) ↔ supported check_715ec9a2c2e1_50 e :=
  review_iff check_715ec9a2c2e1_50 e
example : tests check_715ec9a2c2e1_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五十三条（节选）　食品检验机构接受有关部门、食品生产经营者以及消费者等的委托，对食品、食品添加剂、食品相关产品进行检验时，发现存在严重食品安全问题的，应当立即向有关县级以上人民政府食品安全监督管理、农业农村等部门报告。
条件履责分支核对
-/
def check_715ec9a2c2e1_53 : Rule := ⟨"食品检验机构接受有关部门、食品生产经营者以及消费者等的委托，对食品、食品添加剂、食品相关产品进行检验时，发现存在严重食品安全问题的", .caseFact, "", .duty, "立即向有关县级以上人民政府食品安全监督管理、农业农村等部门报告"⟩
theorem rule_715ec9a2c2e1_53 (e : Evidence) :
    favorable (review check_715ec9a2c2e1_53 e) ↔ supported check_715ec9a2c2e1_53 e :=
  review_iff check_715ec9a2c2e1_53 e
example : tests check_715ec9a2c2e1_53 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第四十六条（节选）　确需利用堤顶兼作公路的，应当报黄河河务部门或者县级以上人民政府水行政主管部门批准，并明确维修养护经费来源和管护主体、责任。
条件履责分支核对
-/
def check_74cfe4940d55_46 : Rule := ⟨"确需利用堤顶兼作公路的", .caseFact, "", .duty, "报黄河河务部门或者县级以上人民政府水行政主管部门批准，并明确维修养护经费来源和管护主体、责任"⟩
theorem rule_74cfe4940d55_46 (e : Evidence) :
    favorable (review check_74cfe4940d55_46 e) ↔ supported check_74cfe4940d55_46 e :=
  review_iff check_74cfe4940d55_46 e
example : tests check_74cfe4940d55_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十八条（节选）　在黄河河道管理范围内设置或者扩大排污口，排污单位在向有管辖权的生态环境主管部门或者黄河流域生态环境监督管理机构申报之前，应当征得黄河河道主管机关同意。
事前履责分支核对
-/
def check_538932b88f87_28 : Rule := ⟨"在黄河河道管理范围内设置或者扩大排污口，排污单位在向有管辖权的生态环境主管部门或者黄河流域生态环境监督管理机构申报之前", .before, "", .duty, "征得黄河河道主管机关同意"⟩
theorem rule_538932b88f87_28 (e : Evidence) :
    favorable (review check_538932b88f87_28 e) ↔ supported check_538932b88f87_28 e :=
  review_iff check_538932b88f87_28 e
example : tests check_538932b88f87_28 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
