import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十六条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决；
条件授权分支核对
-/
def check_7c2358d84109_26 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_7c2358d84109_26 (e : Evidence) :
    favorable (review check_7c2358d84109_26 e) ↔ supported check_7c2358d84109_26 e :=
  review_iff check_7c2358d84109_26 e
example : tests check_7c2358d84109_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第三十五条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_7c2358d84109_35 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_7c2358d84109_35 (e : Evidence) :
    favorable (review check_7c2358d84109_35 e) ↔ supported check_7c2358d84109_35 e :=
  review_iff check_7c2358d84109_35 e
example : tests check_7c2358d84109_35 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第四十条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的，应当提请市人民代表大会审议。
条件履责分支核对
-/
def check_7c2358d84109_40 : Rule := ⟨"地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的", .caseFact, "", .duty, "提请市人民代表大会审议"⟩
theorem rule_7c2358d84109_40 (e : Evidence) :
    favorable (review check_7c2358d84109_40 e) ↔ supported check_7c2358d84109_40 e :=
  review_iff check_7c2358d84109_40 e
example : tests check_7c2358d84109_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第十一条（节选）　物业服务区域划定后确需调整的，应当形成区域调整方案，明确调整后物业服务区域的道路、绿地、共用部位和共用设施设备的使用、维护等，并经相关物业服务区域内业主依法共同决定。
条件履责分支核对
-/
def check_72c390d7a7aa_11 : Rule := ⟨"物业服务区域划定后确需调整的", .caseFact, "", .duty, "形成区域调整方案，明确调整后物业服务区域的道路、绿地、共用部位和共用设施设备的使用、维护等，并经相关物业服务区域内业主依法共同决定"⟩
theorem rule_72c390d7a7aa_11 (e : Evidence) :
    favorable (review check_72c390d7a7aa_11 e) ↔ supported check_72c390d7a7aa_11 e :=
  review_iff check_72c390d7a7aa_11 e
example : tests check_72c390d7a7aa_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第四十七条（节选）　新的物业服务人承接物业时，应当与原物业服务人、业主委员会签订物业承接查验协议，对物业承接查验基本情况、存在问题、解决方法及其时限、权利义务、违约责任等事项作出明确约定。
当时履责分支核对
-/
def check_72c390d7a7aa_47 : Rule := ⟨"新的物业服务人承接物业时", .atEvent, "", .duty, "与原物业服务人、业主委员会签订物业承接查验协议，对物业承接查验基本情况、存在问题、解决方法及其时限、权利义务、违约责任等事项作出明确约定"⟩
theorem rule_72c390d7a7aa_47 (e : Evidence) :
    favorable (review check_72c390d7a7aa_47 e) ↔ supported check_72c390d7a7aa_47 e :=
  review_iff check_72c390d7a7aa_47 e
example : tests check_72c390d7a7aa_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第二十一条（节选）　在饮用水水源保护区划定前已经依法批准设置的建设项目，因饮用水水源保护区划定或者保护区范围调整需要拆除或者关闭，导致所有者或者经营者的合法权益受到损害的，有关人民政府应当依法予以补偿。
条件履责分支核对
-/
def check_bf14dc861168_21 : Rule := ⟨"在饮用水水源保护区划定前已经依法批准设置的建设项目，因饮用水水源保护区划定或者保护区范围调整需要拆除或者关闭，导致所有者或者经营者的合法权益受到损害的", .caseFact, "有关人民政府", .duty, "依法予以补偿"⟩
theorem rule_bf14dc861168_21 (e : Evidence) :
    favorable (review check_bf14dc861168_21 e) ↔ supported check_bf14dc861168_21 e :=
  review_iff check_bf14dc861168_21 e
example : tests check_bf14dc861168_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
