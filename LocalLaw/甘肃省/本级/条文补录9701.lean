import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第八条（节选）　公需科目包括专业技术人员应当普遍掌握的法律法规、理论政策、职业道德、技术信息等基本知识。
应为事项正反记录核对
-/
def check_01d800fe30f9_8 : Rule :=
  ⟨"公需科目包括专业技术人员", .duty, "普遍掌握的法律法规、理论政策、职业道德、技术信息等基本知识"⟩
theorem rule_01d800fe30f9_8 (e : Evidence) :
    (review check_01d800fe30f9_8 e = present check_01d800fe30f9_8.mode ↔ eligible check_01d800fe30f9_8 e ∧
      e.confirms check_01d800fe30f9_8.conduct = .yes ∧ e.refutes check_01d800fe30f9_8.conduct = .no) ∧
    (review check_01d800fe30f9_8 e = absent check_01d800fe30f9_8.mode ↔ eligible check_01d800fe30f9_8 e ∧
      e.confirms check_01d800fe30f9_8.conduct = .no ∧ e.refutes check_01d800fe30f9_8.conduct = .yes) ∧
    (review check_01d800fe30f9_8 e = .conflict ↔ eligible check_01d800fe30f9_8 e ∧
      e.confirms check_01d800fe30f9_8.conduct = .yes ∧ e.refutes check_01d800fe30f9_8.conduct = .yes) :=
  outcomes check_01d800fe30f9_8 e
example : tests check_01d800fe30f9_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第六条（节选）　新的一届省人民政府领导人员依法选举产生后，应当在两个月内提请省人大常委会决定任命省人民政府秘书长和省人民政府组成部门的厅长、主任。
应为事项正反记录核对
-/
def check_ca15c11ff6fa_6 : Rule :=
  ⟨"新的一届省人民政府领导人员依法选举产生后，", .duty, "在两个月内提请省人大常委会决定任命省人民政府秘书长和省人民政府组成部门的厅长、主任"⟩
theorem rule_ca15c11ff6fa_6 (e : Evidence) :
    (review check_ca15c11ff6fa_6 e = present check_ca15c11ff6fa_6.mode ↔ eligible check_ca15c11ff6fa_6 e ∧
      e.confirms check_ca15c11ff6fa_6.conduct = .yes ∧ e.refutes check_ca15c11ff6fa_6.conduct = .no) ∧
    (review check_ca15c11ff6fa_6 e = absent check_ca15c11ff6fa_6.mode ↔ eligible check_ca15c11ff6fa_6 e ∧
      e.confirms check_ca15c11ff6fa_6.conduct = .no ∧ e.refutes check_ca15c11ff6fa_6.conduct = .yes) ∧
    (review check_ca15c11ff6fa_6 e = .conflict ↔ eligible check_ca15c11ff6fa_6 e ∧
      e.confirms check_ca15c11ff6fa_6.conduct = .yes ∧ e.refutes check_ca15c11ff6fa_6.conduct = .yes) :=
  outcomes check_ca15c11ff6fa_6 e
example : tests check_ca15c11ff6fa_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第九条（节选）　报名参加听证陈述的人员应当表明对听证问题所持的观点。
应为事项正反记录核对
-/
def check_a407cbedce81_9 : Rule :=
  ⟨"报名参加听证陈述的人员", .duty, "表明对听证问题所持的观点"⟩
theorem rule_a407cbedce81_9 (e : Evidence) :
    (review check_a407cbedce81_9 e = present check_a407cbedce81_9.mode ↔ eligible check_a407cbedce81_9 e ∧
      e.confirms check_a407cbedce81_9.conduct = .yes ∧ e.refutes check_a407cbedce81_9.conduct = .no) ∧
    (review check_a407cbedce81_9 e = absent check_a407cbedce81_9.mode ↔ eligible check_a407cbedce81_9 e ∧
      e.confirms check_a407cbedce81_9.conduct = .no ∧ e.refutes check_a407cbedce81_9.conduct = .yes) ∧
    (review check_a407cbedce81_9 e = .conflict ↔ eligible check_a407cbedce81_9 e ∧
      e.confirms check_a407cbedce81_9.conduct = .yes ∧ e.refutes check_a407cbedce81_9.conduct = .yes) :=
  outcomes check_a407cbedce81_9 e
example : tests check_a407cbedce81_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十三条（节选）　对参加听证会的听证陈述人，其所在单位或者组织应当给予支持，提供便利。
应为事项正反记录核对
-/
def check_a407cbedce81_13 : Rule :=
  ⟨"对参加听证会的听证陈述人，其所在单位或者组织", .duty, "给予支持，提供便利"⟩
theorem rule_a407cbedce81_13 (e : Evidence) :
    (review check_a407cbedce81_13 e = present check_a407cbedce81_13.mode ↔ eligible check_a407cbedce81_13 e ∧
      e.confirms check_a407cbedce81_13.conduct = .yes ∧ e.refutes check_a407cbedce81_13.conduct = .no) ∧
    (review check_a407cbedce81_13 e = absent check_a407cbedce81_13.mode ↔ eligible check_a407cbedce81_13 e ∧
      e.confirms check_a407cbedce81_13.conduct = .no ∧ e.refutes check_a407cbedce81_13.conduct = .yes) ∧
    (review check_a407cbedce81_13 e = .conflict ↔ eligible check_a407cbedce81_13 e ∧
      e.confirms check_a407cbedce81_13.conduct = .yes ∧ e.refutes check_a407cbedce81_13.conduct = .yes) :=
  outcomes check_a407cbedce81_13 e
example : tests check_a407cbedce81_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十条（节选）　常务委员会会议举行前，常务委员会组成人员应当围绕即将审议的议案和报告，开展调查研究，广泛听取人民群众意见建议，做好审议发言准备工作。
应为事项正反记录核对
-/
def check_98e040e8498d_10 : Rule :=
  ⟨"常务委员会会议举行前，常务委员会组成人员", .duty, "围绕即将审议的议案和报告，开展调查研究，广泛听取人民群众意见建议，做好审议发言准备工作"⟩
theorem rule_98e040e8498d_10 (e : Evidence) :
    (review check_98e040e8498d_10 e = present check_98e040e8498d_10.mode ↔ eligible check_98e040e8498d_10 e ∧
      e.confirms check_98e040e8498d_10.conduct = .yes ∧ e.refutes check_98e040e8498d_10.conduct = .no) ∧
    (review check_98e040e8498d_10 e = absent check_98e040e8498d_10.mode ↔ eligible check_98e040e8498d_10 e ∧
      e.confirms check_98e040e8498d_10.conduct = .no ∧ e.refutes check_98e040e8498d_10.conduct = .yes) ∧
    (review check_98e040e8498d_10 e = .conflict ↔ eligible check_98e040e8498d_10 e ∧
      e.confirms check_98e040e8498d_10.conduct = .yes ∧ e.refutes check_98e040e8498d_10.conduct = .yes) :=
  outcomes check_98e040e8498d_10 e
example : tests check_98e040e8498d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十六条（节选）　主任会议可以将有关机关研究处理审议意见的报告或者执行决议情况的报告提请常务委员会会议审议。
可选事项正反记录核对
-/
def check_98e040e8498d_36 : Rule :=
  ⟨"主任会议", .choice, "将有关机关研究处理审议意见的报告或者执行决议情况的报告提请常务委员会会议审议"⟩
theorem rule_98e040e8498d_36 (e : Evidence) :
    (review check_98e040e8498d_36 e = present check_98e040e8498d_36.mode ↔ eligible check_98e040e8498d_36 e ∧
      e.confirms check_98e040e8498d_36.conduct = .yes ∧ e.refutes check_98e040e8498d_36.conduct = .no) ∧
    (review check_98e040e8498d_36 e = absent check_98e040e8498d_36.mode ↔ eligible check_98e040e8498d_36 e ∧
      e.confirms check_98e040e8498d_36.conduct = .no ∧ e.refutes check_98e040e8498d_36.conduct = .yes) ∧
    (review check_98e040e8498d_36 e = .conflict ↔ eligible check_98e040e8498d_36 e ∧
      e.confirms check_98e040e8498d_36.conduct = .yes ∧ e.refutes check_98e040e8498d_36.conduct = .yes) :=
  outcomes check_98e040e8498d_36 e
example : tests check_98e040e8498d_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第十七条（节选）　公司、企业应当根据实际发生的经济业务事项，按照法律、行政法规和国家统一的会计制度的规定进行会计核算，确认、计量和记录资产、负债、所有者权益、收入、费用、成本和利润。
应为事项正反记录核对
-/
def check_e3ba323f7c05_17 : Rule :=
  ⟨"公司、企业", .duty, "根据实际发生的经济业务事项，按照法律、行政法规和国家统一的会计制度的规定进行会计核算，确认、计量和记录资产、负债、所有者权益、收入、费用、成本和利润"⟩
theorem rule_e3ba323f7c05_17 (e : Evidence) :
    (review check_e3ba323f7c05_17 e = present check_e3ba323f7c05_17.mode ↔ eligible check_e3ba323f7c05_17 e ∧
      e.confirms check_e3ba323f7c05_17.conduct = .yes ∧ e.refutes check_e3ba323f7c05_17.conduct = .no) ∧
    (review check_e3ba323f7c05_17 e = absent check_e3ba323f7c05_17.mode ↔ eligible check_e3ba323f7c05_17 e ∧
      e.confirms check_e3ba323f7c05_17.conduct = .no ∧ e.refutes check_e3ba323f7c05_17.conduct = .yes) ∧
    (review check_e3ba323f7c05_17 e = .conflict ↔ eligible check_e3ba323f7c05_17 e ∧
      e.confirms check_e3ba323f7c05_17.conduct = .yes ∧ e.refutes check_e3ba323f7c05_17.conduct = .yes) :=
  outcomes check_e3ba323f7c05_17 e
example : tests check_e3ba323f7c05_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第三十五条（节选）　任何单位不得超越电价管理权限制定电价。
禁止事项正反记录核对
-/
def check_ceb74e470c72_35 : Rule :=
  ⟨"任何单位", .ban, "超越电价管理权限制定电价"⟩
theorem rule_ceb74e470c72_35 (e : Evidence) :
    (review check_ceb74e470c72_35 e = present check_ceb74e470c72_35.mode ↔ eligible check_ceb74e470c72_35 e ∧
      e.confirms check_ceb74e470c72_35.conduct = .yes ∧ e.refutes check_ceb74e470c72_35.conduct = .no) ∧
    (review check_ceb74e470c72_35 e = absent check_ceb74e470c72_35.mode ↔ eligible check_ceb74e470c72_35 e ∧
      e.confirms check_ceb74e470c72_35.conduct = .no ∧ e.refutes check_ceb74e470c72_35.conduct = .yes) ∧
    (review check_ceb74e470c72_35 e = .conflict ↔ eligible check_ceb74e470c72_35 e ∧
      e.confirms check_ceb74e470c72_35.conduct = .yes ∧ e.refutes check_ceb74e470c72_35.conduct = .yes) :=
  outcomes check_ceb74e470c72_35 e
example : tests check_ceb74e470c72_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十六条（节选）　地方性法规统一审议机构应当在法规审议结果报告中对公众参与的基本情况予以说明。
应为事项正反记录核对
-/
def check_cd1a8c50214a_16 : Rule :=
  ⟨"地方性法规统一审议机构", .duty, "在法规审议结果报告中对公众参与的基本情况予以说明"⟩
theorem rule_cd1a8c50214a_16 (e : Evidence) :
    (review check_cd1a8c50214a_16 e = present check_cd1a8c50214a_16.mode ↔ eligible check_cd1a8c50214a_16 e ∧
      e.confirms check_cd1a8c50214a_16.conduct = .yes ∧ e.refutes check_cd1a8c50214a_16.conduct = .no) ∧
    (review check_cd1a8c50214a_16 e = absent check_cd1a8c50214a_16.mode ↔ eligible check_cd1a8c50214a_16 e ∧
      e.confirms check_cd1a8c50214a_16.conduct = .no ∧ e.refutes check_cd1a8c50214a_16.conduct = .yes) ∧
    (review check_cd1a8c50214a_16 e = .conflict ↔ eligible check_cd1a8c50214a_16 e ∧
      e.confirms check_cd1a8c50214a_16.conduct = .yes ∧ e.refutes check_cd1a8c50214a_16.conduct = .yes) :=
  outcomes check_cd1a8c50214a_16 e
example : tests check_cd1a8c50214a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十九条（节选）　捐赠人对于捐赠的公共文化设施可以依法留名纪念。
可选事项正反记录核对
-/
def check_099eb5788a1e_39 : Rule :=
  ⟨"捐赠人对于捐赠的公共文化设施", .choice, "依法留名纪念"⟩
theorem rule_099eb5788a1e_39 (e : Evidence) :
    (review check_099eb5788a1e_39 e = present check_099eb5788a1e_39.mode ↔ eligible check_099eb5788a1e_39 e ∧
      e.confirms check_099eb5788a1e_39.conduct = .yes ∧ e.refutes check_099eb5788a1e_39.conduct = .no) ∧
    (review check_099eb5788a1e_39 e = absent check_099eb5788a1e_39.mode ↔ eligible check_099eb5788a1e_39 e ∧
      e.confirms check_099eb5788a1e_39.conduct = .no ∧ e.refutes check_099eb5788a1e_39.conduct = .yes) ∧
    (review check_099eb5788a1e_39 e = .conflict ↔ eligible check_099eb5788a1e_39 e ∧
      e.confirms check_099eb5788a1e_39.conduct = .yes ∧ e.refutes check_099eb5788a1e_39.conduct = .yes) :=
  outcomes check_099eb5788a1e_39 e
example : tests check_099eb5788a1e_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十条（节选）　兰州市、白银市人民政府应当在国土空间规划中为兰白自创区建设和发展预留空间，统筹安排使用新增建设用地计划指标和增减挂钩指标等各类相关指标，按照国家有关政策，保障兰白自创区发展用地需求。
应为事项正反记录核对
-/
def check_32685eeb93e6_10 : Rule :=
  ⟨"兰州市、白银市人民政府", .duty, "在国土空间规划中为兰白自创区建设和发展预留空间，统筹安排使用新增建设用地计划指标和增减挂钩指标等各类相关指标，按照国家有关政策，保障兰白自创区发展用地需求"⟩
theorem rule_32685eeb93e6_10 (e : Evidence) :
    (review check_32685eeb93e6_10 e = present check_32685eeb93e6_10.mode ↔ eligible check_32685eeb93e6_10 e ∧
      e.confirms check_32685eeb93e6_10.conduct = .yes ∧ e.refutes check_32685eeb93e6_10.conduct = .no) ∧
    (review check_32685eeb93e6_10 e = absent check_32685eeb93e6_10.mode ↔ eligible check_32685eeb93e6_10 e ∧
      e.confirms check_32685eeb93e6_10.conduct = .no ∧ e.refutes check_32685eeb93e6_10.conduct = .yes) ∧
    (review check_32685eeb93e6_10 e = .conflict ↔ eligible check_32685eeb93e6_10 e ∧
      e.confirms check_32685eeb93e6_10.conduct = .yes ∧ e.refutes check_32685eeb93e6_10.conduct = .yes) :=
  outcomes check_32685eeb93e6_10 e
example : tests check_32685eeb93e6_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二条（节选）　凡在本省行政区域内从事农产品生产、初加工、包装、贮运、经营和监督管理等活动的单位和个人，应当遵守本条例。
应为事项正反记录核对
-/
def check_f553e5b81196_2 : Rule :=
  ⟨"凡在本省行政区域内从事农产品生产、初加工、包装、贮运、经营和监督管理等活动的单位和个人，", .duty, "遵守本条例"⟩
theorem rule_f553e5b81196_2 (e : Evidence) :
    (review check_f553e5b81196_2 e = present check_f553e5b81196_2.mode ↔ eligible check_f553e5b81196_2 e ∧
      e.confirms check_f553e5b81196_2.conduct = .yes ∧ e.refutes check_f553e5b81196_2.conduct = .no) ∧
    (review check_f553e5b81196_2 e = absent check_f553e5b81196_2.mode ↔ eligible check_f553e5b81196_2 e ∧
      e.confirms check_f553e5b81196_2.conduct = .no ∧ e.refutes check_f553e5b81196_2.conduct = .yes) ∧
    (review check_f553e5b81196_2 e = .conflict ↔ eligible check_f553e5b81196_2 e ∧
      e.confirms check_f553e5b81196_2.conduct = .yes ∧ e.refutes check_f553e5b81196_2.conduct = .yes) :=
  outcomes check_f553e5b81196_2 e
example : tests check_f553e5b81196_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十七条（节选）　对不符合质量安全标准的农产品，当事人应当进行无害化处理或者予以销毁，所需费用自行承担。
应为事项正反记录核对
-/
def check_f553e5b81196_37 : Rule :=
  ⟨"对不符合质量安全标准的农产品，当事人", .duty, "进行无害化处理或者予以销毁，所需费用自行承担"⟩
theorem rule_f553e5b81196_37 (e : Evidence) :
    (review check_f553e5b81196_37 e = present check_f553e5b81196_37.mode ↔ eligible check_f553e5b81196_37 e ∧
      e.confirms check_f553e5b81196_37.conduct = .yes ∧ e.refutes check_f553e5b81196_37.conduct = .no) ∧
    (review check_f553e5b81196_37 e = absent check_f553e5b81196_37.mode ↔ eligible check_f553e5b81196_37 e ∧
      e.confirms check_f553e5b81196_37.conduct = .no ∧ e.refutes check_f553e5b81196_37.conduct = .yes) ∧
    (review check_f553e5b81196_37 e = .conflict ↔ eligible check_f553e5b81196_37 e ∧
      e.confirms check_f553e5b81196_37.conduct = .yes ∧ e.refutes check_f553e5b81196_37.conduct = .yes) :=
  outcomes check_f553e5b81196_37 e
example : tests check_f553e5b81196_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十九条（节选）　农作物种子生产基地内的绝大多数村民自愿生产种子的，村民委员会应当向其他不愿生产种子的村民做好解释、协调工作，并经村民会议或者村民代表会议决定，共同生产种子或者种植不影响种子质量的其他农作物。
应为事项正反记录核对
-/
def check_3f8c023d0159_19 : Rule :=
  ⟨"农作物种子生产基地内的绝大多数村民自愿生产种子的，村民委员会", .duty, "向其他不愿生产种子的村民做好解释、协调工作，并经村民会议或者村民代表会议决定，共同生产种子或者种植不影响种子质量的其他农作物"⟩
theorem rule_3f8c023d0159_19 (e : Evidence) :
    (review check_3f8c023d0159_19 e = present check_3f8c023d0159_19.mode ↔ eligible check_3f8c023d0159_19 e ∧
      e.confirms check_3f8c023d0159_19.conduct = .yes ∧ e.refutes check_3f8c023d0159_19.conduct = .no) ∧
    (review check_3f8c023d0159_19 e = absent check_3f8c023d0159_19.mode ↔ eligible check_3f8c023d0159_19 e ∧
      e.confirms check_3f8c023d0159_19.conduct = .no ∧ e.refutes check_3f8c023d0159_19.conduct = .yes) ∧
    (review check_3f8c023d0159_19 e = .conflict ↔ eligible check_3f8c023d0159_19 e ∧
      e.confirms check_3f8c023d0159_19.conduct = .yes ∧ e.refutes check_3f8c023d0159_19.conduct = .yes) :=
  outcomes check_3f8c023d0159_19 e
example : tests check_3f8c023d0159_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第三十八条（节选）　农村扶贫资金应当依据国家和本省有关规定和农村扶贫开发规划，按照贫困人口规模及比例、贫困深度、脱贫成效、资金管理绩效及脱贫攻坚任务等因素合理分配使用。
应为事项正反记录核对
-/
def check_d2f1038df957_38 : Rule :=
  ⟨"农村扶贫资金", .duty, "依据国家和本省有关规定和农村扶贫开发规划，按照贫困人口规模及比例、贫困深度、脱贫成效、资金管理绩效及脱贫攻坚任务等因素合理分配使用"⟩
theorem rule_d2f1038df957_38 (e : Evidence) :
    (review check_d2f1038df957_38 e = present check_d2f1038df957_38.mode ↔ eligible check_d2f1038df957_38 e ∧
      e.confirms check_d2f1038df957_38.conduct = .yes ∧ e.refutes check_d2f1038df957_38.conduct = .no) ∧
    (review check_d2f1038df957_38 e = absent check_d2f1038df957_38.mode ↔ eligible check_d2f1038df957_38 e ∧
      e.confirms check_d2f1038df957_38.conduct = .no ∧ e.refutes check_d2f1038df957_38.conduct = .yes) ∧
    (review check_d2f1038df957_38 e = .conflict ↔ eligible check_d2f1038df957_38 e ∧
      e.confirms check_d2f1038df957_38.conduct = .yes ∧ e.refutes check_d2f1038df957_38.conduct = .yes) :=
  outcomes check_d2f1038df957_38 e
example : tests check_d2f1038df957_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第三十九条（节选）　财政性资金应当主要用于改善扶贫对象生产生活条件，培育和支持贫困地区发展特色优势产业、提高扶贫对象劳动技能与发展能力、促进扶贫对象就业创业。
应为事项正反记录核对
-/
def check_d2f1038df957_39 : Rule :=
  ⟨"财政性资金", .duty, "主要用于改善扶贫对象生产生活条件，培育和支持贫困地区发展特色优势产业、提高扶贫对象劳动技能与发展能力、促进扶贫对象就业创业"⟩
theorem rule_d2f1038df957_39 (e : Evidence) :
    (review check_d2f1038df957_39 e = present check_d2f1038df957_39.mode ↔ eligible check_d2f1038df957_39 e ∧
      e.confirms check_d2f1038df957_39.conduct = .yes ∧ e.refutes check_d2f1038df957_39.conduct = .no) ∧
    (review check_d2f1038df957_39 e = absent check_d2f1038df957_39.mode ↔ eligible check_d2f1038df957_39 e ∧
      e.confirms check_d2f1038df957_39.conduct = .no ∧ e.refutes check_d2f1038df957_39.conduct = .yes) ∧
    (review check_d2f1038df957_39 e = .conflict ↔ eligible check_d2f1038df957_39 e ∧
      e.confirms check_d2f1038df957_39.conduct = .yes ∧ e.refutes check_d2f1038df957_39.conduct = .yes) :=
  outcomes check_d2f1038df957_39 e
example : tests check_d2f1038df957_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第五条（节选）　农村集体财产受法律保护，任何组织和个人不得侵占、挪用、截留、哄抢、私分、破坏。
禁止事项正反记录核对
-/
def check_2af2d57af4c8_5 : Rule :=
  ⟨"农村集体财产受法律保护，任何组织和个人", .ban, "侵占、挪用、截留、哄抢、私分、破坏"⟩
theorem rule_2af2d57af4c8_5 (e : Evidence) :
    (review check_2af2d57af4c8_5 e = present check_2af2d57af4c8_5.mode ↔ eligible check_2af2d57af4c8_5 e ∧
      e.confirms check_2af2d57af4c8_5.conduct = .yes ∧ e.refutes check_2af2d57af4c8_5.conduct = .no) ∧
    (review check_2af2d57af4c8_5 e = absent check_2af2d57af4c8_5.mode ↔ eligible check_2af2d57af4c8_5 e ∧
      e.confirms check_2af2d57af4c8_5.conduct = .no ∧ e.refutes check_2af2d57af4c8_5.conduct = .yes) ∧
    (review check_2af2d57af4c8_5 e = .conflict ↔ eligible check_2af2d57af4c8_5 e ∧
      e.confirms check_2af2d57af4c8_5.conduct = .yes ∧ e.refutes check_2af2d57af4c8_5.conduct = .yes) :=
  outcomes check_2af2d57af4c8_5 e
example : tests check_2af2d57af4c8_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第三条（节选）　农民教育培训应当坚持政府主导、统筹规划，社会参与、资源共享，按需施教、注重实效的原则。
应为事项正反记录核对
-/
def check_5eb2087f7e16_3 : Rule :=
  ⟨"农民教育培训", .duty, "坚持政府主导、统筹规划，社会参与、资源共享，按需施教、注重实效的原则"⟩
theorem rule_5eb2087f7e16_3 (e : Evidence) :
    (review check_5eb2087f7e16_3 e = present check_5eb2087f7e16_3.mode ↔ eligible check_5eb2087f7e16_3 e ∧
      e.confirms check_5eb2087f7e16_3.conduct = .yes ∧ e.refutes check_5eb2087f7e16_3.conduct = .no) ∧
    (review check_5eb2087f7e16_3 e = absent check_5eb2087f7e16_3.mode ↔ eligible check_5eb2087f7e16_3 e ∧
      e.confirms check_5eb2087f7e16_3.conduct = .no ∧ e.refutes check_5eb2087f7e16_3.conduct = .yes) ∧
    (review check_5eb2087f7e16_3 e = .conflict ↔ eligible check_5eb2087f7e16_3 e ∧
      e.confirms check_5eb2087f7e16_3.conduct = .yes ∧ e.refutes check_5eb2087f7e16_3.conduct = .yes) :=
  outcomes check_5eb2087f7e16_3 e
example : tests check_5eb2087f7e16_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第十八条（节选）　人民代表大会常务委员会及其备案审查工作机构应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高审查要求、审查建议的办理成效。
应为事项正反记录核对
-/
def check_d8449a05defa_18 : Rule :=
  ⟨"人民代表大会常务委员会及其备案审查工作机构", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高审查要求、审查建议的办理成效"⟩
theorem rule_d8449a05defa_18 (e : Evidence) :
    (review check_d8449a05defa_18 e = present check_d8449a05defa_18.mode ↔ eligible check_d8449a05defa_18 e ∧
      e.confirms check_d8449a05defa_18.conduct = .yes ∧ e.refutes check_d8449a05defa_18.conduct = .no) ∧
    (review check_d8449a05defa_18 e = absent check_d8449a05defa_18.mode ↔ eligible check_d8449a05defa_18 e ∧
      e.confirms check_d8449a05defa_18.conduct = .no ∧ e.refutes check_d8449a05defa_18.conduct = .yes) ∧
    (review check_d8449a05defa_18 e = .conflict ↔ eligible check_d8449a05defa_18 e ∧
      e.confirms check_d8449a05defa_18.conduct = .yes ∧ e.refutes check_d8449a05defa_18.conduct = .yes) :=
  outcomes check_d8449a05defa_18 e
example : tests check_d8449a05defa_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十条（节选）　工商行政管理部门和其他有关行政主管部门监督检查合同时，当事人应当按照要求如实提供本单位订立、履行合同的情况和资料。
应为事项正反记录核对
-/
def check_997b5354c23e_10 : Rule :=
  ⟨"工商行政管理部门和其他有关行政主管部门监督检查合同时，当事人", .duty, "按照要求如实提供本单位订立、履行合同的情况和资料"⟩
theorem rule_997b5354c23e_10 (e : Evidence) :
    (review check_997b5354c23e_10 e = present check_997b5354c23e_10.mode ↔ eligible check_997b5354c23e_10 e ∧
      e.confirms check_997b5354c23e_10.conduct = .yes ∧ e.refutes check_997b5354c23e_10.conduct = .no) ∧
    (review check_997b5354c23e_10 e = absent check_997b5354c23e_10.mode ↔ eligible check_997b5354c23e_10 e ∧
      e.confirms check_997b5354c23e_10.conduct = .no ∧ e.refutes check_997b5354c23e_10.conduct = .yes) ∧
    (review check_997b5354c23e_10 e = .conflict ↔ eligible check_997b5354c23e_10 e ∧
      e.confirms check_997b5354c23e_10.conduct = .yes ∧ e.refutes check_997b5354c23e_10.conduct = .yes) :=
  outcomes check_997b5354c23e_10 e
example : tests check_997b5354c23e_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十一条（节选）　拟提请省人民代表大会常务委员会会议表决通过的法规案，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_32091514bb1a_61 : Rule :=
  ⟨"拟提请省人民代表大会常务委员会会议表决通过的法规案，常务委员会法制工作机构", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_32091514bb1a_61 (e : Evidence) :
    (review check_32091514bb1a_61 e = present check_32091514bb1a_61.mode ↔ eligible check_32091514bb1a_61 e ∧
      e.confirms check_32091514bb1a_61.conduct = .yes ∧ e.refutes check_32091514bb1a_61.conduct = .no) ∧
    (review check_32091514bb1a_61 e = absent check_32091514bb1a_61.mode ↔ eligible check_32091514bb1a_61 e ∧
      e.confirms check_32091514bb1a_61.conduct = .no ∧ e.refutes check_32091514bb1a_61.conduct = .yes) ∧
    (review check_32091514bb1a_61 e = .conflict ↔ eligible check_32091514bb1a_61 e ∧
      e.confirms check_32091514bb1a_61.conduct = .yes ∧ e.refutes check_32091514bb1a_61.conduct = .yes) :=
  outcomes check_32091514bb1a_61 e
example : tests check_32091514bb1a_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十六条（节选）　宗教活动场所应当成立管理组织，实行民主管理。
应为事项正反记录核对
-/
def check_4bc68c1b298e_36 : Rule :=
  ⟨"宗教活动场所", .duty, "成立管理组织，实行民主管理"⟩
theorem rule_4bc68c1b298e_36 (e : Evidence) :
    (review check_4bc68c1b298e_36 e = present check_4bc68c1b298e_36.mode ↔ eligible check_4bc68c1b298e_36 e ∧
      e.confirms check_4bc68c1b298e_36.conduct = .yes ∧ e.refutes check_4bc68c1b298e_36.conduct = .no) ∧
    (review check_4bc68c1b298e_36 e = absent check_4bc68c1b298e_36.mode ↔ eligible check_4bc68c1b298e_36 e ∧
      e.confirms check_4bc68c1b298e_36.conduct = .no ∧ e.refutes check_4bc68c1b298e_36.conduct = .yes) ∧
    (review check_4bc68c1b298e_36 e = .conflict ↔ eligible check_4bc68c1b298e_36 e ∧
      e.confirms check_4bc68c1b298e_36.conduct = .yes ∧ e.refutes check_4bc68c1b298e_36.conduct = .yes) :=
  outcomes check_4bc68c1b298e_36 e
example : tests check_4bc68c1b298e_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三条（节选）　代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。
应为事项正反记录核对
-/
def check_261e897a005c_3 : Rule :=
  ⟨"代表", .duty, "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督"⟩
theorem rule_261e897a005c_3 (e : Evidence) :
    (review check_261e897a005c_3 e = present check_261e897a005c_3.mode ↔ eligible check_261e897a005c_3 e ∧
      e.confirms check_261e897a005c_3.conduct = .yes ∧ e.refutes check_261e897a005c_3.conduct = .no) ∧
    (review check_261e897a005c_3 e = absent check_261e897a005c_3.mode ↔ eligible check_261e897a005c_3 e ∧
      e.confirms check_261e897a005c_3.conduct = .no ∧ e.refutes check_261e897a005c_3.conduct = .yes) ∧
    (review check_261e897a005c_3 e = .conflict ↔ eligible check_261e897a005c_3 e ∧
      e.confirms check_261e897a005c_3.conduct = .yes ∧ e.refutes check_261e897a005c_3.conduct = .yes) :=
  outcomes check_261e897a005c_3 e
example : tests check_261e897a005c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三十二条（节选）　提供的基本情况不实的，选举委员会或者大会主席团应当向选民或者代表通报。
应为事项正反记录核对
-/
def check_c41837ddbaee_32 : Rule :=
  ⟨"提供的基本情况不实的，选举委员会或者大会主席团", .duty, "向选民或者代表通报"⟩
theorem rule_c41837ddbaee_32 (e : Evidence) :
    (review check_c41837ddbaee_32 e = present check_c41837ddbaee_32.mode ↔ eligible check_c41837ddbaee_32 e ∧
      e.confirms check_c41837ddbaee_32.conduct = .yes ∧ e.refutes check_c41837ddbaee_32.conduct = .no) ∧
    (review check_c41837ddbaee_32 e = absent check_c41837ddbaee_32.mode ↔ eligible check_c41837ddbaee_32 e ∧
      e.confirms check_c41837ddbaee_32.conduct = .no ∧ e.refutes check_c41837ddbaee_32.conduct = .yes) ∧
    (review check_c41837ddbaee_32 e = .conflict ↔ eligible check_c41837ddbaee_32 e ∧
      e.confirms check_c41837ddbaee_32.conduct = .yes ∧ e.refutes check_c41837ddbaee_32.conduct = .yes) :=
  outcomes check_c41837ddbaee_32 e
example : tests check_c41837ddbaee_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六条（节选）　人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
应为事项正反记录核对
-/
def check_e774851a4655_6 : Rule :=
  ⟨"人民政府、监察委员会、人民法院和人民检察院", .duty, "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督"⟩
theorem rule_e774851a4655_6 (e : Evidence) :
    (review check_e774851a4655_6 e = present check_e774851a4655_6.mode ↔ eligible check_e774851a4655_6 e ∧
      e.confirms check_e774851a4655_6.conduct = .yes ∧ e.refutes check_e774851a4655_6.conduct = .no) ∧
    (review check_e774851a4655_6 e = absent check_e774851a4655_6.mode ↔ eligible check_e774851a4655_6 e ∧
      e.confirms check_e774851a4655_6.conduct = .no ∧ e.refutes check_e774851a4655_6.conduct = .yes) ∧
    (review check_e774851a4655_6 e = .conflict ↔ eligible check_e774851a4655_6 e ∧
      e.confirms check_e774851a4655_6.conduct = .yes ∧ e.refutes check_e774851a4655_6.conduct = .yes) :=
  outcomes check_e774851a4655_6 e
example : tests check_e774851a4655_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十三条（节选）　报告机关应当在专项工作报告中提出相关处理意见或者作出说明。
应为事项正反记录核对
-/
def check_e774851a4655_13 : Rule :=
  ⟨"报告机关", .duty, "在专项工作报告中提出相关处理意见或者作出说明"⟩
theorem rule_e774851a4655_13 (e : Evidence) :
    (review check_e774851a4655_13 e = present check_e774851a4655_13.mode ↔ eligible check_e774851a4655_13 e ∧
      e.confirms check_e774851a4655_13.conduct = .yes ∧ e.refutes check_e774851a4655_13.conduct = .no) ∧
    (review check_e774851a4655_13 e = absent check_e774851a4655_13.mode ↔ eligible check_e774851a4655_13 e ∧
      e.confirms check_e774851a4655_13.conduct = .no ∧ e.refutes check_e774851a4655_13.conduct = .yes) ∧
    (review check_e774851a4655_13 e = .conflict ↔ eligible check_e774851a4655_13 e ∧
      e.confirms check_e774851a4655_13.conduct = .yes ∧ e.refutes check_e774851a4655_13.conduct = .yes) :=
  outcomes check_e774851a4655_13 e
example : tests check_e774851a4655_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第三十四条（节选）　常务委员会认为必要时，可以对审计工作报告、审计查出问题整改情况报告作出决议。
可选事项正反记录核对
-/
def check_e774851a4655_34 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对审计工作报告、审计查出问题整改情况报告作出决议"⟩
theorem rule_e774851a4655_34 (e : Evidence) :
    (review check_e774851a4655_34 e = present check_e774851a4655_34.mode ↔ eligible check_e774851a4655_34 e ∧
      e.confirms check_e774851a4655_34.conduct = .yes ∧ e.refutes check_e774851a4655_34.conduct = .no) ∧
    (review check_e774851a4655_34 e = absent check_e774851a4655_34.mode ↔ eligible check_e774851a4655_34 e ∧
      e.confirms check_e774851a4655_34.conduct = .no ∧ e.refutes check_e774851a4655_34.conduct = .yes) ∧
    (review check_e774851a4655_34 e = .conflict ↔ eligible check_e774851a4655_34 e ∧
      e.confirms check_e774851a4655_34.conduct = .yes ∧ e.refutes check_e774851a4655_34.conduct = .yes) :=
  outcomes check_e774851a4655_34 e
example : tests check_e774851a4655_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第四十条（节选）　工会的财产、经费和国家拨给工会使用的不动产，任何组织和个人不得侵占、挪用和任意调拨。
禁止事项正反记录核对
-/
def check_78619d819541_40 : Rule :=
  ⟨"工会的财产、经费和国家拨给工会使用的不动产，任何组织和个人", .ban, "侵占、挪用和任意调拨"⟩
theorem rule_78619d819541_40 (e : Evidence) :
    (review check_78619d819541_40 e = present check_78619d819541_40.mode ↔ eligible check_78619d819541_40 e ∧
      e.confirms check_78619d819541_40.conduct = .yes ∧ e.refutes check_78619d819541_40.conduct = .no) ∧
    (review check_78619d819541_40 e = absent check_78619d819541_40.mode ↔ eligible check_78619d819541_40 e ∧
      e.confirms check_78619d819541_40.conduct = .no ∧ e.refutes check_78619d819541_40.conduct = .yes) ∧
    (review check_78619d819541_40 e = .conflict ↔ eligible check_78619d819541_40 e ∧
      e.confirms check_78619d819541_40.conduct = .yes ∧ e.refutes check_78619d819541_40.conduct = .yes) :=
  outcomes check_78619d819541_40 e
example : tests check_78619d819541_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第八条（节选）　经批准来我省定居的华侨，各级人民政府和有关部门应当妥善安置。
应为事项正反记录核对
-/
def check_0bada2df6129_8 : Rule :=
  ⟨"经批准来我省定居的华侨，各级人民政府和有关部门", .duty, "妥善安置"⟩
theorem rule_0bada2df6129_8 (e : Evidence) :
    (review check_0bada2df6129_8 e = present check_0bada2df6129_8.mode ↔ eligible check_0bada2df6129_8 e ∧
      e.confirms check_0bada2df6129_8.conduct = .yes ∧ e.refutes check_0bada2df6129_8.conduct = .no) ∧
    (review check_0bada2df6129_8 e = absent check_0bada2df6129_8.mode ↔ eligible check_0bada2df6129_8 e ∧
      e.confirms check_0bada2df6129_8.conduct = .no ∧ e.refutes check_0bada2df6129_8.conduct = .yes) ∧
    (review check_0bada2df6129_8 e = .conflict ↔ eligible check_0bada2df6129_8 e ∧
      e.confirms check_0bada2df6129_8.conduct = .yes ∧ e.refutes check_0bada2df6129_8.conduct = .yes) :=
  outcomes check_0bada2df6129_8 e
example : tests check_0bada2df6129_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第二十八条（节选）　统筹城乡造林绿化，开展大规模国土绿化行动，各级人民政府应当加大投入，绿化美化城乡，推动森林城市、森林小镇、森林乡村建设，促进乡村振兴，建设美丽家园。
应为事项正反记录核对
-/
def check_f705b04fed9c_28 : Rule :=
  ⟨"统筹城乡造林绿化，开展大规模国土绿化行动，各级人民政府", .duty, "加大投入，绿化美化城乡，推动森林城市、森林小镇、森林乡村建设，促进乡村振兴，建设美丽家园"⟩
theorem rule_f705b04fed9c_28 (e : Evidence) :
    (review check_f705b04fed9c_28 e = present check_f705b04fed9c_28.mode ↔ eligible check_f705b04fed9c_28 e ∧
      e.confirms check_f705b04fed9c_28.conduct = .yes ∧ e.refutes check_f705b04fed9c_28.conduct = .no) ∧
    (review check_f705b04fed9c_28 e = absent check_f705b04fed9c_28.mode ↔ eligible check_f705b04fed9c_28 e ∧
      e.confirms check_f705b04fed9c_28.conduct = .no ∧ e.refutes check_f705b04fed9c_28.conduct = .yes) ∧
    (review check_f705b04fed9c_28 e = .conflict ↔ eligible check_f705b04fed9c_28 e ∧
      e.confirms check_f705b04fed9c_28.conduct = .yes ∧ e.refutes check_f705b04fed9c_28.conduct = .yes) :=
  outcomes check_f705b04fed9c_28 e
example : tests check_f705b04fed9c_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十五条（节选）　其他公民可以根据实际情况,就近自愿参加义务植树活动或者通过其他尽责形式履行植树义务。
可选事项正反记录核对
-/
def check_f705b04fed9c_35 : Rule :=
  ⟨"其他公民", .choice, "根据实际情况,就近自愿参加义务植树活动或者通过其他尽责形式履行植树义务"⟩
theorem rule_f705b04fed9c_35 (e : Evidence) :
    (review check_f705b04fed9c_35 e = present check_f705b04fed9c_35.mode ↔ eligible check_f705b04fed9c_35 e ∧
      e.confirms check_f705b04fed9c_35.conduct = .yes ∧ e.refutes check_f705b04fed9c_35.conduct = .no) ∧
    (review check_f705b04fed9c_35 e = absent check_f705b04fed9c_35.mode ↔ eligible check_f705b04fed9c_35 e ∧
      e.confirms check_f705b04fed9c_35.conduct = .no ∧ e.refutes check_f705b04fed9c_35.conduct = .yes) ∧
    (review check_f705b04fed9c_35 e = .conflict ↔ eligible check_f705b04fed9c_35 e ∧
      e.confirms check_f705b04fed9c_35.conduct = .yes ∧ e.refutes check_f705b04fed9c_35.conduct = .yes) :=
  outcomes check_f705b04fed9c_35 e
example : tests check_f705b04fed9c_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第四十八条（节选）　符合林木采伐技术规程的，审核发放采伐许可证的部门应当及时核发采伐许可证。
应为事项正反记录核对
-/
def check_f705b04fed9c_48 : Rule :=
  ⟨"符合林木采伐技术规程的，审核发放采伐许可证的部门", .duty, "及时核发采伐许可证"⟩
theorem rule_f705b04fed9c_48 (e : Evidence) :
    (review check_f705b04fed9c_48 e = present check_f705b04fed9c_48.mode ↔ eligible check_f705b04fed9c_48 e ∧
      e.confirms check_f705b04fed9c_48.conduct = .yes ∧ e.refutes check_f705b04fed9c_48.conduct = .no) ∧
    (review check_f705b04fed9c_48 e = absent check_f705b04fed9c_48.mode ↔ eligible check_f705b04fed9c_48 e ∧
      e.confirms check_f705b04fed9c_48.conduct = .no ∧ e.refutes check_f705b04fed9c_48.conduct = .yes) ∧
    (review check_f705b04fed9c_48 e = .conflict ↔ eligible check_f705b04fed9c_48 e ∧
      e.confirms check_f705b04fed9c_48.conduct = .yes ∧ e.refutes check_f705b04fed9c_48.conduct = .yes) :=
  outcomes check_f705b04fed9c_48 e
example : tests check_f705b04fed9c_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第八条（节选）　省和市、州人民政府及有关部门应当从人力、物力、财力、技术、信息等方面加大对民族自治地方的支持力度，各种专项资金分配对民族自治地方给予照顾，促进民族自治地方经济社会更快更好地发展。
应为事项正反记录核对
-/
def check_7db03e26753f_8 : Rule :=
  ⟨"省和市、州人民政府及有关部门", .duty, "从人力、物力、财力、技术、信息等方面加大对民族自治地方的支持力度，各种专项资金分配对民族自治地方给予照顾，促进民族自治地方经济社会更快更好地发展"⟩
theorem rule_7db03e26753f_8 (e : Evidence) :
    (review check_7db03e26753f_8 e = present check_7db03e26753f_8.mode ↔ eligible check_7db03e26753f_8 e ∧
      e.confirms check_7db03e26753f_8.conduct = .yes ∧ e.refutes check_7db03e26753f_8.conduct = .no) ∧
    (review check_7db03e26753f_8 e = absent check_7db03e26753f_8.mode ↔ eligible check_7db03e26753f_8 e ∧
      e.confirms check_7db03e26753f_8.conduct = .no ∧ e.refutes check_7db03e26753f_8.conduct = .yes) ∧
    (review check_7db03e26753f_8 e = .conflict ↔ eligible check_7db03e26753f_8 e ∧
      e.confirms check_7db03e26753f_8.conduct = .yes ∧ e.refutes check_7db03e26753f_8.conduct = .yes) :=
  outcomes check_7db03e26753f_8 e
example : tests check_7db03e26753f_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第六条（节选）　公共资源交易活动应当公开透明、公平公正，依法平等对待包括民营经济组织在内的各类经济组织。
应为事项正反记录核对
-/
def check_81029a0064d7_6 : Rule :=
  ⟨"公共资源交易活动", .duty, "公开透明、公平公正，依法平等对待包括民营经济组织在内的各类经济组织"⟩
theorem rule_81029a0064d7_6 (e : Evidence) :
    (review check_81029a0064d7_6 e = present check_81029a0064d7_6.mode ↔ eligible check_81029a0064d7_6 e ∧
      e.confirms check_81029a0064d7_6.conduct = .yes ∧ e.refutes check_81029a0064d7_6.conduct = .no) ∧
    (review check_81029a0064d7_6 e = absent check_81029a0064d7_6.mode ↔ eligible check_81029a0064d7_6 e ∧
      e.confirms check_81029a0064d7_6.conduct = .no ∧ e.refutes check_81029a0064d7_6.conduct = .yes) ∧
    (review check_81029a0064d7_6 e = .conflict ↔ eligible check_81029a0064d7_6 e ∧
      e.confirms check_81029a0064d7_6.conduct = .yes ∧ e.refutes check_81029a0064d7_6.conduct = .yes) :=
  outcomes check_81029a0064d7_6 e
example : tests check_81029a0064d7_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十七条（节选）　各级防汛指挥机构和承担防汛抗洪任务的部门和单位，必须根据防御洪水方案做好防汛抗洪准备工作。
应为事项正反记录核对
-/
def check_1f2c3ed51a00_27 : Rule :=
  ⟨"各级防汛指挥机构和承担防汛抗洪任务的部门和单位，", .duty, "根据防御洪水方案做好防汛抗洪准备工作"⟩
theorem rule_1f2c3ed51a00_27 (e : Evidence) :
    (review check_1f2c3ed51a00_27 e = present check_1f2c3ed51a00_27.mode ↔ eligible check_1f2c3ed51a00_27 e ∧
      e.confirms check_1f2c3ed51a00_27.conduct = .yes ∧ e.refutes check_1f2c3ed51a00_27.conduct = .no) ∧
    (review check_1f2c3ed51a00_27 e = absent check_1f2c3ed51a00_27.mode ↔ eligible check_1f2c3ed51a00_27 e ∧
      e.confirms check_1f2c3ed51a00_27.conduct = .no ∧ e.refutes check_1f2c3ed51a00_27.conduct = .yes) ∧
    (review check_1f2c3ed51a00_27 e = .conflict ↔ eligible check_1f2c3ed51a00_27 e ∧
      e.confirms check_1f2c3ed51a00_27.conduct = .yes ∧ e.refutes check_1f2c3ed51a00_27.conduct = .yes) :=
  outcomes check_1f2c3ed51a00_27 e
example : tests check_1f2c3ed51a00_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第五十一条（节选）　鼓励因资源枯竭或者经济结构调整等原因造成就业困难人员集中的地区发展多种经营，引导劳动者转移就业，上级人民政府应当给予必要的扶持和帮助。
应为事项正反记录核对
-/
def check_dfe0c77d9a1e_51 : Rule :=
  ⟨"鼓励因资源枯竭或者经济结构调整等原因造成就业困难人员集中的地区发展多种经营，引导劳动者转移就业，上级人民政府", .duty, "给予必要的扶持和帮助"⟩
theorem rule_dfe0c77d9a1e_51 (e : Evidence) :
    (review check_dfe0c77d9a1e_51 e = present check_dfe0c77d9a1e_51.mode ↔ eligible check_dfe0c77d9a1e_51 e ∧
      e.confirms check_dfe0c77d9a1e_51.conduct = .yes ∧ e.refutes check_dfe0c77d9a1e_51.conduct = .no) ∧
    (review check_dfe0c77d9a1e_51 e = absent check_dfe0c77d9a1e_51.mode ↔ eligible check_dfe0c77d9a1e_51 e ∧
      e.confirms check_dfe0c77d9a1e_51.conduct = .no ∧ e.refutes check_dfe0c77d9a1e_51.conduct = .yes) ∧
    (review check_dfe0c77d9a1e_51 e = .conflict ↔ eligible check_dfe0c77d9a1e_51 e ∧
      e.confirms check_dfe0c77d9a1e_51.conduct = .yes ∧ e.refutes check_dfe0c77d9a1e_51.conduct = .yes) :=
  outcomes check_dfe0c77d9a1e_51 e
example : tests check_dfe0c77d9a1e_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第五条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_844369fb9bf6_5 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_844369fb9bf6_5 (e : Evidence) :
    (review check_844369fb9bf6_5 e = present check_844369fb9bf6_5.mode ↔ eligible check_844369fb9bf6_5 e ∧
      e.confirms check_844369fb9bf6_5.conduct = .yes ∧ e.refutes check_844369fb9bf6_5.conduct = .no) ∧
    (review check_844369fb9bf6_5 e = absent check_844369fb9bf6_5.mode ↔ eligible check_844369fb9bf6_5 e ∧
      e.confirms check_844369fb9bf6_5.conduct = .no ∧ e.refutes check_844369fb9bf6_5.conduct = .yes) ∧
    (review check_844369fb9bf6_5 e = .conflict ↔ eligible check_844369fb9bf6_5 e ∧
      e.confirms check_844369fb9bf6_5.conduct = .yes ∧ e.refutes check_844369fb9bf6_5.conduct = .yes) :=
  outcomes check_844369fb9bf6_5 e
example : tests check_844369fb9bf6_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第三十二条（节选）　当选人数不足五人的，应当再另行选举。
应为事项正反记录核对
-/
def check_844369fb9bf6_32 : Rule :=
  ⟨"当选人数不足五人的，", .duty, "再另行选举"⟩
theorem rule_844369fb9bf6_32 (e : Evidence) :
    (review check_844369fb9bf6_32 e = present check_844369fb9bf6_32.mode ↔ eligible check_844369fb9bf6_32 e ∧
      e.confirms check_844369fb9bf6_32.conduct = .yes ∧ e.refutes check_844369fb9bf6_32.conduct = .no) ∧
    (review check_844369fb9bf6_32 e = absent check_844369fb9bf6_32.mode ↔ eligible check_844369fb9bf6_32 e ∧
      e.confirms check_844369fb9bf6_32.conduct = .no ∧ e.refutes check_844369fb9bf6_32.conduct = .yes) ∧
    (review check_844369fb9bf6_32 e = .conflict ↔ eligible check_844369fb9bf6_32 e ∧
      e.confirms check_844369fb9bf6_32.conduct = .yes ∧ e.refutes check_844369fb9bf6_32.conduct = .yes) :=
  outcomes check_844369fb9bf6_32 e
example : tests check_844369fb9bf6_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十三条（节选）　广告设计、制作、发布的收费标准和收费办法应当在经营场所或者网络平台予以公布。
应为事项正反记录核对
-/
def check_78669e779933_23 : Rule :=
  ⟨"广告设计、制作、发布的收费标准和收费办法", .duty, "在经营场所或者网络平台予以公布"⟩
theorem rule_78669e779933_23 (e : Evidence) :
    (review check_78669e779933_23 e = present check_78669e779933_23.mode ↔ eligible check_78669e779933_23 e ∧
      e.confirms check_78669e779933_23.conduct = .yes ∧ e.refutes check_78669e779933_23.conduct = .no) ∧
    (review check_78669e779933_23 e = absent check_78669e779933_23.mode ↔ eligible check_78669e779933_23 e ∧
      e.confirms check_78669e779933_23.conduct = .no ∧ e.refutes check_78669e779933_23.conduct = .yes) ∧
    (review check_78669e779933_23 e = .conflict ↔ eligible check_78669e779933_23 e ∧
      e.confirms check_78669e779933_23.conduct = .yes ∧ e.refutes check_78669e779933_23.conduct = .yes) :=
  outcomes check_78669e779933_23 e
example : tests check_78669e779933_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第三十一条（节选）　通过互联网等信息网络传播的广播电视节目名称、内容概要、播出时间、来源等信息，取得许可证的机构应当至少保留三十日。
应为事项正反记录核对
-/
def check_f2d1f22e0c42_31 : Rule :=
  ⟨"通过互联网等信息网络传播的广播电视节目名称、内容概要、播出时间、来源等信息，取得许可证的机构", .duty, "至少保留三十日"⟩
theorem rule_f2d1f22e0c42_31 (e : Evidence) :
    (review check_f2d1f22e0c42_31 e = present check_f2d1f22e0c42_31.mode ↔ eligible check_f2d1f22e0c42_31 e ∧
      e.confirms check_f2d1f22e0c42_31.conduct = .yes ∧ e.refutes check_f2d1f22e0c42_31.conduct = .no) ∧
    (review check_f2d1f22e0c42_31 e = absent check_f2d1f22e0c42_31.mode ↔ eligible check_f2d1f22e0c42_31 e ∧
      e.confirms check_f2d1f22e0c42_31.conduct = .no ∧ e.refutes check_f2d1f22e0c42_31.conduct = .yes) ∧
    (review check_f2d1f22e0c42_31 e = .conflict ↔ eligible check_f2d1f22e0c42_31 e ∧
      e.confirms check_f2d1f22e0c42_31.conduct = .yes ∧ e.refutes check_f2d1f22e0c42_31.conduct = .yes) :=
  outcomes check_f2d1f22e0c42_31 e
example : tests check_f2d1f22e0c42_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第十九条（节选）　承包单位不得转包所承包的建筑工程。
禁止事项正反记录核对
-/
def check_29f5b95a65f5_19 : Rule :=
  ⟨"承包单位", .ban, "转包所承包的建筑工程"⟩
theorem rule_29f5b95a65f5_19 (e : Evidence) :
    (review check_29f5b95a65f5_19 e = present check_29f5b95a65f5_19.mode ↔ eligible check_29f5b95a65f5_19 e ∧
      e.confirms check_29f5b95a65f5_19.conduct = .yes ∧ e.refutes check_29f5b95a65f5_19.conduct = .no) ∧
    (review check_29f5b95a65f5_19 e = absent check_29f5b95a65f5_19.mode ↔ eligible check_29f5b95a65f5_19 e ∧
      e.confirms check_29f5b95a65f5_19.conduct = .no ∧ e.refutes check_29f5b95a65f5_19.conduct = .yes) ∧
    (review check_29f5b95a65f5_19 e = .conflict ↔ eligible check_29f5b95a65f5_19 e ∧
      e.confirms check_29f5b95a65f5_19.conduct = .yes ∧ e.refutes check_29f5b95a65f5_19.conduct = .yes) :=
  outcomes check_29f5b95a65f5_19 e
example : tests check_29f5b95a65f5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二十五条（节选）　实行建设工程承包商履约担保的工程，发包单位应当同时提供工程款支付担保。
应为事项正反记录核对
-/
def check_29f5b95a65f5_25 : Rule :=
  ⟨"实行建设工程承包商履约担保的工程，发包单位", .duty, "同时提供工程款支付担保"⟩
theorem rule_29f5b95a65f5_25 (e : Evidence) :
    (review check_29f5b95a65f5_25 e = present check_29f5b95a65f5_25.mode ↔ eligible check_29f5b95a65f5_25 e ∧
      e.confirms check_29f5b95a65f5_25.conduct = .yes ∧ e.refutes check_29f5b95a65f5_25.conduct = .no) ∧
    (review check_29f5b95a65f5_25 e = absent check_29f5b95a65f5_25.mode ↔ eligible check_29f5b95a65f5_25 e ∧
      e.confirms check_29f5b95a65f5_25.conduct = .no ∧ e.refutes check_29f5b95a65f5_25.conduct = .yes) ∧
    (review check_29f5b95a65f5_25 e = .conflict ↔ eligible check_29f5b95a65f5_25 e ∧
      e.confirms check_29f5b95a65f5_25.conduct = .yes ∧ e.refutes check_29f5b95a65f5_25.conduct = .yes) :=
  outcomes check_29f5b95a65f5_25 e
example : tests check_29f5b95a65f5_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十四条（节选）　技术合同认定登记实行自愿申请原则，技术合同有效期内，当事人可以持书面技术合同和有关附件申请认定登记。
可选事项正反记录核对
-/
def check_ee87960ac23f_14 : Rule :=
  ⟨"技术合同认定登记实行自愿申请原则，技术合同有效期内，当事人", .choice, "持书面技术合同和有关附件申请认定登记"⟩
theorem rule_ee87960ac23f_14 (e : Evidence) :
    (review check_ee87960ac23f_14 e = present check_ee87960ac23f_14.mode ↔ eligible check_ee87960ac23f_14 e ∧
      e.confirms check_ee87960ac23f_14.conduct = .yes ∧ e.refutes check_ee87960ac23f_14.conduct = .no) ∧
    (review check_ee87960ac23f_14 e = absent check_ee87960ac23f_14.mode ↔ eligible check_ee87960ac23f_14 e ∧
      e.confirms check_ee87960ac23f_14.conduct = .no ∧ e.refutes check_ee87960ac23f_14.conduct = .yes) ∧
    (review check_ee87960ac23f_14 e = .conflict ↔ eligible check_ee87960ac23f_14 e ∧
      e.confirms check_ee87960ac23f_14.conduct = .yes ∧ e.refutes check_ee87960ac23f_14.conduct = .yes) :=
  outcomes check_ee87960ac23f_14 e
example : tests check_ee87960ac23f_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十条（节选）　招标人不得以不合理的条件限制、排斥潜在投标人或者投标人。
禁止事项正反记录核对
-/
def check_bbe0c75b8c95_20 : Rule :=
  ⟨"招标人", .ban, "以不合理的条件限制、排斥潜在投标人或者投标人"⟩
theorem rule_bbe0c75b8c95_20 (e : Evidence) :
    (review check_bbe0c75b8c95_20 e = present check_bbe0c75b8c95_20.mode ↔ eligible check_bbe0c75b8c95_20 e ∧
      e.confirms check_bbe0c75b8c95_20.conduct = .yes ∧ e.refutes check_bbe0c75b8c95_20.conduct = .no) ∧
    (review check_bbe0c75b8c95_20 e = absent check_bbe0c75b8c95_20.mode ↔ eligible check_bbe0c75b8c95_20 e ∧
      e.confirms check_bbe0c75b8c95_20.conduct = .no ∧ e.refutes check_bbe0c75b8c95_20.conduct = .yes) ∧
    (review check_bbe0c75b8c95_20 e = .conflict ↔ eligible check_bbe0c75b8c95_20 e ∧
      e.confirms check_bbe0c75b8c95_20.conduct = .yes ∧ e.refutes check_bbe0c75b8c95_20.conduct = .yes) :=
  outcomes check_bbe0c75b8c95_20 e
example : tests check_bbe0c75b8c95_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第三条（节选）　数据工作应当坚持政府引导、市场主导，科学监管、安全可控，开放合作、互利共赢的原则。
应为事项正反记录核对
-/
def check_178da1c14f8d_3 : Rule :=
  ⟨"数据工作", .duty, "坚持政府引导、市场主导，科学监管、安全可控，开放合作、互利共赢的原则"⟩
theorem rule_178da1c14f8d_3 (e : Evidence) :
    (review check_178da1c14f8d_3 e = present check_178da1c14f8d_3.mode ↔ eligible check_178da1c14f8d_3 e ∧
      e.confirms check_178da1c14f8d_3.conduct = .yes ∧ e.refutes check_178da1c14f8d_3.conduct = .no) ∧
    (review check_178da1c14f8d_3 e = absent check_178da1c14f8d_3.mode ↔ eligible check_178da1c14f8d_3 e ∧
      e.confirms check_178da1c14f8d_3.conduct = .no ∧ e.refutes check_178da1c14f8d_3.conduct = .yes) ∧
    (review check_178da1c14f8d_3 e = .conflict ↔ eligible check_178da1c14f8d_3 e ∧
      e.confirms check_178da1c14f8d_3.conduct = .yes ∧ e.refutes check_178da1c14f8d_3.conduct = .yes) :=
  outcomes check_178da1c14f8d_3 e
example : tests check_178da1c14f8d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第十四条（节选）　县级以上人民政府政务数据共享主管部门应当会同其他政府部门研究政务数据共享中的重大事项和重要工作，总结、推广政务数据共享的典型案例和经验做法，协调推进跨层级、跨地域、跨系统、跨部门、跨业务政务数据安全有序高效共享利用。
应为事项正反记录核对
-/
def check_178da1c14f8d_14 : Rule :=
  ⟨"县级以上人民政府政务数据共享主管部门", .duty, "会同其他政府部门研究政务数据共享中的重大事项和重要工作，总结、推广政务数据共享的典型案例和经验做法，协调推进跨层级、跨地域、跨系统、跨部门、跨业务政务数据安全有序高效共享利用"⟩
theorem rule_178da1c14f8d_14 (e : Evidence) :
    (review check_178da1c14f8d_14 e = present check_178da1c14f8d_14.mode ↔ eligible check_178da1c14f8d_14 e ∧
      e.confirms check_178da1c14f8d_14.conduct = .yes ∧ e.refutes check_178da1c14f8d_14.conduct = .no) ∧
    (review check_178da1c14f8d_14 e = absent check_178da1c14f8d_14.mode ↔ eligible check_178da1c14f8d_14 e ∧
      e.confirms check_178da1c14f8d_14.conduct = .no ∧ e.refutes check_178da1c14f8d_14.conduct = .yes) ∧
    (review check_178da1c14f8d_14 e = .conflict ↔ eligible check_178da1c14f8d_14 e ∧
      e.confirms check_178da1c14f8d_14.conduct = .yes ∧ e.refutes check_178da1c14f8d_14.conduct = .yes) :=
  outcomes check_178da1c14f8d_14 e
example : tests check_178da1c14f8d_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第九条（节选）　依法核定公布的历史文化名城、街区和村镇，其所在地人民政府应当按照国家、本省有关规定和保护规划落实具体保护措施。
应为事项正反记录核对
-/
def check_a7cee6142817_9 : Rule :=
  ⟨"依法核定公布的历史文化名城、街区和村镇，其所在地人民政府", .duty, "按照国家、本省有关规定和保护规划落实具体保护措施"⟩
theorem rule_a7cee6142817_9 (e : Evidence) :
    (review check_a7cee6142817_9 e = present check_a7cee6142817_9.mode ↔ eligible check_a7cee6142817_9 e ∧
      e.confirms check_a7cee6142817_9.conduct = .yes ∧ e.refutes check_a7cee6142817_9.conduct = .no) ∧
    (review check_a7cee6142817_9 e = absent check_a7cee6142817_9.mode ↔ eligible check_a7cee6142817_9 e ∧
      e.confirms check_a7cee6142817_9.conduct = .no ∧ e.refutes check_a7cee6142817_9.conduct = .yes) ∧
    (review check_a7cee6142817_9 e = .conflict ↔ eligible check_a7cee6142817_9 e ∧
      e.confirms check_a7cee6142817_9.conduct = .yes ∧ e.refutes check_a7cee6142817_9.conduct = .yes) :=
  outcomes check_a7cee6142817_9 e
example : tests check_a7cee6142817_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第三十二条（节选）　当选人数不足三人的，应当再另行选举。
应为事项正反记录核对
-/
def check_6171613955d9_32 : Rule :=
  ⟨"当选人数不足三人的，", .duty, "再另行选举"⟩
theorem rule_6171613955d9_32 (e : Evidence) :
    (review check_6171613955d9_32 e = present check_6171613955d9_32.mode ↔ eligible check_6171613955d9_32 e ∧
      e.confirms check_6171613955d9_32.conduct = .yes ∧ e.refutes check_6171613955d9_32.conduct = .no) ∧
    (review check_6171613955d9_32 e = absent check_6171613955d9_32.mode ↔ eligible check_6171613955d9_32 e ∧
      e.confirms check_6171613955d9_32.conduct = .no ∧ e.refutes check_6171613955d9_32.conduct = .yes) ∧
    (review check_6171613955d9_32 e = .conflict ↔ eligible check_6171613955d9_32 e ∧
      e.confirms check_6171613955d9_32.conduct = .yes ∧ e.refutes check_6171613955d9_32.conduct = .yes) :=
  outcomes check_6171613955d9_32 e
example : tests check_6171613955d9_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十条（节选）　为满足本省自然条件、风俗习惯等特殊技术要求，省人民政府标准化行政主管部门可以在农业、工业、服务业以及社会事业等领域制定省地方标准。
可选事项正反记录核对
-/
def check_b3cc62ac21d0_10 : Rule :=
  ⟨"为满足本省自然条件、风俗习惯等特殊技术要求，省人民政府标准化行政主管部门", .choice, "在农业、工业、服务业以及社会事业等领域制定省地方标准"⟩
theorem rule_b3cc62ac21d0_10 (e : Evidence) :
    (review check_b3cc62ac21d0_10 e = present check_b3cc62ac21d0_10.mode ↔ eligible check_b3cc62ac21d0_10 e ∧
      e.confirms check_b3cc62ac21d0_10.conduct = .yes ∧ e.refutes check_b3cc62ac21d0_10.conduct = .no) ∧
    (review check_b3cc62ac21d0_10 e = absent check_b3cc62ac21d0_10.mode ↔ eligible check_b3cc62ac21d0_10 e ∧
      e.confirms check_b3cc62ac21d0_10.conduct = .no ∧ e.refutes check_b3cc62ac21d0_10.conduct = .yes) ∧
    (review check_b3cc62ac21d0_10 e = .conflict ↔ eligible check_b3cc62ac21d0_10 e ∧
      e.confirms check_b3cc62ac21d0_10.conduct = .yes ∧ e.refutes check_b3cc62ac21d0_10.conduct = .yes) :=
  outcomes check_b3cc62ac21d0_10 e
example : tests check_b3cc62ac21d0_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第五条（节选）　各级人民政府和县级以上人民政府有关部门，应当密切联系残疾人，听取残疾人的意见，按照各自职责做好残疾人工作。
应为事项正反记录核对
-/
def check_f9605f80d088_5 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门，", .duty, "密切联系残疾人，听取残疾人的意见，按照各自职责做好残疾人工作"⟩
theorem rule_f9605f80d088_5 (e : Evidence) :
    (review check_f9605f80d088_5 e = present check_f9605f80d088_5.mode ↔ eligible check_f9605f80d088_5 e ∧
      e.confirms check_f9605f80d088_5.conduct = .yes ∧ e.refutes check_f9605f80d088_5.conduct = .no) ∧
    (review check_f9605f80d088_5 e = absent check_f9605f80d088_5.mode ↔ eligible check_f9605f80d088_5 e ∧
      e.confirms check_f9605f80d088_5.conduct = .no ∧ e.refutes check_f9605f80d088_5.conduct = .yes) ∧
    (review check_f9605f80d088_5 e = .conflict ↔ eligible check_f9605f80d088_5 e ∧
      e.confirms check_f9605f80d088_5.conduct = .yes ∧ e.refutes check_f9605f80d088_5.conduct = .yes) :=
  outcomes check_f9605f80d088_5 e
example : tests check_f9605f80d088_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第十七条（节选）　铁路、民航、公路、航运、城市轨道交通等公共交通服务机构应当为残疾人提供便利服务。
应为事项正反记录核对
-/
def check_f9605f80d088_17 : Rule :=
  ⟨"铁路、民航、公路、航运、城市轨道交通等公共交通服务机构", .duty, "为残疾人提供便利服务"⟩
theorem rule_f9605f80d088_17 (e : Evidence) :
    (review check_f9605f80d088_17 e = present check_f9605f80d088_17.mode ↔ eligible check_f9605f80d088_17 e ∧
      e.confirms check_f9605f80d088_17.conduct = .yes ∧ e.refutes check_f9605f80d088_17.conduct = .no) ∧
    (review check_f9605f80d088_17 e = absent check_f9605f80d088_17.mode ↔ eligible check_f9605f80d088_17 e ∧
      e.confirms check_f9605f80d088_17.conduct = .no ∧ e.refutes check_f9605f80d088_17.conduct = .yes) ∧
    (review check_f9605f80d088_17 e = .conflict ↔ eligible check_f9605f80d088_17 e ∧
      e.confirms check_f9605f80d088_17.conduct = .yes ∧ e.refutes check_f9605f80d088_17.conduct = .yes) :=
  outcomes check_f9605f80d088_17 e
example : tests check_f9605f80d088_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十条（节选）　水土保持规划应当在水土流失调查结果及水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域划定的基础上，遵循统筹协调、分类指导的原则编制。
应为事项正反记录核对
-/
def check_bf5fd5d5fa35_10 : Rule :=
  ⟨"水土保持规划", .duty, "在水土流失调查结果及水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域划定的基础上，遵循统筹协调、分类指导的原则编制"⟩
theorem rule_bf5fd5d5fa35_10 (e : Evidence) :
    (review check_bf5fd5d5fa35_10 e = present check_bf5fd5d5fa35_10.mode ↔ eligible check_bf5fd5d5fa35_10 e ∧
      e.confirms check_bf5fd5d5fa35_10.conduct = .yes ∧ e.refutes check_bf5fd5d5fa35_10.conduct = .no) ∧
    (review check_bf5fd5d5fa35_10 e = absent check_bf5fd5d5fa35_10.mode ↔ eligible check_bf5fd5d5fa35_10 e ∧
      e.confirms check_bf5fd5d5fa35_10.conduct = .no ∧ e.refutes check_bf5fd5d5fa35_10.conduct = .yes) ∧
    (review check_bf5fd5d5fa35_10 e = .conflict ↔ eligible check_bf5fd5d5fa35_10 e ∧
      e.confirms check_bf5fd5d5fa35_10.conduct = .yes ∧ e.refutes check_bf5fd5d5fa35_10.conduct = .yes) :=
  outcomes check_bf5fd5d5fa35_10 e
example : tests check_bf5fd5d5fa35_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第九条（节选）　在黄河、洮河、白龙江等通航的河段上修建永久性拦河闸坝时，建设单位应当同步修建过船设施。
应为事项正反记录核对
-/
def check_644bd831af48_9 : Rule :=
  ⟨"在黄河、洮河、白龙江等通航的河段上修建永久性拦河闸坝时，建设单位", .duty, "同步修建过船设施"⟩
theorem rule_644bd831af48_9 (e : Evidence) :
    (review check_644bd831af48_9 e = present check_644bd831af48_9.mode ↔ eligible check_644bd831af48_9 e ∧
      e.confirms check_644bd831af48_9.conduct = .yes ∧ e.refutes check_644bd831af48_9.conduct = .no) ∧
    (review check_644bd831af48_9 e = absent check_644bd831af48_9.mode ↔ eligible check_644bd831af48_9 e ∧
      e.confirms check_644bd831af48_9.conduct = .no ∧ e.refutes check_644bd831af48_9.conduct = .yes) ∧
    (review check_644bd831af48_9 e = .conflict ↔ eligible check_644bd831af48_9 e ∧
      e.confirms check_644bd831af48_9.conduct = .yes ∧ e.refutes check_644bd831af48_9.conduct = .yes) :=
  outcomes check_644bd831af48_9 e
example : tests check_644bd831af48_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第二十六条（节选）　有关部门、单位收到普法提示后，应当及时采取改进措施并向司法行政部门反馈相关情况。
应为事项正反记录核对
-/
def check_6c35e2814077_26 : Rule :=
  ⟨"有关部门、单位收到普法提示后，", .duty, "及时采取改进措施并向司法行政部门反馈相关情况"⟩
theorem rule_6c35e2814077_26 (e : Evidence) :
    (review check_6c35e2814077_26 e = present check_6c35e2814077_26.mode ↔ eligible check_6c35e2814077_26 e ∧
      e.confirms check_6c35e2814077_26.conduct = .yes ∧ e.refutes check_6c35e2814077_26.conduct = .no) ∧
    (review check_6c35e2814077_26 e = absent check_6c35e2814077_26.mode ↔ eligible check_6c35e2814077_26 e ∧
      e.confirms check_6c35e2814077_26.conduct = .no ∧ e.refutes check_6c35e2814077_26.conduct = .yes) ∧
    (review check_6c35e2814077_26 e = .conflict ↔ eligible check_6c35e2814077_26 e ∧
      e.confirms check_6c35e2814077_26.conduct = .yes ∧ e.refutes check_6c35e2814077_26.conduct = .yes) :=
  outcomes check_6c35e2814077_26 e
example : tests check_6c35e2814077_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十八条（节选）　采用网络、电视、电话、邮购等方式提供商品或者服务，以及提供营利性教育培训服务和证券、保险、银行等金融服务的经营者，应当向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息。
应为事项正反记录核对
-/
def check_f0d85173c229_18 : Rule :=
  ⟨"采用网络、电视、电话、邮购等方式提供商品或者服务，以及提供营利性教育培训服务和证券、保险、银行等金融服务的经营者，", .duty, "向消费者提供经营地址、联系方式、商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等信息"⟩
theorem rule_f0d85173c229_18 (e : Evidence) :
    (review check_f0d85173c229_18 e = present check_f0d85173c229_18.mode ↔ eligible check_f0d85173c229_18 e ∧
      e.confirms check_f0d85173c229_18.conduct = .yes ∧ e.refutes check_f0d85173c229_18.conduct = .no) ∧
    (review check_f0d85173c229_18 e = absent check_f0d85173c229_18.mode ↔ eligible check_f0d85173c229_18 e ∧
      e.confirms check_f0d85173c229_18.conduct = .no ∧ e.refutes check_f0d85173c229_18.conduct = .yes) ∧
    (review check_f0d85173c229_18 e = .conflict ↔ eligible check_f0d85173c229_18 e ∧
      e.confirms check_f0d85173c229_18.conduct = .yes ∧ e.refutes check_f0d85173c229_18.conduct = .yes) :=
  outcomes check_f0d85173c229_18 e
example : tests check_f0d85173c229_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第三十七条（节选）　经营者在经营活动中使用格式条款的，应当以显著方式提请消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明。
应为事项正反记录核对
-/
def check_f0d85173c229_37 : Rule :=
  ⟨"经营者在经营活动中使用格式条款的，", .duty, "以显著方式提请消费者注意商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、民事责任等与消费者有重大利害关系的内容，并按照消费者的要求予以说明"⟩
theorem rule_f0d85173c229_37 (e : Evidence) :
    (review check_f0d85173c229_37 e = present check_f0d85173c229_37.mode ↔ eligible check_f0d85173c229_37 e ∧
      e.confirms check_f0d85173c229_37.conduct = .yes ∧ e.refutes check_f0d85173c229_37.conduct = .no) ∧
    (review check_f0d85173c229_37 e = absent check_f0d85173c229_37.mode ↔ eligible check_f0d85173c229_37 e ∧
      e.confirms check_f0d85173c229_37.conduct = .no ∧ e.refutes check_f0d85173c229_37.conduct = .yes) ∧
    (review check_f0d85173c229_37 e = .conflict ↔ eligible check_f0d85173c229_37 e ∧
      e.confirms check_f0d85173c229_37.conduct = .yes ∧ e.refutes check_f0d85173c229_37.conduct = .yes) :=
  outcomes check_f0d85173c229_37 e
example : tests check_f0d85173c229_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第二十条（节选）　同一案件有新的涉案财物或者新的影响价格认定结论的其他因素，需要对价格认定结论提出补充认定的，提出机关可以向原价格认定机构提出补充认定。
可选事项正反记录核对
-/
def check_1aced5cf45ae_20 : Rule :=
  ⟨"同一案件有新的涉案财物或者新的影响价格认定结论的其他因素，需要对价格认定结论提出补充认定的，提出机关", .choice, "向原价格认定机构提出补充认定"⟩
theorem rule_1aced5cf45ae_20 (e : Evidence) :
    (review check_1aced5cf45ae_20 e = present check_1aced5cf45ae_20.mode ↔ eligible check_1aced5cf45ae_20 e ∧
      e.confirms check_1aced5cf45ae_20.conduct = .yes ∧ e.refutes check_1aced5cf45ae_20.conduct = .no) ∧
    (review check_1aced5cf45ae_20 e = absent check_1aced5cf45ae_20.mode ↔ eligible check_1aced5cf45ae_20 e ∧
      e.confirms check_1aced5cf45ae_20.conduct = .no ∧ e.refutes check_1aced5cf45ae_20.conduct = .yes) ∧
    (review check_1aced5cf45ae_20 e = .conflict ↔ eligible check_1aced5cf45ae_20 e ∧
      e.confirms check_1aced5cf45ae_20.conduct = .yes ∧ e.refutes check_1aced5cf45ae_20.conduct = .yes) :=
  outcomes check_1aced5cf45ae_20 e
example : tests check_1aced5cf45ae_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十三条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织，不得在法律、法规或者国家有关规定之外增设惩戒措施或者在法定惩戒标准上加重惩戒。
禁止事项正反记录核对
-/
def check_8569de9331d4_33 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织，", .ban, "在法律、法规或者国家有关规定之外增设惩戒措施或者在法定惩戒标准上加重惩戒"⟩
theorem rule_8569de9331d4_33 (e : Evidence) :
    (review check_8569de9331d4_33 e = present check_8569de9331d4_33.mode ↔ eligible check_8569de9331d4_33 e ∧
      e.confirms check_8569de9331d4_33.conduct = .yes ∧ e.refutes check_8569de9331d4_33.conduct = .no) ∧
    (review check_8569de9331d4_33 e = absent check_8569de9331d4_33.mode ↔ eligible check_8569de9331d4_33 e ∧
      e.confirms check_8569de9331d4_33.conduct = .no ∧ e.refutes check_8569de9331d4_33.conduct = .yes) ∧
    (review check_8569de9331d4_33 e = .conflict ↔ eligible check_8569de9331d4_33 e ∧
      e.confirms check_8569de9331d4_33.conduct = .yes ∧ e.refutes check_8569de9331d4_33.conduct = .yes) :=
  outcomes check_8569de9331d4_33 e
example : tests check_8569de9331d4_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第二十二条（节选）　受灾地区人民政府应当在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置相结合的方式，对住房损毁严重的受灾人员进行过渡性安置。
应为事项正反记录核对
-/
def check_341d47226214_22 : Rule :=
  ⟨"受灾地区人民政府", .duty, "在确保安全的前提下，采取就地安置与异地安置、政府安置与自行安置相结合的方式，对住房损毁严重的受灾人员进行过渡性安置"⟩
theorem rule_341d47226214_22 (e : Evidence) :
    (review check_341d47226214_22 e = present check_341d47226214_22.mode ↔ eligible check_341d47226214_22 e ∧
      e.confirms check_341d47226214_22.conduct = .yes ∧ e.refutes check_341d47226214_22.conduct = .no) ∧
    (review check_341d47226214_22 e = absent check_341d47226214_22.mode ↔ eligible check_341d47226214_22 e ∧
      e.confirms check_341d47226214_22.conduct = .no ∧ e.refutes check_341d47226214_22.conduct = .yes) ∧
    (review check_341d47226214_22 e = .conflict ↔ eligible check_341d47226214_22 e ∧
      e.confirms check_341d47226214_22.conduct = .yes ∧ e.refutes check_341d47226214_22.conduct = .yes) :=
  outcomes check_341d47226214_22 e
example : tests check_341d47226214_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第二十条（节选）　统计机构、统计人员不得泄露在统计调查中知悉的国家秘密、统计调查对象的商业秘密和个人信息。
禁止事项正反记录核对
-/
def check_2072d20e77dd_20 : Rule :=
  ⟨"统计机构、统计人员", .ban, "泄露在统计调查中知悉的国家秘密、统计调查对象的商业秘密和个人信息"⟩
theorem rule_2072d20e77dd_20 (e : Evidence) :
    (review check_2072d20e77dd_20 e = present check_2072d20e77dd_20.mode ↔ eligible check_2072d20e77dd_20 e ∧
      e.confirms check_2072d20e77dd_20.conduct = .yes ∧ e.refutes check_2072d20e77dd_20.conduct = .no) ∧
    (review check_2072d20e77dd_20 e = absent check_2072d20e77dd_20.mode ↔ eligible check_2072d20e77dd_20 e ∧
      e.confirms check_2072d20e77dd_20.conduct = .no ∧ e.refutes check_2072d20e77dd_20.conduct = .yes) ∧
    (review check_2072d20e77dd_20 e = .conflict ↔ eligible check_2072d20e77dd_20 e ∧
      e.confirms check_2072d20e77dd_20.conduct = .yes ∧ e.refutes check_2072d20e77dd_20.conduct = .yes) :=
  outcomes check_2072d20e77dd_20 e
example : tests check_2072d20e77dd_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十九条（节选）　各级人民政府和有关部门的政务服务场所、城乡社区为民服务机构应当为老年人提供咨询引导、操作指导、优先办理等优待服务，完善老年人服务设施，设置老年人优待标志、标识，公布优待服务项目和内容。
应为事项正反记录核对
-/
def check_7f384622ee36_39 : Rule :=
  ⟨"各级人民政府和有关部门的政务服务场所、城乡社区为民服务机构", .duty, "为老年人提供咨询引导、操作指导、优先办理等优待服务，完善老年人服务设施，设置老年人优待标志、标识，公布优待服务项目和内容"⟩
theorem rule_7f384622ee36_39 (e : Evidence) :
    (review check_7f384622ee36_39 e = present check_7f384622ee36_39.mode ↔ eligible check_7f384622ee36_39 e ∧
      e.confirms check_7f384622ee36_39.conduct = .yes ∧ e.refutes check_7f384622ee36_39.conduct = .no) ∧
    (review check_7f384622ee36_39 e = absent check_7f384622ee36_39.mode ↔ eligible check_7f384622ee36_39 e ∧
      e.confirms check_7f384622ee36_39.conduct = .no ∧ e.refutes check_7f384622ee36_39.conduct = .yes) ∧
    (review check_7f384622ee36_39 e = .conflict ↔ eligible check_7f384622ee36_39 e ∧
      e.confirms check_7f384622ee36_39.conduct = .yes ∧ e.refutes check_7f384622ee36_39.conduct = .yes) :=
  outcomes check_7f384622ee36_39 e
example : tests check_7f384622ee36_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十二条（节选）　批准建立自然保护区的人民政府认为必要时，可以在自然保护区外围划定一定面积的外围保护地带。
可选事项正反记录核对
-/
def check_a20a495ffee9_12 : Rule :=
  ⟨"批准建立自然保护区的人民政府认为必要时，", .choice, "在自然保护区外围划定一定面积的外围保护地带"⟩
theorem rule_a20a495ffee9_12 (e : Evidence) :
    (review check_a20a495ffee9_12 e = present check_a20a495ffee9_12.mode ↔ eligible check_a20a495ffee9_12 e ∧
      e.confirms check_a20a495ffee9_12.conduct = .yes ∧ e.refutes check_a20a495ffee9_12.conduct = .no) ∧
    (review check_a20a495ffee9_12 e = absent check_a20a495ffee9_12.mode ↔ eligible check_a20a495ffee9_12 e ∧
      e.confirms check_a20a495ffee9_12.conduct = .no ∧ e.refutes check_a20a495ffee9_12.conduct = .yes) ∧
    (review check_a20a495ffee9_12 e = .conflict ↔ eligible check_a20a495ffee9_12 e ∧
      e.confirms check_a20a495ffee9_12.conduct = .yes ∧ e.refutes check_a20a495ffee9_12.conduct = .yes) :=
  outcomes check_a20a495ffee9_12 e
example : tests check_a20a495ffee9_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第六条（节选）　各级行政执法机关及其行政执法人员应当接受和配合行政执法监督人员的监督工作。
应为事项正反记录核对
-/
def check_36cd3de60d74_6 : Rule :=
  ⟨"各级行政执法机关及其行政执法人员", .duty, "接受和配合行政执法监督人员的监督工作"⟩
theorem rule_36cd3de60d74_6 (e : Evidence) :
    (review check_36cd3de60d74_6 e = present check_36cd3de60d74_6.mode ↔ eligible check_36cd3de60d74_6 e ∧
      e.confirms check_36cd3de60d74_6.conduct = .yes ∧ e.refutes check_36cd3de60d74_6.conduct = .no) ∧
    (review check_36cd3de60d74_6 e = absent check_36cd3de60d74_6.mode ↔ eligible check_36cd3de60d74_6 e ∧
      e.confirms check_36cd3de60d74_6.conduct = .no ∧ e.refutes check_36cd3de60d74_6.conduct = .yes) ∧
    (review check_36cd3de60d74_6 e = .conflict ↔ eligible check_36cd3de60d74_6 e ∧
      e.confirms check_36cd3de60d74_6.conduct = .yes ∧ e.refutes check_36cd3de60d74_6.conduct = .yes) :=
  outcomes check_36cd3de60d74_6 e
example : tests check_36cd3de60d74_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第二十二条（节选）　接到《行政执法监督通知书》的单位，应当按照规定的期限和要求书面报告结果。
应为事项正反记录核对
-/
def check_36cd3de60d74_22 : Rule :=
  ⟨"接到《行政执法监督通知书》的单位，", .duty, "按照规定的期限和要求书面报告结果"⟩
theorem rule_36cd3de60d74_22 (e : Evidence) :
    (review check_36cd3de60d74_22 e = present check_36cd3de60d74_22.mode ↔ eligible check_36cd3de60d74_22 e ∧
      e.confirms check_36cd3de60d74_22.conduct = .yes ∧ e.refutes check_36cd3de60d74_22.conduct = .no) ∧
    (review check_36cd3de60d74_22 e = absent check_36cd3de60d74_22.mode ↔ eligible check_36cd3de60d74_22 e ∧
      e.confirms check_36cd3de60d74_22.conduct = .no ∧ e.refutes check_36cd3de60d74_22.conduct = .yes) ∧
    (review check_36cd3de60d74_22 e = .conflict ↔ eligible check_36cd3de60d74_22 e ∧
      e.confirms check_36cd3de60d74_22.conduct = .yes ∧ e.refutes check_36cd3de60d74_22.conduct = .yes) :=
  outcomes check_36cd3de60d74_22 e
example : tests check_36cd3de60d74_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十一条（节选）　企业、事业单位应当配备与生产、科研、经营管理相适应的计量检测设施，制定具体的检定管理办法和规章制度，规定本单位管理的计量器具明细目录及相应的检定周期，保证使用的非强制检定的计量器具定期检定。
应为事项正反记录核对
-/
def check_93924bd2c634_11 : Rule :=
  ⟨"企业、事业单位", .duty, "配备与生产、科研、经营管理相适应的计量检测设施，制定具体的检定管理办法和规章制度，规定本单位管理的计量器具明细目录及相应的检定周期，保证使用的非强制检定的计量器具定期检定"⟩
theorem rule_93924bd2c634_11 (e : Evidence) :
    (review check_93924bd2c634_11 e = present check_93924bd2c634_11.mode ↔ eligible check_93924bd2c634_11 e ∧
      e.confirms check_93924bd2c634_11.conduct = .yes ∧ e.refutes check_93924bd2c634_11.conduct = .no) ∧
    (review check_93924bd2c634_11 e = absent check_93924bd2c634_11.mode ↔ eligible check_93924bd2c634_11 e ∧
      e.confirms check_93924bd2c634_11.conduct = .no ∧ e.refutes check_93924bd2c634_11.conduct = .yes) ∧
    (review check_93924bd2c634_11 e = .conflict ↔ eligible check_93924bd2c634_11 e ∧
      e.confirms check_93924bd2c634_11.conduct = .yes ∧ e.refutes check_93924bd2c634_11.conduct = .yes) :=
  outcomes check_93924bd2c634_11 e
example : tests check_93924bd2c634_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第二十二条（节选）　因经营者及其驾驶人员、乘务人员的原因造成旅客漏乘、误乘的，经营者应当按照规定安排改乘或者退票，并依法承担相应的违约责任。
应为事项正反记录核对
-/
def check_1e792596ecdc_22 : Rule :=
  ⟨"因经营者及其驾驶人员、乘务人员的原因造成旅客漏乘、误乘的，经营者", .duty, "按照规定安排改乘或者退票，并依法承担相应的违约责任"⟩
theorem rule_1e792596ecdc_22 (e : Evidence) :
    (review check_1e792596ecdc_22 e = present check_1e792596ecdc_22.mode ↔ eligible check_1e792596ecdc_22 e ∧
      e.confirms check_1e792596ecdc_22.conduct = .yes ∧ e.refutes check_1e792596ecdc_22.conduct = .no) ∧
    (review check_1e792596ecdc_22 e = absent check_1e792596ecdc_22.mode ↔ eligible check_1e792596ecdc_22 e ∧
      e.confirms check_1e792596ecdc_22.conduct = .no ∧ e.refutes check_1e792596ecdc_22.conduct = .yes) ∧
    (review check_1e792596ecdc_22 e = .conflict ↔ eligible check_1e792596ecdc_22 e ∧
      e.confirms check_1e792596ecdc_22.conduct = .yes ∧ e.refutes check_1e792596ecdc_22.conduct = .yes) :=
  outcomes check_1e792596ecdc_22 e
example : tests check_1e792596ecdc_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十九条（节选）　邮政企业、快递企业应当积极在乡镇农村，以及偏远地区发展邮政、快递业务，完善邮政、快递网络和末端网点布局，提升服务效能。
应为事项正反记录核对
-/
def check_8bdce6e75612_19 : Rule :=
  ⟨"邮政企业、快递企业", .duty, "积极在乡镇农村，以及偏远地区发展邮政、快递业务，完善邮政、快递网络和末端网点布局，提升服务效能"⟩
theorem rule_8bdce6e75612_19 (e : Evidence) :
    (review check_8bdce6e75612_19 e = present check_8bdce6e75612_19.mode ↔ eligible check_8bdce6e75612_19 e ∧
      e.confirms check_8bdce6e75612_19.conduct = .yes ∧ e.refutes check_8bdce6e75612_19.conduct = .no) ∧
    (review check_8bdce6e75612_19 e = absent check_8bdce6e75612_19.mode ↔ eligible check_8bdce6e75612_19 e ∧
      e.confirms check_8bdce6e75612_19.conduct = .no ∧ e.refutes check_8bdce6e75612_19.conduct = .yes) ∧
    (review check_8bdce6e75612_19 e = .conflict ↔ eligible check_8bdce6e75612_19 e ∧
      e.confirms check_8bdce6e75612_19.conduct = .yes ∧ e.refutes check_8bdce6e75612_19.conduct = .yes) :=
  outcomes check_8bdce6e75612_19 e
example : tests check_8bdce6e75612_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第三十八条（节选）　建设单位应当在竣工文件中注明隔震装置、减震部件等抗震设施。
应为事项正反记录核对
-/
def check_6f8d478bc6cb_38 : Rule :=
  ⟨"建设单位", .duty, "在竣工文件中注明隔震装置、减震部件等抗震设施"⟩
theorem rule_6f8d478bc6cb_38 (e : Evidence) :
    (review check_6f8d478bc6cb_38 e = present check_6f8d478bc6cb_38.mode ↔ eligible check_6f8d478bc6cb_38 e ∧
      e.confirms check_6f8d478bc6cb_38.conduct = .yes ∧ e.refutes check_6f8d478bc6cb_38.conduct = .no) ∧
    (review check_6f8d478bc6cb_38 e = absent check_6f8d478bc6cb_38.mode ↔ eligible check_6f8d478bc6cb_38 e ∧
      e.confirms check_6f8d478bc6cb_38.conduct = .no ∧ e.refutes check_6f8d478bc6cb_38.conduct = .yes) ∧
    (review check_6f8d478bc6cb_38 e = .conflict ↔ eligible check_6f8d478bc6cb_38 e ∧
      e.confirms check_6f8d478bc6cb_38.conduct = .yes ∧ e.refutes check_6f8d478bc6cb_38.conduct = .yes) :=
  outcomes check_6f8d478bc6cb_38 e
example : tests check_6f8d478bc6cb_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第七条（节选）　地方工会和产业工会应当指导、帮助职工一方订立集体合同，对集体合同的履行依法进行监督检查，参与集体合同争议的协调处理。
应为事项正反记录核对
-/
def check_b260650b176f_7 : Rule :=
  ⟨"地方工会和产业工会", .duty, "指导、帮助职工一方订立集体合同，对集体合同的履行依法进行监督检查，参与集体合同争议的协调处理"⟩
theorem rule_b260650b176f_7 (e : Evidence) :
    (review check_b260650b176f_7 e = present check_b260650b176f_7.mode ↔ eligible check_b260650b176f_7 e ∧
      e.confirms check_b260650b176f_7.conduct = .yes ∧ e.refutes check_b260650b176f_7.conduct = .no) ∧
    (review check_b260650b176f_7 e = absent check_b260650b176f_7.mode ↔ eligible check_b260650b176f_7 e ∧
      e.confirms check_b260650b176f_7.conduct = .no ∧ e.refutes check_b260650b176f_7.conduct = .yes) ∧
    (review check_b260650b176f_7 e = .conflict ↔ eligible check_b260650b176f_7 e ∧
      e.confirms check_b260650b176f_7.conduct = .yes ∧ e.refutes check_b260650b176f_7.conduct = .yes) :=
  outcomes check_b260650b176f_7 e
example : tests check_b260650b176f_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十条（节选）　用人单位改制、兼并、重组、分立后，原集体合同继续有效，继承其权利和义务的用人单位应当继续履行。
应为事项正反记录核对
-/
def check_b260650b176f_30 : Rule :=
  ⟨"用人单位改制、兼并、重组、分立后，原集体合同继续有效，继承其权利和义务的用人单位", .duty, "继续履行"⟩
theorem rule_b260650b176f_30 (e : Evidence) :
    (review check_b260650b176f_30 e = present check_b260650b176f_30.mode ↔ eligible check_b260650b176f_30 e ∧
      e.confirms check_b260650b176f_30.conduct = .yes ∧ e.refutes check_b260650b176f_30.conduct = .no) ∧
    (review check_b260650b176f_30 e = absent check_b260650b176f_30.mode ↔ eligible check_b260650b176f_30 e ∧
      e.confirms check_b260650b176f_30.conduct = .no ∧ e.refutes check_b260650b176f_30.conduct = .yes) ∧
    (review check_b260650b176f_30 e = .conflict ↔ eligible check_b260650b176f_30 e ∧
      e.confirms check_b260650b176f_30.conduct = .yes ∧ e.refutes check_b260650b176f_30.conduct = .yes) :=
  outcomes check_b260650b176f_30 e
example : tests check_b260650b176f_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第十一条（节选）　编制高标准农田建设规划应当结合自然资源禀赋、气候特点、地形地貌、水资源和土地利用条件等因素，根据河西及沿黄灌区、丘陵山地区、陇东旱塬区等不同区域类型，优先在永久基本农田保护区、粮食生产功能区、重要农产品生产保护区分区分类建设高标准农田。
应为事项正反记录核对
-/
def check_49d6357abb60_11 : Rule :=
  ⟨"编制高标准农田建设规划", .duty, "结合自然资源禀赋、气候特点、地形地貌、水资源和土地利用条件等因素，根据河西及沿黄灌区、丘陵山地区、陇东旱塬区等不同区域类型，优先在永久基本农田保护区、粮食生产功能区、重要农产品生产保护区分区分类建设高标准农田"⟩
theorem rule_49d6357abb60_11 (e : Evidence) :
    (review check_49d6357abb60_11 e = present check_49d6357abb60_11.mode ↔ eligible check_49d6357abb60_11 e ∧
      e.confirms check_49d6357abb60_11.conduct = .yes ∧ e.refutes check_49d6357abb60_11.conduct = .no) ∧
    (review check_49d6357abb60_11 e = absent check_49d6357abb60_11.mode ↔ eligible check_49d6357abb60_11 e ∧
      e.confirms check_49d6357abb60_11.conduct = .no ∧ e.refutes check_49d6357abb60_11.conduct = .yes) ∧
    (review check_49d6357abb60_11 e = .conflict ↔ eligible check_49d6357abb60_11 e ∧
      e.confirms check_49d6357abb60_11.conduct = .yes ∧ e.refutes check_49d6357abb60_11.conduct = .yes) :=
  outcomes check_49d6357abb60_11 e
example : tests check_49d6357abb60_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十五条（节选）　对风景名胜区造成环境污染、生态破坏等损害的行为，法律规定的机关和有关组织可以向人民法院提起环境公益诉讼。
可选事项正反记录核对
-/
def check_d24f97614274_25 : Rule :=
  ⟨"对风景名胜区造成环境污染、生态破坏等损害的行为，法律规定的机关和有关组织", .choice, "向人民法院提起环境公益诉讼"⟩
theorem rule_d24f97614274_25 (e : Evidence) :
    (review check_d24f97614274_25 e = present check_d24f97614274_25.mode ↔ eligible check_d24f97614274_25 e ∧
      e.confirms check_d24f97614274_25.conduct = .yes ∧ e.refutes check_d24f97614274_25.conduct = .no) ∧
    (review check_d24f97614274_25 e = absent check_d24f97614274_25.mode ↔ eligible check_d24f97614274_25 e ∧
      e.confirms check_d24f97614274_25.conduct = .no ∧ e.refutes check_d24f97614274_25.conduct = .yes) ∧
    (review check_d24f97614274_25 e = .conflict ↔ eligible check_d24f97614274_25 e ∧
      e.confirms check_d24f97614274_25.conduct = .yes ∧ e.refutes check_d24f97614274_25.conduct = .yes) :=
  outcomes check_d24f97614274_25 e
example : tests check_d24f97614274_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第五十五条（节选）　黄河流域县级以上人民政府应当对本行政区域河道、湖泊的排污口组织开展排查整治，明确责任主体，实施分类管理。
应为事项正反记录核对
-/
def check_480693c61ae8_55 : Rule :=
  ⟨"黄河流域县级以上人民政府", .duty, "对本行政区域河道、湖泊的排污口组织开展排查整治，明确责任主体，实施分类管理"⟩
theorem rule_480693c61ae8_55 (e : Evidence) :
    (review check_480693c61ae8_55 e = present check_480693c61ae8_55.mode ↔ eligible check_480693c61ae8_55 e ∧
      e.confirms check_480693c61ae8_55.conduct = .yes ∧ e.refutes check_480693c61ae8_55.conduct = .no) ∧
    (review check_480693c61ae8_55 e = absent check_480693c61ae8_55.mode ↔ eligible check_480693c61ae8_55 e ∧
      e.confirms check_480693c61ae8_55.conduct = .no ∧ e.refutes check_480693c61ae8_55.conduct = .yes) ∧
    (review check_480693c61ae8_55 e = .conflict ↔ eligible check_480693c61ae8_55 e ∧
      e.confirms check_480693c61ae8_55.conduct = .yes ∧ e.refutes check_480693c61ae8_55.conduct = .yes) :=
  outcomes check_480693c61ae8_55 e
example : tests check_480693c61ae8_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第五十九条（节选）　促进黄河流域高质量发展应当完整、准确、全面贯彻新发展理念，围绕建设经济繁荣的现代甘肃，加快发展方式绿色转型，以生态保护为前提优化调整区域经济和生产力布局。
应为事项正反记录核对
-/
def check_480693c61ae8_59 : Rule :=
  ⟨"促进黄河流域高质量发展", .duty, "完整、准确、全面贯彻新发展理念，围绕建设经济繁荣的现代甘肃，加快发展方式绿色转型，以生态保护为前提优化调整区域经济和生产力布局"⟩
theorem rule_480693c61ae8_59 (e : Evidence) :
    (review check_480693c61ae8_59 e = present check_480693c61ae8_59.mode ↔ eligible check_480693c61ae8_59 e ∧
      e.confirms check_480693c61ae8_59.conduct = .yes ∧ e.refutes check_480693c61ae8_59.conduct = .no) ∧
    (review check_480693c61ae8_59 e = absent check_480693c61ae8_59.mode ↔ eligible check_480693c61ae8_59 e ∧
      e.confirms check_480693c61ae8_59.conduct = .no ∧ e.refutes check_480693c61ae8_59.conduct = .yes) ∧
    (review check_480693c61ae8_59 e = .conflict ↔ eligible check_480693c61ae8_59 e ∧
      e.confirms check_480693c61ae8_59.conduct = .yes ∧ e.refutes check_480693c61ae8_59.conduct = .yes) :=
  outcomes check_480693c61ae8_59 e
example : tests check_480693c61ae8_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
