import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第三十九条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_2a8025cadf57_39 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_2a8025cadf57_39 (e : Evidence) :
    favorable (review check_2a8025cadf57_39 e) ↔ supported check_2a8025cadf57_39 e :=
  review_iff check_2a8025cadf57_39 e
example : tests check_2a8025cadf57_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四十七条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估。
事前授权分支核对
-/
def check_2a8025cadf57_47 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估"⟩
theorem rule_2a8025cadf57_47 (e : Evidence) :
    favorable (review check_2a8025cadf57_47 e) ↔ supported check_2a8025cadf57_47 e :=
  review_iff check_2a8025cadf57_47 e
example : tests check_2a8025cadf57_47 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十八条（节选）　对探索中出现失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_116f64bd05ae_28 : Rule := ⟨"对探索中出现失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_116f64bd05ae_28 (e : Evidence) :
    favorable (review check_116f64bd05ae_28 e) ↔ supported check_116f64bd05ae_28 e :=
  review_iff check_116f64bd05ae_28 e
example : tests check_116f64bd05ae_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十八条（节选）　在农村生活污水收集处理设施保护范围内，从事可能影响设施安全的活动的，建设单位应当与施工单位、农村生活污水收集处理设施的维护运营单位共同制定设施保护方案，并采取相应的安全防护措施。
条件履责分支核对
-/
def check_a17d194bf51c_48 : Rule := ⟨"在农村生活污水收集处理设施保护范围内，从事可能影响设施安全的活动的", .caseFact, "建设单位", .duty, "与施工单位、农村生活污水收集处理设施的维护运营单位共同制定设施保护方案，并采取相应的安全防护措施"⟩
theorem rule_a17d194bf51c_48 (e : Evidence) :
    favorable (review check_a17d194bf51c_48 e) ↔ supported check_a17d194bf51c_48 e :=
  review_iff check_a17d194bf51c_48 e
example : tests check_a17d194bf51c_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第十九条（节选）　市、县（市、区）人民政府及有关部门在制定公共政策或者重大改革措施时，应当贯彻社会主义核心价值观要求，进行道德风险和道德效果评估，并征求同级精神文明建设委员会的意见。
当时履责分支核对
-/
def check_d797307f3cdf_19 : Rule := ⟨"市、县（市、区）人民政府及有关部门在制定公共政策或者重大改革措施时", .atEvent, "", .duty, "贯彻社会主义核心价值观要求，进行道德风险和道德效果评估，并征求同级精神文明建设委员会的意见"⟩
theorem rule_d797307f3cdf_19 (e : Evidence) :
    favorable (review check_d797307f3cdf_19 e) ↔ supported check_d797307f3cdf_19 e :=
  review_iff check_d797307f3cdf_19 e
example : tests check_d797307f3cdf_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十七条（节选）　市、县（市、区）精神文明建设委员会办事机构建立文明行为规范实施责任提示制度，对于有关单位未履行文明行为规范促进工作职责的，可以发出提示函，提醒其改进。
条件授权分支核对
-/
def check_d797307f3cdf_27 : Rule := ⟨"市、县（市、区）精神文明建设委员会办事机构建立文明行为规范实施责任提示制度，对于有关单位未履行文明行为规范促进工作职责的", .caseFact, "", .permission, "发出提示函，提醒其改进"⟩
theorem rule_d797307f3cdf_27 (e : Evidence) :
    favorable (review check_d797307f3cdf_27 e) ↔ supported check_d797307f3cdf_27 e :=
  review_iff check_d797307f3cdf_27 e
example : tests check_d797307f3cdf_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第五十条（节选）　村民委员会发现本村内有违法建设行为的，应当予以劝阻，并及时向镇人民政府、街道办事处或者有关主管部门报告。
条件履责分支核对
-/
def check_598401ebae92_50 : Rule := ⟨"村民委员会发现本村内有违法建设行为的", .caseFact, "", .duty, "予以劝阻，并及时向镇人民政府、街道办事处或者有关主管部门报告"⟩
theorem rule_598401ebae92_50 (e : Evidence) :
    favorable (review check_598401ebae92_50 e) ↔ supported check_598401ebae92_50 e :=
  review_iff check_598401ebae92_50 e
example : tests check_598401ebae92_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第六条（节选）　村民委员会、居民委员会协助做好石材生产加工污染防治的相关工作，发现本区域内存在石材生产加工污染行为的，应当予以劝阻并向生态环境等主管部门或者镇人民政府、街道办事处报告。
条件履责分支核对
-/
def check_4f588c050059_6 : Rule := ⟨"村民委员会、居民委员会协助做好石材生产加工污染防治的相关工作，发现本区域内存在石材生产加工污染行为的", .caseFact, "", .duty, "予以劝阻并向生态环境等主管部门或者镇人民政府、街道办事处报告"⟩
theorem rule_4f588c050059_6 (e : Evidence) :
    favorable (review check_4f588c050059_6 e) ↔ supported check_4f588c050059_6 e :=
  review_iff check_4f588c050059_6 e
example : tests check_4f588c050059_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
