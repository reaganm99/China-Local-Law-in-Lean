import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第十五条（节选）　在编制国土空间总体规划、控制性详细规划、各类专项规划、城市设计、建筑方案设计过程中，应当综合考虑山体生态保护、山体景观保护的要求，保持山体景观通透、环境效果良好。
期间履责分支核对
-/
def check_a770aac2e55d_15 : Rule := ⟨"在编制国土空间总体规划、控制性详细规划、各类专项规划、城市设计、建筑方案设计过程中", .during, "", .duty, "综合考虑山体生态保护、山体景观保护的要求，保持山体景观通透、环境效果良好"⟩
theorem rule_a770aac2e55d_15 (e : Evidence) :
    favorable (review check_a770aac2e55d_15 e) ↔ supported check_a770aac2e55d_15 e :=
  review_iff check_a770aac2e55d_15 e
example : tests check_a770aac2e55d_15 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后即交付表决。
条件授权分支核对
-/
def check_463c8cd5aa99_52 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后即交付表决"⟩
theorem rule_463c8cd5aa99_52 (e : Evidence) :
    favorable (review check_463c8cd5aa99_52 e) ↔ supported check_463c8cd5aa99_52 e :=
  review_iff check_463c8cd5aa99_52 e
example : tests check_463c8cd5aa99_52 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第六十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_463c8cd5aa99_62 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_463c8cd5aa99_62 (e : Evidence) :
    favorable (review check_463c8cd5aa99_62 e) ↔ supported check_463c8cd5aa99_62 e :=
  review_iff check_463c8cd5aa99_62 e
example : tests check_463c8cd5aa99_62 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十五条（节选）　对确需实施行政强制的，应当限定在所必需的范围内，尽可能减少对市场主体正常生产经营活动的影响。
条件履责分支核对
-/
def check_e2b28ad575cd_45 : Rule := ⟨"对确需实施行政强制的", .caseFact, "", .duty, "限定在所必需的范围内，尽可能减少对市场主体正常生产经营活动的影响"⟩
theorem rule_e2b28ad575cd_45 (e : Evidence) :
    favorable (review check_e2b28ad575cd_45 e) ↔ supported check_e2b28ad575cd_45 e :=
  review_iff check_e2b28ad575cd_45 e
example : tests check_e2b28ad575cd_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第十六条（节选）　分期开发的建设项目为一个物业服务区域的，首次业主大会会议应当根据分期开发的建筑物面积和进度等因素，在业主大会议事规则中明确增补业主委员会成员的办法。
条件履责分支核对
-/
def check_8a1feecfd901_16 : Rule := ⟨"分期开发的建设项目为一个物业服务区域的", .caseFact, "首次业主大会会议", .duty, "根据分期开发的建筑物面积和进度等因素，在业主大会议事规则中明确增补业主委员会成员的办法"⟩
theorem rule_8a1feecfd901_16 (e : Evidence) :
    favorable (review check_8a1feecfd901_16 e) ↔ supported check_8a1feecfd901_16 e :=
  review_iff check_8a1feecfd901_16 e
example : tests check_8a1feecfd901_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
