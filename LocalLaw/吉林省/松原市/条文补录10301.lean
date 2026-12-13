import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第十四条（节选）　农村人居环境治理基础设施应当根据需要合理布局，可以跨区域共建共享，避免重复建设，降低成本。
义务和选项分句分别核对
-/
def check_9ba7285563b9_14 : Rule :=
  ⟨⟨"农村人居环境治理基础设施", .duty, "根据需要合理布局"⟩, ⟨"", .option, "跨区域共建共享，避免重复建设，降低成本"⟩⟩
theorem rule_9ba7285563b9_14 (a b : Evidence) :
    verified check_9ba7285563b9_14.first a (review check_9ba7285563b9_14 a b).1 ∧
    verified check_9ba7285563b9_14.second b (review check_9ba7285563b9_14 a b).2 :=
  verified_pair check_9ba7285563b9_14 a b
example : tests check_9ba7285563b9_14 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第十七条（节选）　任何单位和个人不得在城市道路两侧和园林绿地挖掘、取土、耕种，禁止人为破坏损毁街路两侧花草树木或街区景观设施。
禁令和禁令分句分别核对
-/
def check_aa906319a45d_17 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "在城市道路两侧和园林绿地挖掘、取土、耕种"⟩, ⟨"", .ban, "人为破坏损毁街路两侧花草树木或街区景观设施"⟩⟩
theorem rule_aa906319a45d_17 (a b : Evidence) :
    verified check_aa906319a45d_17.first a (review check_aa906319a45d_17 a b).1 ∧
    verified check_aa906319a45d_17.second b (review check_aa906319a45d_17 a b).2 :=
  verified_pair check_aa906319a45d_17 a b
example : tests check_aa906319a45d_17 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当组织和指导村（居）民委员会开展农村饮用水水源的巡查，发现问题，应当及时采取措施并向有关主管部门报告。
义务和义务分句分别核对
-/
def check_b01c60b5529a_32 : Rule :=
  ⟨⟨"乡（镇）人民政府、街道办事处", .duty, "组织和指导村（居）民委员会开展农村饮用水水源的巡查，发现问题"⟩, ⟨"", .duty, "及时采取措施并向有关主管部门报告"⟩⟩
theorem rule_b01c60b5529a_32 (a b : Evidence) :
    verified check_b01c60b5529a_32.first a (review check_b01c60b5529a_32 a b).1 ∧
    verified check_b01c60b5529a_32.second b (review check_b01c60b5529a_32 a b).2 :=
  verified_pair check_b01c60b5529a_32 a b
example : tests check_b01c60b5529a_32 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
