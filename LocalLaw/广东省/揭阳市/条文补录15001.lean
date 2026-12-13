import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第十八条（节选）　废弃沙发、衣柜、床等体积大、整体性强而需要拆分再处理的大件垃圾和居民家庭装修废弃物，应当按照分类规定预约环境卫生作业单位或者再生资源回收经营者上门收集，或者临时投放到分类投放管理责任人指定的地点，不得擅自投放至垃圾收集点或者收集容器内。
义务和禁令分句分别核对
-/
def check_f77949ce1559_18 : Rule :=
  ⟨⟨"废弃沙发、衣柜、床等体积大、整体性强而需要拆分再处理的大件垃圾和居民家庭装修废弃物，", .duty, "按照分类规定预约环境卫生作业单位或者再生资源回收经营者上门收集，或者临时投放到分类投放管理责任人指定的地点"⟩, ⟨"", .ban, "擅自投放至垃圾收集点或者收集容器内"⟩⟩
theorem rule_f77949ce1559_18 (a b : Evidence) :
    verified check_f77949ce1559_18.first a (review check_f77949ce1559_18 a b).1 ∧
    verified check_f77949ce1559_18.second b (review check_f77949ce1559_18 a b).2 :=
  verified_pair check_f77949ce1559_18 a b
example : tests check_f77949ce1559_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
