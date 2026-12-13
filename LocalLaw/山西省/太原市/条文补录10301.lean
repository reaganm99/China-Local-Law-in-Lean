import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十二条（节选）　禁止犬只进入的场所，应当设置禁入标识。
禁令和义务分句分别核对
-/
def check_8d9d6755b5dc_22 : Rule :=
  ⟨⟨"", .ban, "犬只进入的场所"⟩, ⟨"", .duty, "设置禁入标识"⟩⟩
theorem rule_8d9d6755b5dc_22 (a b : Evidence) :
    verified check_8d9d6755b5dc_22.first a (review check_8d9d6755b5dc_22 a b).1 ∧
    verified check_8d9d6755b5dc_22.second b (review check_8d9d6755b5dc_22 a b).2 :=
  verified_pair check_8d9d6755b5dc_22 a b
example : tests check_8d9d6755b5dc_22 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十八条（节选）　销售者应当遵守法律、法规，诚信经营，公平交易，禁止恶意竞价销售。
义务和禁令分句分别核对
-/
def check_fa05841297a5_18 : Rule :=
  ⟨⟨"销售者", .duty, "遵守法律、法规，诚信经营，公平交易"⟩, ⟨"", .ban, "恶意竞价销售"⟩⟩
theorem rule_fa05841297a5_18 (a b : Evidence) :
    verified check_fa05841297a5_18.first a (review check_fa05841297a5_18 a b).1 ∧
    verified check_fa05841297a5_18.second b (review check_fa05841297a5_18 a b).2 :=
  verified_pair check_fa05841297a5_18 a b
example : tests check_fa05841297a5_18 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十二条（节选）　各级财政用于天然林保护的专项资金，必须专款专用，任何单位和个人不得挪用、挤占。
义务和禁令分句分别核对
-/
def check_66330a78c297_22 : Rule :=
  ⟨⟨"各级财政用于天然林保护的专项资金，", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "挪用、挤占"⟩⟩
theorem rule_66330a78c297_22 (a b : Evidence) :
    verified check_66330a78c297_22.first a (review check_66330a78c297_22 a b).1 ∧
    verified check_66330a78c297_22.second b (review check_66330a78c297_22 a b).2 :=
  verified_pair check_66330a78c297_22 a b
example : tests check_66330a78c297_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第三十三条（节选）　客运出租汽车管理机构执法人员可以在客流集散地、出租汽车停车场及停靠站点实施检查，必要时可以在道路上实施检查。
选项和选项分句分别核对
-/
def check_3d90e3285a65_33 : Rule :=
  ⟨⟨"客运出租汽车管理机构执法人员", .option, "在客流集散地、出租汽车停车场及停靠站点实施检查"⟩, ⟨"必要时", .option, "在道路上实施检查"⟩⟩
theorem rule_3d90e3285a65_33 (a b : Evidence) :
    verified check_3d90e3285a65_33.first a (review check_3d90e3285a65_33 a b).1 ∧
    verified check_3d90e3285a65_33.second b (review check_3d90e3285a65_33 a b).2 :=
  verified_pair check_3d90e3285a65_33 a b
example : tests check_3d90e3285a65_33 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
