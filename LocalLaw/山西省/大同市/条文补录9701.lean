import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第四十条（节选）　乡、镇人民代表大会代表应当和选民保持密切的联系，宣传法律法规和政策，宣传上级和本级人民代表大会的决议、决定，协助乡、镇人民政府推行工作，并向乡、镇人民代表大会和乡、镇人民政府反映人民群众的意见和要求。
应为事项正反记录核对
-/
def check_5b8472ceeae1_40 : Rule :=
  ⟨"乡、镇人民代表大会代表", .duty, "和选民保持密切的联系，宣传法律法规和政策，宣传上级和本级人民代表大会的决议、决定，协助乡、镇人民政府推行工作，并向乡、镇人民代表大会和乡、镇人民政府反映人民群众的意见和要求"⟩
theorem rule_5b8472ceeae1_40 (e : Evidence) :
    (review check_5b8472ceeae1_40 e = present check_5b8472ceeae1_40.mode ↔ eligible check_5b8472ceeae1_40 e ∧
      e.confirms check_5b8472ceeae1_40.conduct = .yes ∧ e.refutes check_5b8472ceeae1_40.conduct = .no) ∧
    (review check_5b8472ceeae1_40 e = absent check_5b8472ceeae1_40.mode ↔ eligible check_5b8472ceeae1_40 e ∧
      e.confirms check_5b8472ceeae1_40.conduct = .no ∧ e.refutes check_5b8472ceeae1_40.conduct = .yes) ∧
    (review check_5b8472ceeae1_40 e = .conflict ↔ eligible check_5b8472ceeae1_40 e ∧
      e.confirms check_5b8472ceeae1_40.conduct = .yes ∧ e.refutes check_5b8472ceeae1_40.conduct = .yes) :=
  outcomes check_5b8472ceeae1_40 e
example : tests check_5b8472ceeae1_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第四十七条（节选）　市中级人民法院、市人民检察院和县、区人民代表大会常务委员会认为市人民政府规章、决定、命令，存在不适当的情形的，可以向市人民代表大会常务委员会书面提出进行审查的要求。
可选事项正反记录核对
-/
def check_d204bd00ac2f_47 : Rule :=
  ⟨"市中级人民法院、市人民检察院和县、区人民代表大会常务委员会认为市人民政府规章、决定、命令，存在不适当的情形的，", .choice, "向市人民代表大会常务委员会书面提出进行审查的要求"⟩
theorem rule_d204bd00ac2f_47 (e : Evidence) :
    (review check_d204bd00ac2f_47 e = present check_d204bd00ac2f_47.mode ↔ eligible check_d204bd00ac2f_47 e ∧
      e.confirms check_d204bd00ac2f_47.conduct = .yes ∧ e.refutes check_d204bd00ac2f_47.conduct = .no) ∧
    (review check_d204bd00ac2f_47 e = absent check_d204bd00ac2f_47.mode ↔ eligible check_d204bd00ac2f_47 e ∧
      e.confirms check_d204bd00ac2f_47.conduct = .no ∧ e.refutes check_d204bd00ac2f_47.conduct = .yes) ∧
    (review check_d204bd00ac2f_47 e = .conflict ↔ eligible check_d204bd00ac2f_47 e ∧
      e.confirms check_d204bd00ac2f_47.conduct = .yes ∧ e.refutes check_d204bd00ac2f_47.conduct = .yes) :=
  outcomes check_d204bd00ac2f_47 e
example : tests check_d204bd00ac2f_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十四条（节选）　常务委员会举行会议时，经会议主持人同意，常务委员会组成人员可以在全体会议或者联组会议上作自选主题发言。
可选事项正反记录核对
-/
def check_37b178b023ed_34 : Rule :=
  ⟨"常务委员会举行会议时，经会议主持人同意，常务委员会组成人员", .choice, "在全体会议或者联组会议上作自选主题发言"⟩
theorem rule_37b178b023ed_34 (e : Evidence) :
    (review check_37b178b023ed_34 e = present check_37b178b023ed_34.mode ↔ eligible check_37b178b023ed_34 e ∧
      e.confirms check_37b178b023ed_34.conduct = .yes ∧ e.refutes check_37b178b023ed_34.conduct = .no) ∧
    (review check_37b178b023ed_34 e = absent check_37b178b023ed_34.mode ↔ eligible check_37b178b023ed_34 e ∧
      e.confirms check_37b178b023ed_34.conduct = .no ∧ e.refutes check_37b178b023ed_34.conduct = .yes) ∧
    (review check_37b178b023ed_34 e = .conflict ↔ eligible check_37b178b023ed_34 e ∧
      e.confirms check_37b178b023ed_34.conduct = .yes ∧ e.refutes check_37b178b023ed_34.conduct = .yes) :=
  outcomes check_37b178b023ed_34 e
example : tests check_37b178b023ed_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十九条（节选）　代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_c1021ec9d121_59 : Rule :=
  ⟨"代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_c1021ec9d121_59 (e : Evidence) :
    (review check_c1021ec9d121_59 e = present check_c1021ec9d121_59.mode ↔ eligible check_c1021ec9d121_59 e ∧
      e.confirms check_c1021ec9d121_59.conduct = .yes ∧ e.refutes check_c1021ec9d121_59.conduct = .no) ∧
    (review check_c1021ec9d121_59 e = absent check_c1021ec9d121_59.mode ↔ eligible check_c1021ec9d121_59 e ∧
      e.confirms check_c1021ec9d121_59.conduct = .no ∧ e.refutes check_c1021ec9d121_59.conduct = .yes) ∧
    (review check_c1021ec9d121_59 e = .conflict ↔ eligible check_c1021ec9d121_59 e ∧
      e.confirms check_c1021ec9d121_59.conduct = .yes ∧ e.refutes check_c1021ec9d121_59.conduct = .yes) :=
  outcomes check_c1021ec9d121_59 e
example : tests check_c1021ec9d121_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第五条（节选）　代表议案，质询案，建议、批评和意见承办单位应当实行主要领导负责制。
应为事项正反记录核对
-/
def check_d7a4c312e6e7_5 : Rule :=
  ⟨"代表议案，质询案，建议、批评和意见承办单位", .duty, "实行主要领导负责制"⟩
theorem rule_d7a4c312e6e7_5 (e : Evidence) :
    (review check_d7a4c312e6e7_5 e = present check_d7a4c312e6e7_5.mode ↔ eligible check_d7a4c312e6e7_5 e ∧
      e.confirms check_d7a4c312e6e7_5.conduct = .yes ∧ e.refutes check_d7a4c312e6e7_5.conduct = .no) ∧
    (review check_d7a4c312e6e7_5 e = absent check_d7a4c312e6e7_5.mode ↔ eligible check_d7a4c312e6e7_5 e ∧
      e.confirms check_d7a4c312e6e7_5.conduct = .no ∧ e.refutes check_d7a4c312e6e7_5.conduct = .yes) ∧
    (review check_d7a4c312e6e7_5 e = .conflict ↔ eligible check_d7a4c312e6e7_5 e ∧
      e.confirms check_d7a4c312e6e7_5.conduct = .yes ∧ e.refutes check_d7a4c312e6e7_5.conduct = .yes) :=
  outcomes check_d7a4c312e6e7_5 e
example : tests check_d7a4c312e6e7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第二十条（节选）　城市自来水供水企业和自建设施供水的企业，应当经常对供水管网进行测压、检漏、调整，确保供水管网压力符合国家规定的标准。
应为事项正反记录核对
-/
def check_5134dad0058b_20 : Rule :=
  ⟨"城市自来水供水企业和自建设施供水的企业，", .duty, "经常对供水管网进行测压、检漏、调整，确保供水管网压力符合国家规定的标准"⟩
theorem rule_5134dad0058b_20 (e : Evidence) :
    (review check_5134dad0058b_20 e = present check_5134dad0058b_20.mode ↔ eligible check_5134dad0058b_20 e ∧
      e.confirms check_5134dad0058b_20.conduct = .yes ∧ e.refutes check_5134dad0058b_20.conduct = .no) ∧
    (review check_5134dad0058b_20 e = absent check_5134dad0058b_20.mode ↔ eligible check_5134dad0058b_20 e ∧
      e.confirms check_5134dad0058b_20.conduct = .no ∧ e.refutes check_5134dad0058b_20.conduct = .yes) ∧
    (review check_5134dad0058b_20 e = .conflict ↔ eligible check_5134dad0058b_20 e ∧
      e.confirms check_5134dad0058b_20.conduct = .yes ∧ e.refutes check_5134dad0058b_20.conduct = .yes) :=
  outcomes check_5134dad0058b_20 e
example : tests check_5134dad0058b_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第二十四条（节选）　由用户原因造成无法抄表计量的，供水企业有权要求其限期纠正。
权利行使正反记录核对
-/
def check_5134dad0058b_24 : Rule :=
  ⟨"由用户原因造成无法抄表计量的，供水企业", .right, "要求其限期纠正"⟩
theorem rule_5134dad0058b_24 (e : Evidence) :
    (review check_5134dad0058b_24 e = present check_5134dad0058b_24.mode ↔ eligible check_5134dad0058b_24 e ∧
      e.confirms check_5134dad0058b_24.conduct = .yes ∧ e.refutes check_5134dad0058b_24.conduct = .no) ∧
    (review check_5134dad0058b_24 e = absent check_5134dad0058b_24.mode ↔ eligible check_5134dad0058b_24 e ∧
      e.confirms check_5134dad0058b_24.conduct = .no ∧ e.refutes check_5134dad0058b_24.conduct = .yes) ∧
    (review check_5134dad0058b_24 e = .conflict ↔ eligible check_5134dad0058b_24 e ∧
      e.confirms check_5134dad0058b_24.conduct = .yes ∧ e.refutes check_5134dad0058b_24.conduct = .yes) :=
  outcomes check_5134dad0058b_24 e
example : tests check_5134dad0058b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第十九条（节选）　从事供热经营活动应当依法取得经营资格。
应为事项正反记录核对
-/
def check_972a537b5bc5_19 : Rule :=
  ⟨"从事供热经营活动", .duty, "依法取得经营资格"⟩
theorem rule_972a537b5bc5_19 (e : Evidence) :
    (review check_972a537b5bc5_19 e = present check_972a537b5bc5_19.mode ↔ eligible check_972a537b5bc5_19 e ∧
      e.confirms check_972a537b5bc5_19.conduct = .yes ∧ e.refutes check_972a537b5bc5_19.conduct = .no) ∧
    (review check_972a537b5bc5_19 e = absent check_972a537b5bc5_19.mode ↔ eligible check_972a537b5bc5_19 e ∧
      e.confirms check_972a537b5bc5_19.conduct = .no ∧ e.refutes check_972a537b5bc5_19.conduct = .yes) ∧
    (review check_972a537b5bc5_19 e = .conflict ↔ eligible check_972a537b5bc5_19 e ∧
      e.confirms check_972a537b5bc5_19.conduct = .yes ∧ e.refutes check_972a537b5bc5_19.conduct = .yes) :=
  outcomes check_972a537b5bc5_19 e
example : tests check_972a537b5bc5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第二十一条（节选）　运营单位或者污泥处理处置单位应当安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并向排水与污水处理主管部门、生态环境部门报告。
应为事项正反记录核对
-/
def check_81893798a640_21 : Rule :=
  ⟨"运营单位或者污泥处理处置单位", .duty, "安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并向排水与污水处理主管部门、生态环境部门报告"⟩
theorem rule_81893798a640_21 (e : Evidence) :
    (review check_81893798a640_21 e = present check_81893798a640_21.mode ↔ eligible check_81893798a640_21 e ∧
      e.confirms check_81893798a640_21.conduct = .yes ∧ e.refutes check_81893798a640_21.conduct = .no) ∧
    (review check_81893798a640_21 e = absent check_81893798a640_21.mode ↔ eligible check_81893798a640_21 e ∧
      e.confirms check_81893798a640_21.conduct = .no ∧ e.refutes check_81893798a640_21.conduct = .yes) ∧
    (review check_81893798a640_21 e = .conflict ↔ eligible check_81893798a640_21 e ∧
      e.confirms check_81893798a640_21.conduct = .yes ∧ e.refutes check_81893798a640_21.conduct = .yes) :=
  outcomes check_81893798a640_21 e
example : tests check_81893798a640_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第二十条（节选）　排污单位应当依法设置入河排污口并安装标志牌。
应为事项正反记录核对
-/
def check_347b81e41c5a_20 : Rule :=
  ⟨"排污单位", .duty, "依法设置入河排污口并安装标志牌"⟩
theorem rule_347b81e41c5a_20 (e : Evidence) :
    (review check_347b81e41c5a_20 e = present check_347b81e41c5a_20.mode ↔ eligible check_347b81e41c5a_20 e ∧
      e.confirms check_347b81e41c5a_20.conduct = .yes ∧ e.refutes check_347b81e41c5a_20.conduct = .no) ∧
    (review check_347b81e41c5a_20 e = absent check_347b81e41c5a_20.mode ↔ eligible check_347b81e41c5a_20 e ∧
      e.confirms check_347b81e41c5a_20.conduct = .no ∧ e.refutes check_347b81e41c5a_20.conduct = .yes) ∧
    (review check_347b81e41c5a_20 e = .conflict ↔ eligible check_347b81e41c5a_20 e ∧
      e.confirms check_347b81e41c5a_20.conduct = .yes ∧ e.refutes check_347b81e41c5a_20.conduct = .yes) :=
  outcomes check_347b81e41c5a_20 e
example : tests check_347b81e41c5a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三条（节选）　水污染防治应当以改善水环境质量为目标，坚持预防为主、保护优先、防治结合、综合治理、绿色发展、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_e3b261dde8e6_3 : Rule :=
  ⟨"水污染防治", .duty, "以改善水环境质量为目标，坚持预防为主、保护优先、防治结合、综合治理、绿色发展、公众参与、损害担责的原则"⟩
theorem rule_e3b261dde8e6_3 (e : Evidence) :
    (review check_e3b261dde8e6_3 e = present check_e3b261dde8e6_3.mode ↔ eligible check_e3b261dde8e6_3 e ∧
      e.confirms check_e3b261dde8e6_3.conduct = .yes ∧ e.refutes check_e3b261dde8e6_3.conduct = .no) ∧
    (review check_e3b261dde8e6_3 e = absent check_e3b261dde8e6_3.mode ↔ eligible check_e3b261dde8e6_3 e ∧
      e.confirms check_e3b261dde8e6_3.conduct = .no ∧ e.refutes check_e3b261dde8e6_3.conduct = .yes) ∧
    (review check_e3b261dde8e6_3 e = .conflict ↔ eligible check_e3b261dde8e6_3 e ∧
      e.confirms check_e3b261dde8e6_3.conduct = .yes ∧ e.refutes check_e3b261dde8e6_3.conduct = .yes) :=
  outcomes check_e3b261dde8e6_3 e
example : tests check_e3b261dde8e6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第十五条（节选）　海绵城市建设应当逐步采用新材料、新技术、新工艺、新设备，提高海绵城市建设质量，确保海绵城市建设安全。
应为事项正反记录核对
-/
def check_f1fbfd5b9a98_15 : Rule :=
  ⟨"海绵城市建设", .duty, "逐步采用新材料、新技术、新工艺、新设备，提高海绵城市建设质量，确保海绵城市建设安全"⟩
theorem rule_f1fbfd5b9a98_15 (e : Evidence) :
    (review check_f1fbfd5b9a98_15 e = present check_f1fbfd5b9a98_15.mode ↔ eligible check_f1fbfd5b9a98_15 e ∧
      e.confirms check_f1fbfd5b9a98_15.conduct = .yes ∧ e.refutes check_f1fbfd5b9a98_15.conduct = .no) ∧
    (review check_f1fbfd5b9a98_15 e = absent check_f1fbfd5b9a98_15.mode ↔ eligible check_f1fbfd5b9a98_15 e ∧
      e.confirms check_f1fbfd5b9a98_15.conduct = .no ∧ e.refutes check_f1fbfd5b9a98_15.conduct = .yes) ∧
    (review check_f1fbfd5b9a98_15 e = .conflict ↔ eligible check_f1fbfd5b9a98_15 e ∧
      e.confirms check_f1fbfd5b9a98_15.conduct = .yes ∧ e.refutes check_f1fbfd5b9a98_15.conduct = .yes) :=
  outcomes check_f1fbfd5b9a98_15 e
example : tests check_f1fbfd5b9a98_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第二十五条（节选）　由建设单位招标选聘物业服务企业的，应当签订前期物业服务合同，并向物业所在地县、区物业管理主管部门、街道办事处、乡镇人民政府备案。
应为事项正反记录核对
-/
def check_e3545483c009_25 : Rule :=
  ⟨"由建设单位招标选聘物业服务企业的，", .duty, "签订前期物业服务合同，并向物业所在地县、区物业管理主管部门、街道办事处、乡镇人民政府备案"⟩
theorem rule_e3545483c009_25 (e : Evidence) :
    (review check_e3545483c009_25 e = present check_e3545483c009_25.mode ↔ eligible check_e3545483c009_25 e ∧
      e.confirms check_e3545483c009_25.conduct = .yes ∧ e.refutes check_e3545483c009_25.conduct = .no) ∧
    (review check_e3545483c009_25 e = absent check_e3545483c009_25.mode ↔ eligible check_e3545483c009_25 e ∧
      e.confirms check_e3545483c009_25.conduct = .no ∧ e.refutes check_e3545483c009_25.conduct = .yes) ∧
    (review check_e3545483c009_25 e = .conflict ↔ eligible check_e3545483c009_25 e ∧
      e.confirms check_e3545483c009_25.conduct = .yes ∧ e.refutes check_e3545483c009_25.conduct = .yes) :=
  outcomes check_e3545483c009_25 e
example : tests check_e3545483c009_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第二十七条（节选）　恒山风景名胜区内的单位和个人，应当搞好景区清扫保洁、垃圾拾捡，实行分类收集并清运下山，提高垃圾减量化、资源化、无害化处理水平，确保游览环境清洁。
应为事项正反记录核对
-/
def check_3c85cd6c83a1_27 : Rule :=
  ⟨"恒山风景名胜区内的单位和个人，", .duty, "搞好景区清扫保洁、垃圾拾捡，实行分类收集并清运下山，提高垃圾减量化、资源化、无害化处理水平，确保游览环境清洁"⟩
theorem rule_3c85cd6c83a1_27 (e : Evidence) :
    (review check_3c85cd6c83a1_27 e = present check_3c85cd6c83a1_27.mode ↔ eligible check_3c85cd6c83a1_27 e ∧
      e.confirms check_3c85cd6c83a1_27.conduct = .yes ∧ e.refutes check_3c85cd6c83a1_27.conduct = .no) ∧
    (review check_3c85cd6c83a1_27 e = absent check_3c85cd6c83a1_27.mode ↔ eligible check_3c85cd6c83a1_27 e ∧
      e.confirms check_3c85cd6c83a1_27.conduct = .no ∧ e.refutes check_3c85cd6c83a1_27.conduct = .yes) ∧
    (review check_3c85cd6c83a1_27 e = .conflict ↔ eligible check_3c85cd6c83a1_27 e ∧
      e.confirms check_3c85cd6c83a1_27.conduct = .yes ∧ e.refutes check_3c85cd6c83a1_27.conduct = .yes) :=
  outcomes check_3c85cd6c83a1_27 e
example : tests check_3c85cd6c83a1_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
