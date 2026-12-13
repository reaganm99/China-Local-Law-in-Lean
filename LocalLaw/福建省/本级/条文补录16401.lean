import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十二条（节选）　对周边已遭到破坏的景观、植被等应当责令相关责任人及时修复。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1a48c0d79d73_12 : Rule :=
  ⟨"对周边已遭到破坏的景观、植被等", "本分句依上下文确定的适用主体", "", "责令相关责任人及时修复", .duty⟩
theorem rule_1a48c0d79d73_12 (e : Evidence) :
    review check_1a48c0d79d73_12 e = outcome check_1a48c0d79d73_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a48c0d79d73_12.context = .yes ∧ e.party check_1a48c0d79d73_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a48c0d79d73_12.action = .yes ∧ qualification check_1a48c0d79d73_12 e = .yes :=
  review_iff check_1a48c0d79d73_12 e
example : tests check_1a48c0d79d73_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十六条（节选）　进入施工现场前应当进行查验，指定专人管理，定期进行检查、维修和保养，建立相应的资料档案，并按照国家规定及时报废。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88fe87251209_26 : Rule :=
  ⟨"进入施工现场前", "本分句依上下文确定的适用主体", "", "进行查验，指定专人管理，定期进行检查、维修和保养，建立相应的资料档案，并按照国家规定及时报废", .duty⟩
theorem rule_88fe87251209_26 (e : Evidence) :
    review check_88fe87251209_26 e = outcome check_88fe87251209_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_88fe87251209_26.context = .yes ∧ e.party check_88fe87251209_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88fe87251209_26.action = .yes ∧ qualification check_88fe87251209_26 e = .yes :=
  review_iff check_88fe87251209_26 e
example : tests check_88fe87251209_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十九条（节选）　法定检验检测技术机构对同一批次产品依法作出的检验、检测结论或者鉴定结果，有关行政机关应当直接采用。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88be323fca16_19 : Rule :=
  ⟨"法定检验检测技术机构对同一批次产品依法作出的检验、检测结论或者鉴定结果", "有关行政机关", "", "直接采用", .duty⟩
theorem rule_88be323fca16_19 (e : Evidence) :
    review check_88be323fca16_19 e = outcome check_88be323fca16_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_88be323fca16_19.context = .yes ∧ e.party check_88be323fca16_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88be323fca16_19.action = .yes ∧ qualification check_88be323fca16_19 e = .yes :=
  review_iff check_88be323fca16_19 e
example : tests check_88be323fca16_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第四十三条（节选）　监督检查部门可以将经营者公平竞争合规管理整改落实情况，作为认定经营者是否及时改正的依据。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_189e56389d61_43 : Rule :=
  ⟨"本条适用范围与共同条件", "监督检查部门", "", "将经营者公平竞争合规管理整改落实情况，作为认定经营者是否及时改正的依据", .choice⟩
theorem rule_189e56389d61_43 (e : Evidence) :
    review check_189e56389d61_43 e = outcome check_189e56389d61_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_189e56389d61_43.context = .yes ∧ e.party check_189e56389d61_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_189e56389d61_43.action = .yes ∧ qualification check_189e56389d61_43 e = .yes :=
  review_iff check_189e56389d61_43 e
example : tests check_189e56389d61_43 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十七条（节选）　禁止无证驾驶或者驾驶与准驾机型不符的实行牌证管理的自走式农业机械；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_258f51bbffcd_17 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "无证驾驶或者驾驶与准驾机型不符的实行牌证管理的自走式农业机械", .ban⟩
theorem rule_258f51bbffcd_17 (e : Evidence) :
    review check_258f51bbffcd_17 e = outcome check_258f51bbffcd_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_258f51bbffcd_17.context = .yes ∧ e.party check_258f51bbffcd_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_258f51bbffcd_17.action = .yes ∧ qualification check_258f51bbffcd_17 e = .yes :=
  review_iff check_258f51bbffcd_17 e
example : tests check_258f51bbffcd_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二十条（节选）　禁止在主要水系、饮用水水源保护区、风景名胜区，自然保护区的核心区和缓冲区，城镇居民区、文化教育科学研究区等人口集中区域和其他需要保护的区域及周边建设畜禽养殖场、养殖小区。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c793095b1b84_20 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在主要水系、饮用水水源保护区、风景名胜区，自然保护区的核心区和缓冲区，城镇居民区、文化教育科学研究区等人口集中区域和其他需要保护的区域及周边建设畜禽养殖场、养殖小区", .ban⟩
theorem rule_c793095b1b84_20 (e : Evidence) :
    review check_c793095b1b84_20 e = outcome check_c793095b1b84_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c793095b1b84_20.context = .yes ∧ e.party check_c793095b1b84_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c793095b1b84_20.action = .yes ∧ qualification check_c793095b1b84_20 e = .yes :=
  review_iff check_c793095b1b84_20 e
example : tests check_c793095b1b84_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文节选
第四条（节选）　村规民约不得与宪法、法律、法规和国家的政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_afb6a2c5458e_4 : Rule :=
  ⟨"村规民约", "本分句依上下文确定的适用主体", "", "与宪法、法律、法规和国家的政策相抵触", .ban⟩
theorem rule_afb6a2c5458e_4 (e : Evidence) :
    review check_afb6a2c5458e_4 e = outcome check_afb6a2c5458e_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_afb6a2c5458e_4.context = .yes ∧ e.party check_afb6a2c5458e_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afb6a2c5458e_4.action = .yes ∧ qualification check_afb6a2c5458e_4 e = .yes :=
  review_iff check_afb6a2c5458e_4 e
example : tests check_afb6a2c5458e_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第五条（节选）　其他各项规定的重大事项，可以由人大常委会根据实际情况适时安排听取报告。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_08c489470381_5 : Rule :=
  ⟨"其他各项规定的重大事项，", "本分句依上下文确定的适用主体", "", "由人大常委会根据实际情况适时安排听取报告", .choice⟩
theorem rule_08c489470381_5 (e : Evidence) :
    review check_08c489470381_5 e = outcome check_08c489470381_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_08c489470381_5.context = .yes ∧ e.party check_08c489470381_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08c489470381_5.action = .yes ∧ qualification check_08c489470381_5 e = .yes :=
  review_iff check_08c489470381_5 e
example : tests check_08c489470381_5 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十二条（节选）　国有企业因破产、兼并、资产重组或者股份改制等，需要处置划拨土地使用权的，应当向县级以上地方人民政府自然资源主管部门申请办理土地资产处置审批和土地评估报告备案手续;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a6764ba02342_32 : Rule :=
  ⟨"国有企业因破产、兼并、资产重组或者股份改制等，需要处置划拨土地使用权的，", "本分句依上下文确定的适用主体", "", "向县级以上地方人民政府自然资源主管部门申请办理土地资产处置审批和土地评估报告备案手续", .duty⟩
theorem rule_a6764ba02342_32 (e : Evidence) :
    review check_a6764ba02342_32 e = outcome check_a6764ba02342_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6764ba02342_32.context = .yes ∧ e.party check_a6764ba02342_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6764ba02342_32.action = .yes ∧ qualification check_a6764ba02342_32 e = .yes :=
  review_iff check_a6764ba02342_32 e
example : tests check_a6764ba02342_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十七条（节选）　居民区、学校、医疗机构、养老机构、疗养院等公共建设项目选址时，应当重点调查、分析项目所在地以及周边土壤对项目的环境影响，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6460a94dc013_17 : Rule :=
  ⟨"居民区、学校、医疗机构、养老机构、疗养院等公共建设项目选址时，", "本分句依上下文确定的适用主体", "", "重点调查、分析项目所在地以及周边土壤对项目的环境影响", .duty⟩
theorem rule_6460a94dc013_17 (e : Evidence) :
    review check_6460a94dc013_17 e = outcome check_6460a94dc013_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_17.context = .yes ∧ e.party check_6460a94dc013_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_17.action = .yes ∧ qualification check_6460a94dc013_17 e = .yes :=
  review_iff check_6460a94dc013_17 e
example : tests check_6460a94dc013_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十三条（节选）　禁止滥用、超范围使用除草剂。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6460a94dc013_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "滥用、超范围使用除草剂", .ban⟩
theorem rule_6460a94dc013_23 (e : Evidence) :
    review check_6460a94dc013_23 e = outcome check_6460a94dc013_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_23.context = .yes ∧ e.party check_6460a94dc013_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_23.action = .yes ∧ qualification check_6460a94dc013_23 e = .yes :=
  review_iff check_6460a94dc013_23 e
example : tests check_6460a94dc013_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四十九条（节选）　本条例第四十五条、第四十六条、第四十七条规定的行政处罚，可以由设区的市人民政府生态环境主管部门设立的派出机构以自己的名义依法实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6460a94dc013_49 : Rule :=
  ⟨"本条例第四十五条、第四十六条、第四十七条规定的行政处罚，", "本分句依上下文确定的适用主体", "", "由设区的市人民政府生态环境主管部门设立的派出机构以自己的名义依法实施", .choice⟩
theorem rule_6460a94dc013_49 (e : Evidence) :
    review check_6460a94dc013_49 e = outcome check_6460a94dc013_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_6460a94dc013_49.context = .yes ∧ e.party check_6460a94dc013_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6460a94dc013_49.action = .yes ∧ qualification check_6460a94dc013_49 e = .yes :=
  review_iff check_6460a94dc013_49 e
example : tests check_6460a94dc013_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十九条（节选）　公安机关对符合刑事和解条件的刑事案件和可以调解的治安案件，
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f21feb486e4_29 : Rule :=
  ⟨"公安机关对符合刑事和解条件的刑事案件和", "本分句依上下文确定的适用主体", "", "调解的治安案件", .choice⟩
theorem rule_9f21feb486e4_29 (e : Evidence) :
    review check_9f21feb486e4_29 e = outcome check_9f21feb486e4_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f21feb486e4_29.context = .yes ∧ e.party check_9f21feb486e4_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f21feb486e4_29.action = .yes ∧ qualification check_9f21feb486e4_29 e = .yes :=
  review_iff check_9f21feb486e4_29 e
example : tests check_9f21feb486e4_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十九条（节选）　拆除房屋或者其他建（构）筑物时应当设置围挡，采取持续加压喷淋等措施，抑制扬尘产生。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_451fcd34a361_49 : Rule :=
  ⟨"拆除房屋或者其他建（构）筑物时", "本分句依上下文确定的适用主体", "", "设置围挡，采取持续加压喷淋等措施，抑制扬尘产生", .duty⟩
theorem rule_451fcd34a361_49 (e : Evidence) :
    review check_451fcd34a361_49 e = outcome check_451fcd34a361_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_451fcd34a361_49.context = .yes ∧ e.party check_451fcd34a361_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_451fcd34a361_49.action = .yes ∧ qualification check_451fcd34a361_49 e = .yes :=
  review_iff check_451fcd34a361_49 e
example : tests check_451fcd34a361_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十三条（节选）　其无形资产转让，应当依法经管理组织或者议事决策机构集体研究决定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ac423f2b220e_53 : Rule :=
  ⟨"其无形资产转让，", "本分句依上下文确定的适用主体", "", "依法经管理组织或者议事决策机构集体研究决定", .duty⟩
theorem rule_ac423f2b220e_53 (e : Evidence) :
    review check_ac423f2b220e_53 e = outcome check_ac423f2b220e_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac423f2b220e_53.context = .yes ∧ e.party check_ac423f2b220e_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac423f2b220e_53.action = .yes ∧ qualification check_ac423f2b220e_53 e = .yes :=
  review_iff check_ac423f2b220e_53 e
example : tests check_ac423f2b220e_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第四十六条（节选）　该级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会根据本级代表资格审查委员会的报告，应当暂时停止其执行代表职务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79188b42c64e_46 : Rule :=
  ⟨"该级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会根据本级代表资格审查委员会的报告，", "本分句依上下文确定的适用主体", "", "暂时停止其执行代表职务", .duty⟩
theorem rule_79188b42c64e_46 (e : Evidence) :
    review check_79188b42c64e_46 e = outcome check_79188b42c64e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_79188b42c64e_46.context = .yes ∧ e.party check_79188b42c64e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79188b42c64e_46.action = .yes ∧ qualification check_79188b42c64e_46 e = .yes :=
  review_iff check_79188b42c64e_46 e
example : tests check_79188b42c64e_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第十九条（节选）　拆迁已落实侨房政策，但尚未退还使用权的华侨房屋，拆迁人应当与房屋所有权人依法签订补偿安置协议。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d876f5b6e0a_19 : Rule :=
  ⟨"拆迁已落实侨房政策，但尚未退还使用权的华侨房屋，拆迁人", "本分句依上下文确定的适用主体", "", "与房屋所有权人依法签订补偿安置协议", .duty⟩
theorem rule_1d876f5b6e0a_19 (e : Evidence) :
    review check_1d876f5b6e0a_19 e = outcome check_1d876f5b6e0a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d876f5b6e0a_19.context = .yes ∧ e.party check_1d876f5b6e0a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d876f5b6e0a_19.action = .yes ∧ qualification check_1d876f5b6e0a_19 e = .yes :=
  review_iff check_1d876f5b6e0a_19 e
example : tests check_1d876f5b6e0a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十三条（节选）　经营者对有瑕疵但不影响使用性能的商品，应当在消费者购买前告知并在购物凭证上注明。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_daa5c4dc28a9_23 : Rule :=
  ⟨"经营者对有瑕疵但不影响使用性能的商品，", "本分句依上下文确定的适用主体", "", "在消费者购买前告知并在购物凭证上注明", .duty⟩
theorem rule_daa5c4dc28a9_23 (e : Evidence) :
    review check_daa5c4dc28a9_23 e = outcome check_daa5c4dc28a9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_23.context = .yes ∧ e.party check_daa5c4dc28a9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_23.action = .yes ∧ qualification check_daa5c4dc28a9_23 e = .yes :=
  review_iff check_daa5c4dc28a9_23 e
example : tests check_daa5c4dc28a9_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第五十条（节选）　消费者权益保护委员会履行职责，应当合法、客观、公正，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_daa5c4dc28a9_50 : Rule :=
  ⟨"消费者权益保护委员会履行职责，", "本分句依上下文确定的适用主体", "", "合法、客观、公正", .duty⟩
theorem rule_daa5c4dc28a9_50 (e : Evidence) :
    review check_daa5c4dc28a9_50 e = outcome check_daa5c4dc28a9_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_daa5c4dc28a9_50.context = .yes ∧ e.party check_daa5c4dc28a9_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_daa5c4dc28a9_50.action = .yes ∧ qualification check_daa5c4dc28a9_50 e = .yes :=
  review_iff check_daa5c4dc28a9_50 e
example : tests check_daa5c4dc28a9_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十五条（节选）　开辟和调整城市公交线路或者站点，有关部门在审批时应当征求公安机关交通管理部门的意见，并向社会公布。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfc84faa2a5f_25 : Rule :=
  ⟨"开辟和调整城市公交线路或者站点，有关部门在审批时", "本分句依上下文确定的适用主体", "", "征求公安机关交通管理部门的意见，并向社会公布", .duty⟩
theorem rule_cfc84faa2a5f_25 (e : Evidence) :
    review check_cfc84faa2a5f_25 e = outcome check_cfc84faa2a5f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_25.context = .yes ∧ e.party check_cfc84faa2a5f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_25.action = .yes ∧ qualification check_cfc84faa2a5f_25 e = .yes :=
  review_iff check_cfc84faa2a5f_25 e
example : tests check_cfc84faa2a5f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十七条（节选）　城市公共汽车、客运出租汽车应当靠边按序单排进出停靠站（点），
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cfc84faa2a5f_37 : Rule :=
  ⟨"城市公共汽车、客运出租汽车", "本分句依上下文确定的适用主体", "", "靠边按序单排进出停靠站（点）", .duty⟩
theorem rule_cfc84faa2a5f_37 (e : Evidence) :
    review check_cfc84faa2a5f_37 e = outcome check_cfc84faa2a5f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_cfc84faa2a5f_37.context = .yes ∧ e.party check_cfc84faa2a5f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cfc84faa2a5f_37.action = .yes ∧ qualification check_cfc84faa2a5f_37 e = .yes :=
  review_iff check_cfc84faa2a5f_37 e
example : tests check_cfc84faa2a5f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十三条（节选）　禁止运输、仓储、快递或者商品交易等经营者以及网络平台、商品交易市场、餐饮场所等，为违反本办法的行为提供展示、交易、消费的条件、场所或者其他服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_428e7be28098_23 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "运输、仓储、快递或者商品交易等经营者以及网络平台、商品交易市场、餐饮场所等，为违反本办法的行为提供展示、交易、消费的条件、场所或者其他服务", .ban⟩
theorem rule_428e7be28098_23 (e : Evidence) :
    review check_428e7be28098_23 e = outcome check_428e7be28098_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_428e7be28098_23.context = .yes ∧ e.party check_428e7be28098_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_428e7be28098_23.action = .yes ∧ qualification check_428e7be28098_23 e = .yes :=
  review_iff check_428e7be28098_23 e
example : tests check_428e7be28098_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第四十条（节选）　公安机关接到报案后应当依法及时处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a6192947366f_40 : Rule :=
  ⟨"公安机关接到报案后", "本分句依上下文确定的适用主体", "", "依法及时处理", .duty⟩
theorem rule_a6192947366f_40 (e : Evidence) :
    review check_a6192947366f_40 e = outcome check_a6192947366f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6192947366f_40.context = .yes ∧ e.party check_a6192947366f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6192947366f_40.action = .yes ∧ qualification check_a6192947366f_40 e = .yes :=
  review_iff check_a6192947366f_40 e
example : tests check_a6192947366f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十三条（节选）　被选人得票数未过半数的，可以按规定的差额数以得票数多的作为正式候选人，组织另行选举。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0e1c11fbaba7_23 : Rule :=
  ⟨"被选人得票数未过半数的，", "本分句依上下文确定的适用主体", "", "按规定的差额数以得票数多的作为正式候选人，组织另行选举", .choice⟩
theorem rule_0e1c11fbaba7_23 (e : Evidence) :
    review check_0e1c11fbaba7_23 e = outcome check_0e1c11fbaba7_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e1c11fbaba7_23.context = .yes ∧ e.party check_0e1c11fbaba7_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e1c11fbaba7_23.action = .yes ∧ qualification check_0e1c11fbaba7_23 e = .yes :=
  review_iff check_0e1c11fbaba7_23 e
example : tests check_0e1c11fbaba7_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十七条（节选）　建筑幕墙设计工作年限届满后需要继续使用的，应当进行安全性鉴定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_acc8978a5a84_27 : Rule :=
  ⟨"建筑幕墙设计工作年限届满后需要继续使用的，", "本分句依上下文确定的适用主体", "", "进行安全性鉴定", .duty⟩
theorem rule_acc8978a5a84_27 (e : Evidence) :
    review check_acc8978a5a84_27 e = outcome check_acc8978a5a84_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_acc8978a5a84_27.context = .yes ∧ e.party check_acc8978a5a84_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acc8978a5a84_27.action = .yes ∧ qualification check_acc8978a5a84_27 e = .yes :=
  review_iff check_acc8978a5a84_27 e
example : tests check_acc8978a5a84_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第十条（节选）　捐赠协议规定用于境外支付的解汇，经当地外汇管理部门批准，可以保留现汇，在外汇指定银行开立账户。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7cdcbcab7822_10 : Rule :=
  ⟨"捐赠协议规定用于境外支付的解汇，经当地外汇管理部门批准，", "本分句依上下文确定的适用主体", "", "保留现汇，在外汇指定银行开立账户", .choice⟩
theorem rule_7cdcbcab7822_10 (e : Evidence) :
    review check_7cdcbcab7822_10 e = outcome check_7cdcbcab7822_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7cdcbcab7822_10.context = .yes ∧ e.party check_7cdcbcab7822_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7cdcbcab7822_10.action = .yes ∧ qualification check_7cdcbcab7822_10 e = .yes :=
  review_iff check_7cdcbcab7822_10 e
example : tests check_7cdcbcab7822_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当对未成年人的交通出行、户外活动给予安全保护措施，避免未成年人发生交通事故、溺水、走失、动物伤害以及其他意外事故。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db4030f7699c_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "对未成年人的交通出行、户外活动给予安全保护措施，避免未成年人发生交通事故、溺水、走失、动物伤害以及其他意外事故", .duty⟩
theorem rule_db4030f7699c_13 (e : Evidence) :
    review check_db4030f7699c_13 e = outcome check_db4030f7699c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_db4030f7699c_13.context = .yes ∧ e.party check_db4030f7699c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db4030f7699c_13.action = .yes ∧ qualification check_db4030f7699c_13 e = .yes :=
  review_iff check_db4030f7699c_13 e
example : tests check_db4030f7699c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十三条（节选）　点播影院、足浴店等非住宿经营场所的经营者，不得留宿未成年人，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db4030f7699c_33 : Rule :=
  ⟨"点播影院、足浴店等非住宿经营场所的经营者，", "本分句依上下文确定的适用主体", "", "留宿未成年人", .ban⟩
theorem rule_db4030f7699c_33 (e : Evidence) :
    review check_db4030f7699c_33 e = outcome check_db4030f7699c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_db4030f7699c_33.context = .yes ∧ e.party check_db4030f7699c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db4030f7699c_33.action = .yes ∧ qualification check_db4030f7699c_33 e = .yes :=
  review_iff check_db4030f7699c_33 e
example : tests check_db4030f7699c_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十九条（节选）　未经批准，雇佣外来劳动力进入保护区的，由保护区管理机构责令其限期离开，对雇主予以批评教育，可以并处100元至1000元罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8c2a5e439b99_39 : Rule :=
  ⟨"未经批准，雇佣外来劳动力进入保护区的，由保护区管理机构责令其限期离开，对雇主予以批评教育，", "本分句依上下文确定的适用主体", "", "并处100元至1000元罚款", .choice⟩
theorem rule_8c2a5e439b99_39 (e : Evidence) :
    review check_8c2a5e439b99_39 e = outcome check_8c2a5e439b99_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c2a5e439b99_39.context = .yes ∧ e.party check_8c2a5e439b99_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c2a5e439b99_39.action = .yes ∧ qualification check_8c2a5e439b99_39 e = .yes :=
  review_iff check_8c2a5e439b99_39 e
example : tests check_8c2a5e439b99_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第二十一条（节选）　严禁擅自采伐公益林。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16e65e9f344c_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "擅自采伐公益林", .ban⟩
theorem rule_16e65e9f344c_21 (e : Evidence) :
    review check_16e65e9f344c_21 e = outcome check_16e65e9f344c_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_21.context = .yes ∧ e.party check_16e65e9f344c_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_21.action = .yes ∧ qualification check_16e65e9f344c_21 e = .yes :=
  review_iff check_16e65e9f344c_21 e
example : tests check_16e65e9f344c_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十条（节选）　毁林筑坟或者进入封山育林区挖笋、采脂、采石、挖土、砍柴、放牧致使林木受到毁坏的，依法赔偿损失，补种毁坏株数一倍至三倍的林木，可以并处毁坏林木价值一倍至五倍的罚款。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16e65e9f344c_40 : Rule :=
  ⟨"毁林筑坟或者进入封山育林区挖笋、采脂、采石、挖土、砍柴、放牧致使林木受到毁坏的，依法赔偿损失，补种毁坏株数一倍至三倍的林木，", "本分句依上下文确定的适用主体", "", "并处毁坏林木价值一倍至五倍的罚款", .choice⟩
theorem rule_16e65e9f344c_40 (e : Evidence) :
    review check_16e65e9f344c_40 e = outcome check_16e65e9f344c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_16e65e9f344c_40.context = .yes ∧ e.party check_16e65e9f344c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16e65e9f344c_40.action = .yes ∧ qualification check_16e65e9f344c_40 e = .yes :=
  review_iff check_16e65e9f344c_40 e
example : tests check_16e65e9f344c_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十六条（节选）　在武夷山自然保护区内，禁止引进外来种子、苗木和野生动植物物种。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bc4ca759e9e_26 : Rule :=
  ⟨"在武夷山自然保护区内，", "本分句依上下文确定的适用主体", "", "引进外来种子、苗木和野生动植物物种", .ban⟩
theorem rule_0bc4ca759e9e_26 (e : Evidence) :
    review check_0bc4ca759e9e_26 e = outcome check_0bc4ca759e9e_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bc4ca759e9e_26.context = .yes ∧ e.party check_0bc4ca759e9e_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bc4ca759e9e_26.action = .yes ∧ qualification check_0bc4ca759e9e_26 e = .yes :=
  review_iff check_0bc4ca759e9e_26 e
example : tests check_0bc4ca759e9e_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第二十一条（节选）　金融机构在授信、信贷管理、风控管理、服务收费等方面应当平等对待民营经济组织，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7598e0f34fdd_21 : Rule :=
  ⟨"金融机构在授信、信贷管理、风控管理、服务收费等方面", "本分句依上下文确定的适用主体", "", "平等对待民营经济组织", .duty⟩
theorem rule_7598e0f34fdd_21 (e : Evidence) :
    review check_7598e0f34fdd_21 e = outcome check_7598e0f34fdd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_7598e0f34fdd_21.context = .yes ∧ e.party check_7598e0f34fdd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7598e0f34fdd_21.action = .yes ∧ qualification check_7598e0f34fdd_21 e = .yes :=
  review_iff check_7598e0f34fdd_21 e
example : tests check_7598e0f34fdd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十五条（节选）　未经竣工验收或者竣工验收不合格的，不得交付使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3ff2f7382de5_25 : Rule :=
  ⟨"未经竣工验收或者竣工验收不合格的，", "本分句依上下文确定的适用主体", "", "交付使用", .ban⟩
theorem rule_3ff2f7382de5_25 (e : Evidence) :
    review check_3ff2f7382de5_25 e = outcome check_3ff2f7382de5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3ff2f7382de5_25.context = .yes ∧ e.party check_3ff2f7382de5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3ff2f7382de5_25.action = .yes ∧ qualification check_3ff2f7382de5_25 e = .yes :=
  review_iff check_3ff2f7382de5_25 e
example : tests check_3ff2f7382de5_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第二十六条（节选）　在湿地内从事生产经营、旅游、科研教育等活动，应当符合湿地保护规划，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_34bc449f8e32_26 : Rule :=
  ⟨"在湿地内从事生产经营、旅游、科研教育等活动，", "本分句依上下文确定的适用主体", "", "符合湿地保护规划", .duty⟩
theorem rule_34bc449f8e32_26 (e : Evidence) :
    review check_34bc449f8e32_26 e = outcome check_34bc449f8e32_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_34bc449f8e32_26.context = .yes ∧ e.party check_34bc449f8e32_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34bc449f8e32_26.action = .yes ∧ qualification check_34bc449f8e32_26 e = .yes :=
  review_iff check_34bc449f8e32_26 e
example : tests check_34bc449f8e32_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第五条（节选）　任何单位和个人在特种行业、公共场所活动，必须遵守法律、法规，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c4cdc9040c4a_5 : Rule :=
  ⟨"任何单位和个人在特种行业、公共场所活动，", "本分句依上下文确定的适用主体", "", "遵守法律、法规", .duty⟩
theorem rule_c4cdc9040c4a_5 (e : Evidence) :
    review check_c4cdc9040c4a_5 e = outcome check_c4cdc9040c4a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_5.context = .yes ∧ e.party check_c4cdc9040c4a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_5.action = .yes ∧ qualification check_c4cdc9040c4a_5 e = .yes :=
  review_iff check_c4cdc9040c4a_5 e
example : tests check_c4cdc9040c4a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十八条（节选）　不出示证件的，被检查单位有权拒绝检查，并可向有关部门举报。
单独分句中的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c4cdc9040c4a_18 : Rule :=
  ⟨"不出示证件的", "被检查单位", "", "拒绝检查，并可向有关部门举报", .right⟩
theorem rule_c4cdc9040c4a_18 (e : Evidence) :
    review check_c4cdc9040c4a_18 e = outcome check_c4cdc9040c4a_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4cdc9040c4a_18.context = .yes ∧ e.party check_c4cdc9040c4a_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4cdc9040c4a_18.action = .yes ∧ qualification check_c4cdc9040c4a_18 e = .yes :=
  review_iff check_c4cdc9040c4a_18 e
example : tests check_c4cdc9040c4a_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十九条（节选）　医疗机构或者县级以上地方人民政府卫生健康主管部门指定的机构，应当在规定的时限内对符合本条例第十八条规定的个人办理用血免费手续。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_87af5dab2e76_19 : Rule :=
  ⟨"医疗机构或者县级以上地方人民政府卫生健康主管部门指定的机构，", "本分句依上下文确定的适用主体", "", "在规定的时限内对符合本条例第十八条规定的个人办理用血免费手续", .duty⟩
theorem rule_87af5dab2e76_19 (e : Evidence) :
    review check_87af5dab2e76_19 e = outcome check_87af5dab2e76_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_87af5dab2e76_19.context = .yes ∧ e.party check_87af5dab2e76_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87af5dab2e76_19.action = .yes ∧ qualification check_87af5dab2e76_19 e = .yes :=
  review_iff check_87af5dab2e76_19 e
example : tests check_87af5dab2e76_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第四十九条（节选）　禁止在高考、中考期间考点周围区域内进行产生环境噪声的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_476cf185ee3b_49 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在高考、中考期间考点周围区域内进行产生环境噪声的活动", .ban⟩
theorem rule_476cf185ee3b_49 (e : Evidence) :
    review check_476cf185ee3b_49 e = outcome check_476cf185ee3b_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_476cf185ee3b_49.context = .yes ∧ e.party check_476cf185ee3b_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476cf185ee3b_49.action = .yes ∧ qualification check_476cf185ee3b_49 e = .yes :=
  review_iff check_476cf185ee3b_49 e
example : tests check_476cf185ee3b_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十五条（节选）　禁止在电信设施上搭挂物品、拴牲口以及实施其他危及电信设施安全的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fdf5f53d1ffe_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在电信设施上搭挂物品、拴牲口以及实施其他危及电信设施安全的行为", .ban⟩
theorem rule_fdf5f53d1ffe_25 (e : Evidence) :
    review check_fdf5f53d1ffe_25 e = outcome check_fdf5f53d1ffe_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdf5f53d1ffe_25.context = .yes ∧ e.party check_fdf5f53d1ffe_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdf5f53d1ffe_25.action = .yes ∧ qualification check_fdf5f53d1ffe_25 e = .yes :=
  review_iff check_fdf5f53d1ffe_25 e
example : tests check_fdf5f53d1ffe_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第三十九条（节选）　未取得风景名胜区项目经营权的单位和个人，不得在风景名胜区从事经营活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_73e408255b19_39 : Rule :=
  ⟨"未取得风景名胜区项目经营权的单位和个人，", "本分句依上下文确定的适用主体", "", "在风景名胜区从事经营活动", .ban⟩
theorem rule_73e408255b19_39 (e : Evidence) :
    review check_73e408255b19_39 e = outcome check_73e408255b19_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_73e408255b19_39.context = .yes ∧ e.party check_73e408255b19_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73e408255b19_39.action = .yes ∧ qualification check_73e408255b19_39 e = .yes :=
  review_iff check_73e408255b19_39 e
example : tests check_73e408255b19_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第一百一十六条（节选）　食品生产经营者被吊销许可证、登记证书或者注销信息登记公示卡，其负责人、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内不得申请食品生产经营许可或者食品生产加工小作坊、小餐饮、食品摊贩登记，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_13c31f72871c_116 : Rule :=
  ⟨"食品生产经营者被吊销许可证、登记证书或者注销信息登记公示卡，其负责人、直接负责的主管人员和其他直接责任人员，自处罚决定作出之日起五年内", "本分句依上下文确定的适用主体", "", "申请食品生产经营许可或者食品生产加工小作坊、小餐饮、食品摊贩登记", .ban⟩
theorem rule_13c31f72871c_116 (e : Evidence) :
    review check_13c31f72871c_116 e = outcome check_13c31f72871c_116.mode true ↔ e.sameEvent = true ∧
    e.applies check_13c31f72871c_116.context = .yes ∧ e.party check_13c31f72871c_116.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_13c31f72871c_116.action = .yes ∧ qualification check_13c31f72871c_116 e = .yes :=
  review_iff check_13c31f72871c_116 e
example : tests check_13c31f72871c_116 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
