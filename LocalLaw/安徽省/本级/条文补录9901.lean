import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十六条（节选）　自贸试验区可以审慎探索开展易货贸易试点，创新易货贸易形式。
可选行为记录
-/
def check_9698b9dfea35_26 : Rule :=
  ⟨"自贸试验区", "审慎探索开展易货贸易试点，创新易货贸易形式", .ordinary⟩
theorem rule_9698b9dfea35_26 (e : Evidence) :
    (review check_9698b9dfea35_26 e = success check_9698b9dfea35_26.mode ↔
      e.scope check_9698b9dfea35_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9698b9dfea35_26 e = .yes ∧ e.actionRecord check_9698b9dfea35_26.action = .yes) ∧
    (review check_9698b9dfea35_26 e = .unused ↔
      e.scope check_9698b9dfea35_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9698b9dfea35_26 e, unused_iff check_9698b9dfea35_26 e⟩
example : tests check_9698b9dfea35_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第六条（节选）　保护资金可以通过国家补助、社会资助、国外援助、资源有偿使用等渠道筹集，具体筹集办法和使用范围由池州市人民政府制定，报省人民政府批准。
可选行为记录
-/
def check_e398a73395eb_6 : Rule :=
  ⟨"保护资金", "通过国家补助、社会资助、国外援助、资源有偿使用等渠道筹集，具体筹集办法和使用范围由池州市人民政府制定，报省人民政府批准", .ordinary⟩
theorem rule_e398a73395eb_6 (e : Evidence) :
    (review check_e398a73395eb_6 e = success check_e398a73395eb_6.mode ↔
      e.scope check_e398a73395eb_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e398a73395eb_6 e = .yes ∧ e.actionRecord check_e398a73395eb_6.action = .yes) ∧
    (review check_e398a73395eb_6 e = .unused ↔
      e.scope check_e398a73395eb_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e398a73395eb_6 e, unused_iff check_e398a73395eb_6 e⟩
example : tests check_e398a73395eb_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第四十五条（节选）　法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，可以暂不付表决，交法制委员会和有关专门委员会进一步审议。
暂缓表决记录
-/
def check_f6f074ff7291_45 : Rule :=
  ⟨"法规案经常务委员会三次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，", "暂不付表决，交法制委员会和有关专门委员会进一步审议", .deferVote⟩
theorem rule_f6f074ff7291_45 (e : Evidence) :
    (review check_f6f074ff7291_45 e = success check_f6f074ff7291_45.mode ↔
      e.scope check_f6f074ff7291_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f6f074ff7291_45 e = .yes ∧ e.actionRecord check_f6f074ff7291_45.action = .yes) ∧
    (review check_f6f074ff7291_45 e = .unused ↔
      e.scope check_f6f074ff7291_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f6f074ff7291_45 e, unused_iff check_f6f074ff7291_45 e⟩
example : tests check_f6f074ff7291_45 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十一条（节选）　常务委员会其他组成人员和列席常务委员会会议的其他省人民代表大会代表要求提问的，经主持人同意，也可以现场向被询问人提出询问。
可选行为记录
-/
def check_02df75c25954_11 : Rule :=
  ⟨"常务委员会其他组成人员和列席常务委员会会议的其他省人民代表大会代表要求提问的，经主持人同意，也", "现场向被询问人提出询问", .ordinary⟩
theorem rule_02df75c25954_11 (e : Evidence) :
    (review check_02df75c25954_11 e = success check_02df75c25954_11.mode ↔
      e.scope check_02df75c25954_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_02df75c25954_11 e = .yes ∧ e.actionRecord check_02df75c25954_11.action = .yes) ∧
    (review check_02df75c25954_11 e = .unused ↔
      e.scope check_02df75c25954_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_02df75c25954_11 e, unused_iff check_02df75c25954_11 e⟩
example : tests check_02df75c25954_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第十三条（节选）　询问人在听取答复后，经主持人同意，可以就同一问题补充询问。
可选行为记录
-/
def check_02df75c25954_13 : Rule :=
  ⟨"询问人在听取答复后，经主持人同意，", "就同一问题补充询问", .ordinary⟩
theorem rule_02df75c25954_13 (e : Evidence) :
    (review check_02df75c25954_13 e = success check_02df75c25954_13.mode ↔
      e.scope check_02df75c25954_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_02df75c25954_13 e = .yes ∧ e.actionRecord check_02df75c25954_13.action = .yes) ∧
    (review check_02df75c25954_13 e = .unused ↔
      e.scope check_02df75c25954_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_02df75c25954_13 e, unused_iff check_02df75c25954_13 e⟩
example : tests check_02df75c25954_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第二条（节选）　常委会根据情况可以对专项工作报告进行满意度测评。
可选行为记录
-/
def check_00c214b84e8b_2 : Rule :=
  ⟨"常委会根据情况", "对专项工作报告进行满意度测评", .ordinary⟩
theorem rule_00c214b84e8b_2 (e : Evidence) :
    (review check_00c214b84e8b_2 e = success check_00c214b84e8b_2.mode ↔
      e.scope check_00c214b84e8b_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_00c214b84e8b_2 e = .yes ∧ e.actionRecord check_00c214b84e8b_2.action = .yes) ∧
    (review check_00c214b84e8b_2 e = .unused ↔
      e.scope check_00c214b84e8b_2.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_00c214b84e8b_2 e, unused_iff check_00c214b84e8b_2 e⟩
example : tests check_00c214b84e8b_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第十二条（节选）　省政府也可以委托有关部门主要负责人到会作报告。
可选委托记录
-/
def check_00c214b84e8b_12 : Rule :=
  ⟨"省政府也", "委托有关部门主要负责人到会作报告", .delegate⟩
theorem rule_00c214b84e8b_12 (e : Evidence) :
    (review check_00c214b84e8b_12 e = success check_00c214b84e8b_12.mode ↔
      e.scope check_00c214b84e8b_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_00c214b84e8b_12 e = .yes ∧ e.actionRecord check_00c214b84e8b_12.action = .yes) ∧
    (review check_00c214b84e8b_12 e = .unused ↔
      e.scope check_00c214b84e8b_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_00c214b84e8b_12 e, unused_iff check_00c214b84e8b_12 e⟩
example : tests check_00c214b84e8b_12 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第八条（节选）　临时召集的会议，可以临时通知。
可选行为记录
-/
def check_2ae63ddb6c9a_8 : Rule :=
  ⟨"临时召集的会议，", "临时通知", .ordinary⟩
theorem rule_2ae63ddb6c9a_8 (e : Evidence) :
    (review check_2ae63ddb6c9a_8 e = success check_2ae63ddb6c9a_8.mode ↔
      e.scope check_2ae63ddb6c9a_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2ae63ddb6c9a_8 e = .yes ∧ e.actionRecord check_2ae63ddb6c9a_8.action = .yes) ∧
    (review check_2ae63ddb6c9a_8 e = .unused ↔
      e.scope check_2ae63ddb6c9a_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2ae63ddb6c9a_8 e, unused_iff check_2ae63ddb6c9a_8 e⟩
example : tests check_2ae63ddb6c9a_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第二十四条（节选）　需经常务委员会会议表决的议案，在审议后仍有重大问题需要进一步研究的，经主任会议提出，全体会议同意，可以暂不付表决，交有关的专门委员会进一步审议或者常务委员会有关的工作机构研究。
暂缓表决记录
-/
def check_2ae63ddb6c9a_24 : Rule :=
  ⟨"需经常务委员会会议表决的议案，在审议后仍有重大问题需要进一步研究的，经主任会议提出，全体会议同意，", "暂不付表决，交有关的专门委员会进一步审议或者常务委员会有关的工作机构研究", .deferVote⟩
theorem rule_2ae63ddb6c9a_24 (e : Evidence) :
    (review check_2ae63ddb6c9a_24 e = success check_2ae63ddb6c9a_24.mode ↔
      e.scope check_2ae63ddb6c9a_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2ae63ddb6c9a_24 e = .yes ∧ e.actionRecord check_2ae63ddb6c9a_24.action = .yes) ∧
    (review check_2ae63ddb6c9a_24 e = .unused ↔
      e.scope check_2ae63ddb6c9a_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2ae63ddb6c9a_24 e, unused_iff check_2ae63ddb6c9a_24 e⟩
example : tests check_2ae63ddb6c9a_24 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第九条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，可以组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟审议、讨论的主要事项的有关情况。
可选行为记录
-/
def check_718df954bca4_9 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，", "组织代表研读讨论有关法规草案，征求代表的意见，并通报会议拟审议、讨论的主要事项的有关情况", .ordinary⟩
theorem rule_718df954bca4_9 (e : Evidence) :
    (review check_718df954bca4_9 e = success check_718df954bca4_9.mode ↔
      e.scope check_718df954bca4_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_718df954bca4_9 e = .yes ∧ e.actionRecord check_718df954bca4_9.action = .yes) ∧
    (review check_718df954bca4_9 e = .unused ↔
      e.scope check_718df954bca4_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_718df954bca4_9 e, unused_iff check_718df954bca4_9 e⟩
example : tests check_718df954bca4_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第二十二条（节选）　事实清楚、权利义务关系明确、争议不大的纠纷，可以由一名人民调解员主持，即时组织调解。
可选行为记录
-/
def check_d4b4f63cb8ab_22 : Rule :=
  ⟨"事实清楚、权利义务关系明确、争议不大的纠纷，", "由一名人民调解员主持，即时组织调解", .ordinary⟩
theorem rule_d4b4f63cb8ab_22 (e : Evidence) :
    (review check_d4b4f63cb8ab_22 e = success check_d4b4f63cb8ab_22.mode ↔
      e.scope check_d4b4f63cb8ab_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d4b4f63cb8ab_22 e = .yes ∧ e.actionRecord check_d4b4f63cb8ab_22.action = .yes) ∧
    (review check_d4b4f63cb8ab_22 e = .unused ↔
      e.scope check_d4b4f63cb8ab_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d4b4f63cb8ab_22 e, unused_iff check_d4b4f63cb8ab_22 e⟩
example : tests check_d4b4f63cb8ab_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第六条（节选）　对关系城乡居民切身利益的实行市场调节价的重要商品和服务价格，省人民政府价格主管部门可以会同有关部门制定并公布价格行为规则，引导、规范经营者依法自主定价。
可选会同行为记录
-/
def check_a3d6ad48f021_6 : Rule :=
  ⟨"对关系城乡居民切身利益的实行市场调节价的重要商品和服务价格，省人民政府价格主管部门", "会同有关部门制定并公布价格行为规则，引导、规范经营者依法自主定价", .joint⟩
theorem rule_a3d6ad48f021_6 (e : Evidence) :
    (review check_a3d6ad48f021_6 e = success check_a3d6ad48f021_6.mode ↔
      e.scope check_a3d6ad48f021_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a3d6ad48f021_6 e = .yes ∧ e.actionRecord check_a3d6ad48f021_6.action = .yes) ∧
    (review check_a3d6ad48f021_6 e = .unused ↔
      e.scope check_a3d6ad48f021_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a3d6ad48f021_6 e, unused_iff check_a3d6ad48f021_6 e⟩
example : tests check_a3d6ad48f021_6 =
    [.jointRecord, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .jointRecord, .jointRecord, .wrongRoute, .pending] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第二十条（节选）　烈士、因公牺牲人员、四级以上因公致残公职人员、享受省部级以上表彰奖励获得者待遇人员的配偶和子女，可以单列计划，定向招聘。
可选行为记录
-/
def check_ef64308d471f_20 : Rule :=
  ⟨"烈士、因公牺牲人员、四级以上因公致残公职人员、享受省部级以上表彰奖励获得者待遇人员的配偶和子女，", "单列计划，定向招聘", .ordinary⟩
theorem rule_ef64308d471f_20 (e : Evidence) :
    (review check_ef64308d471f_20 e = success check_ef64308d471f_20.mode ↔
      e.scope check_ef64308d471f_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ef64308d471f_20 e = .yes ∧ e.actionRecord check_ef64308d471f_20.action = .yes) ∧
    (review check_ef64308d471f_20 e = .unused ↔
      e.scope check_ef64308d471f_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ef64308d471f_20 e, unused_iff check_ef64308d471f_20 e⟩
example : tests check_ef64308d471f_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第十三条（节选）　律师持律师执业证书、律师事务所证明和委托书或者法律援助公函，可以向有关单位和个人调查与所承办的法律事务有关的情况。
可选行为记录
-/
def check_24e6fb19d3e7_13 : Rule :=
  ⟨"律师持律师执业证书、律师事务所证明和委托书或者法律援助公函，", "向有关单位和个人调查与所承办的法律事务有关的情况", .ordinary⟩
theorem rule_24e6fb19d3e7_13 (e : Evidence) :
    (review check_24e6fb19d3e7_13 e = success check_24e6fb19d3e7_13.mode ↔
      e.scope check_24e6fb19d3e7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_24e6fb19d3e7_13 e = .yes ∧ e.actionRecord check_24e6fb19d3e7_13.action = .yes) ∧
    (review check_24e6fb19d3e7_13 e = .unused ↔
      e.scope check_24e6fb19d3e7_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_24e6fb19d3e7_13 e, unused_iff check_24e6fb19d3e7_13 e⟩
example : tests check_24e6fb19d3e7_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文节选
第十条（节选）　县级以上人民政府林业、城市绿化行政主管部门可以根据当地古树名木资源情况，每5年确定一批树龄接近100年的树木作为古树后备资源，参照三级古树的保护措施实行保护。
可选行为记录
-/
def check_9b05e902156a_10 : Rule :=
  ⟨"县级以上人民政府林业、城市绿化行政主管部门", "根据当地古树名木资源情况，每5年确定一批树龄接近100年的树木作为古树后备资源，参照三级古树的保护措施实行保护", .ordinary⟩
theorem rule_9b05e902156a_10 (e : Evidence) :
    (review check_9b05e902156a_10 e = success check_9b05e902156a_10.mode ↔
      e.scope check_9b05e902156a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9b05e902156a_10 e = .yes ∧ e.actionRecord check_9b05e902156a_10.action = .yes) ∧
    (review check_9b05e902156a_10 e = .unused ↔
      e.scope check_9b05e902156a_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9b05e902156a_10 e, unused_iff check_9b05e902156a_10 e⟩
example : tests check_9b05e902156a_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第九条（节选）　执法检查可以采取法律法规知识考查、听取执法情况汇报、召开座谈会、个别走访、实地检查、暗访、抽查、问卷调查、第三方评估、网上征求意见和调阅有关档案等多种形式，深入了解法律、法规或者相关法律制度实施的真实情况。
可选行为记录
-/
def check_f14b4dd1680f_9 : Rule :=
  ⟨"执法检查", "采取法律法规知识考查、听取执法情况汇报、召开座谈会、个别走访、实地检查、暗访、抽查、问卷调查、第三方评估、网上征求意见和调阅有关档案等多种形式，深入了解法律、法规或者相关法律制度实施的真实情况", .ordinary⟩
theorem rule_f14b4dd1680f_9 (e : Evidence) :
    (review check_f14b4dd1680f_9 e = success check_f14b4dd1680f_9.mode ↔
      e.scope check_f14b4dd1680f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f14b4dd1680f_9 e = .yes ∧ e.actionRecord check_f14b4dd1680f_9.action = .yes) ∧
    (review check_f14b4dd1680f_9 e = .unused ↔
      e.scope check_f14b4dd1680f_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f14b4dd1680f_9 e, unused_iff check_f14b4dd1680f_9 e⟩
example : tests check_f14b4dd1680f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第三十九条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_4c700194e7f5_39 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_4c700194e7f5_39 (e : Evidence) :
    (review check_4c700194e7f5_39 e = success check_4c700194e7f5_39.mode ↔
      e.scope check_4c700194e7f5_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4c700194e7f5_39 e = .yes ∧ e.actionRecord check_4c700194e7f5_39.action = .yes) ∧
    (review check_4c700194e7f5_39 e = .unused ↔
      e.scope check_4c700194e7f5_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4c700194e7f5_39 e, unused_iff check_4c700194e7f5_39 e⟩
example : tests check_4c700194e7f5_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第八条（节选）　负责房地产交易的管理部门认为申报的成交价过低的，可以委托房地产评估机构进行评估，评估结果应经负责房地产交易的管理部门确认。
可选委托记录
-/
def check_3134aba95732_8 : Rule :=
  ⟨"负责房地产交易的管理部门认为申报的成交价过低的，", "委托房地产评估机构进行评估，评估结果应经负责房地产交易的管理部门确认", .delegate⟩
theorem rule_3134aba95732_8 (e : Evidence) :
    (review check_3134aba95732_8 e = success check_3134aba95732_8.mode ↔
      e.scope check_3134aba95732_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3134aba95732_8 e = .yes ∧ e.actionRecord check_3134aba95732_8.action = .yes) ∧
    (review check_3134aba95732_8 e = .unused ↔
      e.scope check_3134aba95732_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3134aba95732_8 e, unused_iff check_3134aba95732_8 e⟩
example : tests check_3134aba95732_8 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第四十条（节选）　行政机关和法律法规授权的具有行政管理职能的社会组织以及纳入行政编制管理且经费由财政负担的群团组织，可以通过政府购买服务方式，将符合条件的化解纠纷工作委托社会力量办理，所需服务纳入本级本部门政府购买服务指导性目录。
可选行为记录
-/
def check_45e59abc919f_40 : Rule :=
  ⟨"行政机关和法律法规授权的具有行政管理职能的社会组织以及纳入行政编制管理且经费由财政负担的群团组织，", "通过政府购买服务方式，将符合条件的化解纠纷工作委托社会力量办理，所需服务纳入本级本部门政府购买服务指导性目录", .ordinary⟩
theorem rule_45e59abc919f_40 (e : Evidence) :
    (review check_45e59abc919f_40 e = success check_45e59abc919f_40.mode ↔
      e.scope check_45e59abc919f_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_45e59abc919f_40 e = .yes ∧ e.actionRecord check_45e59abc919f_40.action = .yes) ∧
    (review check_45e59abc919f_40 e = .unused ↔
      e.scope check_45e59abc919f_40.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_45e59abc919f_40 e, unused_iff check_45e59abc919f_40 e⟩
example : tests check_45e59abc919f_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第十八条（节选）　各类农业技术推广主体可以通过技术培训、现场观摩、实地指导、建立示范基地等方式，向农业劳动者和农业生产经营组织推广农业技术。
可选行为记录
-/
def check_071f394fdd6b_18 : Rule :=
  ⟨"各类农业技术推广主体", "通过技术培训、现场观摩、实地指导、建立示范基地等方式，向农业劳动者和农业生产经营组织推广农业技术", .ordinary⟩
theorem rule_071f394fdd6b_18 (e : Evidence) :
    (review check_071f394fdd6b_18 e = success check_071f394fdd6b_18.mode ↔
      e.scope check_071f394fdd6b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_071f394fdd6b_18 e = .yes ∧ e.actionRecord check_071f394fdd6b_18.action = .yes) ∧
    (review check_071f394fdd6b_18 e = .unused ↔
      e.scope check_071f394fdd6b_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_071f394fdd6b_18 e, unused_iff check_071f394fdd6b_18 e⟩
example : tests check_071f394fdd6b_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十七条（节选）　承包土地流转后，因国家重大政策调整导致合同内容显失公平的，经双方协商可以对合同的有关条款作相应的修改。
可选行为记录
-/
def check_f13257741bc5_37 : Rule :=
  ⟨"承包土地流转后，因国家重大政策调整导致合同内容显失公平的，经双方协商", "对合同的有关条款作相应的修改", .ordinary⟩
theorem rule_f13257741bc5_37 (e : Evidence) :
    (review check_f13257741bc5_37 e = success check_f13257741bc5_37.mode ↔
      e.scope check_f13257741bc5_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f13257741bc5_37 e = .yes ∧ e.actionRecord check_f13257741bc5_37.action = .yes) ∧
    (review check_f13257741bc5_37 e = .unused ↔
      e.scope check_f13257741bc5_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f13257741bc5_37 e, unused_iff check_f13257741bc5_37 e⟩
example : tests check_f13257741bc5_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第二十四条（节选）　社会团体自行负责其团体标准的推广与应用，可以通过自律公约等方式，推动团体标准的应用与推广。
可选行为记录
-/
def check_bf4738d333a2_24 : Rule :=
  ⟨"社会团体自行负责其团体标准的推广与应用，", "通过自律公约等方式，推动团体标准的应用与推广", .ordinary⟩
theorem rule_bf4738d333a2_24 (e : Evidence) :
    (review check_bf4738d333a2_24 e = success check_bf4738d333a2_24.mode ↔
      e.scope check_bf4738d333a2_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bf4738d333a2_24 e = .yes ∧ e.actionRecord check_bf4738d333a2_24.action = .yes) ∧
    (review check_bf4738d333a2_24 e = .unused ↔
      e.scope check_bf4738d333a2_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bf4738d333a2_24 e, unused_iff check_bf4738d333a2_24 e⟩
example : tests check_bf4738d333a2_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第四十九条（节选）　省人民政府水行政主管部门设置的水工程管理单位，对其管理的河道或者水工程，可以行使本办法第四十三条、第四十五条、第四十六条、第四十七条规定的有关职权，具体范围由省人民政府水行政主管部门依法确定。
可选行为记录
-/
def check_d947b7882b46_49 : Rule :=
  ⟨"省人民政府水行政主管部门设置的水工程管理单位，对其管理的河道或者水工程，", "行使本办法第四十三条、第四十五条、第四十六条、第四十七条规定的有关职权，具体范围由省人民政府水行政主管部门依法确定", .ordinary⟩
theorem rule_d947b7882b46_49 (e : Evidence) :
    (review check_d947b7882b46_49 e = success check_d947b7882b46_49.mode ↔
      e.scope check_d947b7882b46_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_d947b7882b46_49 e = .yes ∧ e.actionRecord check_d947b7882b46_49.action = .yes) ∧
    (review check_d947b7882b46_49 e = .unused ↔
      e.scope check_d947b7882b46_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_d947b7882b46_49 e, unused_iff check_d947b7882b46_49 e⟩
example : tests check_d947b7882b46_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十九条（节选）　当江河、湖泊的水情接近保证水位或者安全流量，水库水位接近设计洪水位，或者防洪工程设施发生重大险情时，有关县级以上人民政府防汛指挥机构可以宣布进入紧急防汛期。
可选行为记录
-/
def check_e15fc4cfeab0_29 : Rule :=
  ⟨"当江河、湖泊的水情接近保证水位或者安全流量，水库水位接近设计洪水位，或者防洪工程设施发生重大险情时，有关县级以上人民政府防汛指挥机构", "宣布进入紧急防汛期", .ordinary⟩
theorem rule_e15fc4cfeab0_29 (e : Evidence) :
    (review check_e15fc4cfeab0_29 e = success check_e15fc4cfeab0_29.mode ↔
      e.scope check_e15fc4cfeab0_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e15fc4cfeab0_29 e = .yes ∧ e.actionRecord check_e15fc4cfeab0_29.action = .yes) ∧
    (review check_e15fc4cfeab0_29 e = .unused ↔
      e.scope check_e15fc4cfeab0_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e15fc4cfeab0_29 e, unused_iff check_e15fc4cfeab0_29 e⟩
example : tests check_e15fc4cfeab0_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第八条（节选）　审计机关根据工作需要，经本级人民政府批准，可以在其审计管辖范围内的财政收支、财务收支较大的地区或者重点部门、单位设立派出审计机构。
可选行为记录
-/
def check_21f3867fc71d_8 : Rule :=
  ⟨"审计机关根据工作需要，经本级人民政府批准，", "在其审计管辖范围内的财政收支、财务收支较大的地区或者重点部门、单位设立派出审计机构", .ordinary⟩
theorem rule_21f3867fc71d_8 (e : Evidence) :
    (review check_21f3867fc71d_8 e = success check_21f3867fc71d_8.mode ↔
      e.scope check_21f3867fc71d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_21f3867fc71d_8 e = .yes ∧ e.actionRecord check_21f3867fc71d_8.action = .yes) ∧
    (review check_21f3867fc71d_8 e = .unused ↔
      e.scope check_21f3867fc71d_8.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_21f3867fc71d_8 e, unused_iff check_21f3867fc71d_8 e⟩
example : tests check_21f3867fc71d_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十九条（节选）　根据省人民政府的规定或者本级人民政府的要求，审计机关可以对接受财政补贴或者资产涉及社会公众利益的地方金融机构和企业事业单位的财务收支，进行审计监督。
可选行为记录
-/
def check_21f3867fc71d_19 : Rule :=
  ⟨"根据省人民政府的规定或者本级人民政府的要求，审计机关", "对接受财政补贴或者资产涉及社会公众利益的地方金融机构和企业事业单位的财务收支，进行审计监督", .ordinary⟩
theorem rule_21f3867fc71d_19 (e : Evidence) :
    (review check_21f3867fc71d_19 e = success check_21f3867fc71d_19.mode ↔
      e.scope check_21f3867fc71d_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_21f3867fc71d_19 e = .yes ∧ e.actionRecord check_21f3867fc71d_19.action = .yes) ∧
    (review check_21f3867fc71d_19 e = .unused ↔
      e.scope check_21f3867fc71d_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_21f3867fc71d_19 e, unused_iff check_21f3867fc71d_19 e⟩
example : tests check_21f3867fc71d_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第十条（节选）　会员不足二十五人的基层工会，可以在工会会员中推选二至三名工会劳动法律监督员组成工会劳动法律监督小组，承担本单位的工会劳动法律监督工作。
可选行为记录
-/
def check_eb2a0b9854ef_10 : Rule :=
  ⟨"会员不足二十五人的基层工会，", "在工会会员中推选二至三名工会劳动法律监督员组成工会劳动法律监督小组，承担本单位的工会劳动法律监督工作", .ordinary⟩
theorem rule_eb2a0b9854ef_10 (e : Evidence) :
    (review check_eb2a0b9854ef_10 e = success check_eb2a0b9854ef_10.mode ↔
      e.scope check_eb2a0b9854ef_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb2a0b9854ef_10 e = .yes ∧ e.actionRecord check_eb2a0b9854ef_10.action = .yes) ∧
    (review check_eb2a0b9854ef_10 e = .unused ↔
      e.scope check_eb2a0b9854ef_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb2a0b9854ef_10 e, unused_iff check_eb2a0b9854ef_10 e⟩
example : tests check_eb2a0b9854ef_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第十六条（节选）　志愿服务组织安排志愿者参加志愿服务活动，对志愿者本人所支出的必要的交通、食宿、通讯等费用，可以给予补贴。
可选行为记录
-/
def check_66b8747fe55b_16 : Rule :=
  ⟨"志愿服务组织安排志愿者参加志愿服务活动，对志愿者本人所支出的必要的交通、食宿、通讯等费用，", "给予补贴", .ordinary⟩
theorem rule_66b8747fe55b_16 (e : Evidence) :
    (review check_66b8747fe55b_16 e = success check_66b8747fe55b_16.mode ↔
      e.scope check_66b8747fe55b_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_66b8747fe55b_16 e = .yes ∧ e.actionRecord check_66b8747fe55b_16.action = .yes) ∧
    (review check_66b8747fe55b_16 e = .unused ↔
      e.scope check_66b8747fe55b_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_66b8747fe55b_16 e, unused_iff check_66b8747fe55b_16 e⟩
example : tests check_66b8747fe55b_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十一条（节选）　长三角区域社会保障卡持卡人可以持加载交通联合一卡通功能的社会保障卡，乘坐公共汽车、电车、轨道交通、轮渡等公共交通工具。
可选行为记录
-/
def check_8762c8b02065_11 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "持加载交通联合一卡通功能的社会保障卡，乘坐公共汽车、电车、轨道交通、轮渡等公共交通工具", .ordinary⟩
theorem rule_8762c8b02065_11 (e : Evidence) :
    (review check_8762c8b02065_11 e = success check_8762c8b02065_11.mode ↔
      e.scope check_8762c8b02065_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8762c8b02065_11 e = .yes ∧ e.actionRecord check_8762c8b02065_11.action = .yes) ∧
    (review check_8762c8b02065_11 e = .unused ↔
      e.scope check_8762c8b02065_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8762c8b02065_11 e, unused_iff check_8762c8b02065_11 e⟩
example : tests check_8762c8b02065_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十二条（节选）　长三角区域社会保障卡持卡人可以凭社会保障卡享受公共图书馆入馆阅览、公共博物馆入馆参观、旅游景区入园游览等便利服务。
可选行为记录
-/
def check_8762c8b02065_12 : Rule :=
  ⟨"长三角区域社会保障卡持卡人", "凭社会保障卡享受公共图书馆入馆阅览、公共博物馆入馆参观、旅游景区入园游览等便利服务", .ordinary⟩
theorem rule_8762c8b02065_12 (e : Evidence) :
    (review check_8762c8b02065_12 e = success check_8762c8b02065_12.mode ↔
      e.scope check_8762c8b02065_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8762c8b02065_12 e = .yes ∧ e.actionRecord check_8762c8b02065_12.action = .yes) ∧
    (review check_8762c8b02065_12 e = .unused ↔
      e.scope check_8762c8b02065_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8762c8b02065_12 e, unused_iff check_8762c8b02065_12 e⟩
example : tests check_8762c8b02065_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第九十一条（节选）　经业主共同决定，业主共有资金可以用于补充专项维修资金。
可选行为记录
-/
def check_4e5abe519af4_91 : Rule :=
  ⟨"经业主共同决定，业主共有资金", "用于补充专项维修资金", .ordinary⟩
theorem rule_4e5abe519af4_91 (e : Evidence) :
    (review check_4e5abe519af4_91 e = success check_4e5abe519af4_91.mode ↔
      e.scope check_4e5abe519af4_91.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4e5abe519af4_91 e = .yes ∧ e.actionRecord check_4e5abe519af4_91.action = .yes) ∧
    (review check_4e5abe519af4_91 e = .unused ↔
      e.scope check_4e5abe519af4_91.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4e5abe519af4_91 e, unused_iff check_4e5abe519af4_91 e⟩
example : tests check_4e5abe519af4_91 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十二条（节选）　设区的市可以参照本条规定，根据本地实际，确定各类场所的管理责任人。
可选行为记录
-/
def check_10eb88f5813f_22 : Rule :=
  ⟨"设区的市", "参照本条规定，根据本地实际，确定各类场所的管理责任人", .ordinary⟩
theorem rule_10eb88f5813f_22 (e : Evidence) :
    (review check_10eb88f5813f_22 e = success check_10eb88f5813f_22.mode ↔
      e.scope check_10eb88f5813f_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_10eb88f5813f_22 e = .yes ∧ e.actionRecord check_10eb88f5813f_22.action = .yes) ∧
    (review check_10eb88f5813f_22 e = .unused ↔
      e.scope check_10eb88f5813f_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_10eb88f5813f_22 e, unused_iff check_10eb88f5813f_22 e⟩
example : tests check_10eb88f5813f_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第五条（节选）　街道人大工委一般由五至七名委员组成，设专职主任一名，根据工作需要可以配备专职副主任。
可选行为记录
-/
def check_ec58fb61238f_5 : Rule :=
  ⟨"街道人大工委一般由五至七名委员组成，设专职主任一名，根据工作需要", "配备专职副主任", .ordinary⟩
theorem rule_ec58fb61238f_5 (e : Evidence) :
    (review check_ec58fb61238f_5 e = success check_ec58fb61238f_5.mode ↔
      e.scope check_ec58fb61238f_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ec58fb61238f_5 e = .yes ∧ e.actionRecord check_ec58fb61238f_5.action = .yes) ∧
    (review check_ec58fb61238f_5 e = .unused ↔
      e.scope check_ec58fb61238f_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ec58fb61238f_5 e, unused_iff check_ec58fb61238f_5 e⟩
example : tests check_ec58fb61238f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第三十八条（节选）　集体合同期满前三个月内，合同双方均可以向对方提出重新订立或者续订集体合同的要求。
可选行为记录
-/
def check_cd8f31594cfb_38 : Rule :=
  ⟨"集体合同期满前三个月内，合同双方均", "向对方提出重新订立或者续订集体合同的要求", .ordinary⟩
theorem rule_cd8f31594cfb_38 (e : Evidence) :
    (review check_cd8f31594cfb_38 e = success check_cd8f31594cfb_38.mode ↔
      e.scope check_cd8f31594cfb_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cd8f31594cfb_38 e = .yes ∧ e.actionRecord check_cd8f31594cfb_38.action = .yes) ∧
    (review check_cd8f31594cfb_38 e = .unused ↔
      e.scope check_cd8f31594cfb_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cd8f31594cfb_38 e, unused_iff check_cd8f31594cfb_38 e⟩
example : tests check_cd8f31594cfb_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第三十三条（节选）　黄山市人民政府依照本条例的规定，可以制定实施办法。
可选行为记录
-/
def check_f60178427837_33 : Rule :=
  ⟨"黄山市人民政府依照本条例的规定，", "制定实施办法", .ordinary⟩
theorem rule_f60178427837_33 (e : Evidence) :
    (review check_f60178427837_33 e = success check_f60178427837_33.mode ↔
      e.scope check_f60178427837_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f60178427837_33 e = .yes ∧ e.actionRecord check_f60178427837_33.action = .yes) ∧
    (review check_f60178427837_33 e = .unused ↔
      e.scope check_f60178427837_33.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f60178427837_33 e, unused_iff check_f60178427837_33 e⟩
example : tests check_f60178427837_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
