import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第二十一条（节选）　分期开发的物业符合本条例第十条规定的，可以在分期开发期间成立业主大会，选举产生业主委员会；
条件授权分支核对
-/
def check_d79d5dd38fd4_21 : Rule := ⟨"分期开发的物业符合本条例第十条规定的", .caseFact, "", .permission, "在分期开发期间成立业主大会，选举产生业主委员会"⟩
theorem rule_d79d5dd38fd4_21 (e : Evidence) :
    favorable (review check_d79d5dd38fd4_21 e) ↔ supported check_d79d5dd38fd4_21 e :=
  review_iff check_d79d5dd38fd4_21 e
example : tests check_d79d5dd38fd4_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十六条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_2dca31dee04a_36 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_2dca31dee04a_36 (e : Evidence) :
    favorable (review check_2dca31dee04a_36 e) ↔ supported check_2dca31dee04a_36 e :=
  review_iff check_2dca31dee04a_36 e
example : tests check_2dca31dee04a_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第四十二条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_2dca31dee04a_42 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_2dca31dee04a_42 (e : Evidence) :
    favorable (review check_2dca31dee04a_42 e) ↔ supported check_2dca31dee04a_42 e :=
  review_iff check_2dca31dee04a_42 e
example : tests check_2dca31dee04a_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第二十七条（节选）　因保护管理需要，确需调整的，应当经原批准用地的人民政府批准。
条件履责分支核对
-/
def check_998ca2410280_27 : Rule := ⟨"因保护管理需要，确需调整的", .caseFact, "", .duty, "经原批准用地的人民政府批准"⟩
theorem rule_998ca2410280_27 (e : Evidence) :
    favorable (review check_998ca2410280_27 e) ↔ supported check_998ca2410280_27 e :=
  review_iff check_998ca2410280_27 e
example : tests check_998ca2410280_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十二条（节选）　因实施建筑保护修缮工程或者迁建需要，确需临时搬迁过渡的，建设单位应当给予相应的搬迁、临时安置补偿。
条件履责分支核对
-/
def check_998ca2410280_42 : Rule := ⟨"因实施建筑保护修缮工程或者迁建需要，确需临时搬迁过渡的", .caseFact, "建设单位", .duty, "给予相应的搬迁、临时安置补偿"⟩
theorem rule_998ca2410280_42 (e : Evidence) :
    favorable (review check_998ca2410280_42 e) ↔ supported check_998ca2410280_42 e :=
  review_iff check_998ca2410280_42 e
example : tests check_998ca2410280_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d
原文节选
第十八条（节选）　园林绿化工程施工单位在施工时，应当符合本条例第十三条第一项、第二项、第三项、第四项、第五项、第七项、第九项和第十项规定。
当时履责分支核对
-/
def check_c1a3000fc9b2_18 : Rule := ⟨"园林绿化工程施工单位在施工时", .atEvent, "", .duty, "符合本条例第十三条第一项、第二项、第三项、第四项、第五项、第七项、第九项和第十项规定"⟩
theorem rule_c1a3000fc9b2_18 (e : Evidence) :
    favorable (review check_c1a3000fc9b2_18 e) ↔ supported check_c1a3000fc9b2_18 e :=
  review_iff check_c1a3000fc9b2_18 e
example : tests check_c1a3000fc9b2_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad
原文节选
第十五条（节选）　窨井盖出现安全隐患且安全管理责任人不明确的，窨井盖所在地镇人民政府、街道办事处应当先行设置警示标志、采取防护措施，并向可能的窨井盖安全管理责任人发函征询，同时通过门户网站进行公告；
条件履责分支核对
-/
def check_180ad57e456b_15 : Rule := ⟨"窨井盖出现安全隐患且安全管理责任人不明确的", .caseFact, "窨井盖所在地镇人民政府、街道办事处", .duty, "先行设置警示标志、采取防护措施，并向可能的窨井盖安全管理责任人发函征询，同时通过门户网站进行公告"⟩
theorem rule_180ad57e456b_15 (e : Evidence) :
    favorable (review check_180ad57e456b_15 e) ↔ supported check_180ad57e456b_15 e :=
  review_iff check_180ad57e456b_15 e
example : tests check_180ad57e456b_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第十五条（节选）　村（居）民委员会管辖区域内非本市户籍人口居住人数二千人以上的，服务管理机构应当派驻协助管理非本市户籍人口的人员，设置对外服务窗口，开展非本市户籍人口居住登记服务管理的日常工作。
条件履责分支核对
-/
def check_3f45855cd70b_15 : Rule := ⟨"村（居）民委员会管辖区域内非本市户籍人口居住人数二千人以上的", .caseFact, "服务管理机构", .duty, "派驻协助管理非本市户籍人口的人员，设置对外服务窗口，开展非本市户籍人口居住登记服务管理的日常工作"⟩
theorem rule_3f45855cd70b_15 (e : Evidence) :
    favorable (review check_3f45855cd70b_15 e) ↔ supported check_3f45855cd70b_15 e :=
  review_iff check_3f45855cd70b_15 e
example : tests check_3f45855cd70b_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
