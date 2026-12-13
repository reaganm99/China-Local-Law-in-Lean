import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第二十八条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会审议决定，并且报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
可选行为记录
-/
def check_04048ecbfdd0_28 : Rule :=
  ⟨"列入会议议程的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", "授权市人民代表大会常务委员会审议决定，并且报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议", .ordinary⟩
theorem rule_04048ecbfdd0_28 (e : Evidence) :
    (review check_04048ecbfdd0_28 e = success check_04048ecbfdd0_28.mode ↔
      e.scope check_04048ecbfdd0_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_04048ecbfdd0_28 e = .yes ∧ e.actionRecord check_04048ecbfdd0_28.action = .yes) ∧
    (review check_04048ecbfdd0_28 e = .unused ↔
      e.scope check_04048ecbfdd0_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_04048ecbfdd0_28 e, unused_iff check_04048ecbfdd0_28 e⟩
example : tests check_04048ecbfdd0_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第九条（节选）　列入制定地方性法规规划和年度计划的立法项目，可以根据情况的变化和实际需要进行调整。
可选行为记录
-/
def check_3147a4f1ca12_9 : Rule :=
  ⟨"列入制定地方性法规规划和年度计划的立法项目，", "根据情况的变化和实际需要进行调整", .ordinary⟩
theorem rule_3147a4f1ca12_9 (e : Evidence) :
    (review check_3147a4f1ca12_9 e = success check_3147a4f1ca12_9.mode ↔
      e.scope check_3147a4f1ca12_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3147a4f1ca12_9 e = .yes ∧ e.actionRecord check_3147a4f1ca12_9.action = .yes) ∧
    (review check_3147a4f1ca12_9 e = .unused ↔
      e.scope check_3147a4f1ca12_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3147a4f1ca12_9 e, unused_iff check_3147a4f1ca12_9 e⟩
example : tests check_3147a4f1ca12_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第三十五条（节选）　法规案经两次常务委员会会议审议后，仍有重大问题需要进一步研究或者协调的，由主任会议提出，经常务委员会会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_3147a4f1ca12_35 : Rule :=
  ⟨"法规案经两次常务委员会会议审议后，仍有重大问题需要进一步研究或者协调的，由主任会议提出，经常务委员会会议同意，", "暂不付表决，交法制委员会和有关专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_3147a4f1ca12_35 (e : Evidence) :
    (review check_3147a4f1ca12_35 e = success check_3147a4f1ca12_35.mode ↔
      e.scope check_3147a4f1ca12_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3147a4f1ca12_35 e = .yes ∧ e.actionRecord check_3147a4f1ca12_35.action = .yes) ∧
    (review check_3147a4f1ca12_35 e = .unused ↔
      e.scope check_3147a4f1ca12_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3147a4f1ca12_35 e, unused_iff check_3147a4f1ca12_35 e⟩
example : tests check_3147a4f1ca12_35 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十二条（节选）　列入常务委员会会议议程的重要法规案，经主任会议决定，可以将法规草案或者法规草案有关条款在《南昌日报》或者其他媒体公布，征求意见。
可选行为记录
-/
def check_3147a4f1ca12_42 : Rule :=
  ⟨"列入常务委员会会议议程的重要法规案，经主任会议决定，", "将法规草案或者法规草案有关条款在《南昌日报》或者其他媒体公布，征求意见", .ordinary⟩
theorem rule_3147a4f1ca12_42 (e : Evidence) :
    (review check_3147a4f1ca12_42 e = success check_3147a4f1ca12_42.mode ↔
      e.scope check_3147a4f1ca12_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3147a4f1ca12_42 e = .yes ∧ e.actionRecord check_3147a4f1ca12_42.action = .yes) ∧
    (review check_3147a4f1ca12_42 e = .unused ↔
      e.scope check_3147a4f1ca12_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3147a4f1ca12_42 e, unused_iff check_3147a4f1ca12_42 e⟩
example : tests check_3147a4f1ca12_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十四条（节选）　出租汽车驾驶员对不遵守本条例第二十一条、第二十三条规定的乘客，可以拒绝提供客运服务。
可选行为记录
-/
def check_0f9b0e745a36_24 : Rule :=
  ⟨"出租汽车驾驶员对不遵守本条例第二十一条、第二十三条规定的乘客，", "拒绝提供客运服务", .ordinary⟩
theorem rule_0f9b0e745a36_24 (e : Evidence) :
    (review check_0f9b0e745a36_24 e = success check_0f9b0e745a36_24.mode ↔
      e.scope check_0f9b0e745a36_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0f9b0e745a36_24 e = .yes ∧ e.actionRecord check_0f9b0e745a36_24.action = .yes) ∧
    (review check_0f9b0e745a36_24 e = .unused ↔
      e.scope check_0f9b0e745a36_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0f9b0e745a36_24 e, unused_iff check_0f9b0e745a36_24 e⟩
example : tests check_0f9b0e745a36_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十四条（节选）　对超过标准收费的投诉，受理单位查实后可以对投诉人给予奖励。
可选行为记录
-/
def check_0f9b0e745a36_34 : Rule :=
  ⟨"对超过标准收费的投诉，受理单位查实后", "对投诉人给予奖励", .ordinary⟩
theorem rule_0f9b0e745a36_34 (e : Evidence) :
    (review check_0f9b0e745a36_34 e = success check_0f9b0e745a36_34.mode ↔
      e.scope check_0f9b0e745a36_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0f9b0e745a36_34 e = .yes ∧ e.actionRecord check_0f9b0e745a36_34.action = .yes) ∧
    (review check_0f9b0e745a36_34 e = .unused ↔
      e.scope check_0f9b0e745a36_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0f9b0e745a36_34 e, unused_iff check_0f9b0e745a36_34 e⟩
example : tests check_0f9b0e745a36_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第七条（节选）　城市道路的建设资金主要由政府投资，也可以采取贷款、集资和其他方式筹集。
可选行为记录
-/
def check_40c423ded152_7 : Rule :=
  ⟨"城市道路的建设资金主要由政府投资，也", "采取贷款、集资和其他方式筹集", .ordinary⟩
theorem rule_40c423ded152_7 (e : Evidence) :
    (review check_40c423ded152_7 e = success check_40c423ded152_7.mode ↔
      e.scope check_40c423ded152_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_40c423ded152_7 e = .yes ∧ e.actionRecord check_40c423ded152_7.action = .yes) ∧
    (review check_40c423ded152_7 e = .unused ↔
      e.scope check_40c423ded152_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_40c423ded152_7 e, unused_iff check_40c423ded152_7 e⟩
example : tests check_40c423ded152_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十八条（节选）　高新技术企业和其他市场主体，可以实行股份期权、利润分享、年薪制和技术、管理以及其他智力要素参与收益分配的制度。
可选行为记录
-/
def check_047e107cf487_18 : Rule :=
  ⟨"高新技术企业和其他市场主体，", "实行股份期权、利润分享、年薪制和技术、管理以及其他智力要素参与收益分配的制度", .ordinary⟩
theorem rule_047e107cf487_18 (e : Evidence) :
    (review check_047e107cf487_18 e = success check_047e107cf487_18.mode ↔
      e.scope check_047e107cf487_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_047e107cf487_18 e = .yes ∧ e.actionRecord check_047e107cf487_18.action = .yes) ∧
    (review check_047e107cf487_18 e = .unused ↔
      e.scope check_047e107cf487_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_047e107cf487_18 e, unused_iff check_047e107cf487_18 e⟩
example : tests check_047e107cf487_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
