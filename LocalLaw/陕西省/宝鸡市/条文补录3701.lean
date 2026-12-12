import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十五条（节选）　规范性文件存在涉及其他机关备案审查职责范围的共性问题的，备案审查机构可以与其他机关备案审查机构开展联合调研或者联合审查，共同研究提出审查意见和建议。
条件授权分支核对
-/
def check_f87f02e04862_15 : Rule := ⟨"规范性文件存在涉及其他机关备案审查职责范围的共性问题的", .caseFact, "备案审查机构", .permission, "与其他机关备案审查机构开展联合调研或者联合审查，共同研究提出审查意见和建议"⟩
theorem rule_f87f02e04862_15 (e : Evidence) :
    favorable (review check_f87f02e04862_15 e) ↔ supported check_f87f02e04862_15 e :=
  review_iff check_f87f02e04862_15 e
example : tests check_f87f02e04862_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十六条（节选）　对规范性文件进行审查，发现可能与宪法相抵触或者存在合宪性问题的，应当向省人大常委会报告。
条件履责分支核对
-/
def check_f87f02e04862_16 : Rule := ⟨"对规范性文件进行审查，发现可能与宪法相抵触或者存在合宪性问题的", .caseFact, "", .duty, "向省人大常委会报告"⟩
theorem rule_f87f02e04862_16 (e : Evidence) :
    favorable (review check_f87f02e04862_16 e) ↔ supported check_f87f02e04862_16 e :=
  review_iff check_f87f02e04862_16 e
example : tests check_f87f02e04862_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宝鸡市人民代表大会常务委员会规范性文件备案审查实施办法》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971e706e1ade
原文节选
第十七条（节选）　对规范性文件进行审查，发现与党中央的重大决策部署或者与国家的重大改革方向不相符的，应当提出意见。
条件履责分支核对
-/
def check_f87f02e04862_17 : Rule := ⟨"对规范性文件进行审查，发现与党中央的重大决策部署或者与国家的重大改革方向不相符的", .caseFact, "", .duty, "提出意见"⟩
theorem rule_f87f02e04862_17 (e : Evidence) :
    favorable (review check_f87f02e04862_17 e) ↔ supported check_f87f02e04862_17 e :=
  review_iff check_f87f02e04862_17 e
example : tests check_f87f02e04862_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第三十二条（节选）　法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。
条件履责分支核对
-/
def check_b74a5cc24ea3_32 : Rule := ⟨"法规案有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见"⟩
theorem rule_b74a5cc24ea3_32 (e : Evidence) :
    favorable (review check_b74a5cc24ea3_32 e) ↔ supported check_b74a5cc24ea3_32 e :=
  review_iff check_b74a5cc24ea3_32 e
example : tests check_b74a5cc24ea3_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十六条（节选）　餐饮业经营者排放油烟，对建（构）筑物外墙、地面等造成污染的，应当及时清除，并改造排油烟设施。
条件履责分支核对
-/
def check_17caea9dfeb5_16 : Rule := ⟨"餐饮业经营者排放油烟，对建（构）筑物外墙、地面等造成污染的", .caseFact, "", .duty, "及时清除，并改造排油烟设施"⟩
theorem rule_17caea9dfeb5_16 (e : Evidence) :
    favorable (review check_17caea9dfeb5_16 e) ↔ supported check_17caea9dfeb5_16 e :=
  review_iff check_17caea9dfeb5_16 e
example : tests check_17caea9dfeb5_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文节选
第十四条（节选）　因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的，应当依法予以补偿。
条件履责分支核对
-/
def check_5fac70c1f092_14 : Rule := ⟨"因划定或者调整饮用水水源保护区，对保护区内的公民、法人或者其他组织的合法权益造成损失的", .caseFact, "", .duty, "依法予以补偿"⟩
theorem rule_5fac70c1f092_14 (e : Evidence) :
    favorable (review check_5fac70c1f092_14 e) ↔ supported check_5fac70c1f092_14 e :=
  review_iff check_5fac70c1f092_14 e
example : tests check_5fac70c1f092_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
