import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_bf0f55f0c6b3_49 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_bf0f55f0c6b3_49 (e : Evidence) :
    favorable (review check_bf0f55f0c6b3_49 e) ↔ supported check_bf0f55f0c6b3_49 e :=
  review_iff check_bf0f55f0c6b3_49 e
example : tests check_bf0f55f0c6b3_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第五十七条（节选）　专门委员会、常务委员会工作机构在审查中认为市人民政府规章同宪法、法律法规等相抵触，或者存在其他合法性问题的，可以向市人民政府提出书面审查意见；
条件授权分支核对
-/
def check_bf0f55f0c6b3_57 : Rule := ⟨"专门委员会、常务委员会工作机构在审查中认为市人民政府规章同宪法、法律法规等相抵触，或者存在其他合法性问题的", .caseFact, "", .permission, "向市人民政府提出书面审查意见"⟩
theorem rule_bf0f55f0c6b3_57 (e : Evidence) :
    favorable (review check_bf0f55f0c6b3_57 e) ↔ supported check_bf0f55f0c6b3_57 e :=
  review_iff check_bf0f55f0c6b3_57 e
example : tests check_bf0f55f0c6b3_57 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第二十六条（节选）　城市管理主管部门和相关行政主管部门查处违反本条例规定的行为时，可以查封或者扣押当事人从事违法活动的运输工具、经营工具和物品，并依法处理查封扣押的工具和物品。
当时授权分支核对
-/
def check_44fc5c5e9d0f_26 : Rule := ⟨"城市管理主管部门和相关行政主管部门查处违反本条例规定的行为时", .atEvent, "", .permission, "查封或者扣押当事人从事违法活动的运输工具、经营工具和物品，并依法处理查封扣押的工具和物品"⟩
theorem rule_44fc5c5e9d0f_26 (e : Evidence) :
    favorable (review check_44fc5c5e9d0f_26 e) ↔ supported check_44fc5c5e9d0f_26 e :=
  review_iff check_44fc5c5e9d0f_26 e
example : tests check_44fc5c5e9d0f_26 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
