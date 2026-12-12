import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0bcc604ae9f4_56 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0bcc604ae9f4_56 (e : Evidence) :
    favorable (review check_0bcc604ae9f4_56 e) ↔ supported check_0bcc604ae9f4_56 e :=
  review_iff check_0bcc604ae9f4_56 e
example : tests check_0bcc604ae9f4_56 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第十七条（节选）　养老服务设施补建或者置换期间，应当安排过渡用房，满足老年人养老服务需求。
期间履责分支核对
-/
def check_55da72512b7b_17 : Rule := ⟨"养老服务设施补建或者置换期间", .during, "", .duty, "安排过渡用房，满足老年人养老服务需求"⟩
theorem rule_55da72512b7b_17 (e : Evidence) :
    favorable (review check_55da72512b7b_17 e) ↔ supported check_55da72512b7b_17 e :=
  review_iff check_55da72512b7b_17 e
example : tests check_55da72512b7b_17 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第三十四条（节选）　城市供水实行特许经营制度，未取得特许经营权的，任何单位和个人不得从事城市供水业务。
条件禁令分支核对
-/
def check_32a51c9df1f8_34 : Rule := ⟨"城市供水实行特许经营制度，未取得特许经营权的", .caseFact, "任何单位和个人", .ban, "从事城市供水业务"⟩
theorem rule_32a51c9df1f8_34 (e : Evidence) :
    favorable (review check_32a51c9df1f8_34 e) ↔ supported check_32a51c9df1f8_34 e :=
  review_iff check_32a51c9df1f8_34 e
example : tests check_32a51c9df1f8_34 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第四十五条（节选）　用户申请中止用水、停止用水、更名过户的，应当结清所欠水费，改变用水设施的费用由申请人承担。
条件履责分支核对
-/
def check_32a51c9df1f8_45 : Rule := ⟨"用户申请中止用水、停止用水、更名过户的", .caseFact, "", .duty, "结清所欠水费，改变用水设施的费用由申请人承担"⟩
theorem rule_32a51c9df1f8_45 (e : Evidence) :
    favorable (review check_32a51c9df1f8_45 e) ↔ supported check_32a51c9df1f8_45 e :=
  review_iff check_32a51c9df1f8_45 e
example : tests check_32a51c9df1f8_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十二条（节选）　新建、改建、扩建建筑配套建设供热设施的，应当满足节能降耗、分户计量要求，与主体工程同时设计、同时施工、同时验收并交付使用。
条件履责分支核对
-/
def check_1c75d3640d9e_12 : Rule := ⟨"新建、改建、扩建建筑配套建设供热设施的", .caseFact, "", .duty, "满足节能降耗、分户计量要求，与主体工程同时设计、同时施工、同时验收并交付使用"⟩
theorem rule_1c75d3640d9e_12 (e : Evidence) :
    favorable (review check_1c75d3640d9e_12 e) ↔ supported check_1c75d3640d9e_12 e :=
  review_iff check_1c75d3640d9e_12 e
example : tests check_1c75d3640d9e_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第十五条（节选）　供热工程地下管线覆土前，建设单位应当委托具有相应资质的工程测量单位，按照国家有关规定进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图。
事前履责分支核对
-/
def check_1c75d3640d9e_15 : Rule := ⟨"供热工程地下管线覆土前", .before, "建设单位", .duty, "委托具有相应资质的工程测量单位，按照国家有关规定进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图"⟩
theorem rule_1c75d3640d9e_15 (e : Evidence) :
    favorable (review check_1c75d3640d9e_15 e) ↔ supported check_1c75d3640d9e_15 e :=
  review_iff check_1c75d3640d9e_15 e
example : tests check_1c75d3640d9e_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十条（节选）　道路路面破损的，管理单位应当采取限制载重车辆通行或者限制机动车辆通行速度等防尘措施，及时修复破损路面。
条件履责分支核对
-/
def check_326ad5b7b7fa_40 : Rule := ⟨"道路路面破损的", .caseFact, "管理单位", .duty, "采取限制载重车辆通行或者限制机动车辆通行速度等防尘措施，及时修复破损路面"⟩
theorem rule_326ad5b7b7fa_40 (e : Evidence) :
    favorable (review check_326ad5b7b7fa_40 e) ↔ supported check_326ad5b7b7fa_40 e :=
  review_iff check_326ad5b7b7fa_40 e
example : tests check_326ad5b7b7fa_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第十条（节选）　物业管理区域内业主人数较多的，可以以幢、单元或者楼层等为单位，推选业主代表参加业主大会会议。
条件授权分支核对
-/
def check_c3e7ee6c0924_10 : Rule := ⟨"物业管理区域内业主人数较多的", .caseFact, "", .permission, "以幢、单元或者楼层等为单位，推选业主代表参加业主大会会议"⟩
theorem rule_c3e7ee6c0924_10 (e : Evidence) :
    favorable (review check_c3e7ee6c0924_10 e) ↔ supported check_c3e7ee6c0924_10 e :=
  review_iff check_c3e7ee6c0924_10 e
example : tests check_c3e7ee6c0924_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三十五条（节选）　业主、物业使用人对房屋进行装饰、装修前，应当告知相邻业主，同时到物业服务人处登记并签订装饰装修协议。
事前履责分支核对
-/
def check_c3e7ee6c0924_35 : Rule := ⟨"业主、物业使用人对房屋进行装饰、装修前", .before, "", .duty, "告知相邻业主，同时到物业服务人处登记并签订装饰装修协议"⟩
theorem rule_c3e7ee6c0924_35 (e : Evidence) :
    favorable (review check_c3e7ee6c0924_35 e) ↔ supported check_c3e7ee6c0924_35 e :=
  review_iff check_c3e7ee6c0924_35 e
example : tests check_c3e7ee6c0924_35 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
