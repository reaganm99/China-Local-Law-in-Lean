import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c
原文节选
第十四条（节选）　公共绿地的主要树种与植被不得随意更换；确需更换的，县（市）城市绿化、林业和草原或者自然资源主管部门应当组织论证，并向社会公布论证结果。
禁令和义务分句分别核对
-/
def check_8b92641bdabe_14 : Rule :=
  ⟨⟨"公共绿地的主要树种与植被", .ban, "随意更换"⟩, ⟨"确需更换的，县（市）城市绿化、林业和草原或者自然资源主管部门", .duty, "组织论证，并向社会公布论证结果"⟩⟩
theorem rule_8b92641bdabe_14 (a b : Evidence) :
    verified check_8b92641bdabe_14.first a (review check_8b92641bdabe_14 a b).1 ∧
    verified check_8b92641bdabe_14.second b (review check_8b92641bdabe_14 a b).2 :=
  verified_pair check_8b92641bdabe_14 a b
example : tests check_8b92641bdabe_14 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第二十六条（节选）　县级以上林业和草原主管部门应当加强野生植物资源的开发管理，划定禁采区、休养区和准采区，规范采挖方式，禁止乱采乱挖。
义务和禁令分句分别核对
-/
def check_b9019dab9155_26 : Rule :=
  ⟨⟨"县级以上林业和草原主管部门", .duty, "加强野生植物资源的开发管理，划定禁采区、休养区和准采区，规范采挖方式"⟩, ⟨"", .ban, "乱采乱挖"⟩⟩
theorem rule_b9019dab9155_26 (a b : Evidence) :
    verified check_b9019dab9155_26.first a (review check_b9019dab9155_26 a b).1 ∧
    verified check_b9019dab9155_26.second b (review check_b9019dab9155_26 a b).2 :=
  verified_pair check_b9019dab9155_26 a b
example : tests check_b9019dab9155_26 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《库鲁斯台草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
原文节选
第十九条（节选）　进入库鲁斯台草原的机动车辆，应当在道路上行驶，不得驶入草原，碾压植被。
义务和禁令分句分别核对
-/
def check_29e59cab8284_19 : Rule :=
  ⟨⟨"进入库鲁斯台草原的机动车辆，", .duty, "在道路上行驶"⟩, ⟨"", .ban, "驶入草原，碾压植被"⟩⟩
theorem rule_29e59cab8284_19 (a b : Evidence) :
    verified check_29e59cab8284_19.first a (review check_29e59cab8284_19 a b).1 ∧
    verified check_29e59cab8284_19.second b (review check_29e59cab8284_19 a b).2 :=
  verified_pair check_29e59cab8284_19 a b
example : tests check_29e59cab8284_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
