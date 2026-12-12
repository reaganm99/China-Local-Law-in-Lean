import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十三条（节选）　有关专门委员会审议地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_03071e0ac407_43 : Rule := ⟨"有关专门委员会审议地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_03071e0ac407_43 (e : Evidence) :
    favorable (review check_03071e0ac407_43 e) ↔ supported check_03071e0ac407_43 e :=
  review_iff check_03071e0ac407_43 e
example : tests check_03071e0ac407_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四十六条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_03071e0ac407_46 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_03071e0ac407_46 (e : Evidence) :
    favorable (review check_03071e0ac407_46 e) ↔ supported check_03071e0ac407_46 e :=
  review_iff check_03071e0ac407_46 e
example : tests check_03071e0ac407_46 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第五十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估。
事前授权分支核对
-/
def check_03071e0ac407_59 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估"⟩
theorem rule_03071e0ac407_59 (e : Evidence) :
    favorable (review check_03071e0ac407_59 e) ↔ supported check_03071e0ac407_59 e :=
  review_iff check_03071e0ac407_59 e
example : tests check_03071e0ac407_59 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第十三条（节选）　因违反本条例规定造成历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑损害或者存在损害风险，致使国家利益或者社会公共利益受到侵害的，检察机关可以依法提起公益诉讼。
条件授权分支核对
-/
def check_c36883064121_13 : Rule := ⟨"因违反本条例规定造成历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑损害或者存在损害风险，致使国家利益或者社会公共利益受到侵害的", .caseFact, "检察机关", .permission, "依法提起公益诉讼"⟩
theorem rule_c36883064121_13 (e : Evidence) :
    favorable (review check_c36883064121_13 e) ↔ supported check_c36883064121_13 e :=
  review_iff check_c36883064121_13 e
example : tests check_c36883064121_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第三十五条（节选）　本市辖区内的旅游景点属于利用公共资源建设的，景区管理机构应当明示优惠政策，按照国家的规定对残疾人、老年人、未成年人、现役军人、教师、高校学生以及其他符合条件的旅游者实行门票减免。
条件履责分支核对
-/
def check_2b4f352f131a_35 : Rule := ⟨"本市辖区内的旅游景点属于利用公共资源建设的", .caseFact, "景区管理机构", .duty, "明示优惠政策，按照国家的规定对残疾人、老年人、未成年人、现役军人、教师、高校学生以及其他符合条件的旅游者实行门票减免"⟩
theorem rule_2b4f352f131a_35 (e : Evidence) :
    favorable (review check_2b4f352f131a_35 e) ↔ supported check_2b4f352f131a_35 e :=
  review_iff check_2b4f352f131a_35 e
example : tests check_2b4f352f131a_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第十六条（节选）　电力设施建设项目涉及征地的，征地公告发布前已有的林木和建筑物、构筑物，需要修剪、砍伐或者拆除的，电力设施建设单位应当与产权人协商，按照相关标准给予一次性补偿，并依法办理相关手续。
条件履责分支核对
-/
def check_741c424fed92_16 : Rule := ⟨"电力设施建设项目涉及征地的，征地公告发布前已有的林木和建筑物、构筑物，需要修剪、砍伐或者拆除的", .caseFact, "电力设施建设单位", .duty, "与产权人协商，按照相关标准给予一次性补偿，并依法办理相关手续"⟩
theorem rule_741c424fed92_16 (e : Evidence) :
    favorable (review check_741c424fed92_16 e) ↔ supported check_741c424fed92_16 e :=
  review_iff check_741c424fed92_16 e
example : tests check_741c424fed92_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第二十七条（节选）　拒不排除的，电力设施产权人可以予以修剪或者砍伐，并不予补偿。
条件授权分支核对
-/
def check_741c424fed92_27 : Rule := ⟨"拒不排除的", .caseFact, "电力设施产权人", .permission, "予以修剪或者砍伐，并不予补偿"⟩
theorem rule_741c424fed92_27 (e : Evidence) :
    favorable (review check_741c424fed92_27 e) ↔ supported check_741c424fed92_27 e :=
  review_iff check_741c424fed92_27 e
example : tests check_741c424fed92_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
