import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第二十八条（节选）　城市道路或者住宅小区公共区域，不得搭设灵棚、停放遗体，不得吹奏丧事鼓乐、焚烧祭品、抛撒冥纸影响公共秩序和居民正常生活。
禁令和禁令分句分别核对
-/
def check_86381279d0c8_28 : Rule :=
  ⟨⟨"城市道路或者住宅小区公共区域，", .ban, "搭设灵棚、停放遗体"⟩, ⟨"", .ban, "吹奏丧事鼓乐、焚烧祭品、抛撒冥纸影响公共秩序和居民正常生活"⟩⟩
theorem rule_86381279d0c8_28 (a b : Evidence) :
    verified check_86381279d0c8_28.first a (review check_86381279d0c8_28 a b).1 ∧
    verified check_86381279d0c8_28.second b (review check_86381279d0c8_28 a b).2 :=
  verified_pair check_86381279d0c8_28 a b
example : tests check_86381279d0c8_28 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
