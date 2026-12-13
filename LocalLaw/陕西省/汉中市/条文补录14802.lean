import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第七十八条（节选）　市监察委员会、市中级人民法院、市人民检察院和县（区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省地方性法规和市地方性法规相抵触的，可以向市人民代表大会常务委员会书面提出书面审查要求，
条件与行为同案核对
-/
def check_38e1a8e9af7a_78 : Rule :=
  ⟨"市监察委员会、市中级人民法院、市人民检察院和县（区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规、省地方性法规和市地方性法规相抵触", .condition, .option, "向市人民代表大会常务委员会书面提出书面审查要求"⟩
theorem rule_38e1a8e9af7a_78 (e : Evidence) :
    review check_38e1a8e9af7a_78 e = present check_38e1a8e9af7a_78.mode ↔ matched check_38e1a8e9af7a_78 e :=
  present_iff check_38e1a8e9af7a_78 e
example : tests check_38e1a8e9af7a_78 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
