import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第十五条（节选）　无承担机关、单位的，由决定设立该机构的机关、单位指定承担主体。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b82d056c48b1_15 : Rule :=
  ⟨"无承担机关、单位的", "由决定设立该机构的机关、单位指定承担主体", .assignment⟩
theorem rule_b82d056c48b1_15 (e : Evidence) :
    applyRule check_b82d056c48b1_15 e = result check_b82d056c48b1_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b82d056c48b1_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b82d056c48b1_15.response = .yes :=
  triggered_iff check_b82d056c48b1_15 e
example : tests check_b82d056c48b1_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五十七条（节选）　公民、法人和其他组织通过公益性社会组织或者市、区人民政府及其有关部门，捐赠财产用于公共文化设施建设和服务提供的，依法享受税收优惠等政策。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_70b7445c1a91_57 : Rule :=
  ⟨"公民、法人和其他组织通过公益性社会组织或者市、区人民政府及其有关部门，捐赠财产用于公共文化设施建设和服务提供的", "依法享受税收优惠等政策", .referral⟩
theorem rule_70b7445c1a91_57 (e : Evidence) :
    applyRule check_70b7445c1a91_57 e = result check_70b7445c1a91_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_70b7445c1a91_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_70b7445c1a91_57.response = .yes :=
  triggered_iff check_70b7445c1a91_57 e
example : tests check_70b7445c1a91_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十八条（节选）　本章未作规定的，适用本条例其他有关规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_45c91a7b44e6_38 : Rule :=
  ⟨"本章未作规定的", "适用本条例其他有关规定", .referral⟩
theorem rule_45c91a7b44e6_38 (e : Evidence) :
    applyRule check_45c91a7b44e6_38 e = result check_45c91a7b44e6_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45c91a7b44e6_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45c91a7b44e6_38.response = .yes :=
  triggered_iff check_45c91a7b44e6_38 e
example : tests check_45c91a7b44e6_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十八条（节选）　本章未作规定的，适用本条例其他有关规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_45c91a7b44e6_48 : Rule :=
  ⟨"本章未作规定的", "适用本条例其他有关规定", .referral⟩
theorem rule_45c91a7b44e6_48 (e : Evidence) :
    applyRule check_45c91a7b44e6_48 e = result check_45c91a7b44e6_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_45c91a7b44e6_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_45c91a7b44e6_48.response = .yes :=
  triggered_iff check_45c91a7b44e6_48 e
example : tests check_45c91a7b44e6_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第二十九条（节选）　选民登记后迁出原选区的，由新迁入的选区核对确认后列入新迁入选区选民名单；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ca5e1d356da0_29 : Rule :=
  ⟨"选民登记后迁出原选区的", "由新迁入的选区核对确认后列入新迁入选区选民名单", .assignment⟩
theorem rule_ca5e1d356da0_29 (e : Evidence) :
    applyRule check_ca5e1d356da0_29 e = result check_ca5e1d356da0_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5e1d356da0_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5e1d356da0_29.response = .yes :=
  triggered_iff check_ca5e1d356da0_29 e
example : tests check_ca5e1d356da0_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第二十六条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7b82e8237dfb_26 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_7b82e8237dfb_26 (e : Evidence) :
    applyRule check_7b82e8237dfb_26 e = result check_7b82e8237dfb_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7b82e8237dfb_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7b82e8237dfb_26.response = .yes :=
  triggered_iff check_7b82e8237dfb_26 e
example : tests check_7b82e8237dfb_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十二条（节选）　不享受医疗保险或者公费医疗的，由区人民政府解决。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2d953da17fac_32 : Rule :=
  ⟨"不享受医疗保险或者公费医疗的", "由区人民政府解决", .assignment⟩
theorem rule_2d953da17fac_32 (e : Evidence) :
    applyRule check_2d953da17fac_32 e = result check_2d953da17fac_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d953da17fac_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d953da17fac_32.response = .yes :=
  triggered_iff check_2d953da17fac_32 e
example : tests check_2d953da17fac_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第六条（节选）　国家尚未制定标准的，执行行业标准；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_114fb6490470_6 : Rule :=
  ⟨"国家尚未制定标准的", "执行行业标准", .referral⟩
theorem rule_114fb6490470_6 (e : Evidence) :
    applyRule check_114fb6490470_6 e = result check_114fb6490470_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_114fb6490470_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_114fb6490470_6.response = .yes :=
  triggered_iff check_114fb6490470_6 e
example : tests check_114fb6490470_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十八条（节选）　本章未作规定的，适用本条例其他有关规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_0358d2cfdd3e_38 : Rule :=
  ⟨"本章未作规定的", "适用本条例其他有关规定", .referral⟩
theorem rule_0358d2cfdd3e_38 (e : Evidence) :
    applyRule check_0358d2cfdd3e_38 e = result check_0358d2cfdd3e_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0358d2cfdd3e_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0358d2cfdd3e_38.response = .yes :=
  triggered_iff check_0358d2cfdd3e_38 e
example : tests check_0358d2cfdd3e_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第五十条（节选）　违反本条例第四十一条、第四十四条规定，有关行政监督部门擅自增加审批事项和非法干涉或者侵犯招标人自主权的，对于举报或者投诉不及时处理，或者不为举报人保密的，由有关部门对单位直接负责的主管人员和其他直接责任人员依法给予警告、记过、记大过的处分；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2acedd4bc502_50 : Rule :=
  ⟨"违反本条例第四十一条、第四十四条规定，有关行政监督部门擅自增加审批事项和非法干涉或者侵犯招标人自主权的，对于举报或者投诉不及时处理，或者不为举报人保密的", "由有关部门对单位直接负责的主管人员和其他直接责任人员依法给予警告、记过、记大过的处分", .assignment⟩
theorem rule_2acedd4bc502_50 (e : Evidence) :
    applyRule check_2acedd4bc502_50 e = result check_2acedd4bc502_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2acedd4bc502_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2acedd4bc502_50.response = .yes :=
  triggered_iff check_2acedd4bc502_50 e
example : tests check_2acedd4bc502_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第六十九条（节选）　违反本条例第三十一条第二款规定，未取得景区讲解员证的个人在景区内为团队旅游提供讲解服务的，由景区进行劝阻和警告；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4c578a87a59e_69 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，未取得景区讲解员证的个人在景区内为团队旅游提供讲解服务的", "由景区进行劝阻和警告", .assignment⟩
theorem rule_4c578a87a59e_69 (e : Evidence) :
    applyRule check_4c578a87a59e_69 e = result check_4c578a87a59e_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c578a87a59e_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c578a87a59e_69.response = .yes :=
  triggered_iff check_4c578a87a59e_69 e
example : tests check_4c578a87a59e_69 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第三十条（节选）　设置的场景不适宜未成年人的，不得允许未成年人进入；
条件或办理时点对应的完整前件与禁止分支
-/
def check_1885527c062b_30 : Rule :=
  ⟨"设置的场景不适宜未成年人的", "不得允许未成年人进入", .ban⟩
theorem rule_1885527c062b_30 (e : Evidence) :
    applyRule check_1885527c062b_30 e = result check_1885527c062b_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1885527c062b_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1885527c062b_30.response = .yes :=
  triggered_iff check_1885527c062b_30 e
example : tests check_1885527c062b_30 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十条（节选）　以营利为目的，聚众赌博或者以赌博为业的，依照《中华人民共和国刑法》追究刑事责任。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_2b21dabd7d8d_10 : Rule :=
  ⟨"以营利为目的，聚众赌博或者以赌博为业的", "依照《中华人民共和国刑法》追究刑事责任", .referral⟩
theorem rule_2b21dabd7d8d_10 (e : Evidence) :
    applyRule check_2b21dabd7d8d_10 e = result check_2b21dabd7d8d_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b21dabd7d8d_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b21dabd7d8d_10.response = .yes :=
  triggered_iff check_2b21dabd7d8d_10 e
example : tests check_2b21dabd7d8d_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十一条（节选）　以营利为目的，为赌博提供条件，或者参与赌博赌资较大，尚不够刑事处罚的，依据《中华人民共和国治安管理处罚法》的有关规定予以处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_2b21dabd7d8d_11 : Rule :=
  ⟨"以营利为目的，为赌博提供条件，或者参与赌博赌资较大，尚不够刑事处罚的", "依据《中华人民共和国治安管理处罚法》的有关规定予以处罚", .referral⟩
theorem rule_2b21dabd7d8d_11 (e : Evidence) :
    applyRule check_2b21dabd7d8d_11 e = result check_2b21dabd7d8d_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b21dabd7d8d_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b21dabd7d8d_11.response = .yes :=
  triggered_iff check_2b21dabd7d8d_11 e
example : tests check_2b21dabd7d8d_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第四十九条（节选）　违反本条例的规定，擅自设立心理咨询服务机构的，擅自从事精神疾病的诊断、治疗工作的，依照有关法律、法规的规定予以处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_20a816d10e6c_49 : Rule :=
  ⟨"违反本条例的规定，擅自设立心理咨询服务机构的，擅自从事精神疾病的诊断、治疗工作的", "依照有关法律、法规的规定予以处罚", .referral⟩
theorem rule_20a816d10e6c_49 (e : Evidence) :
    applyRule check_20a816d10e6c_49 e = result check_20a816d10e6c_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a816d10e6c_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a816d10e6c_49.response = .yes :=
  triggered_iff check_20a816d10e6c_49 e
example : tests check_20a816d10e6c_49 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第五十一条（节选）　精神卫生医疗机构从业人员违反本条例规定，不遵守精神疾病诊断标准、诊疗规范，造成严重后果的，由卫生行政部门给予警告或者责令暂停六个月以上一年以下执业活动；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_20a816d10e6c_51 : Rule :=
  ⟨"精神卫生医疗机构从业人员违反本条例规定，不遵守精神疾病诊断标准、诊疗规范，造成严重后果的", "由卫生行政部门给予警告或者责令暂停六个月以上一年以下执业活动", .assignment⟩
theorem rule_20a816d10e6c_51 (e : Evidence) :
    applyRule check_20a816d10e6c_51 e = result check_20a816d10e6c_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a816d10e6c_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a816d10e6c_51.response = .yes :=
  triggered_iff check_20a816d10e6c_51 e
example : tests check_20a816d10e6c_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十二条（节选）　救治见义勇为负伤人员的费用，有工作单位的，由所在工作单位暂付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3a47361a5cba_12 : Rule :=
  ⟨"救治见义勇为负伤人员的费用，有工作单位的", "由所在工作单位暂付", .assignment⟩
theorem rule_3a47361a5cba_12 (e : Evidence) :
    applyRule check_3a47361a5cba_12 e = result check_3a47361a5cba_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a47361a5cba_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a47361a5cba_12.response = .yes :=
  triggered_iff check_3a47361a5cba_12 e
example : tests check_3a47361a5cba_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十四条（节选）　属于企业职工的，依照本市有关企业劳动者工伤保险的规定享受工伤津贴；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3a47361a5cba_14 : Rule :=
  ⟨"属于企业职工的", "依照本市有关企业劳动者工伤保险的规定享受工伤津贴", .referral⟩
theorem rule_3a47361a5cba_14 (e : Evidence) :
    applyRule check_3a47361a5cba_14 e = result check_3a47361a5cba_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a47361a5cba_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a47361a5cba_14.response = .yes :=
  triggered_iff check_3a47361a5cba_14 e
example : tests check_3a47361a5cba_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第三十九条（节选）　患者确无能力支付医疗急救费用的，院前医疗急救机构和院内医疗急救机构实施救治后，可以依据国家和本市有关规定向疾病应急救助基金、道路交通事故社会救助基金、城乡医疗救助基金等申请经费补助。
条件或办理时点对应的完整前件与可选分支
-/
def check_07bdbb0617bb_39 : Rule :=
  ⟨"患者确无能力支付医疗急救费用的，院前医疗急救机构和院内医疗急救机构实施救治后", "可以依据国家和本市有关规定向疾病应急救助基金、道路交通事故社会救助基金、城乡医疗救助基金等申请经费补助", .option⟩
theorem rule_07bdbb0617bb_39 (e : Evidence) :
    applyRule check_07bdbb0617bb_39 e = result check_07bdbb0617bb_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07bdbb0617bb_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07bdbb0617bb_39.response = .yes :=
  triggered_iff check_07bdbb0617bb_39 e
example : tests check_07bdbb0617bb_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第四十条（节选）　单位和个人向院前医疗急救事业进行公益捐赠的，依法享受相应的企业所得税和个人所得税优惠政策。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_07bdbb0617bb_40 : Rule :=
  ⟨"单位和个人向院前医疗急救事业进行公益捐赠的", "依法享受相应的企业所得税和个人所得税优惠政策", .referral⟩
theorem rule_07bdbb0617bb_40 (e : Evidence) :
    applyRule check_07bdbb0617bb_40 e = result check_07bdbb0617bb_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07bdbb0617bb_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07bdbb0617bb_40.response = .yes :=
  triggered_iff check_07bdbb0617bb_40 e
example : tests check_07bdbb0617bb_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六十三条（节选）　中医医疗机构、中医类别执业医师提供院前医疗急救服务的，由中医药管理部门按照国家和本市有关规定实施监督管理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_07bdbb0617bb_63 : Rule :=
  ⟨"中医医疗机构、中医类别执业医师提供院前医疗急救服务的", "由中医药管理部门按照国家和本市有关规定实施监督管理", .assignment⟩
theorem rule_07bdbb0617bb_63 (e : Evidence) :
    applyRule check_07bdbb0617bb_63 e = result check_07bdbb0617bb_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07bdbb0617bb_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07bdbb0617bb_63.response = .yes :=
  triggered_iff check_07bdbb0617bb_63 e
example : tests check_07bdbb0617bb_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
