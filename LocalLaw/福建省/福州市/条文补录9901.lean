import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第四十六条（节选）　法规案交付表决前，常务委员会组成人员认为仍有重大问题需要进一步研究的，经主任会议决定，可以暂不付表决，交由法制委员会进一步审议。
暂缓表决记录
-/
def check_9a18f0e06cd7_46 : Rule :=
  ⟨"法规案交付表决前，常务委员会组成人员认为仍有重大问题需要进一步研究的，经主任会议决定，", "暂不付表决，交由法制委员会进一步审议", .deferVote⟩
theorem rule_9a18f0e06cd7_46 (e : Evidence) :
    (review check_9a18f0e06cd7_46 e = success check_9a18f0e06cd7_46.mode ↔
      e.scope check_9a18f0e06cd7_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9a18f0e06cd7_46 e = .yes ∧ e.actionRecord check_9a18f0e06cd7_46.action = .yes) ∧
    (review check_9a18f0e06cd7_46 e = .unused ↔
      e.scope check_9a18f0e06cd7_46.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9a18f0e06cd7_46 e, unused_iff check_9a18f0e06cd7_46 e⟩
example : tests check_9a18f0e06cd7_46 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十九条（节选）　列入市人大常委会会议议程的任免议案或者任免报告，在审议中发现有重大问题需要查清的，经主任会议提出，市人大常委会会议同意，任免议案或者任免报告可以暂不付表决。
暂缓表决记录
-/
def check_06b594e3f5ab_19 : Rule :=
  ⟨"列入市人大常委会会议议程的任免议案或者任免报告，在审议中发现有重大问题需要查清的，经主任会议提出，市人大常委会会议同意，任免议案或者任免报告", "暂不付表决", .deferVote⟩
theorem rule_06b594e3f5ab_19 (e : Evidence) :
    (review check_06b594e3f5ab_19 e = success check_06b594e3f5ab_19.mode ↔
      e.scope check_06b594e3f5ab_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_06b594e3f5ab_19 e = .yes ∧ e.actionRecord check_06b594e3f5ab_19.action = .yes) ∧
    (review check_06b594e3f5ab_19 e = .unused ↔
      e.scope check_06b594e3f5ab_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_06b594e3f5ab_19 e, unused_iff check_06b594e3f5ab_19 e⟩
example : tests check_06b594e3f5ab_19 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十九条（节选）　在主持人的主持下，各方陈述人可以就主要事项及争议焦点进行辩论。
可选行为记录
-/
def check_71a1000ee845_19 : Rule :=
  ⟨"在主持人的主持下，各方陈述人", "就主要事项及争议焦点进行辩论", .ordinary⟩
theorem rule_71a1000ee845_19 (e : Evidence) :
    (review check_71a1000ee845_19 e = success check_71a1000ee845_19.mode ↔
      e.scope check_71a1000ee845_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_71a1000ee845_19 e = .yes ∧ e.actionRecord check_71a1000ee845_19.action = .yes) ∧
    (review check_71a1000ee845_19 e = .unused ↔
      e.scope check_71a1000ee845_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_71a1000ee845_19 e, unused_iff check_71a1000ee845_19 e⟩
example : tests check_71a1000ee845_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第二十一条（节选）　秘书处由秘书长和副秘书长若干人组成，根据需要可以分设若干工作组。
可选行为记录
-/
def check_89354d4785b3_21 : Rule :=
  ⟨"秘书处由秘书长和副秘书长若干人组成，根据需要", "分设若干工作组", .ordinary⟩
theorem rule_89354d4785b3_21 (e : Evidence) :
    (review check_89354d4785b3_21 e = success check_89354d4785b3_21.mode ↔
      e.scope check_89354d4785b3_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_89354d4785b3_21 e = .yes ∧ e.actionRecord check_89354d4785b3_21.action = .yes) ∧
    (review check_89354d4785b3_21 e = .unused ↔
      e.scope check_89354d4785b3_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_89354d4785b3_21 e, unused_iff check_89354d4785b3_21 e⟩
example : tests check_89354d4785b3_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十八条（节选）　在保证住宅专项维修资金正常使用的前提下，可以通过定期活期组合存款、购买国债方式，实现住宅专项维修资金的保值增值。
可选行为记录
-/
def check_a7b399073dfb_18 : Rule :=
  ⟨"在保证住宅专项维修资金正常使用的前提下，", "通过定期活期组合存款、购买国债方式，实现住宅专项维修资金的保值增值", .ordinary⟩
theorem rule_a7b399073dfb_18 (e : Evidence) :
    (review check_a7b399073dfb_18 e = success check_a7b399073dfb_18.mode ↔
      e.scope check_a7b399073dfb_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a7b399073dfb_18 e = .yes ∧ e.actionRecord check_a7b399073dfb_18.action = .yes) ∧
    (review check_a7b399073dfb_18 e = .unused ↔
      e.scope check_a7b399073dfb_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a7b399073dfb_18 e, unused_iff check_a7b399073dfb_18 e⟩
example : tests check_a7b399073dfb_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第五条（节选）　投资能源、交通等基础设施建设的台湾同胞投资者，可以从事与其相配套或补偿性项目的经营。
可选行为记录
-/
def check_5c8eb3e0c3f6_5 : Rule :=
  ⟨"投资能源、交通等基础设施建设的台湾同胞投资者，", "从事与其相配套或补偿性项目的经营", .ordinary⟩
theorem rule_5c8eb3e0c3f6_5 (e : Evidence) :
    (review check_5c8eb3e0c3f6_5 e = success check_5c8eb3e0c3f6_5.mode ↔
      e.scope check_5c8eb3e0c3f6_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5c8eb3e0c3f6_5 e = .yes ∧ e.actionRecord check_5c8eb3e0c3f6_5.action = .yes) ∧
    (review check_5c8eb3e0c3f6_5 e = .unused ↔
      e.scope check_5c8eb3e0c3f6_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5c8eb3e0c3f6_5 e, unused_iff check_5c8eb3e0c3f6_5 e⟩
example : tests check_5c8eb3e0c3f6_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第十六条（节选）　外商投资企业用于中国境内公益、救济性质的捐赠，可以税前列支。
可选行为记录
-/
def check_de5e858c9b1f_16 : Rule :=
  ⟨"外商投资企业用于中国境内公益、救济性质的捐赠，", "税前列支", .ordinary⟩
theorem rule_de5e858c9b1f_16 (e : Evidence) :
    (review check_de5e858c9b1f_16 e = success check_de5e858c9b1f_16.mode ↔
      e.scope check_de5e858c9b1f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de5e858c9b1f_16 e = .yes ∧ e.actionRecord check_de5e858c9b1f_16.action = .yes) ∧
    (review check_de5e858c9b1f_16 e = .unused ↔
      e.scope check_de5e858c9b1f_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de5e858c9b1f_16 e, unused_iff check_de5e858c9b1f_16 e⟩
example : tests check_de5e858c9b1f_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb
原文节选
第二十六条（节选）　开发区内企业事业单位应按有关法律、法规的规定到开发区内银行开立人民币帐户，银行可以对其提供各项金融服务。
可选行为记录
-/
def check_de5e858c9b1f_26 : Rule :=
  ⟨"开发区内企业事业单位应按有关法律、法规的规定到开发区内银行开立人民币帐户，银行", "对其提供各项金融服务", .ordinary⟩
theorem rule_de5e858c9b1f_26 (e : Evidence) :
    (review check_de5e858c9b1f_26 e = success check_de5e858c9b1f_26.mode ↔
      e.scope check_de5e858c9b1f_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_de5e858c9b1f_26 e = .yes ∧ e.actionRecord check_de5e858c9b1f_26.action = .yes) ∧
    (review check_de5e858c9b1f_26 e = .unused ↔
      e.scope check_de5e858c9b1f_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_de5e858c9b1f_26 e, unused_iff check_de5e858c9b1f_26 e⟩
example : tests check_de5e858c9b1f_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第十二条（节选）　列入闽菜技艺保护名录的项目，可以评定项目代表性传承人。
可选行为记录
-/
def check_00618cc66b09_12 : Rule :=
  ⟨"列入闽菜技艺保护名录的项目，", "评定项目代表性传承人", .ordinary⟩
theorem rule_00618cc66b09_12 (e : Evidence) :
    (review check_00618cc66b09_12 e = success check_00618cc66b09_12.mode ↔
      e.scope check_00618cc66b09_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_00618cc66b09_12 e = .yes ∧ e.actionRecord check_00618cc66b09_12.action = .yes) ∧
    (review check_00618cc66b09_12 e = .unused ↔
      e.scope check_00618cc66b09_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_00618cc66b09_12 e, unused_iff check_00618cc66b09_12 e⟩
example : tests check_00618cc66b09_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《福清融侨经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458
原文节选
第二十八条（节选）　外商投资企业用于中国境内公益、救济性质的捐赠，可以税前列支。
可选行为记录
-/
def check_30687452a989_28 : Rule :=
  ⟨"外商投资企业用于中国境内公益、救济性质的捐赠，", "税前列支", .ordinary⟩
theorem rule_30687452a989_28 (e : Evidence) :
    (review check_30687452a989_28 e = success check_30687452a989_28.mode ↔
      e.scope check_30687452a989_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_30687452a989_28 e = .yes ∧ e.actionRecord check_30687452a989_28.action = .yes) ∧
    (review check_30687452a989_28 e = .unused ↔
      e.scope check_30687452a989_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_30687452a989_28 e, unused_iff check_30687452a989_28 e⟩
example : tests check_30687452a989_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
