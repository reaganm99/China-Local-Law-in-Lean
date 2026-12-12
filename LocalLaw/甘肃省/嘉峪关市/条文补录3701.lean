import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十一条（节选）　建设单位销售房屋前，应当选聘前期物业服务人，依法签订前期物业服务合同。
事前履责分支核对
-/
def check_7aabbf2f887c_11 : Rule := ⟨"建设单位销售房屋前", .before, "", .duty, "选聘前期物业服务人，依法签订前期物业服务合同"⟩
theorem rule_7aabbf2f887c_11 (e : Evidence) :
    favorable (review check_7aabbf2f887c_11 e) ↔ supported check_7aabbf2f887c_11 e :=
  review_iff check_7aabbf2f887c_11 e
example : tests check_7aabbf2f887c_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第十七条（节选）　前期物业服务合同期限届满前，街道办事处、镇人民政府应当组织业主成立业主大会，选举产生业主委员会或者组建物业管理委员会，就物业服务管理事项进行表决。
事前履责分支核对
-/
def check_7aabbf2f887c_17 : Rule := ⟨"前期物业服务合同期限届满前", .before, "街道办事处、镇人民政府", .duty, "组织业主成立业主大会，选举产生业主委员会或者组建物业管理委员会，就物业服务管理事项进行表决"⟩
theorem rule_7aabbf2f887c_17 (e : Evidence) :
    favorable (review check_7aabbf2f887c_17 e) ↔ supported check_7aabbf2f887c_17 e :=
  review_iff check_7aabbf2f887c_17 e
example : tests check_7aabbf2f887c_17 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十九条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_212ad163d4c3_29 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_212ad163d4c3_29 (e : Evidence) :
    favorable (review check_212ad163d4c3_29 e) ↔ supported check_212ad163d4c3_29 e :=
  review_iff check_212ad163d4c3_29 e
example : tests check_212ad163d4c3_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第十六条（节选）　建设工程附属绿化工程设计方案，按照基本建设程序审批时，应当有绿化行政主管部门参加审查。
当时履责分支核对
-/
def check_8abb29f24d27_16 : Rule := ⟨"建设工程附属绿化工程设计方案，按照基本建设程序审批时", .atEvent, "", .duty, "有绿化行政主管部门参加审查"⟩
theorem rule_8abb29f24d27_16 (e : Evidence) :
    favorable (review check_8abb29f24d27_16 e) ↔ supported check_8abb29f24d27_16 e :=
  review_iff check_8abb29f24d27_16 e
example : tests check_8abb29f24d27_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
