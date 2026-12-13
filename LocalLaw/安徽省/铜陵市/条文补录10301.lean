import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第七条（节选）　居民委员会、村民委员会应当收集本区域内与养犬相关的信息，协助做好养犬管理工作，可以组织制定文明养犬规约，督促养犬人依法养犬、文明养犬，依法调解因养犬引起的纠纷。
义务和选项分句分别核对
-/
def check_50f446337642_7 : Rule :=
  ⟨⟨"居民委员会、村民委员会", .duty, "收集本区域内与养犬相关的信息，协助做好养犬管理工作"⟩, ⟨"", .option, "组织制定文明养犬规约，督促养犬人依法养犬、文明养犬，依法调解因养犬引起的纠纷"⟩⟩
theorem rule_50f446337642_7 (a b : Evidence) :
    verified check_50f446337642_7.first a (review check_50f446337642_7 a b).1 ∧
    verified check_50f446337642_7.second b (review check_50f446337642_7 a b).2 :=
  verified_pair check_50f446337642_7 a b
example : tests check_50f446337642_7 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《铜陵市扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d940d255e6b
原文节选
第十七条（节选）　（三）拆除工程产生的建筑垃圾应当及时清运至指定场所进行处置；在场地内堆存的，应当有效覆盖。
义务和义务分句分别核对
-/
def check_94eb813a40e6_17 : Rule :=
  ⟨⟨"（三）拆除工程产生的建筑垃圾", .duty, "及时清运至指定场所进行处置"⟩, ⟨"在场地内堆存的，", .duty, "有效覆盖"⟩⟩
theorem rule_94eb813a40e6_17 (a b : Evidence) :
    verified check_94eb813a40e6_17.first a (review check_94eb813a40e6_17 a b).1 ∧
    verified check_94eb813a40e6_17.second b (review check_94eb813a40e6_17 a b).2 :=
  verified_pair check_94eb813a40e6_17 a b
example : tests check_94eb813a40e6_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
