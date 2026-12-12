import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十一条（节选）　拟提请常务委员会会议审议表决的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d623301e6458_61 : Rule := ⟨"拟提请常务委员会会议审议表决的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d623301e6458_61 (e : Evidence) :
    favorable (review check_d623301e6458_61 e) ↔ supported check_d623301e6458_61 e :=
  review_iff check_d623301e6458_61 e
example : tests check_d623301e6458_61 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七十九条（节选）　市人民代表大会有关专门委员会、常务委员会法制工作机构发现地方性法规和市政府规章内容与法律、行政法规、省级人大及其常委会制定的地方性法规相抵触，或者与现实情况不适应的，应当提出修改或者废止的意见和建议。
条件履责分支核对
-/
def check_d623301e6458_79 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会法制工作机构发现地方性法规和市政府规章内容与法律、行政法规、省级人大及其常委会制定的地方性法规相抵触，或者与现实情况不适应的", .caseFact, "", .duty, "提出修改或者废止的意见和建议"⟩
theorem rule_d623301e6458_79 (e : Evidence) :
    favorable (review check_d623301e6458_79 e) ↔ supported check_d623301e6458_79 e :=
  review_iff check_d623301e6458_79 e
example : tests check_d623301e6458_79 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十五条（节选）　占用公园用地时包含绿地的，建设单位应当就近补偿相应的绿地面积，承担相应的绿化费用。
条件履责分支核对
-/
def check_8541475737e4_15 : Rule := ⟨"占用公园用地时包含绿地的", .caseFact, "建设单位", .duty, "就近补偿相应的绿地面积，承担相应的绿化费用"⟩
theorem rule_8541475737e4_15 (e : Evidence) :
    favorable (review check_8541475737e4_15 e) ↔ supported check_8541475737e4_15 e :=
  review_iff check_8541475737e4_15 e
example : tests check_8541475737e4_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第二十八条（节选）　因特殊需要确需迁移的，应当经市城市绿化行政主管部门审查，并报同级或者上级人民政府批准。
条件履责分支核对
-/
def check_3394170469fc_28 : Rule := ⟨"因特殊需要确需迁移的", .caseFact, "", .duty, "经市城市绿化行政主管部门审查，并报同级或者上级人民政府批准"⟩
theorem rule_3394170469fc_28 (e : Evidence) :
    favorable (review check_3394170469fc_28 e) ↔ supported check_3394170469fc_28 e :=
  review_iff check_3394170469fc_28 e
example : tests check_3394170469fc_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
