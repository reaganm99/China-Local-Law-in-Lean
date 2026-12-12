import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十九条（节选）　国民经济和社会发展计划、预算经自治区人民代表大会批准后，在执行中需要作部分调整的，自治区人民政府应当将调整方案提请自治区人民代表大会常务委员会审查、批准。
条件履责分支核对
-/
def check_b0c84ee8f95e_39 : Rule := ⟨"国民经济和社会发展计划、预算经自治区人民代表大会批准后，在执行中需要作部分调整的", .caseFact, "自治区人民政府", .duty, "将调整方案提请自治区人民代表大会常务委员会审查、批准"⟩
theorem rule_b0c84ee8f95e_39 (e : Evidence) :
    favorable (review check_b0c84ee8f95e_39 e) ↔ supported check_b0c84ee8f95e_39 e :=
  review_iff check_b0c84ee8f95e_39 e
example : tests check_b0c84ee8f95e_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0c4bde179be1_42 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0c4bde179be1_42 (e : Evidence) :
    favorable (review check_0c4bde179be1_42 e) ↔ supported check_0c4bde179be1_42 e :=
  review_iff check_0c4bde179be1_42 e
example : tests check_0c4bde179be1_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十六条（节选）　县级以上人民政府食品安全监督管理部门根据需要对食品检验机构进行监督评价，发现存在检验能力缺陷或者有重大检验质量问题的，应当解除委托并向认定其资质的主管部门或者机构进行通报。
条件履责分支核对
-/
def check_17b6ffb4d880_56 : Rule := ⟨"县级以上人民政府食品安全监督管理部门根据需要对食品检验机构进行监督评价，发现存在检验能力缺陷或者有重大检验质量问题的", .caseFact, "", .duty, "解除委托并向认定其资质的主管部门或者机构进行通报"⟩
theorem rule_17b6ffb4d880_56 (e : Evidence) :
    favorable (review check_17b6ffb4d880_56 e) ↔ supported check_17b6ffb4d880_56 e :=
  review_iff check_17b6ffb4d880_56 e
example : tests check_17b6ffb4d880_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第六十一条（节选）　县级以上人民政府未履行食品安全职责，未及时消除区域性重大食品安全隐患的，上级人民政府应当对其主要负责人进行责任约谈。
条件履责分支核对
-/
def check_17b6ffb4d880_61 : Rule := ⟨"县级以上人民政府未履行食品安全职责，未及时消除区域性重大食品安全隐患的", .caseFact, "上级人民政府", .duty, "对其主要负责人进行责任约谈"⟩
theorem rule_17b6ffb4d880_61 (e : Evidence) :
    favorable (review check_17b6ffb4d880_61 e) ↔ supported check_17b6ffb4d880_61 e :=
  review_iff check_17b6ffb4d880_61 e
example : tests check_17b6ffb4d880_61 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
