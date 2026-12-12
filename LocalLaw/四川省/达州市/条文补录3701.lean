import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_3ff67212623f_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_3ff67212623f_42 (e : Evidence) :
    favorable (review check_3ff67212623f_42 e) ↔ supported check_3ff67212623f_42 e :=
  review_iff check_3ff67212623f_42 e
example : tests check_3ff67212623f_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_3ff67212623f_52 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3ff67212623f_52 (e : Evidence) :
    favorable (review check_3ff67212623f_52 e) ↔ supported check_3ff67212623f_52 e :=
  review_iff check_3ff67212623f_52 e
example : tests check_3ff67212623f_52 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第六条（节选）　市容环境卫生主管部门查处违反本条例规定的行为时，需要相关部门、机构认定、鉴定、检验、检测或者提供与案件有关的材料、信息的，相关部门、机构应当予以协助。
条件履责分支核对
-/
def check_efa1d446a626_6 : Rule := ⟨"市容环境卫生主管部门查处违反本条例规定的行为时，需要相关部门、机构认定、鉴定、检验、检测或者提供与案件有关的材料、信息的", .caseFact, "相关部门、机构", .duty, "予以协助"⟩
theorem rule_efa1d446a626_6 (e : Evidence) :
    favorable (review check_efa1d446a626_6 e) ↔ supported check_efa1d446a626_6 e :=
  review_iff check_efa1d446a626_6 e
example : tests check_efa1d446a626_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十八条（节选）　查处机关在依法认定违法建设后，以及违法建设状态消除后，应当将相关信息书面告知相关部门和公共服务单位。
事后履责分支核对
-/
def check_6ac9d1651f08_28 : Rule := ⟨"查处机关在依法认定违法建设后，以及违法建设状态消除后", .after, "", .duty, "将相关信息书面告知相关部门和公共服务单位"⟩
theorem rule_6ac9d1651f08_28 (e : Evidence) :
    favorable (review check_6ac9d1651f08_28 e) ↔ supported check_6ac9d1651f08_28 e :=
  review_iff check_6ac9d1651f08_28 e
example : tests check_6ac9d1651f08_28 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
