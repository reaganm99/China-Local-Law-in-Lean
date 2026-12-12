import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第二十九条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_1085f4ddfce7_29 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_1085f4ddfce7_29 (e : Evidence) :
    favorable (review check_1085f4ddfce7_29 e) ↔ supported check_1085f4ddfce7_29 e :=
  review_iff check_1085f4ddfce7_29 e
example : tests check_1085f4ddfce7_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_1085f4ddfce7_47 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_1085f4ddfce7_47 (e : Evidence) :
    favorable (review check_1085f4ddfce7_47 e) ↔ supported check_1085f4ddfce7_47 e :=
  review_iff check_1085f4ddfce7_47 e
example : tests check_1085f4ddfce7_47 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第十条（节选）　物业服务企业在管理区域范围内发现违法建设的，应当予以制止，并及时向查处部门、乡（镇）人民政府或者街道办事处报告。
条件履责分支核对
-/
def check_bb257f50462f_10 : Rule := ⟨"物业服务企业在管理区域范围内发现违法建设的", .caseFact, "", .duty, "予以制止，并及时向查处部门、乡（镇）人民政府或者街道办事处报告"⟩
theorem rule_bb257f50462f_10 (e : Evidence) :
    favorable (review check_bb257f50462f_10 e) ↔ supported check_bb257f50462f_10 e :=
  review_iff check_bb257f50462f_10 e
example : tests check_bb257f50462f_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
