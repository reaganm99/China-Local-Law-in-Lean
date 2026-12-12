import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第二十三条（节选）　因特殊情况需要临摹、复制、拓印固原北朝隋唐墓地出土文物，应当依照法定程序审批，
明示办理依据核对
-/
def check_0562b9d3673a_23 : Rule :=
  ⟨"因特殊情况需要临摹、复制、拓印固原北朝隋唐墓地出土文物，应当", false, "依照法定程序", "审批", .process, false⟩
theorem rule_0562b9d3673a_23 (e : Evidence) :
    review check_0562b9d3673a_23 e = .met ↔ observed check_0562b9d3673a_23 e :=
  met_iff check_0562b9d3673a_23 e
example : tests check_0562b9d3673a_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第七条（节选）　新闻媒体应当按照规定刊播公益广告，
明示办理依据核对
-/
def check_17f1a77338db_7 : Rule :=
  ⟨"新闻媒体应当", false, "按照规定", "刊播公益广告", .rules, false⟩
theorem rule_17f1a77338db_7 (e : Evidence) :
    review check_17f1a77338db_7 e = .met ↔ observed check_17f1a77338db_7 e :=
  met_iff check_17f1a77338db_7 e
example : tests check_17f1a77338db_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
