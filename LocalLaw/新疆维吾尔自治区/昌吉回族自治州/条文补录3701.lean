import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第四十条（节选）　拟提请常务委员会会议审议通过的法规案，在监察和法制委员会提出审议结果报告前，法制工作机构可以对法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_5618bb46c001_40 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在监察和法制委员会提出审议结果报告前", .before, "法制工作机构", .permission, "对法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_5618bb46c001_40 (e : Evidence) :
    favorable (review check_5618bb46c001_40 e) ↔ supported check_5618bb46c001_40 e :=
  review_iff check_5618bb46c001_40 e
example : tests check_5618bb46c001_40 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十七条（节选）　自治州国民经济和社会发展计划、本级预算经自治州人民代表大会批准后，在执行过程中需要作出部分调整的，自治州人民政府应当将调整方案提请自治州人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_6c7a4130b23d_47 : Rule := ⟨"自治州国民经济和社会发展计划、本级预算经自治州人民代表大会批准后，在执行过程中需要作出部分调整的", .caseFact, "自治州人民政府", .duty, "将调整方案提请自治州人民代表大会常务委员会审查和批准"⟩
theorem rule_6c7a4130b23d_47 (e : Evidence) :
    favorable (review check_6c7a4130b23d_47 e) ↔ supported check_6c7a4130b23d_47 e :=
  review_iff check_6c7a4130b23d_47 e
example : tests check_6c7a4130b23d_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十六条（节选）　城市、镇规划区的建设项目，建设单位或者个人在取得建设用地使用权批准文件或者土地使用权证书后，应当向县（市）城乡规划主管部门申请核发建设工程规划许可证。
事后履责分支核对
-/
def check_da8b8b846083_26 : Rule := ⟨"城市、镇规划区的建设项目，建设单位或者个人在取得建设用地使用权批准文件或者土地使用权证书后", .after, "", .duty, "向县（市）城乡规划主管部门申请核发建设工程规划许可证"⟩
theorem rule_da8b8b846083_26 (e : Evidence) :
    favorable (review check_da8b8b846083_26 e) ↔ supported check_da8b8b846083_26 e :=
  review_iff check_da8b8b846083_26 e
example : tests check_da8b8b846083_26 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第二十七条（节选）　城市、镇规划区内的重要建筑或者重要地块的建设工程，城乡规划主管部门在对规划许可审查时，应当由本级城乡规划委员会组织专家论证，征询有关单位和公众的意见。
当时履责分支核对
-/
def check_da8b8b846083_27 : Rule := ⟨"城市、镇规划区内的重要建筑或者重要地块的建设工程，城乡规划主管部门在对规划许可审查时", .atEvent, "", .duty, "由本级城乡规划委员会组织专家论证，征询有关单位和公众的意见"⟩
theorem rule_da8b8b846083_27 (e : Evidence) :
    favorable (review check_da8b8b846083_27 e) ↔ supported check_da8b8b846083_27 e :=
  review_iff check_da8b8b846083_27 e
example : tests check_da8b8b846083_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
