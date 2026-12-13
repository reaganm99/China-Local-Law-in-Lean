import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十九条（节选）　市和区（市）县人民政府应当按照古树名木等级给予日常养护责任人适当养护补助，并可以根据养护状况、费用支出等情况给予适当奖励。
义务和选项分句分别核对
-/
def check_986f4c53a5f9_19 : Rule :=
  ⟨⟨"市和区（市）县人民政府", .duty, "按照古树名木等级给予日常养护责任人适当养护补助"⟩, ⟨"并", .option, "根据养护状况、费用支出等情况给予适当奖励"⟩⟩
theorem rule_986f4c53a5f9_19 (a b : Evidence) :
    verified check_986f4c53a5f9_19.first a (review check_986f4c53a5f9_19 a b).1 ∧
    verified check_986f4c53a5f9_19.second b (review check_986f4c53a5f9_19 a b).2 :=
  verified_pair check_986f4c53a5f9_19 a b
example : tests check_986f4c53a5f9_19 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第三十条（节选）　有审批权的古树名木主管部门受理移植或者砍伐申请后，应当进行审查，组织专家论证，向社会公众征集意见，必要时可以召开听证会。
义务和选项分句分别核对
-/
def check_986f4c53a5f9_30 : Rule :=
  ⟨⟨"有审批权的古树名木主管部门受理移植或者砍伐申请后，", .duty, "进行审查，组织专家论证，向社会公众征集意见"⟩, ⟨"必要时", .option, "召开听证会"⟩⟩
theorem rule_986f4c53a5f9_30 (a b : Evidence) :
    verified check_986f4c53a5f9_30.first a (review check_986f4c53a5f9_30 a b).1 ∧
    verified check_986f4c53a5f9_30.second b (review check_986f4c53a5f9_30 a b).2 :=
  verified_pair check_986f4c53a5f9_30 a b
example : tests check_986f4c53a5f9_30 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十一条（节选）　有关专门委员会、常务委员会工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_13842227fe27_61 : Rule :=
  ⟨⟨"有关专门委员会、常务委员会工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_13842227fe27_61 (a b : Evidence) :
    verified check_13842227fe27_61.first a (review check_13842227fe27_61 a b).1 ∧
    verified check_13842227fe27_61.second b (review check_13842227fe27_61 a b).2 :=
  verified_pair check_13842227fe27_61 a b
example : tests check_13842227fe27_61 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十三条（节选）　排水主管部门应当论证并提出城镇排水与污水处理设施用地需求，规划和自然资源主管部门应当综合确定用地需求量并将其纳入年度用地供应计划。
义务和义务分句分别核对
-/
def check_c61c57343173_13 : Rule :=
  ⟨⟨"排水主管部门", .duty, "论证并提出城镇排水与污水处理设施用地需求"⟩, ⟨"规划和自然资源主管部门", .duty, "综合确定用地需求量并将其纳入年度用地供应计划"⟩⟩
theorem rule_c61c57343173_13 (a b : Evidence) :
    verified check_c61c57343173_13.first a (review check_c61c57343173_13 a b).1 ∧
    verified check_c61c57343173_13.second b (review check_c61c57343173_13 a b).2 :=
  verified_pair check_c61c57343173_13 a b
example : tests check_c61c57343173_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第十一条（节选）　本市新建民用建筑的规划、设计、建设，应当采用基本级及以上绿色建筑标准；新建工业建筑的规划、设计、建设，应当采用一星级及以上绿色建筑标准。
义务和义务分句分别核对
-/
def check_f0914e60044f_11 : Rule :=
  ⟨⟨"本市新建民用建筑的规划、设计、建设，", .duty, "采用基本级及以上绿色建筑标准"⟩, ⟨"新建工业建筑的规划、设计、建设，", .duty, "采用一星级及以上绿色建筑标准"⟩⟩
theorem rule_f0914e60044f_11 (a b : Evidence) :
    verified check_f0914e60044f_11.first a (review check_f0914e60044f_11 a b).1 ∧
    verified check_f0914e60044f_11.second b (review check_f0914e60044f_11 a b).2 :=
  verified_pair check_f0914e60044f_11 a b
example : tests check_f0914e60044f_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十四条（节选）　灌区内的川西林盘保护应当按照保护修复方案实施，依托林盘原始的自然景观、生态环境和地形地貌开展保护，修复单位不得破坏林盘周边环境景观要素的完整性和空间格局。
义务和禁令分句分别核对
-/
def check_54ccddac04ca_24 : Rule :=
  ⟨⟨"灌区内的川西林盘保护", .duty, "按照保护修复方案实施，依托林盘原始的自然景观、生态环境和地形地貌开展保护"⟩, ⟨"修复单位", .ban, "破坏林盘周边环境景观要素的完整性和空间格局"⟩⟩
theorem rule_54ccddac04ca_24 (a b : Evidence) :
    verified check_54ccddac04ca_24.first a (review check_54ccddac04ca_24 a b).1 ∧
    verified check_54ccddac04ca_24.second b (review check_54ccddac04ca_24 a b).2 :=
  verified_pair check_54ccddac04ca_24 a b
example : tests check_54ccddac04ca_24 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十条（节选）　禁止伪造、变造、买卖或者使用伪造、变造的非机动车行驶证、号牌，禁止使用其他车辆的非机动车牌证。
禁令和禁令分句分别核对
-/
def check_096caa27ca8f_20 : Rule :=
  ⟨⟨"", .ban, "伪造、变造、买卖或者使用伪造、变造的非机动车行驶证、号牌"⟩, ⟨"", .ban, "使用其他车辆的非机动车牌证"⟩⟩
theorem rule_096caa27ca8f_20 (a b : Evidence) :
    verified check_096caa27ca8f_20.first a (review check_096caa27ca8f_20 a b).1 ∧
    verified check_096caa27ca8f_20.second b (review check_096caa27ca8f_20 a b).2 :=
  verified_pair check_096caa27ca8f_20 a b
example : tests check_096caa27ca8f_20 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
