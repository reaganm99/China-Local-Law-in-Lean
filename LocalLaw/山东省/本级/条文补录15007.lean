import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十五条（节选）　复制、删除、修改或者对外公开社区矫正信息管理平台上的数据信息，应当按照规定履行审批手续；经批准获取相关数据信息的，应当按照规定的目的和范围使用。
义务和义务分句分别核对
-/
def check_510e976a94a3_45 : Rule :=
  ⟨⟨"复制、删除、修改或者对外公开社区矫正信息管理平台上的数据信息，", .duty, "按照规定履行审批手续"⟩, ⟨"经批准获取相关数据信息的，", .duty, "按照规定的目的和范围使用"⟩⟩
theorem rule_510e976a94a3_45 (a b : Evidence) :
    verified check_510e976a94a3_45.first a (review check_510e976a94a3_45 a b).1 ∧
    verified check_510e976a94a3_45.second b (review check_510e976a94a3_45 a b).2 :=
  verified_pair check_510e976a94a3_45 a b
example : tests check_510e976a94a3_45 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
