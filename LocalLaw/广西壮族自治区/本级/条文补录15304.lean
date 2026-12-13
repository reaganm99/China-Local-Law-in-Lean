import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第十六条（节选）　各级人民政府和有关部门应当加强铁路、公路、油气、电力、广播电视和通信等设施的防护联防工作，及时排查安全隐患，化解矛盾纠纷，打击盗窃运输物资、破坏损毁设施等违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d571494e35_16 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "", "加强铁路、公路、油气、电力、广播电视和通信等设施的防护联防工作，及时排查安全隐患，化解矛盾纠纷，打击盗窃运输物资、破坏损毁设施等违法犯罪行为", .duty⟩
theorem rule_64d571494e35_16 (e : Evidence) :
    review check_64d571494e35_16 e = outcome check_64d571494e35_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_16.context = .yes ∧ e.party check_64d571494e35_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_16.action = .yes ∧ qualification check_64d571494e35_16 e = .yes :=
  review_iff check_64d571494e35_16 e
example : tests check_64d571494e35_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第二十条（节选）　各级人民政府和有关部门应当依法加强对互联网的监管，建立健全互联网治安综合防控体系，预防和打击网络违法犯罪行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d571494e35_20 : Rule :=
  ⟨"各级人民政府和有关部门", "各级人民政府和有关部门", "依法", "加强对互联网的监管，建立健全互联网治安综合防控体系，预防和打击网络违法犯罪行为", .duty⟩
theorem rule_64d571494e35_20 (e : Evidence) :
    review check_64d571494e35_20 e = outcome check_64d571494e35_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_20.context = .yes ∧ e.party check_64d571494e35_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_20.action = .yes ∧ qualification check_64d571494e35_20 e = .yes :=
  review_iff check_64d571494e35_20 e
example : tests check_64d571494e35_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十九条（节选）　各级综治委应当加强对社会治安综合治理工作的监督检查，研究协调解决社会治安综合治理工作中的问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64d571494e35_39 : Rule :=
  ⟨"各级综治委", "本分句依上下文确定的适用主体", "", "加强对社会治安综合治理工作的监督检查，研究协调解决社会治安综合治理工作中的问题", .duty⟩
theorem rule_64d571494e35_39 (e : Evidence) :
    review check_64d571494e35_39 e = outcome check_64d571494e35_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_64d571494e35_39.context = .yes ∧ e.party check_64d571494e35_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64d571494e35_39.action = .yes ∧ qualification check_64d571494e35_39 e = .yes :=
  review_iff check_64d571494e35_39 e
example : tests check_64d571494e35_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十一条（节选）　人工终止妊娠手术应当由具有相应资格的医疗保健机构或者计划生育技术服务机构施行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff5086ee6d4a_11 : Rule :=
  ⟨"人工终止妊娠手术", "本分句依上下文确定的适用主体", "", "由具有相应资格的医疗保健机构或者计划生育技术服务机构施行", .duty⟩
theorem rule_ff5086ee6d4a_11 (e : Evidence) :
    review check_ff5086ee6d4a_11 e = outcome check_ff5086ee6d4a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_11.context = .yes ∧ e.party check_ff5086ee6d4a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_11.action = .yes ∧ qualification check_ff5086ee6d4a_11 e = .yes :=
  review_iff check_ff5086ee6d4a_11 e
example : tests check_ff5086ee6d4a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十六条（节选）　施行人工终止妊娠手术的机构购买终止妊娠药品，应当向药品生产、批发企业出示相关资格证明，并建立真实、完整的终止妊娠药品购买、使用记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff5086ee6d4a_16 : Rule :=
  ⟨"施行人工终止妊娠手术的机构购买终止妊娠药品，", "本分句依上下文确定的适用主体", "", "向药品生产、批发企业出示相关资格证明，并建立真实、完整的终止妊娠药品购买、使用记录", .duty⟩
theorem rule_ff5086ee6d4a_16 (e : Evidence) :
    review check_ff5086ee6d4a_16 e = outcome check_ff5086ee6d4a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_16.context = .yes ∧ e.party check_ff5086ee6d4a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_16.action = .yes ∧ qualification check_ff5086ee6d4a_16 e = .yes :=
  review_iff check_ff5086ee6d4a_16 e
example : tests check_ff5086ee6d4a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第十七条（节选）　药品生产、批发企业销售终止妊娠药品时，应当查验购药者的相关资格证明，并建立真实、完整的购销记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ff5086ee6d4a_17 : Rule :=
  ⟨"药品生产、批发企业销售终止妊娠药品时，", "本分句依上下文确定的适用主体", "", "查验购药者的相关资格证明，并建立真实、完整的购销记录", .duty⟩
theorem rule_ff5086ee6d4a_17 (e : Evidence) :
    review check_ff5086ee6d4a_17 e = outcome check_ff5086ee6d4a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ff5086ee6d4a_17.context = .yes ∧ e.party check_ff5086ee6d4a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ff5086ee6d4a_17.action = .yes ∧ qualification check_ff5086ee6d4a_17 e = .yes :=
  review_iff check_ff5086ee6d4a_17 e
example : tests check_ff5086ee6d4a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第三十七条（节选）　对尚未列入国家规定管制、具有成瘾性的物质，自治区人民政府公安机关应当会同卫生健康、药品监督管理等部门组织专家进行风险评估；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fc4f32a08667_37 : Rule :=
  ⟨"对尚未列入国家规定管制、具有成瘾性的物质", "自治区人民政府公安机关", "", "会同卫生健康、药品监督管理等部门组织专家进行风险评估", .duty⟩
theorem rule_fc4f32a08667_37 (e : Evidence) :
    review check_fc4f32a08667_37 e = outcome check_fc4f32a08667_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc4f32a08667_37.context = .yes ∧ e.party check_fc4f32a08667_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc4f32a08667_37.action = .yes ∧ qualification check_fc4f32a08667_37 e = .yes :=
  review_iff check_fc4f32a08667_37 e
example : tests check_fc4f32a08667_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十四条（节选）　企业法人营业执照或者营业执照是私营企业从事经营活动的合法凭证，除市场监督管理部门外，任何单位和个人不得扣缴或者吊销。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a9b32ae00ee_24 : Rule :=
  ⟨"企业法人营业执照或者营业执照是私营企业从事经营活动的合法凭证，除市场监督管理部门外", "任何单位和个人", "", "扣缴或者吊销", .ban⟩
theorem rule_7a9b32ae00ee_24 (e : Evidence) :
    review check_7a9b32ae00ee_24 e = outcome check_7a9b32ae00ee_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9b32ae00ee_24.context = .yes ∧ e.party check_7a9b32ae00ee_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9b32ae00ee_24.action = .yes ∧ qualification check_7a9b32ae00ee_24 e = .yes :=
  review_iff check_7a9b32ae00ee_24 e
example : tests check_7a9b32ae00ee_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十六条（节选）　县级以上人民政府应当将科学技术基础设施建设纳入预算内基本建设支出计划，支持科学技术研究基地和创新平台建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54b7a84fb807_16 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将科学技术基础设施建设纳入预算内基本建设支出计划，支持科学技术研究基地和创新平台建设", .duty⟩
theorem rule_54b7a84fb807_16 (e : Evidence) :
    review check_54b7a84fb807_16 e = outcome check_54b7a84fb807_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_16.context = .yes ∧ e.party check_54b7a84fb807_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_16.action = .yes ∧ qualification check_54b7a84fb807_16 e = .yes :=
  review_iff check_54b7a84fb807_16 e
example : tests check_54b7a84fb807_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十二条（节选）　各级人民政府应当鼓励和引导科学技术服务机构、科技特派员和群众性科学技术组织等为农业创新发展提供科学技术服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54b7a84fb807_52 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "鼓励和引导科学技术服务机构、科技特派员和群众性科学技术组织等为农业创新发展提供科学技术服务", .duty⟩
theorem rule_54b7a84fb807_52 (e : Evidence) :
    review check_54b7a84fb807_52 e = outcome check_54b7a84fb807_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_52.context = .yes ∧ e.party check_54b7a84fb807_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_52.action = .yes ∧ qualification check_54b7a84fb807_52 e = .yes :=
  review_iff check_54b7a84fb807_52 e
example : tests check_54b7a84fb807_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十四条（节选）　县级以上人民政府自然资源部门在编制建设用地供应计划时，应当充分保障战略性新兴产业、高新技术产业等科技创新产业的空间需求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54b7a84fb807_74 : Rule :=
  ⟨"县级以上人民政府自然资源部门在编制建设用地供应计划时，", "本分句依上下文确定的适用主体", "", "充分保障战略性新兴产业、高新技术产业等科技创新产业的空间需求", .duty⟩
theorem rule_54b7a84fb807_74 (e : Evidence) :
    review check_54b7a84fb807_74 e = outcome check_54b7a84fb807_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_54b7a84fb807_74.context = .yes ∧ e.party check_54b7a84fb807_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54b7a84fb807_74.action = .yes ∧ qualification check_54b7a84fb807_74 e = .yes :=
  review_iff check_54b7a84fb807_74 e
example : tests check_54b7a84fb807_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十七条（节选）　发现虐待、遗弃、性侵害、非法限制人身自由等侵害疑似精神障碍患者行为的，应当及时向公安机关报告，并提供必要的保护和帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84890e31113d_17 : Rule :=
  ⟨"发现虐待、遗弃、性侵害、非法限制人身自由等侵害疑似精神障碍患者行为的，", "本分句依上下文确定的适用主体", "及时", "向公安机关报告，并提供必要的保护和帮助", .duty⟩
theorem rule_84890e31113d_17 (e : Evidence) :
    review check_84890e31113d_17 e = outcome check_84890e31113d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_17.context = .yes ∧ e.party check_84890e31113d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_17.action = .yes ∧ qualification check_84890e31113d_17 e = .yes :=
  review_iff check_84890e31113d_17 e
example : tests check_84890e31113d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十六条（节选）　县级以上人民政府应当保障公立精神卫生医疗机构和强制医疗机构建设、人才培养等所需的经费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84890e31113d_36 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "保障公立精神卫生医疗机构和强制医疗机构建设、人才培养等所需的经费", .duty⟩
theorem rule_84890e31113d_36 (e : Evidence) :
    review check_84890e31113d_36 e = outcome check_84890e31113d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_84890e31113d_36.context = .yes ∧ e.party check_84890e31113d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84890e31113d_36.action = .yes ∧ qualification check_84890e31113d_36 e = .yes :=
  review_iff check_84890e31113d_36 e
example : tests check_84890e31113d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十九条（节选）　建设工程选址，应当尽可能避开不可移动红色资源；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e52eec342f2_19 : Rule :=
  ⟨"建设工程选址，", "本分句依上下文确定的适用主体", "", "尽可能避开不可移动红色资源", .duty⟩
theorem rule_0e52eec342f2_19 (e : Evidence) :
    review check_0e52eec342f2_19 e = outcome check_0e52eec342f2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_19.context = .yes ∧ e.party check_0e52eec342f2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_19.action = .yes ∧ qualification check_0e52eec342f2_19 e = .yes :=
  review_iff check_0e52eec342f2_19 e
example : tests check_0e52eec342f2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十条（节选）　县级以上人民政府应当根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e52eec342f2_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据不可移动红色资源的规模、内容、周边环境的历史和现实情况，合理划定保护范围并予以公布", .duty⟩
theorem rule_0e52eec342f2_20 (e : Evidence) :
    review check_0e52eec342f2_20 e = outcome check_0e52eec342f2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_20.context = .yes ∧ e.party check_0e52eec342f2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_20.action = .yes ∧ qualification check_0e52eec342f2_20 e = .yes :=
  review_iff check_0e52eec342f2_20 e
example : tests check_0e52eec342f2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十二条（节选）　已公布的红色资源，因保护不力，使其历史文化价值受到严重影响的，公布的人民政府应当将其列入警示名单，予以公布，责成保护责任人限期采取补救措施，防止情况继续恶化，并完善保护制度，加强保护工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e52eec342f2_22 : Rule :=
  ⟨"已公布的红色资源，因保护不力，使其历史文化价值受到严重影响的", "公布的人民政府", "", "将其列入警示名单，予以公布，责成保护责任人限期采取补救措施，防止情况继续恶化，并完善保护制度，加强保护工作", .duty⟩
theorem rule_0e52eec342f2_22 (e : Evidence) :
    review check_0e52eec342f2_22 e = outcome check_0e52eec342f2_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_22.context = .yes ∧ e.party check_0e52eec342f2_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_22.action = .yes ∧ qualification check_0e52eec342f2_22 e = .yes :=
  review_iff check_0e52eec342f2_22 e
example : tests check_0e52eec342f2_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十八条（节选）　非国有红色资源有损毁危险，保护责任人不具备本条例规定的修缮、修复能力的，县级以上红色资源管理部门应当给予帮助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e52eec342f2_28 : Rule :=
  ⟨"非国有红色资源有损毁危险，保护责任人不具备本条例规定的修缮、修复能力的", "县级以上红色资源管理部门", "", "给予帮助", .duty⟩
theorem rule_0e52eec342f2_28 (e : Evidence) :
    review check_0e52eec342f2_28 e = outcome check_0e52eec342f2_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e52eec342f2_28.context = .yes ∧ e.party check_0e52eec342f2_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e52eec342f2_28.action = .yes ∧ qualification check_0e52eec342f2_28 e = .yes :=
  review_iff check_0e52eec342f2_28 e
example : tests check_0e52eec342f2_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第十七条（节选）　职业学校、职业培训机构变更举办者、名称、办学层次、类别，或者分立、合并、终止，应当经原审批机关批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_389391b7d573_17 : Rule :=
  ⟨"职业学校、职业培训机构变更举办者、名称、办学层次、类别，或者分立、合并、终止，", "本分句依上下文确定的适用主体", "", "经原审批机关批准", .duty⟩
theorem rule_389391b7d573_17 (e : Evidence) :
    review check_389391b7d573_17 e = outcome check_389391b7d573_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_389391b7d573_17.context = .yes ∧ e.party check_389391b7d573_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_389391b7d573_17.action = .yes ∧ qualification check_389391b7d573_17 e = .yes :=
  review_iff check_389391b7d573_17 e
example : tests check_389391b7d573_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d74487163e
原文节选
第二十二条（节选）　职业学校、职业培训机构应当大力推行校企合作、工学结合等人才培养模式，强化实践和实训环节教学，提高学生的实践能力和职业技能。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_389391b7d573_22 : Rule :=
  ⟨"职业学校、职业培训机构", "职业学校、职业培训机构", "", "大力推行校企合作、工学结合等人才培养模式，强化实践和实训环节教学，提高学生的实践能力和职业技能", .duty⟩
theorem rule_389391b7d573_22 (e : Evidence) :
    review check_389391b7d573_22 e = outcome check_389391b7d573_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_389391b7d573_22.context = .yes ∧ e.party check_389391b7d573_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_389391b7d573_22.action = .yes ∧ qualification check_389391b7d573_22 e = .yes :=
  review_iff check_389391b7d573_22 e
example : tests check_389391b7d573_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第七条（节选）　航道规划应当包括航道的功能定位、规划目标、发展规划技术等级、规划实施步骤以及保障措施等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d04208e346a6_7 : Rule :=
  ⟨"航道规划", "航道规划", "", "包括航道的功能定位、规划目标、发展规划技术等级、规划实施步骤以及保障措施等内容", .duty⟩
theorem rule_d04208e346a6_7 (e : Evidence) :
    review check_d04208e346a6_7 e = outcome check_d04208e346a6_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_7.context = .yes ∧ e.party check_d04208e346a6_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_7.action = .yes ∧ qualification check_d04208e346a6_7 e = .yes :=
  review_iff check_d04208e346a6_7 e
example : tests check_d04208e346a6_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第九条（节选）　涉及海域、重要渔业水域的，应当有同级海洋、农业农村主管部门参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d04208e346a6_9 : Rule :=
  ⟨"涉及海域、重要渔业水域的，", "本分句依上下文确定的适用主体", "", "有同级海洋、农业农村主管部门参加", .duty⟩
theorem rule_d04208e346a6_9 (e : Evidence) :
    review check_d04208e346a6_9 e = outcome check_d04208e346a6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_9.context = .yes ∧ e.party check_d04208e346a6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_9.action = .yes ∧ qualification check_d04208e346a6_9 e = .yes :=
  review_iff check_d04208e346a6_9 e
example : tests check_d04208e346a6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十二条（节选）　在航道上建设桥梁或者其他永久性跨（过、临）河建筑物、构筑物，在建筑物、构筑物的上下游各二百米范围内，建设单位应当在建设前按照国家规定的通航标准和技术要求进行疏浚。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d04208e346a6_22 : Rule :=
  ⟨"在航道上建设桥梁或者其他永久性跨（过、临）河建筑物、构筑物，在建筑物、构筑物的上下游各二百米范围内", "建设单位", "", "在建设前按照国家规定的通航标准和技术要求进行疏浚", .duty⟩
theorem rule_d04208e346a6_22 (e : Evidence) :
    review check_d04208e346a6_22 e = outcome check_d04208e346a6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_22.context = .yes ∧ e.party check_d04208e346a6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_22.action = .yes ∧ qualification check_d04208e346a6_22 e = .yes :=
  review_iff check_d04208e346a6_22 e
example : tests check_d04208e346a6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二十五条（节选）　单位或者个人作业完毕后应当及时清除影响航道通航条件的临时设施及其残留物。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d04208e346a6_25 : Rule :=
  ⟨"单位或者个人作业完毕后", "本分句依上下文确定的适用主体", "及时", "清除影响航道通航条件的临时设施及其残留物", .duty⟩
theorem rule_d04208e346a6_25 (e : Evidence) :
    review check_d04208e346a6_25 e = outcome check_d04208e346a6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d04208e346a6_25.context = .yes ∧ e.party check_d04208e346a6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d04208e346a6_25.action = .yes ∧ qualification check_d04208e346a6_25 e = .yes :=
  review_iff check_d04208e346a6_25 e
example : tests check_d04208e346a6_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十三条（节选）　县级以上人民政府卫生健康、交通运输等部门应当在车站、码头、机场以及公共汽车停靠站（点）等显著位置设置艾滋病防治广告牌或者公益广告；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_13 : Rule :=
  ⟨"县级以上人民政府卫生健康、交通运输等部门", "县级以上人民政府卫生健康、交通运输等部门", "", "在车站、码头、机场以及公共汽车停靠站（点）等显著位置设置艾滋病防治广告牌或者公益广告", .duty⟩
theorem rule_6bd0c9510954_13 (e : Evidence) :
    review check_6bd0c9510954_13 e = outcome check_6bd0c9510954_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_13.context = .yes ∧ e.party check_6bd0c9510954_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_13.action = .yes ∧ qualification check_6bd0c9510954_13 e = .yes :=
  review_iff check_6bd0c9510954_13 e
example : tests check_6bd0c9510954_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十条（节选）　开展孕产期保健以及助产技术服务的医疗卫生机构应当结合孕产期保健服务，为孕产妇提供免费艾滋病筛查检测；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_20 : Rule :=
  ⟨"开展孕产期保健以及助产技术服务的医疗卫生机构", "开展孕产期保健以及助产技术服务的医疗卫生机构", "", "结合孕产期保健服务，为孕产妇提供免费艾滋病筛查检测", .duty⟩
theorem rule_6bd0c9510954_20 (e : Evidence) :
    review check_6bd0c9510954_20 e = outcome check_6bd0c9510954_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_20.context = .yes ∧ e.party check_6bd0c9510954_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_20.action = .yes ∧ qualification check_6bd0c9510954_20 e = .yes :=
  review_iff check_6bd0c9510954_20 e
example : tests check_6bd0c9510954_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十五条（节选）　各级人民政府应当组织建立和完善安全套供应网络，推广使用安全套，加强艾滋病预防工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_25 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "组织建立和完善安全套供应网络，推广使用安全套，加强艾滋病预防工作", .duty⟩
theorem rule_6bd0c9510954_25 (e : Evidence) :
    review check_6bd0c9510954_25 e = outcome check_6bd0c9510954_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_25.context = .yes ∧ e.party check_6bd0c9510954_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_25.action = .yes ∧ qualification check_6bd0c9510954_25 e = .yes :=
  review_iff check_6bd0c9510954_25 e
example : tests check_6bd0c9510954_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十条（节选）　县级以上人民政府应当加强艾滋病检测网络建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_30 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强艾滋病检测网络建设", .duty⟩
theorem rule_6bd0c9510954_30 (e : Evidence) :
    review check_6bd0c9510954_30 e = outcome check_6bd0c9510954_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_30.context = .yes ∧ e.party check_6bd0c9510954_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_30.action = .yes ∧ qualification check_6bd0c9510954_30 e = .yes :=
  review_iff check_6bd0c9510954_30 e
example : tests check_6bd0c9510954_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十一条（节选）　艾滋病咨询检测机构应当向社会公开服务地址和联系方式，为自愿接受艾滋病咨询、检测的人员提供免费服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_31 : Rule :=
  ⟨"艾滋病咨询检测机构", "艾滋病咨询检测机构", "", "向社会公开服务地址和联系方式，为自愿接受艾滋病咨询、检测的人员提供免费服务", .duty⟩
theorem rule_6bd0c9510954_31 (e : Evidence) :
    review check_6bd0c9510954_31 e = outcome check_6bd0c9510954_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_31.context = .yes ∧ e.party check_6bd0c9510954_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_31.action = .yes ∧ qualification check_6bd0c9510954_31 e = .yes :=
  review_iff check_6bd0c9510954_31 e
example : tests check_6bd0c9510954_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十四条（节选）　县级以上人民政府卫生健康行政部门应当对被监管人员的艾滋病检测、治疗工作予以技术支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_34 : Rule :=
  ⟨"县级以上人民政府卫生健康行政部门", "县级以上人民政府卫生健康行政部门", "", "对被监管人员的艾滋病检测、治疗工作予以技术支持和配合", .duty⟩
theorem rule_6bd0c9510954_34 (e : Evidence) :
    review check_6bd0c9510954_34 e = outcome check_6bd0c9510954_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_34.context = .yes ∧ e.party check_6bd0c9510954_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_34.action = .yes ∧ qualification check_6bd0c9510954_34 e = .yes :=
  review_iff check_6bd0c9510954_34 e
example : tests check_6bd0c9510954_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十八条（节选）　居民委员会、村民委员会、村卫生室、社区卫生服务机构应当协助有关部门开展医学随访。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_38 : Rule :=
  ⟨"居民委员会、村民委员会、村卫生室、社区卫生服务机构", "居民委员会、村民委员会、村卫生室、社区卫生服务机构", "", "协助有关部门开展医学随访", .duty⟩
theorem rule_6bd0c9510954_38 (e : Evidence) :
    review check_6bd0c9510954_38 e = outcome check_6bd0c9510954_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_38.context = .yes ∧ e.party check_6bd0c9510954_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_38.action = .yes ∧ qualification check_6bd0c9510954_38 e = .yes :=
  review_iff check_6bd0c9510954_38 e
example : tests check_6bd0c9510954_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十九条（节选）　县级以上人民政府卫生健康行政部门应当成立艾滋病治疗专家组，负责本行政区域内艾滋病治疗的技术指导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bd0c9510954_39 : Rule :=
  ⟨"县级以上人民政府卫生健康行政部门", "县级以上人民政府卫生健康行政部门", "", "成立艾滋病治疗专家组，负责本行政区域内艾滋病治疗的技术指导", .duty⟩
theorem rule_6bd0c9510954_39 (e : Evidence) :
    review check_6bd0c9510954_39 e = outcome check_6bd0c9510954_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_39.context = .yes ∧ e.party check_6bd0c9510954_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_39.action = .yes ∧ qualification check_6bd0c9510954_39 e = .yes :=
  review_iff check_6bd0c9510954_39 e
example : tests check_6bd0c9510954_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第三条（节选）　文化、教育、科学技术、广播电视、新闻出版、工商、公安、海关等有关部门，应当依照各自的职责，协助著作权行政管理部门做好著作权的管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efda952372af_3 : Rule :=
  ⟨"文化、教育、科学技术、广播电视、新闻出版、工商、公安、海关等有关部门，", "本分句依上下文确定的适用主体", "", "依照各自的职责，协助著作权行政管理部门做好著作权的管理工作", .duty⟩
theorem rule_efda952372af_3 (e : Evidence) :
    review check_efda952372af_3 e = outcome check_efda952372af_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_efda952372af_3.context = .yes ∧ e.party check_efda952372af_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efda952372af_3.action = .yes ∧ qualification check_efda952372af_3 e = .yes :=
  review_iff check_efda952372af_3 e
example : tests check_efda952372af_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十五条（节选）　著作权行政管理部门在查处侵权行为时，对涉嫌犯罪的案件，应当移送司法机关依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_efda952372af_25 : Rule :=
  ⟨"著作权行政管理部门在查处侵权行为时，对涉嫌犯罪的案件，", "本分句依上下文确定的适用主体", "", "移送司法机关依法处理", .duty⟩
theorem rule_efda952372af_25 (e : Evidence) :
    review check_efda952372af_25 e = outcome check_efda952372af_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_efda952372af_25.context = .yes ∧ e.party check_efda952372af_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efda952372af_25.action = .yes ∧ qualification check_efda952372af_25 e = .yes :=
  review_iff check_efda952372af_25 e
example : tests check_efda952372af_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十六条（节选）　蚕种标识应当注明品种名称、生产单位、单位地址、许可证号、卵量、蚕种编号、产地、生产日期、出库日期、执行标准等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8917d8171631_16 : Rule :=
  ⟨"蚕种标识", "本分句依上下文确定的适用主体", "", "注明品种名称、生产单位、单位地址、许可证号、卵量、蚕种编号、产地、生产日期、出库日期、执行标准等内容", .duty⟩
theorem rule_8917d8171631_16 (e : Evidence) :
    review check_8917d8171631_16 e = outcome check_8917d8171631_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8917d8171631_16.context = .yes ∧ e.party check_8917d8171631_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8917d8171631_16.action = .yes ∧ qualification check_8917d8171631_16 e = .yes :=
  review_iff check_8917d8171631_16 e
example : tests check_8917d8171631_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十条（节选）　蚕种和商品小蚕生产经营者应当建立蚕种和商品小蚕生产、经营档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8917d8171631_20 : Rule :=
  ⟨"蚕种和商品小蚕生产经营者", "蚕种和商品小蚕生产经营者", "", "建立蚕种和商品小蚕生产、经营档案", .duty⟩
theorem rule_8917d8171631_20 (e : Evidence) :
    review check_8917d8171631_20 e = outcome check_8917d8171631_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8917d8171631_20.context = .yes ∧ e.party check_8917d8171631_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8917d8171631_20.action = .yes ∧ qualification check_8917d8171631_20 e = .yes :=
  review_iff check_8917d8171631_20 e
example : tests check_8917d8171631_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第九条（节选）　预防接种证实行儿童一人一证，不得伪造、涂改或者转借他人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb4dc76cee02_9 : Rule :=
  ⟨"预防接种证实行儿童一人一证，", "本分句依上下文确定的适用主体", "", "伪造、涂改或者转借他人", .ban⟩
theorem rule_bb4dc76cee02_9 (e : Evidence) :
    review check_bb4dc76cee02_9 e = outcome check_bb4dc76cee02_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4dc76cee02_9.context = .yes ∧ e.party check_bb4dc76cee02_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4dc76cee02_9.action = .yes ∧ qualification check_bb4dc76cee02_9 e = .yes :=
  review_iff check_bb4dc76cee02_9 e
example : tests check_bb4dc76cee02_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十条（节选）　暂住地医疗保健机构应当为其进行预防接种。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb4dc76cee02_10 : Rule :=
  ⟨"暂住地医疗保健机构", "暂住地医疗保健机构", "", "为其进行预防接种", .duty⟩
theorem rule_bb4dc76cee02_10 (e : Evidence) :
    review check_bb4dc76cee02_10 e = outcome check_bb4dc76cee02_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4dc76cee02_10.context = .yes ∧ e.party check_bb4dc76cee02_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4dc76cee02_10.action = .yes ∧ qualification check_bb4dc76cee02_10 e = .yes :=
  review_iff check_bb4dc76cee02_10 e
example : tests check_bb4dc76cee02_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计划免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857dc84172f
原文节选
第十四条（节选）　当事人对上一级鉴定结论仍有异议的，可以依法向人民法院提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bb4dc76cee02_14 : Rule :=
  ⟨"当事人对上一级鉴定结论仍有异议的，", "本分句依上下文确定的适用主体", "依法", "向人民法院提起诉讼", .choice⟩
theorem rule_bb4dc76cee02_14 (e : Evidence) :
    review check_bb4dc76cee02_14 e = outcome check_bb4dc76cee02_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bb4dc76cee02_14.context = .yes ∧ e.party check_bb4dc76cee02_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bb4dc76cee02_14.action = .yes ∧ qualification check_bb4dc76cee02_14 e = .yes :=
  review_iff check_bb4dc76cee02_14 e
example : tests check_bb4dc76cee02_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十六条（节选）　新增加检验、测试项目必须申请单项计量认证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0e9ac936dafa_16 : Rule :=
  ⟨"新增加检验、测试项目", "新增加检验、测试项目", "", "申请单项计量认证", .duty⟩
theorem rule_0e9ac936dafa_16 (e : Evidence) :
    review check_0e9ac936dafa_16 e = outcome check_0e9ac936dafa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e9ac936dafa_16.context = .yes ∧ e.party check_0e9ac936dafa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e9ac936dafa_16.action = .yes ∧ qualification check_0e9ac936dafa_16 e = .yes :=
  review_iff check_0e9ac936dafa_16 e
example : tests check_0e9ac936dafa_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三条（节选）　边防治安管理工作应当坚持安全稳定、开放有序、依法管理、高效便民的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_3 : Rule :=
  ⟨"边防治安管理工作", "边防治安管理工作", "", "坚持安全稳定、开放有序、依法管理、高效便民的原则", .duty⟩
theorem rule_a3235f4120e7_3 (e : Evidence) :
    review check_a3235f4120e7_3 e = outcome check_a3235f4120e7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_3.context = .yes ∧ e.party check_a3235f4120e7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_3.action = .yes ∧ qualification check_a3235f4120e7_3 e = .yes :=
  review_iff check_a3235f4120e7_3 e
example : tests check_a3235f4120e7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第六条（节选）　自治区人民政府和边境地区、沿海地区各级人民政府应当加强对边防治安管理工作的领导，组织、协调、指导本行政区域内的边防治安管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_6 : Rule :=
  ⟨"自治区人民政府和边境地区、沿海地区各级人民政府", "自治区人民政府和边境地区、沿海地区各级人民政府", "", "加强对边防治安管理工作的领导，组织、协调、指导本行政区域内的边防治安管理工作", .duty⟩
theorem rule_a3235f4120e7_6 (e : Evidence) :
    review check_a3235f4120e7_6 e = outcome check_a3235f4120e7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_6.context = .yes ∧ e.party check_a3235f4120e7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_6.action = .yes ∧ qualification check_a3235f4120e7_6 e = .yes :=
  review_iff check_a3235f4120e7_6 e
example : tests check_a3235f4120e7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第七条（节选）　县级以上人民政府民政、自然资源、生态环境、交通运输、农业农村、商务、文化和旅游、外事、市场监督管理、林业等部门和海关、海事部门，应当按照各自职责，配合做好边防治安管理和服务的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_7 : Rule :=
  ⟨"县级以上人民政府民政、自然资源、生态环境、交通运输、农业农村、商务、文化和旅游、外事、市场监督管理、林业等部门和海关、海事部门，", "本分句依上下文确定的适用主体", "", "按照各自职责，配合做好边防治安管理和服务的相关工作", .duty⟩
theorem rule_a3235f4120e7_7 (e : Evidence) :
    review check_a3235f4120e7_7 e = outcome check_a3235f4120e7_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_7.context = .yes ∧ e.party check_a3235f4120e7_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_7.action = .yes ∧ qualification check_a3235f4120e7_7 e = .yes :=
  review_iff check_a3235f4120e7_7 e
example : tests check_a3235f4120e7_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十一条（节选）　边境地区、沿海地区人民政府根据边防治安管理需要，可以聘请边防协管人员，协助移民管理机构、公安机关开展边防治安管理工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_11 : Rule :=
  ⟨"边境地区、沿海地区人民政府根据边防治安管理需要，", "本分句依上下文确定的适用主体", "", "聘请边防协管人员，协助移民管理机构、公安机关开展边防治安管理工作", .choice⟩
theorem rule_a3235f4120e7_11 (e : Evidence) :
    review check_a3235f4120e7_11 e = outcome check_a3235f4120e7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_11.context = .yes ∧ e.party check_a3235f4120e7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_11.action = .yes ∧ qualification check_a3235f4120e7_11 e = .yes :=
  review_iff check_a3235f4120e7_11 e
example : tests check_a3235f4120e7_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十二条（节选）　移民管理机构、公安机关应当加强边防治安宣传，提高边防治安意识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_12 : Rule :=
  ⟨"移民管理机构、公安机关", "移民管理机构、公安机关", "", "加强边防治安宣传，提高边防治安意识", .duty⟩
theorem rule_a3235f4120e7_12 (e : Evidence) :
    review check_a3235f4120e7_12 e = outcome check_a3235f4120e7_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_12.context = .yes ∧ e.party check_a3235f4120e7_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_12.action = .yes ∧ qualification check_a3235f4120e7_12 e = .yes :=
  review_iff check_a3235f4120e7_12 e
example : tests check_a3235f4120e7_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十四条（节选）　移民管理机构、公安机关应当为边境互市贸易区、互市贸易点、互市贸易市场、边境经济开发区、边境旅游景区、跨境合作区提供便民利民的管理和服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_14 : Rule :=
  ⟨"移民管理机构、公安机关", "移民管理机构、公安机关", "", "为边境互市贸易区、互市贸易点、互市贸易市场、边境经济开发区、边境旅游景区、跨境合作区提供便民利民的管理和服务", .duty⟩
theorem rule_a3235f4120e7_14 (e : Evidence) :
    review check_a3235f4120e7_14 e = outcome check_a3235f4120e7_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_14.context = .yes ∧ e.party check_a3235f4120e7_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_14.action = .yes ∧ qualification check_a3235f4120e7_14 e = .yes :=
  review_iff check_a3235f4120e7_14 e
example : tests check_a3235f4120e7_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十一条（节选）　船舶和人员需要进入界河（江、湖）活动的，应当由有关主管部门批准或者备案，遵守国家有关规定和国家与邻国之间的协议、协定，并接受公安机关的查验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_21 : Rule :=
  ⟨"船舶和人员需要进入界河（江、湖）活动的，", "本分句依上下文确定的适用主体", "", "由有关主管部门批准或者备案，遵守国家有关规定和国家与邻国之间的协议、协定，并接受公安机关的查验", .duty⟩
theorem rule_a3235f4120e7_21 (e : Evidence) :
    review check_a3235f4120e7_21 e = outcome check_a3235f4120e7_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_21.context = .yes ∧ e.party check_a3235f4120e7_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_21.action = .yes ∧ qualification check_a3235f4120e7_21 e = .yes :=
  review_iff check_a3235f4120e7_21 e
example : tests check_a3235f4120e7_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十四条（节选）　出海船舶所有人或者实际经营人，应当按照国家规定向船籍港或者船舶所在地公安派出所办理出海船舶备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_24 : Rule :=
  ⟨"出海船舶所有人或者实际经营人，", "本分句依上下文确定的适用主体", "", "按照国家规定向船籍港或者船舶所在地公安派出所办理出海船舶备案", .duty⟩
theorem rule_a3235f4120e7_24 (e : Evidence) :
    review check_a3235f4120e7_24 e = outcome check_a3235f4120e7_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_24.context = .yes ∧ e.party check_a3235f4120e7_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_24.action = .yes ∧ qualification check_a3235f4120e7_24 e = .yes :=
  review_iff check_a3235f4120e7_24 e
example : tests check_a3235f4120e7_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十六条（节选）　出海船舶出现改造、买卖、转让、出租、出借、报废、灭失等情形，备案信息发生变更的，船舶所有人或者实际经营人应当按照国家规定向船籍港或者船舶所在地公安派出所报备船舶变更信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a3235f4120e7_26 : Rule :=
  ⟨"出海船舶出现改造、买卖、转让、出租、出借、报废、灭失等情形，备案信息发生变更的", "船舶所有人或者实际经营人", "", "按照国家规定向船籍港或者船舶所在地公安派出所报备船舶变更信息", .duty⟩
theorem rule_a3235f4120e7_26 (e : Evidence) :
    review check_a3235f4120e7_26 e = outcome check_a3235f4120e7_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3235f4120e7_26.context = .yes ∧ e.party check_a3235f4120e7_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3235f4120e7_26.action = .yes ∧ qualification check_a3235f4120e7_26 e = .yes :=
  review_iff check_a3235f4120e7_26 e
example : tests check_a3235f4120e7_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第九条（节选）　县级以上人民政府应当将道路交通安全宣传教育、道路交通安全基础设施的建设和维护、道路交通安全管理装备、交通事故处理等所需经费列入财政预算，增加对道路交通安全管理的投入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将道路交通安全宣传教育、道路交通安全基础设施的建设和维护、道路交通安全管理装备、交通事故处理等所需经费列入财政预算，增加对道路交通安全管理的投入", .duty⟩
theorem rule_2ae4e0e4396f_9 (e : Evidence) :
    review check_2ae4e0e4396f_9 e = outcome check_2ae4e0e4396f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_9.context = .yes ∧ e.party check_2ae4e0e4396f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_9.action = .yes ∧ qualification check_2ae4e0e4396f_9 e = .yes :=
  review_iff check_2ae4e0e4396f_9 e
example : tests check_2ae4e0e4396f_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十一条（节选）　公安机关交通管理部门根据道路交通安全管理工作的需要，可以聘用道路交通安全协管人员，协助交通警察维护道路交通秩序、劝阻道路交通安全违法行为。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_11 : Rule :=
  ⟨"公安机关交通管理部门根据道路交通安全管理工作的需要，", "本分句依上下文确定的适用主体", "", "聘用道路交通安全协管人员，协助交通警察维护道路交通秩序、劝阻道路交通安全违法行为", .choice⟩
theorem rule_2ae4e0e4396f_11 (e : Evidence) :
    review check_2ae4e0e4396f_11 e = outcome check_2ae4e0e4396f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_11.context = .yes ∧ e.party check_2ae4e0e4396f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_11.action = .yes ∧ qualification check_2ae4e0e4396f_11 e = .yes :=
  review_iff check_2ae4e0e4396f_11 e
example : tests check_2ae4e0e4396f_11 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十三条（节选）　长坡路段应当根据危险程度以及道路环境情况设置车辆紧急避险区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_23 : Rule :=
  ⟨"长坡路段", "本分句依上下文确定的适用主体", "", "根据危险程度以及道路环境情况设置车辆紧急避险区", .duty⟩
theorem rule_2ae4e0e4396f_23 (e : Evidence) :
    review check_2ae4e0e4396f_23 e = outcome check_2ae4e0e4396f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_23.context = .yes ∧ e.party check_2ae4e0e4396f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_23.action = .yes ∧ qualification check_2ae4e0e4396f_23 e = .yes :=
  review_iff check_2ae4e0e4396f_23 e
example : tests check_2ae4e0e4396f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十四条（节选）　公路与其他通道交接处应当设置警示标志、让行标志以及减速设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_24 : Rule :=
  ⟨"公路与其他通道交接处", "本分句依上下文确定的适用主体", "", "设置警示标志、让行标志以及减速设施", .duty⟩
theorem rule_2ae4e0e4396f_24 (e : Evidence) :
    review check_2ae4e0e4396f_24 e = outcome check_2ae4e0e4396f_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_24.context = .yes ∧ e.party check_2ae4e0e4396f_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_24.action = .yes ∧ qualification check_2ae4e0e4396f_24 e = .yes :=
  review_iff check_2ae4e0e4396f_24 e
example : tests check_2ae4e0e4396f_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十六条（节选）　根据城市道路停车泊位设置规划或者在不影响道路交通安全、畅通的情况下，公安机关交通管理部门会同城市道路主管部门或者城市道路产权单位可以在城市道路范围内施划、调整道路停车泊位，规定停车泊位的使用时段。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_26 : Rule :=
  ⟨"根据城市道路停车泊位设置规划或者在不影响道路交通安全、畅通的情况下", "公安机关交通管理部门会同城市道路主管部门或者城市道路产权单位", "", "在城市道路范围内施划、调整道路停车泊位，规定停车泊位的使用时段", .choice⟩
theorem rule_2ae4e0e4396f_26 (e : Evidence) :
    review check_2ae4e0e4396f_26 e = outcome check_2ae4e0e4396f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_26.context = .yes ∧ e.party check_2ae4e0e4396f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_26.action = .yes ∧ qualification check_2ae4e0e4396f_26 e = .yes :=
  review_iff check_2ae4e0e4396f_26 e
example : tests check_2ae4e0e4396f_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十八条（节选）　遇有严重交通堵塞或者其他紧急情况时，公安机关交通管理部门可以要求暂时停止道路施工、作业，临时恢复通行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_28 : Rule :=
  ⟨"遇有严重交通堵塞或者其他紧急情况时", "公安机关交通管理部门", "", "要求暂时停止道路施工、作业，临时恢复通行", .choice⟩
theorem rule_2ae4e0e4396f_28 (e : Evidence) :
    review check_2ae4e0e4396f_28 e = outcome check_2ae4e0e4396f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_28.context = .yes ∧ e.party check_2ae4e0e4396f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_28.action = .yes ∧ qualification check_2ae4e0e4396f_28 e = .yes :=
  review_iff check_2ae4e0e4396f_28 e
example : tests check_2ae4e0e4396f_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十三条（节选）　交通警察对道路交通安全违法行为，应当及时纠正；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ae4e0e4396f_53 : Rule :=
  ⟨"交通警察对道路交通安全违法行为，", "本分句依上下文确定的适用主体", "", "及时纠正", .duty⟩
theorem rule_2ae4e0e4396f_53 (e : Evidence) :
    review check_2ae4e0e4396f_53 e = outcome check_2ae4e0e4396f_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_53.context = .yes ∧ e.party check_2ae4e0e4396f_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_53.action = .yes ∧ qualification check_2ae4e0e4396f_53 e = .yes :=
  review_iff check_2ae4e0e4396f_53 e
example : tests check_2ae4e0e4396f_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第八条（节选）　道路运输经营者应当按照国家规定的技术标准、规范对道路运输车辆进行定期维护和检测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80f6237fcd7d_8 : Rule :=
  ⟨"道路运输经营者", "道路运输经营者", "", "按照国家规定的技术标准、规范对道路运输车辆进行定期维护和检测", .duty⟩
theorem rule_80f6237fcd7d_8 (e : Evidence) :
    review check_80f6237fcd7d_8 e = outcome check_80f6237fcd7d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f6237fcd7d_8.context = .yes ∧ e.party check_80f6237fcd7d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f6237fcd7d_8.action = .yes ∧ qualification check_80f6237fcd7d_8 e = .yes :=
  review_iff check_80f6237fcd7d_8 e
example : tests check_80f6237fcd7d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第十一条（节选）　出租汽车应当按照规定安装出租汽车标志灯、空车待租标志、计价器和消防、防护装置，标明收费标准，设置服务质量监督标志，保持车辆卫生、整洁。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80f6237fcd7d_11 : Rule :=
  ⟨"出租汽车", "本分句依上下文确定的适用主体", "", "按照规定安装出租汽车标志灯、空车待租标志、计价器和消防、防护装置，标明收费标准，设置服务质量监督标志，保持车辆卫生、整洁", .duty⟩
theorem rule_80f6237fcd7d_11 (e : Evidence) :
    review check_80f6237fcd7d_11 e = outcome check_80f6237fcd7d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f6237fcd7d_11.context = .yes ∧ e.party check_80f6237fcd7d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f6237fcd7d_11.action = .yes ∧ qualification check_80f6237fcd7d_11 e = .yes :=
  review_iff check_80f6237fcd7d_11 e
example : tests check_80f6237fcd7d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第六条（节选）　县级以上人民政府自然资源主管部门在制定城市新区、独立工矿区、开发区、住宅区、商业区、高等院校、大型集贸市场、较大车站、机场、港口、宾馆、旅游景区等区域的新建、改建、扩建控制性详细规划时，应当会同邮政管理部门对提供邮政普遍服务的邮政营业场所或者邮件处理场所等邮政设施作出安排。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_395b168e7eb3_6 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门在制定城市新区、独立工矿区、开发区、住宅区、商业区、高等院校、大型集贸市场、较大车站、机场、港口、宾馆、旅游景区等区域的新建、改建、扩建控制性详细规划时，", "本分句依上下文确定的适用主体", "", "会同邮政管理部门对提供邮政普遍服务的邮政营业场所或者邮件处理场所等邮政设施作出安排", .duty⟩
theorem rule_395b168e7eb3_6 (e : Evidence) :
    review check_395b168e7eb3_6 e = outcome check_395b168e7eb3_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_6.context = .yes ∧ e.party check_395b168e7eb3_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_6.action = .yes ∧ qualification check_395b168e7eb3_6 e = .yes :=
  review_iff check_395b168e7eb3_6 e
example : tests check_395b168e7eb3_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十条（节选）　邮政企业按照规划和邮政普遍服务标准在机关办公区、住宅区、商业区、城市街道、独立工矿区、开发区、较大车站、机场、港口、陆路口岸、学校、医院、宾馆、旅游景区、较大的集贸市场等公共场所设置邮筒（箱）、报刊橱窗、邮政报刊亭等邮政公用设施，有关部门应当提供便利；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_395b168e7eb3_10 : Rule :=
  ⟨"邮政企业按照规划和邮政普遍服务标准在机关办公区、住宅区、商业区、城市街道、独立工矿区、开发区、较大车站、机场、港口、陆路口岸、学校、医院、宾馆、旅游景区、较大的集贸市场等公共场所设置邮筒（箱）、报刊橱窗、邮政报刊亭等邮政公用设施", "有关部门", "", "提供便利", .duty⟩
theorem rule_395b168e7eb3_10 (e : Evidence) :
    review check_395b168e7eb3_10 e = outcome check_395b168e7eb3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_10.context = .yes ∧ e.party check_395b168e7eb3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_10.action = .yes ∧ qualification check_395b168e7eb3_10 e = .yes :=
  review_iff check_395b168e7eb3_10 e
example : tests check_395b168e7eb3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十条（节选）　发生人员伤亡道路交通事故的，公安机关交通管理部门应当协助保护邮件安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_395b168e7eb3_20 : Rule :=
  ⟨"发生人员伤亡道路交通事故的", "公安机关交通管理部门", "", "协助保护邮件安全", .duty⟩
theorem rule_395b168e7eb3_20 (e : Evidence) :
    review check_395b168e7eb3_20 e = outcome check_395b168e7eb3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_20.context = .yes ∧ e.party check_395b168e7eb3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_20.action = .yes ∧ qualification check_395b168e7eb3_20 e = .yes :=
  review_iff check_395b168e7eb3_20 e
example : tests check_395b168e7eb3_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第三十一条（节选）　快递企业的运输车辆应当依法办理有关证照；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_395b168e7eb3_31 : Rule :=
  ⟨"快递企业的运输车辆", "本分句依上下文确定的适用主体", "依法", "办理有关证照", .duty⟩
theorem rule_395b168e7eb3_31 (e : Evidence) :
    review check_395b168e7eb3_31 e = outcome check_395b168e7eb3_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_31.context = .yes ∧ e.party check_395b168e7eb3_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_31.action = .yes ∧ qualification check_395b168e7eb3_31 e = .yes :=
  review_iff check_395b168e7eb3_31 e
example : tests check_395b168e7eb3_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好野生动物保护有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "依法", "做好野生动物保护有关工作", .duty⟩
theorem rule_f0b12360e673_4 (e : Evidence) :
    review check_f0b12360e673_4 e = outcome check_f0b12360e673_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_4.context = .yes ∧ e.party check_f0b12360e673_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_4.action = .yes ∧ qualification check_f0b12360e673_4 e = .yes :=
  review_iff check_f0b12360e673_4 e
example : tests check_f0b12360e673_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第五条（节选）　县级以上人民政府公安、生态环境、住房城乡建设、科学技术、卫生健康、商务、交通运输、文化和旅游、市场监督管理、海洋等部门和海关、海警应当按照职责分工，负责野生动物保护有关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_5 : Rule :=
  ⟨"县级以上人民政府公安、生态环境、住房城乡建设、科学技术、卫生健康、商务、交通运输、文化和旅游、市场监督管理、海洋等部门和海关、海警", "本分句依上下文确定的适用主体", "", "按照职责分工，负责野生动物保护有关工作", .duty⟩
theorem rule_f0b12360e673_5 (e : Evidence) :
    review check_f0b12360e673_5 e = outcome check_f0b12360e673_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_5.context = .yes ∧ e.party check_f0b12360e673_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_5.action = .yes ∧ qualification check_f0b12360e673_5 e = .yes :=
  review_iff check_f0b12360e673_5 e
example : tests check_f0b12360e673_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第八条（节选）　县级以上人民政府野生动物保护主管部门应当加强信息化和新技术应用，定期组织对野生动物及其栖息地状况进行调查、监测与评估，建立健全野生动物及其栖息地档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_8 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门", "县级以上人民政府野生动物保护主管部门", "", "加强信息化和新技术应用，定期组织对野生动物及其栖息地状况进行调查、监测与评估，建立健全野生动物及其栖息地档案", .duty⟩
theorem rule_f0b12360e673_8 (e : Evidence) :
    review check_f0b12360e673_8 e = outcome check_f0b12360e673_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_8.context = .yes ∧ e.party check_f0b12360e673_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_8.action = .yes ∧ qualification check_f0b12360e673_8 e = .yes :=
  review_iff check_f0b12360e673_8 e
example : tests check_f0b12360e673_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十条（节选）　野外观察、拍摄野生动物不得惊扰其正常栖息。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_10 : Rule :=
  ⟨"野外观察、拍摄野生动物", "本分句依上下文确定的适用主体", "", "惊扰其正常栖息", .ban⟩
theorem rule_f0b12360e673_10 (e : Evidence) :
    review check_f0b12360e673_10 e = outcome check_f0b12360e673_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_10.context = .yes ∧ e.party check_f0b12360e673_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_10.action = .yes ∧ qualification check_f0b12360e673_10 e = .yes :=
  review_iff check_f0b12360e673_10 e
example : tests check_f0b12360e673_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十三条（节选）　县级以上人民政府野生动物保护主管部门应当向社会公布本地收容救护机构或者收容救护场所信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_13 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门", "县级以上人民政府野生动物保护主管部门", "", "向社会公布本地收容救护机构或者收容救护场所信息", .duty⟩
theorem rule_f0b12360e673_13 (e : Evidence) :
    review check_f0b12360e673_13 e = outcome check_f0b12360e673_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_13.context = .yes ∧ e.party check_f0b12360e673_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_13.action = .yes ∧ qualification check_f0b12360e673_13 e = .yes :=
  review_iff check_f0b12360e673_13 e
example : tests check_f0b12360e673_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第十九条（节选）　误捕野生动物的，应当立即放回原猎捕场所；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_19 : Rule :=
  ⟨"误捕野生动物的，", "本分句依上下文确定的适用主体", "立即", "放回原猎捕场所", .duty⟩
theorem rule_f0b12360e673_19 (e : Evidence) :
    review check_f0b12360e673_19 e = outcome check_f0b12360e673_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_19.context = .yes ∧ e.party check_f0b12360e673_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_19.action = .yes ∧ qualification check_f0b12360e673_19 e = .yes :=
  review_iff check_f0b12360e673_19 e
example : tests check_f0b12360e673_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十七条（节选）　从境外引进野生动物物种的，应当依法办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_27 : Rule :=
  ⟨"从境外引进野生动物物种的，", "本分句依上下文确定的适用主体", "依法", "办理相关手续", .duty⟩
theorem rule_f0b12360e673_27 (e : Evidence) :
    review check_f0b12360e673_27 e = outcome check_f0b12360e673_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_27.context = .yes ∧ e.party check_f0b12360e673_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_27.action = .yes ∧ qualification check_f0b12360e673_27 e = .yes :=
  review_iff check_f0b12360e673_27 e
example : tests check_f0b12360e673_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十九条（节选）　县级以上人民政府应当加强跨区域野生动物保护协作，建立健全联合执法工作协调机制，实现执法信息共享、执法协同，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f0b12360e673_29 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强跨区域野生动物保护协作，建立健全联合执法工作协调机制，实现执法信息共享、执法协同，依法查处违法行为", .duty⟩
theorem rule_f0b12360e673_29 (e : Evidence) :
    review check_f0b12360e673_29 e = outcome check_f0b12360e673_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_29.context = .yes ∧ e.party check_f0b12360e673_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_29.action = .yes ∧ qualification check_f0b12360e673_29 e = .yes :=
  review_iff check_f0b12360e673_29 e
example : tests check_f0b12360e673_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第六条（节选）　铁路、公路、桥梁、机场、水利等重大工程的勘察设计，应当避开已发现的钟乳石洞穴；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_411729dea105_6 : Rule :=
  ⟨"铁路、公路、桥梁、机场、水利等重大工程的勘察设计，", "本分句依上下文确定的适用主体", "", "避开已发现的钟乳石洞穴", .duty⟩
theorem rule_411729dea105_6 (e : Evidence) :
    review check_411729dea105_6 e = outcome check_411729dea105_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_411729dea105_6.context = .yes ∧ e.party check_411729dea105_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411729dea105_6.action = .yes ∧ qualification check_411729dea105_6 e = .yes :=
  review_iff check_411729dea105_6 e
example : tests check_411729dea105_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第七条（节选）　因铁路、公路、桥梁、机场、水利等重大工程建设致使钟乳石洞穴中的钟乳石无法保留，确需采集该洞穴内钟乳石的，建设单位应当及时向当地县级以上自然资源主管部门报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_411729dea105_7 : Rule :=
  ⟨"因铁路、公路、桥梁、机场、水利等重大工程建设致使钟乳石洞穴中的钟乳石无法保留，确需采集该洞穴内钟乳石的", "建设单位", "及时", "向当地县级以上自然资源主管部门报告", .duty⟩
theorem rule_411729dea105_7 (e : Evidence) :
    review check_411729dea105_7 e = outcome check_411729dea105_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_411729dea105_7.context = .yes ∧ e.party check_411729dea105_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411729dea105_7.action = .yes ∧ qualification check_411729dea105_7 e = .yes :=
  review_iff check_411729dea105_7 e
example : tests check_411729dea105_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十三条（节选）　消防主管部门应当依法履行消防监督检查职责，督促铁路运输企业、铁路沿线生产企业落实消防安全措施，消除火灾安全隐患。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2defe9659d0d_13 : Rule :=
  ⟨"消防主管部门", "消防主管部门", "依法", "履行消防监督检查职责，督促铁路运输企业、铁路沿线生产企业落实消防安全措施，消除火灾安全隐患", .duty⟩
theorem rule_2defe9659d0d_13 (e : Evidence) :
    review check_2defe9659d0d_13 e = outcome check_2defe9659d0d_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_13.context = .yes ∧ e.party check_2defe9659d0d_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_13.action = .yes ∧ qualification check_2defe9659d0d_13 e = .yes :=
  review_iff check_2defe9659d0d_13 e
example : tests check_2defe9659d0d_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第十七条（节选）　铁路运输企业制定突发事件应急预案，应当与当地人民政府相关应急预案相衔接。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2defe9659d0d_17 : Rule :=
  ⟨"铁路运输企业制定突发事件应急预案，", "本分句依上下文确定的适用主体", "", "与当地人民政府相关应急预案相衔接", .duty⟩
theorem rule_2defe9659d0d_17 (e : Evidence) :
    review check_2defe9659d0d_17 e = outcome check_2defe9659d0d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_17.context = .yes ∧ e.party check_2defe9659d0d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_17.action = .yes ∧ qualification check_2defe9659d0d_17 e = .yes :=
  review_iff check_2defe9659d0d_17 e
example : tests check_2defe9659d0d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十四条（节选）　在铁路线路安全保护区内建造建筑物、构筑物等设施，取土、挖砂、采空作业或者堆放、悬挂物品，依法需要行政许可的，县级以上人民政府有关部门在行政许可前应当征求铁路运输企业的意见，加强规划管理和安全管控；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2defe9659d0d_24 : Rule :=
  ⟨"在铁路线路安全保护区内建造建筑物、构筑物等设施，取土、挖砂、采空作业或者堆放、悬挂物品，依法需要行政许可的，县级以上人民政府有关部门在行政许可前", "本分句依上下文确定的适用主体", "", "征求铁路运输企业的意见，加强规划管理和安全管控", .duty⟩
theorem rule_2defe9659d0d_24 (e : Evidence) :
    review check_2defe9659d0d_24 e = outcome check_2defe9659d0d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_24.context = .yes ∧ e.party check_2defe9659d0d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_24.action = .yes ∧ qualification check_2defe9659d0d_24 e = .yes :=
  review_iff check_2defe9659d0d_24 e
example : tests check_2defe9659d0d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十五条（节选）　铁路线路安全保护区内既有建筑物、构筑物、供水、油气输送等管道或者光（电）缆等设施的产权人或者管理人，应当加强日常巡查维护，及时排除安全隐患，防止其影响铁路安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2defe9659d0d_25 : Rule :=
  ⟨"铁路线路安全保护区内既有建筑物、构筑物、供水、油气输送等管道或者光（电）缆等设施的产权人或者管理人，", "本分句依上下文确定的适用主体", "", "加强日常巡查维护，及时排除安全隐患，防止其影响铁路安全", .duty⟩
theorem rule_2defe9659d0d_25 (e : Evidence) :
    review check_2defe9659d0d_25 e = outcome check_2defe9659d0d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_25.context = .yes ∧ e.party check_2defe9659d0d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_25.action = .yes ∧ qualification check_2defe9659d0d_25 e = .yes :=
  review_iff check_2defe9659d0d_25 e
example : tests check_2defe9659d0d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十一条（节选）　在道路与铁路交叉、并行路段，应当依照国家有关规定和标准、规范，在靠近铁路的道路路侧设置安全防撞等设施和警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2defe9659d0d_41 : Rule :=
  ⟨"在道路与铁路交叉、并行路段，", "本分句依上下文确定的适用主体", "", "依照国家有关规定和标准、规范，在靠近铁路的道路路侧设置安全防撞等设施和警示标志", .duty⟩
theorem rule_2defe9659d0d_41 (e : Evidence) :
    review check_2defe9659d0d_41 e = outcome check_2defe9659d0d_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_41.context = .yes ∧ e.party check_2defe9659d0d_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_41.action = .yes ∧ qualification check_2defe9659d0d_41 e = .yes :=
  review_iff check_2defe9659d0d_41 e
example : tests check_2defe9659d0d_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十八条（节选）　无线电管理机构应当加强铁路运营指挥调度无线电频率的协调和安全保障工作，及时发现并依法查处干扰铁路运营指挥调度无线电频率正常使用的行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2defe9659d0d_48 : Rule :=
  ⟨"无线电管理机构", "无线电管理机构", "", "加强铁路运营指挥调度无线电频率的协调和安全保障工作，及时发现并依法查处干扰铁路运营指挥调度无线电频率正常使用的行为", .duty⟩
theorem rule_2defe9659d0d_48 (e : Evidence) :
    review check_2defe9659d0d_48 e = outcome check_2defe9659d0d_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_48.context = .yes ∧ e.party check_2defe9659d0d_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_48.action = .yes ∧ qualification check_2defe9659d0d_48 e = .yes :=
  review_iff check_2defe9659d0d_48 e
example : tests check_2defe9659d0d_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十四条（节选）　各级人民政府应当定期组织开展地震应急综合演练；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bc0869c33b6_34 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "定期", "组织开展地震应急综合演练", .duty⟩
theorem rule_1bc0869c33b6_34 (e : Evidence) :
    review check_1bc0869c33b6_34 e = outcome check_1bc0869c33b6_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_34.context = .yes ∧ e.party check_1bc0869c33b6_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_34.action = .yes ∧ qualification check_1bc0869c33b6_34 e = .yes :=
  review_iff check_1bc0869c33b6_34 e
example : tests check_1bc0869c33b6_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十九条（节选）　县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门应当加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1bc0869c33b6_49 : Rule :=
  ⟨"县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门", "县级以上人民政府卫生、工商、质量技术监督、食品药品监督、物价等部门", "", "加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查", .duty⟩
theorem rule_1bc0869c33b6_49 (e : Evidence) :
    review check_1bc0869c33b6_49 e = outcome check_1bc0869c33b6_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_49.context = .yes ∧ e.party check_1bc0869c33b6_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_49.action = .yes ∧ qualification check_1bc0869c33b6_49 e = .yes :=
  review_iff check_1bc0869c33b6_49 e
example : tests check_1bc0869c33b6_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十二条（节选）　县级以上人民政府文化主管部门应当将濒临消失、活态传承较为困难的非物质文化遗产代表性项目的内容、表现形式、技艺流程等予以记录、整理，实行抢救性保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7666d3403b1_32 : Rule :=
  ⟨"县级以上人民政府文化主管部门", "县级以上人民政府文化主管部门", "", "将濒临消失、活态传承较为困难的非物质文化遗产代表性项目的内容、表现形式、技艺流程等予以记录、整理，实行抢救性保护", .duty⟩
theorem rule_f7666d3403b1_32 (e : Evidence) :
    review check_f7666d3403b1_32 e = outcome check_f7666d3403b1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_32.context = .yes ∧ e.party check_f7666d3403b1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_32.action = .yes ∧ qualification check_f7666d3403b1_32 e = .yes :=
  review_iff check_f7666d3403b1_32 e
example : tests check_f7666d3403b1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十三条（节选）　非物质文化遗产代表性项目属于国家秘密或者商业秘密的，应当按照有关法律法规规定采取相应保密措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7666d3403b1_43 : Rule :=
  ⟨"非物质文化遗产代表性项目属于国家秘密或者商业秘密的，", "本分句依上下文确定的适用主体", "", "按照有关法律法规规定采取相应保密措施", .duty⟩
theorem rule_f7666d3403b1_43 (e : Evidence) :
    review check_f7666d3403b1_43 e = outcome check_f7666d3403b1_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_43.context = .yes ∧ e.party check_f7666d3403b1_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_43.action = .yes ∧ qualification check_f7666d3403b1_43 e = .yes :=
  review_iff check_f7666d3403b1_43 e
example : tests check_f7666d3403b1_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第十二条（节选）　任何组织和个人有权劝阻中小学生的危险游泳、戏水行为。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ede376892dc_12 : Rule :=
  ⟨"任何组织和个人", "任何组织和个人", "", "劝阻中小学生的危险游泳、戏水行为", .right⟩
theorem rule_2ede376892dc_12 (e : Evidence) :
    review check_2ede376892dc_12 e = outcome check_2ede376892dc_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_12.context = .yes ∧ e.party check_2ede376892dc_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_12.action = .yes ∧ qualification check_2ede376892dc_12 e = .yes :=
  review_iff check_2ede376892dc_12 e
example : tests check_2ede376892dc_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第十六条（节选）　电力管理部门应当为举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e38e2c5daf31_16 : Rule :=
  ⟨"电力管理部门", "电力管理部门", "", "为举报人保密", .duty⟩
theorem rule_e38e2c5daf31_16 (e : Evidence) :
    review check_e38e2c5daf31_16 e = outcome check_e38e2c5daf31_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e38e2c5daf31_16.context = .yes ∧ e.party check_e38e2c5daf31_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e38e2c5daf31_16.action = .yes ∧ qualification check_e38e2c5daf31_16 e = .yes :=
  review_iff check_e38e2c5daf31_16 e
example : tests check_e38e2c5daf31_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十九条（节选）　教育、公安、民政、司法行政、财政、人力资源社会保障、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会等部门单位和群团组织应当指导、协助专门学校做好教育管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fb4ee274020_29 : Rule :=
  ⟨"教育、公安、民政、司法行政、财政、人力资源社会保障、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会等部门单位和群团组织", "教育、公安、民政、司法行政、财政、人力资源社会保障、人民检察院、人民法院、共产主义青年团、妇女联合会、关心下一代工作委员会等部门单位和群团组织", "", "指导、协助专门学校做好教育管理工作", .duty⟩
theorem rule_7fb4ee274020_29 (e : Evidence) :
    review check_7fb4ee274020_29 e = outcome check_7fb4ee274020_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_29.context = .yes ∧ e.party check_7fb4ee274020_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_29.action = .yes ∧ qualification check_7fb4ee274020_29 e = .yes :=
  review_iff check_7fb4ee274020_29 e
example : tests check_7fb4ee274020_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十一条（节选）　专门教育指导委员会评估将未成年人送入专门学校接受专门教育时，应当听取公安机关、司法行政部门、学校、父母或者其他监护人、未成年人本人等各方意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fb4ee274020_31 : Rule :=
  ⟨"专门教育指导委员会评估将未成年人送入专门学校接受专门教育时，", "本分句依上下文确定的适用主体", "", "听取公安机关、司法行政部门、学校、父母或者其他监护人、未成年人本人等各方意见", .duty⟩
theorem rule_7fb4ee274020_31 (e : Evidence) :
    review check_7fb4ee274020_31 e = outcome check_7fb4ee274020_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_31.context = .yes ∧ e.party check_7fb4ee274020_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_31.action = .yes ∧ qualification check_7fb4ee274020_31 e = .yes :=
  review_iff check_7fb4ee274020_31 e
example : tests check_7fb4ee274020_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十八条（节选）　对被拘留、逮捕以及在未成年犯管教所执行刑罚的未成年人，应当与成年人分别关押、管理和教育。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7fb4ee274020_38 : Rule :=
  ⟨"对被拘留、逮捕以及在未成年犯管教所执行刑罚的未成年人，", "本分句依上下文确定的适用主体", "", "与成年人分别关押、管理和教育", .duty⟩
theorem rule_7fb4ee274020_38 (e : Evidence) :
    review check_7fb4ee274020_38 e = outcome check_7fb4ee274020_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_38.context = .yes ∧ e.party check_7fb4ee274020_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_38.action = .yes ∧ qualification check_7fb4ee274020_38 e = .yes :=
  review_iff check_7fb4ee274020_38 e
example : tests check_7fb4ee274020_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第四十九条（节选）　食用农产品进入集中交易市场，其销售者应当向市场开办者提供身份证明，待售食用农产品的产地证明、购货凭证或者合格证明文件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17b6ffb4d880_49 : Rule :=
  ⟨"食用农产品进入集中交易市场，其销售者", "本分句依上下文确定的适用主体", "", "向市场开办者提供身份证明，待售食用农产品的产地证明、购货凭证或者合格证明文件", .duty⟩
theorem rule_17b6ffb4d880_49 (e : Evidence) :
    review check_17b6ffb4d880_49 e = outcome check_17b6ffb4d880_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_17b6ffb4d880_49.context = .yes ∧ e.party check_17b6ffb4d880_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17b6ffb4d880_49.action = .yes ∧ qualification check_17b6ffb4d880_49 e = .yes :=
  review_iff check_17b6ffb4d880_49 e
example : tests check_17b6ffb4d880_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十四条（节选）　县级以上人民政府食品安全监督管理部门可以委托具有法定资质的食品检验机构进行抽样检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17b6ffb4d880_54 : Rule :=
  ⟨"县级以上人民政府食品安全监督管理部门", "县级以上人民政府食品安全监督管理部门", "", "委托具有法定资质的食品检验机构进行抽样检验", .choice⟩
theorem rule_17b6ffb4d880_54 (e : Evidence) :
    review check_17b6ffb4d880_54 e = outcome check_17b6ffb4d880_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_17b6ffb4d880_54.context = .yes ∧ e.party check_17b6ffb4d880_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17b6ffb4d880_54.action = .yes ∧ qualification check_17b6ffb4d880_54 e = .yes :=
  review_iff check_17b6ffb4d880_54 e
example : tests check_17b6ffb4d880_54 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十五条（节选）　食品检验机构应当指定具有资质的检验人员进行食品、食品添加剂、食用农产品检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_17b6ffb4d880_55 : Rule :=
  ⟨"食品检验机构", "食品检验机构", "", "指定具有资质的检验人员进行食品、食品添加剂、食用农产品检验", .duty⟩
theorem rule_17b6ffb4d880_55 (e : Evidence) :
    review check_17b6ffb4d880_55 e = outcome check_17b6ffb4d880_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_17b6ffb4d880_55.context = .yes ∧ e.party check_17b6ffb4d880_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17b6ffb4d880_55.action = .yes ∧ qualification check_17b6ffb4d880_55 e = .yes :=
  review_iff check_17b6ffb4d880_55 e
example : tests check_17b6ffb4d880_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十七条（节选）　小餐饮应当依法办理营业执照，并取得小餐饮登记证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5651f64cedf_17 : Rule :=
  ⟨"小餐饮", "本分句依上下文确定的适用主体", "依法", "办理营业执照，并取得小餐饮登记证", .duty⟩
theorem rule_a5651f64cedf_17 (e : Evidence) :
    review check_a5651f64cedf_17 e = outcome check_a5651f64cedf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_17.context = .yes ∧ e.party check_a5651f64cedf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_17.action = .yes ∧ qualification check_a5651f64cedf_17 e = .yes :=
  review_iff check_a5651f64cedf_17 e
example : tests check_a5651f64cedf_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十二条（节选）　县级以上人民政府市场监督管理部门应当对食品小作坊、小餐饮和食品摊贩生产经营的食品，进行定期或者不定期的抽样检验，并依据有关规定公布检验结果。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5651f64cedf_32 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "", "对食品小作坊、小餐饮和食品摊贩生产经营的食品，进行定期或者不定期的抽样检验，并依据有关规定公布检验结果", .duty⟩
theorem rule_a5651f64cedf_32 (e : Evidence) :
    review check_a5651f64cedf_32 e = outcome check_a5651f64cedf_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_32.context = .yes ∧ e.party check_a5651f64cedf_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_32.action = .yes ∧ qualification check_a5651f64cedf_32 e = .yes :=
  review_iff check_a5651f64cedf_32 e
example : tests check_a5651f64cedf_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第五条（节选）　自治区人民政府发展改革、工业和信息化、自然资源、生态环境、住房城乡建设、卫生健康、应急、市场监督管理等部门和高速公路沿线设区的市、县（市、区）人民政府相关部门，应当在各自职责范围内，做好高速公路相关的监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a940fc36abe8_5 : Rule :=
  ⟨"自治区人民政府发展改革、工业和信息化、自然资源、生态环境、住房城乡建设、卫生健康、应急、市场监督管理等部门和高速公路沿线设区的市、县（市、区）人民政府相关部门，", "本分句依上下文确定的适用主体", "", "在各自职责范围内，做好高速公路相关的监督管理工作", .duty⟩
theorem rule_a940fc36abe8_5 (e : Evidence) :
    review check_a940fc36abe8_5 e = outcome check_a940fc36abe8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_5.context = .yes ∧ e.party check_a940fc36abe8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_5.action = .yes ∧ qualification check_a940fc36abe8_5 e = .yes :=
  review_iff check_a940fc36abe8_5 e
example : tests check_a940fc36abe8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十五条（节选）　高速公路经营者有权拒绝拒交、逃交、少交车辆通行费的车辆通行，并要求补交车辆通行费；
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a940fc36abe8_25 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "拒绝拒交、逃交、少交车辆通行费的车辆通行，并要求补交车辆通行费", .right⟩
theorem rule_a940fc36abe8_25 (e : Evidence) :
    review check_a940fc36abe8_25 e = outcome check_a940fc36abe8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_25.context = .yes ∧ e.party check_a940fc36abe8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_25.action = .yes ∧ qualification check_a940fc36abe8_25 e = .yes :=
  review_iff check_a940fc36abe8_25 e
example : tests check_a940fc36abe8_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第二十八条（节选）　高速公路管理机构应当对高速公路及其附属设施养护状况实施监督检查，并定期对高速公路及其附属设施技术状况进行抽检和评定，督促高速公路经营者依法履行养护义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a940fc36abe8_28 : Rule :=
  ⟨"高速公路管理机构", "高速公路管理机构", "", "对高速公路及其附属设施养护状况实施监督检查，并定期对高速公路及其附属设施技术状况进行抽检和评定，督促高速公路经营者依法履行养护义务", .duty⟩
theorem rule_a940fc36abe8_28 (e : Evidence) :
    review check_a940fc36abe8_28 e = outcome check_a940fc36abe8_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_28.context = .yes ∧ e.party check_a940fc36abe8_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_28.action = .yes ∧ qualification check_a940fc36abe8_28 e = .yes :=
  review_iff check_a940fc36abe8_28 e
example : tests check_a940fc36abe8_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十二条（节选）　交通运输综合行政执法机构在不影响过往车辆安全通行的情况下，可以在高速公路收费站、服务区、停车区以流动方式对货运车辆进行超限超载检测、检查，发现超限超载运输车辆，就近引导至高速公路固定超限超载检测站点或者高速公路所在地县级以上人民政府交通运输主管部门指定并公布的执法站所、停车场、卸载场等场所进行处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a940fc36abe8_32 : Rule :=
  ⟨"交通运输综合行政执法机构在不影响过往车辆安全通行的情况下，", "本分句依上下文确定的适用主体", "", "在高速公路收费站、服务区、停车区以流动方式对货运车辆进行超限超载检测、检查，发现超限超载运输车辆，就近引导至高速公路固定超限超载检测站点或者高速公路所在地县级以上人民政府交通运输主管部门指定并公布的执法站所、停车场、卸载场等场所进行处理", .choice⟩
theorem rule_a940fc36abe8_32 (e : Evidence) :
    review check_a940fc36abe8_32 e = outcome check_a940fc36abe8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_32.context = .yes ∧ e.party check_a940fc36abe8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_32.action = .yes ∧ qualification check_a940fc36abe8_32 e = .yes :=
  review_iff check_a940fc36abe8_32 e
example : tests check_a940fc36abe8_32 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十三条（节选）　高速公路经营者经检测、检查，发现货运车辆违法超限超载运输的，不得放行其驶入高速公路，并及时报告公安机关交通管理部门或者交通运输综合行政执法机构依法处理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a940fc36abe8_33 : Rule :=
  ⟨"高速公路经营者经检测、检查，发现货运车辆违法超限超载运输的，", "本分句依上下文确定的适用主体", "", "放行其驶入高速公路，并及时报告公安机关交通管理部门或者交通运输综合行政执法机构依法处理", .ban⟩
theorem rule_a940fc36abe8_33 (e : Evidence) :
    review check_a940fc36abe8_33 e = outcome check_a940fc36abe8_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_33.context = .yes ∧ e.party check_a940fc36abe8_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_33.action = .yes ∧ qualification check_a940fc36abe8_33 e = .yes :=
  review_iff check_a940fc36abe8_33 e
example : tests check_a940fc36abe8_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十八条（节选）　需要车辆救援服务的，可以自行选择符合救援条件的车辆救援服务机构。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a940fc36abe8_38 : Rule :=
  ⟨"需要车辆救援服务的，", "本分句依上下文确定的适用主体", "", "自行选择符合救援条件的车辆救援服务机构", .choice⟩
theorem rule_a940fc36abe8_38 (e : Evidence) :
    review check_a940fc36abe8_38 e = outcome check_a940fc36abe8_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_38.context = .yes ∧ e.party check_a940fc36abe8_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_38.action = .yes ∧ qualification check_a940fc36abe8_38 e = .yes :=
  review_iff check_a940fc36abe8_38 e
example : tests check_a940fc36abe8_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
