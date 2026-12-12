import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第三十三条（节选）　法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_38e1a8e9af7a_33 : Rule := ⟨"法规案有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见"⟩
theorem rule_38e1a8e9af7a_33 (e : Evidence) :
    favorable (review check_38e1a8e9af7a_33 e) ↔ supported check_38e1a8e9af7a_33 e :=
  review_iff check_38e1a8e9af7a_33 e
example : tests check_38e1a8e9af7a_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十六条（节选）　实行政府定价或者政府指导价的，应当综合考虑建设运营成本、市场供求、社会承受能力等因素，依法确定差别化、阶梯式收费标准，并向社会公布实施。
条件履责分支核对
-/
def check_81c89f070323_26 : Rule := ⟨"实行政府定价或者政府指导价的", .caseFact, "", .duty, "综合考虑建设运营成本、市场供求、社会承受能力等因素，依法确定差别化、阶梯式收费标准，并向社会公布实施"⟩
theorem rule_81c89f070323_26 (e : Evidence) :
    favorable (review check_81c89f070323_26 e) ↔ supported check_81c89f070323_26 e :=
  review_iff check_81c89f070323_26 e
example : tests check_81c89f070323_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
