import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第三十一条（节选）　城镇范围内从事餐饮服务的单位和个人应当使用清洁能源；排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，保证油烟达标排放。
义务和义务分句分别核对
-/
def check_925c3ed63582_31 : Rule :=
  ⟨⟨"城镇范围内从事餐饮服务的单位和个人", .duty, "使用清洁能源"⟩, ⟨"排放油烟的餐饮服务业经营者", .duty, "安装油烟净化设施并保持正常使用，保证油烟达标排放"⟩⟩
theorem rule_925c3ed63582_31 (a b : Evidence) :
    verified check_925c3ed63582_31.first a (review check_925c3ed63582_31 a b).1 ∧
    verified check_925c3ed63582_31.second b (review check_925c3ed63582_31 a b).2 :=
  verified_pair check_925c3ed63582_31 a b
example : tests check_925c3ed63582_31 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
