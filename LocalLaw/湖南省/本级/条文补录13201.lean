import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第四十四条（节选）　对违反本条例规定的其他行为，有关法律、法规、规章规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_2916068213cd_44 : Rule :=
  ⟨"对违反本条例规定的其他行为，有关法律、法规、规章规定了法律责任的", "从其规定", .referral⟩
theorem rule_2916068213cd_44 (e : Evidence) :
    applyRule check_2916068213cd_44 e = result check_2916068213cd_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2916068213cd_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2916068213cd_44.response = .yes :=
  triggered_iff check_2916068213cd_44 e
example : tests check_2916068213cd_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第四十五条（节选）　行业性、区域性工资集体协商程序，本章没有规定的，参照本条例第四章规定的协商程序。
完整前件与适用依据分支
-/
def check_89b834292f78_45 : Rule :=
  ⟨"行业性、区域性工资集体协商程序，本章没有规定的", "参照本条例第四章规定的协商程序", .referral⟩
theorem rule_89b834292f78_45 (e : Evidence) :
    applyRule check_89b834292f78_45 e = result check_89b834292f78_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89b834292f78_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89b834292f78_45.response = .yes :=
  triggered_iff check_89b834292f78_45 e
example : tests check_89b834292f78_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第三十四条（节选）　违反本条例第十条第一款和第二款、第十三条、第十六条、第二十二条规定的，依照国家有关法律、行政法规的规定处理。
完整前件与适用依据分支
-/
def check_0da9261f43f9_34 : Rule :=
  ⟨"违反本条例第十条第一款和第二款、第十三条、第十六条、第二十二条规定的", "依照国家有关法律、行政法规的规定处理", .referral⟩
theorem rule_0da9261f43f9_34 (e : Evidence) :
    applyRule check_0da9261f43f9_34 e = result check_0da9261f43f9_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0da9261f43f9_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0da9261f43f9_34.response = .yes :=
  triggered_iff check_0da9261f43f9_34 e
example : tests check_0da9261f43f9_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第二十五条（节选）　违反劳动保障法律法规的行为在两年内未被发现，也未被举报、投诉的，人力资源和社会保障部门不再查处。
完整前件与排除分支
-/
def check_869b89dc5a13_25 : Rule :=
  ⟨"违反劳动保障法律法规的行为在两年内未被发现，也未被举报、投诉的", "人力资源和社会保障部门不再查处", .exclusion⟩
theorem rule_869b89dc5a13_25 (e : Evidence) :
    applyRule check_869b89dc5a13_25 e = result check_869b89dc5a13_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_869b89dc5a13_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_869b89dc5a13_25.response = .yes :=
  triggered_iff check_869b89dc5a13_25 e
example : tests check_869b89dc5a13_25 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第五十九条（节选）　街道办事处履行土地管理相关职责的，适用本办法关于乡（镇）人民政府的有关规定。
完整前件与适用依据分支
-/
def check_291b9d3cfd4d_59 : Rule :=
  ⟨"街道办事处履行土地管理相关职责的", "适用本办法关于乡（镇）人民政府的有关规定", .referral⟩
theorem rule_291b9d3cfd4d_59 (e : Evidence) :
    applyRule check_291b9d3cfd4d_59 e = result check_291b9d3cfd4d_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_291b9d3cfd4d_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_291b9d3cfd4d_59.response = .yes :=
  triggered_iff check_291b9d3cfd4d_59 e
example : tests check_291b9d3cfd4d_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第三十二条（节选）　违反本办法，侵犯职工或者工会合法权益的，依据《工会法》的有关规定处理。
完整前件与适用依据分支
-/
def check_5b42be4ab311_32 : Rule :=
  ⟨"违反本办法，侵犯职工或者工会合法权益的", "依据《工会法》的有关规定处理", .referral⟩
theorem rule_5b42be4ab311_32 (e : Evidence) :
    applyRule check_5b42be4ab311_32 e = result check_5b42be4ab311_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b42be4ab311_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b42be4ab311_32.response = .yes :=
  triggered_iff check_5b42be4ab311_32 e
example : tests check_5b42be4ab311_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第八条（节选）　非师范大中专院校应届毕业生到中小学或者职业中学任教的，由任教学校所在地县级以上人民政府参照相应学历的师范院校毕业生学习期间的专业奖学金数额，给予一次性补贴。
完整前件与指定办理分支
-/
def check_971b2ff5f8e6_8 : Rule :=
  ⟨"非师范大中专院校应届毕业生到中小学或者职业中学任教的", "由任教学校所在地县级以上人民政府参照相应学历的师范院校毕业生学习期间的专业奖学金数额，给予一次性补贴", .assignment⟩
theorem rule_971b2ff5f8e6_8 (e : Evidence) :
    applyRule check_971b2ff5f8e6_8 e = result check_971b2ff5f8e6_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_971b2ff5f8e6_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_971b2ff5f8e6_8.response = .yes :=
  triggered_iff check_971b2ff5f8e6_8 e
example : tests check_971b2ff5f8e6_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第三十一条（节选）　建筑市场管理人员玩忽职守、滥用职权、敲诈勒索、徇私舞弊的，由其所在单位或者有关主管部门给予处分。
完整前件与指定办理分支
-/
def check_67368b9b6757_31 : Rule :=
  ⟨"建筑市场管理人员玩忽职守、滥用职权、敲诈勒索、徇私舞弊的", "由其所在单位或者有关主管部门给予处分", .assignment⟩
theorem rule_67368b9b6757_31 (e : Evidence) :
    applyRule check_67368b9b6757_31 e = result check_67368b9b6757_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67368b9b6757_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67368b9b6757_31.response = .yes :=
  triggered_iff check_67368b9b6757_31 e
example : tests check_67368b9b6757_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第三十条（节选）　项目法人发出的指令违反法律、法规规定的，总监理工程师有权拒绝执行，并书面通知项目法人。
完整前件与行权分支
-/
def check_abcd02e455d4_30 : Rule :=
  ⟨"项目法人发出的指令违反法律、法规规定的", "总监理工程师有权拒绝执行，并书面通知项目法人", .right⟩
theorem rule_abcd02e455d4_30 (e : Evidence) :
    applyRule check_abcd02e455d4_30 e = result check_abcd02e455d4_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_abcd02e455d4_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_abcd02e455d4_30.response = .yes :=
  triggered_iff check_abcd02e455d4_30 e
example : tests check_abcd02e455d4_30 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_466adab482f1_54 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_466adab482f1_54 (e : Evidence) :
    applyRule check_466adab482f1_54 e = result check_466adab482f1_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_466adab482f1_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_466adab482f1_54.response = .yes :=
  triggered_iff check_466adab482f1_54 e
example : tests check_466adab482f1_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第十五条（节选）　违反本规定的行为，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_16f71831bde0_15 : Rule :=
  ⟨"违反本规定的行为，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_16f71831bde0_15 (e : Evidence) :
    applyRule check_16f71831bde0_15 e = result check_16f71831bde0_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16f71831bde0_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16f71831bde0_15.response = .yes :=
  triggered_iff check_16f71831bde0_15 e
example : tests check_16f71831bde0_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_989158f71ca5_19 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_989158f71ca5_19 (e : Evidence) :
    applyRule check_989158f71ca5_19 e = result check_989158f71ca5_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_989158f71ca5_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_989158f71ca5_19.response = .yes :=
  triggered_iff check_989158f71ca5_19 e
example : tests check_989158f71ca5_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe1dc275e38
原文节选
第四十五条（节选）　违反本条例规定的其他行为，法律法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_42e9a6b7bb1e_45 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_42e9a6b7bb1e_45 (e : Evidence) :
    applyRule check_42e9a6b7bb1e_45 e = result check_42e9a6b7bb1e_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42e9a6b7bb1e_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42e9a6b7bb1e_45.response = .yes :=
  triggered_iff check_42e9a6b7bb1e_45 e
example : tests check_42e9a6b7bb1e_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第二十一条（节选）　采矿权人自领取采矿许可证之日起一年内，未进行建设或者生产的，由原发证机关注销其采矿许可证。
完整前件与指定办理分支
-/
def check_f909db27834b_21 : Rule :=
  ⟨"采矿权人自领取采矿许可证之日起一年内，未进行建设或者生产的", "由原发证机关注销其采矿许可证", .assignment⟩
theorem rule_f909db27834b_21 (e : Evidence) :
    applyRule check_f909db27834b_21 e = result check_f909db27834b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f909db27834b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f909db27834b_21.response = .yes :=
  triggered_iff check_f909db27834b_21 e
example : tests check_f909db27834b_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193af8b6305538a
原文节选
第二十条（节选）　制定机关收到书面审查意见后逾期未报送书面处理意见的，县级以上人大常委会办公室（厅）可以向制定机关发函督促，要求制定机关限期报送书面处理意见。
完整前件与可选分支
-/
def check_2c926628545b_20 : Rule :=
  ⟨"制定机关收到书面审查意见后逾期未报送书面处理意见的", "县级以上人大常委会办公室（厅）可以向制定机关发函督促，要求制定机关限期报送书面处理意见", .option⟩
theorem rule_2c926628545b_20 (e : Evidence) :
    applyRule check_2c926628545b_20 e = result check_2c926628545b_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2c926628545b_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2c926628545b_20.response = .yes :=
  triggered_iff check_2c926628545b_20 e
example : tests check_2c926628545b_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_34c58cabc6c3_27 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_34c58cabc6c3_27 (e : Evidence) :
    applyRule check_34c58cabc6c3_27 e = result check_34c58cabc6c3_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_34c58cabc6c3_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_34c58cabc6c3_27.response = .yes :=
  triggered_iff check_34c58cabc6c3_27 e
example : tests check_34c58cabc6c3_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_a3755dbfc8d0_38 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_a3755dbfc8d0_38 (e : Evidence) :
    applyRule check_a3755dbfc8d0_38 e = result check_a3755dbfc8d0_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3755dbfc8d0_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3755dbfc8d0_38.response = .yes :=
  triggered_iff check_a3755dbfc8d0_38 e
example : tests check_a3755dbfc8d0_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第六十二条（节选）　违反本条例规定的行为，法律法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_d85874de50f2_62 : Rule :=
  ⟨"违反本条例规定的行为，法律法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_d85874de50f2_62 (e : Evidence) :
    applyRule check_d85874de50f2_62 e = result check_d85874de50f2_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d85874de50f2_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d85874de50f2_62.response = .yes :=
  triggered_iff check_d85874de50f2_62 e
example : tests check_d85874de50f2_62 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
