import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第九条（节选）　自治区人民代表大会会议举行前，自治区人民代表大会常务委员会可以组织或者委托设区的市人民代表大会常务委员会组织自治区人民代表大会代表开展集中视察、专题调研等活动，听取人民群众的意见和要求。
事前授权分支核对
-/
def check_86c365e18969_9 : Rule := ⟨"自治区人民代表大会会议举行前", .before, "自治区人民代表大会常务委员会", .permission, "组织或者委托设区的市人民代表大会常务委员会组织自治区人民代表大会代表开展集中视察、专题调研等活动，听取人民群众的意见和要求"⟩
theorem rule_86c365e18969_9 (e : Evidence) :
    favorable (review check_86c365e18969_9 e) ↔ supported check_86c365e18969_9 e :=
  review_iff check_86c365e18969_9 e
example : tests check_86c365e18969_9 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十七条（节选）　自治区国民经济和社会发展计划、预算经自治区人民代表大会批准后，在执行过程中需要作部分调整的，自治区人民政府应当将调整方案提请自治区人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_86c365e18969_37 : Rule := ⟨"自治区国民经济和社会发展计划、预算经自治区人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "自治区人民政府", .duty, "将调整方案提请自治区人民代表大会常务委员会审查和批准"⟩
theorem rule_86c365e18969_37 (e : Evidence) :
    favorable (review check_86c365e18969_37 e) ↔ supported check_86c365e18969_37 e :=
  review_iff check_86c365e18969_37 e
example : tests check_86c365e18969_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十七条（节选）　自然灾害发生后，受灾地区县级以上人民政府应当为当年冬季、次年春季遇到生活困难的受灾人员提供冬春生活困难救助，对因旱灾造成生活困难的受灾人员给予旱灾生活困难救助。
事后履责分支核对
-/
def check_719fa6e5c2d3_47 : Rule := ⟨"自然灾害发生后", .after, "受灾地区县级以上人民政府", .duty, "为当年冬季、次年春季遇到生活困难的受灾人员提供冬春生活困难救助，对因旱灾造成生活困难的受灾人员给予旱灾生活困难救助"⟩
theorem rule_719fa6e5c2d3_47 (e : Evidence) :
    favorable (review check_719fa6e5c2d3_47 e) ↔ supported check_719fa6e5c2d3_47 e :=
  review_iff check_719fa6e5c2d3_47 e
example : tests check_719fa6e5c2d3_47 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
