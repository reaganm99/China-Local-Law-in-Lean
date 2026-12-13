import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第七条（节选）　任何组织和个人不得在学校从事宗教活动，不得利用宗教进行妨碍义务教育的活动。
禁令和禁令分句分别核对
-/
def check_824ff4829c3a_7 : Rule :=
  ⟨⟨"任何组织和个人", .ban, "在学校从事宗教活动"⟩, ⟨"", .ban, "利用宗教进行妨碍义务教育的活动"⟩⟩
theorem rule_824ff4829c3a_7 (a b : Evidence) :
    verified check_824ff4829c3a_7.first a (review check_824ff4829c3a_7 a b).1 ∧
    verified check_824ff4829c3a_7.second b (review check_824ff4829c3a_7 a b).2 :=
  verified_pair check_824ff4829c3a_7 a b
example : tests check_824ff4829c3a_7 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第十八条（节选）　县级以上人民政府根据需要，可以在本行政区域内设置寄宿制学校，保障居住分散的适龄儿童、少年入学接受义务教育，也可以在本行政区域外教育生活条件较好的地区办班，安排本行政区域内的适龄儿童、少年入学就读。
选项和选项分句分别核对
-/
def check_824ff4829c3a_18 : Rule :=
  ⟨⟨"县级以上人民政府根据需要，", .option, "在本行政区域内设置寄宿制学校，保障居住分散的适龄儿童、少年入学接受义务教育"⟩, ⟨"也", .option, "在本行政区域外教育生活条件较好的地区办班，安排本行政区域内的适龄儿童、少年入学就读"⟩⟩
theorem rule_824ff4829c3a_18 (a b : Evidence) :
    verified check_824ff4829c3a_18.first a (review check_824ff4829c3a_18 a b).1 ∧
    verified check_824ff4829c3a_18.second b (review check_824ff4829c3a_18 a b).2 :=
  verified_pair check_824ff4829c3a_18 a b
example : tests check_824ff4829c3a_18 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第二十条（节选）　县级以上人民政府及其教育行政部门应当均衡配置教育资源，缩小学校之间办学条件差距，不得将学校分为重点学校和非重点学校。
义务和禁令分句分别核对
-/
def check_824ff4829c3a_20 : Rule :=
  ⟨⟨"县级以上人民政府及其教育行政部门", .duty, "均衡配置教育资源，缩小学校之间办学条件差距"⟩, ⟨"", .ban, "将学校分为重点学校和非重点学校"⟩⟩
theorem rule_824ff4829c3a_20 (a b : Evidence) :
    verified check_824ff4829c3a_20.first a (review check_824ff4829c3a_20 a b).1 ∧
    verified check_824ff4829c3a_20.second b (review check_824ff4829c3a_20 a b).2 :=
  verified_pair check_824ff4829c3a_20 a b
example : tests check_824ff4829c3a_20 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410212bb45d6d
原文节选
第十二条（节选）　清真食品的包装物和广告必须符合有清真饮食习惯的少数民族风俗习惯，禁止使用有清真饮食习惯的少数民族禁忌的语言、文字和图像。
义务和禁令分句分别核对
-/
def check_f4a70640f0d7_12 : Rule :=
  ⟨⟨"清真食品的包装物和广告", .duty, "符合有清真饮食习惯的少数民族风俗习惯"⟩, ⟨"", .ban, "使用有清真饮食习惯的少数民族禁忌的语言、文字和图像"⟩⟩
theorem rule_f4a70640f0d7_12 (a b : Evidence) :
    verified check_f4a70640f0d7_12.first a (review check_f4a70640f0d7_12 a b).1 ∧
    verified check_f4a70640f0d7_12.second b (review check_f4a70640f0d7_12 a b).2 :=
  verified_pair check_f4a70640f0d7_12 a b
example : tests check_f4a70640f0d7_12 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十一条（节选）　客运经营者需要更换或者增加客运车辆的，应当向原许可机关提出申请，原许可机关应当自接到申请后五日内作出审查决定，对符合客运管理规定的车辆配发道路运输证。
义务和义务分句分别核对
-/
def check_2b44766a6920_11 : Rule :=
  ⟨⟨"客运经营者需要更换或者增加客运车辆的，", .duty, "向原许可机关提出申请"⟩, ⟨"原许可机关", .duty, "自接到申请后五日内作出审查决定，对符合客运管理规定的车辆配发道路运输证"⟩⟩
theorem rule_2b44766a6920_11 (a b : Evidence) :
    verified check_2b44766a6920_11.first a (review check_2b44766a6920_11 a b).1 ∧
    verified check_2b44766a6920_11.second b (review check_2b44766a6920_11 a b).2 :=
  verified_pair check_2b44766a6920_11 a b
example : tests check_2b44766a6920_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十七条（节选）　车辆无法继续行驶或者因客运经营者及其驾乘人员的过错造成旅客漏乘、误乘的，客运经营者及驾乘人员应当及时安排旅客换乘其他车辆，将旅客及时送达目的地，不得加收任何费用。
义务和禁令分句分别核对
-/
def check_2b44766a6920_17 : Rule :=
  ⟨⟨"车辆无法继续行驶或者因客运经营者及其驾乘人员的过错造成旅客漏乘、误乘的，客运经营者及驾乘人员", .duty, "及时安排旅客换乘其他车辆，将旅客及时送达目的地"⟩, ⟨"", .ban, "加收任何费用"⟩⟩
theorem rule_2b44766a6920_17 (a b : Evidence) :
    verified check_2b44766a6920_17.first a (review check_2b44766a6920_17 a b).1 ∧
    verified check_2b44766a6920_17.second b (review check_2b44766a6920_17 a b).2 :=
  verified_pair check_2b44766a6920_17 a b
example : tests check_2b44766a6920_17 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第十九条（节选）　从事包车客运的经营者应当凭车籍所在地运管机构核发的包车客运标志牌，按照约定的时间、起始地、目的地和线路运行，并持有包车客票或者包车合同，不得招揽包车合同外的旅客乘车。
义务和禁令分句分别核对
-/
def check_2b44766a6920_19 : Rule :=
  ⟨⟨"从事包车客运的经营者", .duty, "凭车籍所在地运管机构核发的包车客运标志牌，按照约定的时间、起始地、目的地和线路运行，并持有包车客票或者包车合同"⟩, ⟨"", .ban, "招揽包车合同外的旅客乘车"⟩⟩
theorem rule_2b44766a6920_19 (a b : Evidence) :
    verified check_2b44766a6920_19.first a (review check_2b44766a6920_19 a b).1 ∧
    verified check_2b44766a6920_19.second b (review check_2b44766a6920_19 a b).2 :=
  verified_pair check_2b44766a6920_19 a b
example : tests check_2b44766a6920_19 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement
