import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十二条（节选）　调整事项较为单一或者部分修改、废止的地方性法规案，各方面的意见比较一致的，可以经一次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_f9df89fcc933_42 : Rule := ⟨"调整事项较为单一或者部分修改、废止的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_f9df89fcc933_42 (e : Evidence) :
    favorable (review check_f9df89fcc933_42 e) ↔ supported check_f9df89fcc933_42 e :=
  review_iff check_f9df89fcc933_42 e
example : tests check_f9df89fcc933_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第五十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f9df89fcc933_50 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f9df89fcc933_50 (e : Evidence) :
    favorable (review check_f9df89fcc933_50 e) ↔ supported check_f9df89fcc933_50 e :=
  review_iff check_f9df89fcc933_50 e
example : tests check_f9df89fcc933_50 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第十六条（节选）　发生劳动争议的劳动者一方在十人以上，并有共同请求的，可以推举代表参加调解，代表人数为三至五人。
条件授权分支核对
-/
def check_64ea01b7d744_16 : Rule := ⟨"发生劳动争议的劳动者一方在十人以上，并有共同请求的", .caseFact, "", .permission, "推举代表参加调解，代表人数为三至五人"⟩
theorem rule_64ea01b7d744_16 (e : Evidence) :
    favorable (review check_64ea01b7d744_16 e) ↔ supported check_64ea01b7d744_16 e :=
  review_iff check_64ea01b7d744_16 e
example : tests check_64ea01b7d744_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十八条（节选）　达成调解协议后，一方当事人在协议约定期限内不履行调解协议的，另一方当事人可以依法申请仲裁。
条件授权分支核对
-/
def check_64ea01b7d744_28 : Rule := ⟨"达成调解协议后，一方当事人在协议约定期限内不履行调解协议的", .caseFact, "另一方当事人", .permission, "依法申请仲裁"⟩
theorem rule_64ea01b7d744_28 (e : Evidence) :
    favorable (review check_64ea01b7d744_28 e) ↔ supported check_64ea01b7d744_28 e :=
  review_iff check_64ea01b7d744_28 e
example : tests check_64ea01b7d744_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第二十七条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当按照《辽宁省建设项目选址规划管理办法》的规定，向城乡规划主管部门申请办理选址意见书。
事前履责分支核对
-/
def check_57c46b0142f8_27 : Rule := ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前", .before, "", .duty, "按照《辽宁省建设项目选址规划管理办法》的规定，向城乡规划主管部门申请办理选址意见书"⟩
theorem rule_57c46b0142f8_27 (e : Evidence) :
    favorable (review check_57c46b0142f8_27 e) ↔ supported check_57c46b0142f8_27 e :=
  review_iff check_57c46b0142f8_27 e
example : tests check_57c46b0142f8_27 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第三十二条（节选）　涉及变更规划条件（图则）的，应当按照本条例第二十九条规定执行。
条件履责分支核对
-/
def check_57c46b0142f8_32 : Rule := ⟨"涉及变更规划条件（图则）的", .caseFact, "", .duty, "按照本条例第二十九条规定执行"⟩
theorem rule_57c46b0142f8_32 (e : Evidence) :
    favorable (review check_57c46b0142f8_32 e) ↔ supported check_57c46b0142f8_32 e :=
  review_iff check_57c46b0142f8_32 e
example : tests check_57c46b0142f8_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第三十条（节选）　房产中介服务机构资质和房产中介服务人员资格实行年审制度，凡年审不合格的，不得继续从事房产中介服务。
条件禁令分支核对
-/
def check_0b7d940cc60a_30 : Rule := ⟨"房产中介服务机构资质和房产中介服务人员资格实行年审制度，凡年审不合格的", .caseFact, "", .ban, "继续从事房产中介服务"⟩
theorem rule_0b7d940cc60a_30 (e : Evidence) :
    favorable (review check_0b7d940cc60a_30 e) ↔ supported check_0b7d940cc60a_30 e :=
  review_iff check_0b7d940cc60a_30 e
example : tests check_0b7d940cc60a_30 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十一条（节选）　钢铁、建材、有色金属、石油、化工、焦化、镁质耐火材料工业、燃煤供热等企业生产过程中排放粉尘、硫化物和氮氧化物的，应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。
条件履责分支核对
-/
def check_61235a447140_21 : Rule := ⟨"钢铁、建材、有色金属、石油、化工、焦化、镁质耐火材料工业、燃煤供热等企业生产过程中排放粉尘、硫化物和氮氧化物的", .caseFact, "", .duty, "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施"⟩
theorem rule_61235a447140_21 (e : Evidence) :
    favorable (review check_61235a447140_21 e) ↔ supported check_61235a447140_21 e :=
  review_iff check_61235a447140_21 e
example : tests check_61235a447140_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第十二条（节选）　建设项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，或者未经原审批部门重新审核同意的，建设单位不得开工建设。
条件禁令分支核对
-/
def check_d40a66d9fc36_12 : Rule := ⟨"建设项目的生态环境影响报告书、生态环境影响报告表未依法经审批部门审查或者审查后未予批准的，或者未经原审批部门重新审核同意的", .caseFact, "建设单位", .ban, "开工建设"⟩
theorem rule_d40a66d9fc36_12 (e : Evidence) :
    favorable (review check_d40a66d9fc36_12 e) ↔ supported check_d40a66d9fc36_12 e :=
  review_iff check_d40a66d9fc36_12 e
example : tests check_d40a66d9fc36_12 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第二十四条（节选）　有关高新区改革、发展的重大决策事项，涉及高新区组织和个人利益的，决策机关应当举行听证。
条件履责分支核对
-/
def check_6d29969ce931_24 : Rule := ⟨"有关高新区改革、发展的重大决策事项，涉及高新区组织和个人利益的", .caseFact, "决策机关", .duty, "举行听证"⟩
theorem rule_6d29969ce931_24 (e : Evidence) :
    favorable (review check_6d29969ce931_24 e) ↔ supported check_6d29969ce931_24 e :=
  review_iff check_6d29969ce931_24 e
example : tests check_6d29969ce931_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
