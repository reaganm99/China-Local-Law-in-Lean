import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第三十八条（节选）　因行政区划变更、城乡建设、自然变化等原因导致地名确需更名的，所在地县级人民政府应当预先制定相应的保护措施，按照法定程序更名。
条件履责分支核对
-/
def check_336cf44b95eb_38 : Rule := ⟨"因行政区划变更、城乡建设、自然变化等原因导致地名确需更名的", .caseFact, "所在地县级人民政府", .duty, "预先制定相应的保护措施，按照法定程序更名"⟩
theorem rule_336cf44b95eb_38 (e : Evidence) :
    favorable (review check_336cf44b95eb_38 e) ↔ supported check_336cf44b95eb_38 e :=
  review_iff check_336cf44b95eb_38 e
example : tests check_336cf44b95eb_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第三十七条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_ae10cae5e257_37 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_ae10cae5e257_37 (e : Evidence) :
    favorable (review check_ae10cae5e257_37 e) ↔ supported check_ae10cae5e257_37 e :=
  review_iff check_ae10cae5e257_37 e
example : tests check_ae10cae5e257_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ae10cae5e257_44 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ae10cae5e257_44 (e : Evidence) :
    favorable (review check_ae10cae5e257_44 e) ↔ supported check_ae10cae5e257_44 e :=
  review_iff check_ae10cae5e257_44 e
example : tests check_ae10cae5e257_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十条（节选）　遇重污染天气时，建设、施工、工程监理等单位应当执行市、县级人民政府制定的重污染天气应急预案，按照预警等级采取应急措施。
当时履责分支核对
-/
def check_873902405857_40 : Rule := ⟨"遇重污染天气时", .atEvent, "建设、施工、工程监理等单位", .duty, "执行市、县级人民政府制定的重污染天气应急预案，按照预警等级采取应急措施"⟩
theorem rule_873902405857_40 (e : Evidence) :
    favorable (review check_873902405857_40 e) ↔ supported check_873902405857_40 e :=
  review_iff check_873902405857_40 e
example : tests check_873902405857_40 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第二十四条（节选）　因城市规划建设管理或者公共利益需要迁移、拆除，造成经济损失的，应当依法给予补偿。
条件履责分支核对
-/
def check_fc82d0858a7d_24 : Rule := ⟨"因城市规划建设管理或者公共利益需要迁移、拆除，造成经济损失的", .caseFact, "", .duty, "依法给予补偿"⟩
theorem rule_fc82d0858a7d_24 (e : Evidence) :
    favorable (review check_fc82d0858a7d_24 e) ↔ supported check_fc82d0858a7d_24 e :=
  review_iff check_fc82d0858a7d_24 e
example : tests check_fc82d0858a7d_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
