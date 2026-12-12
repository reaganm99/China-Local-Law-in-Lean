import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十六条（节选）　出现破损、沉降、凸起、缺失或者其他安全隐患的，所有权人或者管理维护单位应当按照规定设置警示标志，
明示办理依据核对
-/
def check_76ff025e8a28_16 : Rule :=
  ⟨"出现破损、沉降、凸起、缺失或者其他安全隐患的，所有权人或者管理维护单位应当", false, "按照规定", "设置警示标志", .rules, false⟩
theorem rule_76ff025e8a28_16 (e : Evidence) :
    review check_76ff025e8a28_16 e = .met ↔ observed check_76ff025e8a28_16 e :=
  met_iff check_76ff025e8a28_16 e
example : tests check_76ff025e8a28_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
