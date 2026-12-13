import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第二十五条（节选）　机动车、非机动车应当在划定的地点停放，排列整齐，不得影响市容和通行。
义务和禁令分句分别核对
-/
def check_2e08932e9c88_25 : Rule :=
  ⟨⟨"机动车、非机动车", .duty, "在划定的地点停放，排列整齐"⟩, ⟨"", .ban, "影响市容和通行"⟩⟩
theorem rule_2e08932e9c88_25 (a b : Evidence) :
    verified check_2e08932e9c88_25.first a (review check_2e08932e9c88_25 a b).1 ∧
    verified check_2e08932e9c88_25.second b (review check_2e08932e9c88_25 a b).2 :=
  verified_pair check_2e08932e9c88_25 a b
example : tests check_2e08932e9c88_25 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当组织和指导村民委员会、居民委员会开展饮用水水源保护巡查工作，发现问题，应当及时采取有效措施并向有关主管部门报告。
义务和义务分句分别核对
-/
def check_0d6822fc71dd_33 : Rule :=
  ⟨⟨"乡（镇）人民政府、街道办事处", .duty, "组织和指导村民委员会、居民委员会开展饮用水水源保护巡查工作，发现问题"⟩, ⟨"", .duty, "及时采取有效措施并向有关主管部门报告"⟩⟩
theorem rule_0d6822fc71dd_33 (a b : Evidence) :
    verified check_0d6822fc71dd_33.first a (review check_0d6822fc71dd_33 a b).1 ∧
    verified check_0d6822fc71dd_33.second b (review check_0d6822fc71dd_33 a b).2 :=
  verified_pair check_0d6822fc71dd_33 a b
example : tests check_0d6822fc71dd_33 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
