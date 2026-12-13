import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第四条（节选）　中国境内外的公司、企业、其它经济组织和个人(以下简称投资者)可以在保税区内投资兴办符合本条例第三条规定的企业或机构。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de36b2fe3259_4 : Rule :=
  ⟨"中国境内外的公司、企业、其它经济组织和个人(以下简称投资者)", "本分句依上下文确定的适用主体", "", "在保税区内投资兴办符合本条例第三条规定的企业或机构", .choice⟩
theorem rule_de36b2fe3259_4 (e : Evidence) :
    review check_de36b2fe3259_4 e = outcome check_de36b2fe3259_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_de36b2fe3259_4.context = .yes ∧ e.party check_de36b2fe3259_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de36b2fe3259_4.action = .yes ∧ qualification check_de36b2fe3259_4 e = .yes :=
  review_iff check_de36b2fe3259_4 e
example : tests check_de36b2fe3259_4 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9a18f0e06cd7_69 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_9a18f0e06cd7_69 (e : Evidence) :
    review check_9a18f0e06cd7_69 e = outcome check_9a18f0e06cd7_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a18f0e06cd7_69.context = .yes ∧ e.party check_9a18f0e06cd7_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a18f0e06cd7_69.action = .yes ∧ qualification check_9a18f0e06cd7_69 e = .yes :=
  review_iff check_9a18f0e06cd7_69 e
example : tests check_9a18f0e06cd7_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第六条（节选）　专门委员会组成人员的人选，必须在市人民代表大会代表中提名；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06b594e3f5ab_6 : Rule :=
  ⟨"专门委员会组成人员的人选，", "本分句依上下文确定的适用主体", "", "在市人民代表大会代表中提名", .duty⟩
theorem rule_06b594e3f5ab_6 (e : Evidence) :
    review check_06b594e3f5ab_6 e = outcome check_06b594e3f5ab_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_06b594e3f5ab_6.context = .yes ∧ e.party check_06b594e3f5ab_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06b594e3f5ab_6.action = .yes ∧ qualification check_06b594e3f5ab_6 e = .yes :=
  review_iff check_06b594e3f5ab_6 e
example : tests check_06b594e3f5ab_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第九条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_89354d4785b3_9 : Rule :=
  ⟨"代表团", "代表团", "", "分设若干代表小组，代表小组会议推选小组召集人", .choice⟩
theorem rule_89354d4785b3_9 (e : Evidence) :
    review check_89354d4785b3_9 e = outcome check_89354d4785b3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_89354d4785b3_9.context = .yes ∧ e.party check_89354d4785b3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89354d4785b3_9.action = .yes ∧ qualification check_89354d4785b3_9 e = .yes :=
  review_iff check_89354d4785b3_9 e
example : tests check_89354d4785b3_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第三条（节选）　台湾同胞投资者经批准后可以从事台湾海峡两岸间的航运业务和货物运输代理业务；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c8eb3e0c3f6_3 : Rule :=
  ⟨"台湾同胞投资者经批准后", "本分句依上下文确定的适用主体", "", "从事台湾海峡两岸间的航运业务和货物运输代理业务", .choice⟩
theorem rule_5c8eb3e0c3f6_3 (e : Evidence) :
    review check_5c8eb3e0c3f6_3 e = outcome check_5c8eb3e0c3f6_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c8eb3e0c3f6_3.context = .yes ∧ e.party check_5c8eb3e0c3f6_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c8eb3e0c3f6_3.action = .yes ∧ qualification check_5c8eb3e0c3f6_3 e = .yes :=
  review_iff check_5c8eb3e0c3f6_3 e
example : tests check_5c8eb3e0c3f6_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当因地制宜组织发展高效节水农业，推广节水灌溉技术，提高农业灌溉用水利用率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b43cc60864e_51 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "因地制宜组织发展高效节水农业，推广节水灌溉技术，提高农业灌溉用水利用率", .duty⟩
theorem rule_7b43cc60864e_51 (e : Evidence) :
    review check_7b43cc60864e_51 e = outcome check_7b43cc60864e_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b43cc60864e_51.context = .yes ∧ e.party check_7b43cc60864e_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b43cc60864e_51.action = .yes ∧ qualification check_7b43cc60864e_51 e = .yes :=
  review_iff check_7b43cc60864e_51 e
example : tests check_7b43cc60864e_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第十二条（节选）　依法登记的涉犬行业协会、动物保护组织等社会组织，应当为其救助留养的犬只，向所在地的区城市管理部门申请办理养犬登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9d12d9a9870_12 : Rule :=
  ⟨"依法登记的涉犬行业协会、动物保护组织等社会组织，", "本分句依上下文确定的适用主体", "", "为其救助留养的犬只，向所在地的区城市管理部门申请办理养犬登记", .duty⟩
theorem rule_a9d12d9a9870_12 (e : Evidence) :
    review check_a9d12d9a9870_12 e = outcome check_a9d12d9a9870_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d12d9a9870_12.context = .yes ∧ e.party check_a9d12d9a9870_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d12d9a9870_12.action = .yes ∧ qualification check_a9d12d9a9870_12 e = .yes :=
  review_iff check_a9d12d9a9870_12 e
example : tests check_a9d12d9a9870_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十三条（节选）　组织者应当在举办活动前七日内，向活动举办地的区城市管理部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9d12d9a9870_33 : Rule :=
  ⟨"组织者", "本分句依上下文确定的适用主体", "", "在举办活动前七日内，向活动举办地的区城市管理部门报告", .duty⟩
theorem rule_a9d12d9a9870_33 (e : Evidence) :
    review check_a9d12d9a9870_33 e = outcome check_a9d12d9a9870_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d12d9a9870_33.context = .yes ∧ e.party check_a9d12d9a9870_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d12d9a9870_33.action = .yes ∧ qualification check_a9d12d9a9870_33 e = .yes :=
  review_iff check_a9d12d9a9870_33 e
example : tests check_a9d12d9a9870_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三十二条（节选）　采取应急响应措施应当预先通知相关单位和人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6b2df6b6a33_32 : Rule :=
  ⟨"采取应急响应措施", "采取应急响应措施", "", "预先通知相关单位和人员", .duty⟩
theorem rule_d6b2df6b6a33_32 (e : Evidence) :
    review check_d6b2df6b6a33_32 e = outcome check_d6b2df6b6a33_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6b2df6b6a33_32.context = .yes ∧ e.party check_d6b2df6b6a33_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6b2df6b6a33_32.action = .yes ∧ qualification check_d6b2df6b6a33_32 e = .yes :=
  review_iff check_d6b2df6b6a33_32 e
example : tests check_d6b2df6b6a33_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第十八条（节选）　在其建设控制地带内进行工程建设，不得破坏摩崖石刻的历史风貌；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f727615c6232_18 : Rule :=
  ⟨"在其建设控制地带内进行工程建设，", "本分句依上下文确定的适用主体", "", "破坏摩崖石刻的历史风貌", .ban⟩
theorem rule_f727615c6232_18 (e : Evidence) :
    review check_f727615c6232_18 e = outcome check_f727615c6232_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f727615c6232_18.context = .yes ∧ e.party check_f727615c6232_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f727615c6232_18.action = .yes ∧ qualification check_f727615c6232_18 e = .yes :=
  review_iff check_f727615c6232_18 e
example : tests check_f727615c6232_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第三十二条（节选）　本市行政区域内除摩崖石刻以外的石刻，可以参照本规定进行管理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f727615c6232_32 : Rule :=
  ⟨"本市行政区域内除摩崖石刻以外的石刻，", "本分句依上下文确定的适用主体", "", "参照本规定进行管理", .choice⟩
theorem rule_f727615c6232_32 (e : Evidence) :
    review check_f727615c6232_32 e = outcome check_f727615c6232_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f727615c6232_32.context = .yes ∧ e.party check_f727615c6232_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f727615c6232_32.action = .yes ∧ qualification check_f727615c6232_32 e = .yes :=
  review_iff check_f727615c6232_32 e
example : tests check_f727615c6232_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第三十六条（节选）　消防救援机构统一组织和指挥火灾现场扑救，应当优先保障遇险人员的生命安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31bbeea1599a_36 : Rule :=
  ⟨"消防救援机构统一组织和指挥火灾现场扑救，", "本分句依上下文确定的适用主体", "优先", "保障遇险人员的生命安全", .duty⟩
theorem rule_31bbeea1599a_36 (e : Evidence) :
    review check_31bbeea1599a_36 e = outcome check_31bbeea1599a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_31bbeea1599a_36.context = .yes ∧ e.party check_31bbeea1599a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31bbeea1599a_36.action = .yes ∧ qualification check_31bbeea1599a_36 e = .yes :=
  review_iff check_31bbeea1599a_36 e
example : tests check_31bbeea1599a_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第三条（节选）　湿地保护应当尊重自然、顺应自然、保护自然，遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则，维护涵养水源、生物多样性、调节气候、改善环境等湿地生态功能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39f63e2f1184_3 : Rule :=
  ⟨"湿地保护", "湿地保护", "", "尊重自然、顺应自然、保护自然，遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则，维护涵养水源、生物多样性、调节气候、改善环境等湿地生态功能", .duty⟩
theorem rule_39f63e2f1184_3 (e : Evidence) :
    review check_39f63e2f1184_3 e = outcome check_39f63e2f1184_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_39f63e2f1184_3.context = .yes ∧ e.party check_39f63e2f1184_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39f63e2f1184_3.action = .yes ∧ qualification check_39f63e2f1184_3 e = .yes :=
  review_iff check_39f63e2f1184_3 e
example : tests check_39f63e2f1184_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第七条（节选）　市人民政府建立湿地智慧管理平台，各有关部门应当将湿地类型、分布、面积、生物多样性、保护与利用、动态监测、异常情况等信息归集至湿地智慧管理平台，联通共享湿地保护、修复、利用以及相关管理信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39f63e2f1184_7 : Rule :=
  ⟨"市人民政府建立湿地智慧管理平台", "各有关部门", "", "将湿地类型、分布、面积、生物多样性、保护与利用、动态监测、异常情况等信息归集至湿地智慧管理平台，联通共享湿地保护、修复、利用以及相关管理信息", .duty⟩
theorem rule_39f63e2f1184_7 (e : Evidence) :
    review check_39f63e2f1184_7 e = outcome check_39f63e2f1184_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_39f63e2f1184_7.context = .yes ∧ e.party check_39f63e2f1184_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39f63e2f1184_7.action = .yes ∧ qualification check_39f63e2f1184_7 e = .yes :=
  review_iff check_39f63e2f1184_7 e
example : tests check_39f63e2f1184_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十二条（节选）　市、县（市、区）自然资源和规划主管部门应当会同林业等有关部门，按照国家和省的统一部署，对本行政区域内的湿地类型、分布、面积、生物多样性、保护与利用等湿地资源情况开展普查调查，组织科学评价并依规定建档。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39f63e2f1184_12 : Rule :=
  ⟨"市、县（市、区）自然资源和规划主管部门", "市、县（市、区）自然资源和规划主管部门", "", "会同林业等有关部门，按照国家和省的统一部署，对本行政区域内的湿地类型、分布、面积、生物多样性、保护与利用等湿地资源情况开展普查调查，组织科学评价并依规定建档", .duty⟩
theorem rule_39f63e2f1184_12 (e : Evidence) :
    review check_39f63e2f1184_12 e = outcome check_39f63e2f1184_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_39f63e2f1184_12.context = .yes ∧ e.party check_39f63e2f1184_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39f63e2f1184_12.action = .yes ∧ qualification check_39f63e2f1184_12 e = .yes :=
  review_iff check_39f63e2f1184_12 e
example : tests check_39f63e2f1184_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十四条（节选）　闽江口、福清湾等滨海湿地，自然资源和规划主管部门应当会同林业等有关部门，采取严格管控围填滨海湿地、防治外来入侵物种、维系湿地底栖生物等保护修复措施，维持滨海湿地生态系统健康。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_39f63e2f1184_24 : Rule :=
  ⟨"闽江口、福清湾等滨海湿地", "自然资源和规划主管部门", "", "会同林业等有关部门，采取严格管控围填滨海湿地、防治外来入侵物种、维系湿地底栖生物等保护修复措施，维持滨海湿地生态系统健康", .duty⟩
theorem rule_39f63e2f1184_24 (e : Evidence) :
    review check_39f63e2f1184_24 e = outcome check_39f63e2f1184_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_39f63e2f1184_24.context = .yes ∧ e.party check_39f63e2f1184_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39f63e2f1184_24.action = .yes ∧ qualification check_39f63e2f1184_24 e = .yes :=
  review_iff check_39f63e2f1184_24 e
example : tests check_39f63e2f1184_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文节选
第十六条（节选）　应急管理部门、公安机关等接到举报后应当依法、及时予以查处。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4e10b88741b1_16 : Rule :=
  ⟨"应急管理部门、公安机关等接到举报后", "本分句依上下文确定的适用主体", "", "依法、及时予以查处", .duty⟩
theorem rule_4e10b88741b1_16 (e : Evidence) :
    review check_4e10b88741b1_16 e = outcome check_4e10b88741b1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e10b88741b1_16.context = .yes ∧ e.party check_4e10b88741b1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e10b88741b1_16.action = .yes ∧ qualification check_4e10b88741b1_16 e = .yes :=
  review_iff check_4e10b88741b1_16 e
example : tests check_4e10b88741b1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第十七条（节选）　尚未成立业主大会或者尚未选举产生业主委员会的住宅区域，可以由所在地的乡（镇）人民政府或者街道办事处组织业主确定物业服务方式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2cc5eec283e_17 : Rule :=
  ⟨"尚未成立业主大会或者尚未选举产生业主委员会的住宅区域，", "本分句依上下文确定的适用主体", "", "由所在地的乡（镇）人民政府或者街道办事处组织业主确定物业服务方式", .choice⟩
theorem rule_e2cc5eec283e_17 (e : Evidence) :
    review check_e2cc5eec283e_17 e = outcome check_e2cc5eec283e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2cc5eec283e_17.context = .yes ∧ e.party check_e2cc5eec283e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2cc5eec283e_17.action = .yes ∧ qualification check_e2cc5eec283e_17 e = .yes :=
  review_iff check_e2cc5eec283e_17 e
example : tests check_e2cc5eec283e_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十条（节选）　私营企业引进的科技人员符合人才引进条件的，经企业所在地市、县(市)工商业联合会或私营企业协会审核并报同级人民政府批准，可以申报所在地常住户口，并享受国家有关优惠取策。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_25865606be1a_20 : Rule :=
  ⟨"私营企业引进的科技人员符合人才引进条件的，经企业所在地市、县(市)工商业联合会或私营企业协会审核并报同级人民政府批准，", "本分句依上下文确定的适用主体", "", "申报所在地常住户口，并享受国家有关优惠取策", .choice⟩
theorem rule_25865606be1a_20 (e : Evidence) :
    review check_25865606be1a_20 e = outcome check_25865606be1a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_25865606be1a_20.context = .yes ∧ e.party check_25865606be1a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25865606be1a_20.action = .yes ∧ qualification check_25865606be1a_20 e = .yes :=
  review_iff check_25865606be1a_20 e
example : tests check_25865606be1a_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第十四条（节选）　医疗保健机构医务人员对有呼吸道症状两周以上以及其它疑似肺结核病的就诊病人，应当将查痰和X线检查列为常规检查，及时发现肺结核病人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0c2c02e092c_14 : Rule :=
  ⟨"医疗保健机构医务人员对有呼吸道症状两周以上以及其它疑似肺结核病的就诊病人，", "本分句依上下文确定的适用主体", "", "将查痰和X线检查列为常规检查，及时发现肺结核病人", .duty⟩
theorem rule_e0c2c02e092c_14 (e : Evidence) :
    review check_e0c2c02e092c_14 e = outcome check_e0c2c02e092c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0c2c02e092c_14.context = .yes ∧ e.party check_e0c2c02e092c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0c2c02e092c_14.action = .yes ∧ qualification check_e0c2c02e092c_14 e = .yes :=
  review_iff check_e0c2c02e092c_14 e
example : tests check_e0c2c02e092c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十四条（节选）　轨道交通运营单位应当定期对轨道交通运营线网组织开展运营安全评估工作，评估结果报市交通运输主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1c8ed7b74ac_34 : Rule :=
  ⟨"轨道交通运营单位", "轨道交通运营单位", "定期", "对轨道交通运营线网组织开展运营安全评估工作，评估结果报市交通运输主管部门备案", .duty⟩
theorem rule_c1c8ed7b74ac_34 (e : Evidence) :
    review check_c1c8ed7b74ac_34 e = outcome check_c1c8ed7b74ac_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_34.context = .yes ∧ e.party check_c1c8ed7b74ac_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_34.action = .yes ∧ qualification check_c1c8ed7b74ac_34 e = .yes :=
  review_iff check_c1c8ed7b74ac_34 e
example : tests check_c1c8ed7b74ac_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十一条（节选）　市城乡建设、交通运输主管部门应当会同公安、消防等部门制定本市轨道交通建设、运营突发事件应急预案，报市人民政府批准后实施，并定期组织演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1c8ed7b74ac_41 : Rule :=
  ⟨"市城乡建设、交通运输主管部门", "市城乡建设、交通运输主管部门", "", "会同公安、消防等部门制定本市轨道交通建设、运营突发事件应急预案，报市人民政府批准后实施，并定期组织演练", .duty⟩
theorem rule_c1c8ed7b74ac_41 (e : Evidence) :
    review check_c1c8ed7b74ac_41 e = outcome check_c1c8ed7b74ac_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_41.context = .yes ∧ e.party check_c1c8ed7b74ac_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_41.action = .yes ∧ qualification check_c1c8ed7b74ac_41 e = .yes :=
  review_iff check_c1c8ed7b74ac_41 e
example : tests check_c1c8ed7b74ac_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十三条（节选）　因自然灾害或者突发事件等严重影响轨道交通安全，无法保证安全运营时，轨道交通运营单位可以暂停运营，及时向市交通运输主管部门报告，并向社会公告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1c8ed7b74ac_43 : Rule :=
  ⟨"因自然灾害或者突发事件等严重影响轨道交通安全，无法保证安全运营时", "轨道交通运营单位", "", "暂停运营，及时向市交通运输主管部门报告，并向社会公告", .choice⟩
theorem rule_c1c8ed7b74ac_43 (e : Evidence) :
    review check_c1c8ed7b74ac_43 e = outcome check_c1c8ed7b74ac_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_43.context = .yes ∧ e.party check_c1c8ed7b74ac_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_43.action = .yes ∧ qualification check_c1c8ed7b74ac_43 e = .yes :=
  review_iff check_c1c8ed7b74ac_43 e
example : tests check_c1c8ed7b74ac_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第四十五条（节选）　轨道交通建设、运营发生安全事故的，轨道交通建设、运营单位应当按照先抢救伤者、后处理事故的原则及时实施救助，排除障碍，维持秩序，尽快恢复建设或者运营，按照应急预案及时向相关主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c1c8ed7b74ac_45 : Rule :=
  ⟨"轨道交通建设、运营发生安全事故的", "轨道交通建设、运营单位", "", "按照先抢救伤者、后处理事故的原则及时实施救助，排除障碍，维持秩序，尽快恢复建设或者运营，按照应急预案及时向相关主管部门报告", .duty⟩
theorem rule_c1c8ed7b74ac_45 (e : Evidence) :
    review check_c1c8ed7b74ac_45 e = outcome check_c1c8ed7b74ac_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1c8ed7b74ac_45.context = .yes ∧ e.party check_c1c8ed7b74ac_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1c8ed7b74ac_45.action = .yes ∧ qualification check_c1c8ed7b74ac_45 e = .yes :=
  review_iff check_c1c8ed7b74ac_45 e
example : tests check_c1c8ed7b74ac_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第十八条（节选）　销售、使用除四害药品和器械，应当符合国家规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d4bce5fd1a53_18 : Rule :=
  ⟨"销售、使用除四害药品和器械，", "本分句依上下文确定的适用主体", "", "符合国家规定", .duty⟩
theorem rule_d4bce5fd1a53_18 (e : Evidence) :
    review check_d4bce5fd1a53_18 e = outcome check_d4bce5fd1a53_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4bce5fd1a53_18.context = .yes ∧ e.party check_d4bce5fd1a53_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4bce5fd1a53_18.action = .yes ∧ qualification check_d4bce5fd1a53_18 e = .yes :=
  review_iff check_d4bce5fd1a53_18 e
example : tests check_d4bce5fd1a53_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
