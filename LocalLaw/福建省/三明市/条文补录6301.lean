import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十条（节选）　限时经营的便民临时市场开办者或者管理者应当按照规定配置垃圾收集容器，
明示办理依据核对
-/
def check_54cd20e80166_30 : Rule :=
  ⟨"限时经营的便民临时市场开办者或者管理者应当", false, "按照规定", "配置垃圾收集容器", .rules, false⟩
theorem rule_54cd20e80166_30 (e : Evidence) :
    review check_54cd20e80166_30 e = .met ↔ observed check_54cd20e80166_30 e :=
  met_iff check_54cd20e80166_30 e
example : tests check_54cd20e80166_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
