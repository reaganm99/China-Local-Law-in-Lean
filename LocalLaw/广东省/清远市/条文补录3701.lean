import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第十三条（节选）　任何组织、个人在物业管理活动中需要收集业主或者物业使用人信息的，应当严格遵守法律法规关于个人信息保护的规定，在合法范围内取得、使用业主或者物业使用人信息资料。
条件履责分支核对
-/
def check_5f4a28452e50_13 : Rule := ⟨"任何组织、个人在物业管理活动中需要收集业主或者物业使用人信息的", .caseFact, "", .duty, "严格遵守法律法规关于个人信息保护的规定，在合法范围内取得、使用业主或者物业使用人信息资料"⟩
theorem rule_5f4a28452e50_13 (e : Evidence) :
    favorable (review check_5f4a28452e50_13 e) ↔ supported check_5f4a28452e50_13 e :=
  review_iff check_5f4a28452e50_13 e
example : tests check_5f4a28452e50_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第四十五条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_90a8829823c6_45 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_90a8829823c6_45 (e : Evidence) :
    favorable (review check_90a8829823c6_45 e) ↔ supported check_90a8829823c6_45 e :=
  review_iff check_90a8829823c6_45 e
example : tests check_90a8829823c6_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_90a8829823c6_60 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_90a8829823c6_60 (e : Evidence) :
    favorable (review check_90a8829823c6_60 e) ↔ supported check_90a8829823c6_60 e :=
  review_iff check_90a8829823c6_60 e
example : tests check_90a8829823c6_60 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十五条（节选）　编制国土空间规划和城市建设防灾减灾规划、重大建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目，以及确需进行气候可行性论证的其他重点建设工程项目，在开展气候可行性论证时，应当充分考虑暴雨灾害的风险性。
当时履责分支核对
-/
def check_c983fd148268_15 : Rule := ⟨"编制国土空间规划和城市建设防灾减灾规划、重大建设工程、重大区域性经济开发项目以及大型太阳能、风能等气候资源开发利用项目，以及确需进行气候可行性论证的其他重点建设工程项目，在开展气候可行性论证时", .atEvent, "", .duty, "充分考虑暴雨灾害的风险性"⟩
theorem rule_c983fd148268_15 (e : Evidence) :
    favorable (review check_c983fd148268_15 e) ↔ supported check_c983fd148268_15 e :=
  review_iff check_c983fd148268_15 e
example : tests check_c983fd148268_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第十六条（节选）　因饮用水源保护区、准保护区、备用饮用水源保护区的划定或者调整，对公民、法人和其他组织的合法权益造成损害的，当地人民政府应当依法给予补偿。
条件履责分支核对
-/
def check_7cddae4f5473_16 : Rule := ⟨"因饮用水源保护区、准保护区、备用饮用水源保护区的划定或者调整，对公民、法人和其他组织的合法权益造成损害的", .caseFact, "当地人民政府", .duty, "依法给予补偿"⟩
theorem rule_7cddae4f5473_16 (e : Evidence) :
    favorable (review check_7cddae4f5473_16 e) ↔ supported check_7cddae4f5473_16 e :=
  review_iff check_7cddae4f5473_16 e
example : tests check_7cddae4f5473_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
