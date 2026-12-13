import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十五条（节选）　在处理确认不侵犯专利权纠纷的过程中,专利权人或者利害关系人因专利权受到侵犯请求市专利管理部门处理的,市专利管理部门可以合并处理;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_46af0c27b3cf_15 : Rule :=
  ⟨"本条适用范围与共同条件", "在处理确认不侵犯专利权纠纷的过程中,专利权人或者利害关系人因专利权受到侵犯请求市专利管理部门处理的,市专利管理部门", "", "合并处理", .choice⟩
theorem rule_46af0c27b3cf_15 (e : Evidence) :
    review check_46af0c27b3cf_15 e = outcome check_46af0c27b3cf_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_46af0c27b3cf_15.context = .yes ∧ e.party check_46af0c27b3cf_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46af0c27b3cf_15.action = .yes ∧ qualification check_46af0c27b3cf_15 e = .yes :=
  review_iff check_46af0c27b3cf_15 e
example : tests check_46af0c27b3cf_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十七条（节选）　市专利管理部门处理确认不侵犯专利权纠纷,认定请求人实施的技术不侵犯专利权的,可以作出确认不侵权的决定;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_46af0c27b3cf_17 : Rule :=
  ⟨"市专利管理部门处理确认不侵犯专利权纠纷,认定请求人实施的技术不侵犯专利权的,", "本分句依上下文确定的适用主体", "", "作出确认不侵权的决定", .choice⟩
theorem rule_46af0c27b3cf_17 (e : Evidence) :
    review check_46af0c27b3cf_17 e = outcome check_46af0c27b3cf_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_46af0c27b3cf_17.context = .yes ∧ e.party check_46af0c27b3cf_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46af0c27b3cf_17.action = .yes ∧ qualification check_46af0c27b3cf_17 e = .yes :=
  review_iff check_46af0c27b3cf_17 e
example : tests check_46af0c27b3cf_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第六条（节选）　禁止任何单位和个人侵占、哄抢、破坏或采取非法先行登记保存、查封、扣押、冻结、没收等方式侵犯个体工商户和私营企业的合法财产。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f5bed2c6b44f_6 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人侵占、哄抢、破坏或采取非法先行登记保存、查封、扣押、冻结、没收等方式侵犯个体工商户和私营企业的合法财产", .ban⟩
theorem rule_f5bed2c6b44f_6 (e : Evidence) :
    review check_f5bed2c6b44f_6 e = outcome check_f5bed2c6b44f_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5bed2c6b44f_6.context = .yes ∧ e.party check_f5bed2c6b44f_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5bed2c6b44f_6.action = .yes ∧ qualification check_f5bed2c6b44f_6 e = .yes :=
  review_iff check_f5bed2c6b44f_6 e
example : tests check_f5bed2c6b44f_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十条（节选）　代表建议、批评和意见应当实事求是，一事一议，事由清楚，意见具体，通过书面形式或者代表建议管理系统提交。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c242b95790f_10 : Rule :=
  ⟨"本条适用范围与共同条件", "代表建议、批评和意见", "", "实事求是，一事一议，事由清楚，意见具体，通过书面形式或者代表建议管理系统提交", .duty⟩
theorem rule_7c242b95790f_10 (e : Evidence) :
    review check_7c242b95790f_10 e = outcome check_7c242b95790f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c242b95790f_10.context = .yes ∧ e.party check_7c242b95790f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c242b95790f_10.action = .yes ∧ qualification check_7c242b95790f_10 e = .yes :=
  review_iff check_7c242b95790f_10 e
example : tests check_7c242b95790f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十八条（节选）　因雨、雪、雾等恶劣天气或者突发性事故影响高速公路行车安全时,公路管理机构应当会同公安机关采取防范措施;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f40cfcc2e551_18 : Rule :=
  ⟨"本条适用范围与共同条件", "因雨、雪、雾等恶劣天气或者突发性事故影响高速公路行车安全时,公路管理机构", "", "会同公安机关采取防范措施", .duty⟩
theorem rule_f40cfcc2e551_18 (e : Evidence) :
    review check_f40cfcc2e551_18 e = outcome check_f40cfcc2e551_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_f40cfcc2e551_18.context = .yes ∧ e.party check_f40cfcc2e551_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f40cfcc2e551_18.action = .yes ∧ qualification check_f40cfcc2e551_18 e = .yes :=
  review_iff check_f40cfcc2e551_18 e
example : tests check_f40cfcc2e551_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第四十条（节选）　当事人对行政处罚决定不服的,可以依法申请行政复议或者提起行政诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f40cfcc2e551_40 : Rule :=
  ⟨"当事人对行政处罚决定不服的,", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_f40cfcc2e551_40 (e : Evidence) :
    review check_f40cfcc2e551_40 e = outcome check_f40cfcc2e551_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_f40cfcc2e551_40.context = .yes ∧ e.party check_f40cfcc2e551_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f40cfcc2e551_40.action = .yes ∧ qualification check_f40cfcc2e551_40 e = .yes :=
  review_iff check_f40cfcc2e551_40 e
example : tests check_f40cfcc2e551_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十条（节选）　在再生水集中供水规划覆盖区域的新建、扩建、改建工程项目,应当按照规定建设再生水利用设施;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b925ffb6665_10 : Rule :=
  ⟨"在再生水集中供水规划覆盖区域的新建、扩建、改建工程项目,", "本分句依上下文确定的适用主体", "", "按照规定建设再生水利用设施", .duty⟩
theorem rule_4b925ffb6665_10 (e : Evidence) :
    review check_4b925ffb6665_10 e = outcome check_4b925ffb6665_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b925ffb6665_10.context = .yes ∧ e.party check_4b925ffb6665_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b925ffb6665_10.action = .yes ∧ qualification check_4b925ffb6665_10 e = .yes :=
  review_iff check_4b925ffb6665_10 e
example : tests check_4b925ffb6665_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十条（节选）　新建、扩建、改建城市道路时,应当确定城市公共汽车客运服务设施用地;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aad1d9883f2f_10 : Rule :=
  ⟨"新建、扩建、改建城市道路时,", "本分句依上下文确定的适用主体", "", "确定城市公共汽车客运服务设施用地", .duty⟩
theorem rule_aad1d9883f2f_10 (e : Evidence) :
    review check_aad1d9883f2f_10 e = outcome check_aad1d9883f2f_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_10.context = .yes ∧ e.party check_aad1d9883f2f_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_10.action = .yes ∧ qualification check_aad1d9883f2f_10 e = .yes :=
  review_iff check_aad1d9883f2f_10 e
example : tests check_aad1d9883f2f_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十四条（节选）　不同线路的同一站点应当冠同一名称。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aad1d9883f2f_34 : Rule :=
  ⟨"不同线路的同一站点", "本分句依上下文确定的适用主体", "", "冠同一名称", .duty⟩
theorem rule_aad1d9883f2f_34 (e : Evidence) :
    review check_aad1d9883f2f_34 e = outcome check_aad1d9883f2f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_34.context = .yes ∧ e.party check_aad1d9883f2f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_34.action = .yes ∧ qualification check_aad1d9883f2f_34 e = .yes :=
  review_iff check_aad1d9883f2f_34 e
example : tests check_aad1d9883f2f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的,可以依法申请行政复议或者提起行政诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aad1d9883f2f_42 : Rule :=
  ⟨"当事人对行政处罚决定不服的,", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_aad1d9883f2f_42 (e : Evidence) :
    review check_aad1d9883f2f_42 e = outcome check_aad1d9883f2f_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_42.context = .yes ∧ e.party check_aad1d9883f2f_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_42.action = .yes ∧ qualification check_aad1d9883f2f_42 e = .yes :=
  review_iff check_aad1d9883f2f_42 e
example : tests check_aad1d9883f2f_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第二十八条（节选）　自费改建、扩建的房屋及变更的附属设备，在依法或依约终止租赁合同时，不得自行拆除，房产出租单位不予补偿。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b8f453a6c21_28 : Rule :=
  ⟨"自费改建、扩建的房屋及变更的附属设备，在依法或依约终止租赁合同时，", "本分句依上下文确定的适用主体", "", "自行拆除，房产出租单位不予补偿", .ban⟩
theorem rule_4b8f453a6c21_28 (e : Evidence) :
    review check_4b8f453a6c21_28 e = outcome check_4b8f453a6c21_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8f453a6c21_28.context = .yes ∧ e.party check_4b8f453a6c21_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8f453a6c21_28.action = .yes ∧ qualification check_4b8f453a6c21_28 e = .yes :=
  review_iff check_4b8f453a6c21_28 e
example : tests check_4b8f453a6c21_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第三条（节选）　城市管理综合行政执法应当坚持以人民为中心，坚持处罚与教育、管理与服务相结合，坚持权责一致、协同高效，做到严格、规范、公正、文明执法。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_606dcbaa7d03_3 : Rule :=
  ⟨"城市管理综合行政执法", "本分句依上下文确定的适用主体", "", "坚持以人民为中心，坚持处罚与教育、管理与服务相结合，坚持权责一致、协同高效，做到严格、规范、公正、文明执法", .duty⟩
theorem rule_606dcbaa7d03_3 (e : Evidence) :
    review check_606dcbaa7d03_3 e = outcome check_606dcbaa7d03_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_606dcbaa7d03_3.context = .yes ∧ e.party check_606dcbaa7d03_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_606dcbaa7d03_3.action = .yes ∧ qualification check_606dcbaa7d03_3 e = .yes :=
  review_iff check_606dcbaa7d03_3 e
example : tests check_606dcbaa7d03_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二十四条（节选）　海岸带范围内，禁止新建高层建筑，严格控制建筑密度、建筑体量、容积率。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f8e0212388ad_24 : Rule :=
  ⟨"海岸带范围内，", "本分句依上下文确定的适用主体", "", "新建高层建筑，严格控制建筑密度、建筑体量、容积率", .ban⟩
theorem rule_f8e0212388ad_24 (e : Evidence) :
    review check_f8e0212388ad_24 e = outcome check_f8e0212388ad_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8e0212388ad_24.context = .yes ∧ e.party check_f8e0212388ad_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8e0212388ad_24.action = .yes ∧ qualification check_f8e0212388ad_24 e = .yes :=
  review_iff check_f8e0212388ad_24 e
example : tests check_f8e0212388ad_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十二条（节选）　各级人民政府和有关部门在安全生产监督管理工作中应当严格遵守法律法规的规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_95956739203e_52 : Rule :=
  ⟨"各级人民政府和有关部门在安全生产监督管理工作中", "本分句依上下文确定的适用主体", "", "严格遵守法律法规的规定", .duty⟩
theorem rule_95956739203e_52 (e : Evidence) :
    review check_95956739203e_52 e = outcome check_95956739203e_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_95956739203e_52.context = .yes ∧ e.party check_95956739203e_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95956739203e_52.action = .yes ∧ qualification check_95956739203e_52 e = .yes :=
  review_iff check_95956739203e_52 e
example : tests check_95956739203e_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第十七条（节选）　所在单位应当给予两周的捐献时间，正常发放捐献期间的工资和其他福利待遇。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_64e46ae96f62_17 : Rule :=
  ⟨"本条适用范围与共同条件", "所在单位", "", "给予两周的捐献时间，正常发放捐献期间的工资和其他福利待遇", .duty⟩
theorem rule_64e46ae96f62_17 (e : Evidence) :
    review check_64e46ae96f62_17 e = outcome check_64e46ae96f62_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_64e46ae96f62_17.context = .yes ∧ e.party check_64e46ae96f62_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64e46ae96f62_17.action = .yes ∧ qualification check_64e46ae96f62_17 e = .yes :=
  review_iff check_64e46ae96f62_17 e
example : tests check_64e46ae96f62_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三十二条（节选）　禁止建设破坏景观的工程项目。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2825c2053589_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "建设破坏景观的工程项目", .ban⟩
theorem rule_2825c2053589_32 (e : Evidence) :
    review check_2825c2053589_32 e = outcome check_2825c2053589_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2825c2053589_32.context = .yes ∧ e.party check_2825c2053589_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2825c2053589_32.action = .yes ∧ qualification check_2825c2053589_32 e = .yes :=
  review_iff check_2825c2053589_32 e
example : tests check_2825c2053589_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十八条（节选）　涉及相关房屋附着物的，其所有权人或者使用人应当按照要求排除妨碍。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_967f3f687f43_28 : Rule :=
  ⟨"涉及相关房屋附着物的，其所有权人或者使用人", "本分句依上下文确定的适用主体", "", "按照要求排除妨碍", .duty⟩
theorem rule_967f3f687f43_28 (e : Evidence) :
    review check_967f3f687f43_28 e = outcome check_967f3f687f43_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_967f3f687f43_28.context = .yes ∧ e.party check_967f3f687f43_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_967f3f687f43_28.action = .yes ∧ qualification check_967f3f687f43_28 e = .yes :=
  review_iff check_967f3f687f43_28 e
example : tests check_967f3f687f43_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的,可以依法申请行政复议或者提起行政诉讼。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_628777519e11_41 : Rule :=
  ⟨"当事人对行政处罚决定不服的,", "本分句依上下文确定的适用主体", "", "依法申请行政复议或者提起行政诉讼", .choice⟩
theorem rule_628777519e11_41 (e : Evidence) :
    review check_628777519e11_41 e = outcome check_628777519e11_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_628777519e11_41.context = .yes ∧ e.party check_628777519e11_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628777519e11_41.action = .yes ∧ qualification check_628777519e11_41 e = .yes :=
  review_iff check_628777519e11_41 e
example : tests check_628777519e11_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十五条（节选）　禁止在禁渔区、禁渔期进行捕捞;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0072a0012f50_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在禁渔区、禁渔期进行捕捞", .ban⟩
theorem rule_0072a0012f50_25 (e : Evidence) :
    review check_0072a0012f50_25 e = outcome check_0072a0012f50_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0072a0012f50_25.context = .yes ∧ e.party check_0072a0012f50_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0072a0012f50_25.action = .yes ∧ qualification check_0072a0012f50_25 e = .yes :=
  review_iff check_0072a0012f50_25 e
example : tests check_0072a0012f50_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十条（节选）　不得造成领海基点及其周边环境的侵蚀、淤积、损害，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aaa49c3aa5b6_30 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "造成领海基点及其周边环境的侵蚀、淤积、损害", .ban⟩
theorem rule_aaa49c3aa5b6_30 (e : Evidence) :
    review check_aaa49c3aa5b6_30 e = outcome check_aaa49c3aa5b6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa49c3aa5b6_30.context = .yes ∧ e.party check_aaa49c3aa5b6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa49c3aa5b6_30.action = .yes ∧ qualification check_aaa49c3aa5b6_30 e = .yes :=
  review_iff check_aaa49c3aa5b6_30 e
example : tests check_aaa49c3aa5b6_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第三十三条（节选）　禁止在海上焚烧废弃物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aaa49c3aa5b6_33 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在海上焚烧废弃物", .ban⟩
theorem rule_aaa49c3aa5b6_33 (e : Evidence) :
    review check_aaa49c3aa5b6_33 e = outcome check_aaa49c3aa5b6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa49c3aa5b6_33.context = .yes ∧ e.party check_aaa49c3aa5b6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa49c3aa5b6_33.action = .yes ∧ qualification check_aaa49c3aa5b6_33 e = .yes :=
  review_iff check_aaa49c3aa5b6_33 e
example : tests check_aaa49c3aa5b6_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十六条（节选）　未记载的不动产共有人能够证明其为所有权人的，应当认定为业主。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8eaa158c8689_16 : Rule :=
  ⟨"未记载的不动产共有人能够证明其为所有权人的，", "本分句依上下文确定的适用主体", "", "认定为业主", .duty⟩
theorem rule_8eaa158c8689_16 (e : Evidence) :
    review check_8eaa158c8689_16 e = outcome check_8eaa158c8689_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_8eaa158c8689_16.context = .yes ∧ e.party check_8eaa158c8689_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8eaa158c8689_16.action = .yes ∧ qualification check_8eaa158c8689_16 e = .yes :=
  review_iff check_8eaa158c8689_16 e
example : tests check_8eaa158c8689_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十五条（节选）　市和环胶州湾有关区（市）人民政府、经济功能区管理机构和入胶州湾河流流经区域的区（市）人民政府农业农村主管部门和其他有关部门，应当指导农业生产者科学、合理使用化肥和农药、兽药，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d42550b1628a_35 : Rule :=
  ⟨"市和环胶州湾有关区（市）人民政府、经济功能区管理机构和入胶州湾河流流经区域的区（市）人民政府农业农村主管部门和其他有关部门，", "本分句依上下文确定的适用主体", "", "指导农业生产者科学、合理使用化肥和农药、兽药", .duty⟩
theorem rule_d42550b1628a_35 (e : Evidence) :
    review check_d42550b1628a_35 e = outcome check_d42550b1628a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d42550b1628a_35.context = .yes ∧ e.party check_d42550b1628a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d42550b1628a_35.action = .yes ∧ qualification check_d42550b1628a_35 e = .yes :=
  review_iff check_d42550b1628a_35 e
example : tests check_d42550b1628a_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十六条（节选）　禁止在胶州湾海域、岸滩和入胶州湾河流的河道管理范围内倾倒、堆放、填埋工业垃圾、生活垃圾、建筑废弃物、农业废弃物以及其他废弃物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d42550b1628a_36 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在胶州湾海域、岸滩和入胶州湾河流的河道管理范围内倾倒、堆放、填埋工业垃圾、生活垃圾、建筑废弃物、农业废弃物以及其他废弃物", .ban⟩
theorem rule_d42550b1628a_36 (e : Evidence) :
    review check_d42550b1628a_36 e = outcome check_d42550b1628a_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_d42550b1628a_36.context = .yes ∧ e.party check_d42550b1628a_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d42550b1628a_36.action = .yes ∧ qualification check_d42550b1628a_36 e = .yes :=
  review_iff check_d42550b1628a_36 e
example : tests check_d42550b1628a_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
