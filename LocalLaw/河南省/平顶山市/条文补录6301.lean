import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第十六条（节选）　城市公共汽车客运设施应当按照规定定期检查、养护和维修，
明示办理依据核对
-/
def check_010104d99d63_16 : Rule :=
  ⟨"城市公共汽车客运设施应当", false, "按照规定", "定期检查、养护和维修", .rules, false⟩
theorem rule_010104d99d63_16 (e : Evidence) :
    review check_010104d99d63_16 e = .met ↔ observed check_010104d99d63_16 e :=
  met_iff check_010104d99d63_16 e
example : tests check_010104d99d63_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十七条（节选）　市、县（市）、石龙区城市市容和环境卫生行政主管部门应当按照职责，根据城市市容和环境卫生专项规划，
明示办理依据核对
-/
def check_f98936faa82b_27 : Rule :=
  ⟨"市、县（市）、石龙区城市市容和环境卫生行政主管部门应当", false, "按照职责", "根据城市市容和环境卫生专项规划", .division, false⟩
theorem rule_f98936faa82b_27 (e : Evidence) :
    review check_f98936faa82b_27 e = .met ↔ observed check_f98936faa82b_27 e :=
  met_iff check_f98936faa82b_27 e
example : tests check_f98936faa82b_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
