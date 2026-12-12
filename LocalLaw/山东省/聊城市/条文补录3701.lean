import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四十条（节选）　已建成居民住宅区未达到规定配建标准的，住房城乡建设部门应当会同教育和体育部门，积极利用小区内空间资源，对具备条件的通过新建、改造等多种方式配备体育设施。
条件履责分支核对
-/
def check_b5d95046d618_40 : Rule := ⟨"已建成居民住宅区未达到规定配建标准的", .caseFact, "住房城乡建设部门", .duty, "会同教育和体育部门，积极利用小区内空间资源，对具备条件的通过新建、改造等多种方式配备体育设施"⟩
theorem rule_b5d95046d618_40 (e : Evidence) :
    favorable (review check_b5d95046d618_40 e) ↔ supported check_b5d95046d618_40 e :=
  review_iff check_b5d95046d618_40 e
example : tests check_b5d95046d618_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四十一条（节选）　市、县（市、区）人民政府教育和体育部门提供的体育设施，超出使用年限或者损坏后不能正常使用的，其管理或者受赠单位可以向市、县（市、区）人民政府教育和体育部门申请报废并更换。
条件授权分支核对
-/
def check_b5d95046d618_41 : Rule := ⟨"市、县（市、区）人民政府教育和体育部门提供的体育设施，超出使用年限或者损坏后不能正常使用的", .caseFact, "其管理或者受赠单位", .permission, "向市、县（市、区）人民政府教育和体育部门申请报废并更换"⟩
theorem rule_b5d95046d618_41 (e : Evidence) :
    favorable (review check_b5d95046d618_41 e) ↔ supported check_b5d95046d618_41 e :=
  review_iff check_b5d95046d618_41 e
example : tests check_b5d95046d618_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十七条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_8cc1596624e5_27 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_8cc1596624e5_27 (e : Evidence) :
    favorable (review check_8cc1596624e5_27 e) ↔ supported check_8cc1596624e5_27 e :=
  review_iff check_8cc1596624e5_27 e
example : tests check_8cc1596624e5_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第三十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8cc1596624e5_36 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8cc1596624e5_36 (e : Evidence) :
    favorable (review check_8cc1596624e5_36 e) ↔ supported check_8cc1596624e5_36 e :=
  review_iff check_8cc1596624e5_36 e
example : tests check_8cc1596624e5_36 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第十四条（节选）　市、大运河沿线县（市、区）人民政府及其有关部门在制定保护规划、审批文物保护方案、进行工程建设，或者决定其他涉及大运河文化遗产的重大事项前，应当组织专家论证。
事前履责分支核对
-/
def check_3f97e241c666_14 : Rule := ⟨"市、大运河沿线县（市、区）人民政府及其有关部门在制定保护规划、审批文物保护方案、进行工程建设，或者决定其他涉及大运河文化遗产的重大事项前", .before, "", .duty, "组织专家论证"⟩
theorem rule_3f97e241c666_14 (e : Evidence) :
    favorable (review check_3f97e241c666_14 e) ↔ supported check_3f97e241c666_14 e :=
  review_iff check_3f97e241c666_14 e
example : tests check_3f97e241c666_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第十二条（节选）　新建、改建城市道路和建（构）筑物，需要预留户外广告设施或者招牌设置点位的，应当符合专项规划和设置方案等规定，并列入建设工程设计方案。
条件履责分支核对
-/
def check_6686af0e959d_12 : Rule := ⟨"新建、改建城市道路和建（构）筑物，需要预留户外广告设施或者招牌设置点位的", .caseFact, "", .duty, "符合专项规划和设置方案等规定，并列入建设工程设计方案"⟩
theorem rule_6686af0e959d_12 (e : Evidence) :
    favorable (review check_6686af0e959d_12 e) ↔ supported check_6686af0e959d_12 e :=
  review_iff check_6686af0e959d_12 e
example : tests check_6686af0e959d_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第四十条（节选）　国家综合性消防救援队伍的消防员经行政执法资格认证、培训考试合格，取得行政执法证件后，可以从事消防执法工作。
事后授权分支核对
-/
def check_3c46f8904565_40 : Rule := ⟨"国家综合性消防救援队伍的消防员经行政执法资格认证、培训考试合格，取得行政执法证件后", .after, "", .permission, "从事消防执法工作"⟩
theorem rule_3c46f8904565_40 (e : Evidence) :
    favorable (review check_3c46f8904565_40 e) ↔ supported check_3c46f8904565_40 e :=
  review_iff check_3c46f8904565_40 e
example : tests check_3c46f8904565_40 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第十五条（节选）　采用互联网形式召开业主大会会议的，应当就业主大会表决事项，同时组织未参加互联网业主大会的业主进行集体讨论或者书面征求意见，表决票数一并计算。
条件履责分支核对
-/
def check_1d5ed61d42c6_15 : Rule := ⟨"采用互联网形式召开业主大会会议的", .caseFact, "", .duty, "就业主大会表决事项，同时组织未参加互联网业主大会的业主进行集体讨论或者书面征求意见，表决票数一并计算"⟩
theorem rule_1d5ed61d42c6_15 (e : Evidence) :
    favorable (review check_1d5ed61d42c6_15 e) ↔ supported check_1d5ed61d42c6_15 e :=
  review_iff check_1d5ed61d42c6_15 e
example : tests check_1d5ed61d42c6_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第五十四条（节选）　旧住宅区未成立业主大会或者未选举产生业主委员会的，街道办事处、乡镇人民政府应当采取措施，鼓励、支持和推进其依法召开业主大会，选举产生业主委员会。
条件履责分支核对
-/
def check_1d5ed61d42c6_54 : Rule := ⟨"旧住宅区未成立业主大会或者未选举产生业主委员会的", .caseFact, "街道办事处、乡镇人民政府", .duty, "采取措施，鼓励、支持和推进其依法召开业主大会，选举产生业主委员会"⟩
theorem rule_1d5ed61d42c6_54 (e : Evidence) :
    favorable (review check_1d5ed61d42c6_54 e) ↔ supported check_1d5ed61d42c6_54 e :=
  review_iff check_1d5ed61d42c6_54 e
example : tests check_1d5ed61d42c6_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
