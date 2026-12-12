import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第三条（节选）　发展规划的编制、实施和相关管理活动，坚持以人为本、统筹兼顾、科学决策的原则。
多项原则分项复核
-/
def check_849a9b82c6da_3 : Rule :=
  ⟨"发展规划的编制、实施和相关管理活动，", "坚持", "以人为本", "统筹兼顾", ["科学决策"]⟩
theorem rule_849a9b82c6da_3 (e : Evidence) :
    review check_849a9b82c6da_3 e = .met ↔ confirmed check_849a9b82c6da_3 e :=
  met_iff check_849a9b82c6da_3 e
example : tests check_849a9b82c6da_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第十七条（节选）　城市公共供水价格遵循补偿成本、合理收益、节约用水、公平负担的原则，
多项原则分项复核
-/
def check_bc9b53592022_17 : Rule :=
  ⟨"城市公共供水价格", "遵循", "补偿成本", "合理收益", ["节约用水", "公平负担"]⟩
theorem rule_bc9b53592022_17 (e : Evidence) :
    review check_bc9b53592022_17 e = .met ↔ confirmed check_bc9b53592022_17 e :=
  met_iff check_bc9b53592022_17 e
example : tests check_bc9b53592022_17 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第四条（节选）　城市轨道交通属于公益性公用事业，遵循政府主导、政策扶持、统筹规划、优先发展、集中管理、安全便捷、规范运营的原则。
多项原则分项复核
-/
def check_9fe057337e06_4 : Rule :=
  ⟨"城市轨道交通属于公益性公用事业，", "遵循", "政府主导", "政策扶持", ["统筹规划", "优先发展", "集中管理", "安全便捷", "规范运营"]⟩
theorem rule_9fe057337e06_4 (e : Evidence) :
    review check_9fe057337e06_4 e = .met ↔ confirmed check_9fe057337e06_4 e :=
  met_iff check_9fe057337e06_4 e
example : tests check_9fe057337e06_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三条（节选）　城镇绿化应当坚持以人为本、生态优先、科学规划、严格保护、共建共享、节约资源的原则。
多项原则分项复核
-/
def check_9068056a7dfd_3 : Rule :=
  ⟨"城镇绿化应当", "坚持", "以人为本", "生态优先", ["科学规划", "严格保护", "共建共享", "节约资源"]⟩
theorem rule_9068056a7dfd_3 (e : Evidence) :
    review check_9068056a7dfd_3 e = .met ↔ confirmed check_9068056a7dfd_3 e :=
  met_iff check_9068056a7dfd_3 e
example : tests check_9068056a7dfd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、共治共享、奖惩结合、整体推进的原则，
多项原则分项复核
-/
def check_7299504fe63b_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "共治共享", ["奖惩结合", "整体推进"]⟩
theorem rule_7299504fe63b_3 (e : Evidence) :
    review check_7299504fe63b_3 e = .met ↔ confirmed check_7299504fe63b_3 e :=
  met_iff check_7299504fe63b_3 e
example : tests check_7299504fe63b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第四条（节选）　水源保护区的保护和管理遵循统一规划、保护优先、预防为主、防治结合的原则，
多项原则分项复核
-/
def check_846d07661d62_4 : Rule :=
  ⟨"水源保护区的保护和管理", "遵循", "统一规划", "保护优先", ["预防为主", "防治结合"]⟩
theorem rule_846d07661d62_4 (e : Evidence) :
    review check_846d07661d62_4 e = .met ↔ confirmed check_846d07661d62_4 e :=
  met_iff check_846d07661d62_4 e
example : tests check_846d07661d62_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第三条（节选）　本市流动人口服务管理遵循以人为本、公平对待、便民高效、合理引导和居住地属地管理的原则。
多项原则分项复核
-/
def check_3ea0235e0099_3 : Rule :=
  ⟨"本市流动人口服务管理", "遵循", "以人为本", "公平对待", ["便民高效", "合理引导和居住地属地管理"]⟩
theorem rule_3ea0235e0099_3 (e : Evidence) :
    review check_3ea0235e0099_3 e = .met ↔ confirmed check_3ea0235e0099_3 e :=
  met_iff check_3ea0235e0099_3 e
example : tests check_3ea0235e0099_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第九条（节选）　生猪定点屠宰厂（场）的设置，实行统一规划、科学布局、集中屠宰、保护环境、有利流通、方便群众的原则。
多项原则分项复核
-/
def check_a2b58e7ec9d4_9 : Rule :=
  ⟨"生猪定点屠宰厂（场）的设置，", "实行", "统一规划", "科学布局", ["集中屠宰", "保护环境", "有利流通", "方便群众"]⟩
theorem rule_a2b58e7ec9d4_9 (e : Evidence) :
    review check_a2b58e7ec9d4_9 e = .met ↔ confirmed check_a2b58e7ec9d4_9 e :=
  met_iff check_a2b58e7ec9d4_9 e
example : tests check_a2b58e7ec9d4_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第四条（节选）　知识产权的促进与保护遵循激励创造、有效运用、依法保护、科学管理的原则。
多项原则分项复核
-/
def check_6932ab7639aa_4 : Rule :=
  ⟨"知识产权的促进与保护", "遵循", "激励创造", "有效运用", ["依法保护", "科学管理"]⟩
theorem rule_6932ab7639aa_4 (e : Evidence) :
    review check_6932ab7639aa_4 e = .met ↔ confirmed check_6932ab7639aa_4 e :=
  met_iff check_6932ab7639aa_4 e
example : tests check_6932ab7639aa_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第三条（节选）　石林风景名胜区的保护依据国务院《风景名胜区条例》以及世界自然遗产地、世界地质公园管理的相关要求，遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_55771e4f3040_3 : Rule :=
  ⟨"石林风景名胜区的保护依据国务院《风景名胜区条例》以及世界自然遗产地、世界地质公园管理的相关要求，", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_55771e4f3040_3 (e : Evidence) :
    review check_55771e4f3040_3 e = .met ↔ confirmed check_55771e4f3040_3 e :=
  met_iff check_55771e4f3040_3 e
example : tests check_55771e4f3040_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第十八条（节选）　征集活动应当遵循自愿、公平原则，
并列原则分项复核
-/
def check_7574ffbe1e09_18 : Rule :=
  ⟨"征集活动应当", "遵循", "自愿", "公平", []⟩
theorem rule_7574ffbe1e09_18 (e : Evidence) :
    review check_7574ffbe1e09_18 e = .met ↔ confirmed check_7574ffbe1e09_18 e :=
  met_iff check_7574ffbe1e09_18 e
example : tests check_7574ffbe1e09_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第四条（节选）　度假区的建设与发展纳入昆明市国民经济和社会发展规划，坚持科学规划、合理开发的原则，
并列原则分项复核
-/
def check_673143c14a88_4 : Rule :=
  ⟨"度假区的建设与发展纳入昆明市国民经济和社会发展规划，", "坚持", "科学规划", "合理开发", []⟩
theorem rule_673143c14a88_4 (e : Evidence) :
    review check_673143c14a88_4 e = .met ↔ confirmed check_673143c14a88_4 e :=
  met_iff check_673143c14a88_4 e
example : tests check_673143c14a88_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
