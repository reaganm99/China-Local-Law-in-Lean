import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省东坡文化保护发展规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb519470a6cc8
原文节选
第二条（节选）　法律、法规对本条所列的文化形态，在文物保护、非物质文化遗产保护等方面另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_bdd693a2f082_2 : Rule :=
  ⟨"法律、法规对本条所列的文化形态，在文物保护、非物质文化遗产保护等方面另有规定的", "从其规定", .referral⟩
theorem rule_bdd693a2f082_2 (e : Evidence) :
    applyRule check_bdd693a2f082_2 e = result check_bdd693a2f082_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bdd693a2f082_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bdd693a2f082_2.response = .yes :=
  triggered_iff check_bdd693a2f082_2 e
example : tests check_bdd693a2f082_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十三条（节选）　承办单位为政府工作部门的，还应当将答复抄送省人民政府办公厅。
完整前件与应办分支
-/
def check_a51730f02f87_23 : Rule :=
  ⟨"承办单位为政府工作部门的", "还应当将答复抄送省人民政府办公厅", .duty⟩
theorem rule_a51730f02f87_23 (e : Evidence) :
    applyRule check_a51730f02f87_23 e = result check_a51730f02f87_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a51730f02f87_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a51730f02f87_23.response = .yes :=
  triggered_iff check_a51730f02f87_23 e
example : tests check_a51730f02f87_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第二十八条（节选）　违反本规定的行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_bd1d39290ad4_28 : Rule :=
  ⟨"违反本规定的行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_bd1d39290ad4_28 (e : Evidence) :
    applyRule check_bd1d39290ad4_28 e = result check_bd1d39290ad4_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd1d39290ad4_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd1d39290ad4_28.response = .yes :=
  triggered_iff check_bd1d39290ad4_28 e
example : tests check_bd1d39290ad4_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十一条（节选）　县级以上人大常委会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的，由省人大常委会向全国人大常委会报告或者书面提出审查请求。
完整前件与指定办理分支
-/
def check_df5c3177541b_31 : Rule :=
  ⟨"县级以上人大常委会对规范性文件进行审查，发现规范性文件可能存在不符合宪法规定、宪法原则或者宪法精神情形的", "由省人大常委会向全国人大常委会报告或者书面提出审查请求", .assignment⟩
theorem rule_df5c3177541b_31 (e : Evidence) :
    applyRule check_df5c3177541b_31 e = result check_df5c3177541b_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df5c3177541b_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df5c3177541b_31.response = .yes :=
  triggered_iff check_df5c3177541b_31 e
example : tests check_df5c3177541b_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五十条（节选）　违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_814bb514de71_50 : Rule :=
  ⟨"违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_814bb514de71_50 (e : Evidence) :
    applyRule check_814bb514de71_50 e = result check_814bb514de71_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_814bb514de71_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_814bb514de71_50.response = .yes :=
  triggered_iff check_814bb514de71_50 e
example : tests check_814bb514de71_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十条（节选）　用人单位因依法破产、撤销、解散或者其他原因终止的，依照国家有关法律、法规的规定，清偿其欠缴的生育保险费及利息、滞纳金。
完整前件与适用依据分支
-/
def check_fb8c9920aa3f_10 : Rule :=
  ⟨"用人单位因依法破产、撤销、解散或者其他原因终止的", "依照国家有关法律、法规的规定，清偿其欠缴的生育保险费及利息、滞纳金", .referral⟩
theorem rule_fb8c9920aa3f_10 (e : Evidence) :
    applyRule check_fb8c9920aa3f_10 e = result check_fb8c9920aa3f_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fb8c9920aa3f_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fb8c9920aa3f_10.response = .yes :=
  triggered_iff check_fb8c9920aa3f_10 e
example : tests check_fb8c9920aa3f_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四十八条（节选）　违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_aeadc4615c3a_48 : Rule :=
  ⟨"违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_aeadc4615c3a_48 (e : Evidence) :
    applyRule check_aeadc4615c3a_48 e = result check_aeadc4615c3a_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aeadc4615c3a_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aeadc4615c3a_48.response = .yes :=
  triggered_iff check_aeadc4615c3a_48 e
example : tests check_aeadc4615c3a_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第五十条（节选）　对大气污染防治，本条例未作规定的，依照《中华人民共和国生态环境法典》和有关法律法规的规定执行。
完整前件与适用依据分支
-/
def check_2d7c3fc23df0_50 : Rule :=
  ⟨"对大气污染防治，本条例未作规定的", "依照《中华人民共和国生态环境法典》和有关法律法规的规定执行", .referral⟩
theorem rule_2d7c3fc23df0_50 (e : Evidence) :
    applyRule check_2d7c3fc23df0_50 e = result check_2d7c3fc23df0_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d7c3fc23df0_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d7c3fc23df0_50.response = .yes :=
  triggered_iff check_2d7c3fc23df0_50 e
example : tests check_2d7c3fc23df0_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第三十条（节选）　对气象活动，本办法未作规定的，依照《中华人民共和国气象法》和有关法律法规的规定执行。
完整前件与适用依据分支
-/
def check_39ea35ecfdcb_30 : Rule :=
  ⟨"对气象活动，本办法未作规定的", "依照《中华人民共和国气象法》和有关法律法规的规定执行", .referral⟩
theorem rule_39ea35ecfdcb_30 (e : Evidence) :
    applyRule check_39ea35ecfdcb_30 e = result check_39ea35ecfdcb_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39ea35ecfdcb_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39ea35ecfdcb_30.response = .yes :=
  triggered_iff check_39ea35ecfdcb_30 e
example : tests check_39ea35ecfdcb_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第三十八条（节选）　对水土保持，本办法未作规定的，依照《中华人民共和国水土保持法》和其他法律法规的规定执行。
完整前件与适用依据分支
-/
def check_1a0fea2e80a9_38 : Rule :=
  ⟨"对水土保持，本办法未作规定的", "依照《中华人民共和国水土保持法》和其他法律法规的规定执行", .referral⟩
theorem rule_1a0fea2e80a9_38 (e : Evidence) :
    applyRule check_1a0fea2e80a9_38 e = result check_1a0fea2e80a9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0fea2e80a9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0fea2e80a9_38.response = .yes :=
  triggered_iff check_1a0fea2e80a9_38 e
example : tests check_1a0fea2e80a9_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第六十八条（节选）　对水污染防治，本条例未作规定的，依照《中华人民共和国水污染防治法》和其他法律法规的规定执行。
完整前件与适用依据分支
-/
def check_92329498e39f_68 : Rule :=
  ⟨"对水污染防治，本条例未作规定的", "依照《中华人民共和国水污染防治法》和其他法律法规的规定执行", .referral⟩
theorem rule_92329498e39f_68 (e : Evidence) :
    applyRule check_92329498e39f_68 e = result check_92329498e39f_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92329498e39f_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92329498e39f_68.response = .yes :=
  triggered_iff check_92329498e39f_68 e
example : tests check_92329498e39f_68 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第二十五条（节选）　违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_5ff4e28f3b90_25 : Rule :=
  ⟨"违反本条例的行为，根据国家和本省规定已实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_5ff4e28f3b90_25 (e : Evidence) :
    applyRule check_5ff4e28f3b90_25 e = result check_5ff4e28f3b90_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ff4e28f3b90_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ff4e28f3b90_25.response = .yes :=
  triggered_iff check_5ff4e28f3b90_25 e
example : tests check_5ff4e28f3b90_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第二十三条（节选）　违反本规定的行为，根据国家和本省规定已经实施综合行政执法管理的，从其规定。
完整前件与适用依据分支
-/
def check_81c924884f23_23 : Rule :=
  ⟨"违反本规定的行为，根据国家和本省规定已经实施综合行政执法管理的", "从其规定", .referral⟩
theorem rule_81c924884f23_23 (e : Evidence) :
    applyRule check_81c924884f23_23 e = result check_81c924884f23_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81c924884f23_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81c924884f23_23.response = .yes :=
  triggered_iff check_81c924884f23_23 e
example : tests check_81c924884f23_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十三条（节选）　因自然保护区自然条件的变化或者其他原因，需要修改自然保护区总体规划的，按照原规划的报批程序进行。
完整前件与适用依据分支
-/
def check_91fccf5c65b4_13 : Rule :=
  ⟨"因自然保护区自然条件的变化或者其他原因，需要修改自然保护区总体规划的", "按照原规划的报批程序进行", .referral⟩
theorem rule_91fccf5c65b4_13 (e : Evidence) :
    applyRule check_91fccf5c65b4_13 e = result check_91fccf5c65b4_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91fccf5c65b4_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91fccf5c65b4_13.response = .yes :=
  triggered_iff check_91fccf5c65b4_13 e
example : tests check_91fccf5c65b4_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十八条（节选）　对节约能源，本条例未作规定的，依照《中华人民共和国节约能源法》和其他法律法规的规定执行。
完整前件与适用依据分支
-/
def check_2eb23fab9946_38 : Rule :=
  ⟨"对节约能源，本条例未作规定的", "依照《中华人民共和国节约能源法》和其他法律法规的规定执行", .referral⟩
theorem rule_2eb23fab9946_38 (e : Evidence) :
    applyRule check_2eb23fab9946_38 e = result check_2eb23fab9946_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2eb23fab9946_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2eb23fab9946_38.response = .yes :=
  triggered_iff check_2eb23fab9946_38 e
example : tests check_2eb23fab9946_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省防震减灾规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189950f105c1ce5
原文节选
第二十二条（节选）　违反本规定的行为，根据国家和本省规定已实施综合行政执法管理的，由省人民政府确定的执法机构或者市、县、自治县人民政府综合行政执法机构处理。
完整前件与指定办理分支
-/
def check_eb04e487786f_22 : Rule :=
  ⟨"违反本规定的行为，根据国家和本省规定已实施综合行政执法管理的", "由省人民政府确定的执法机构或者市、县、自治县人民政府综合行政执法机构处理", .assignment⟩
theorem rule_eb04e487786f_22 (e : Evidence) :
    applyRule check_eb04e487786f_22 e = result check_eb04e487786f_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb04e487786f_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb04e487786f_22.response = .yes :=
  triggered_iff check_eb04e487786f_22 e
example : tests check_eb04e487786f_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十七条（节选）　区域性、行业性集体合同的订立、履行和监督检查等事项，本章没有规定的，依照本条例的有关规定执行。
完整前件与适用依据分支
-/
def check_c4ae13643224_37 : Rule :=
  ⟨"区域性、行业性集体合同的订立、履行和监督检查等事项，本章没有规定的", "依照本条例的有关规定执行", .referral⟩
theorem rule_c4ae13643224_37 (e : Evidence) :
    applyRule check_c4ae13643224_37 e = result check_c4ae13643224_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4ae13643224_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4ae13643224_37.response = .yes :=
  triggered_iff check_c4ae13643224_37 e
example : tests check_c4ae13643224_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第四十五条（节选）　对饮用水水源保护，本条例未作规定的，依照《中华人民共和国水污染防治法》和其他法律法规的规定执行。
完整前件与适用依据分支
-/
def check_b5843ebd5bd0_45 : Rule :=
  ⟨"对饮用水水源保护，本条例未作规定的", "依照《中华人民共和国水污染防治法》和其他法律法规的规定执行", .referral⟩
theorem rule_b5843ebd5bd0_45 (e : Evidence) :
    applyRule check_b5843ebd5bd0_45 e = result check_b5843ebd5bd0_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5843ebd5bd0_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5843ebd5bd0_45.response = .yes :=
  triggered_iff check_b5843ebd5bd0_45 e
example : tests check_b5843ebd5bd0_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
