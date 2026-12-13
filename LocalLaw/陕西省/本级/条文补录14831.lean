import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第九十一条（节选）　省监察委员会、省高级人民法院、省人民检察院和各设区的市人民代表大会常务委员会认为地方政府规章同宪法、法律、行政法规或者省地方性法规相抵触的，可以向省人民代表大会常务委员会提出书面审查要求，
条件与行为同案核对
-/
def check_83bf6fcfef56_91 : Rule :=
  ⟨"省监察委员会、省高级人民法院、省人民检察院和各设区的市人民代表大会常务委员会认为地方政府规章同宪法、法律、行政法规或者省地方性法规相抵触", .condition, .option, "向省人民代表大会常务委员会提出书面审查要求"⟩
theorem rule_83bf6fcfef56_91 (e : Evidence) :
    review check_83bf6fcfef56_91 e = present check_83bf6fcfef56_91.mode ↔ matched check_83bf6fcfef56_91 e :=
  present_iff check_83bf6fcfef56_91 e
example : tests check_83bf6fcfef56_91 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第四十条（节选）　当事人对行政处分不服的，可以依法申请复核和申诉。
条件与行为同案核对
-/
def check_3a6329e2eed0_40 : Rule :=
  ⟨"当事人对行政处分不服", .condition, .option, "依法申请复核和申诉"⟩
theorem rule_3a6329e2eed0_40 (e : Evidence) :
    review check_3a6329e2eed0_40 e = present check_3a6329e2eed0_40.mode ↔ matched check_3a6329e2eed0_40 e :=
  present_iff check_3a6329e2eed0_40 e
example : tests check_3a6329e2eed0_40 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
