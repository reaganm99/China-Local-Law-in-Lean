import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第八条（节选）　公安派出所对手续齐全的申领暂住证者，应当在当日内办理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_97a24fc89460_8 : Rule :=
  ⟨"公安派出所对手续齐全的申领暂住证者，", "本分句依上下文确定的适用主体", "", "在当日内办理", .duty⟩
theorem rule_97a24fc89460_8 (e : Evidence) :
    review check_97a24fc89460_8 e = outcome check_97a24fc89460_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_97a24fc89460_8.context = .yes ∧ e.party check_97a24fc89460_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97a24fc89460_8.action = .yes ∧ qualification check_97a24fc89460_8 e = .yes :=
  review_iff check_97a24fc89460_8 e
example : tests check_97a24fc89460_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十九条（节选）　住宿经营者在其经营场所向未成年人提供电子游戏设备或者互联网游戏服务，应当符合国家和本省有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdb00678f43a_29 : Rule :=
  ⟨"住宿经营者在其经营场所向未成年人提供电子游戏设备或者互联网游戏服务，", "本分句依上下文确定的适用主体", "", "符合国家和本省有关规定", .duty⟩
theorem rule_fdb00678f43a_29 (e : Evidence) :
    review check_fdb00678f43a_29 e = outcome check_fdb00678f43a_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_29.context = .yes ∧ e.party check_fdb00678f43a_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_29.action = .yes ∧ qualification check_fdb00678f43a_29 e = .yes :=
  review_iff check_fdb00678f43a_29 e
example : tests check_fdb00678f43a_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第四十五条（节选）　教育、文化和旅游、市场监管、药品监管等部门应当加强对学校、幼儿园和未成年人集中活动场所食品、药品、玩具、用具和游戏游艺设备、游乐设施等的监督检查，依法查处不符合国家或者行业标准的产品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdb00678f43a_45 : Rule :=
  ⟨"教育、文化和旅游、市场监管、药品监管等部门", "教育、文化和旅游、市场监管、药品监管等部门", "", "加强对学校、幼儿园和未成年人集中活动场所食品、药品、玩具、用具和游戏游艺设备、游乐设施等的监督检查，依法查处不符合国家或者行业标准的产品", .duty⟩
theorem rule_fdb00678f43a_45 (e : Evidence) :
    review check_fdb00678f43a_45 e = outcome check_fdb00678f43a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdb00678f43a_45.context = .yes ∧ e.party check_fdb00678f43a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdb00678f43a_45.action = .yes ∧ qualification check_fdb00678f43a_45 e = .yes :=
  review_iff check_fdb00678f43a_45 e
example : tests check_fdb00678f43a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十七条（节选）　设区的市人民政府标准化行政主管部门违法制定市地方标准的，应当及时改正；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e1751eec006a_47 : Rule :=
  ⟨"设区的市人民政府标准化行政主管部门违法制定市地方标准的，", "本分句依上下文确定的适用主体", "", "及时改正", .duty⟩
theorem rule_e1751eec006a_47 (e : Evidence) :
    review check_e1751eec006a_47 e = outcome check_e1751eec006a_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1751eec006a_47.context = .yes ∧ e.party check_e1751eec006a_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1751eec006a_47.action = .yes ∧ qualification check_e1751eec006a_47 e = .yes :=
  review_iff check_e1751eec006a_47 e
example : tests check_e1751eec006a_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第十八条（节选）　属于县级国家档案馆接收范围的档案，应当自档案形成之日起满十年即向有关的县级国家档案馆移交。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_072672fd3846_18 : Rule :=
  ⟨"属于县级国家档案馆接收范围的档案，", "本分句依上下文确定的适用主体", "", "自档案形成之日起满十年即向有关的县级国家档案馆移交", .duty⟩
theorem rule_072672fd3846_18 (e : Evidence) :
    review check_072672fd3846_18 e = outcome check_072672fd3846_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_072672fd3846_18.context = .yes ∧ e.party check_072672fd3846_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_072672fd3846_18.action = .yes ∧ qualification check_072672fd3846_18 e = .yes :=
  review_iff check_072672fd3846_18 e
example : tests check_072672fd3846_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第十四条（节选）　建立森林火灾专业、半专业扑救队伍的单位应当为其队员办理人身意外伤害保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af5eaa2da33e_14 : Rule :=
  ⟨"建立森林火灾专业、半专业扑救队伍的单位", "建立森林火灾专业、半专业扑救队伍的单位", "", "为其队员办理人身意外伤害保险", .duty⟩
theorem rule_af5eaa2da33e_14 (e : Evidence) :
    review check_af5eaa2da33e_14 e = outcome check_af5eaa2da33e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5eaa2da33e_14.context = .yes ∧ e.party check_af5eaa2da33e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5eaa2da33e_14.action = .yes ∧ qualification check_af5eaa2da33e_14 e = .yes :=
  review_iff check_af5eaa2da33e_14 e
example : tests check_af5eaa2da33e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十五条（节选）　扑救森林火灾，有关部门应当做好气象预报、交通运输、通讯联络、灾民安置、治安管理和物资供应、医疗救护等工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af5eaa2da33e_35 : Rule :=
  ⟨"扑救森林火灾", "有关部门", "", "做好气象预报、交通运输、通讯联络、灾民安置、治安管理和物资供应、医疗救护等工作", .duty⟩
theorem rule_af5eaa2da33e_35 (e : Evidence) :
    review check_af5eaa2da33e_35 e = outcome check_af5eaa2da33e_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5eaa2da33e_35.context = .yes ∧ e.party check_af5eaa2da33e_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5eaa2da33e_35.action = .yes ∧ qualification check_af5eaa2da33e_35 e = .yes :=
  review_iff check_af5eaa2da33e_35 e
example : tests check_af5eaa2da33e_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第九条（节选）　补充名单应协商确定，不得重复。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dfc8830a085_9 : Rule :=
  ⟨"补充名单应协商确定，", "本分句依上下文确定的适用主体", "", "重复", .ban⟩
theorem rule_1dfc8830a085_9 (e : Evidence) :
    review check_1dfc8830a085_9 e = outcome check_1dfc8830a085_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dfc8830a085_9.context = .yes ∧ e.party check_1dfc8830a085_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dfc8830a085_9.action = .yes ∧ qualification check_1dfc8830a085_9 e = .yes :=
  review_iff check_1dfc8830a085_9 e
example : tests check_1dfc8830a085_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第十二条（节选）　如因特殊情况需要运出疫区的，必须报经省农业、林业行政主管部门批准；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1dfc8830a085_12 : Rule :=
  ⟨"如因特殊情况需要运出疫区的，", "本分句依上下文确定的适用主体", "", "报经省农业、林业行政主管部门批准", .duty⟩
theorem rule_1dfc8830a085_12 (e : Evidence) :
    review check_1dfc8830a085_12 e = outcome check_1dfc8830a085_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dfc8830a085_12.context = .yes ∧ e.party check_1dfc8830a085_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dfc8830a085_12.action = .yes ∧ qualification check_1dfc8830a085_12 e = .yes :=
  review_iff check_1dfc8830a085_12 e
example : tests check_1dfc8830a085_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第十一条（节选）　安葬骨灰的单人或双人合葬墓穴占地面积不得超过一平方米；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_64bafba1d763_11 : Rule :=
  ⟨"安葬骨灰的单人或双人合葬墓穴占地面积", "本分句依上下文确定的适用主体", "", "超过一平方米", .ban⟩
theorem rule_64bafba1d763_11 (e : Evidence) :
    review check_64bafba1d763_11 e = outcome check_64bafba1d763_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_64bafba1d763_11.context = .yes ∧ e.party check_64bafba1d763_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64bafba1d763_11.action = .yes ∧ qualification check_64bafba1d763_11 e = .yes :=
  review_iff check_64bafba1d763_11 e
example : tests check_64bafba1d763_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第十八条（节选）　航空运输企业以及其他驻场单位应当按照各自的职责共同保障机场的安全和运营并承担相应的安全责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f52c375c26f_18 : Rule :=
  ⟨"航空运输企业以及其他驻场单位", "航空运输企业以及其他驻场单位", "", "按照各自的职责共同保障机场的安全和运营并承担相应的安全责任", .duty⟩
theorem rule_4f52c375c26f_18 (e : Evidence) :
    review check_4f52c375c26f_18 e = outcome check_4f52c375c26f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f52c375c26f_18.context = .yes ∧ e.party check_4f52c375c26f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f52c375c26f_18.action = .yes ∧ qualification check_4f52c375c26f_18 e = .yes :=
  review_iff check_4f52c375c26f_18 e
example : tests check_4f52c375c26f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十四条（节选）　各级气象台站应当做好人工影响天气作业所需的各项气象保障工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_62eec632d8a4_24 : Rule :=
  ⟨"各级气象台站", "本分句依上下文确定的适用主体", "", "做好人工影响天气作业所需的各项气象保障工作", .duty⟩
theorem rule_62eec632d8a4_24 (e : Evidence) :
    review check_62eec632d8a4_24 e = outcome check_62eec632d8a4_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_62eec632d8a4_24.context = .yes ∧ e.party check_62eec632d8a4_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62eec632d8a4_24.action = .yes ∧ qualification check_62eec632d8a4_24 e = .yes :=
  review_iff check_62eec632d8a4_24 e
example : tests check_62eec632d8a4_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第十八条（节选）　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c040931188e8_18 : Rule :=
  ⟨"各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_c040931188e8_18 (e : Evidence) :
    review check_c040931188e8_18 e = outcome check_c040931188e8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c040931188e8_18.context = .yes ∧ e.party check_c040931188e8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c040931188e8_18.action = .yes ∧ qualification check_c040931188e8_18 e = .yes :=
  review_iff check_c040931188e8_18 e
example : tests check_c040931188e8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第二十条（节选）　政府投资建设的水利工程供水经营权、景区经营权、水面生态养殖和消落区种植经营权以及供水、水力发电等经营性资产，可以依法通过公共资源交易平台挂牌出让。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f39e607db339_20 : Rule :=
  ⟨"政府投资建设的水利工程供水经营权、景区经营权、水面生态养殖和消落区种植经营权以及供水、水力发电等经营性资产，", "本分句依上下文确定的适用主体", "依法", "通过公共资源交易平台挂牌出让", .choice⟩
theorem rule_f39e607db339_20 (e : Evidence) :
    review check_f39e607db339_20 e = outcome check_f39e607db339_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f39e607db339_20.context = .yes ∧ e.party check_f39e607db339_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f39e607db339_20.action = .yes ∧ qualification check_f39e607db339_20 e = .yes :=
  review_iff check_f39e607db339_20 e
example : tests check_f39e607db339_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十四条（节选）　广播、电视、报纸、网络等新闻媒体，应当按照国家有关规定和防汛抗旱的要求，及时播发、刊登水文情报预报信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_458597ad7836_14 : Rule :=
  ⟨"广播、电视、报纸、网络等新闻媒体，", "本分句依上下文确定的适用主体", "", "按照国家有关规定和防汛抗旱的要求，及时播发、刊登水文情报预报信息", .duty⟩
theorem rule_458597ad7836_14 (e : Evidence) :
    review check_458597ad7836_14 e = outcome check_458597ad7836_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_458597ad7836_14.context = .yes ∧ e.party check_458597ad7836_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_458597ad7836_14.action = .yes ∧ qualification check_458597ad7836_14 e = .yes :=
  review_iff check_458597ad7836_14 e
example : tests check_458597ad7836_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十五条（节选）　排放水污染物，不得超过国家或者省规定的水污染物排放标准以及重点水污染物排放总量控制指标。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59572cad7cb7_15 : Rule :=
  ⟨"排放水污染物，", "本分句依上下文确定的适用主体", "", "超过国家或者省规定的水污染物排放标准以及重点水污染物排放总量控制指标", .ban⟩
theorem rule_59572cad7cb7_15 (e : Evidence) :
    review check_59572cad7cb7_15 e = outcome check_59572cad7cb7_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_15.context = .yes ∧ e.party check_59572cad7cb7_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_15.action = .yes ∧ qualification check_59572cad7cb7_15 e = .yes :=
  review_iff check_59572cad7cb7_15 e
example : tests check_59572cad7cb7_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第三十七条（节选）　医疗污水应当按照有关法律、法规的规定处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59572cad7cb7_37 : Rule :=
  ⟨"医疗污水", "本分句依上下文确定的适用主体", "", "按照有关法律、法规的规定处理", .duty⟩
theorem rule_59572cad7cb7_37 (e : Evidence) :
    review check_59572cad7cb7_37 e = outcome check_59572cad7cb7_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_37.context = .yes ∧ e.party check_59572cad7cb7_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_37.action = .yes ∧ qualification check_59572cad7cb7_37 e = .yes :=
  review_iff check_59572cad7cb7_37 e
example : tests check_59572cad7cb7_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十九条（节选）　可能发生水污染事故的企业事业单位，应当依法制定水污染事故应急预案，做好应急准备，并定期进行演练。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_59572cad7cb7_69 : Rule :=
  ⟨"可能发生水污染事故的企业事业单位，", "本分句依上下文确定的适用主体", "依法", "制定水污染事故应急预案，做好应急准备，并定期进行演练", .duty⟩
theorem rule_59572cad7cb7_69 (e : Evidence) :
    review check_59572cad7cb7_69 e = outcome check_59572cad7cb7_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_59572cad7cb7_69.context = .yes ∧ e.party check_59572cad7cb7_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59572cad7cb7_69.action = .yes ∧ qualification check_59572cad7cb7_69 e = .yes :=
  review_iff check_59572cad7cb7_69 e
example : tests check_59572cad7cb7_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第十二条（节选）　交通运输综合执法机构和公安机关交通管理部门可以在高速公路出入口、停车区、服务区以及普通公路超限超载运输行为多发路段，对货运车辆开展流动检测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_980af972a570_12 : Rule :=
  ⟨"交通运输综合执法机构和公安机关交通管理部门", "交通运输综合执法机构和公安机关交通管理部门", "", "在高速公路出入口、停车区、服务区以及普通公路超限超载运输行为多发路段，对货运车辆开展流动检测", .choice⟩
theorem rule_980af972a570_12 (e : Evidence) :
    review check_980af972a570_12 e = outcome check_980af972a570_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_980af972a570_12.context = .yes ∧ e.party check_980af972a570_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_980af972a570_12.action = .yes ∧ qualification check_980af972a570_12 e = .yes :=
  review_iff check_980af972a570_12 e
example : tests check_980af972a570_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十五条（节选）　强制医疗案件的被申请人或者被告人没有委托诉讼代理人的，人民法院应当通知法律援助机构指派律师为其提供法律援助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72ee10df47e5_15 : Rule :=
  ⟨"强制医疗案件的被申请人或者被告人没有委托诉讼代理人的", "人民法院", "", "通知法律援助机构指派律师为其提供法律援助", .duty⟩
theorem rule_72ee10df47e5_15 (e : Evidence) :
    review check_72ee10df47e5_15 e = outcome check_72ee10df47e5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_72ee10df47e5_15.context = .yes ∧ e.party check_72ee10df47e5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72ee10df47e5_15.action = .yes ∧ qualification check_72ee10df47e5_15 e = .yes :=
  review_iff check_72ee10df47e5_15 e
example : tests check_72ee10df47e5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第二十六条（节选）　法律援助机构收到通知后，应当在三日内指派律师并通知人民法院、人民检察院、公安机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72ee10df47e5_26 : Rule :=
  ⟨"法律援助机构收到通知后，", "本分句依上下文确定的适用主体", "", "在三日内指派律师并通知人民法院、人民检察院、公安机关", .duty⟩
theorem rule_72ee10df47e5_26 (e : Evidence) :
    review check_72ee10df47e5_26 e = outcome check_72ee10df47e5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_72ee10df47e5_26.context = .yes ∧ e.party check_72ee10df47e5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72ee10df47e5_26.action = .yes ∧ qualification check_72ee10df47e5_26 e = .yes :=
  review_iff check_72ee10df47e5_26 e
example : tests check_72ee10df47e5_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第三十一条（节选）　测绘成果应当依法实行汇交制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d56befcd458_31 : Rule :=
  ⟨"测绘成果", "本分句依上下文确定的适用主体", "依法", "实行汇交制度", .duty⟩
theorem rule_8d56befcd458_31 (e : Evidence) :
    review check_8d56befcd458_31 e = outcome check_8d56befcd458_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d56befcd458_31.context = .yes ∧ e.party check_8d56befcd458_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d56befcd458_31.action = .yes ∧ qualification check_8d56befcd458_31 e = .yes :=
  review_iff check_8d56befcd458_31 e
example : tests check_8d56befcd458_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第八条（节选）　每年11月9日为全省消防日，各级人民政府及其有关部门、各单位应当采取多种形式开展消防宣传教育、消防演练等活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61207ddad50_8 : Rule :=
  ⟨"每年11月9日为全省消防日", "各级人民政府及其有关部门、各单位", "", "采取多种形式开展消防宣传教育、消防演练等活动", .duty⟩
theorem rule_c61207ddad50_8 (e : Evidence) :
    review check_c61207ddad50_8 e = outcome check_c61207ddad50_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_8.context = .yes ∧ e.party check_c61207ddad50_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_8.action = .yes ∧ qualification check_c61207ddad50_8 e = .yes :=
  review_iff check_c61207ddad50_8 e
example : tests check_c61207ddad50_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第十三条（节选）　单位的主要负责人是本单位的消防安全责任人，应当对本单位的消防安全全面负责。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61207ddad50_13 : Rule :=
  ⟨"单位的主要负责人是本单位的消防安全责任人，", "本分句依上下文确定的适用主体", "", "对本单位的消防安全全面负责", .duty⟩
theorem rule_c61207ddad50_13 (e : Evidence) :
    review check_c61207ddad50_13 e = outcome check_c61207ddad50_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_13.context = .yes ∧ e.party check_c61207ddad50_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_13.action = .yes ∧ qualification check_c61207ddad50_13 e = .yes :=
  review_iff check_c61207ddad50_13 e
example : tests check_c61207ddad50_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二十一条（节选）　省辖市人民政府应当根据城市发展的实际情况，对城中村既有建筑物采取相应的消防安全措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61207ddad50_21 : Rule :=
  ⟨"省辖市人民政府", "省辖市人民政府", "", "根据城市发展的实际情况，对城中村既有建筑物采取相应的消防安全措施", .duty⟩
theorem rule_c61207ddad50_21 (e : Evidence) :
    review check_c61207ddad50_21 e = outcome check_c61207ddad50_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_21.context = .yes ∧ e.party check_c61207ddad50_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_21.action = .yes ∧ qualification check_c61207ddad50_21 e = .yes :=
  review_iff check_c61207ddad50_21 e
example : tests check_c61207ddad50_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第三十三条（节选）　因施工等特殊情况需要使用明火作业的，应当经单位消防安全责任人或管理人批准，采取相应的消防安全措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61207ddad50_33 : Rule :=
  ⟨"因施工等特殊情况需要使用明火作业的，", "本分句依上下文确定的适用主体", "", "经单位消防安全责任人或管理人批准，采取相应的消防安全措施", .duty⟩
theorem rule_c61207ddad50_33 (e : Evidence) :
    review check_c61207ddad50_33 e = outcome check_c61207ddad50_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_33.context = .yes ∧ e.party check_c61207ddad50_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_33.action = .yes ∧ qualification check_c61207ddad50_33 e = .yes :=
  review_iff check_c61207ddad50_33 e
example : tests check_c61207ddad50_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六十条（节选）　公安机关消防机构对消防监督检查的结果，可以通过适当方式向社会公告；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c61207ddad50_60 : Rule :=
  ⟨"公安机关消防机构对消防监督检查的结果，", "本分句依上下文确定的适用主体", "", "通过适当方式向社会公告", .choice⟩
theorem rule_c61207ddad50_60 (e : Evidence) :
    review check_c61207ddad50_60 e = outcome check_c61207ddad50_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_c61207ddad50_60.context = .yes ∧ e.party check_c61207ddad50_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c61207ddad50_60.action = .yes ∧ qualification check_c61207ddad50_60 e = .yes :=
  review_iff check_c61207ddad50_60 e
example : tests check_c61207ddad50_60 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三十五条（节选）　黄河湿地候鸟越冬期间，省人民政府林业、公安等部门和沿黄河区域人民政府，应当开展多种形式的候鸟保护宣传活动，加强候鸟保护，依法打击猎捕候鸟和破坏候鸟生存环境的违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_759913f3cad4_35 : Rule :=
  ⟨"黄河湿地候鸟越冬期间，省人民政府林业、公安等部门和沿黄河区域人民政府，", "本分句依上下文确定的适用主体", "", "开展多种形式的候鸟保护宣传活动，加强候鸟保护，依法打击猎捕候鸟和破坏候鸟生存环境的违法行为", .duty⟩
theorem rule_759913f3cad4_35 (e : Evidence) :
    review check_759913f3cad4_35 e = outcome check_759913f3cad4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_759913f3cad4_35.context = .yes ∧ e.party check_759913f3cad4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_759913f3cad4_35.action = .yes ∧ qualification check_759913f3cad4_35 e = .yes :=
  review_iff check_759913f3cad4_35 e
example : tests check_759913f3cad4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十条（节选）　烟草专卖行政主管部门或者烟草专卖行政主管部门会同有关部门，可以在车站、机场、港口、物流寄递等场所，对涉嫌非法运输烟草专卖品的活动依法进行检查，维护烟草专卖品市场秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c80d7d012819_30 : Rule :=
  ⟨"烟草专卖行政主管部门或者烟草专卖行政主管部门会同有关部门，", "本分句依上下文确定的适用主体", "", "在车站、机场、港口、物流寄递等场所，对涉嫌非法运输烟草专卖品的活动依法进行检查，维护烟草专卖品市场秩序", .choice⟩
theorem rule_c80d7d012819_30 (e : Evidence) :
    review check_c80d7d012819_30 e = outcome check_c80d7d012819_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80d7d012819_30.context = .yes ∧ e.party check_c80d7d012819_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80d7d012819_30.action = .yes ∧ qualification check_c80d7d012819_30 e = .yes :=
  review_iff check_c80d7d012819_30 e
example : tests check_c80d7d012819_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第五条（节选）　对煤矿矿区应当按照谁开发、谁保护，谁污染、谁治理，谁破坏、谁恢复的原则，加强其生态环境和水资源的建设和保护；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ea8d7d183af_5 : Rule :=
  ⟨"对煤矿矿区", "本分句依上下文确定的适用主体", "", "按照谁开发、谁保护，谁污染、谁治理，谁破坏、谁恢复的原则，加强其生态环境和水资源的建设和保护", .duty⟩
theorem rule_8ea8d7d183af_5 (e : Evidence) :
    review check_8ea8d7d183af_5 e = outcome check_8ea8d7d183af_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ea8d7d183af_5.context = .yes ∧ e.party check_8ea8d7d183af_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ea8d7d183af_5.action = .yes ∧ qualification check_8ea8d7d183af_5 e = .yes :=
  review_iff check_8ea8d7d183af_5 e
example : tests check_8ea8d7d183af_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第二十六条（节选）　煤矿企业应当对职工进行安全生产教育、培训，并为每位职工免费发放煤矿职工安全手册；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ea8d7d183af_26 : Rule :=
  ⟨"煤矿企业", "煤矿企业", "", "对职工进行安全生产教育、培训，并为每位职工免费发放煤矿职工安全手册", .duty⟩
theorem rule_8ea8d7d183af_26 (e : Evidence) :
    review check_8ea8d7d183af_26 e = outcome check_8ea8d7d183af_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ea8d7d183af_26.context = .yes ∧ e.party check_8ea8d7d183af_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ea8d7d183af_26.action = .yes ∧ qualification check_8ea8d7d183af_26 e = .yes :=
  review_iff check_8ea8d7d183af_26 e
example : tests check_8ea8d7d183af_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九条（节选）　业主委员会或者物业管理委员会应当依法落实政府的各项应急措施，积极开展自救。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f97e84ca3def_9 : Rule :=
  ⟨"业主委员会或者物业管理委员会", "业主委员会或者物业管理委员会", "依法", "落实政府的各项应急措施，积极开展自救", .duty⟩
theorem rule_f97e84ca3def_9 (e : Evidence) :
    review check_f97e84ca3def_9 e = outcome check_f97e84ca3def_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97e84ca3def_9.context = .yes ∧ e.party check_f97e84ca3def_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97e84ca3def_9.action = .yes ∧ qualification check_f97e84ca3def_9 e = .yes :=
  review_iff check_f97e84ca3def_9 e
example : tests check_f97e84ca3def_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第二十五条（节选）　医疗机构应当向需要用血的患者告知有关无偿献血、免费用血的规定，动员和指导符合条件的患者自身储血或者其亲友无偿献血。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0b11df94ac09_25 : Rule :=
  ⟨"医疗机构", "医疗机构", "", "向需要用血的患者告知有关无偿献血、免费用血的规定，动员和指导符合条件的患者自身储血或者其亲友无偿献血", .duty⟩
theorem rule_0b11df94ac09_25 (e : Evidence) :
    review check_0b11df94ac09_25 e = outcome check_0b11df94ac09_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b11df94ac09_25.context = .yes ∧ e.party check_0b11df94ac09_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b11df94ac09_25.action = .yes ∧ qualification check_0b11df94ac09_25 e = .yes :=
  review_iff check_0b11df94ac09_25 e
example : tests check_0b11df94ac09_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第三十七条（节选）　从事畜禽运输的单位、个人以及车辆，应当向所在地县级人民政府畜牧业主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f4d2cdaac189_37 : Rule :=
  ⟨"从事畜禽运输的单位、个人以及车辆，", "本分句依上下文确定的适用主体", "", "向所在地县级人民政府畜牧业主管部门备案", .duty⟩
theorem rule_f4d2cdaac189_37 (e : Evidence) :
    review check_f4d2cdaac189_37 e = outcome check_f4d2cdaac189_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f4d2cdaac189_37.context = .yes ∧ e.party check_f4d2cdaac189_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f4d2cdaac189_37.action = .yes ∧ qualification check_f4d2cdaac189_37 e = .yes :=
  review_iff check_f4d2cdaac189_37 e
example : tests check_f4d2cdaac189_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第十一条（节选）　生产食盐时，所用的碘酸钾必须符合国家药典标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8dffd0848354_11 : Rule :=
  ⟨"生产食盐时，所用的碘酸钾", "本分句依上下文确定的适用主体", "", "符合国家药典标准", .duty⟩
theorem rule_8dffd0848354_11 (e : Evidence) :
    review check_8dffd0848354_11 e = outcome check_8dffd0848354_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8dffd0848354_11.context = .yes ∧ e.party check_8dffd0848354_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8dffd0848354_11.action = .yes ∧ qualification check_8dffd0848354_11 e = .yes :=
  review_iff check_8dffd0848354_11 e
example : tests check_8dffd0848354_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第三条（节选）　矛盾纠纷多元预防化解工作，应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b4ffb3c0643_3 : Rule :=
  ⟨"矛盾纠纷多元预防化解工作，", "本分句依上下文确定的适用主体", "", "坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑", .duty⟩
theorem rule_2b4ffb3c0643_3 (e : Evidence) :
    review check_2b4ffb3c0643_3 e = outcome check_2b4ffb3c0643_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b4ffb3c0643_3.context = .yes ∧ e.party check_2b4ffb3c0643_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b4ffb3c0643_3.action = .yes ∧ qualification check_2b4ffb3c0643_3 e = .yes :=
  review_iff check_2b4ffb3c0643_3 e
example : tests check_2b4ffb3c0643_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第三条（节选）　社会治安综合治理应当坚持打击与防范相结合、以预防为主的方针，遵循依法治理、谁主管谁负责、专门机关工作与群防群治相结合、地方和系统相结合以地方管理为主的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3c15382db1c_3 : Rule :=
  ⟨"社会治安综合治理", "社会治安综合治理", "", "坚持打击与防范相结合、以预防为主的方针，遵循依法治理、谁主管谁负责、专门机关工作与群防群治相结合、地方和系统相结合以地方管理为主的原则", .duty⟩
theorem rule_e3c15382db1c_3 (e : Evidence) :
    review check_e3c15382db1c_3 e = outcome check_e3c15382db1c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3c15382db1c_3.context = .yes ∧ e.party check_e3c15382db1c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3c15382db1c_3.action = .yes ∧ qualification check_e3c15382db1c_3 e = .yes :=
  review_iff check_e3c15382db1c_3 e
example : tests check_e3c15382db1c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十条（节选）　各机关、团体、企事业单位以及其他组织应当加强对员工的法制教育，预防和减少矛盾纠纷；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3c15382db1c_20 : Rule :=
  ⟨"各机关、团体、企事业单位以及其他组织", "各机关、团体、企事业单位以及其他组织", "", "加强对员工的法制教育，预防和减少矛盾纠纷", .duty⟩
theorem rule_e3c15382db1c_20 (e : Evidence) :
    review check_e3c15382db1c_20 e = outcome check_e3c15382db1c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3c15382db1c_20.context = .yes ∧ e.party check_e3c15382db1c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3c15382db1c_20.action = .yes ∧ qualification check_e3c15382db1c_20 e = .yes :=
  review_iff check_e3c15382db1c_20 e
example : tests check_e3c15382db1c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十四条（节选）　为维护社会治安，同违法犯罪行为作斗争的公民，应当得到全社会的尊重和支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3c15382db1c_24 : Rule :=
  ⟨"为维护社会治安，同违法犯罪行为作斗争的公民，", "本分句依上下文确定的适用主体", "", "得到全社会的尊重和支持", .duty⟩
theorem rule_e3c15382db1c_24 (e : Evidence) :
    review check_e3c15382db1c_24 e = outcome check_e3c15382db1c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3c15382db1c_24.context = .yes ∧ e.party check_e3c15382db1c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3c15382db1c_24.action = .yes ∧ qualification check_e3c15382db1c_24 e = .yes :=
  review_iff check_e3c15382db1c_24 e
example : tests check_e3c15382db1c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第二十五条（节选）　公安机关、司法行政等部门和乡镇人民政府、街道办事处应当强化专群结合，建立和完善“一村（格）一警”、“一村（居）一民调队伍”和“村（居）法律顾问”机制，组织动员社区工作者、网格员、保安员、巡防队员、志愿者等开展群防群治。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_414b8e932f98_25 : Rule :=
  ⟨"公安机关、司法行政等部门和乡镇人民政府、街道办事处", "公安机关、司法行政等部门和乡镇人民政府、街道办事处", "", "强化专群结合，建立和完善“一村（格）一警”、“一村（居）一民调队伍”和“村（居）法律顾问”机制，组织动员社区工作者、网格员、保安员、巡防队员、志愿者等开展群防群治", .duty⟩
theorem rule_414b8e932f98_25 (e : Evidence) :
    review check_414b8e932f98_25 e = outcome check_414b8e932f98_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_414b8e932f98_25.context = .yes ∧ e.party check_414b8e932f98_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414b8e932f98_25.action = .yes ∧ qualification check_414b8e932f98_25 e = .yes :=
  review_iff check_414b8e932f98_25 e
example : tests check_414b8e932f98_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第五十二条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当预防化解政治安全风险，维护国家政权安全、制度安全、意识形态安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_414b8e932f98_52 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位以及其他组织", "国家机关、人民团体、企业事业单位以及其他组织", "", "预防化解政治安全风险，维护国家政权安全、制度安全、意识形态安全", .duty⟩
theorem rule_414b8e932f98_52 (e : Evidence) :
    review check_414b8e932f98_52 e = outcome check_414b8e932f98_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_414b8e932f98_52.context = .yes ∧ e.party check_414b8e932f98_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414b8e932f98_52.action = .yes ∧ qualification check_414b8e932f98_52 e = .yes :=
  review_iff check_414b8e932f98_52 e
example : tests check_414b8e932f98_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第六十条（节选）　危险物品的生产、运输、储存、销售、使用、进出口等相关单位应当依法实行经营许可、经营备案、流向追踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作，配合相关部门的监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_414b8e932f98_60 : Rule :=
  ⟨"危险物品的生产、运输、储存、销售、使用、进出口等相关单位", "危险物品的生产、运输、储存、销售、使用、进出口等相关单位", "依法", "实行经营许可、经营备案、流向追踪、销售购买人员登记、失窃被抢和可疑情况报告等安全管理制度，做好内部安全管理工作，配合相关部门的监督检查", .duty⟩
theorem rule_414b8e932f98_60 (e : Evidence) :
    review check_414b8e932f98_60 e = outcome check_414b8e932f98_60.mode true ↔ e.sameEvent = true ∧
    e.applies check_414b8e932f98_60.context = .yes ∧ e.party check_414b8e932f98_60.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414b8e932f98_60.action = .yes ∧ qualification check_414b8e932f98_60 e = .yes :=
  review_iff check_414b8e932f98_60 e
example : tests check_414b8e932f98_60 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二十三条（节选）　公安人员和有关行政管理部门的工作人员在执行职务中应当严格遵纪守法，秉公办案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c0869e07a9b_23 : Rule :=
  ⟨"公安人员和有关行政管理部门的工作人员在执行职务中", "本分句依上下文确定的适用主体", "", "严格遵纪守法，秉公办案", .duty⟩
theorem rule_0c0869e07a9b_23 (e : Evidence) :
    review check_0c0869e07a9b_23 e = outcome check_0c0869e07a9b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c0869e07a9b_23.context = .yes ∧ e.party check_0c0869e07a9b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c0869e07a9b_23.action = .yes ∧ qualification check_0c0869e07a9b_23 e = .yes :=
  review_iff check_0c0869e07a9b_23 e
example : tests check_0c0869e07a9b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第四条（节选）　其他机构和个人不得开展医学需要的胎儿性别鉴定。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_009fc2d4fca4_4 : Rule :=
  ⟨"其他机构和个人", "其他机构和个人", "", "开展医学需要的胎儿性别鉴定", .ban⟩
theorem rule_009fc2d4fca4_4 (e : Evidence) :
    review check_009fc2d4fca4_4 e = outcome check_009fc2d4fca4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_009fc2d4fca4_4.context = .yes ∧ e.party check_009fc2d4fca4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_009fc2d4fca4_4.action = .yes ∧ qualification check_009fc2d4fca4_4 e = .yes :=
  review_iff check_009fc2d4fca4_4 e
example : tests check_009fc2d4fca4_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第九条（节选）　农业、林业、水利、国土资源、体育、气象、地震、文物、旅游、新闻出版、广播影视、文化等行政部门、事业单位应当结合各自的工作和发挥各自的优势开展相关科普活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f80bf35f19a_9 : Rule :=
  ⟨"农业、林业、水利、国土资源、体育、气象、地震、文物、旅游、新闻出版、广播影视、文化等行政部门、事业单位", "农业、林业、水利、国土资源、体育、气象、地震、文物、旅游、新闻出版、广播影视、文化等行政部门、事业单位", "", "结合各自的工作和发挥各自的优势开展相关科普活动", .duty⟩
theorem rule_0f80bf35f19a_9 (e : Evidence) :
    review check_0f80bf35f19a_9 e = outcome check_0f80bf35f19a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f80bf35f19a_9.context = .yes ∧ e.party check_0f80bf35f19a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f80bf35f19a_9.action = .yes ∧ qualification check_0f80bf35f19a_9 e = .yes :=
  review_iff check_0f80bf35f19a_9 e
example : tests check_0f80bf35f19a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十二条（节选）　科研机构、高等院校、自然科学和社会科学类社会团体，应当组织和支持科技工作者和教师发挥专业优势，开展各种形式的科普活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f80bf35f19a_12 : Rule :=
  ⟨"科研机构、高等院校、自然科学和社会科学类社会团体，", "本分句依上下文确定的适用主体", "", "组织和支持科技工作者和教师发挥专业优势，开展各种形式的科普活动", .duty⟩
theorem rule_0f80bf35f19a_12 (e : Evidence) :
    review check_0f80bf35f19a_12 e = outcome check_0f80bf35f19a_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f80bf35f19a_12.context = .yes ∧ e.party check_0f80bf35f19a_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f80bf35f19a_12.action = .yes ∧ qualification check_0f80bf35f19a_12 e = .yes :=
  review_iff check_0f80bf35f19a_12 e
example : tests check_0f80bf35f19a_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十条（节选）　科学技术研究开发机构、科学技术社会团体以及其他组织在开展科学技术合作与交流活动中，必须遵守国家科学技术保密制度，保护涉及国家安全和利益的科学技术机密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f8c0b41b568_40 : Rule :=
  ⟨"科学技术研究开发机构、科学技术社会团体以及其他组织在开展科学技术合作与交流活动中，", "本分句依上下文确定的适用主体", "", "遵守国家科学技术保密制度，保护涉及国家安全和利益的科学技术机密", .duty⟩
theorem rule_5f8c0b41b568_40 (e : Evidence) :
    review check_5f8c0b41b568_40 e = outcome check_5f8c0b41b568_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f8c0b41b568_40.context = .yes ∧ e.party check_5f8c0b41b568_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f8c0b41b568_40.action = .yes ∧ qualification check_5f8c0b41b568_40 e = .yes :=
  review_iff check_5f8c0b41b568_40 e
example : tests check_5f8c0b41b568_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十条（节选）　河南省科学院应当聚焦科学价值和技术价值创造，建立基础学部组织前沿基础研究，推动原始创新；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_beedab703199_20 : Rule :=
  ⟨"河南省科学院", "本分句依上下文确定的适用主体", "", "聚焦科学价值和技术价值创造，建立基础学部组织前沿基础研究，推动原始创新", .duty⟩
theorem rule_beedab703199_20 (e : Evidence) :
    review check_beedab703199_20 e = outcome check_beedab703199_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_beedab703199_20.context = .yes ∧ e.party check_beedab703199_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beedab703199_20.action = .yes ∧ qualification check_beedab703199_20 e = .yes :=
  review_iff check_beedab703199_20 e
example : tests check_beedab703199_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十五条（节选）　河南省科学院应当深化与中国科学院等国内外知名科研院所、高等院校、企业和地方人民政府的协同创新，共建重大研发平台，加快布局重大科技基础设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_beedab703199_25 : Rule :=
  ⟨"河南省科学院", "本分句依上下文确定的适用主体", "", "深化与中国科学院等国内外知名科研院所、高等院校、企业和地方人民政府的协同创新，共建重大研发平台，加快布局重大科技基础设施", .duty⟩
theorem rule_beedab703199_25 (e : Evidence) :
    review check_beedab703199_25 e = outcome check_beedab703199_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_beedab703199_25.context = .yes ∧ e.party check_beedab703199_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beedab703199_25.action = .yes ∧ qualification check_beedab703199_25 e = .yes :=
  review_iff check_beedab703199_25 e
example : tests check_beedab703199_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第二十六条（节选）　河南省科学院可以通过建立不同类型的产业技术创新战略联盟，促进军民融合、区域融合、行业融合、产业融合、基础与运用融合、产学研用融合，凝聚创新驱动的新动能。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_beedab703199_26 : Rule :=
  ⟨"河南省科学院", "本分句依上下文确定的适用主体", "", "通过建立不同类型的产业技术创新战略联盟，促进军民融合、区域融合、行业融合、产业融合、基础与运用融合、产学研用融合，凝聚创新驱动的新动能", .choice⟩
theorem rule_beedab703199_26 (e : Evidence) :
    review check_beedab703199_26 e = outcome check_beedab703199_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_beedab703199_26.context = .yes ∧ e.party check_beedab703199_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_beedab703199_26.action = .yes ∧ qualification check_beedab703199_26 e = .yes :=
  review_iff check_beedab703199_26 e
example : tests check_beedab703199_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第二十一条（节选）　申请取得行政执法资格的人员应当按照规定参加公共法律知识、专业法律知识等培训。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65b80b004d44_21 : Rule :=
  ⟨"申请取得行政执法资格的人员", "申请取得行政执法资格的人员", "", "按照规定参加公共法律知识、专业法律知识等培训", .duty⟩
theorem rule_65b80b004d44_21 (e : Evidence) :
    review check_65b80b004d44_21 e = outcome check_65b80b004d44_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_65b80b004d44_21.context = .yes ∧ e.party check_65b80b004d44_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65b80b004d44_21.action = .yes ∧ qualification check_65b80b004d44_21 e = .yes :=
  review_iff check_65b80b004d44_21 e
example : tests check_65b80b004d44_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十二条（节选）　非因法定事由、未经法定程序，行政执法机关不得撤销、变更已生效的行政执法决定；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_65b80b004d44_32 : Rule :=
  ⟨"非因法定事由、未经法定程序", "行政执法机关", "", "撤销、变更已生效的行政执法决定", .ban⟩
theorem rule_65b80b004d44_32 (e : Evidence) :
    review check_65b80b004d44_32 e = outcome check_65b80b004d44_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_65b80b004d44_32.context = .yes ∧ e.party check_65b80b004d44_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65b80b004d44_32.action = .yes ∧ qualification check_65b80b004d44_32 e = .yes :=
  review_iff check_65b80b004d44_32 e
example : tests check_65b80b004d44_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十三条（节选）　表彰奖励应当公开进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2ddc3bb664dd_23 : Rule :=
  ⟨"表彰奖励", "本分句依上下文确定的适用主体", "", "公开进行", .duty⟩
theorem rule_2ddc3bb664dd_23 (e : Evidence) :
    review check_2ddc3bb664dd_23 e = outcome check_2ddc3bb664dd_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddc3bb664dd_23.context = .yes ∧ e.party check_2ddc3bb664dd_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddc3bb664dd_23.action = .yes ∧ qualification check_2ddc3bb664dd_23 e = .yes :=
  review_iff check_2ddc3bb664dd_23 e
example : tests check_2ddc3bb664dd_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十三条（节选）　公示期满后，公安机关应当与拟聘用辅警签订劳动合同，依法依规明确双方的权利和义务，明确工作职责、服务年限和工资待遇等，并约定试用期。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a31d4aad759_13 : Rule :=
  ⟨"公示期满后", "公安机关", "", "与拟聘用辅警签订劳动合同，依法依规明确双方的权利和义务，明确工作职责、服务年限和工资待遇等，并约定试用期", .duty⟩
theorem rule_7a31d4aad759_13 (e : Evidence) :
    review check_7a31d4aad759_13 e = outcome check_7a31d4aad759_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a31d4aad759_13.context = .yes ∧ e.party check_7a31d4aad759_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a31d4aad759_13.action = .yes ∧ qualification check_7a31d4aad759_13 e = .yes :=
  review_iff check_7a31d4aad759_13 e
example : tests check_7a31d4aad759_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第二十条（节选）　辅警薪酬待遇应当参照当地城镇非私营单位在岗职工年平均工资，根据本地经济社会发展情况、财政状况等因素，按照分类分级管理以及所从事工作等情况，合理确定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a31d4aad759_20 : Rule :=
  ⟨"辅警薪酬待遇", "本分句依上下文确定的适用主体", "", "参照当地城镇非私营单位在岗职工年平均工资，根据本地经济社会发展情况、财政状况等因素，按照分类分级管理以及所从事工作等情况，合理确定", .duty⟩
theorem rule_7a31d4aad759_20 (e : Evidence) :
    review check_7a31d4aad759_20 e = outcome check_7a31d4aad759_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a31d4aad759_20.context = .yes ∧ e.party check_7a31d4aad759_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a31d4aad759_20.action = .yes ∧ qualification check_7a31d4aad759_20 e = .yes :=
  review_iff check_7a31d4aad759_20 e
example : tests check_7a31d4aad759_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十一条（节选）　辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a31d4aad759_31 : Rule :=
  ⟨"辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_7a31d4aad759_31 (e : Evidence) :
    review check_7a31d4aad759_31 e = outcome check_7a31d4aad759_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a31d4aad759_31.context = .yes ∧ e.party check_7a31d4aad759_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a31d4aad759_31.action = .yes ∧ qualification check_7a31d4aad759_31 e = .yes :=
  review_iff check_7a31d4aad759_31 e
example : tests check_7a31d4aad759_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第三十五条（节选）　有稳定住所的务工人员及其配偶和子女可以向居住地公安机关申请迁入户口。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22cf6d0080c0_35 : Rule :=
  ⟨"有稳定住所的务工人员及其配偶和子女", "本分句依上下文确定的适用主体", "", "向居住地公安机关申请迁入户口", .choice⟩
theorem rule_22cf6d0080c0_35 (e : Evidence) :
    review check_22cf6d0080c0_35 e = outcome check_22cf6d0080c0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_22cf6d0080c0_35.context = .yes ∧ e.party check_22cf6d0080c0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22cf6d0080c0_35.action = .yes ∧ qualification check_22cf6d0080c0_35 e = .yes :=
  review_iff check_22cf6d0080c0_35 e
example : tests check_22cf6d0080c0_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十条（节选）　大型货车必须具有符合标准的侧、后防护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3964195a0ce9_10 : Rule :=
  ⟨"大型货车", "本分句依上下文确定的适用主体", "", "具有符合标准的侧、后防护装置", .duty⟩
theorem rule_3964195a0ce9_10 (e : Evidence) :
    review check_3964195a0ce9_10 e = outcome check_3964195a0ce9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_10.context = .yes ∧ e.party check_3964195a0ce9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_10.action = .yes ∧ qualification check_3964195a0ce9_10 e = .yes :=
  review_iff check_3964195a0ce9_10 e
example : tests check_3964195a0ce9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十五条（节选）　交通标志、交通标线、交通信号灯的设置应当符合道路交通安全、畅通的要求和国家标准，并保持清晰、醒目、准确、完好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3964195a0ce9_15 : Rule :=
  ⟨"交通标志、交通标线、交通信号灯的设置", "交通标志、交通标线、交通信号灯的设置", "", "符合道路交通安全、畅通的要求和国家标准，并保持清晰、醒目、准确、完好", .duty⟩
theorem rule_3964195a0ce9_15 (e : Evidence) :
    review check_3964195a0ce9_15 e = outcome check_3964195a0ce9_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_15.context = .yes ∧ e.party check_3964195a0ce9_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_15.action = .yes ∧ qualification check_3964195a0ce9_15 e = .yes :=
  review_iff check_3964195a0ce9_15 e
example : tests check_3964195a0ce9_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十五条（节选）　机动车上道路行驶不得超过限速标志、标线标明的速度。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3964195a0ce9_25 : Rule :=
  ⟨"机动车上道路行驶", "本分句依上下文确定的适用主体", "", "超过限速标志、标线标明的速度", .ban⟩
theorem rule_3964195a0ce9_25 (e : Evidence) :
    review check_3964195a0ce9_25 e = outcome check_3964195a0ce9_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_25.context = .yes ∧ e.party check_3964195a0ce9_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_25.action = .yes ∧ qualification check_3964195a0ce9_25 e = .yes :=
  review_iff check_3964195a0ce9_25 e
example : tests check_3964195a0ce9_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十条（节选）　公安机关交通管理部门根据调查交通事故检验、鉴定的需要，可以扣留交通事故车辆、逃逸嫌疑车辆、机动车行驶证、交通事故当事人机动车驾驶证，收集其他与交通事故有关的证据，并妥善保管。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3964195a0ce9_40 : Rule :=
  ⟨"公安机关交通管理部门根据调查交通事故检验、鉴定的需要，", "本分句依上下文确定的适用主体", "", "扣留交通事故车辆、逃逸嫌疑车辆、机动车行驶证、交通事故当事人机动车驾驶证，收集其他与交通事故有关的证据，并妥善保管", .choice⟩
theorem rule_3964195a0ce9_40 (e : Evidence) :
    review check_3964195a0ce9_40 e = outcome check_3964195a0ce9_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_40.context = .yes ∧ e.party check_3964195a0ce9_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_40.action = .yes ∧ qualification check_3964195a0ce9_40 e = .yes :=
  review_iff check_3964195a0ce9_40 e
example : tests check_3964195a0ce9_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十五条（节选）　公安机关交通管理部门及其交通警察实施道路交通安全管理，应当宣传道路交通安全法律、法规，依据法定的职权和程序，公开办事制度，简化办事手续，做到公正、严格、文明、高效，自觉接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3964195a0ce9_45 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察实施道路交通安全管理，", "本分句依上下文确定的适用主体", "", "宣传道路交通安全法律、法规，依据法定的职权和程序，公开办事制度，简化办事手续，做到公正、严格、文明、高效，自觉接受社会监督", .duty⟩
theorem rule_3964195a0ce9_45 (e : Evidence) :
    review check_3964195a0ce9_45 e = outcome check_3964195a0ce9_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_3964195a0ce9_45.context = .yes ∧ e.party check_3964195a0ce9_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3964195a0ce9_45.action = .yes ∧ qualification check_3964195a0ce9_45 e = .yes :=
  review_iff check_3964195a0ce9_45 e
example : tests check_3964195a0ce9_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第四十五条（节选）　高速公路单程直达运行六百公里以上、其他公路单程运行四百公里以上的客运车辆应当配备两名以上驾驶员。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aaf8dcfed04b_45 : Rule :=
  ⟨"高速公路单程直达运行六百公里以上、其他公路单程运行四百公里以上的客运车辆", "本分句依上下文确定的适用主体", "", "配备两名以上驾驶员", .duty⟩
theorem rule_aaf8dcfed04b_45 (e : Evidence) :
    review check_aaf8dcfed04b_45 e = outcome check_aaf8dcfed04b_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaf8dcfed04b_45.context = .yes ∧ e.party check_aaf8dcfed04b_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaf8dcfed04b_45.action = .yes ∧ qualification check_aaf8dcfed04b_45 e = .yes :=
  review_iff check_aaf8dcfed04b_45 e
example : tests check_aaf8dcfed04b_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五十七条（节选）　班车客运、包车客运、旅游客运、巡游出租车经营者无正当理由，自取得全部经营许可证件之日起超过一百八十日未投入运营的，或者运营后连续一百八十日以上停运的，视为自动终止经营，县级以上人民政府交通运输主管部门可以依法注销其经营许可。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aaf8dcfed04b_57 : Rule :=
  ⟨"班车客运、包车客运、旅游客运、巡游出租车经营者无正当理由，自取得全部经营许可证件之日起超过一百八十日未投入运营的，或者运营后连续一百八十日以上停运的，视为自动终止经营", "县级以上人民政府交通运输主管部门", "依法", "注销其经营许可", .choice⟩
theorem rule_aaf8dcfed04b_57 (e : Evidence) :
    review check_aaf8dcfed04b_57 e = outcome check_aaf8dcfed04b_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaf8dcfed04b_57.context = .yes ∧ e.party check_aaf8dcfed04b_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaf8dcfed04b_57.action = .yes ∧ qualification check_aaf8dcfed04b_57 e = .yes :=
  review_iff check_aaf8dcfed04b_57 e
example : tests check_aaf8dcfed04b_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第四十一条（节选）　县级以上人民政府、邮政管理部门应当支持邮政企业、快递企业数字化场景应用，加快培育新业态和新模式，推动邮政业数字化、智能化发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bce119aadf3_41 : Rule :=
  ⟨"县级以上人民政府、邮政管理部门", "县级以上人民政府、邮政管理部门", "", "支持邮政企业、快递企业数字化场景应用，加快培育新业态和新模式，推动邮政业数字化、智能化发展", .duty⟩
theorem rule_4bce119aadf3_41 (e : Evidence) :
    review check_4bce119aadf3_41 e = outcome check_4bce119aadf3_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bce119aadf3_41.context = .yes ∧ e.party check_4bce119aadf3_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bce119aadf3_41.action = .yes ∧ qualification check_4bce119aadf3_41 e = .yes :=
  review_iff check_4bce119aadf3_41 e
example : tests check_4bce119aadf3_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第十九条（节选）　对地震观测环境保护范围内的建设工程项目，县级以上人民政府城乡规划主管部门在依法核发选址意见书时，应当征求地震工作主管部门的意见；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ce0bf711ffe_19 : Rule :=
  ⟨"对地震观测环境保护范围内的建设工程项目，县级以上人民政府城乡规划主管部门在依法核发选址意见书时，", "本分句依上下文确定的适用主体", "", "征求地震工作主管部门的意见", .duty⟩
theorem rule_8ce0bf711ffe_19 (e : Evidence) :
    review check_8ce0bf711ffe_19 e = outcome check_8ce0bf711ffe_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ce0bf711ffe_19.context = .yes ∧ e.party check_8ce0bf711ffe_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ce0bf711ffe_19.action = .yes ∧ qualification check_8ce0bf711ffe_19 e = .yes :=
  review_iff check_8ce0bf711ffe_19 e
example : tests check_8ce0bf711ffe_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第四十二条（节选）　省辖市人民政府之间可以根据需要建立地震应急协作联动机制。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ce0bf711ffe_42 : Rule :=
  ⟨"省辖市人民政府之间", "本分句依上下文确定的适用主体", "", "根据需要建立地震应急协作联动机制", .choice⟩
theorem rule_8ce0bf711ffe_42 (e : Evidence) :
    review check_8ce0bf711ffe_42 e = outcome check_8ce0bf711ffe_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ce0bf711ffe_42.context = .yes ∧ e.party check_8ce0bf711ffe_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ce0bf711ffe_42.action = .yes ∧ qualification check_8ce0bf711ffe_42 e = .yes :=
  review_iff check_8ce0bf711ffe_42 e
example : tests check_8ce0bf711ffe_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第五十二条（节选）　对地震灾区的受灾群众进行过渡性安置，应当根据地震灾区的实际情况，采取就地安置与异地安置，集中安置与分散安置，政府安置与自行安置相结合的方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ce0bf711ffe_52 : Rule :=
  ⟨"对地震灾区的受灾群众进行过渡性安置，", "本分句依上下文确定的适用主体", "", "根据地震灾区的实际情况，采取就地安置与异地安置，集中安置与分散安置，政府安置与自行安置相结合的方式", .duty⟩
theorem rule_8ce0bf711ffe_52 (e : Evidence) :
    review check_8ce0bf711ffe_52 e = outcome check_8ce0bf711ffe_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ce0bf711ffe_52.context = .yes ∧ e.party check_8ce0bf711ffe_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ce0bf711ffe_52.action = .yes ∧ qualification check_8ce0bf711ffe_52 e = .yes :=
  review_iff check_8ce0bf711ffe_52 e
example : tests check_8ce0bf711ffe_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第三条（节选）　保护、保存非物质文化遗产，应当注重其真实性、整体性和传承性，坚持政府主导、社会参与、保护为主、抢救第一、合理利用、传承发展的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29e69fa4323d_3 : Rule :=
  ⟨"保护、保存非物质文化遗产，", "本分句依上下文确定的适用主体", "", "注重其真实性、整体性和传承性，坚持政府主导、社会参与、保护为主、抢救第一、合理利用、传承发展的原则", .duty⟩
theorem rule_29e69fa4323d_3 (e : Evidence) :
    review check_29e69fa4323d_3 e = outcome check_29e69fa4323d_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_29e69fa4323d_3.context = .yes ∧ e.party check_29e69fa4323d_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29e69fa4323d_3.action = .yes ∧ qualification check_29e69fa4323d_3 e = .yes :=
  review_iff check_29e69fa4323d_3 e
example : tests check_29e69fa4323d_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十六条（节选）　高速公路经营者应当开展日常养护巡查，并制作巡查记录；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36a9e4726305_36 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "开展日常养护巡查，并制作巡查记录", .duty⟩
theorem rule_36a9e4726305_36 (e : Evidence) :
    review check_36a9e4726305_36 e = outcome check_36a9e4726305_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_36a9e4726305_36.context = .yes ∧ e.party check_36a9e4726305_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36a9e4726305_36.action = .yes ∧ qualification check_36a9e4726305_36 e = .yes :=
  review_iff check_36a9e4726305_36 e
example : tests check_36a9e4726305_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十七条（节选）　高速公路施工作业需要半幅封闭或者中断交通的，高速公路经营者应当编制施工路段现场管理和交通组织方案，报省高速公路管理机构、省公安机关高速公路交通管理部门同意，在施工前五日通过新闻媒体和高速公路可变信息板发布施工作业路段、时间等信息，并在施工路段前方设置提示牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_36a9e4726305_37 : Rule :=
  ⟨"高速公路施工作业需要半幅封闭或者中断交通的", "高速公路经营者", "", "编制施工路段现场管理和交通组织方案，报省高速公路管理机构、省公安机关高速公路交通管理部门同意，在施工前五日通过新闻媒体和高速公路可变信息板发布施工作业路段、时间等信息，并在施工路段前方设置提示牌", .duty⟩
theorem rule_36a9e4726305_37 (e : Evidence) :
    review check_36a9e4726305_37 e = outcome check_36a9e4726305_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_36a9e4726305_37.context = .yes ∧ e.party check_36a9e4726305_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_36a9e4726305_37.action = .yes ∧ qualification check_36a9e4726305_37 e = .yes :=
  review_iff check_36a9e4726305_37 e
example : tests check_36a9e4726305_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第二十一条（节选）　因防洪需要在黄河河道进行应急抢险及相关工程建设，可以先行实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_af5bc69ebd3e_21 : Rule :=
  ⟨"因防洪需要在黄河河道进行应急抢险及相关工程建设，", "本分句依上下文确定的适用主体", "", "先行实施", .choice⟩
theorem rule_af5bc69ebd3e_21 (e : Evidence) :
    review check_af5bc69ebd3e_21 e = outcome check_af5bc69ebd3e_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_af5bc69ebd3e_21.context = .yes ∧ e.party check_af5bc69ebd3e_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af5bc69ebd3e_21.action = .yes ∧ qualification check_af5bc69ebd3e_21 e = .yes :=
  review_iff check_af5bc69ebd3e_21 e
example : tests check_af5bc69ebd3e_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十六条（节选）　防汛抢险期间，公安部门应当做好治安、交通管理和安全保卫工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae42efeacc0d_36 : Rule :=
  ⟨"防汛抢险期间", "公安部门", "", "做好治安、交通管理和安全保卫工作", .duty⟩
theorem rule_ae42efeacc0d_36 (e : Evidence) :
    review check_ae42efeacc0d_36 e = outcome check_ae42efeacc0d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae42efeacc0d_36.context = .yes ∧ e.party check_ae42efeacc0d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae42efeacc0d_36.action = .yes ∧ qualification check_ae42efeacc0d_36 e = .yes :=
  review_iff check_ae42efeacc0d_36 e
example : tests check_ae42efeacc0d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十条（节选）　在险情、灾情紧急的情况下，县级以上防汛指挥机构可以直接向驻军部队提出支援请求，并向上级报告。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ae42efeacc0d_40 : Rule :=
  ⟨"在险情、灾情紧急的情况下", "县级以上防汛指挥机构", "", "直接向驻军部队提出支援请求，并向上级报告", .choice⟩
theorem rule_ae42efeacc0d_40 (e : Evidence) :
    review check_ae42efeacc0d_40 e = outcome check_ae42efeacc0d_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae42efeacc0d_40.context = .yes ∧ e.party check_ae42efeacc0d_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae42efeacc0d_40.action = .yes ∧ qualification check_ae42efeacc0d_40 e = .yes :=
  review_iff check_ae42efeacc0d_40 e
example : tests check_ae42efeacc0d_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第八条（节选）　有关单位接到投诉、举报后应当及时调查核实，并依法处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0c1eaaead68c_8 : Rule :=
  ⟨"有关单位接到投诉、举报后", "本分句依上下文确定的适用主体", "及时", "调查核实，并依法处理", .duty⟩
theorem rule_0c1eaaead68c_8 (e : Evidence) :
    review check_0c1eaaead68c_8 e = outcome check_0c1eaaead68c_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c1eaaead68c_8.context = .yes ∧ e.party check_0c1eaaead68c_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c1eaaead68c_8.action = .yes ∧ qualification check_0c1eaaead68c_8 e = .yes :=
  review_iff check_0c1eaaead68c_8 e
example : tests check_0c1eaaead68c_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第十二条（节选）　深入推进实验区人事及薪酬体制改革，创新选人用人机制，可以实行人员聘用制、岗位聘任制、绩效考核制等，探索实行年薪制、协议工资制和有条件的兼职兼薪等多种薪酬方式，激发实验区的活力和动力。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06a9b1e47c9b_12 : Rule :=
  ⟨"深入推进实验区人事及薪酬体制改革，创新选人用人机制，", "本分句依上下文确定的适用主体", "", "实行人员聘用制、岗位聘任制、绩效考核制等，探索实行年薪制、协议工资制和有条件的兼职兼薪等多种薪酬方式，激发实验区的活力和动力", .choice⟩
theorem rule_06a9b1e47c9b_12 (e : Evidence) :
    review check_06a9b1e47c9b_12 e = outcome check_06a9b1e47c9b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a9b1e47c9b_12.context = .yes ∧ e.party check_06a9b1e47c9b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a9b1e47c9b_12.action = .yes ∧ qualification check_06a9b1e47c9b_12 e = .yes :=
  review_iff check_06a9b1e47c9b_12 e
example : tests check_06a9b1e47c9b_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十条（节选）　综保区应当简化海关业务核准手续，支持综保区内企业自主备案、合理自定核销周期、自主核报、自主补缴税款。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06a9b1e47c9b_30 : Rule :=
  ⟨"综保区", "本分句依上下文确定的适用主体", "", "简化海关业务核准手续，支持综保区内企业自主备案、合理自定核销周期、自主核报、自主补缴税款", .duty⟩
theorem rule_06a9b1e47c9b_30 (e : Evidence) :
    review check_06a9b1e47c9b_30 e = outcome check_06a9b1e47c9b_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a9b1e47c9b_30.context = .yes ∧ e.party check_06a9b1e47c9b_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a9b1e47c9b_30.action = .yes ∧ qualification check_06a9b1e47c9b_30 e = .yes :=
  review_iff check_06a9b1e47c9b_30 e
example : tests check_06a9b1e47c9b_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第十一条（节选）　自主创新示范区应当坚持新发展理念，着力构建长效、创新、包容、高效的发展环境，制定产业发展规划，统筹产业布局；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031ee4911312_11 : Rule :=
  ⟨"自主创新示范区", "本分句依上下文确定的适用主体", "", "坚持新发展理念，着力构建长效、创新、包容、高效的发展环境，制定产业发展规划，统筹产业布局", .duty⟩
theorem rule_031ee4911312_11 (e : Evidence) :
    review check_031ee4911312_11 e = outcome check_031ee4911312_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_031ee4911312_11.context = .yes ∧ e.party check_031ee4911312_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031ee4911312_11.action = .yes ∧ qualification check_031ee4911312_11 e = .yes :=
  review_iff check_031ee4911312_11 e
example : tests check_031ee4911312_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十九条（节选）　自有资金形成的科技资源向社会提供服务的，可以按照规定给予奖励。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_031ee4911312_29 : Rule :=
  ⟨"自有资金形成的科技资源向社会提供服务的，", "本分句依上下文确定的适用主体", "", "按照规定给予奖励", .choice⟩
theorem rule_031ee4911312_29 (e : Evidence) :
    review check_031ee4911312_29 e = outcome check_031ee4911312_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_031ee4911312_29.context = .yes ∧ e.party check_031ee4911312_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_031ee4911312_29.action = .yes ∧ qualification check_031ee4911312_29 e = .yes :=
  review_iff check_031ee4911312_29 e
example : tests check_031ee4911312_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
