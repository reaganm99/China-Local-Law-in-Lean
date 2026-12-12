import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_2655412843ea_38 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_2655412843ea_38 (e : Evidence) :
    favorable (review check_2655412843ea_38 e) ↔ supported check_2655412843ea_38 e :=
  review_iff check_2655412843ea_38 e
example : tests check_2655412843ea_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第四十六条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_2655412843ea_46 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_2655412843ea_46 (e : Evidence) :
    favorable (review check_2655412843ea_46 e) ↔ supported check_2655412843ea_46 e :=
  review_iff check_2655412843ea_46 e
example : tests check_2655412843ea_46 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第八十三条（节选）　经立法后评估认为需要对地方性法规进行修改、废止的，可以由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案。
条件授权分支核对
-/
def check_2655412843ea_83 : Rule := ⟨"经立法后评估认为需要对地方性法规进行修改、废止的", .caseFact, "", .permission, "由有提案权的提案人依照法定程序向市人民代表大会或者常务委员会提出修改、废止的议案"⟩
theorem rule_2655412843ea_83 (e : Evidence) :
    favorable (review check_2655412843ea_83 e) ↔ supported check_2655412843ea_83 e :=
  review_iff check_2655412843ea_83 e
example : tests check_2655412843ea_83 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第九条（节选）　企业事业单位和其他经营管理者等安装使用空调器、冷却塔、风机、发电机、水泵、油烟净化器、变压器、锅炉、装卸设备、压面机、粉碎机、数据存储与计算设备等可能产生社会生活噪声污染的设备、设施的，应当采取优化布局、集中排放等措施，防止、减轻噪声污染。
条件履责分支核对
-/
def check_f9203c805ef7_9 : Rule := ⟨"企业事业单位和其他经营管理者等安装使用空调器、冷却塔、风机、发电机、水泵、油烟净化器、变压器、锅炉、装卸设备、压面机、粉碎机、数据存储与计算设备等可能产生社会生活噪声污染的设备、设施的", .caseFact, "", .duty, "采取优化布局、集中排放等措施，防止、减轻噪声污染"⟩
theorem rule_f9203c805ef7_9 (e : Evidence) :
    favorable (review check_f9203c805ef7_9 e) ↔ supported check_f9203c805ef7_9 e :=
  review_iff check_f9203c805ef7_9 e
example : tests check_f9203c805ef7_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第十五条（节选）　居民在家庭场所使用家用电器、乐器或者进行娱乐、体育锻炼以及其他活动时，应当控制音量和采取其他有效措施，防止产生噪声污染干扰他人正常生活。
当时履责分支核对
-/
def check_f9203c805ef7_15 : Rule := ⟨"居民在家庭场所使用家用电器、乐器或者进行娱乐、体育锻炼以及其他活动时", .atEvent, "", .duty, "控制音量和采取其他有效措施，防止产生噪声污染干扰他人正常生活"⟩
theorem rule_f9203c805ef7_15 (e : Evidence) :
    favorable (review check_f9203c805ef7_15 e) ↔ supported check_f9203c805ef7_15 e :=
  review_iff check_f9203c805ef7_15 e
example : tests check_f9203c805ef7_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第十六条（节选）　从事动物经营活动或者家庭饲养动物的，应当采取有效措施，尽量避免动物噪声干扰周边居民的正常生活。
条件履责分支核对
-/
def check_f9203c805ef7_16 : Rule := ⟨"从事动物经营活动或者家庭饲养动物的", .caseFact, "", .duty, "采取有效措施，尽量避免动物噪声干扰周边居民的正常生活"⟩
theorem rule_f9203c805ef7_16 (e : Evidence) :
    favorable (review check_f9203c805ef7_16 e) ↔ supported check_f9203c805ef7_16 e :=
  review_iff check_f9203c805ef7_16 e
example : tests check_f9203c805ef7_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
