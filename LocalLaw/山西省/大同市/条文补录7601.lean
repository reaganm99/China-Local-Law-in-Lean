import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第二十三条（节选）　企业方和职工方就集体合同履行情况发生争议，企业工会或者企业所在地的市、县（区）工会应当帮助职工方向劳动争议仲裁机构申请仲裁或向人民法院起诉。
正向行为及其限定核对
-/
def check_2c095083ca06_23 : Rule :=
  ⟨"企业方和职工方就集体合同履行情况发生争议，企业工会或者企业所在地的市、县（区）工会", .duty, none, "帮助", "职工方向劳动争议仲裁机构申请仲裁或向人民法院起诉"⟩
theorem rule_2c095083ca06_23 (e : Evidence) :
    review check_2c095083ca06_23 e = .fulfilled ∨ review check_2c095083ca06_23 e = .exercised ∨
      review check_2c095083ca06_23 e = .prohibited ↔ occurred check_2c095083ca06_23 e :=
  event_iff check_2c095083ca06_23 e
example : tests check_2c095083ca06_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第三条（节选）　本市行政区域内的国有、集体企业和国有控股企业、集体控股企业以及所属基层单位应当实行企务公开。
正向行为及其限定核对
-/
def check_feb4429d0b5c_3 : Rule :=
  ⟨"本市行政区域内的国有、集体企业和国有控股企业、集体控股企业以及所属基层单位", .duty, none, "实行", "企务公开"⟩
theorem rule_feb4429d0b5c_3 (e : Evidence) :
    review check_feb4429d0b5c_3 e = .fulfilled ∨ review check_feb4429d0b5c_3 e = .exercised ∨
      review check_feb4429d0b5c_3 e = .prohibited ↔ occurred check_feb4429d0b5c_3 e :=
  event_iff check_feb4429d0b5c_3 e
example : tests check_feb4429d0b5c_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第八条（节选）　以划拨方式取得土地使用权的博物馆，不得改变土地用途等使用条件，
禁止行为与对象同案核对
-/
def check_40e50f5f2d1b_8 : Rule :=
  ⟨"以划拨方式取得土地使用权的博物馆，", .ban, none, "改变", "土地用途等使用条件"⟩
theorem rule_40e50f5f2d1b_8 (e : Evidence) :
    review check_40e50f5f2d1b_8 e = .fulfilled ∨ review check_40e50f5f2d1b_8 e = .exercised ∨
      review check_40e50f5f2d1b_8 e = .prohibited ↔ occurred check_40e50f5f2d1b_8 e :=
  event_iff check_40e50f5f2d1b_8 e
example : tests check_40e50f5f2d1b_8 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第四条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_96651660d287_4 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_96651660d287_4 (e : Evidence) :
    review check_96651660d287_4 e = .fulfilled ∨ review check_96651660d287_4 e = .exercised ∨
      review check_96651660d287_4 e = .prohibited ↔ occurred check_96651660d287_4 e :=
  event_iff check_96651660d287_4 e
example : tests check_96651660d287_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第二十六条（节选）　供热单位工作人员入户抄表、收费、测温和对用户室内供热设施进行检查时，应当出示工作证件，
正向行为及其限定核对
-/
def check_972a537b5bc5_26 : Rule :=
  ⟨"供热单位工作人员入户抄表、收费、测温和对用户室内供热设施进行检查时，", .duty, none, "出示", "工作证件"⟩
theorem rule_972a537b5bc5_26 (e : Evidence) :
    review check_972a537b5bc5_26 e = .fulfilled ∨ review check_972a537b5bc5_26 e = .exercised ∨
      review check_972a537b5bc5_26 e = .prohibited ↔ occurred check_972a537b5bc5_26 e :=
  event_iff check_972a537b5bc5_26 e
example : tests check_972a537b5bc5_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第二十六条（节选）　基本建设用水，建设单位应当安装计量水表和阀门，
正向行为及其限定核对
-/
def check_f0669015943f_26 : Rule :=
  ⟨"基本建设用水，建设单位", .duty, none, "安装", "计量水表和阀门"⟩
theorem rule_f0669015943f_26 (e : Evidence) :
    review check_f0669015943f_26 e = .fulfilled ∨ review check_f0669015943f_26 e = .exercised ∨
      review check_f0669015943f_26 e = .prohibited ↔ occurred check_f0669015943f_26 e :=
  event_iff check_f0669015943f_26 e
example : tests check_f0669015943f_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第二十七条（节选）　单位用水应当安装计量水表，
正向行为及其限定核对
-/
def check_f0669015943f_27 : Rule :=
  ⟨"单位用水", .duty, none, "安装", "计量水表"⟩
theorem rule_f0669015943f_27 (e : Evidence) :
    review check_f0669015943f_27 e = .fulfilled ∨ review check_f0669015943f_27 e = .exercised ∨
      review check_f0669015943f_27 e = .prohibited ↔ occurred check_f0669015943f_27 e :=
  event_iff check_f0669015943f_27 e
example : tests check_f0669015943f_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第十六条（节选）　开采矿藏或者建设地下工程，导致地下水水位下降、水源枯竭或者地面塌陷，采矿单位或者建设单位应当采取补救措施；
正向行为及其限定核对
-/
def check_347b81e41c5a_16 : Rule :=
  ⟨"开采矿藏或者建设地下工程，导致地下水水位下降、水源枯竭或者地面塌陷，采矿单位或者建设单位", .duty, none, "采取", "补救措施"⟩
theorem rule_347b81e41c5a_16 (e : Evidence) :
    review check_347b81e41c5a_16 e = .fulfilled ∨ review check_347b81e41c5a_16 e = .exercised ∨
      review check_347b81e41c5a_16 e = .prohibited ↔ occurred check_347b81e41c5a_16 e :=
  event_iff check_347b81e41c5a_16 e
example : tests check_347b81e41c5a_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第四条（节选）　学校环境的建设和治理，应当纳入本市国民经济和社会发展计划。
正向行为及其限定核对
-/
def check_ad8cd816021b_4 : Rule :=
  ⟨"学校环境的建设和治理，", .duty, none, "纳入", "本市国民经济和社会发展计划"⟩
theorem rule_ad8cd816021b_4 (e : Evidence) :
    review check_ad8cd816021b_4 e = .fulfilled ∨ review check_ad8cd816021b_4 e = .exercised ∨
      review check_ad8cd816021b_4 e = .prohibited ↔ occurred check_ad8cd816021b_4 e :=
  event_iff check_ad8cd816021b_4 e
example : tests check_ad8cd816021b_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第八条（节选）　承担市政设施建设工程规划、勘察、设计、施工和监理的单位，应当具备相应的资质，
正向行为及其限定核对
-/
def check_945a181b61ed_8 : Rule :=
  ⟨"承担市政设施建设工程规划、勘察、设计、施工和监理的单位，", .duty, none, "具备", "相应的资质"⟩
theorem rule_945a181b61ed_8 (e : Evidence) :
    review check_945a181b61ed_8 e = .fulfilled ∨ review check_945a181b61ed_8 e = .exercised ∨
      review check_945a181b61ed_8 e = .prohibited ↔ occurred check_945a181b61ed_8 e :=
  event_iff check_945a181b61ed_8 e
example : tests check_945a181b61ed_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第三十六条（节选）　建设城市公共停车场应当符合政府相关建设标准和停车场设计要求，
正向行为及其限定核对
-/
def check_945a181b61ed_36 : Rule :=
  ⟨"建设城市公共停车场", .duty, none, "符合", "政府相关建设标准和停车场设计要求"⟩
theorem rule_945a181b61ed_36 (e : Evidence) :
    review check_945a181b61ed_36 e = .fulfilled ∨ review check_945a181b61ed_36 e = .exercised ∨
      review check_945a181b61ed_36 e = .prohibited ↔ occurred check_945a181b61ed_36 e :=
  event_iff check_945a181b61ed_36 e
example : tests check_945a181b61ed_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十七条（节选）　在建筑施工现场发生的伤亡事故，应按规定上报，不得隐瞒不报、谎报或者拖延不报，
禁止行为与对象同案核对
-/
def check_163982b22200_27 : Rule :=
  ⟨"在建筑施工现场发生的伤亡事故，应按规定上报，", .ban, none, "隐瞒", "不报、谎报或者拖延不报"⟩
theorem rule_163982b22200_27 (e : Evidence) :
    review check_163982b22200_27 e = .fulfilled ∨ review check_163982b22200_27 e = .exercised ∨
      review check_163982b22200_27 e = .prohibited ↔ occurred check_163982b22200_27 e :=
  event_iff check_163982b22200_27 e
example : tests check_163982b22200_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第十一条（节选）　对具备可再生能源应用条件的新建（改建、扩建）建筑或者既有建筑节能改造，应当采用可再生能源。
正向行为及其限定核对
-/
def check_f8c9cf8043e2_11 : Rule :=
  ⟨"对具备可再生能源应用条件的新建（改建、扩建）建筑或者既有建筑节能改造，", .duty, none, "采用", "可再生能源"⟩
theorem rule_f8c9cf8043e2_11 (e : Evidence) :
    review check_f8c9cf8043e2_11 e = .fulfilled ∨ review check_f8c9cf8043e2_11 e = .exercised ∨
      review check_f8c9cf8043e2_11 e = .prohibited ↔ occurred check_f8c9cf8043e2_11 e :=
  event_iff check_f8c9cf8043e2_11 e
example : tests check_f8c9cf8043e2_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第二十条（节选）　对国家应当实行见证取样和送检的材料、部品，
正向行为及其限定核对
-/
def check_f8c9cf8043e2_20 : Rule :=
  ⟨"对国家", .duty, none, "实行", "见证取样和送检的材料、部品"⟩
theorem rule_f8c9cf8043e2_20 (e : Evidence) :
    review check_f8c9cf8043e2_20 e = .fulfilled ∨ review check_f8c9cf8043e2_20 e = .exercised ∨
      review check_f8c9cf8043e2_20 e = .prohibited ↔ occurred check_f8c9cf8043e2_20 e :=
  event_iff check_f8c9cf8043e2_20 e
example : tests check_f8c9cf8043e2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第二十七条（节选）　对公共建筑进行节能改造，应当安装室内温度调控装置、用电分项计量装置；
正向行为及其限定核对
-/
def check_f8c9cf8043e2_27 : Rule :=
  ⟨"对公共建筑进行节能改造，", .duty, none, "安装", "室内温度调控装置、用电分项计量装置"⟩
theorem rule_f8c9cf8043e2_27 (e : Evidence) :
    review check_f8c9cf8043e2_27 e = .fulfilled ∨ review check_f8c9cf8043e2_27 e = .exercised ∨
      review check_f8c9cf8043e2_27 e = .prohibited ↔ occurred check_f8c9cf8043e2_27 e :=
  event_iff check_f8c9cf8043e2_27 e
example : tests check_f8c9cf8043e2_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十三条（节选）　户外广告设置应当保持整洁、完好、美观，
正向行为及其限定核对
-/
def check_bb825c5980f3_13 : Rule :=
  ⟨"户外广告设置", .duty, none, "保持", "整洁、完好、美观"⟩
theorem rule_bb825c5980f3_13 (e : Evidence) :
    review check_bb825c5980f3_13 e = .fulfilled ∨ review check_bb825c5980f3_13 e = .exercised ∨
      review check_bb825c5980f3_13 e = .prohibited ↔ occurred check_bb825c5980f3_13 e :=
  event_iff check_bb825c5980f3_13 e
example : tests check_bb825c5980f3_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第十六条（节选）　散装水泥和预拌混凝土的运输应当使用专用车辆。
正向行为及其限定核对
-/
def check_7eb7bb3d4109_16 : Rule :=
  ⟨"散装水泥和预拌混凝土的运输", .duty, none, "使用", "专用车辆"⟩
theorem rule_7eb7bb3d4109_16 (e : Evidence) :
    review check_7eb7bb3d4109_16 e = .fulfilled ∨ review check_7eb7bb3d4109_16 e = .exercised ∨
      review check_7eb7bb3d4109_16 e = .prohibited ↔ occurred check_7eb7bb3d4109_16 e :=
  event_iff check_7eb7bb3d4109_16 e
example : tests check_7eb7bb3d4109_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第八条（节选）　编制智慧城市发展规划，应当体现创新、协调、绿色、开放、共享的发展理念，
正向行为及其限定核对
-/
def check_e5835f755be7_8 : Rule :=
  ⟨"编制智慧城市发展规划，", .duty, none, "体现", "创新、协调、绿色、开放、共享的发展理念"⟩
theorem rule_e5835f755be7_8 (e : Evidence) :
    review check_e5835f755be7_8 e = .fulfilled ∨ review check_e5835f755be7_8 e = .exercised ∨
      review check_e5835f755be7_8 e = .prohibited ↔ occurred check_e5835f755be7_8 e :=
  event_iff check_e5835f755be7_8 e
example : tests check_e5835f755be7_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第二条（节选）　本市行政区域内的村民委员会，应当实行村务公开。
正向行为及其限定核对
-/
def check_6b9f14cb7402_2 : Rule :=
  ⟨"本市行政区域内的村民委员会，", .duty, none, "实行", "村务公开"⟩
theorem rule_6b9f14cb7402_2 (e : Evidence) :
    review check_6b9f14cb7402_2 e = .fulfilled ∨ review check_6b9f14cb7402_2 e = .exercised ∨
      review check_6b9f14cb7402_2 e = .prohibited ↔ occurred check_6b9f14cb7402_2 e :=
  event_iff check_6b9f14cb7402_2 e
example : tests check_6b9f14cb7402_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十一条（节选）　化工企业、涉重金属企业应当建设独立的废水输送管道，
正向行为及其限定核对
-/
def check_e3b261dde8e6_21 : Rule :=
  ⟨"化工企业、涉重金属企业", .duty, none, "建设", "独立的废水输送管道"⟩
theorem rule_e3b261dde8e6_21 (e : Evidence) :
    review check_e3b261dde8e6_21 e = .fulfilled ∨ review check_e3b261dde8e6_21 e = .exercised ∨
      review check_e3b261dde8e6_21 e = .prohibited ↔ occurred check_e3b261dde8e6_21 e :=
  event_iff check_e3b261dde8e6_21 e
example : tests check_e3b261dde8e6_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第二十六条（节选）　生活垃圾、人畜粪便、餐厨废弃物的收集、运输、处置工具和设施应当采取防扬散、防流失、防渗漏或者其他符合水污染防治要求的措施。
正向行为及其限定核对
-/
def check_e3b261dde8e6_26 : Rule :=
  ⟨"生活垃圾、人畜粪便、餐厨废弃物的收集、运输、处置工具和设施", .duty, none, "采取", "防扬散、防流失、防渗漏或者其他符合水污染防治要求的措施"⟩
theorem rule_e3b261dde8e6_26 (e : Evidence) :
    review check_e3b261dde8e6_26 e = .fulfilled ∨ review check_e3b261dde8e6_26 e = .exercised ∨
      review check_e3b261dde8e6_26 e = .prohibited ↔ occurred check_e3b261dde8e6_26 e :=
  event_iff check_e3b261dde8e6_26 e
example : tests check_e3b261dde8e6_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第八条（节选）　河道整治和建设，应当服从流域综合规划，
正向行为及其限定核对
-/
def check_3d83fec97de0_8 : Rule :=
  ⟨"河道整治和建设，", .duty, none, "服从", "流域综合规划"⟩
theorem rule_3d83fec97de0_8 (e : Evidence) :
    review check_3d83fec97de0_8 e = .fulfilled ∨ review check_3d83fec97de0_8 e = .exercised ∨
      review check_3d83fec97de0_8 e = .prohibited ↔ occurred check_3d83fec97de0_8 e :=
  event_iff check_3d83fec97de0_8 e
example : tests check_3d83fec97de0_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第四条（节选）　开发利用煤炭资源，应当保护生态环境，
正向行为及其限定核对
-/
def check_a58592d3c24a_4 : Rule :=
  ⟨"开发利用煤炭资源，", .duty, none, "保护", "生态环境"⟩
theorem rule_a58592d3c24a_4 (e : Evidence) :
    review check_a58592d3c24a_4 e = .fulfilled ∨ review check_a58592d3c24a_4 e = .exercised ∨
      review check_a58592d3c24a_4 e = .prohibited ↔ occurred check_a58592d3c24a_4 e :=
  event_iff check_a58592d3c24a_4 e
example : tests check_a58592d3c24a_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第十三条（节选）　对具有重要价值的原料煤以及含镓、锗元素伴生煤等特殊煤种或者稀缺煤种，应当依法实行保护性开采。
正向行为及其限定核对
-/
def check_a58592d3c24a_13 : Rule :=
  ⟨"对具有重要价值的原料煤以及含镓、锗元素伴生煤等特殊煤种或者稀缺煤种，", .duty, (some "依法"), "实行", "保护性开采"⟩
theorem rule_a58592d3c24a_13 (e : Evidence) :
    review check_a58592d3c24a_13 e = .fulfilled ∨ review check_a58592d3c24a_13 e = .exercised ∨
      review check_a58592d3c24a_13 e = .prohibited ↔ occurred check_a58592d3c24a_13 e :=
  event_iff check_a58592d3c24a_13 e
example : tests check_a58592d3c24a_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《大同市煤炭资源保护办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c66b5d40735
原文节选
第三十条（节选）　受规划和自然资源主管部门和煤炭矿山企业委托进行地质勘测的组织，应当具备国家规定的资质，
正向行为及其限定核对
-/
def check_a58592d3c24a_30 : Rule :=
  ⟨"受规划和自然资源主管部门和煤炭矿山企业委托进行地质勘测的组织，", .duty, none, "具备", "国家规定的资质"⟩
theorem rule_a58592d3c24a_30 (e : Evidence) :
    review check_a58592d3c24a_30 e = .fulfilled ∨ review check_a58592d3c24a_30 e = .exercised ∨
      review check_a58592d3c24a_30 e = .prohibited ↔ occurred check_a58592d3c24a_30 e :=
  event_iff check_a58592d3c24a_30 e
example : tests check_a58592d3c24a_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《大同市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744ca81c4f0a77
原文节选
第十八条（节选）　改建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行环境影响评价。
正向行为及其限定核对
-/
def check_c27d2bfe9133_18 : Rule :=
  ⟨"改建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_c27d2bfe9133_18 (e : Evidence) :
    review check_c27d2bfe9133_18 e = .fulfilled ∨ review check_c27d2bfe9133_18 e = .exercised ∨
      review check_c27d2bfe9133_18 e = .prohibited ↔ occurred check_c27d2bfe9133_18 e :=
  event_iff check_c27d2bfe9133_18 e
example : tests check_c27d2bfe9133_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第九条（节选）　恒山风景名胜区保护范围的建筑物、构筑物及其他设施，其布局、高度、体量、造型和色彩等应当体现恒山风景特色，
正向行为及其限定核对
-/
def check_3c85cd6c83a1_9 : Rule :=
  ⟨"恒山风景名胜区保护范围的建筑物、构筑物及其他设施，其布局、高度、体量、造型和色彩等", .duty, none, "体现", "恒山风景特色"⟩
theorem rule_3c85cd6c83a1_9 (e : Evidence) :
    review check_3c85cd6c83a1_9 e = .fulfilled ∨ review check_3c85cd6c83a1_9 e = .exercised ∨
      review check_3c85cd6c83a1_9 e = .prohibited ↔ occurred check_3c85cd6c83a1_9 e :=
  event_iff check_3c85cd6c83a1_9 e
example : tests check_3c85cd6c83a1_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
