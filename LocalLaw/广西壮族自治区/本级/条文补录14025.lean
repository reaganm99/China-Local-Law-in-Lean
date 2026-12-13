import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第十四条（节选）　乡村规划的编制应当以国民经济和社会发展规划、乡村振兴规划、上一层次城乡规划为依据，与土地利用总体规划以及农业、林业、水利、电力、环境保护、交通、旅游、扶贫开发等专项规划相衔接，符合法律、法规和国家、自治区编制乡村规划的技术规范和标准。
应为事项正反记录核对
-/
def check_0506156c8070_14 : Rule :=
  ⟨"乡村规划的编制", .duty, "以国民经济和社会发展规划、乡村振兴规划、上一层次城乡规划为依据，与土地利用总体规划以及农业、林业、水利、电力、环境保护、交通、旅游、扶贫开发等专项规划相衔接，符合法律、法规和国家、自治区编制乡村规划的技术规范和标准"⟩
theorem rule_0506156c8070_14 (e : Evidence) :
    (review check_0506156c8070_14 e = present check_0506156c8070_14.mode ↔ eligible check_0506156c8070_14 e ∧
      e.confirms check_0506156c8070_14.conduct = .yes ∧ e.refutes check_0506156c8070_14.conduct = .no) ∧
    (review check_0506156c8070_14 e = absent check_0506156c8070_14.mode ↔ eligible check_0506156c8070_14 e ∧
      e.confirms check_0506156c8070_14.conduct = .no ∧ e.refutes check_0506156c8070_14.conduct = .yes) ∧
    (review check_0506156c8070_14 e = .conflict ↔ eligible check_0506156c8070_14 e ∧
      e.confirms check_0506156c8070_14.conduct = .yes ∧ e.refutes check_0506156c8070_14.conduct = .yes) :=
  outcomes check_0506156c8070_14 e
example : tests check_0506156c8070_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十二条（节选）　代表应当自收到承办单位办理代表建议、批评和意见答复之日起二十个工作日内，客观公正地对办理工作作出评价，并及时通过代表履职网络平台等方式完成评价工作。
应为事项正反记录核对
-/
def check_0dc394c97bb9_32 : Rule :=
  ⟨"代表", .duty, "自收到承办单位办理代表建议、批评和意见答复之日起二十个工作日内，客观公正地对办理工作作出评价，并及时通过代表履职网络平台等方式完成评价工作"⟩
theorem rule_0dc394c97bb9_32 (e : Evidence) :
    (review check_0dc394c97bb9_32 e = present check_0dc394c97bb9_32.mode ↔ eligible check_0dc394c97bb9_32 e ∧
      e.confirms check_0dc394c97bb9_32.conduct = .yes ∧ e.refutes check_0dc394c97bb9_32.conduct = .no) ∧
    (review check_0dc394c97bb9_32 e = absent check_0dc394c97bb9_32.mode ↔ eligible check_0dc394c97bb9_32 e ∧
      e.confirms check_0dc394c97bb9_32.conduct = .no ∧ e.refutes check_0dc394c97bb9_32.conduct = .yes) ∧
    (review check_0dc394c97bb9_32 e = .conflict ↔ eligible check_0dc394c97bb9_32 e ∧
      e.confirms check_0dc394c97bb9_32.conduct = .yes ∧ e.refutes check_0dc394c97bb9_32.conduct = .yes) :=
  outcomes check_0dc394c97bb9_32 e
example : tests check_0dc394c97bb9_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十四条（节选）　职工有权监督和要求罢免本企业的职工代表，监督办法和罢免程序由职工代表大会确定。
权利行使正反记录核对
-/
def check_b25e711425e5_24 : Rule :=
  ⟨"职工", .right, "监督和要求罢免本企业的职工代表，监督办法和罢免程序由职工代表大会确定"⟩
theorem rule_b25e711425e5_24 (e : Evidence) :
    (review check_b25e711425e5_24 e = present check_b25e711425e5_24.mode ↔ eligible check_b25e711425e5_24 e ∧
      e.confirms check_b25e711425e5_24.conduct = .yes ∧ e.refutes check_b25e711425e5_24.conduct = .no) ∧
    (review check_b25e711425e5_24 e = absent check_b25e711425e5_24.mode ↔ eligible check_b25e711425e5_24 e ∧
      e.confirms check_b25e711425e5_24.conduct = .no ∧ e.refutes check_b25e711425e5_24.conduct = .yes) ∧
    (review check_b25e711425e5_24 e = .conflict ↔ eligible check_b25e711425e5_24 e ∧
      e.confirms check_b25e711425e5_24.conduct = .yes ∧ e.refutes check_b25e711425e5_24.conduct = .yes) :=
  outcomes check_b25e711425e5_24 e
example : tests check_b25e711425e5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第四十六条（节选）　人民法院应当及时公开涉及土地权属争议案件的审理情况及有关数据。
应为事项正反记录核对
-/
def check_07de1756cc35_46 : Rule :=
  ⟨"人民法院", .duty, "及时公开涉及土地权属争议案件的审理情况及有关数据"⟩
theorem rule_07de1756cc35_46 (e : Evidence) :
    (review check_07de1756cc35_46 e = present check_07de1756cc35_46.mode ↔ eligible check_07de1756cc35_46 e ∧
      e.confirms check_07de1756cc35_46.conduct = .yes ∧ e.refutes check_07de1756cc35_46.conduct = .no) ∧
    (review check_07de1756cc35_46 e = absent check_07de1756cc35_46.mode ↔ eligible check_07de1756cc35_46 e ∧
      e.confirms check_07de1756cc35_46.conduct = .no ∧ e.refutes check_07de1756cc35_46.conduct = .yes) ∧
    (review check_07de1756cc35_46 e = .conflict ↔ eligible check_07de1756cc35_46 e ∧
      e.confirms check_07de1756cc35_46.conduct = .yes ∧ e.refutes check_07de1756cc35_46.conduct = .yes) :=
  outcomes check_07de1756cc35_46 e
example : tests check_07de1756cc35_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第十七条（节选）　各级农村能源技术推广机构的技术人员，应当具有中等以上相关专业学历，或者经县级以上农村能源主管部门的专业培训，并经考核达到相应的专业技术水平。
应为事项正反记录核对
-/
def check_81c1f7a66fad_17 : Rule :=
  ⟨"各级农村能源技术推广机构的技术人员，", .duty, "具有中等以上相关专业学历，或者经县级以上农村能源主管部门的专业培训，并经考核达到相应的专业技术水平"⟩
theorem rule_81c1f7a66fad_17 (e : Evidence) :
    (review check_81c1f7a66fad_17 e = present check_81c1f7a66fad_17.mode ↔ eligible check_81c1f7a66fad_17 e ∧
      e.confirms check_81c1f7a66fad_17.conduct = .yes ∧ e.refutes check_81c1f7a66fad_17.conduct = .no) ∧
    (review check_81c1f7a66fad_17 e = absent check_81c1f7a66fad_17.mode ↔ eligible check_81c1f7a66fad_17 e ∧
      e.confirms check_81c1f7a66fad_17.conduct = .no ∧ e.refutes check_81c1f7a66fad_17.conduct = .yes) ∧
    (review check_81c1f7a66fad_17 e = .conflict ↔ eligible check_81c1f7a66fad_17 e ∧
      e.confirms check_81c1f7a66fad_17.conduct = .yes ∧ e.refutes check_81c1f7a66fad_17.conduct = .yes) :=
  outcomes check_81c1f7a66fad_17 e
example : tests check_81c1f7a66fad_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第三十一条（节选）　司法鉴定机构应当在与委托人签订司法鉴定委托书生效之日起三十个工作日内完成委托事项的鉴定。
应为事项正反记录核对
-/
def check_31a6894971ec_31 : Rule :=
  ⟨"司法鉴定机构", .duty, "在与委托人签订司法鉴定委托书生效之日起三十个工作日内完成委托事项的鉴定"⟩
theorem rule_31a6894971ec_31 (e : Evidence) :
    (review check_31a6894971ec_31 e = present check_31a6894971ec_31.mode ↔ eligible check_31a6894971ec_31 e ∧
      e.confirms check_31a6894971ec_31.conduct = .yes ∧ e.refutes check_31a6894971ec_31.conduct = .no) ∧
    (review check_31a6894971ec_31 e = absent check_31a6894971ec_31.mode ↔ eligible check_31a6894971ec_31 e ∧
      e.confirms check_31a6894971ec_31.conduct = .no ∧ e.refutes check_31a6894971ec_31.conduct = .yes) ∧
    (review check_31a6894971ec_31 e = .conflict ↔ eligible check_31a6894971ec_31 e ∧
      e.confirms check_31a6894971ec_31.conduct = .yes ∧ e.refutes check_31a6894971ec_31.conduct = .yes) :=
  outcomes check_31a6894971ec_31 e
example : tests check_31a6894971ec_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十八条（节选）　农民集体所有土地依照本条第一款的规定被征收后，涉及改变土地用途的，应当在土地用途改变前依法办理土地转用审批手续。
应为事项正反记录核对
-/
def check_0cca74435909_38 : Rule :=
  ⟨"农民集体所有土地依照本条第一款的规定被征收后，涉及改变土地用途的，", .duty, "在土地用途改变前依法办理土地转用审批手续"⟩
theorem rule_0cca74435909_38 (e : Evidence) :
    (review check_0cca74435909_38 e = present check_0cca74435909_38.mode ↔ eligible check_0cca74435909_38 e ∧
      e.confirms check_0cca74435909_38.conduct = .yes ∧ e.refutes check_0cca74435909_38.conduct = .no) ∧
    (review check_0cca74435909_38 e = absent check_0cca74435909_38.mode ↔ eligible check_0cca74435909_38 e ∧
      e.confirms check_0cca74435909_38.conduct = .no ∧ e.refutes check_0cca74435909_38.conduct = .yes) ∧
    (review check_0cca74435909_38 e = .conflict ↔ eligible check_0cca74435909_38 e ∧
      e.confirms check_0cca74435909_38.conduct = .yes ∧ e.refutes check_0cca74435909_38.conduct = .yes) :=
  outcomes check_0cca74435909_38 e
example : tests check_0cca74435909_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十一条（节选）　对建设用地土壤污染风险管控和修复名录中暂不开发利用或者现阶段不具备修复条件的地块，所在地生态环境主管部门应当会同自然资源、住房城乡建设等主管部门组织划定管控区域，设立标识，发布公告，并由土壤污染责任人或者土地使用权人负责落实相关管控措施。
应为事项正反记录核对
-/
def check_47c7ed41ecfb_51 : Rule :=
  ⟨"对建设用地土壤污染风险管控和修复名录中暂不开发利用或者现阶段不具备修复条件的地块，所在地生态环境主管部门", .duty, "会同自然资源、住房城乡建设等主管部门组织划定管控区域，设立标识，发布公告，并由土壤污染责任人或者土地使用权人负责落实相关管控措施"⟩
theorem rule_47c7ed41ecfb_51 (e : Evidence) :
    (review check_47c7ed41ecfb_51 e = present check_47c7ed41ecfb_51.mode ↔ eligible check_47c7ed41ecfb_51 e ∧
      e.confirms check_47c7ed41ecfb_51.conduct = .yes ∧ e.refutes check_47c7ed41ecfb_51.conduct = .no) ∧
    (review check_47c7ed41ecfb_51 e = absent check_47c7ed41ecfb_51.mode ↔ eligible check_47c7ed41ecfb_51 e ∧
      e.confirms check_47c7ed41ecfb_51.conduct = .no ∧ e.refutes check_47c7ed41ecfb_51.conduct = .yes) ∧
    (review check_47c7ed41ecfb_51 e = .conflict ↔ eligible check_47c7ed41ecfb_51 e ∧
      e.confirms check_47c7ed41ecfb_51.conduct = .yes ∧ e.refutes check_47c7ed41ecfb_51.conduct = .yes) :=
  outcomes check_47c7ed41ecfb_51 e
example : tests check_47c7ed41ecfb_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第四十四条（节选）　自然人、法人和非法人组织可以依法开展数据交易活动。
可选事项正反记录核对
-/
def check_78b8edc354ce_44 : Rule :=
  ⟨"自然人、法人和非法人组织", .choice, "依法开展数据交易活动"⟩
theorem rule_78b8edc354ce_44 (e : Evidence) :
    (review check_78b8edc354ce_44 e = present check_78b8edc354ce_44.mode ↔ eligible check_78b8edc354ce_44 e ∧
      e.confirms check_78b8edc354ce_44.conduct = .yes ∧ e.refutes check_78b8edc354ce_44.conduct = .no) ∧
    (review check_78b8edc354ce_44 e = absent check_78b8edc354ce_44.mode ↔ eligible check_78b8edc354ce_44 e ∧
      e.confirms check_78b8edc354ce_44.conduct = .no ∧ e.refutes check_78b8edc354ce_44.conduct = .yes) ∧
    (review check_78b8edc354ce_44 e = .conflict ↔ eligible check_78b8edc354ce_44 e ∧
      e.confirms check_78b8edc354ce_44.conduct = .yes ∧ e.refutes check_78b8edc354ce_44.conduct = .yes) :=
  outcomes check_78b8edc354ce_44 e
example : tests check_78b8edc354ce_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第四条（节选）　工程建设项目应当经过工程勘察设计。
应为事项正反记录核对
-/
def check_992dd5d68951_4 : Rule :=
  ⟨"工程建设项目", .duty, "经过工程勘察设计"⟩
theorem rule_992dd5d68951_4 (e : Evidence) :
    (review check_992dd5d68951_4 e = present check_992dd5d68951_4.mode ↔ eligible check_992dd5d68951_4 e ∧
      e.confirms check_992dd5d68951_4.conduct = .yes ∧ e.refutes check_992dd5d68951_4.conduct = .no) ∧
    (review check_992dd5d68951_4 e = absent check_992dd5d68951_4.mode ↔ eligible check_992dd5d68951_4 e ∧
      e.confirms check_992dd5d68951_4.conduct = .no ∧ e.refutes check_992dd5d68951_4.conduct = .yes) ∧
    (review check_992dd5d68951_4 e = .conflict ↔ eligible check_992dd5d68951_4 e ∧
      e.confirms check_992dd5d68951_4.conduct = .yes ∧ e.refutes check_992dd5d68951_4.conduct = .yes) :=
  outcomes check_992dd5d68951_4 e
example : tests check_992dd5d68951_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十六条（节选）　经认定登记的技术合同，有关部门应当按国家和自治区的有关规定，在信贷、税收和奖励等方面给予优惠。
应为事项正反记录核对
-/
def check_c787f8783220_26 : Rule :=
  ⟨"经认定登记的技术合同，有关部门", .duty, "按国家和自治区的有关规定，在信贷、税收和奖励等方面给予优惠"⟩
theorem rule_c787f8783220_26 (e : Evidence) :
    (review check_c787f8783220_26 e = present check_c787f8783220_26.mode ↔ eligible check_c787f8783220_26 e ∧
      e.confirms check_c787f8783220_26.conduct = .yes ∧ e.refutes check_c787f8783220_26.conduct = .no) ∧
    (review check_c787f8783220_26 e = absent check_c787f8783220_26.mode ↔ eligible check_c787f8783220_26 e ∧
      e.confirms check_c787f8783220_26.conduct = .no ∧ e.refutes check_c787f8783220_26.conduct = .yes) ∧
    (review check_c787f8783220_26 e = .conflict ↔ eligible check_c787f8783220_26 e ∧
      e.confirms check_c787f8783220_26.conduct = .yes ∧ e.refutes check_c787f8783220_26.conduct = .yes) :=
  outcomes check_c787f8783220_26 e
example : tests check_c787f8783220_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水能资源开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267f82ab8
原文节选
第十三条（节选）　本条例施行前已建成或者在建的水能资源开发利用项目，其项目业主应当自本条例施行之日起到有管理权限的人民政府水行政主管部门办理水能资源开发利用项目的备案手续。
应为事项正反记录核对
-/
def check_dcc5af0d7460_13 : Rule :=
  ⟨"本条例施行前已建成或者在建的水能资源开发利用项目，其项目业主", .duty, "自本条例施行之日起到有管理权限的人民政府水行政主管部门办理水能资源开发利用项目的备案手续"⟩
theorem rule_dcc5af0d7460_13 (e : Evidence) :
    (review check_dcc5af0d7460_13 e = present check_dcc5af0d7460_13.mode ↔ eligible check_dcc5af0d7460_13 e ∧
      e.confirms check_dcc5af0d7460_13.conduct = .yes ∧ e.refutes check_dcc5af0d7460_13.conduct = .no) ∧
    (review check_dcc5af0d7460_13 e = absent check_dcc5af0d7460_13.mode ↔ eligible check_dcc5af0d7460_13 e ∧
      e.confirms check_dcc5af0d7460_13.conduct = .no ∧ e.refutes check_dcc5af0d7460_13.conduct = .yes) ∧
    (review check_dcc5af0d7460_13 e = .conflict ↔ eligible check_dcc5af0d7460_13 e ∧
      e.confirms check_dcc5af0d7460_13.conduct = .yes ∧ e.refutes check_dcc5af0d7460_13.conduct = .yes) :=
  outcomes check_dcc5af0d7460_13 e
example : tests check_dcc5af0d7460_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f370a7aa865ab
原文节选
第九条（节选）　从事国内船舶代理、水路旅客运输代理、水路货物运输代理业务的经营者，应当自企业设立登记之日起十五个工作日内向所在地设区的市人民政府负责水路运输管理的部门备案。
应为事项正反记录核对
-/
def check_df6a4cf76645_9 : Rule :=
  ⟨"从事国内船舶代理、水路旅客运输代理、水路货物运输代理业务的经营者，", .duty, "自企业设立登记之日起十五个工作日内向所在地设区的市人民政府负责水路运输管理的部门备案"⟩
theorem rule_df6a4cf76645_9 (e : Evidence) :
    (review check_df6a4cf76645_9 e = present check_df6a4cf76645_9.mode ↔ eligible check_df6a4cf76645_9 e ∧
      e.confirms check_df6a4cf76645_9.conduct = .yes ∧ e.refutes check_df6a4cf76645_9.conduct = .no) ∧
    (review check_df6a4cf76645_9 e = absent check_df6a4cf76645_9.mode ↔ eligible check_df6a4cf76645_9 e ∧
      e.confirms check_df6a4cf76645_9.conduct = .no ∧ e.refutes check_df6a4cf76645_9.conduct = .yes) ∧
    (review check_df6a4cf76645_9 e = .conflict ↔ eligible check_df6a4cf76645_9 e ∧
      e.confirms check_df6a4cf76645_9.conduct = .yes ∧ e.refutes check_df6a4cf76645_9.conduct = .yes) :=
  outcomes check_df6a4cf76645_9 e
example : tests check_df6a4cf76645_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十六条（节选）　外省、自治区、直辖市的船舶、设施、民用航空器在本自治区搜寻救助责任区海域或者内河水域失事遇险，自治区海上搜寻救助机构在组织搜寻救助工作的同时，应当及时通报其所属省、自治区、直辖市有关部门。
应为事项正反记录核对
-/
def check_2042e8c3318b_16 : Rule :=
  ⟨"外省、自治区、直辖市的船舶、设施、民用航空器在本自治区搜寻救助责任区海域或者内河水域失事遇险，自治区海上搜寻救助机构在组织搜寻救助工作的同时，", .duty, "及时通报其所属省、自治区、直辖市有关部门"⟩
theorem rule_2042e8c3318b_16 (e : Evidence) :
    (review check_2042e8c3318b_16 e = present check_2042e8c3318b_16.mode ↔ eligible check_2042e8c3318b_16 e ∧
      e.confirms check_2042e8c3318b_16.conduct = .yes ∧ e.refutes check_2042e8c3318b_16.conduct = .no) ∧
    (review check_2042e8c3318b_16 e = absent check_2042e8c3318b_16.mode ↔ eligible check_2042e8c3318b_16 e ∧
      e.confirms check_2042e8c3318b_16.conduct = .no ∧ e.refutes check_2042e8c3318b_16.conduct = .yes) ∧
    (review check_2042e8c3318b_16 e = .conflict ↔ eligible check_2042e8c3318b_16 e ∧
      e.confirms check_2042e8c3318b_16.conduct = .yes ∧ e.refutes check_2042e8c3318b_16.conduct = .yes) :=
  outcomes check_2042e8c3318b_16 e
example : tests check_2042e8c3318b_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十条（节选）　街道办事处或者乡镇人民政府应当自收到书面报告或者书面申请之日起三十日内组建换届选举筹备组。
应为事项正反记录核对
-/
def check_d2c63f5fc350_40 : Rule :=
  ⟨"街道办事处或者乡镇人民政府", .duty, "自收到书面报告或者书面申请之日起三十日内组建换届选举筹备组"⟩
theorem rule_d2c63f5fc350_40 (e : Evidence) :
    (review check_d2c63f5fc350_40 e = present check_d2c63f5fc350_40.mode ↔ eligible check_d2c63f5fc350_40 e ∧
      e.confirms check_d2c63f5fc350_40.conduct = .yes ∧ e.refutes check_d2c63f5fc350_40.conduct = .no) ∧
    (review check_d2c63f5fc350_40 e = absent check_d2c63f5fc350_40.mode ↔ eligible check_d2c63f5fc350_40 e ∧
      e.confirms check_d2c63f5fc350_40.conduct = .no ∧ e.refutes check_d2c63f5fc350_40.conduct = .yes) ∧
    (review check_d2c63f5fc350_40 e = .conflict ↔ eligible check_d2c63f5fc350_40 e ∧
      e.confirms check_d2c63f5fc350_40.conduct = .yes ∧ e.refutes check_d2c63f5fc350_40.conduct = .yes) :=
  outcomes check_d2c63f5fc350_40 e
example : tests check_d2c63f5fc350_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五十五条（节选）　对不可抗力影响导致的失信行为以及非主观故意、轻微偶发失信行为应当宽容审慎进行认定、记录和惩戒。
应为事项正反记录核对
-/
def check_c7b050c547da_55 : Rule :=
  ⟨"对不可抗力影响导致的失信行为以及非主观故意、轻微偶发失信行为", .duty, "宽容审慎进行认定、记录和惩戒"⟩
theorem rule_c7b050c547da_55 (e : Evidence) :
    (review check_c7b050c547da_55 e = present check_c7b050c547da_55.mode ↔ eligible check_c7b050c547da_55 e ∧
      e.confirms check_c7b050c547da_55.conduct = .yes ∧ e.refutes check_c7b050c547da_55.conduct = .no) ∧
    (review check_c7b050c547da_55 e = absent check_c7b050c547da_55.mode ↔ eligible check_c7b050c547da_55 e ∧
      e.confirms check_c7b050c547da_55.conduct = .no ∧ e.refutes check_c7b050c547da_55.conduct = .yes) ∧
    (review check_c7b050c547da_55 e = .conflict ↔ eligible check_c7b050c547da_55 e ∧
      e.confirms check_c7b050c547da_55.conduct = .yes ∧ e.refutes check_c7b050c547da_55.conduct = .yes) :=
  outcomes check_c7b050c547da_55 e
example : tests check_c7b050c547da_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十二条（节选）　国家法定计量检定机构以外的其他计量检定机构和技术机构，应当在县级以上质量技术监督行政部门授权的范围内执行强制检定和其他检定、测试任务。
应为事项正反记录核对
-/
def check_0e9ac936dafa_12 : Rule :=
  ⟨"国家法定计量检定机构以外的其他计量检定机构和技术机构，", .duty, "在县级以上质量技术监督行政部门授权的范围内执行强制检定和其他检定、测试任务"⟩
theorem rule_0e9ac936dafa_12 (e : Evidence) :
    (review check_0e9ac936dafa_12 e = present check_0e9ac936dafa_12.mode ↔ eligible check_0e9ac936dafa_12 e ∧
      e.confirms check_0e9ac936dafa_12.conduct = .yes ∧ e.refutes check_0e9ac936dafa_12.conduct = .no) ∧
    (review check_0e9ac936dafa_12 e = absent check_0e9ac936dafa_12.mode ↔ eligible check_0e9ac936dafa_12 e ∧
      e.confirms check_0e9ac936dafa_12.conduct = .no ∧ e.refutes check_0e9ac936dafa_12.conduct = .yes) ∧
    (review check_0e9ac936dafa_12 e = .conflict ↔ eligible check_0e9ac936dafa_12 e ∧
      e.confirms check_0e9ac936dafa_12.conduct = .yes ∧ e.refutes check_0e9ac936dafa_12.conduct = .yes) :=
  outcomes check_0e9ac936dafa_12 e
example : tests check_0e9ac936dafa_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十五条（节选）　对自治区财政资金支持的科技项目，自治区有关行政管理部门应当与高新区内承担项目的单位就项目形成的科技成果约定知识产权目标，在项目验收时对知识产权目标完成情况进行考核评价。
应为事项正反记录核对
-/
def check_11b5f0992d8d_15 : Rule :=
  ⟨"对自治区财政资金支持的科技项目，自治区有关行政管理部门", .duty, "与高新区内承担项目的单位就项目形成的科技成果约定知识产权目标，在项目验收时对知识产权目标完成情况进行考核评价"⟩
theorem rule_11b5f0992d8d_15 (e : Evidence) :
    (review check_11b5f0992d8d_15 e = present check_11b5f0992d8d_15.mode ↔ eligible check_11b5f0992d8d_15 e ∧
      e.confirms check_11b5f0992d8d_15.conduct = .yes ∧ e.refutes check_11b5f0992d8d_15.conduct = .no) ∧
    (review check_11b5f0992d8d_15 e = absent check_11b5f0992d8d_15.mode ↔ eligible check_11b5f0992d8d_15 e ∧
      e.confirms check_11b5f0992d8d_15.conduct = .no ∧ e.refutes check_11b5f0992d8d_15.conduct = .yes) ∧
    (review check_11b5f0992d8d_15 e = .conflict ↔ eligible check_11b5f0992d8d_15 e ∧
      e.confirms check_11b5f0992d8d_15.conduct = .yes ∧ e.refutes check_11b5f0992d8d_15.conduct = .yes) :=
  outcomes check_11b5f0992d8d_15 e
example : tests check_11b5f0992d8d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
