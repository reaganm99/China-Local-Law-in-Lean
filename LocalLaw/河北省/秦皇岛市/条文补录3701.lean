import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第四十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_cc8a510eee99_46 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_cc8a510eee99_46 (e : Evidence) :
    favorable (review check_cc8a510eee99_46 e) ↔ supported check_cc8a510eee99_46 e :=
  review_iff check_cc8a510eee99_46 e
example : tests check_cc8a510eee99_46 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十条（节选）　住宿经营者因超额接受预订等原因未能按照约定安排旅游者入住的，应当主动为旅游者提供本地相同或者更高档次的住宿服务，所增加的费用由住宿经营者承担。
条件履责分支核对
-/
def check_c815a808ddc9_30 : Rule := ⟨"住宿经营者因超额接受预订等原因未能按照约定安排旅游者入住的", .caseFact, "", .duty, "主动为旅游者提供本地相同或者更高档次的住宿服务，所增加的费用由住宿经营者承担"⟩
theorem rule_c815a808ddc9_30 (e : Evidence) :
    favorable (review check_c815a808ddc9_30 e) ↔ supported check_c815a808ddc9_30 e :=
  review_iff check_c815a808ddc9_30 e
example : tests check_c815a808ddc9_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第三十二条（节选）　住宿经营者允许旅行社在其经营场所设立分社或者服务网点的，应当查验旅行社相关许可文件，并要求旅行社在营业场所张贴、悬挂相关许可和登记证件。
条件履责分支核对
-/
def check_c815a808ddc9_32 : Rule := ⟨"住宿经营者允许旅行社在其经营场所设立分社或者服务网点的", .caseFact, "", .duty, "查验旅行社相关许可文件，并要求旅行社在营业场所张贴、悬挂相关许可和登记证件"⟩
theorem rule_c815a808ddc9_32 (e : Evidence) :
    favorable (review check_c815a808ddc9_32 e) ↔ supported check_c815a808ddc9_32 e :=
  review_iff check_c815a808ddc9_32 e
example : tests check_c815a808ddc9_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十五条（节选）　百分之十以上的已交付使用物业业主，对建设单位选聘的物业服务企业的服务质量不满意，要求物业服务第三方评估机构评估的，建设单位应当委托其与业主、物业服务企业协商选定的第三方评估机构，对物业服务企业的履约情况进行评估。
条件履责分支核对
-/
def check_a896823fe225_45 : Rule := ⟨"百分之十以上的已交付使用物业业主，对建设单位选聘的物业服务企业的服务质量不满意，要求物业服务第三方评估机构评估的", .caseFact, "建设单位", .duty, "委托其与业主、物业服务企业协商选定的第三方评估机构，对物业服务企业的履约情况进行评估"⟩
theorem rule_a896823fe225_45 (e : Evidence) :
    favorable (review check_a896823fe225_45 e) ↔ supported check_a896823fe225_45 e :=
  review_iff check_a896823fe225_45 e
example : tests check_a896823fe225_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第二十一条（节选）　在长城保护范围内进行影视、广告拍摄以及举办大型活动的，应当遵守本条例第十九条、第二十条的有关规定，并事先向所在地县（区）人民政府文物主管部门报送活动方案，明确长城保护措施。
条件履责分支核对
-/
def check_c9e49466a76d_21 : Rule := ⟨"在长城保护范围内进行影视、广告拍摄以及举办大型活动的", .caseFact, "", .duty, "遵守本条例第十九条、第二十条的有关规定，并事先向所在地县（区）人民政府文物主管部门报送活动方案，明确长城保护措施"⟩
theorem rule_c9e49466a76d_21 (e : Evidence) :
    favorable (review check_c9e49466a76d_21 e) ↔ supported check_c9e49466a76d_21 e :=
  review_iff check_c9e49466a76d_21 e
example : tests check_c9e49466a76d_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
