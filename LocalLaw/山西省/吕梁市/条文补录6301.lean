import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第七条（节选）　因特殊情况需要挖掘的，应当按照管理权限经市或者县（市、区）人民政府批准。
明示办理依据核对
-/
def check_05e8330a2d58_7 : Rule :=
  ⟨"因特殊情况需要挖掘的，应当", false, "按照管理权限", "经市或者县（市、区）人民政府批准", .power, false⟩
theorem rule_05e8330a2d58_7 (e : Evidence) :
    review check_05e8330a2d58_7 e = .met ↔ observed check_05e8330a2d58_7 e :=
  met_iff check_05e8330a2d58_7 e
example : tests check_05e8330a2d58_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十三条（节选）　建设单位选用的热计量装置、供热系统调控装置应当依照有关规定检定合格后方可安装使用，
明示办理依据核对
-/
def check_a3c4bd92e616_13 : Rule :=
  ⟨"建设单位选用的热计量装置、供热系统调控装置应当", false, "依照有关规定", "检定合格后方可安装使用", .rules, false⟩
theorem rule_a3c4bd92e616_13 (e : Evidence) :
    review check_a3c4bd92e616_13 e = .met ↔ observed check_a3c4bd92e616_13 e :=
  met_iff check_a3c4bd92e616_13 e
example : tests check_a3c4bd92e616_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
