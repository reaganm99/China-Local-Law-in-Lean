import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十条（节选）　建筑面积小于应当竣工验收规定面积或者工程造价小于规定金额的单体建筑，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_adf5ac18c003_20 : Rule :=
  ⟨"建筑面积小于", "本分句依上下文确定的适用主体", "", "竣工验收规定面积或者工程造价小于规定金额的单体建筑", .duty⟩
theorem rule_adf5ac18c003_20 (e : Evidence) :
    review check_adf5ac18c003_20 e = outcome check_adf5ac18c003_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_20.context = .yes ∧ e.party check_adf5ac18c003_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_20.action = .yes ∧ qualification check_adf5ac18c003_20 e = .yes :=
  review_iff check_adf5ac18c003_20 e
example : tests check_adf5ac18c003_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十一条（节选）　建筑面积小于应当竣工验收规定面积或者工程造价小于规定金额的单体建筑，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_adf5ac18c003_31 : Rule :=
  ⟨"建筑面积小于", "本分句依上下文确定的适用主体", "", "竣工验收规定面积或者工程造价小于规定金额的单体建筑", .duty⟩
theorem rule_adf5ac18c003_31 (e : Evidence) :
    review check_adf5ac18c003_31 e = outcome check_adf5ac18c003_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_adf5ac18c003_31.context = .yes ∧ e.party check_adf5ac18c003_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adf5ac18c003_31.action = .yes ∧ qualification check_adf5ac18c003_31 e = .yes :=
  review_iff check_adf5ac18c003_31 e
example : tests check_adf5ac18c003_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十八条（节选）　过往车辆和行人对公路养护车辆和人员应当注意避让。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_583625fa1c80_28 : Rule :=
  ⟨"本条适用范围与共同条件", "过往车辆和行人对公路养护车辆和人员", "", "注意避让", .duty⟩
theorem rule_583625fa1c80_28 (e : Evidence) :
    review check_583625fa1c80_28 e = outcome check_583625fa1c80_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_583625fa1c80_28.context = .yes ∧ e.party check_583625fa1c80_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_583625fa1c80_28.action = .yes ∧ qualification check_583625fa1c80_28 e = .yes :=
  review_iff check_583625fa1c80_28 e
example : tests check_583625fa1c80_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十七条（节选）　对确认患有狂犬病的犬只，农林部门应当依法采取扑灭措施，并进行无害化处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5109e43796b2_27 : Rule :=
  ⟨"对确认患有狂犬病的犬只", "农林部门", "", "依法采取扑灭措施，并进行无害化处理", .duty⟩
theorem rule_5109e43796b2_27 (e : Evidence) :
    review check_5109e43796b2_27 e = outcome check_5109e43796b2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_5109e43796b2_27.context = .yes ∧ e.party check_5109e43796b2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5109e43796b2_27.action = .yes ∧ qualification check_5109e43796b2_27 e = .yes :=
  review_iff check_5109e43796b2_27 e
example : tests check_5109e43796b2_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第八条（节选）　规划期为五年，可以展望到十年以上。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f20523b276f8_8 : Rule :=
  ⟨"规划期为五年，", "本分句依上下文确定的适用主体", "", "展望到十年以上", .choice⟩
theorem rule_f20523b276f8_8 (e : Evidence) :
    review check_f20523b276f8_8 e = outcome check_f20523b276f8_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f20523b276f8_8.context = .yes ∧ e.party check_f20523b276f8_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f20523b276f8_8.action = .yes ∧ qualification check_f20523b276f8_8 e = .yes :=
  review_iff check_f20523b276f8_8 e
example : tests check_f20523b276f8_8 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十五条（节选）　见义勇为行为人或者其近亲属可以向行为发生地的县级市、区公安机关申报确认见义勇为人员。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_58f8394d5e5b_15 : Rule :=
  ⟨"见义勇为行为人或者其近亲属", "本分句依上下文确定的适用主体", "", "向行为发生地的县级市、区公安机关申报确认见义勇为人员", .choice⟩
theorem rule_58f8394d5e5b_15 (e : Evidence) :
    review check_58f8394d5e5b_15 e = outcome check_58f8394d5e5b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_58f8394d5e5b_15.context = .yes ∧ e.party check_58f8394d5e5b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_58f8394d5e5b_15.action = .yes ∧ qualification check_58f8394d5e5b_15 e = .yes :=
  review_iff check_58f8394d5e5b_15 e
example : tests check_58f8394d5e5b_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第十三条（节选）　社区居家养老服务设施应当优先设置在建筑物低层，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_61d4f2868fa2_13 : Rule :=
  ⟨"本条适用范围与共同条件", "社区居家养老服务设施", "", "优先设置在建筑物低层", .duty⟩
theorem rule_61d4f2868fa2_13 (e : Evidence) :
    review check_61d4f2868fa2_13 e = outcome check_61d4f2868fa2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_61d4f2868fa2_13.context = .yes ∧ e.party check_61d4f2868fa2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_61d4f2868fa2_13.action = .yes ∧ qualification check_61d4f2868fa2_13 e = .yes :=
  review_iff check_61d4f2868fa2_13 e
example : tests check_61d4f2868fa2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第五条（节选）　举报工作应当遵循以事实为根据，以法律为准绳的原则，依靠群众，方便群众，严格保密，接受社会监督，保证公正执法。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_814abf84965b_5 : Rule :=
  ⟨"本条适用范围与共同条件", "举报工作", "", "遵循以事实为根据，以法律为准绳的原则，依靠群众，方便群众，严格保密，接受社会监督，保证公正执法", .duty⟩
theorem rule_814abf84965b_5 (e : Evidence) :
    review check_814abf84965b_5 e = outcome check_814abf84965b_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_814abf84965b_5.context = .yes ∧ e.party check_814abf84965b_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_814abf84965b_5.action = .yes ∧ qualification check_814abf84965b_5 e = .yes :=
  review_iff check_814abf84965b_5 e
example : tests check_814abf84965b_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十六条（节选）　重要水体保护区内禁止工业项目建设，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_163d6b0a7b41_46 : Rule :=
  ⟨"重要水体保护区内", "本分句依上下文确定的适用主体", "", "工业项目建设", .ban⟩
theorem rule_163d6b0a7b41_46 (e : Evidence) :
    review check_163d6b0a7b41_46 e = outcome check_163d6b0a7b41_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_163d6b0a7b41_46.context = .yes ∧ e.party check_163d6b0a7b41_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_163d6b0a7b41_46.action = .yes ∧ qualification check_163d6b0a7b41_46 e = .yes :=
  review_iff check_163d6b0a7b41_46 e
example : tests check_163d6b0a7b41_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十六条（节选）　公共供水企业应当制定和实施公共供水管网改造计划，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_27c77244cd8b_16 : Rule :=
  ⟨"本条适用范围与共同条件", "公共供水企业", "", "制定和实施公共供水管网改造计划", .duty⟩
theorem rule_27c77244cd8b_16 (e : Evidence) :
    review check_27c77244cd8b_16 e = outcome check_27c77244cd8b_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c77244cd8b_16.context = .yes ∧ e.party check_27c77244cd8b_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c77244cd8b_16.action = .yes ∧ qualification check_27c77244cd8b_16 e = .yes :=
  review_iff check_27c77244cd8b_16 e
example : tests check_27c77244cd8b_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十七条（节选）　宾馆、影剧院、歌（舞）厅等场所的音频、视频设备开机时应当播放针对性的消防安全提示。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_93335003cc38_37 : Rule :=
  ⟨"宾馆、影剧院、歌（舞）厅等场所的音频、视频设备开机时", "本分句依上下文确定的适用主体", "", "播放针对性的消防安全提示", .duty⟩
theorem rule_93335003cc38_37 (e : Evidence) :
    review check_93335003cc38_37 e = outcome check_93335003cc38_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_93335003cc38_37.context = .yes ∧ e.party check_93335003cc38_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93335003cc38_37.action = .yes ∧ qualification check_93335003cc38_37 e = .yes :=
  review_iff check_93335003cc38_37 e
example : tests check_93335003cc38_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十九条（节选）　业主、物业使用人对侵害其合法权益的行为，可以依法提起诉讼；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ff0fc08b1af_49 : Rule :=
  ⟨"业主、物业使用人对侵害其合法权益的行为，", "本分句依上下文确定的适用主体", "", "依法提起诉讼", .choice⟩
theorem rule_0ff0fc08b1af_49 (e : Evidence) :
    review check_0ff0fc08b1af_49 e = outcome check_0ff0fc08b1af_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff0fc08b1af_49.context = .yes ∧ e.party check_0ff0fc08b1af_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff0fc08b1af_49.action = .yes ∧ qualification check_0ff0fc08b1af_49 e = .yes :=
  review_iff check_0ff0fc08b1af_49 e
example : tests check_0ff0fc08b1af_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第二十三条（节选）　未经检测或者检测不合格的，不得向医疗机构提供。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9dd445fd9ce9_23 : Rule :=
  ⟨"未经检测或者检测不合格的，", "本分句依上下文确定的适用主体", "", "向医疗机构提供", .ban⟩
theorem rule_9dd445fd9ce9_23 (e : Evidence) :
    review check_9dd445fd9ce9_23 e = outcome check_9dd445fd9ce9_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd445fd9ce9_23.context = .yes ∧ e.party check_9dd445fd9ce9_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd445fd9ce9_23.action = .yes ∧ qualification check_9dd445fd9ce9_23 e = .yes :=
  review_iff check_9dd445fd9ce9_23 e
example : tests check_9dd445fd9ce9_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第十二条（节选）　应当遵守职业道德规范，文明行医，优质服务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ae5cdf40cfd9_12 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "遵守职业道德规范，文明行医，优质服务", .duty⟩
theorem rule_ae5cdf40cfd9_12 (e : Evidence) :
    review check_ae5cdf40cfd9_12 e = outcome check_ae5cdf40cfd9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae5cdf40cfd9_12.context = .yes ∧ e.party check_ae5cdf40cfd9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae5cdf40cfd9_12.action = .yes ∧ qualification check_ae5cdf40cfd9_12 e = .yes :=
  review_iff check_ae5cdf40cfd9_12 e
example : tests check_ae5cdf40cfd9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
