import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二十二条（节选）　市人民政府及有关部门应当按照国家有关规定，通过以下措施加强中山特色菜品牌建设：（一）支持中山特色菜相关行业组织、生产经营者设立统一标识，统一中山特色菜对外宣传形象；（二）鼓励中山特色菜餐饮企业规模化、集团化连锁经营，拓宽外地市场，提升市外知名度和竞争力；（三）推动中山名宴、名菜、名点、名小吃、名店、名厨等评选活动；（四）推进中山特色食材生产品种培优、品质提升、品牌打造和标准化生产提升行动，增加绿色优质中山特色食材供应；（五）加强餐饮业食品安全管理，开展质量提升行动和餐饮食品安全行动，提高餐饮业质量安全水平。
按项核对办理要求
-/
def check_684f81028ada_22 : Rule :=
  ⟨"市人民政府及有关部门应当按照国家有关规定，通过以下措施加强中山特色菜品牌建设：", .duty, ["支持中山特色菜相关行业组织、生产经营者设立统一标识，统一中山特色菜对外宣传形象", "鼓励中山特色菜餐饮企业规模化、集团化连锁经营，拓宽外地市场，提升市外知名度和竞争力", "推动中山名宴、名菜、名点、名小吃、名店、名厨等评选活动", "推进中山特色食材生产品种培优、品质提升、品牌打造和标准化生产提升行动，增加绿色优质中山特色食材供应", "加强餐饮业食品安全管理，开展质量提升行动和餐饮食品安全行动，提高餐饮业质量安全水平"]⟩
theorem rule_684f81028ada_22 (i : Nat) (e : Evidence) :
    review check_684f81028ada_22 i e = positive check_684f81028ada_22.mode ↔
    e.scope check_684f81028ada_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_684f81028ada_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_684f81028ada_22 i e
example : tests check_684f81028ada_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二十七条（节选）　市人力资源社会保障、农业农村、商务、文化广电旅游等主管部门应当组织和引导中山特色菜相关行业组织、生产经营者通过下列方式宣传、交流、发展中山特色菜：（一）举办或者参加美食博览会、美食节以及名师、名厨交流会等活动，促进饮食文化交流互鉴；（二）举办或者参加技艺研讨、厨艺展示、技能竞赛、菜品展销等活动，促进中山特色菜文化宣传与交流；（三）开发网络适销商品，拓宽电商渠道，设立中山特色菜线上销售专区，销售和推广中山特色菜品和食材；（四）依托自媒体平台传播和网络直播流量优势，利用大数据、人工智能等创新技术推广中山特色菜；（五）在景区、车站、码头、机场以及高速公路服务区等场所，依法设置户外广告、展销厅和餐饮店，广泛宣传中山特色菜；（六）其他宣传交流活动。
按项核对办理要求
-/
def check_684f81028ada_27 : Rule :=
  ⟨"市人力资源社会保障、农业农村、商务、文化广电旅游等主管部门应当组织和引导中山特色菜相关行业组织、生产经营者通过下列方式宣传、交流、发展中山特色菜：", .duty, ["举办或者参加美食博览会、美食节以及名师、名厨交流会等活动，促进饮食文化交流互鉴", "举办或者参加技艺研讨、厨艺展示、技能竞赛、菜品展销等活动，促进中山特色菜文化宣传与交流", "开发网络适销商品，拓宽电商渠道，设立中山特色菜线上销售专区，销售和推广中山特色菜品和食材", "依托自媒体平台传播和网络直播流量优势，利用大数据、人工智能等创新技术推广中山特色菜", "在景区、车站、码头、机场以及高速公路服务区等场所，依法设置户外广告、展销厅和餐饮店，广泛宣传中山特色菜", "其他宣传交流活动"]⟩
theorem rule_684f81028ada_27 (i : Nat) (e : Evidence) :
    review check_684f81028ada_27 i e = positive check_684f81028ada_27.mode ↔
    e.scope check_684f81028ada_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_684f81028ada_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_684f81028ada_27 i e
example : tests check_684f81028ada_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十九条（节选）　行政机关可以采取下列方式指导、提示市场主体依法合规经营：（一）发布一般性的指导意见或者提出具体指导建议；（二）制定、发布相关合同示范文本；（三）对于市场主体容易疏漏的相关事项，通过发送提示信函等方式进行提醒；（四）对有违法行为的市场主体进行规劝、约谈。
按项核对可选方式
-/
def check_29b4573f3cc0_49 : Rule :=
  ⟨"行政机关可以采取下列方式指导、提示市场主体依法合规经营：", .option, ["发布一般性的指导意见或者提出具体指导建议", "制定、发布相关合同示范文本", "对于市场主体容易疏漏的相关事项，通过发送提示信函等方式进行提醒", "对有违法行为的市场主体进行规劝、约谈"]⟩
theorem rule_29b4573f3cc0_49 (i : Nat) (e : Evidence) :
    review check_29b4573f3cc0_49 i e = positive check_29b4573f3cc0_49.mode ↔
    e.scope check_29b4573f3cc0_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29b4573f3cc0_49 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29b4573f3cc0_49 i e
example : tests check_29b4573f3cc0_49 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三十六条（节选）　禁止任何单位或者个人从事下列行为：（一）在公共供水管网系统上盗用水；（二）转供公共供水；（三）毁坏结算水表或者干扰结算水表正常计量；（四）绕过结算水表接管取水；（五）法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_16538e860a12_36 : Rule :=
  ⟨"禁止任何单位或者个人从事下列行为：", .ban, ["在公共供水管网系统上盗用水", "转供公共供水", "毁坏结算水表或者干扰结算水表正常计量", "绕过结算水表接管取水", "法律、法规禁止的其他行为"]⟩
theorem rule_16538e860a12_36 (i : Nat) (e : Evidence) :
    review check_16538e860a12_36 i e = positive check_16538e860a12_36.mode ↔
    e.scope check_16538e860a12_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16538e860a12_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16538e860a12_36 i e
example : tests check_16538e860a12_36 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十七条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_b88b5d80b6ad_17 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_b88b5d80b6ad_17 (i : Nat) (e : Evidence) :
    review check_b88b5d80b6ad_17 i e = positive check_b88b5d80b6ad_17.mode ↔
    e.scope check_b88b5d80b6ad_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b88b5d80b6ad_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b88b5d80b6ad_17 i e
example : tests check_b88b5d80b6ad_17 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十一条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会规定的；（三）法律规定由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_b88b5d80b6ad_31 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会规定的", "法律规定由设区的市制定地方性法规的"]⟩
theorem rule_b88b5d80b6ad_31 (i : Nat) (e : Evidence) :
    review check_b88b5d80b6ad_31 i e = positive check_b88b5d80b6ad_31.mode ↔
    e.scope check_b88b5d80b6ad_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b88b5d80b6ad_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b88b5d80b6ad_31 i e
example : tests check_b88b5d80b6ad_31 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第十五条（节选）　电力设施与农作物、林木相互妨碍时，按照下列规定处理：（一）新建、改建或者扩建电力设施，可能损害农作物或者林木的，电力设施建设单位应当与其产权人或者管理人协商并达成补偿协议，按照国家、省和本市有关规定对其给予一次性经济补偿，需要砍伐、迁移林木的，电力设施建设单位应当依法办理手续；（二）在电力设施保护区内违法种植或者自然生长的林木，可能危及电力设施安全的，电力设施产权人应当告知林木产权人或者管理人依法及时排除障碍，林木产权人、管理人应当及时排除，拒不排除的，电力设施所有人、管理人可以按照规定采取修剪、砍伐或者其他措施处理，并不予补偿。
按项核对办理规定
-/
def check_67ee9cf28507_15 : Rule :=
  ⟨"电力设施与农作物、林木相互妨碍时，按照下列规定处理：", .standard, ["新建、改建或者扩建电力设施，可能损害农作物或者林木的，电力设施建设单位应当与其产权人或者管理人协商并达成补偿协议，按照国家、省和本市有关规定对其给予一次性经济补偿，需要砍伐、迁移林木的，电力设施建设单位应当依法办理手续", "在电力设施保护区内违法种植或者自然生长的林木，可能危及电力设施安全的，电力设施产权人应当告知林木产权人或者管理人依法及时排除障碍，林木产权人、管理人应当及时排除，拒不排除的，电力设施所有人、管理人可以按照规定采取修剪、砍伐或者其他措施处理，并不予补偿"]⟩
theorem rule_67ee9cf28507_15 (i : Nat) (e : Evidence) :
    review check_67ee9cf28507_15 i e = positive check_67ee9cf28507_15.mode ↔
    e.scope check_67ee9cf28507_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67ee9cf28507_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67ee9cf28507_15 i e
example : tests check_67ee9cf28507_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
