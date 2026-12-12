import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十九条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_4bf95396d49a_39 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_4bf95396d49a_39 (e : Evidence) :
    favorable (review check_4bf95396d49a_39 e) ↔ supported check_4bf95396d49a_39 e :=
  review_iff check_4bf95396d49a_39 e
example : tests check_4bf95396d49a_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_4bf95396d49a_45 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_4bf95396d49a_45 (e : Evidence) :
    favorable (review check_4bf95396d49a_45 e) ↔ supported check_4bf95396d49a_45 e :=
  review_iff check_4bf95396d49a_45 e
example : tests check_4bf95396d49a_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第三十八条（节选）　当事人对行政机关依照本条例作出的具体行政行为不服的，可以依法申请行政复议或者直接向人民法院提起行政诉讼。
条件授权分支核对
-/
def check_301cf70e3713_38 : Rule := ⟨"当事人对行政机关依照本条例作出的具体行政行为不服的", .caseFact, "", .permission, "依法申请行政复议或者直接向人民法院提起行政诉讼"⟩
theorem rule_301cf70e3713_38 (e : Evidence) :
    favorable (review check_301cf70e3713_38 e) ↔ supported check_301cf70e3713_38 e :=
  review_iff check_301cf70e3713_38 e
example : tests check_301cf70e3713_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十条（节选）　新建、改建、扩建道路的，应当统一规划，统筹设计安排管线通过的位置。
条件履责分支核对
-/
def check_e5f1db6603dc_10 : Rule := ⟨"新建、改建、扩建道路的", .caseFact, "", .duty, "统一规划，统筹设计安排管线通过的位置"⟩
theorem rule_e5f1db6603dc_10 (e : Evidence) :
    favorable (review check_e5f1db6603dc_10 e) ↔ supported check_e5f1db6603dc_10 e :=
  review_iff check_e5f1db6603dc_10 e
example : tests check_e5f1db6603dc_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十二条（节选）　律师确有正当理由不能按时出庭，申请变更开庭日期的，人民法院应当予以考虑。
条件履责分支核对
-/
def check_13467acd212a_22 : Rule := ⟨"律师确有正当理由不能按时出庭，申请变更开庭日期的", .caseFact, "人民法院", .duty, "予以考虑"⟩
theorem rule_13467acd212a_22 (e : Evidence) :
    favorable (review check_13467acd212a_22 e) ↔ supported check_13467acd212a_22 e :=
  review_iff check_13467acd212a_22 e
example : tests check_13467acd212a_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十一条（节选）　登记机构及其工作人员因工作疏忽，核准登记不当，造成权利人损失的，登记机构应当依法承担赔偿责任。
条件履责分支核对
-/
def check_449cd5692bdf_41 : Rule := ⟨"登记机构及其工作人员因工作疏忽，核准登记不当，造成权利人损失的", .caseFact, "登记机构", .duty, "依法承担赔偿责任"⟩
theorem rule_449cd5692bdf_41 (e : Evidence) :
    favorable (review check_449cd5692bdf_41 e) ↔ supported check_449cd5692bdf_41 e :=
  review_iff check_449cd5692bdf_41 e
example : tests check_449cd5692bdf_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第二十五条（节选）　市、区人民政府及有关部门在制定、拟定公共政策和重大改革措施时，应当贯彻社会主义核心价值观要求，同时加强道德风险和道德效果评估。
当时履责分支核对
-/
def check_a7368e6db50d_25 : Rule := ⟨"市、区人民政府及有关部门在制定、拟定公共政策和重大改革措施时", .atEvent, "", .duty, "贯彻社会主义核心价值观要求，同时加强道德风险和道德效果评估"⟩
theorem rule_a7368e6db50d_25 (e : Evidence) :
    favorable (review check_a7368e6db50d_25 e) ↔ supported check_a7368e6db50d_25 e :=
  review_iff check_a7368e6db50d_25 e
example : tests check_a7368e6db50d_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十五条（节选）　非国有单位、个人认为所持有的档案，对国家、社会及本市有重要保存价值的，可以向档案行政管理部门申报。
条件授权分支核对
-/
def check_fe9a5c343e04_25 : Rule := ⟨"非国有单位、个人认为所持有的档案，对国家、社会及本市有重要保存价值的", .caseFact, "", .permission, "向档案行政管理部门申报"⟩
theorem rule_fe9a5c343e04_25 (e : Evidence) :
    favorable (review check_fe9a5c343e04_25 e) ↔ supported check_fe9a5c343e04_25 e :=
  review_iff check_fe9a5c343e04_25 e
example : tests check_fe9a5c343e04_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
