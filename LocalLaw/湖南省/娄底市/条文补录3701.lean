import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十二条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_c7b1e84ae1de_22 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_c7b1e84ae1de_22 (e : Evidence) :
    favorable (review check_c7b1e84ae1de_22 e) ↔ supported check_c7b1e84ae1de_22 e :=
  review_iff check_c7b1e84ae1de_22 e
example : tests check_c7b1e84ae1de_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十七条（节选）　地方性法规案中有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和人大代表等方面的意见。
条件履责分支核对
-/
def check_c7b1e84ae1de_27 : Rule := ⟨"地方性法规案中有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和人大代表等方面的意见"⟩
theorem rule_c7b1e84ae1de_27 (e : Evidence) :
    favorable (review check_c7b1e84ae1de_27 e) ↔ supported check_c7b1e84ae1de_27 e :=
  review_iff check_c7b1e84ae1de_27 e
example : tests check_c7b1e84ae1de_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第二十九条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c7b1e84ae1de_29 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c7b1e84ae1de_29 (e : Evidence) :
    favorable (review check_c7b1e84ae1de_29 e) ↔ supported check_c7b1e84ae1de_29 e :=
  review_iff check_c7b1e84ae1de_29 e
example : tests check_c7b1e84ae1de_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_c7b1e84ae1de_46 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_c7b1e84ae1de_46 (e : Evidence) :
    favorable (review check_c7b1e84ae1de_46 e) ↔ supported check_c7b1e84ae1de_46 e :=
  review_iff check_c7b1e84ae1de_46 e
example : tests check_c7b1e84ae1de_46 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第十一条（节选）　村民建设住房，尽量不占用耕地，确需占用耕地的，县（市、区）人民政府应当按照国家占用耕地补偿制度组织落实耕地补充措施。
条件履责分支核对
-/
def check_a48e59a5e5f7_11 : Rule := ⟨"村民建设住房，尽量不占用耕地，确需占用耕地的", .caseFact, "县（市、区）人民政府", .duty, "按照国家占用耕地补偿制度组织落实耕地补充措施"⟩
theorem rule_a48e59a5e5f7_11 (e : Evidence) :
    favorable (review check_a48e59a5e5f7_11 e) ↔ supported check_a48e59a5e5f7_11 e :=
  review_iff check_a48e59a5e5f7_11 e
example : tests check_a48e59a5e5f7_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第二十四条（节选）　对已建小水电工程，不符合生态保护要求的，市、资江流域县（市）人民政府应当组织分类整改或者采取措施逐步退出。
条件履责分支核对
-/
def check_38abec50d712_24 : Rule := ⟨"对已建小水电工程，不符合生态保护要求的", .caseFact, "市、资江流域县（市）人民政府", .duty, "组织分类整改或者采取措施逐步退出"⟩
theorem rule_38abec50d712_24 (e : Evidence) :
    favorable (review check_38abec50d712_24 e) ↔ supported check_38abec50d712_24 e :=
  review_iff check_38abec50d712_24 e
example : tests check_38abec50d712_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
