import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十八条（节选）　拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a43a4efdddf9_38 : Rule := ⟨"拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a43a4efdddf9_38 (e : Evidence) :
    favorable (review check_a43a4efdddf9_38 e) ↔ supported check_a43a4efdddf9_38 e :=
  review_iff check_a43a4efdddf9_38 e
example : tests check_a43a4efdddf9_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第五十九条（节选）　常务委员会对报请批准的自治条例和单行条例，经审查认为符合法律或者行政法规的基本原则，符合宪法、民族区域自治法的规定以及其他法律、行政法规对民族自治地方作出的专门规定的，应当予以批准。
条件履责分支核对
-/
def check_a43a4efdddf9_59 : Rule := ⟨"常务委员会对报请批准的自治条例和单行条例，经审查认为符合法律或者行政法规的基本原则，符合宪法、民族区域自治法的规定以及其他法律、行政法规对民族自治地方作出的专门规定的", .caseFact, "", .duty, "予以批准"⟩
theorem rule_a43a4efdddf9_59 (e : Evidence) :
    favorable (review check_a43a4efdddf9_59 e) ↔ supported check_a43a4efdddf9_59 e :=
  review_iff check_a43a4efdddf9_59 e
example : tests check_a43a4efdddf9_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第六十七条（节选）　列入自治区人民代表大会及其常务委员会会议议程的法规案和列入常务委员会会议议程的报请批准的地方性法规、自治条例和单行条例，在交付表决前，提案人或者报请机关要求撤回的，应当说明理由，分别经主席团、主任会议同意并分别向大会会议、常务委员会会议报告，对该法规案和报请批准的地方性法规、自治条例和单行条例的审议即行终止。
条件履责分支核对
-/
def check_a43a4efdddf9_67 : Rule := ⟨"列入自治区人民代表大会及其常务委员会会议议程的法规案和列入常务委员会会议议程的报请批准的地方性法规、自治条例和单行条例，在交付表决前，提案人或者报请机关要求撤回的", .caseFact, "", .duty, "说明理由，分别经主席团、主任会议同意并分别向大会会议、常务委员会会议报告，对该法规案和报请批准的地方性法规、自治条例和单行条例的审议即行终止"⟩
theorem rule_a43a4efdddf9_67 (e : Evidence) :
    favorable (review check_a43a4efdddf9_67 e) ↔ supported check_a43a4efdddf9_67 e :=
  review_iff check_a43a4efdddf9_67 e
example : tests check_a43a4efdddf9_67 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十四条（节选）　自治区人民代表大会举行会议时，自治区人民代表大会常务委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院向会议提出的工作报告，经会议审议后，应当作出相应的决议。
事后履责分支核对
-/
def check_f8fbae7d799a_34 : Rule := ⟨"自治区人民代表大会举行会议时，自治区人民代表大会常务委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院向会议提出的工作报告，经会议审议后", .after, "", .duty, "作出相应的决议"⟩
theorem rule_f8fbae7d799a_34 (e : Evidence) :
    favorable (review check_f8fbae7d799a_34 e) ↔ supported check_f8fbae7d799a_34 e :=
  review_iff check_f8fbae7d799a_34 e
example : tests check_f8fbae7d799a_34 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十五条（节选）　自治区人民代表大会会议举行的三十日前，自治区人民政府有关部门应当将自治区国民经济和社会发展计划及计划执行情况、自治区预算及预算执行情况的主要内容提交自治区人民代表大会财政经济委员会进行初步审查。
事前履责分支核对
-/
def check_f8fbae7d799a_35 : Rule := ⟨"自治区人民代表大会会议举行的三十日前", .before, "自治区人民政府有关部门", .duty, "将自治区国民经济和社会发展计划及计划执行情况、自治区预算及预算执行情况的主要内容提交自治区人民代表大会财政经济委员会进行初步审查"⟩
theorem rule_f8fbae7d799a_35 (e : Evidence) :
    favorable (review check_f8fbae7d799a_35 e) ↔ supported check_f8fbae7d799a_35 e :=
  review_iff check_f8fbae7d799a_35 e
example : tests check_f8fbae7d799a_35 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第四十八条（节选）　各代表团全体会议审议议案和有关报告时，有关部门应当派负责人员到会，听取意见，对代表提出的询问作出说明。
当时履责分支核对
-/
def check_f8fbae7d799a_48 : Rule := ⟨"各代表团全体会议审议议案和有关报告时", .atEvent, "有关部门", .duty, "派负责人员到会，听取意见，对代表提出的询问作出说明"⟩
theorem rule_f8fbae7d799a_48 (e : Evidence) :
    favorable (review check_f8fbae7d799a_48 e) ↔ supported check_f8fbae7d799a_48 e :=
  review_iff check_f8fbae7d799a_48 e
example : tests check_f8fbae7d799a_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十八条（节选）　调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
条件履责分支核对
-/
def check_ddd6bba47abd_38 : Rule := ⟨"调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的", .caseFact, "", .duty, "终止调解，并如实记载调解终止理由"⟩
theorem rule_ddd6bba47abd_38 (e : Evidence) :
    favorable (review check_ddd6bba47abd_38 e) ↔ supported check_ddd6bba47abd_38 e :=
  review_iff check_ddd6bba47abd_38 e
example : tests check_ddd6bba47abd_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
