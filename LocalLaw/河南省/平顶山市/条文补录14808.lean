import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三十二条（节选）　市、县（市）、区人民政府应当每年向同级人民代表大会常务委员会报告优化营商环境工作，人大常委会可以通过听取专项工作报告、执法检查、询问、质询或者代表视察等方式，对优化营商环境工作进行监督。
义务和选项分句分别核对
-/
def check_06d138934ef5_32 : Rule :=
  ⟨⟨"市、县（市）、区人民政府", .duty, "每年向同级人民代表大会常务委员会报告优化营商环境工作"⟩, ⟨"人大常委会", .option, "通过听取专项工作报告、执法检查、询问、质询或者代表视察等方式，对优化营商环境工作进行监督"⟩⟩
theorem rule_06d138934ef5_32 (a b : Evidence) :
    verified check_06d138934ef5_32.first a (review check_06d138934ef5_32 a b).1 ∧
    verified check_06d138934ef5_32.second b (review check_06d138934ef5_32 a b).2 :=
  verified_pair check_06d138934ef5_32 a b
example : tests check_06d138934ef5_32 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十二条（节选）　汝瓷原材料资源开采应当严格执行开采利用计划，禁止超量开采和破坏性开采。
义务和禁令分句分别核对
-/
def check_501c16c9925d_32 : Rule :=
  ⟨⟨"汝瓷原材料资源开采", .duty, "严格执行开采利用计划"⟩, ⟨"", .ban, "超量开采和破坏性开采"⟩⟩
theorem rule_501c16c9925d_32 (a b : Evidence) :
    verified check_501c16c9925d_32.first a (review check_501c16c9925d_32 a b).1 ∧
    verified check_501c16c9925d_32.second b (review check_501c16c9925d_32 a b).2 :=
  verified_pair check_501c16c9925d_32 a b
example : tests check_501c16c9925d_32 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
