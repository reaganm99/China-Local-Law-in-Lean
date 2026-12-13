import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第十二条（节选）　企业可以从事本企业生产用原材料、零配件和自用的设备、办公用品、交通工具的进口和产品的出口，可以直接对外承接与生产相关的加工业务。
选项和选项分句分别核对
-/
def check_de36b2fe3259_12 : Rule :=
  ⟨⟨"企业", .option, "从事本企业生产用原材料、零配件和自用的设备、办公用品、交通工具的进口和产品的出口"⟩, ⟨"", .option, "直接对外承接与生产相关的加工业务"⟩⟩
theorem rule_de36b2fe3259_12 (a b : Evidence) :
    verified check_de36b2fe3259_12.first a (review check_de36b2fe3259_12 a b).1 ∧
    verified check_de36b2fe3259_12.second b (review check_de36b2fe3259_12 a b).2 :=
  verified_pair check_de36b2fe3259_12 a b
example : tests check_de36b2fe3259_12 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第三十一条（节选）　国家法律、法规禁止进出境的物品，不得运输或携带进出保税区。
禁令和禁令分句分别核对
-/
def check_de36b2fe3259_31 : Rule :=
  ⟨⟨"国家法律、法规", .ban, "进出境的物品"⟩, ⟨"", .ban, "运输或携带进出保税区"⟩⟩
theorem rule_de36b2fe3259_31 (a b : Evidence) :
    verified check_de36b2fe3259_31.first a (review check_de36b2fe3259_31 a b).1 ∧
    verified check_de36b2fe3259_31.second b (review check_de36b2fe3259_31 a b).2 :=
  verified_pair check_de36b2fe3259_31 a b
example : tests check_de36b2fe3259_31 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第十八条（节选）　承办单位对代表建议、批评和意见应当进行分析，拟定办理工作方案；对代表建议、批评和意见中提出的主要问题或者同类问题，应当统一研究办理措施。
义务和义务分句分别核对
-/
def check_a35e949f4005_18 : Rule :=
  ⟨⟨"承办单位对代表建议、批评和意见", .duty, "进行分析，拟定办理工作方案"⟩, ⟨"对代表建议、批评和意见中提出的主要问题或者同类问题，", .duty, "统一研究办理措施"⟩⟩
theorem rule_a35e949f4005_18 (a b : Evidence) :
    verified check_a35e949f4005_18.first a (review check_a35e949f4005_18 a b).1 ∧
    verified check_a35e949f4005_18.second b (review check_a35e949f4005_18 a b).2 :=
  verified_pair check_a35e949f4005_18 a b
example : tests check_a35e949f4005_18 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第二十二条（节选）　常务委员会决定提请市人民代表大会会议审议的法规案，应当在会议举行前将法规草案及其说明、主要立法参阅资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。
义务和选项分句分别核对
-/
def check_9a18f0e06cd7_22 : Rule :=
  ⟨⟨"常务委员会决定提请市人民代表大会会议审议的法规案，", .duty, "在会议举行前将法规草案及其说明、主要立法参阅资料发给代表"⟩, ⟨"并", .option, "适时组织代表研读讨论，征求代表的意见"⟩⟩
theorem rule_9a18f0e06cd7_22 (a b : Evidence) :
    verified check_9a18f0e06cd7_22.first a (review check_9a18f0e06cd7_22 a b).1 ∧
    verified check_9a18f0e06cd7_22.second b (review check_9a18f0e06cd7_22 a b).2 :=
  verified_pair check_9a18f0e06cd7_22 a b
example : tests check_9a18f0e06cd7_22 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十二条（节选）　对垃圾、粪便应当逐步做到无害化处理和综合利用；垃圾和未经化粪处理的粪便，不得倒入或者排入下水道。
义务和禁令分句分别核对
-/
def check_37220ab34002_22 : Rule :=
  ⟨⟨"对垃圾、粪便", .duty, "逐步做到无害化处理和综合利用"⟩, ⟨"垃圾和未经化粪处理的粪便，", .ban, "倒入或者排入下水道"⟩⟩
theorem rule_37220ab34002_22 (a b : Evidence) :
    verified check_37220ab34002_22.first a (review check_37220ab34002_22 a b).1 ∧
    verified check_37220ab34002_22.second b (review check_37220ab34002_22 a b).2 :=
  verified_pair check_37220ab34002_22 a b
example : tests check_37220ab34002_22 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
