import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《甘肃省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dd22beec5934
原文节选
第八条（节选）　省人大常委会审议人事任免案时，应当充分发扬民主，
参照事件与行动次序核对
-/
def check_ca15c11ff6fa_8 : Rule :=
  ⟨"省人大常委会审议人事任免案", .during, .duty, "充分发扬民主"⟩
theorem rule_ca15c11ff6fa_8 (e : Evidence) :
    review check_ca15c11ff6fa_8 e = present check_ca15c11ff6fa_8.mode ↔ matched check_ca15c11ff6fa_8 e :=
  present_iff check_ca15c11ff6fa_8 e
example : tests check_ca15c11ff6fa_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十二条（节选）　提质询案的代表对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_12b985e4e692_52 : Rule :=
  ⟨"提质询案的代表对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_12b985e4e692_52 (e : Evidence) :
    review check_12b985e4e692_52 e = present check_12b985e4e692_52.mode ↔ matched check_12b985e4e692_52 e :=
  present_iff check_12b985e4e692_52 e
example : tests check_12b985e4e692_52 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第二十六条（节选）　因特殊情况需要调整公共体育场地设施用地的，应当先确定新的用地，
条件与行为同案核对
-/
def check_646e60b1800d_26 : Rule :=
  ⟨"因特殊情况需要调整公共体育场地设施用地", .condition, .duty, "先确定新的用地"⟩
theorem rule_646e60b1800d_26 (e : Evidence) :
    review check_646e60b1800d_26 e = present check_646e60b1800d_26.mode ↔ matched check_646e60b1800d_26 e :=
  present_iff check_646e60b1800d_26 e
example : tests check_646e60b1800d_26 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十三条（节选）　建设单位进行城镇改造、道路改扩建、基础设施建设时，应当尽量避开广播电视设施，
参照事件与行动次序核对
-/
def check_f2d1f22e0c42_13 : Rule :=
  ⟨"建设单位进行城镇改造、道路改扩建、基础设施建设", .during, .duty, "尽量避开广播电视设施"⟩
theorem rule_f2d1f22e0c42_13 (e : Evidence) :
    review check_f2d1f22e0c42_13 e = present check_f2d1f22e0c42_13.mode ↔ matched check_f2d1f22e0c42_13 e :=
  present_iff check_f2d1f22e0c42_13 e
example : tests check_f2d1f22e0c42_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十五条（节选）　流域内不同行政区域发生水事纠纷的，应当协商处理，
条件与行为同案核对
-/
def check_ae6cbba6408a_35 : Rule :=
  ⟨"流域内不同行政区域发生水事纠纷", .condition, .duty, "协商处理"⟩
theorem rule_ae6cbba6408a_35 (e : Evidence) :
    review check_ae6cbba6408a_35 e = present check_ae6cbba6408a_35.mode ↔ matched check_ae6cbba6408a_35 e :=
  present_iff check_ae6cbba6408a_35 e
example : tests check_ae6cbba6408a_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
