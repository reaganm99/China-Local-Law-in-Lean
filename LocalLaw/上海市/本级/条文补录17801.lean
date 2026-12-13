import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第七条（节选）　代表通过“上海市人大代表建议、批评和意见网上处理系统”提交建议、批评和意见，也可以通过书面形式提交。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_51bcb0cf8e0a_7 : Rule :=
  ⟨"代表通过“上海市人大代表建议、批评和意见网上处理系统”提交建议、批评和意见，也", "本分句依上下文确定的适用主体", "", "通过书面形式提交", .choice⟩
theorem rule_51bcb0cf8e0a_7 (e : Evidence) :
    review check_51bcb0cf8e0a_7 e = outcome check_51bcb0cf8e0a_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_51bcb0cf8e0a_7.context = .yes ∧ e.party check_51bcb0cf8e0a_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51bcb0cf8e0a_7.action = .yes ∧ qualification check_51bcb0cf8e0a_7 e = .yes :=
  review_iff check_51bcb0cf8e0a_7 e
example : tests check_51bcb0cf8e0a_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十七条（节选）　家庭农场从事种植业、养殖业的，执行本市农业生产电价，并可以参照农民专业合作社执行农业分时电价。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b4a32d80851a_17 : Rule :=
  ⟨"家庭农场从事种植业、养殖业的，执行本市农业生产电价，并", "本分句依上下文确定的适用主体", "", "参照农民专业合作社执行农业分时电价", .choice⟩
theorem rule_b4a32d80851a_17 (e : Evidence) :
    review check_b4a32d80851a_17 e = outcome check_b4a32d80851a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_b4a32d80851a_17.context = .yes ∧ e.party check_b4a32d80851a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b4a32d80851a_17.action = .yes ∧ qualification check_b4a32d80851a_17 e = .yes :=
  review_iff check_b4a32d80851a_17 e
example : tests check_b4a32d80851a_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第四十二条（节选）　选举人对代表候选人可以投赞成票，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c4eb1675a11e_42 : Rule :=
  ⟨"选举人对代表候选人", "本分句依上下文确定的适用主体", "", "投赞成票", .choice⟩
theorem rule_c4eb1675a11e_42 (e : Evidence) :
    review check_c4eb1675a11e_42 e = outcome check_c4eb1675a11e_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4eb1675a11e_42.context = .yes ∧ e.party check_c4eb1675a11e_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4eb1675a11e_42.action = .yes ∧ qualification check_c4eb1675a11e_42 e = .yes :=
  review_iff check_c4eb1675a11e_42 e
example : tests check_c4eb1675a11e_42 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十七条（节选）　更新行动计划应当明确区域范围、目标定位、更新内容、统筹主体要求、时序安排、政策措施等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b4826a0ef79_17 : Rule :=
  ⟨"更新行动计划", "本分句依上下文确定的适用主体", "", "明确区域范围、目标定位、更新内容、统筹主体要求、时序安排、政策措施等", .duty⟩
theorem rule_6b4826a0ef79_17 (e : Evidence) :
    review check_6b4826a0ef79_17 e = outcome check_6b4826a0ef79_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b4826a0ef79_17.context = .yes ∧ e.party check_6b4826a0ef79_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b4826a0ef79_17.action = .yes ∧ qualification check_6b4826a0ef79_17 e = .yes :=
  review_iff check_6b4826a0ef79_17 e
example : tests check_6b4826a0ef79_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第三十四条（节选）　在优秀历史建筑的周边建设控制范围内新建、扩建、改建以及修缮建筑的，应当在使用性质、高度、体量、立面、材料、色彩等方面与优秀历史建筑相协调，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6b4826a0ef79_34 : Rule :=
  ⟨"在优秀历史建筑的周边建设控制范围内新建、扩建、改建以及修缮建筑的，", "本分句依上下文确定的适用主体", "", "在使用性质、高度、体量、立面、材料、色彩等方面与优秀历史建筑相协调", .duty⟩
theorem rule_6b4826a0ef79_34 (e : Evidence) :
    review check_6b4826a0ef79_34 e = outcome check_6b4826a0ef79_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6b4826a0ef79_34.context = .yes ∧ e.party check_6b4826a0ef79_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6b4826a0ef79_34.action = .yes ∧ qualification check_6b4826a0ef79_34 e = .yes :=
  review_iff check_6b4826a0ef79_34 e
example : tests check_6b4826a0ef79_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十条（节选）　供电企业依照前款规定征收差别电价电费的，差别部分电费应当单独立账管理，上缴市级财政。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8cf39f0bccc5_20 : Rule :=
  ⟨"供电企业依照前款规定征收差别电价电费的，差别部分电费", "本分句依上下文确定的适用主体", "", "单独立账管理，上缴市级财政", .duty⟩
theorem rule_8cf39f0bccc5_20 (e : Evidence) :
    review check_8cf39f0bccc5_20 e = outcome check_8cf39f0bccc5_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cf39f0bccc5_20.context = .yes ∧ e.party check_8cf39f0bccc5_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cf39f0bccc5_20.action = .yes ∧ qualification check_8cf39f0bccc5_20 e = .yes :=
  review_iff check_8cf39f0bccc5_20 e
example : tests check_8cf39f0bccc5_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第三十五条（节选）　相关市级负有安全生产监督管理职责的部门应当对前款规定的数据报送的范围、要素和路径等制定指南或者规范。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_52431c4bad2c_35 : Rule :=
  ⟨"本条适用范围与共同条件", "相关市级负有安全生产监督管理职责的部门", "", "对前款规定的数据报送的范围、要素和路径等制定指南或者规范", .duty⟩
theorem rule_52431c4bad2c_35 (e : Evidence) :
    review check_52431c4bad2c_35 e = outcome check_52431c4bad2c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_35.context = .yes ∧ e.party check_52431c4bad2c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_35.action = .yes ∧ qualification check_52431c4bad2c_35 e = .yes :=
  review_iff check_52431c4bad2c_35 e
example : tests check_52431c4bad2c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十五条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_862463fa6200_25 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_862463fa6200_25 (e : Evidence) :
    review check_862463fa6200_25 e = outcome check_862463fa6200_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_862463fa6200_25.context = .yes ∧ e.party check_862463fa6200_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_862463fa6200_25.action = .yes ∧ qualification check_862463fa6200_25 e = .yes :=
  review_iff check_862463fa6200_25 e
example : tests check_862463fa6200_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第十六条（节选）　有条件按时足额发放的地区，也可以由乡、镇人民政府负责管理。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_338df1f281c2_16 : Rule :=
  ⟨"有条件按时足额发放的地区，也", "本分句依上下文确定的适用主体", "", "由乡、镇人民政府负责管理", .choice⟩
theorem rule_338df1f281c2_16 (e : Evidence) :
    review check_338df1f281c2_16 e = outcome check_338df1f281c2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_338df1f281c2_16.context = .yes ∧ e.party check_338df1f281c2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_338df1f281c2_16.action = .yes ∧ qualification check_338df1f281c2_16 e = .yes :=
  review_iff check_338df1f281c2_16 e
example : tests check_338df1f281c2_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第十七条（节选）　举行集会、游行、示威，应当按照主管机关许可的事项和平地进行，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb353d980f9d_17 : Rule :=
  ⟨"举行集会、游行、示威，", "本分句依上下文确定的适用主体", "", "按照主管机关许可的事项和平地进行", .duty⟩
theorem rule_eb353d980f9d_17 (e : Evidence) :
    review check_eb353d980f9d_17 e = outcome check_eb353d980f9d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb353d980f9d_17.context = .yes ∧ e.party check_eb353d980f9d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb353d980f9d_17.action = .yes ∧ qualification check_eb353d980f9d_17 e = .yes :=
  review_iff check_eb353d980f9d_17 e
example : tests check_eb353d980f9d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第二十七条（节选）　用人单位招用人员，公共就业服务机构、公共人才服务机构和经营性人力资源服务机构（以下统称人力资源服务机构）从事人力资源服务，应当向劳动者提供平等的就业条件和公平的就业机会，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cec54cbf2876_27 : Rule :=
  ⟨"用人单位招用人员，公共就业服务机构、公共人才服务机构和经营性人力资源服务机构（以下统称人力资源服务机构）从事人力资源服务，", "本分句依上下文确定的适用主体", "", "向劳动者提供平等的就业条件和公平的就业机会", .duty⟩
theorem rule_cec54cbf2876_27 (e : Evidence) :
    review check_cec54cbf2876_27 e = outcome check_cec54cbf2876_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec54cbf2876_27.context = .yes ∧ e.party check_cec54cbf2876_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec54cbf2876_27.action = .yes ∧ qualification check_cec54cbf2876_27 e = .yes :=
  review_iff check_cec54cbf2876_27 e
example : tests check_cec54cbf2876_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第三十一条（节选）　卫生健康、公安等部门和市大数据中心应当依法严格控制前款规定信息的查询、开放范围。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cec54cbf2876_31 : Rule :=
  ⟨"卫生健康、公安等部门和市大数据中心", "本分句依上下文确定的适用主体", "依法", "严格控制前款规定信息的查询、开放范围", .duty⟩
theorem rule_cec54cbf2876_31 (e : Evidence) :
    review check_cec54cbf2876_31 e = outcome check_cec54cbf2876_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_cec54cbf2876_31.context = .yes ∧ e.party check_cec54cbf2876_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cec54cbf2876_31.action = .yes ∧ qualification check_cec54cbf2876_31 e = .yes :=
  review_iff check_cec54cbf2876_31 e
example : tests check_cec54cbf2876_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第三十一条（节选）　本市应征入伍的义务兵及其家属，有权享受国家和本市规定的对义务兵及其家属的各项优待。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_881baf7c18cf_31 : Rule :=
  ⟨"本市应征入伍的义务兵及其家属，", "本分句依上下文确定的适用主体", "", "享受国家和本市规定的对义务兵及其家属的各项优待", .right⟩
theorem rule_881baf7c18cf_31 (e : Evidence) :
    review check_881baf7c18cf_31 e = outcome check_881baf7c18cf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_31.context = .yes ∧ e.party check_881baf7c18cf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_31.action = .yes ∧ qualification check_881baf7c18cf_31 e = .yes :=
  review_iff check_881baf7c18cf_31 e
example : tests check_881baf7c18cf_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第十八条（节选）　不得有虚假的急救呼叫行为，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_28c4a859cadc_18 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "有虚假的急救呼叫行为", .ban⟩
theorem rule_28c4a859cadc_18 (e : Evidence) :
    review check_28c4a859cadc_18 e = outcome check_28c4a859cadc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c4a859cadc_18.context = .yes ∧ e.party check_28c4a859cadc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c4a859cadc_18.action = .yes ∧ qualification check_28c4a859cadc_18 e = .yes :=
  review_iff check_28c4a859cadc_18 e
example : tests check_28c4a859cadc_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十一条（节选）　对不按照规定为执行急救任务的救护车让行的车辆和行人，院前急救机构可以将车辆或者行人阻碍救护车通行的情形通过视频记录固定证据。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_28c4a859cadc_51 : Rule :=
  ⟨"对不按照规定为执行急救任务的救护车让行的车辆和行人", "院前急救机构", "", "将车辆或者行人阻碍救护车通行的情形通过视频记录固定证据", .choice⟩
theorem rule_28c4a859cadc_51 (e : Evidence) :
    review check_28c4a859cadc_51 e = outcome check_28c4a859cadc_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c4a859cadc_51.context = .yes ∧ e.party check_28c4a859cadc_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c4a859cadc_51.action = .yes ∧ qualification check_28c4a859cadc_51 e = .yes :=
  review_iff check_28c4a859cadc_51 e
example : tests check_28c4a859cadc_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十三条（节选）　患者及其家属应当遵从院前急救机构、院内急救机构的安排，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_28c4a859cadc_53 : Rule :=
  ⟨"患者及其家属", "本分句依上下文确定的适用主体", "", "遵从院前急救机构、院内急救机构的安排", .duty⟩
theorem rule_28c4a859cadc_53 (e : Evidence) :
    review check_28c4a859cadc_53 e = outcome check_28c4a859cadc_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c4a859cadc_53.context = .yes ∧ e.party check_28c4a859cadc_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c4a859cadc_53.action = .yes ∧ qualification check_28c4a859cadc_53 e = .yes :=
  review_iff check_28c4a859cadc_53 e
example : tests check_28c4a859cadc_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十七条（节选）　自然人、法人和非法人组织开展数据处理活动、行使相关数据权益，应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德，诚实守信，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_73ae098bb7c2_17 : Rule :=
  ⟨"自然人、法人和非法人组织开展数据处理活动、行使相关数据权益，", "本分句依上下文确定的适用主体", "", "遵守法律、法规，尊重社会公德和伦理，遵守商业道德，诚实守信", .duty⟩
theorem rule_73ae098bb7c2_17 (e : Evidence) :
    review check_73ae098bb7c2_17 e = outcome check_73ae098bb7c2_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_73ae098bb7c2_17.context = .yes ∧ e.party check_73ae098bb7c2_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73ae098bb7c2_17.action = .yes ∧ qualification check_73ae098bb7c2_17 e = .yes :=
  review_iff check_73ae098bb7c2_17 e
example : tests check_73ae098bb7c2_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十三条（节选）　村民选举委员会应当按照公开、公平、公正的原则帮助村民了解村民委员会成员候选人，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c9dfe2428413_13 : Rule :=
  ⟨"本条适用范围与共同条件", "村民选举委员会", "", "按照公开、公平、公正的原则帮助村民了解村民委员会成员候选人", .duty⟩
theorem rule_c9dfe2428413_13 (e : Evidence) :
    review check_c9dfe2428413_13 e = outcome check_c9dfe2428413_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9dfe2428413_13.context = .yes ∧ e.party check_c9dfe2428413_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9dfe2428413_13.action = .yes ∧ qualification check_c9dfe2428413_13 e = .yes :=
  review_iff check_c9dfe2428413_13 e
example : tests check_c9dfe2428413_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十条（节选）　河道管理范围内的建设项目，按照国家有关法律、法规，进行竣工验收，并应当服从市水行政主管部门或者区河道行政主管部门的安全管理。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b15b03ef2e8b_20 : Rule :=
  ⟨"河道管理范围内的建设项目，按照国家有关法律、法规，进行竣工验收，并", "本分句依上下文确定的适用主体", "", "服从市水行政主管部门或者区河道行政主管部门的安全管理", .duty⟩
theorem rule_b15b03ef2e8b_20 (e : Evidence) :
    review check_b15b03ef2e8b_20 e = outcome check_b15b03ef2e8b_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b15b03ef2e8b_20.context = .yes ∧ e.party check_b15b03ef2e8b_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b15b03ef2e8b_20.action = .yes ∧ qualification check_b15b03ef2e8b_20 e = .yes :=
  review_iff check_b15b03ef2e8b_20 e
example : tests check_b15b03ef2e8b_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第十三条（节选）　有工作单位的公民，可以由所在单位组织献血，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_467b73f31d73_13 : Rule :=
  ⟨"有工作单位的公民，", "本分句依上下文确定的适用主体", "", "由所在单位组织献血", .choice⟩
theorem rule_467b73f31d73_13 (e : Evidence) :
    review check_467b73f31d73_13 e = outcome check_467b73f31d73_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_467b73f31d73_13.context = .yes ∧ e.party check_467b73f31d73_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_467b73f31d73_13.action = .yes ∧ qualification check_467b73f31d73_13 e = .yes :=
  review_iff check_467b73f31d73_13 e
example : tests check_467b73f31d73_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第三十五条（节选）　前款规定的期限自失信行为或者事件终止之日起计算，失信信息查询期限届满的，市公共信用信息服务中心、信用服务机构等不得提供查询。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a75a1106ebe2_35 : Rule :=
  ⟨"前款规定的期限自失信行为或者事件终止之日起计算，失信信息查询期限届满的，市公共信用信息服务中心、信用服务机构等", "本分句依上下文确定的适用主体", "", "提供查询", .ban⟩
theorem rule_a75a1106ebe2_35 (e : Evidence) :
    review check_a75a1106ebe2_35 e = outcome check_a75a1106ebe2_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a75a1106ebe2_35.context = .yes ∧ e.party check_a75a1106ebe2_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a75a1106ebe2_35.action = .yes ∧ qualification check_a75a1106ebe2_35 e = .yes :=
  review_iff check_a75a1106ebe2_35 e
example : tests check_a75a1106ebe2_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第四十四条（节选）　制定前款规定的标准，应当参考本市经济社会发展水平、居民生活水平和居民消费价格指数、困难家庭维持基本生活必需的费用等因素确定，并适时进行调整。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f63336d1b683_44 : Rule :=
  ⟨"制定前款规定的标准，", "本分句依上下文确定的适用主体", "", "参考本市经济社会发展水平、居民生活水平和居民消费价格指数、困难家庭维持基本生活必需的费用等因素确定，并适时进行调整", .duty⟩
theorem rule_f63336d1b683_44 (e : Evidence) :
    review check_f63336d1b683_44 e = outcome check_f63336d1b683_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_f63336d1b683_44.context = .yes ∧ e.party check_f63336d1b683_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f63336d1b683_44.action = .yes ∧ qualification check_f63336d1b683_44 e = .yes :=
  review_iff check_f63336d1b683_44 e
example : tests check_f63336d1b683_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十八条（节选）　以船体外板为液货舱周界（包括单舷单底、双舷单底、单舷双底）的载运散装液体危险货物船舶，禁止在本市长江干流、黄浦江及其他内河通航水域停泊和作业。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9a97b3fe4cc8_18 : Rule :=
  ⟨"以船体外板为液货舱周界（包括单舷单底、双舷单底、单舷双底）的载运散装液体危险货物船舶，", "本分句依上下文确定的适用主体", "", "在本市长江干流、黄浦江及其他内河通航水域停泊和作业", .ban⟩
theorem rule_9a97b3fe4cc8_18 (e : Evidence) :
    review check_9a97b3fe4cc8_18 e = outcome check_9a97b3fe4cc8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a97b3fe4cc8_18.context = .yes ∧ e.party check_9a97b3fe4cc8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a97b3fe4cc8_18.action = .yes ∧ qualification check_9a97b3fe4cc8_18 e = .yes :=
  review_iff check_9a97b3fe4cc8_18 e
example : tests check_9a97b3fe4cc8_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第二十五条（节选）　禁止由他人替代记分，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6554fedcb342_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "由他人替代记分", .ban⟩
theorem rule_6554fedcb342_25 (e : Evidence) :
    review check_6554fedcb342_25 e = outcome check_6554fedcb342_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_25.context = .yes ∧ e.party check_6554fedcb342_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_25.action = .yes ∧ qualification check_6554fedcb342_25 e = .yes :=
  review_iff check_6554fedcb342_25 e
example : tests check_6554fedcb342_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第三十条（节选）　采取前款规定的交通管理措施，应当通过设置交通标志、标线或者发布通知、决定等方式明示。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6554fedcb342_30 : Rule :=
  ⟨"采取前款规定的交通管理措施，", "本分句依上下文确定的适用主体", "", "通过设置交通标志、标线或者发布通知、决定等方式明示", .duty⟩
theorem rule_6554fedcb342_30 (e : Evidence) :
    review check_6554fedcb342_30 e = outcome check_6554fedcb342_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6554fedcb342_30.context = .yes ∧ e.party check_6554fedcb342_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6554fedcb342_30.action = .yes ∧ qualification check_6554fedcb342_30 e = .yes :=
  review_iff check_6554fedcb342_30 e
example : tests check_6554fedcb342_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十一条（节选）　公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并可以依托符合观护条件的企业事业单位、社会组织等建立社会观护基地。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_861079669184_51 : Rule :=
  ⟨"公安机关、人民检察院、人民法院依法开展未成年人社会观护工作，并", "本分句依上下文确定的适用主体", "", "依托符合观护条件的企业事业单位、社会组织等建立社会观护基地", .choice⟩
theorem rule_861079669184_51 (e : Evidence) :
    review check_861079669184_51 e = outcome check_861079669184_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_861079669184_51.context = .yes ∧ e.party check_861079669184_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861079669184_51.action = .yes ∧ qualification check_861079669184_51 e = .yes :=
  review_iff check_861079669184_51 e
example : tests check_861079669184_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
