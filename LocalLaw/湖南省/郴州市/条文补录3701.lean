import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十二条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_a4f0c10d137c_22 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a4f0c10d137c_22 (e : Evidence) :
    favorable (review check_a4f0c10d137c_22 e) ↔ supported check_a4f0c10d137c_22 e :=
  review_iff check_a4f0c10d137c_22 e
example : tests check_a4f0c10d137c_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十七条（节选）　地方性法规案中有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和人大代表等方面的意见。
条件履责分支核对
-/
def check_a4f0c10d137c_27 : Rule := ⟨"地方性法规案中有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和人大代表等方面的意见"⟩
theorem rule_a4f0c10d137c_27 (e : Evidence) :
    favorable (review check_a4f0c10d137c_27 e) ↔ supported check_a4f0c10d137c_27 e :=
  review_iff check_a4f0c10d137c_27 e
example : tests check_a4f0c10d137c_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第二十九条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a4f0c10d137c_29 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a4f0c10d137c_29 (e : Evidence) :
    favorable (review check_a4f0c10d137c_29 e) ↔ supported check_a4f0c10d137c_29 e :=
  review_iff check_a4f0c10d137c_29 e
example : tests check_a4f0c10d137c_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_a4f0c10d137c_46 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_a4f0c10d137c_46 (e : Evidence) :
    favorable (review check_a4f0c10d137c_46 e) ↔ supported check_a4f0c10d137c_46 e :=
  review_iff check_a4f0c10d137c_46 e
example : tests check_a4f0c10d137c_46 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十三条（节选）　确因无法满足本地季节性自产瓜果销售场地需求的，市、县（市、区）人民政府城市管理部门经本级人民政府批准后，可以在农贸市场以外的区域划定季节性便民临时销售区，并向社会公布。
事后授权分支核对
-/
def check_c4557adc36ee_23 : Rule := ⟨"确因无法满足本地季节性自产瓜果销售场地需求的，市、县（市、区）人民政府城市管理部门经本级人民政府批准后", .after, "", .permission, "在农贸市场以外的区域划定季节性便民临时销售区，并向社会公布"⟩
theorem rule_c4557adc36ee_23 (e : Evidence) :
    favorable (review check_c4557adc36ee_23 e) ↔ supported check_c4557adc36ee_23 e :=
  review_iff check_c4557adc36ee_23 e
example : tests check_c4557adc36ee_23 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第三十三条（节选）　房屋安全责任人拒绝或者怠于治理危险房屋，危及公共安全的，房屋所在地县（市、区）人民政府应当组织相关部门采取必要的应急排险措施，相关费用由房屋安全责任人承担。
条件履责分支核对
-/
def check_f75dcba1fc6f_33 : Rule := ⟨"房屋安全责任人拒绝或者怠于治理危险房屋，危及公共安全的", .caseFact, "房屋所在地县（市、区）人民政府", .duty, "组织相关部门采取必要的应急排险措施，相关费用由房屋安全责任人承担"⟩
theorem rule_f75dcba1fc6f_33 (e : Evidence) :
    favorable (review check_f75dcba1fc6f_33 e) ↔ supported check_f75dcba1fc6f_33 e :=
  review_iff check_f75dcba1fc6f_33 e
example : tests check_f75dcba1fc6f_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郴州野外用火管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808
原文节选
第四条（节选）　用火结束后，用火单位或者个人应当检查清理火场，严防失火。
事后履责分支核对
-/
def check_195b8d762a95_4 : Rule := ⟨"用火结束后", .after, "用火单位或者个人", .duty, "检查清理火场，严防失火"⟩
theorem rule_195b8d762a95_4 (e : Evidence) :
    favorable (review check_195b8d762a95_4 e) ↔ supported check_195b8d762a95_4 e :=
  review_iff check_195b8d762a95_4 e
example : tests check_195b8d762a95_4 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
