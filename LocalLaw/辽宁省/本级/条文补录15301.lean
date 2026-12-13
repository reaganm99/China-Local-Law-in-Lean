import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十二条（节选）　在取水口、泵站、电站、配水站、阀井、检修道、通信光缆、输变电线路等工程管理范围内，不得从事挖掘活动或者兴建与工程无关的建筑物和构筑物。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a55e2d1ea0_12 : Rule :=
  ⟨"在取水口、泵站、电站、配水站、阀井、检修道、通信光缆、输变电线路等工程管理范围内，", "本分句依上下文确定的适用主体", "", "从事挖掘活动或者兴建与工程无关的建筑物和构筑物", .ban⟩
theorem rule_16a55e2d1ea0_12 (e : Evidence) :
    review check_16a55e2d1ea0_12 e = outcome check_16a55e2d1ea0_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a55e2d1ea0_12.context = .yes ∧ e.party check_16a55e2d1ea0_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a55e2d1ea0_12.action = .yes ∧ qualification check_16a55e2d1ea0_12 e = .yes :=
  review_iff check_16a55e2d1ea0_12 e
example : tests check_16a55e2d1ea0_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
原文节选
第十三条（节选）　从水库取水的各类取水设施应当由工程管理单位统一管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16a55e2d1ea0_13 : Rule :=
  ⟨"从水库取水的各类取水设施", "从水库取水的各类取水设施", "", "由工程管理单位统一管理", .duty⟩
theorem rule_16a55e2d1ea0_13 (e : Evidence) :
    review check_16a55e2d1ea0_13 e = outcome check_16a55e2d1ea0_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_16a55e2d1ea0_13.context = .yes ∧ e.party check_16a55e2d1ea0_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16a55e2d1ea0_13.action = .yes ∧ qualification check_16a55e2d1ea0_13 e = .yes :=
  review_iff check_16a55e2d1ea0_13 e
example : tests check_16a55e2d1ea0_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第七条（节选）　政府举办的综合医院、妇幼保健机构和有条件的专科医院应当设置中医药科室。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_7 : Rule :=
  ⟨"政府举办的综合医院、妇幼保健机构和有条件的专科医院", "本分句依上下文确定的适用主体", "", "设置中医药科室", .duty⟩
theorem rule_83c1cf6cfbdb_7 (e : Evidence) :
    review check_83c1cf6cfbdb_7 e = outcome check_83c1cf6cfbdb_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_7.context = .yes ∧ e.party check_83c1cf6cfbdb_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_7.action = .yes ∧ qualification check_83c1cf6cfbdb_7 e = .yes :=
  review_iff check_83c1cf6cfbdb_7 e
example : tests check_83c1cf6cfbdb_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第十四条（节选）　省药品监督管理部门应当优化调剂使用批准程序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_14 : Rule :=
  ⟨"省药品监督管理部门", "省药品监督管理部门", "", "优化调剂使用批准程序", .duty⟩
theorem rule_83c1cf6cfbdb_14 (e : Evidence) :
    review check_83c1cf6cfbdb_14 e = outcome check_83c1cf6cfbdb_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_14.context = .yes ∧ e.party check_83c1cf6cfbdb_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_14.action = .yes ∧ qualification check_83c1cf6cfbdb_14 e = .yes :=
  review_iff check_83c1cf6cfbdb_14 e
example : tests check_83c1cf6cfbdb_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第二十三条（节选）　提供中医养生保健服务的企业登记经营范围应当使用“中医养生保健服务（非医疗）”的规范表述。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_23 : Rule :=
  ⟨"提供中医养生保健服务的企业登记经营范围", "本分句依上下文确定的适用主体", "", "使用“中医养生保健服务（非医疗）”的规范表述", .duty⟩
theorem rule_83c1cf6cfbdb_23 (e : Evidence) :
    review check_83c1cf6cfbdb_23 e = outcome check_83c1cf6cfbdb_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_23.context = .yes ∧ e.party check_83c1cf6cfbdb_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_23.action = .yes ∧ qualification check_83c1cf6cfbdb_23 e = .yes :=
  review_iff check_83c1cf6cfbdb_23 e
example : tests check_83c1cf6cfbdb_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第二十九条（节选）　中药材的采集、贮存、初加工和中药饮片炮制等应当符合国家和省有关技术规范、标准和管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_29 : Rule :=
  ⟨"中药材的采集、贮存、初加工和中药饮片炮制等", "本分句依上下文确定的适用主体", "", "符合国家和省有关技术规范、标准和管理规定", .duty⟩
theorem rule_83c1cf6cfbdb_29 (e : Evidence) :
    review check_83c1cf6cfbdb_29 e = outcome check_83c1cf6cfbdb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_29.context = .yes ∧ e.party check_83c1cf6cfbdb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_29.action = .yes ∧ qualification check_83c1cf6cfbdb_29 e = .yes :=
  review_iff check_83c1cf6cfbdb_29 e
example : tests check_83c1cf6cfbdb_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三十一条（节选）　必要时，省药品监督管理部门可以对相应的中药材生产企业开展延伸检查。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_31 : Rule :=
  ⟨"必要时", "省药品监督管理部门", "", "对相应的中药材生产企业开展延伸检查", .choice⟩
theorem rule_83c1cf6cfbdb_31 (e : Evidence) :
    review check_83c1cf6cfbdb_31 e = outcome check_83c1cf6cfbdb_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_31.context = .yes ∧ e.party check_83c1cf6cfbdb_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_31.action = .yes ∧ qualification check_83c1cf6cfbdb_31 e = .yes :=
  review_iff check_83c1cf6cfbdb_31 e
example : tests check_83c1cf6cfbdb_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第四十五条（节选）　教育部门应当会同中医药主管部门支持发展中医药职业教育，培养中医康复、护理、养生保健、健康管理、中药鉴别、中药饮片炮制等中医药专业技术人员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_45 : Rule :=
  ⟨"教育部门", "教育部门", "", "会同中医药主管部门支持发展中医药职业教育，培养中医康复、护理、养生保健、健康管理、中药鉴别、中药饮片炮制等中医药专业技术人员", .duty⟩
theorem rule_83c1cf6cfbdb_45 (e : Evidence) :
    review check_83c1cf6cfbdb_45 e = outcome check_83c1cf6cfbdb_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_45.context = .yes ∧ e.party check_83c1cf6cfbdb_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_45.action = .yes ∧ qualification check_83c1cf6cfbdb_45 e = .yes :=
  review_iff check_83c1cf6cfbdb_45 e
example : tests check_83c1cf6cfbdb_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第五十一条（节选）　医疗保障、卫生健康等部门应当按照规定，合理确定中医医疗服务收费项目和标准，体现中医医疗服务成本和专业技术价值。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_83c1cf6cfbdb_51 : Rule :=
  ⟨"医疗保障、卫生健康等部门", "医疗保障、卫生健康等部门", "", "按照规定，合理确定中医医疗服务收费项目和标准，体现中医医疗服务成本和专业技术价值", .duty⟩
theorem rule_83c1cf6cfbdb_51 (e : Evidence) :
    review check_83c1cf6cfbdb_51 e = outcome check_83c1cf6cfbdb_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_83c1cf6cfbdb_51.context = .yes ∧ e.party check_83c1cf6cfbdb_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_83c1cf6cfbdb_51.action = .yes ∧ qualification check_83c1cf6cfbdb_51 e = .yes :=
  review_iff check_83c1cf6cfbdb_51 e
example : tests check_83c1cf6cfbdb_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第六条（节选）　企业与职工个人订立的劳动合同中约定的劳动报酬等相关标准，不得低于工资专项集体合同规定的标准。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_872e9c994410_6 : Rule :=
  ⟨"企业与职工个人订立的劳动合同中约定的劳动报酬等相关标准，", "本分句依上下文确定的适用主体", "", "低于工资专项集体合同规定的标准", .ban⟩
theorem rule_872e9c994410_6 (e : Evidence) :
    review check_872e9c994410_6 e = outcome check_872e9c994410_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_872e9c994410_6.context = .yes ∧ e.party check_872e9c994410_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872e9c994410_6.action = .yes ∧ qualification check_872e9c994410_6 e = .yes :=
  review_iff check_872e9c994410_6 e
example : tests check_872e9c994410_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第二十九条（节选）　电力企业、燃气企业、供水企业、网络运营商在供电、供气、供水、网络运营过程中，应当简化报装手续、优化办理流程、降低报装成本，提升服务的可靠性、稳定性、时效性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40647c718fb4_29 : Rule :=
  ⟨"电力企业、燃气企业、供水企业、网络运营商在供电、供气、供水、网络运营过程中，", "本分句依上下文确定的适用主体", "", "简化报装手续、优化办理流程、降低报装成本，提升服务的可靠性、稳定性、时效性", .duty⟩
theorem rule_40647c718fb4_29 (e : Evidence) :
    review check_40647c718fb4_29 e = outcome check_40647c718fb4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_40647c718fb4_29.context = .yes ∧ e.party check_40647c718fb4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40647c718fb4_29.action = .yes ∧ qualification check_40647c718fb4_29 e = .yes :=
  review_iff check_40647c718fb4_29 e
example : tests check_40647c718fb4_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十三条（节选）　公安机关应当与拟招聘的辅警订立劳动合同，依法确定双方的权利义务，明确试用期、合同期限、解除合同情形等事项。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_13 : Rule :=
  ⟨"公安机关", "公安机关", "", "与拟招聘的辅警订立劳动合同，依法确定双方的权利义务，明确试用期、合同期限、解除合同情形等事项", .duty⟩
theorem rule_5a79a9060513_13 (e : Evidence) :
    review check_5a79a9060513_13 e = outcome check_5a79a9060513_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_13.context = .yes ∧ e.party check_5a79a9060513_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_13.action = .yes ∧ qualification check_5a79a9060513_13 e = .yes :=
  review_iff check_5a79a9060513_13 e
example : tests check_5a79a9060513_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十五条（节选）　辅警依法协助人民警察履行职责的行为受法律保护，公民、法人和其他组织应当支持和配合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_15 : Rule :=
  ⟨"辅警依法协助人民警察履行职责的行为受法律保护", "公民、法人和其他组织", "", "支持和配合", .duty⟩
theorem rule_5a79a9060513_15 (e : Evidence) :
    review check_5a79a9060513_15 e = outcome check_5a79a9060513_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_15.context = .yes ∧ e.party check_5a79a9060513_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_15.action = .yes ∧ qualification check_5a79a9060513_15 e = .yes :=
  review_iff check_5a79a9060513_15 e
example : tests check_5a79a9060513_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十条（节选）　公安机关及其人民警察不得安排辅警从事只能由公安机关人民警察从事的工作，或者其他超越辅警职责范围的工作。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_20 : Rule :=
  ⟨"公安机关及其人民警察", "本分句依上下文确定的适用主体", "", "安排辅警从事只能由公安机关人民警察从事的工作，或者其他超越辅警职责范围的工作", .ban⟩
theorem rule_5a79a9060513_20 (e : Evidence) :
    review check_5a79a9060513_20 e = outcome check_5a79a9060513_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_20.context = .yes ∧ e.party check_5a79a9060513_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_20.action = .yes ∧ qualification check_5a79a9060513_20 e = .yes :=
  review_iff check_5a79a9060513_20 e
example : tests check_5a79a9060513_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十四条（节选）　辅警应当统一着装，持证上岗。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_24 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "统一着装，持证上岗", .duty⟩
theorem rule_5a79a9060513_24 (e : Evidence) :
    review check_5a79a9060513_24 e = outcome check_5a79a9060513_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_24.context = .yes ∧ e.party check_5a79a9060513_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_24.action = .yes ∧ qualification check_5a79a9060513_24 e = .yes :=
  review_iff check_5a79a9060513_24 e
example : tests check_5a79a9060513_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十五条（节选）　遇有正在危害公共安全、扰乱社会秩序和侵害公民人身、财产安全的紧急情形时，辅警可以在人民警察的带领下，协助使用规定的警械予以制止。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_25 : Rule :=
  ⟨"遇有正在危害公共安全、扰乱社会秩序和侵害公民人身、财产安全的紧急情形时，辅警", "本分句依上下文确定的适用主体", "", "在人民警察的带领下，协助使用规定的警械予以制止", .choice⟩
theorem rule_5a79a9060513_25 (e : Evidence) :
    review check_5a79a9060513_25 e = outcome check_5a79a9060513_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_25.context = .yes ∧ e.party check_5a79a9060513_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_25.action = .yes ∧ qualification check_5a79a9060513_25 e = .yes :=
  review_iff check_5a79a9060513_25 e
example : tests check_5a79a9060513_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第二十七条（节选）　公安机关应当为一线协助执法执勤以及高危险岗位的辅警办理人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_27 : Rule :=
  ⟨"公安机关", "公安机关", "", "为一线协助执法执勤以及高危险岗位的辅警办理人身意外伤害保险", .duty⟩
theorem rule_5a79a9060513_27 (e : Evidence) :
    review check_5a79a9060513_27 e = outcome check_5a79a9060513_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_27.context = .yes ∧ e.party check_5a79a9060513_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_27.action = .yes ∧ qualification check_5a79a9060513_27 e = .yes :=
  review_iff check_5a79a9060513_27 e
example : tests check_5a79a9060513_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第三十条（节选）　招录机关可以按照中央公务员主管部门的有关规定，确定一定比例的职位，面向特别优秀的辅警招录公安机关人民警察；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_30 : Rule :=
  ⟨"招录机关", "招录机关", "", "按照中央公务员主管部门的有关规定，确定一定比例的职位，面向特别优秀的辅警招录公安机关人民警察", .choice⟩
theorem rule_5a79a9060513_30 (e : Evidence) :
    review check_5a79a9060513_30 e = outcome check_5a79a9060513_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_30.context = .yes ∧ e.party check_5a79a9060513_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_30.action = .yes ∧ qualification check_5a79a9060513_30 e = .yes :=
  review_iff check_5a79a9060513_30 e
example : tests check_5a79a9060513_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第四十条（节选）　公安机关赔偿损失后，对履行职责时有故意或者重大过失的辅警，应当责令其依法承担部分或者全部赔偿费用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a79a9060513_40 : Rule :=
  ⟨"公安机关赔偿损失后，对履行职责时有故意或者重大过失的辅警，", "本分句依上下文确定的适用主体", "", "责令其依法承担部分或者全部赔偿费用", .duty⟩
theorem rule_5a79a9060513_40 (e : Evidence) :
    review check_5a79a9060513_40 e = outcome check_5a79a9060513_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a79a9060513_40.context = .yes ∧ e.party check_5a79a9060513_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a79a9060513_40.action = .yes ∧ qualification check_5a79a9060513_40 e = .yes :=
  review_iff check_5a79a9060513_40 e
example : tests check_5a79a9060513_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第四条（节选）　社区居民委员会、村民委员会以及业主委员会、物业服务企业应当配合有关行政部门共同做好养犬管理工作，开展依法、文明养犬宣传教育活动，依法调解因养犬引起的纠纷。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_484b83c44705_4 : Rule :=
  ⟨"社区居民委员会、村民委员会以及业主委员会、物业服务企业", "社区居民委员会、村民委员会以及业主委员会、物业服务企业", "", "配合有关行政部门共同做好养犬管理工作，开展依法、文明养犬宣传教育活动，依法调解因养犬引起的纠纷", .duty⟩
theorem rule_484b83c44705_4 (e : Evidence) :
    review check_484b83c44705_4 e = outcome check_484b83c44705_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_484b83c44705_4.context = .yes ∧ e.party check_484b83c44705_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_484b83c44705_4.action = .yes ∧ qualification check_484b83c44705_4 e = .yes :=
  review_iff check_484b83c44705_4 e
example : tests check_484b83c44705_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d
原文节选
第十二条（节选）　在养犬重点管理区内，养犬人应当按年度交纳养犬管理费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_484b83c44705_12 : Rule :=
  ⟨"在养犬重点管理区内，养犬人", "本分句依上下文确定的适用主体", "", "按年度交纳养犬管理费", .duty⟩
theorem rule_484b83c44705_12 (e : Evidence) :
    review check_484b83c44705_12 e = outcome check_484b83c44705_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_484b83c44705_12.context = .yes ∧ e.party check_484b83c44705_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_484b83c44705_12.action = .yes ∧ qualification check_484b83c44705_12 e = .yes :=
  review_iff check_484b83c44705_12 e
example : tests check_484b83c44705_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第十二条（节选）　兽医必须在与兽医活动有关并具备相应条件的单位执业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd716b4fb974_12 : Rule :=
  ⟨"兽医", "本分句依上下文确定的适用主体", "", "在与兽医活动有关并具备相应条件的单位执业", .duty⟩
theorem rule_dd716b4fb974_12 (e : Evidence) :
    review check_dd716b4fb974_12 e = outcome check_dd716b4fb974_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd716b4fb974_12.context = .yes ∧ e.party check_dd716b4fb974_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd716b4fb974_12.action = .yes ∧ qualification check_dd716b4fb974_12 e = .yes :=
  review_iff check_dd716b4fb974_12 e
example : tests check_dd716b4fb974_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十一条（节选）　动物养殖场等单位内部设置的兽医室不得对外从事兽医活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dd716b4fb974_21 : Rule :=
  ⟨"动物养殖场等单位内部设置的兽医室", "本分句依上下文确定的适用主体", "", "对外从事兽医活动", .ban⟩
theorem rule_dd716b4fb974_21 (e : Evidence) :
    review check_dd716b4fb974_21 e = outcome check_dd716b4fb974_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd716b4fb974_21.context = .yes ∧ e.party check_dd716b4fb974_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd716b4fb974_21.action = .yes ∧ qualification check_dd716b4fb974_21 e = .yes :=
  review_iff check_dd716b4fb974_21 e
example : tests check_dd716b4fb974_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第十九条（节选）　农村集体经济组织的资金，在不改变所有权的前提下，可以按照自愿互利的原则交农村合作基金会管理，并有偿使用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5695f3c00412_19 : Rule :=
  ⟨"农村集体经济组织的资金，在不改变所有权的前提下，", "本分句依上下文确定的适用主体", "", "按照自愿互利的原则交农村合作基金会管理，并有偿使用", .choice⟩
theorem rule_5695f3c00412_19 (e : Evidence) :
    review check_5695f3c00412_19 e = outcome check_5695f3c00412_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_5695f3c00412_19.context = .yes ∧ e.party check_5695f3c00412_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5695f3c00412_19.action = .yes ∧ qualification check_5695f3c00412_19 e = .yes :=
  review_iff check_5695f3c00412_19 e
example : tests check_5695f3c00412_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二十九条（节选）　从事动物经营、运输和动物产品经营、贮藏、运输活动的单位和个人，应当建立动物、动物产品的来源、去向档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f807ff1a5ba_29 : Rule :=
  ⟨"从事动物经营、运输和动物产品经营、贮藏、运输活动的单位和个人，", "本分句依上下文确定的适用主体", "", "建立动物、动物产品的来源、去向档案", .duty⟩
theorem rule_5f807ff1a5ba_29 (e : Evidence) :
    review check_5f807ff1a5ba_29 e = outcome check_5f807ff1a5ba_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f807ff1a5ba_29.context = .yes ∧ e.party check_5f807ff1a5ba_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f807ff1a5ba_29.action = .yes ∧ qualification check_5f807ff1a5ba_29 e = .yes :=
  review_iff check_5f807ff1a5ba_29 e
example : tests check_5f807ff1a5ba_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第三十一条（节选）　向本省输入或者过境的动物、动物产品，应当从指定通道进入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f807ff1a5ba_31 : Rule :=
  ⟨"向本省输入或者过境的动物、动物产品，", "本分句依上下文确定的适用主体", "", "从指定通道进入", .duty⟩
theorem rule_5f807ff1a5ba_31 (e : Evidence) :
    review check_5f807ff1a5ba_31 e = outcome check_5f807ff1a5ba_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f807ff1a5ba_31.context = .yes ∧ e.party check_5f807ff1a5ba_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f807ff1a5ba_31.action = .yes ∧ qualification check_5f807ff1a5ba_31 e = .yes :=
  review_iff check_5f807ff1a5ba_31 e
example : tests check_5f807ff1a5ba_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十三条（节选）　发生医疗废物流失、泄漏、渗漏、扩散等情况时，医疗卫生机构或者医疗废物集中处置单位应当按照防范措施和应急预案，及时采取减少危害的紧急处理措施，对致病人员提供医疗救护，并立即向事发地县卫生健康和生态环境主管部门报告，向可能受到危害的单位和个人通报。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fe19e983ddc7_13 : Rule :=
  ⟨"发生医疗废物流失、泄漏、渗漏、扩散等情况时", "医疗卫生机构或者医疗废物集中处置单位", "", "按照防范措施和应急预案，及时采取减少危害的紧急处理措施，对致病人员提供医疗救护，并立即向事发地县卫生健康和生态环境主管部门报告，向可能受到危害的单位和个人通报", .duty⟩
theorem rule_fe19e983ddc7_13 (e : Evidence) :
    review check_fe19e983ddc7_13 e = outcome check_fe19e983ddc7_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe19e983ddc7_13.context = .yes ∧ e.party check_fe19e983ddc7_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe19e983ddc7_13.action = .yes ∧ qualification check_fe19e983ddc7_13 e = .yes :=
  review_iff check_fe19e983ddc7_13 e
example : tests check_fe19e983ddc7_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十六条（节选）　当事人是无民事行为能力人、限制民事行为能力人，或者因年老、残疾、重病、受到强制、威吓等原因无法申请人身安全保护令的，其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构可以代为申请。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7cc887e46a1_26 : Rule :=
  ⟨"当事人是无民事行为能力人、限制民事行为能力人，或者因年老、残疾、重病、受到强制、威吓等原因无法申请人身安全保护令的", "其近亲属、公安机关、妇女联合会、居民委员会、村民委员会、救助管理机构", "", "代为申请", .choice⟩
theorem rule_d7cc887e46a1_26 (e : Evidence) :
    review check_d7cc887e46a1_26 e = outcome check_d7cc887e46a1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7cc887e46a1_26.context = .yes ∧ e.party check_d7cc887e46a1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7cc887e46a1_26.action = .yes ∧ qualification check_d7cc887e46a1_26 e = .yes :=
  review_iff check_d7cc887e46a1_26 e
example : tests check_d7cc887e46a1_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第十九条（节选）　专门委员会、常务委员会工作机构和法制工作机构一般应当自收到规范性文件之日起三个月内完成审查工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_21c4442da8a2_19 : Rule :=
  ⟨"专门委员会、常务委员会工作机构和法制工作机构一般", "本分句依上下文确定的适用主体", "", "自收到规范性文件之日起三个月内完成审查工作", .duty⟩
theorem rule_21c4442da8a2_19 (e : Evidence) :
    review check_21c4442da8a2_19 e = outcome check_21c4442da8a2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_21c4442da8a2_19.context = .yes ∧ e.party check_21c4442da8a2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21c4442da8a2_19.action = .yes ∧ qualification check_21c4442da8a2_19 e = .yes :=
  review_iff check_21c4442da8a2_19 e
example : tests check_21c4442da8a2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第二十四条（节选）　填埋封井的，不得污染地下水资源。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_696461d51eb4_24 : Rule :=
  ⟨"填埋封井的，", "本分句依上下文确定的适用主体", "", "污染地下水资源", .ban⟩
theorem rule_696461d51eb4_24 (e : Evidence) :
    review check_696461d51eb4_24 e = outcome check_696461d51eb4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_696461d51eb4_24.context = .yes ∧ e.party check_696461d51eb4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_696461d51eb4_24.action = .yes ∧ qualification check_696461d51eb4_24 e = .yes :=
  review_iff check_696461d51eb4_24 e
example : tests check_696461d51eb4_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第十九条（节选）　新建使用燃气的建筑应当在燃气使用终端安装具有远传功能、流量报警以及泄漏自动切断等功能的智能燃气计量表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94644be9d427_19 : Rule :=
  ⟨"新建使用燃气的建筑", "本分句依上下文确定的适用主体", "", "在燃气使用终端安装具有远传功能、流量报警以及泄漏自动切断等功能的智能燃气计量表", .duty⟩
theorem rule_94644be9d427_19 (e : Evidence) :
    review check_94644be9d427_19 e = outcome check_94644be9d427_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_94644be9d427_19.context = .yes ∧ e.party check_94644be9d427_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94644be9d427_19.action = .yes ∧ qualification check_94644be9d427_19 e = .yes :=
  review_iff check_94644be9d427_19 e
example : tests check_94644be9d427_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第十九条（节选）　失业人员在领取失业保险金期间患病就医的，凭医疗费票据，可以向失业保险经办机构申请领取每人每月不超过本人月领取失业保险金10％的医疗补助金。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3aadb7c6210c_19 : Rule :=
  ⟨"失业人员在领取失业保险金期间患病就医的，凭医疗费票据，", "本分句依上下文确定的适用主体", "", "向失业保险经办机构申请领取每人每月不超过本人月领取失业保险金10％的医疗补助金", .choice⟩
theorem rule_3aadb7c6210c_19 (e : Evidence) :
    review check_3aadb7c6210c_19 e = outcome check_3aadb7c6210c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_3aadb7c6210c_19.context = .yes ∧ e.party check_3aadb7c6210c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3aadb7c6210c_19.action = .yes ∧ qualification check_3aadb7c6210c_19 e = .yes :=
  review_iff check_3aadb7c6210c_19 e
example : tests check_3aadb7c6210c_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第二十四条（节选）　发现有危及学生人身和财物安全的行为或者有其他安全隐患的，应当及时制止和报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_343cf70ce6f5_24 : Rule :=
  ⟨"发现有危及学生人身和财物安全的行为或者有其他安全隐患的，", "本分句依上下文确定的适用主体", "及时", "制止和报告", .duty⟩
theorem rule_343cf70ce6f5_24 (e : Evidence) :
    review check_343cf70ce6f5_24 e = outcome check_343cf70ce6f5_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_343cf70ce6f5_24.context = .yes ∧ e.party check_343cf70ce6f5_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_343cf70ce6f5_24.action = .yes ∧ qualification check_343cf70ce6f5_24 e = .yes :=
  review_iff check_343cf70ce6f5_24 e
example : tests check_343cf70ce6f5_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第二十六条（节选）　在地处交通复杂路段的小学，上学和放学时段以及学校组织大型外出活动时，应当有民警或协管员维持学校门口道路的交通秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_343cf70ce6f5_26 : Rule :=
  ⟨"在地处交通复杂路段的小学，上学和放学时段以及学校组织大型外出活动时，", "本分句依上下文确定的适用主体", "", "有民警或协管员维持学校门口道路的交通秩序", .duty⟩
theorem rule_343cf70ce6f5_26 (e : Evidence) :
    review check_343cf70ce6f5_26 e = outcome check_343cf70ce6f5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_343cf70ce6f5_26.context = .yes ∧ e.party check_343cf70ce6f5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_343cf70ce6f5_26.action = .yes ∧ qualification check_343cf70ce6f5_26 e = .yes :=
  review_iff check_343cf70ce6f5_26 e
example : tests check_343cf70ce6f5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十一条（节选）　劳务派遣单位应当对被派遣劳动者进行必要的安全生产教育和培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc112a34703f_21 : Rule :=
  ⟨"劳务派遣单位", "劳务派遣单位", "", "对被派遣劳动者进行必要的安全生产教育和培训", .duty⟩
theorem rule_bc112a34703f_21 (e : Evidence) :
    review check_bc112a34703f_21 e = outcome check_bc112a34703f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_21.context = .yes ∧ e.party check_bc112a34703f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_21.action = .yes ∧ qualification check_bc112a34703f_21 e = .yes :=
  review_iff check_bc112a34703f_21 e
example : tests check_bc112a34703f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十八条（节选）　生产经营单位应当对生产经营场所和员工宿舍的安全出口进行经常性检查，确保安全出口标志明显、保持畅通并符合紧急疏散和救援要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc112a34703f_28 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "对生产经营场所和员工宿舍的安全出口进行经常性检查，确保安全出口标志明显、保持畅通并符合紧急疏散和救援要求", .duty⟩
theorem rule_bc112a34703f_28 (e : Evidence) :
    review check_bc112a34703f_28 e = outcome check_bc112a34703f_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_28.context = .yes ∧ e.party check_bc112a34703f_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_28.action = .yes ∧ qualification check_bc112a34703f_28 e = .yes :=
  review_iff check_bc112a34703f_28 e
example : tests check_bc112a34703f_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第三十六条（节选）　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc112a34703f_36 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_bc112a34703f_36 (e : Evidence) :
    review check_bc112a34703f_36 e = outcome check_bc112a34703f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_36.context = .yes ∧ e.party check_bc112a34703f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_36.action = .yes ∧ qualification check_bc112a34703f_36 e = .yes :=
  review_iff check_bc112a34703f_36 e
example : tests check_bc112a34703f_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四十三条（节选）　监督检查不得影响被检查单位正常的生产经营活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc112a34703f_43 : Rule :=
  ⟨"监督检查", "本分句依上下文确定的适用主体", "", "影响被检查单位正常的生产经营活动", .ban⟩
theorem rule_bc112a34703f_43 (e : Evidence) :
    review check_bc112a34703f_43 e = outcome check_bc112a34703f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_43.context = .yes ∧ e.party check_bc112a34703f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_43.action = .yes ∧ qualification check_bc112a34703f_43 e = .yes :=
  review_iff check_bc112a34703f_43 e
example : tests check_bc112a34703f_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十四条（节选）　矿山、金属冶炼、船舶修造、建筑施工、运输单位、城市轨道交通运营单位和危险物品的生产、经营、储存等生产经营单位，应当至少每半年组织一次应急演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bc112a34703f_54 : Rule :=
  ⟨"矿山、金属冶炼、船舶修造、建筑施工、运输单位、城市轨道交通运营单位和危险物品的生产、经营、储存等生产经营单位，", "本分句依上下文确定的适用主体", "", "至少每半年组织一次应急演练", .duty⟩
theorem rule_bc112a34703f_54 (e : Evidence) :
    review check_bc112a34703f_54 e = outcome check_bc112a34703f_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc112a34703f_54.context = .yes ∧ e.party check_bc112a34703f_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc112a34703f_54.action = .yes ∧ qualification check_bc112a34703f_54 e = .yes :=
  review_iff check_bc112a34703f_54 e
example : tests check_bc112a34703f_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员、信教公民，应当遵守宪法、法律、法规和规章，维护国家统一、民族团结、宗教和睦和社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_882c7199b59d_6 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员、信教公民，", "本分句依上下文确定的适用主体", "", "遵守宪法、法律、法规和规章，维护国家统一、民族团结、宗教和睦和社会稳定", .duty⟩
theorem rule_882c7199b59d_6 (e : Evidence) :
    review check_882c7199b59d_6 e = outcome check_882c7199b59d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_882c7199b59d_6.context = .yes ∧ e.party check_882c7199b59d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_882c7199b59d_6.action = .yes ∧ qualification check_882c7199b59d_6 e = .yes :=
  review_iff check_882c7199b59d_6 e
example : tests check_882c7199b59d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第六条（节选）　经依法批准的国土空间规划，任何组织或者个人不得擅自修改。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95eea9813571_6 : Rule :=
  ⟨"经依法批准的国土空间规划", "任何组织或者个人", "", "擅自修改", .ban⟩
theorem rule_95eea9813571_6 (e : Evidence) :
    review check_95eea9813571_6 e = outcome check_95eea9813571_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_95eea9813571_6.context = .yes ∧ e.party check_95eea9813571_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95eea9813571_6.action = .yes ∧ qualification check_95eea9813571_6 e = .yes :=
  review_iff check_95eea9813571_6 e
example : tests check_95eea9813571_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第二十五条（节选）　对符合城乡医疗救助条件的残疾人，在享受城镇基本医疗保险或者新型农村合作医疗待遇后仍有困难的，应当给予医疗救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2bc7a145b9b5_25 : Rule :=
  ⟨"对符合城乡医疗救助条件的残疾人，在享受城镇基本医疗保险或者新型农村合作医疗待遇后仍有困难的，", "本分句依上下文确定的适用主体", "", "给予医疗救助", .duty⟩
theorem rule_2bc7a145b9b5_25 (e : Evidence) :
    review check_2bc7a145b9b5_25 e = outcome check_2bc7a145b9b5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bc7a145b9b5_25.context = .yes ∧ e.party check_2bc7a145b9b5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bc7a145b9b5_25.action = .yes ∧ qualification check_2bc7a145b9b5_25 e = .yes :=
  review_iff check_2bc7a145b9b5_25 e
example : tests check_2bc7a145b9b5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十七条（节选）　市野生动物主管部门可以在自然保护区、风景名胜区、禁猎区以外的地区划定狩猎场，并报省野生动物主管部门批准。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031e4642103b_17 : Rule :=
  ⟨"市野生动物主管部门", "市野生动物主管部门", "", "在自然保护区、风景名胜区、禁猎区以外的地区划定狩猎场，并报省野生动物主管部门批准", .choice⟩
theorem rule_031e4642103b_17 (e : Evidence) :
    review check_031e4642103b_17 e = outcome check_031e4642103b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_031e4642103b_17.context = .yes ∧ e.party check_031e4642103b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031e4642103b_17.action = .yes ∧ qualification check_031e4642103b_17 e = .yes :=
  review_iff check_031e4642103b_17 e
example : tests check_031e4642103b_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十九条（节选）　猎捕者必须按照狩猎证规定的种类、数量、地点、期限和方法进行猎捕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031e4642103b_19 : Rule :=
  ⟨"猎捕者", "本分句依上下文确定的适用主体", "", "按照狩猎证规定的种类、数量、地点、期限和方法进行猎捕", .duty⟩
theorem rule_031e4642103b_19 (e : Evidence) :
    review check_031e4642103b_19 e = outcome check_031e4642103b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_031e4642103b_19.context = .yes ∧ e.party check_031e4642103b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031e4642103b_19.action = .yes ∧ qualification check_031e4642103b_19 e = .yes :=
  review_iff check_031e4642103b_19 e
example : tests check_031e4642103b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十三条（节选）　出售、收购有益的或者有价值的野生动物或者其产品的经营单位，必须在野生动物主管部门核定的经营野生动物限额指标内进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031e4642103b_23 : Rule :=
  ⟨"出售、收购有益的或者有价值的野生动物或者其产品的经营单位，", "本分句依上下文确定的适用主体", "", "在野生动物主管部门核定的经营野生动物限额指标内进行", .duty⟩
theorem rule_031e4642103b_23 (e : Evidence) :
    review check_031e4642103b_23 e = outcome check_031e4642103b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_031e4642103b_23.context = .yes ∧ e.party check_031e4642103b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031e4642103b_23.action = .yes ∧ qualification check_031e4642103b_23 e = .yes :=
  review_iff check_031e4642103b_23 e
example : tests check_031e4642103b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十四条（节选）　无批准证明的，铁路、交通、民航、邮政部门和其他营运单位或者个人，不得受理。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031e4642103b_24 : Rule :=
  ⟨"无批准证明的，铁路、交通、民航、邮政部门和其他营运单位或者个人，", "本分句依上下文确定的适用主体", "", "受理", .ban⟩
theorem rule_031e4642103b_24 (e : Evidence) :
    review check_031e4642103b_24 e = outcome check_031e4642103b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_031e4642103b_24.context = .yes ∧ e.party check_031e4642103b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031e4642103b_24.action = .yes ∧ qualification check_031e4642103b_24 e = .yes :=
  review_iff check_031e4642103b_24 e
example : tests check_031e4642103b_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第八条（节选）　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20b8f0a91543_8 : Rule :=
  ⟨"公民", "公民", "", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .duty⟩
theorem rule_20b8f0a91543_8 (e : Evidence) :
    review check_20b8f0a91543_8 e = outcome check_20b8f0a91543_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_20b8f0a91543_8.context = .yes ∧ e.party check_20b8f0a91543_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20b8f0a91543_8.action = .yes ∧ qualification check_20b8f0a91543_8 e = .yes :=
  review_iff check_20b8f0a91543_8 e
example : tests check_20b8f0a91543_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第三条（节选）　单位治安保卫工作，必须坚持依靠群众，预防为主，确保重点，打击犯罪，保障安全的方针，实行单位法定代表人责任制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d71afaefa2a_3 : Rule :=
  ⟨"单位治安保卫工作，", "本分句依上下文确定的适用主体", "", "坚持依靠群众，预防为主，确保重点，打击犯罪，保障安全的方针，实行单位法定代表人责任制", .duty⟩
theorem rule_6d71afaefa2a_3 (e : Evidence) :
    review check_6d71afaefa2a_3 e = outcome check_6d71afaefa2a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d71afaefa2a_3.context = .yes ∧ e.party check_6d71afaefa2a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d71afaefa2a_3.action = .yes ∧ qualification check_6d71afaefa2a_3 e = .yes :=
  review_iff check_6d71afaefa2a_3 e
example : tests check_6d71afaefa2a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第十一条（节选）　村民选举委员会对选举中出现的法律、法规没有规定的事项，应当提请村民会议或者村民代表会议讨论决定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_444f7ceef8f3_11 : Rule :=
  ⟨"村民选举委员会对选举中出现的法律、法规没有规定的事项，", "本分句依上下文确定的适用主体", "", "提请村民会议或者村民代表会议讨论决定", .duty⟩
theorem rule_444f7ceef8f3_11 (e : Evidence) :
    review check_444f7ceef8f3_11 e = outcome check_444f7ceef8f3_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_444f7ceef8f3_11.context = .yes ∧ e.party check_444f7ceef8f3_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_444f7ceef8f3_11.action = .yes ∧ qualification check_444f7ceef8f3_11 e = .yes :=
  review_iff check_444f7ceef8f3_11 e
example : tests check_444f7ceef8f3_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三十条（节选）　当选人中应当有妇女成员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_444f7ceef8f3_30 : Rule :=
  ⟨"当选人中", "本分句依上下文确定的适用主体", "", "有妇女成员", .duty⟩
theorem rule_444f7ceef8f3_30 (e : Evidence) :
    review check_444f7ceef8f3_30 e = outcome check_444f7ceef8f3_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_444f7ceef8f3_30.context = .yes ∧ e.party check_444f7ceef8f3_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_444f7ceef8f3_30.action = .yes ∧ qualification check_444f7ceef8f3_30 e = .yes :=
  review_iff check_444f7ceef8f3_30 e
example : tests check_444f7ceef8f3_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十五条（节选）　县林业主管部门应当根据本行政区域内松林资源分布和松材线虫病发生情况，制定松林更新改造计划，逐级报至省林业主管部门批准后实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a57b32c2d1d4_15 : Rule :=
  ⟨"县林业主管部门", "县林业主管部门", "", "根据本行政区域内松林资源分布和松材线虫病发生情况，制定松林更新改造计划，逐级报至省林业主管部门批准后实施", .duty⟩
theorem rule_a57b32c2d1d4_15 (e : Evidence) :
    review check_a57b32c2d1d4_15 e = outcome check_a57b32c2d1d4_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57b32c2d1d4_15.context = .yes ∧ e.party check_a57b32c2d1d4_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57b32c2d1d4_15.action = .yes ∧ qualification check_a57b32c2d1d4_15 e = .yes :=
  review_iff check_a57b32c2d1d4_15 e
example : tests check_a57b32c2d1d4_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第三十六条（节选）　省人民政府以及松材线虫病发生区的市、县人民政府应当建立松材线虫病疫区、疫点及其毗邻地区的联防联治工作机制，共同做好联防区域内的松材线虫病防治工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a57b32c2d1d4_36 : Rule :=
  ⟨"省人民政府以及松材线虫病发生区的市、县人民政府", "省人民政府以及松材线虫病发生区的市、县人民政府", "", "建立松材线虫病疫区、疫点及其毗邻地区的联防联治工作机制，共同做好联防区域内的松材线虫病防治工作", .duty⟩
theorem rule_a57b32c2d1d4_36 (e : Evidence) :
    review check_a57b32c2d1d4_36 e = outcome check_a57b32c2d1d4_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_a57b32c2d1d4_36.context = .yes ∧ e.party check_a57b32c2d1d4_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a57b32c2d1d4_36.action = .yes ∧ qualification check_a57b32c2d1d4_36 e = .yes :=
  review_iff check_a57b32c2d1d4_36 e
example : tests check_a57b32c2d1d4_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第二条（节选）　在我省行政区域内从事林木品种选育和林木种子生产、经营、使用、管理等活动，应当遵守《种子法》和本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad0f5e45c51b_2 : Rule :=
  ⟨"在我省行政区域内从事林木品种选育和林木种子生产、经营、使用、管理等活动，", "本分句依上下文确定的适用主体", "", "遵守《种子法》和本条例", .duty⟩
theorem rule_ad0f5e45c51b_2 (e : Evidence) :
    review check_ad0f5e45c51b_2 e = outcome check_ad0f5e45c51b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad0f5e45c51b_2.context = .yes ∧ e.party check_ad0f5e45c51b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad0f5e45c51b_2.action = .yes ∧ qualification check_ad0f5e45c51b_2 e = .yes :=
  review_iff check_ad0f5e45c51b_2 e
example : tests check_ad0f5e45c51b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第九条（节选）　国家或者国家投资为主的造林项目和国有林业单位造林，应当根据林业行政主管部门制定的计划使用林木良种，对使用的林木良种实行定向培育、合同订购管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad0f5e45c51b_9 : Rule :=
  ⟨"国家或者国家投资为主的造林项目和国有林业单位造林，", "本分句依上下文确定的适用主体", "", "根据林业行政主管部门制定的计划使用林木良种，对使用的林木良种实行定向培育、合同订购管理", .duty⟩
theorem rule_ad0f5e45c51b_9 (e : Evidence) :
    review check_ad0f5e45c51b_9 e = outcome check_ad0f5e45c51b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad0f5e45c51b_9.context = .yes ∧ e.party check_ad0f5e45c51b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad0f5e45c51b_9.action = .yes ∧ qualification check_ad0f5e45c51b_9 e = .yes :=
  review_iff check_ad0f5e45c51b_9 e
example : tests check_ad0f5e45c51b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十九条（节选）　孕妇应当在怀孕12周内到指定的医疗保健机构，定期接受产前检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4c371b8f299_19 : Rule :=
  ⟨"孕妇", "本分句依上下文确定的适用主体", "", "在怀孕12周内到指定的医疗保健机构，定期接受产前检查", .duty⟩
theorem rule_e4c371b8f299_19 (e : Evidence) :
    review check_e4c371b8f299_19 e = outcome check_e4c371b8f299_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c371b8f299_19.context = .yes ∧ e.party check_e4c371b8f299_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c371b8f299_19.action = .yes ∧ qualification check_e4c371b8f299_19 e = .yes :=
  review_iff check_e4c371b8f299_19 e
example : tests check_e4c371b8f299_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第二十条（节选）　依照《母婴保健法》和本条例规定施行终止妊娠手术或者结扎手术的，应当按国家规定享受休假，手术费用按劳保医疗和公费医疗报销；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4c371b8f299_20 : Rule :=
  ⟨"依照《母婴保健法》和本条例规定施行终止妊娠手术或者结扎手术的，", "本分句依上下文确定的适用主体", "", "按国家规定享受休假，手术费用按劳保医疗和公费医疗报销", .duty⟩
theorem rule_e4c371b8f299_20 (e : Evidence) :
    review check_e4c371b8f299_20 e = outcome check_e4c371b8f299_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c371b8f299_20.context = .yes ∧ e.party check_e4c371b8f299_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c371b8f299_20.action = .yes ∧ qualification check_e4c371b8f299_20 e = .yes :=
  review_iff check_e4c371b8f299_20 e
example : tests check_e4c371b8f299_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第二十五条（节选）　直接从事看护婴幼儿职业的人员，必须每年到指定的医疗保健机构检查身体，取得《健康证明书》。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e4c371b8f299_25 : Rule :=
  ⟨"直接从事看护婴幼儿职业的人员，", "本分句依上下文确定的适用主体", "", "每年到指定的医疗保健机构检查身体，取得《健康证明书》", .duty⟩
theorem rule_e4c371b8f299_25 (e : Evidence) :
    review check_e4c371b8f299_25 e = outcome check_e4c371b8f299_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e4c371b8f299_25.context = .yes ∧ e.party check_e4c371b8f299_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e4c371b8f299_25.action = .yes ∧ qualification check_e4c371b8f299_25 e = .yes :=
  review_iff check_e4c371b8f299_25 e
example : tests check_e4c371b8f299_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第二十六条（节选）　经营者以预收款方式提供商品或者服务，应当与消费者明确约定经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a9adcfda7c8_26 : Rule :=
  ⟨"经营者以预收款方式提供商品或者服务，", "本分句依上下文确定的适用主体", "", "与消费者明确约定经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等内容", .duty⟩
theorem rule_7a9adcfda7c8_26 (e : Evidence) :
    review check_7a9adcfda7c8_26 e = outcome check_7a9adcfda7c8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a9adcfda7c8_26.context = .yes ∧ e.party check_7a9adcfda7c8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a9adcfda7c8_26.action = .yes ∧ qualification check_7a9adcfda7c8_26 e = .yes :=
  review_iff check_7a9adcfda7c8_26 e
example : tests check_7a9adcfda7c8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三条（节选）　消防工作应当坚持党的全面领导，坚持人民至上、生命至上，统筹发展和安全，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de84bb45287_3 : Rule :=
  ⟨"消防工作", "消防工作", "", "坚持党的全面领导，坚持人民至上、生命至上，统筹发展和安全，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络", .duty⟩
theorem rule_7de84bb45287_3 (e : Evidence) :
    review check_7de84bb45287_3 e = outcome check_7de84bb45287_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_3.context = .yes ∧ e.party check_7de84bb45287_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_3.action = .yes ∧ qualification check_7de84bb45287_3 e = .yes :=
  review_iff check_7de84bb45287_3 e
example : tests check_7de84bb45287_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十四条（节选）　依法确定的消防安全重点单位可以根据需要建立微型消防站，参与消防安全区域联防联控，提高自防自救能力；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de84bb45287_14 : Rule :=
  ⟨"依法确定的消防安全重点单位", "依法确定的消防安全重点单位", "", "根据需要建立微型消防站，参与消防安全区域联防联控，提高自防自救能力", .choice⟩
theorem rule_7de84bb45287_14 (e : Evidence) :
    review check_7de84bb45287_14 e = outcome check_7de84bb45287_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_14.context = .yes ∧ e.party check_7de84bb45287_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_14.action = .yes ∧ qualification check_7de84bb45287_14 e = .yes :=
  review_iff check_7de84bb45287_14 e
example : tests check_7de84bb45287_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十五条（节选）　建筑物的外墙装修装饰、建筑屋面使用以及广告牌、电子显示屏和空调外机等外挂设备的设置，不得影响防火、逃生和灭火救援。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de84bb45287_25 : Rule :=
  ⟨"建筑物的外墙装修装饰、建筑屋面使用以及广告牌、电子显示屏和空调外机等外挂设备的设置，", "本分句依上下文确定的适用主体", "", "影响防火、逃生和灭火救援", .ban⟩
theorem rule_7de84bb45287_25 (e : Evidence) :
    review check_7de84bb45287_25 e = outcome check_7de84bb45287_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_25.context = .yes ∧ e.party check_7de84bb45287_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_25.action = .yes ∧ qualification check_7de84bb45287_25 e = .yes :=
  review_iff check_7de84bb45287_25 e
example : tests check_7de84bb45287_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第二十九条（节选）　托儿所、幼儿园、学校、养老院、福利院、医院等单位的灭火和应急疏散预案，应当包含在火灾发生时保护婴幼儿、学生、老人、残疾人、患者的相应措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de84bb45287_29 : Rule :=
  ⟨"托儿所、幼儿园、学校、养老院、福利院、医院等单位的灭火和应急疏散预案，", "本分句依上下文确定的适用主体", "", "包含在火灾发生时保护婴幼儿、学生、老人、残疾人、患者的相应措施", .duty⟩
theorem rule_7de84bb45287_29 (e : Evidence) :
    review check_7de84bb45287_29 e = outcome check_7de84bb45287_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_29.context = .yes ∧ e.party check_7de84bb45287_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_29.action = .yes ∧ qualification check_7de84bb45287_29 e = .yes :=
  review_iff check_7de84bb45287_29 e
example : tests check_7de84bb45287_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第三十三条（节选）　因施工等特殊情况需要使用明火作业的，应当按照规定事先办理审批手续，采取相应的消防安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de84bb45287_33 : Rule :=
  ⟨"因施工等特殊情况需要使用明火作业的，", "本分句依上下文确定的适用主体", "", "按照规定事先办理审批手续，采取相应的消防安全措施", .duty⟩
theorem rule_7de84bb45287_33 (e : Evidence) :
    review check_7de84bb45287_33 e = outcome check_7de84bb45287_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_33.context = .yes ∧ e.party check_7de84bb45287_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_33.action = .yes ∧ qualification check_7de84bb45287_33 e = .yes :=
  review_iff check_7de84bb45287_33 e
example : tests check_7de84bb45287_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五十一条（节选）　消防救援机构应当根据年度火灾起火原因、建筑类型和产业分布，以消防安全重点单位、重点区域和行业为主要对象，制定年度消防监督检查计划，对有关单位和场所进行随机抽查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7de84bb45287_51 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "根据年度火灾起火原因、建筑类型和产业分布，以消防安全重点单位、重点区域和行业为主要对象，制定年度消防监督检查计划，对有关单位和场所进行随机抽查", .duty⟩
theorem rule_7de84bb45287_51 (e : Evidence) :
    review check_7de84bb45287_51 e = outcome check_7de84bb45287_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_7de84bb45287_51.context = .yes ∧ e.party check_7de84bb45287_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7de84bb45287_51.action = .yes ∧ qualification check_7de84bb45287_51 e = .yes :=
  review_iff check_7de84bb45287_51 e
example : tests check_7de84bb45287_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十二条（节选）　渔业船舶使用国家规定的与安全航行、作业和人身财产安全以及水域环境有关的船用产品，必须经渔业船舶检验机构检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31a9e93aeb2b_12 : Rule :=
  ⟨"渔业船舶使用国家规定的与安全航行、作业和人身财产安全以及水域环境有关的船用产品，", "本分句依上下文确定的适用主体", "", "经渔业船舶检验机构检验", .duty⟩
theorem rule_31a9e93aeb2b_12 (e : Evidence) :
    review check_31a9e93aeb2b_12 e = outcome check_31a9e93aeb2b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a9e93aeb2b_12.context = .yes ∧ e.party check_31a9e93aeb2b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a9e93aeb2b_12.action = .yes ∧ qualification check_31a9e93aeb2b_12 e = .yes :=
  review_iff check_31a9e93aeb2b_12 e
example : tests check_31a9e93aeb2b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第十三条（节选）　渔业船舶的吨位、载重线，必须经渔业船舶检验机构核定、勘划。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31a9e93aeb2b_13 : Rule :=
  ⟨"渔业船舶的吨位、载重线，", "本分句依上下文确定的适用主体", "", "经渔业船舶检验机构核定、勘划", .duty⟩
theorem rule_31a9e93aeb2b_13 (e : Evidence) :
    review check_31a9e93aeb2b_13 e = outcome check_31a9e93aeb2b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a9e93aeb2b_13.context = .yes ∧ e.party check_31a9e93aeb2b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a9e93aeb2b_13.action = .yes ∧ qualification check_31a9e93aeb2b_13 e = .yes :=
  review_iff check_31a9e93aeb2b_13 e
example : tests check_31a9e93aeb2b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十七条（节选）　在渔港水域内发生危及人身安全、财产安全灾难时，渔港监督机构应该立即组织在港船只、人员实施救助，所有在港船只和人员必须服从调遣。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6749f98a0a72_17 : Rule :=
  ⟨"在渔港水域内发生危及人身安全、财产安全灾难时，渔港监督机构应该立即组织在港船只、人员实施救助", "所有在港船只和人员", "", "服从调遣", .duty⟩
theorem rule_6749f98a0a72_17 (e : Evidence) :
    review check_6749f98a0a72_17 e = outcome check_6749f98a0a72_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6749f98a0a72_17.context = .yes ∧ e.party check_6749f98a0a72_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6749f98a0a72_17.action = .yes ∧ qualification check_6749f98a0a72_17 e = .yes :=
  review_iff check_6749f98a0a72_17 e
example : tests check_6749f98a0a72_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第七条（节选）　渔业生产单位和个人，经批准新造、更新、改造、购置近海捕捞渔船，不得超过渔业行政主管部门下达的主机功率控制指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b4d8eff6f11_7 : Rule :=
  ⟨"渔业生产单位和个人，经批准新造、更新、改造、购置近海捕捞渔船，", "本分句依上下文确定的适用主体", "", "超过渔业行政主管部门下达的主机功率控制指标", .ban⟩
theorem rule_4b4d8eff6f11_7 (e : Evidence) :
    review check_4b4d8eff6f11_7 e = outcome check_4b4d8eff6f11_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_7.context = .yes ∧ e.party check_4b4d8eff6f11_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_7.action = .yes ∧ qualification check_4b4d8eff6f11_7 e = .yes :=
  review_iff check_4b4d8eff6f11_7 e
example : tests check_4b4d8eff6f11_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十二条（节选）　渔船和船上有关航行、作业安全设备必须经渔船检验机构检验，签发有效的技术证书，并严格执行年检制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b4d8eff6f11_12 : Rule :=
  ⟨"渔船和船上有关航行、作业安全设备", "本分句依上下文确定的适用主体", "", "经渔船检验机构检验，签发有效的技术证书，并严格执行年检制度", .duty⟩
theorem rule_4b4d8eff6f11_12 (e : Evidence) :
    review check_4b4d8eff6f11_12 e = outcome check_4b4d8eff6f11_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_12.context = .yes ∧ e.party check_4b4d8eff6f11_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_12.action = .yes ∧ qualification check_4b4d8eff6f11_12 e = .yes :=
  review_iff check_4b4d8eff6f11_12 e
example : tests check_4b4d8eff6f11_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十条（节选）　报废的钢质渔船必须自认定报废之日起六个月内，到具备防止污染技术条件的拆船厂点拆解。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b4d8eff6f11_30 : Rule :=
  ⟨"报废的钢质渔船", "本分句依上下文确定的适用主体", "", "自认定报废之日起六个月内，到具备防止污染技术条件的拆船厂点拆解", .duty⟩
theorem rule_4b4d8eff6f11_30 (e : Evidence) :
    review check_4b4d8eff6f11_30 e = outcome check_4b4d8eff6f11_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_30.context = .yes ∧ e.party check_4b4d8eff6f11_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_30.action = .yes ∧ qualification check_4b4d8eff6f11_30 e = .yes :=
  review_iff check_4b4d8eff6f11_30 e
example : tests check_4b4d8eff6f11_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第四十二条（节选）　在不严重危及自身安全的情况下，当事者不得单方逃离事故现场。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4b4d8eff6f11_42 : Rule :=
  ⟨"在不严重危及自身安全的情况下，当事者", "本分句依上下文确定的适用主体", "", "单方逃离事故现场", .ban⟩
theorem rule_4b4d8eff6f11_42 (e : Evidence) :
    review check_4b4d8eff6f11_42 e = outcome check_4b4d8eff6f11_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b4d8eff6f11_42.context = .yes ∧ e.party check_4b4d8eff6f11_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b4d8eff6f11_42.action = .yes ∧ qualification check_4b4d8eff6f11_42 e = .yes :=
  review_iff check_4b4d8eff6f11_42 e
example : tests check_4b4d8eff6f11_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第十六条（节选）　依法登记取得或者根据民法典有关规定取得建筑物专有部分所有权的人，应当认定为业主。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c717c743a0b1_16 : Rule :=
  ⟨"依法登记取得或者根据民法典有关规定取得建筑物专有部分所有权的人，", "本分句依上下文确定的适用主体", "", "认定为业主", .duty⟩
theorem rule_c717c743a0b1_16 (e : Evidence) :
    review check_c717c743a0b1_16 e = outcome check_c717c743a0b1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c717c743a0b1_16.context = .yes ∧ e.party check_c717c743a0b1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c717c743a0b1_16.action = .yes ∧ qualification check_c717c743a0b1_16 e = .yes :=
  review_iff check_c717c743a0b1_16 e
example : tests check_c717c743a0b1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第六十四条（节选）　物业管理协调会议应当由街道办事处或者乡镇人民政府负责召集，物业行政主管部门、公安派出所、司法所、居（村）民委员会、物业服务企业等单位以及业主委员会或者业主代表参加。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c717c743a0b1_64 : Rule :=
  ⟨"物业管理协调会议", "物业管理协调会议", "", "由街道办事处或者乡镇人民政府负责召集，物业行政主管部门、公安派出所、司法所、居（村）民委员会、物业服务企业等单位以及业主委员会或者业主代表参加", .duty⟩
theorem rule_c717c743a0b1_64 (e : Evidence) :
    review check_c717c743a0b1_64 e = outcome check_c717c743a0b1_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_c717c743a0b1_64.context = .yes ∧ e.party check_c717c743a0b1_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c717c743a0b1_64.action = .yes ∧ qualification check_c717c743a0b1_64 e = .yes :=
  review_iff check_c717c743a0b1_64 e
example : tests check_c717c743a0b1_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十八条（节选）　住宅专项维修资金的使用，经业主大会决定，可以根据维修范围以单元（栋）为单位进行表决。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c717c743a0b1_78 : Rule :=
  ⟨"住宅专项维修资金的使用，经业主大会决定，", "本分句依上下文确定的适用主体", "", "根据维修范围以单元（栋）为单位进行表决", .choice⟩
theorem rule_c717c743a0b1_78 (e : Evidence) :
    review check_c717c743a0b1_78 e = outcome check_c717c743a0b1_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_c717c743a0b1_78.context = .yes ∧ e.party check_c717c743a0b1_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c717c743a0b1_78.action = .yes ∧ qualification check_c717c743a0b1_78 e = .yes :=
  review_iff check_c717c743a0b1_78 e
example : tests check_c717c743a0b1_78 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第三十条（节选）　电信管理机构、环境保护管理部门、电信业务经营者、新闻媒体等应当通过多种形式向公众宣传和普及电信设施安全、电磁辐射等相关知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7c453eee350_30 : Rule :=
  ⟨"电信管理机构、环境保护管理部门、电信业务经营者、新闻媒体等", "本分句依上下文确定的适用主体", "", "通过多种形式向公众宣传和普及电信设施安全、电磁辐射等相关知识", .duty⟩
theorem rule_d7c453eee350_30 (e : Evidence) :
    review check_d7c453eee350_30 e = outcome check_d7c453eee350_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7c453eee350_30.context = .yes ∧ e.party check_d7c453eee350_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7c453eee350_30.action = .yes ∧ qualification check_d7c453eee350_30 e = .yes :=
  review_iff check_d7c453eee350_30 e
example : tests check_d7c453eee350_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十八条（节选）　任何单位和个人不得销售注水或者注入其他物质的畜禽产品。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7178334f4ab_28 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "销售注水或者注入其他物质的畜禽产品", .ban⟩
theorem rule_c7178334f4ab_28 (e : Evidence) :
    review check_c7178334f4ab_28 e = outcome check_c7178334f4ab_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7178334f4ab_28.context = .yes ∧ e.party check_c7178334f4ab_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7178334f4ab_28.action = .yes ∧ qualification check_c7178334f4ab_28 e = .yes :=
  review_iff check_c7178334f4ab_28 e
example : tests check_c7178334f4ab_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第七条（节选）　省、市、县人民政府及其部门应当将矛盾纠纷多元预防化解工作纳入平安建设，健全跨区域矛盾风险联动处置机制和工作预案；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6eb7027b236e_7 : Rule :=
  ⟨"省、市、县人民政府及其部门", "省、市、县人民政府及其部门", "", "将矛盾纠纷多元预防化解工作纳入平安建设，健全跨区域矛盾风险联动处置机制和工作预案", .duty⟩
theorem rule_6eb7027b236e_7 (e : Evidence) :
    review check_6eb7027b236e_7 e = outcome check_6eb7027b236e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_6eb7027b236e_7.context = .yes ∧ e.party check_6eb7027b236e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6eb7027b236e_7.action = .yes ∧ qualification check_6eb7027b236e_7 e = .yes :=
  review_iff check_6eb7027b236e_7 e
example : tests check_6eb7027b236e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第十二条（节选）　石油勘探开发单位应当对钻井废弃泥浆进行回收利用或者无害化处理，并对处理后的钻井泥浆进行监测。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3003a132e844_12 : Rule :=
  ⟨"石油勘探开发单位", "石油勘探开发单位", "", "对钻井废弃泥浆进行回收利用或者无害化处理，并对处理后的钻井泥浆进行监测", .duty⟩
theorem rule_3003a132e844_12 (e : Evidence) :
    review check_3003a132e844_12 e = outcome check_3003a132e844_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_3003a132e844_12.context = .yes ∧ e.party check_3003a132e844_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3003a132e844_12.action = .yes ∧ qualification check_3003a132e844_12 e = .yes :=
  review_iff check_3003a132e844_12 e
example : tests check_3003a132e844_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十条（节选）　开采矿产资源应当按照批准的矿山设计或者开采方案采用先进技术和先进工艺进行施工，保证开采回采率、采矿贫化率和选矿回收率（以下简称三率）达到设计要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d35f96b8c0c_30 : Rule :=
  ⟨"开采矿产资源", "本分句依上下文确定的适用主体", "", "按照批准的矿山设计或者开采方案采用先进技术和先进工艺进行施工，保证开采回采率、采矿贫化率和选矿回收率（以下简称三率）达到设计要求", .duty⟩
theorem rule_4d35f96b8c0c_30 (e : Evidence) :
    review check_4d35f96b8c0c_30 e = outcome check_4d35f96b8c0c_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d35f96b8c0c_30.context = .yes ∧ e.party check_4d35f96b8c0c_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d35f96b8c0c_30.action = .yes ∧ qualification check_4d35f96b8c0c_30 e = .yes :=
  review_iff check_4d35f96b8c0c_30 e
example : tests check_4d35f96b8c0c_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十二条（节选）　采矿权人在开采主要矿产的同时，对具有工业价值的共生矿、伴生矿，应当统一规划，综合开采；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4d35f96b8c0c_32 : Rule :=
  ⟨"采矿权人在开采主要矿产的同时，对具有工业价值的共生矿、伴生矿，", "本分句依上下文确定的适用主体", "", "统一规划，综合开采", .duty⟩
theorem rule_4d35f96b8c0c_32 (e : Evidence) :
    review check_4d35f96b8c0c_32 e = outcome check_4d35f96b8c0c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_4d35f96b8c0c_32.context = .yes ∧ e.party check_4d35f96b8c0c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4d35f96b8c0c_32.action = .yes ∧ qualification check_4d35f96b8c0c_32 e = .yes :=
  review_iff check_4d35f96b8c0c_32 e
example : tests check_4d35f96b8c0c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十二条（节选）　省、市、县人民政府及其直接涉及公共安全管理的部门、专业监测机构、直接涉及公共安全的企业事业单位，应当实行24小时应急值班制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8ce8b1f2201_12 : Rule :=
  ⟨"省、市、县人民政府及其直接涉及公共安全管理的部门、专业监测机构、直接涉及公共安全的企业事业单位，", "本分句依上下文确定的适用主体", "", "实行24小时应急值班制度", .duty⟩
theorem rule_d8ce8b1f2201_12 (e : Evidence) :
    review check_d8ce8b1f2201_12 e = outcome check_d8ce8b1f2201_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8ce8b1f2201_12.context = .yes ∧ e.party check_d8ce8b1f2201_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8ce8b1f2201_12.action = .yes ∧ qualification check_d8ce8b1f2201_12 e = .yes :=
  review_iff check_d8ce8b1f2201_12 e
example : tests check_d8ce8b1f2201_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第十八条（节选）　有关部门对检查出的危险建筑物、构筑物应当及时采取预防措施，必要时公告停止使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8ce8b1f2201_18 : Rule :=
  ⟨"有关部门对检查出的危险建筑物、构筑物", "本分句依上下文确定的适用主体", "及时", "采取预防措施，必要时公告停止使用", .duty⟩
theorem rule_d8ce8b1f2201_18 (e : Evidence) :
    review check_d8ce8b1f2201_18 e = outcome check_d8ce8b1f2201_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8ce8b1f2201_18.context = .yes ∧ e.party check_d8ce8b1f2201_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8ce8b1f2201_18.action = .yes ∧ qualification check_d8ce8b1f2201_18 e = .yes :=
  review_iff check_d8ce8b1f2201_18 e
example : tests check_d8ce8b1f2201_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第六条（节选）　卫生健康部门和精神卫生医疗机构应当加强对精神卫生工作人员的职业保护，保障并改善工作条件，组织精神卫生工作人员轮流参加休养疗养，定期开展心理健康辅导。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d502d5820df7_6 : Rule :=
  ⟨"卫生健康部门和精神卫生医疗机构", "卫生健康部门和精神卫生医疗机构", "", "加强对精神卫生工作人员的职业保护，保障并改善工作条件，组织精神卫生工作人员轮流参加休养疗养，定期开展心理健康辅导", .duty⟩
theorem rule_d502d5820df7_6 (e : Evidence) :
    review check_d502d5820df7_6 e = outcome check_d502d5820df7_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d502d5820df7_6.context = .yes ∧ e.party check_d502d5820df7_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d502d5820df7_6.action = .yes ∧ qualification check_d502d5820df7_6 e = .yes :=
  review_iff check_d502d5820df7_6 e
example : tests check_d502d5820df7_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十四条（节选）　集体协商确定的劳动定额标准，应当是百分之九十以上的职工在法定工作时间或者劳动合同约定时间内能够完成的工作量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8c9a21e0286c_24 : Rule :=
  ⟨"集体协商确定的劳动定额标准，", "本分句依上下文确定的适用主体", "", "是百分之九十以上的职工在法定工作时间或者劳动合同约定时间内能够完成的工作量", .duty⟩
theorem rule_8c9a21e0286c_24 (e : Evidence) :
    review check_8c9a21e0286c_24 e = outcome check_8c9a21e0286c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c9a21e0286c_24.context = .yes ∧ e.party check_8c9a21e0286c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c9a21e0286c_24.action = .yes ∧ qualification check_8c9a21e0286c_24 e = .yes :=
  review_iff check_8c9a21e0286c_24 e
example : tests check_8c9a21e0286c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十三条（节选）　用于超限超载检测的设备应当依法定期进行检定；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1d06e046d1dc_23 : Rule :=
  ⟨"用于超限超载检测的设备", "本分句依上下文确定的适用主体", "依法", "定期进行检定", .duty⟩
theorem rule_1d06e046d1dc_23 (e : Evidence) :
    review check_1d06e046d1dc_23 e = outcome check_1d06e046d1dc_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d06e046d1dc_23.context = .yes ∧ e.party check_1d06e046d1dc_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d06e046d1dc_23.action = .yes ∧ qualification check_1d06e046d1dc_23 e = .yes :=
  review_iff check_1d06e046d1dc_23 e
example : tests check_1d06e046d1dc_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第五条（节选）　省和边境、沿海地区市、县根据边海防工作的需要，按照国家有关规定，可以设立边海防委员会，负责统筹、指导、协调、服务、监督本行政区域内的边海防工作，组织各有关部门建立信息共享、案件移交和执法协作机制，联合开展行政执法活动，共同做好边境、沿海地区边防管理工作。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f707828146f_5 : Rule :=
  ⟨"省和边境、沿海地区市、县根据边海防工作的需要，按照国家有关规定，", "本分句依上下文确定的适用主体", "", "设立边海防委员会，负责统筹、指导、协调、服务、监督本行政区域内的边海防工作，组织各有关部门建立信息共享、案件移交和执法协作机制，联合开展行政执法活动，共同做好边境、沿海地区边防管理工作", .choice⟩
theorem rule_3f707828146f_5 (e : Evidence) :
    review check_3f707828146f_5 e = outcome check_3f707828146f_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f707828146f_5.context = .yes ∧ e.party check_3f707828146f_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f707828146f_5.action = .yes ∧ qualification check_3f707828146f_5 e = .yes :=
  review_iff check_3f707828146f_5 e
example : tests check_3f707828146f_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第二十一条（节选）　船舶丢失或者发生其他事故，有关单位或者人员应当按照规定立即向有关部门和公安机关报告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f707828146f_21 : Rule :=
  ⟨"船舶丢失或者发生其他事故", "有关单位或者人员", "", "按照规定立即向有关部门和公安机关报告", .duty⟩
theorem rule_3f707828146f_21 (e : Evidence) :
    review check_3f707828146f_21 e = outcome check_3f707828146f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f707828146f_21.context = .yes ∧ e.party check_3f707828146f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f707828146f_21.action = .yes ∧ qualification check_3f707828146f_21 e = .yes :=
  review_iff check_3f707828146f_21 e
example : tests check_3f707828146f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三条（节选）　在我省行政区域内的道路运输经营者、道路运输从业人员（以下简称从业人员）及其服务对象和道路运输管理人员，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d5bdf5144eb_3 : Rule :=
  ⟨"在我省行政区域内的道路运输经营者、道路运输从业人员（以下简称从业人员）及其服务对象和道路运输管理人员，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_6d5bdf5144eb_3 (e : Evidence) :
    review check_6d5bdf5144eb_3 e = outcome check_6d5bdf5144eb_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d5bdf5144eb_3.context = .yes ∧ e.party check_6d5bdf5144eb_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d5bdf5144eb_3.action = .yes ∧ qualification check_6d5bdf5144eb_3 e = .yes :=
  review_iff check_6d5bdf5144eb_3 e
example : tests check_6d5bdf5144eb_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第十二条（节选）　开展防沙治沙工作应当综合运用经济、行政和法律手段，积极推广承包防治、竞标防治等治理方式，实行工程措施与生物措施防治相结合。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d260a09f575a_12 : Rule :=
  ⟨"开展防沙治沙工作", "开展防沙治沙工作", "", "综合运用经济、行政和法律手段，积极推广承包防治、竞标防治等治理方式，实行工程措施与生物措施防治相结合", .duty⟩
theorem rule_d260a09f575a_12 (e : Evidence) :
    review check_d260a09f575a_12 e = outcome check_d260a09f575a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d260a09f575a_12.context = .yes ∧ e.party check_d260a09f575a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d260a09f575a_12.action = .yes ∧ qualification check_d260a09f575a_12 e = .yes :=
  review_iff check_d260a09f575a_12 e
example : tests check_d260a09f575a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第四条（节选）　保护非物质文化遗产，应当注重其真实性、整体性和传承性，坚持保护为主、抢救第一、合理利用、传承发展的指导方针和政府主导、社会参与的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2465e5b3a339_4 : Rule :=
  ⟨"保护非物质文化遗产，", "本分句依上下文确定的适用主体", "", "注重其真实性、整体性和传承性，坚持保护为主、抢救第一、合理利用、传承发展的指导方针和政府主导、社会参与的原则", .duty⟩
theorem rule_2465e5b3a339_4 (e : Evidence) :
    review check_2465e5b3a339_4 e = outcome check_2465e5b3a339_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2465e5b3a339_4.context = .yes ∧ e.party check_2465e5b3a339_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2465e5b3a339_4.action = .yes ∧ qualification check_2465e5b3a339_4 e = .yes :=
  review_iff check_2465e5b3a339_4 e
example : tests check_2465e5b3a339_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六十三条（节选）　市场监督管理、农业农村、卫生健康、粮食和储备、林业和草原、教育、工业和信息化、民政、生态环境、交通运输、商务等部门以及海关，应当互相通报获知的食品安全信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7eb974fe22eb_63 : Rule :=
  ⟨"市场监督管理、农业农村、卫生健康、粮食和储备、林业和草原、教育、工业和信息化、民政、生态环境、交通运输、商务等部门以及海关，", "本分句依上下文确定的适用主体", "", "互相通报获知的食品安全信息", .duty⟩
theorem rule_7eb974fe22eb_63 (e : Evidence) :
    review check_7eb974fe22eb_63 e = outcome check_7eb974fe22eb_63.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb974fe22eb_63.context = .yes ∧ e.party check_7eb974fe22eb_63.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb974fe22eb_63.action = .yes ∧ qualification check_7eb974fe22eb_63 e = .yes :=
  review_iff check_7eb974fe22eb_63 e
example : tests check_7eb974fe22eb_63 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十五条（节选）　遇有自然灾害、恶劣气象条件或者重大交通事故等严重影响高速公路交通安全的情形，采取其他措施难以保证交通安全时，公安机关交通管理部门可以实行交通管制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f1a263e830b_15 : Rule :=
  ⟨"遇有自然灾害、恶劣气象条件或者重大交通事故等严重影响高速公路交通安全的情形，采取其他措施难以保证交通安全时", "公安机关交通管理部门", "", "实行交通管制", .choice⟩
theorem rule_8f1a263e830b_15 (e : Evidence) :
    review check_8f1a263e830b_15 e = outcome check_8f1a263e830b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1a263e830b_15.context = .yes ∧ e.party check_8f1a263e830b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1a263e830b_15.action = .yes ∧ qualification check_8f1a263e830b_15 e = .yes :=
  review_iff check_8f1a263e830b_15 e
example : tests check_8f1a263e830b_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十一条（节选）　机动车运载超限的不可解体的物品，影响交通安全的，应当按照公安机关交通管理部门指定的时间、路线、速度行驶，悬挂明显标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f1a263e830b_21 : Rule :=
  ⟨"机动车运载超限的不可解体的物品，影响交通安全的，", "本分句依上下文确定的适用主体", "", "按照公安机关交通管理部门指定的时间、路线、速度行驶，悬挂明显标志", .duty⟩
theorem rule_8f1a263e830b_21 (e : Evidence) :
    review check_8f1a263e830b_21 e = outcome check_8f1a263e830b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1a263e830b_21.context = .yes ∧ e.party check_8f1a263e830b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1a263e830b_21.action = .yes ∧ qualification check_8f1a263e830b_21 e = .yes :=
  review_iff check_8f1a263e830b_21 e
example : tests check_8f1a263e830b_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十五条（节选）　执行交通治安管理、抢险救援等任务的警车、消防车、抢险救援车以及其他从事高速公路管理、养护活动的车辆和设备，可以使用应急车道；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f1a263e830b_25 : Rule :=
  ⟨"执行交通治安管理、抢险救援等任务的警车、消防车、抢险救援车以及其他从事高速公路管理、养护活动的车辆和设备，", "本分句依上下文确定的适用主体", "", "使用应急车道", .choice⟩
theorem rule_8f1a263e830b_25 (e : Evidence) :
    review check_8f1a263e830b_25 e = outcome check_8f1a263e830b_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f1a263e830b_25.context = .yes ∧ e.party check_8f1a263e830b_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f1a263e830b_25.action = .yes ∧ qualification check_8f1a263e830b_25 e = .yes :=
  review_iff check_8f1a263e830b_25 e
example : tests check_8f1a263e830b_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第十七条（节选）　在黑土地上开展秸秆离田作业的，应当采取科学有效措施，减少黑土损失。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_84b33b841b09_17 : Rule :=
  ⟨"在黑土地上开展秸秆离田作业的，", "本分句依上下文确定的适用主体", "", "采取科学有效措施，减少黑土损失", .duty⟩
theorem rule_84b33b841b09_17 (e : Evidence) :
    review check_84b33b841b09_17 e = outcome check_84b33b841b09_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_84b33b841b09_17.context = .yes ∧ e.party check_84b33b841b09_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_84b33b841b09_17.action = .yes ∧ qualification check_84b33b841b09_17 e = .yes :=
  review_iff check_84b33b841b09_17 e
example : tests check_84b33b841b09_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
