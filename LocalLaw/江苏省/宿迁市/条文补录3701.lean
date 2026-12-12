import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第四十四条（节选）　有关专门委员会审议或者常务委员会工作机构审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议，发表意见。
当时授权分支核对
-/
def check_293e5007a7be_44 : Rule := ⟨"有关专门委员会审议或者常务委员会工作机构审查地方性法规案时", .atEvent, "", .permission, "邀请其他有关专门委员会成员或者常务委员会有关工作机构负责人列席会议，发表意见"⟩
theorem rule_293e5007a7be_44 (e : Evidence) :
    favorable (review check_293e5007a7be_44 e) ↔ supported check_293e5007a7be_44 e :=
  review_iff check_293e5007a7be_44 e
example : tests check_293e5007a7be_44 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第十九条（节选）　设置大型户外广告设施可能产生噪声污染、光污染，或者可能影响采光、通风等情形的，管理部门在作出决定前，应当听取周边居民意见。
事前履责分支核对
-/
def check_7efeecd3398a_19 : Rule := ⟨"设置大型户外广告设施可能产生噪声污染、光污染，或者可能影响采光、通风等情形的，管理部门在作出决定前", .before, "", .duty, "听取周边居民意见"⟩
theorem rule_7efeecd3398a_19 (e : Evidence) :
    favorable (review check_7efeecd3398a_19 e) ↔ supported check_7efeecd3398a_19 e :=
  review_iff check_7efeecd3398a_19 e
example : tests check_7efeecd3398a_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第四十二条（节选）　消防救援人员在执行灭火救援任务时，可以对占用、堵塞消防车通道、消防车登高操作场地等妨碍灭火救援的车辆和其他障碍物，依法实施强制让道或者破损、拆除。
当时授权分支核对
-/
def check_f98c956b8467_42 : Rule := ⟨"消防救援人员在执行灭火救援任务时", .atEvent, "", .permission, "对占用、堵塞消防车通道、消防车登高操作场地等妨碍灭火救援的车辆和其他障碍物，依法实施强制让道或者破损、拆除"⟩
theorem rule_f98c956b8467_42 (e : Evidence) :
    favorable (review check_f98c956b8467_42 e) ↔ supported check_f98c956b8467_42 e :=
  review_iff check_f98c956b8467_42 e
example : tests check_f98c956b8467_42 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第四十条（节选）　因污染骆马湖水环境、破坏骆马湖水生态，对公民、法人或者其他组织造成损害的，应当依法承担侵权责任。
条件履责分支核对
-/
def check_2c8c98e524ed_40 : Rule := ⟨"因污染骆马湖水环境、破坏骆马湖水生态，对公民、法人或者其他组织造成损害的", .caseFact, "", .duty, "依法承担侵权责任"⟩
theorem rule_2c8c98e524ed_40 (e : Evidence) :
    favorable (review check_2c8c98e524ed_40 e) ↔ supported check_2c8c98e524ed_40 e :=
  review_iff check_2c8c98e524ed_40 e
example : tests check_2c8c98e524ed_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
