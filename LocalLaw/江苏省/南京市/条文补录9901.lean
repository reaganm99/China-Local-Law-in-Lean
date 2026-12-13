import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第三十三条（节选）　常务委员会或者财经委员会可以采用执法检查、代表视察、专题调查等方式，对计划和预算执行情况进行监督和检查。
可选行为记录
-/
def check_553514854e2c_33 : Rule :=
  ⟨"常务委员会或者财经委员会", "采用执法检查、代表视察、专题调查等方式，对计划和预算执行情况进行监督和检查", .ordinary⟩
theorem rule_553514854e2c_33 (e : Evidence) :
    (review check_553514854e2c_33 e = success check_553514854e2c_33.mode ↔
      e.scope check_553514854e2c_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_553514854e2c_33 e = .yes ∧ e.actionRecord check_553514854e2c_33.action = .yes) ∧
    (review check_553514854e2c_33 e = .unused ↔
      e.scope check_553514854e2c_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_553514854e2c_33 e, unused_iff check_553514854e2c_33 e⟩
example : tests check_553514854e2c_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十二条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_7790d977aa8b_12 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对会议议程草案、主席团和秘书长名单草案以及其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_7790d977aa8b_12 (e : Evidence) :
    (review check_7790d977aa8b_12 e = success check_7790d977aa8b_12.mode ↔
      e.scope check_7790d977aa8b_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7790d977aa8b_12 e = .yes ∧ e.actionRecord check_7790d977aa8b_12.action = .yes) ∧
    (review check_7790d977aa8b_12 e = .unused ↔
      e.scope check_7790d977aa8b_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7790d977aa8b_12 e, unused_iff check_7790d977aa8b_12 e⟩
example : tests check_7790d977aa8b_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十八条（节选）　秘书处可以下设若干工作组。
可选行为记录
-/
def check_7790d977aa8b_18 : Rule :=
  ⟨"秘书处", "下设若干工作组", .ordinary⟩
theorem rule_7790d977aa8b_18 (e : Evidence) :
    (review check_7790d977aa8b_18 e = success check_7790d977aa8b_18.mode ↔
      e.scope check_7790d977aa8b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7790d977aa8b_18 e = .yes ∧ e.actionRecord check_7790d977aa8b_18.action = .yes) ∧
    (review check_7790d977aa8b_18 e = .unused ↔
      e.scope check_7790d977aa8b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7790d977aa8b_18 e, unused_iff check_7790d977aa8b_18 e⟩
example : tests check_7790d977aa8b_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十七条（节选）　市人民代表大会认为必要的时候，可以组织关于特定问题的调查委员会。
可选行为记录
-/
def check_7790d977aa8b_57 : Rule :=
  ⟨"市人民代表大会认为必要的时候，", "组织关于特定问题的调查委员会", .ordinary⟩
theorem rule_7790d977aa8b_57 (e : Evidence) :
    (review check_7790d977aa8b_57 e = success check_7790d977aa8b_57.mode ↔
      e.scope check_7790d977aa8b_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7790d977aa8b_57 e = .yes ∧ e.actionRecord check_7790d977aa8b_57.action = .yes) ∧
    (review check_7790d977aa8b_57 e = .unused ↔
      e.scope check_7790d977aa8b_57.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7790d977aa8b_57 e, unused_iff check_7790d977aa8b_57 e⟩
example : tests check_7790d977aa8b_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第五十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会有关工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_6e31a4b6b7a9_54 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经联组会议或者全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会、常务委员会有关工作机构进一步审议或者审查", .deferVote⟩
theorem rule_6e31a4b6b7a9_54 (e : Evidence) :
    (review check_6e31a4b6b7a9_54 e = success check_6e31a4b6b7a9_54.mode ↔
      e.scope check_6e31a4b6b7a9_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6e31a4b6b7a9_54 e = .yes ∧ e.actionRecord check_6e31a4b6b7a9_54.action = .yes) ∧
    (review check_6e31a4b6b7a9_54 e = .unused ↔
      e.scope check_6e31a4b6b7a9_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6e31a4b6b7a9_54 e, unused_iff check_6e31a4b6b7a9_54 e⟩
example : tests check_6e31a4b6b7a9_54 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第十七条（节选）　华侨投资者依法投资、经营获得的利润、股息、红利、租金、清算后的资金和其他合法收益，可以依法汇往境外。
可选行为记录
-/
def check_1e1b99f27bb0_17 : Rule :=
  ⟨"华侨投资者依法投资、经营获得的利润、股息、红利、租金、清算后的资金和其他合法收益，", "依法汇往境外", .ordinary⟩
theorem rule_1e1b99f27bb0_17 (e : Evidence) :
    (review check_1e1b99f27bb0_17 e = success check_1e1b99f27bb0_17.mode ↔
      e.scope check_1e1b99f27bb0_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1e1b99f27bb0_17 e = .yes ∧ e.actionRecord check_1e1b99f27bb0_17.action = .yes) ∧
    (review check_1e1b99f27bb0_17 e = .unused ↔
      e.scope check_1e1b99f27bb0_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1e1b99f27bb0_17 e, unused_iff check_1e1b99f27bb0_17 e⟩
example : tests check_1e1b99f27bb0_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第十六条（节选）　监督检查可以通过现场检查、非现场检查方式进行。
可选行为记录
-/
def check_121b064c85d5_16 : Rule :=
  ⟨"监督检查", "通过现场检查、非现场检查方式进行", .ordinary⟩
theorem rule_121b064c85d5_16 (e : Evidence) :
    (review check_121b064c85d5_16 e = success check_121b064c85d5_16.mode ↔
      e.scope check_121b064c85d5_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_121b064c85d5_16 e = .yes ∧ e.actionRecord check_121b064c85d5_16.action = .yes) ∧
    (review check_121b064c85d5_16 e = .unused ↔
      e.scope check_121b064c85d5_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_121b064c85d5_16 e, unused_iff check_121b064c85d5_16 e⟩
example : tests check_121b064c85d5_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第二十三条（节选）　当事人可以凭技术合同认定登记证明，到相关部门申请办理享受税收等优惠手续。
可选行为记录
-/
def check_6746d94ace10_23 : Rule :=
  ⟨"当事人", "凭技术合同认定登记证明，到相关部门申请办理享受税收等优惠手续", .ordinary⟩
theorem rule_6746d94ace10_23 (e : Evidence) :
    (review check_6746d94ace10_23 e = success check_6746d94ace10_23.mode ↔
      e.scope check_6746d94ace10_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6746d94ace10_23 e = .yes ∧ e.actionRecord check_6746d94ace10_23.action = .yes) ∧
    (review check_6746d94ace10_23 e = .unused ↔
      e.scope check_6746d94ace10_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6746d94ace10_23 e, unused_iff check_6746d94ace10_23 e⟩
example : tests check_6746d94ace10_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十三条（节选）　公务员考录、事业单位招聘可以将文明行为表现情况纳入考察内容。
可选行为记录
-/
def check_df0d94c62513_33 : Rule :=
  ⟨"公务员考录、事业单位招聘", "将文明行为表现情况纳入考察内容", .ordinary⟩
theorem rule_df0d94c62513_33 (e : Evidence) :
    (review check_df0d94c62513_33 e = success check_df0d94c62513_33.mode ↔
      e.scope check_df0d94c62513_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_df0d94c62513_33 e = .yes ∧ e.actionRecord check_df0d94c62513_33.action = .yes) ∧
    (review check_df0d94c62513_33 e = .unused ↔
      e.scope check_df0d94c62513_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_df0d94c62513_33 e, unused_iff check_df0d94c62513_33 e⟩
example : tests check_df0d94c62513_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第十一条（节选）　对承担重要防洪和供水任务、发生过重大险情或者基于生态环境保护需要的水库，区人民政府和江北新区管理机构经过科学论证，可以在校核洪水位线以内区域扩大划定水库管理范围。
可选行为记录
-/
def check_92795730f937_11 : Rule :=
  ⟨"对承担重要防洪和供水任务、发生过重大险情或者基于生态环境保护需要的水库，区人民政府和江北新区管理机构经过科学论证，", "在校核洪水位线以内区域扩大划定水库管理范围", .ordinary⟩
theorem rule_92795730f937_11 (e : Evidence) :
    (review check_92795730f937_11 e = success check_92795730f937_11.mode ↔
      e.scope check_92795730f937_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_92795730f937_11 e = .yes ∧ e.actionRecord check_92795730f937_11.action = .yes) ∧
    (review check_92795730f937_11 e = .unused ↔
      e.scope check_92795730f937_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_92795730f937_11 e, unused_iff check_92795730f937_11 e⟩
example : tests check_92795730f937_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第十三条（节选）　台湾同胞投资者可以担任其投资企业的董事长。
可选行为记录
-/
def check_d2c817345546_13 : Rule :=
  ⟨"台湾同胞投资者", "担任其投资企业的董事长", .ordinary⟩
theorem rule_d2c817345546_13 (e : Evidence) :
    (review check_d2c817345546_13 e = success check_d2c817345546_13.mode ↔
      e.scope check_d2c817345546_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d2c817345546_13 e = .yes ∧ e.actionRecord check_d2c817345546_13.action = .yes) ∧
    (review check_d2c817345546_13 e = .unused ↔
      e.scope check_d2c817345546_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d2c817345546_13 e, unused_iff check_d2c817345546_13 e⟩
example : tests check_d2c817345546_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十八条（节选）　台湾同胞投资者依法获得的投资收益、其他合法收入和清算后的资金，可以依法汇回台湾或者汇往境外。
可选行为记录
-/
def check_d2c817345546_28 : Rule :=
  ⟨"台湾同胞投资者依法获得的投资收益、其他合法收入和清算后的资金，", "依法汇回台湾或者汇往境外", .ordinary⟩
theorem rule_d2c817345546_28 (e : Evidence) :
    (review check_d2c817345546_28 e = success check_d2c817345546_28.mode ↔
      e.scope check_d2c817345546_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d2c817345546_28 e = .yes ∧ e.actionRecord check_d2c817345546_28.action = .yes) ∧
    (review check_d2c817345546_28 e = .unused ↔
      e.scope check_d2c817345546_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d2c817345546_28 e, unused_iff check_d2c817345546_28 e⟩
example : tests check_d2c817345546_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
