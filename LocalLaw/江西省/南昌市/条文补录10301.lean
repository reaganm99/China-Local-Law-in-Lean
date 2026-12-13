import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第四十三条（节选）　选举省人民代表大会代表时，各政党、各人民团体可以联名或者单独推荐代表候选人，代表10人以上联名，也可以推荐代表候选人。
选项和选项分句分别核对
-/
def check_04048ecbfdd0_43 : Rule :=
  ⟨⟨"选举省人民代表大会代表时，各政党、各人民团体", .option, "联名或者单独推荐代表候选人，代表10人以上联名"⟩, ⟨"也", .option, "推荐代表候选人"⟩⟩
theorem rule_04048ecbfdd0_43 (a b : Evidence) :
    verified check_04048ecbfdd0_43.first a (review check_04048ecbfdd0_43 a b).1 ∧
    verified check_04048ecbfdd0_43.second b (review check_04048ecbfdd0_43 a b).2 :=
  verified_pair check_04048ecbfdd0_43 a b
example : tests check_04048ecbfdd0_43 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三十条（节选）　禁止携带犬只进入的区域，应当设置明显的禁入标志。
禁令和义务分句分别核对
-/
def check_9646b249413f_30 : Rule :=
  ⟨⟨"", .ban, "携带犬只进入的区域"⟩, ⟨"", .duty, "设置明显的禁入标志"⟩⟩
theorem rule_9646b249413f_30 (a b : Evidence) :
    verified check_9646b249413f_30.first a (review check_9646b249413f_30 a b).1 ∧
    verified check_9646b249413f_30.second b (review check_9646b249413f_30 a b).2 :=
  verified_pair check_9646b249413f_30 a b
example : tests check_9646b249413f_30 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《南昌市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010162f61ace3125b8
原文节选
第二十九条（节选）　转让、出租历史建筑的，双方当事人应当在合同中约定保护及修缮义务，出让人、出租人应当将保护修缮要求以合同约定的方式告知受让人、承租人。
义务和义务分句分别核对
-/
def check_1b54e1fab548_29 : Rule :=
  ⟨⟨"转让、出租历史建筑的，双方当事人", .duty, "在合同中约定保护及修缮义务"⟩, ⟨"出让人、出租人", .duty, "将保护修缮要求以合同约定的方式告知受让人、承租人"⟩⟩
theorem rule_1b54e1fab548_29 (a b : Evidence) :
    verified check_1b54e1fab548_29.first a (review check_1b54e1fab548_29 a b).1 ∧
    verified check_1b54e1fab548_29.second b (review check_1b54e1fab548_29 a b).2 :=
  verified_pair check_1b54e1fab548_29 a b
example : tests check_1b54e1fab548_29 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十条（节选）　地下管线综合规划和专项规划一经批准，应当严格执行；未经前条第一款、第三款规定的程序，任何单位和个人不得更改。
义务和禁令分句分别核对
-/
def check_34d68d0bc6cb_10 : Rule :=
  ⟨⟨"地下管线综合规划和专项规划一经批准，", .duty, "严格执行"⟩, ⟨"未经前条第一款、第三款规定的程序，任何单位和个人", .ban, "更改"⟩⟩
theorem rule_34d68d0bc6cb_10 (a b : Evidence) :
    verified check_34d68d0bc6cb_10.first a (review check_34d68d0bc6cb_10 a b).1 ∧
    verified check_34d68d0bc6cb_10.second b (review check_34d68d0bc6cb_10 a b).2 :=
  verified_pair check_34d68d0bc6cb_10 a b
example : tests check_34d68d0bc6cb_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十五条（节选）　通过贷款或者集资建设的大型桥梁、隧道等，经依法批准，可以在规定期限内收取通行费，用于偿还贷款或者集资款，不得挪作他用。
选项和禁令分句分别核对
-/
def check_40c423ded152_15 : Rule :=
  ⟨⟨"通过贷款或者集资建设的大型桥梁、隧道等，经依法批准，", .option, "在规定期限内收取通行费，用于偿还贷款或者集资款"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_40c423ded152_15 (a b : Evidence) :
    verified check_40c423ded152_15.first a (review check_40c423ded152_15 a b).1 ∧
    verified check_40c423ded152_15.second b (review check_40c423ded152_15 a b).2 :=
  verified_pair check_40c423ded152_15 a b
example : tests check_40c423ded152_15 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

end LocalLaw.Supplement
