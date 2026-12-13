import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十六条（节选）　逾期不拆除的，可以依法强制拆除，
条件与行为同案核对
-/
def check_d1ff492bedb4_36 : Rule :=
  ⟨"逾期不拆除", .condition, .option, "依法强制拆除"⟩
theorem rule_d1ff492bedb4_36 (e : Evidence) :
    review check_d1ff492bedb4_36 e = present check_d1ff492bedb4_36.mode ↔ matched check_d1ff492bedb4_36 e :=
  present_iff check_d1ff492bedb4_36 e
example : tests check_d1ff492bedb4_36 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第二十条（节选）　农村集体经济组织进行年终收益分配时，必须结清全年的收入和支出，
参照事件与行动次序核对
-/
def check_bf2ee9bb75b2_20 : Rule :=
  ⟨"农村集体经济组织进行年终收益分配", .during, .duty, "结清全年的收入和支出"⟩
theorem rule_bf2ee9bb75b2_20 (e : Evidence) :
    review check_bf2ee9bb75b2_20 e = present check_bf2ee9bb75b2_20.mode ↔ matched check_bf2ee9bb75b2_20 e :=
  present_iff check_bf2ee9bb75b2_20 e
example : tests check_bf2ee9bb75b2_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第七条（节选）　有关行政机关审批、办理台湾同胞投资事项时，应当提高效率，
参照事件与行动次序核对
-/
def check_fad502b8d07c_7 : Rule :=
  ⟨"有关行政机关审批、办理台湾同胞投资事项", .during, .duty, "提高效率"⟩
theorem rule_fad502b8d07c_7 (e : Evidence) :
    review check_fad502b8d07c_7 e = present check_fad502b8d07c_7.mode ↔ matched check_fad502b8d07c_7 e :=
  present_iff check_fad502b8d07c_7 e
example : tests check_fad502b8d07c_7 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第四十条（节选）　提出质询案的常务委员会组成人员的过半数对答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_7398f4c8ec8c_40 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对答复不满意", .condition, .option, "提出要求"⟩
theorem rule_7398f4c8ec8c_40 (e : Evidence) :
    review check_7398f4c8ec8c_40 e = present check_7398f4c8ec8c_40.mode ↔ matched check_7398f4c8ec8c_40 e :=
  present_iff check_7398f4c8ec8c_40 e
example : tests check_7398f4c8ec8c_40 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第二十九条（节选）　因故不能填写选票的，可以委托候选人以外的其他人代写，
条件与行为同案核对
-/
def check_a588f2b4c5d3_29 : Rule :=
  ⟨"因故不能填写选票", .condition, .option, "委托候选人以外的其他人代写"⟩
theorem rule_a588f2b4c5d3_29 (e : Evidence) :
    review check_a588f2b4c5d3_29 e = present check_a588f2b4c5d3_29.mode ↔ matched check_a588f2b4c5d3_29 e :=
  present_iff check_a588f2b4c5d3_29 e
example : tests check_a588f2b4c5d3_29 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十一条（节选）　个人自用采挖砂、石、粘土矿产的，可以不办理采矿许可证。
条件与行为同案核对
-/
def check_5816917c217b_11 : Rule :=
  ⟨"个人自用采挖砂、石、粘土矿产", .condition, .option, "不办理采矿许可证"⟩
theorem rule_5816917c217b_11 (e : Evidence) :
    review check_5816917c217b_11 e = present check_5816917c217b_11.mode ↔ matched check_5816917c217b_11 e :=
  present_iff check_5816917c217b_11 e
example : tests check_5816917c217b_11 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第三十一条（节选）　各部门及其所属单位在资产清查中发现账实不符、账账不符的，应当查明原因予以说明，
条件与行为同案核对
-/
def check_c95021a4b8fc_31 : Rule :=
  ⟨"各部门及其所属单位在资产清查中发现账实不符、账账不符", .condition, .duty, "查明原因予以说明"⟩
theorem rule_c95021a4b8fc_31 (e : Evidence) :
    review check_c95021a4b8fc_31 e = present check_c95021a4b8fc_31.mode ↔ matched check_c95021a4b8fc_31 e :=
  present_iff check_c95021a4b8fc_31 e
example : tests check_c95021a4b8fc_31 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第六十五条（节选）　当事人拒绝签字或者其他特殊原因不能签字，且无第三方人员证明的，应当注明原因，
条件与行为同案核对
-/
def check_73230c315ebb_65 : Rule :=
  ⟨"当事人拒绝签字或者其他特殊原因不能签字，且无第三方人员证明", .condition, .duty, "注明原因"⟩
theorem rule_73230c315ebb_65 (e : Evidence) :
    review check_73230c315ebb_65 e = present check_73230c315ebb_65.mode ↔ matched check_73230c315ebb_65 e :=
  present_iff check_73230c315ebb_65 e
example : tests check_73230c315ebb_65 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
