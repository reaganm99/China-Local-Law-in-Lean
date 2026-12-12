import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_93fd6904b1ab_43 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_93fd6904b1ab_43 (e : Evidence) :
    favorable (review check_93fd6904b1ab_43 e) ↔ supported check_93fd6904b1ab_43 e :=
  review_iff check_93fd6904b1ab_43 e
example : tests check_93fd6904b1ab_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十四条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由。
条件履责分支核对
-/
def check_93fd6904b1ab_44 : Rule := ⟨"列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的", .caseFact, "", .duty, "说明理由"⟩
theorem rule_93fd6904b1ab_44 (e : Evidence) :
    favorable (review check_93fd6904b1ab_44 e) ↔ supported check_93fd6904b1ab_44 e :=
  review_iff check_93fd6904b1ab_44 e
example : tests check_93fd6904b1ab_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第四十七条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧的，可以搁置审议该法规案。
条件授权分支核对
-/
def check_93fd6904b1ab_47 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧的", .caseFact, "", .permission, "搁置审议该法规案"⟩
theorem rule_93fd6904b1ab_47 (e : Evidence) :
    favorable (review check_93fd6904b1ab_47 e) ↔ supported check_93fd6904b1ab_47 e :=
  review_iff check_93fd6904b1ab_47 e
example : tests check_93fd6904b1ab_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第五十八条（节选）　常务委员会会议在审议法规解释草案中，发现需要对被提请解释的法规进行修改的，应当终止法规解释草案的审议，按照立法程序修改。
条件履责分支核对
-/
def check_93fd6904b1ab_58 : Rule := ⟨"常务委员会会议在审议法规解释草案中，发现需要对被提请解释的法规进行修改的", .caseFact, "", .duty, "终止法规解释草案的审议，按照立法程序修改"⟩
theorem rule_93fd6904b1ab_58 (e : Evidence) :
    favorable (review check_93fd6904b1ab_58 e) ↔ supported check_93fd6904b1ab_58 e :=
  review_iff check_93fd6904b1ab_58 e
example : tests check_93fd6904b1ab_58 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第三十一条（节选）　已经种植的，应当逐步改造，恢复为地带性常绿阔叶林，提高森林涵养水源和保持水土的能力。
条件履责分支核对
-/
def check_1a86ba00de2b_31 : Rule := ⟨"已经种植的", .caseFact, "", .duty, "逐步改造，恢复为地带性常绿阔叶林，提高森林涵养水源和保持水土的能力"⟩
theorem rule_1a86ba00de2b_31 (e : Evidence) :
    favorable (review check_1a86ba00de2b_31 e) ↔ supported check_1a86ba00de2b_31 e :=
  review_iff check_1a86ba00de2b_31 e
example : tests check_1a86ba00de2b_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十七条（节选）　行政执法监督机构在实施行政执法监督过程中，认为监督事项需要听证的，或者当事人要求听证且行政执法监督机构认为有必要的，应当举行听证。
条件履责分支核对
-/
def check_b08768e9fe3f_27 : Rule := ⟨"行政执法监督机构在实施行政执法监督过程中，认为监督事项需要听证的，或者当事人要求听证且行政执法监督机构认为有必要的", .caseFact, "", .duty, "举行听证"⟩
theorem rule_b08768e9fe3f_27 (e : Evidence) :
    favorable (review check_b08768e9fe3f_27 e) ↔ supported check_b08768e9fe3f_27 e :=
  review_iff check_b08768e9fe3f_27 e
example : tests check_b08768e9fe3f_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三十一条（节选）　对于下级行政执法监督机关管辖的行政执法监督事项，上级行政执法监督机关认为有必要的，可以直接办理。
条件授权分支核对
-/
def check_b08768e9fe3f_31 : Rule := ⟨"对于下级行政执法监督机关管辖的行政执法监督事项，上级行政执法监督机关认为有必要的", .caseFact, "", .permission, "直接办理"⟩
theorem rule_b08768e9fe3f_31 (e : Evidence) :
    favorable (review check_b08768e9fe3f_31 e) ↔ supported check_b08768e9fe3f_31 e :=
  review_iff check_b08768e9fe3f_31 e
example : tests check_b08768e9fe3f_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第二十九条（节选）　供电企业对用户的窃电行为认定错误的，应当向用户赔礼道歉，为其恢复名誉，并赔偿因错误行为给用户造成的经济损失。
条件履责分支核对
-/
def check_a2babab9d3f5_29 : Rule := ⟨"供电企业对用户的窃电行为认定错误的", .caseFact, "", .duty, "向用户赔礼道歉，为其恢复名誉，并赔偿因错误行为给用户造成的经济损失"⟩
theorem rule_a2babab9d3f5_29 (e : Evidence) :
    favorable (review check_a2babab9d3f5_29 e) ↔ supported check_a2babab9d3f5_29 e :=
  review_iff check_a2babab9d3f5_29 e
example : tests check_a2babab9d3f5_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
