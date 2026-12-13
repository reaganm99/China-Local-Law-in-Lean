import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第四条（节选）　集体经济组织资产（以下简称集体资产），为集体经济组织全体成员共同所有，其所有权受法律保护。
分句前提与独立行权核查
-/
def check_4837add5bd72_4 : Rule :=
  ⟨"集体经济组织资产（以下简称集体资产），为集体经济组织全体成员共同所有，其所", "本分句依上下文确定的适用主体", "", "受法律保护", .right⟩
theorem rule_4837add5bd72_4 (e : Evidence) :
    review check_4837add5bd72_4 e = outcome check_4837add5bd72_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_4837add5bd72_4.context = .yes ∧ e.party check_4837add5bd72_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4837add5bd72_4.action = .yes ∧ qualification check_4837add5bd72_4 e = .yes :=
  review_iff check_4837add5bd72_4 e
example : tests check_4837add5bd72_4 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第六条（节选）　房屋所有权受法律保护，任何单位和个人不得侵占、毁坏或非法查封、没收房屋。
分句前提与独立行权核查
-/
def check_3c433f1e91c9_6 : Rule :=
  ⟨"房屋所", "本分句依上下文确定的适用主体", "", "受法律保护", .right⟩
theorem rule_3c433f1e91c9_6 (e : Evidence) :
    review check_3c433f1e91c9_6 e = outcome check_3c433f1e91c9_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c433f1e91c9_6.context = .yes ∧ e.party check_3c433f1e91c9_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c433f1e91c9_6.action = .yes ∧ qualification check_3c433f1e91c9_6 e = .yes :=
  review_iff check_3c433f1e91c9_6 e
example : tests check_3c433f1e91c9_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五十三条（节选）　当事人对有关停产、停业、吊销许可证和营业执照及一千元以上的罚款，可以要求有关行政机关组织听证，有关行政机关应依法组织听证。
分句前提与独立选择许可核查
-/
def check_6661b50fcd3a_53 : Rule :=
  ⟨"当事人对有关停产、停业、吊销许可证和营业执照及一千元以上的罚款，", "本分句依上下文确定的适用主体", "", "要求有关行政机关组织听证", .choice⟩
theorem rule_6661b50fcd3a_53 (e : Evidence) :
    review check_6661b50fcd3a_53 e = outcome check_6661b50fcd3a_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_6661b50fcd3a_53.context = .yes ∧ e.party check_6661b50fcd3a_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6661b50fcd3a_53.action = .yes ∧ qualification check_6661b50fcd3a_53 e = .yes :=
  review_iff check_6661b50fcd3a_53 e
example : tests check_6661b50fcd3a_53 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十六条（节选）　罚款、没收的收入，必须全部上缴国库，任何行政机关或者个人不得以任何形式截留、私分或者变相私分。
分句前提与独立义务核查
-/
def check_bc76a49b776c_16 : Rule :=
  ⟨"罚款、没收的收入，", "本分句依上下文确定的适用主体", "", "全部上缴国库", .duty⟩
theorem rule_bc76a49b776c_16 (e : Evidence) :
    review check_bc76a49b776c_16 e = outcome check_bc76a49b776c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc76a49b776c_16.context = .yes ∧ e.party check_bc76a49b776c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc76a49b776c_16.action = .yes ∧ qualification check_bc76a49b776c_16 e = .yes :=
  review_iff check_bc76a49b776c_16 e
example : tests check_bc76a49b776c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第三十二条（节选）　清真饮食服务企业和食品生产、加工、经营企业，应当有专用的运输车辆、计量器具、储藏容器和场地，关键岗位的管理人员和从业人员必须是具有清真饮食习惯的少数民族成员，其他人员必须严格遵守清真饮食制售规程。
分句前提与独立义务核查
-/
def check_510bd08061f5_32 : Rule :=
  ⟨"清真饮食服务企业和食品生产、加工、经营企业，", "本分句依上下文确定的适用主体", "", "有专用的运输车辆、计量器具、储藏容器和场地", .duty⟩
theorem rule_510bd08061f5_32 (e : Evidence) :
    review check_510bd08061f5_32 e = outcome check_510bd08061f5_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_510bd08061f5_32.context = .yes ∧ e.party check_510bd08061f5_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510bd08061f5_32.action = .yes ∧ qualification check_510bd08061f5_32 e = .yes :=
  review_iff check_510bd08061f5_32 e
example : tests check_510bd08061f5_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第二十九条（节选）　省人民政府林业和草原主管部门确定的主要造林树种的优树，应当统一编号，确定保护期，由所有权人负责保护。
分句前提与独立义务核查
-/
def check_5ef15016643f_29 : Rule :=
  ⟨"省人民政府林业和草原主管部门确定的主要造林树种的优树，", "本分句依上下文确定的适用主体", "", "统一编号", .duty⟩
theorem rule_5ef15016643f_29 (e : Evidence) :
    review check_5ef15016643f_29 e = outcome check_5ef15016643f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ef15016643f_29.context = .yes ∧ e.party check_5ef15016643f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ef15016643f_29.action = .yes ∧ qualification check_5ef15016643f_29 e = .yes :=
  review_iff check_5ef15016643f_29 e
example : tests check_5ef15016643f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第五十一条（节选）　公安派出所应当对居民住宅区的物业服务企业、居民委员会、村民委员会以及上级公安机关确定的单位履行消防安全职责的情况实施消防监督检查，开展消防宣传教育，具体办法由省人民政府公安机关制定。
分句前提与独立义务核查
-/
def check_25a3e998ed82_51 : Rule :=
  ⟨"公安派出所", "本分句依上下文确定的适用主体", "", "对居民住宅区的物业服务企业、居民委员会、村民委员会以及上级公安机关确定的单位履行消防安全职责的情况实施消防监督检查", .duty⟩
theorem rule_25a3e998ed82_51 (e : Evidence) :
    review check_25a3e998ed82_51 e = outcome check_25a3e998ed82_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a3e998ed82_51.context = .yes ∧ e.party check_25a3e998ed82_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a3e998ed82_51.action = .yes ∧ qualification check_25a3e998ed82_51 e = .yes :=
  review_iff check_25a3e998ed82_51 e
example : tests check_25a3e998ed82_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第十九条（节选）　直接从事供、管水的人员应当取得健康合格证后方可上岗，并每年进行一次健康检查。
分句前提与独立义务核查
-/
def check_b95ea75c776f_19 : Rule :=
  ⟨"本条适用范围与共同条件", "直接从事供、管水的人员", "", "取得健康合格证后方可上岗", .duty⟩
theorem rule_b95ea75c776f_19 (e : Evidence) :
    review check_b95ea75c776f_19 e = outcome check_b95ea75c776f_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b95ea75c776f_19.context = .yes ∧ e.party check_b95ea75c776f_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b95ea75c776f_19.action = .yes ∧ qualification check_b95ea75c776f_19 e = .yes :=
  review_iff check_b95ea75c776f_19 e
example : tests check_b95ea75c776f_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第十三条（节选）　监狱、强制隔离戒毒场所、看守所、拘留所等监管场所（以下简称监管场所）应当对本监管场所内被监管人员开展艾滋病防治知识教育。
分句前提与独立义务核查
-/
def check_5bf8b144e547_13 : Rule :=
  ⟨"监狱、强制隔离戒毒场所、看守所、拘留所等监管场所（以下简称监管场所）", "本分句依上下文确定的适用主体", "", "对本监管场所内被监管人员开展艾滋病防治知识教育", .duty⟩
theorem rule_5bf8b144e547_13 (e : Evidence) :
    review check_5bf8b144e547_13 e = outcome check_5bf8b144e547_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf8b144e547_13.context = .yes ∧ e.party check_5bf8b144e547_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf8b144e547_13.action = .yes ∧ qualification check_5bf8b144e547_13 e = .yes :=
  review_iff check_5bf8b144e547_13 e
example : tests check_5bf8b144e547_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文节选
第二十六条（节选）　监管场所应当建立健全艾滋病监测和初筛检测机制，加强监管场所艾滋病监测检测。
分句前提与独立义务核查
-/
def check_5bf8b144e547_26 : Rule :=
  ⟨"本条适用范围与共同条件", "监管场所", "", "建立健全艾滋病监测和初筛检测机制", .duty⟩
theorem rule_5bf8b144e547_26 (e : Evidence) :
    review check_5bf8b144e547_26 e = outcome check_5bf8b144e547_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bf8b144e547_26.context = .yes ∧ e.party check_5bf8b144e547_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bf8b144e547_26.action = .yes ∧ qualification check_5bf8b144e547_26 e = .yes :=
  review_iff check_5bf8b144e547_26 e
example : tests check_5bf8b144e547_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
