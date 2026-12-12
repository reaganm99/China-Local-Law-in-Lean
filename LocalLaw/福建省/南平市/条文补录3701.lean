import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会有关工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_650a97aa7304_39 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会有关工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_650a97aa7304_39 (e : Evidence) :
    favorable (review check_650a97aa7304_39 e) ↔ supported check_650a97aa7304_39 e :=
  review_iff check_650a97aa7304_39 e
example : tests check_650a97aa7304_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十六条（节选）　业主大会成立后，需要调整收费标准的，建设单位应当与业主大会根据议价规则，按照公平、合理的原则协商，并向所在地的县级房屋行政管理部门备案。
条件履责分支核对
-/
def check_c885bab9d078_26 : Rule := ⟨"业主大会成立后，需要调整收费标准的", .caseFact, "建设单位", .duty, "与业主大会根据议价规则，按照公平、合理的原则协商，并向所在地的县级房屋行政管理部门备案"⟩
theorem rule_c885bab9d078_26 (e : Evidence) :
    favorable (review check_c885bab9d078_26 e) ↔ supported check_c885bab9d078_26 e :=
  review_iff check_c885bab9d078_26 e
example : tests check_c885bab9d078_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十条（节选）　自然资源、住房和城乡建设、交通运输、水利、城市管理等部门在编制或者修编城市控制性详细规划、修建性详细规划以及道路、绿地、水系、排水防涝、绿色建筑等专项规划时，应当与海绵城市专项规划充分衔接，落实海绵城市建设内容和有关控制指标。
当时履责分支核对
-/
def check_fe51e9f285c0_10 : Rule := ⟨"自然资源、住房和城乡建设、交通运输、水利、城市管理等部门在编制或者修编城市控制性详细规划、修建性详细规划以及道路、绿地、水系、排水防涝、绿色建筑等专项规划时", .atEvent, "", .duty, "与海绵城市专项规划充分衔接，落实海绵城市建设内容和有关控制指标"⟩
theorem rule_fe51e9f285c0_10 (e : Evidence) :
    favorable (review check_fe51e9f285c0_10 e) ↔ supported check_fe51e9f285c0_10 e :=
  review_iff check_fe51e9f285c0_10 e
example : tests check_fe51e9f285c0_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十三条（节选）　饮用水取水口遭到损毁，取水能力降低或者无法实施取水以及可能造成污染的，市、县级人民政府应当组织力量抢修，或者重新设置取水口，保障取水规模和取水安全。
条件履责分支核对
-/
def check_a11bec652210_23 : Rule := ⟨"饮用水取水口遭到损毁，取水能力降低或者无法实施取水以及可能造成污染的", .caseFact, "市、县级人民政府", .duty, "组织力量抢修，或者重新设置取水口，保障取水规模和取水安全"⟩
theorem rule_a11bec652210_23 (e : Evidence) :
    favorable (review check_a11bec652210_23 e) ↔ supported check_a11bec652210_23 e :=
  review_iff check_a11bec652210_23 e
example : tests check_a11bec652210_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
