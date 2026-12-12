import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十五条（节选）　属于文物保护单位或者烈士纪念设施的革命遗址遗迹，应当依法划定保护范围、建设控制地带，并采取相应的保护措施。
同案两步履行核对
-/
def check_11cf1ac2f1c6_15 : Rule :=
  ⟨"属于文物保护单位或者烈士纪念设施的革命遗址遗迹，应当", "依法划定保护范围、建设控制地带", "并", "采取相应的保护措施", .must⟩
theorem rule_11cf1ac2f1c6_15 (e : Evidence) :
    review check_11cf1ac2f1c6_15 e = .met ↔ complete check_11cf1ac2f1c6_15 e :=
  met_iff check_11cf1ac2f1c6_15 e
example : tests check_11cf1ac2f1c6_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文节选
第九条（节选）　各级人民政府提出饮用水水源准保护区划定方案的，应当按照本条例第八条的规定报经批准，并向社会公告。
同案两步履行核对
-/
def check_6db625576631_9 : Rule :=
  ⟨"各级人民政府提出饮用水水源准保护区划定方案的，应当", "按照本条例第八条的规定报经批准", "并", "向社会公告", .must⟩
theorem rule_6db625576631_9 (e : Evidence) :
    review check_6db625576631_9 e = .met ↔ complete check_6db625576631_9 e :=
  met_iff check_6db625576631_9 e
example : tests check_6db625576631_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
