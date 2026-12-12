import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四十八条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_90be3d8a3bbb_48 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_90be3d8a3bbb_48 (e : Evidence) :
    favorable (review check_90be3d8a3bbb_48 e) ↔ supported check_90be3d8a3bbb_48 e :=
  review_iff check_90be3d8a3bbb_48 e
example : tests check_90be3d8a3bbb_48 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第六十九条（节选）　国家机关、社会团体、企业事业组织以及公民发现本市的地方性法规的内容与法律、行政法规、本省的地方性法规相抵触的，或者与本市相关地方性法规不协调的，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_90be3d8a3bbb_69 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现本市的地方性法规的内容与法律、行政法规、本省的地方性法规相抵触的，或者与本市相关地方性法规不协调的，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_90be3d8a3bbb_69 (e : Evidence) :
    favorable (review check_90be3d8a3bbb_69 e) ↔ supported check_90be3d8a3bbb_69 e :=
  review_iff check_90be3d8a3bbb_69 e
example : tests check_90be3d8a3bbb_69 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第二十五条（节选）　因客观原因未能选举产生业主委员会或者业主委员会委员人数不足总数的二分之一的，新一届业主委员会产生之前，可以由物业所在地的居（村）民委员会在街道办事处、乡（镇）人民政府的指导和监督下，代行业主委员会的职责。
事前授权分支核对
-/
def check_1e496df3e292_25 : Rule := ⟨"因客观原因未能选举产生业主委员会或者业主委员会委员人数不足总数的二分之一的，新一届业主委员会产生之前", .before, "", .permission, "由物业所在地的居（村）民委员会在街道办事处、乡（镇）人民政府的指导和监督下，代行业主委员会的职责"⟩
theorem rule_1e496df3e292_25 (e : Evidence) :
    favorable (review check_1e496df3e292_25 e) ↔ supported check_1e496df3e292_25 e :=
  review_iff check_1e496df3e292_25 e
example : tests check_1e496df3e292_25 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
