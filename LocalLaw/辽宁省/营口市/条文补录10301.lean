import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第三十五条（节选）　养老机构应当根据服务合同约定与老年人或者其代理人协商确定安置事宜，妥善安置收住老年人，有关部门应当为养老机构妥善安置收住老年人提供帮助。
义务和义务分句分别核对
-/
def check_55da72512b7b_35 : Rule :=
  ⟨⟨"养老机构", .duty, "根据服务合同约定与老年人或者其代理人协商确定安置事宜，妥善安置收住老年人"⟩, ⟨"有关部门", .duty, "为养老机构妥善安置收住老年人提供帮助"⟩⟩
theorem rule_55da72512b7b_35 (a b : Evidence) :
    verified check_55da72512b7b_35.first a (review check_55da72512b7b_35 a b).1 ∧
    verified check_55da72512b7b_35.second b (review check_55da72512b7b_35 a b).2 :=
  verified_pair check_55da72512b7b_35 a b
example : tests check_55da72512b7b_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十五条（节选）　在供热设施保修期内，建设单位应当履行保修义务，供热单位应当负责维护、管理。
义务和义务分句分别核对
-/
def check_1c75d3640d9e_35 : Rule :=
  ⟨⟨"在供热设施保修期内，建设单位", .duty, "履行保修义务"⟩, ⟨"供热单位", .duty, "负责维护、管理"⟩⟩
theorem rule_1c75d3640d9e_35 (a b : Evidence) :
    verified check_1c75d3640d9e_35.first a (review check_1c75d3640d9e_35 a b).1 ∧
    verified check_1c75d3640d9e_35.second b (review check_1c75d3640d9e_35 a b).2 :=
  verified_pair check_1c75d3640d9e_35 a b
example : tests check_1c75d3640d9e_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十六条（节选）　非道路移动机械向大气排放污染物，应当符合国家规定的排放标准；不能达标排放的，应当加装或者更换符合要求的污染控制装置。
义务和义务分句分别核对
-/
def check_326ad5b7b7fa_36 : Rule :=
  ⟨⟨"非道路移动机械向大气排放污染物，", .duty, "符合国家规定的排放标准"⟩, ⟨"不能达标排放的，", .duty, "加装或者更换符合要求的污染控制装置"⟩⟩
theorem rule_326ad5b7b7fa_36 (a b : Evidence) :
    verified check_326ad5b7b7fa_36.first a (review check_326ad5b7b7fa_36 a b).1 ∧
    verified check_326ad5b7b7fa_36.second b (review check_326ad5b7b7fa_36 a b).2 :=
  verified_pair check_326ad5b7b7fa_36 a b
example : tests check_326ad5b7b7fa_36 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第十七条（节选）　用户有权要求家政服务机构、家政服务人员如实提供家政服务机构有关信息和家政服务人员的教育状况、职业技能、相关工作经历、健康状况等个人资料，并查验相关证件，有权要求家政服务人员按照家政服务合同约定提供服务，并对其服务作出评价。
权利和权利分句分别核对
-/
def check_fe5edb0236a4_17 : Rule :=
  ⟨⟨"用户", .right, "要求家政服务机构、家政服务人员如实提供家政服务机构有关信息和家政服务人员的教育状况、职业技能、相关工作经历、健康状况等个人资料，并查验相关证件"⟩, ⟨"", .right, "要求家政服务人员按照家政服务合同约定提供服务，并对其服务作出评价"⟩⟩
theorem rule_fe5edb0236a4_17 (a b : Evidence) :
    verified check_fe5edb0236a4_17.first a (review check_fe5edb0236a4_17 a b).1 ∧
    verified check_fe5edb0236a4_17.second b (review check_fe5edb0236a4_17 a b).2 :=
  verified_pair check_fe5edb0236a4_17 a b
example : tests check_fe5edb0236a4_17 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第二十四条（节选）　业主对公示内容有异议的，可以向物业服务人提出，物业服务人应当予以答复。
选项和义务分句分别核对
-/
def check_c3e7ee6c0924_24 : Rule :=
  ⟨⟨"业主对公示内容有异议的，", .option, "向物业服务人提出"⟩, ⟨"物业服务人", .duty, "予以答复"⟩⟩
theorem rule_c3e7ee6c0924_24 (a b : Evidence) :
    verified check_c3e7ee6c0924_24.first a (review check_c3e7ee6c0924_24 a b).1 ∧
    verified check_c3e7ee6c0924_24.second b (review check_c3e7ee6c0924_24 a b).2 :=
  verified_pair check_c3e7ee6c0924_24 a b
example : tests check_c3e7ee6c0924_24 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第二十八条（节选）　物业服务人不得以业主拖欠物业服务费为由，减少物业服务内容或者降低物业服务质量和标准，限制业主合理使用共用设施设备和共用部位；不得采取停止供电、供水、供热、供燃气，限制业主进出小区、入户、使用电梯以及车辆进出车位等方式催交物业费。
禁令和禁令分句分别核对
-/
def check_c3e7ee6c0924_28 : Rule :=
  ⟨⟨"物业服务人", .ban, "以业主拖欠物业服务费为由，减少物业服务内容或者降低物业服务质量和标准，限制业主合理使用共用设施设备和共用部位"⟩, ⟨"", .ban, "采取停止供电、供水、供热、供燃气，限制业主进出小区、入户、使用电梯以及车辆进出车位等方式催交物业费"⟩⟩
theorem rule_c3e7ee6c0924_28 (a b : Evidence) :
    verified check_c3e7ee6c0924_28.first a (review check_c3e7ee6c0924_28 a b).1 ∧
    verified check_c3e7ee6c0924_28.second b (review check_c3e7ee6c0924_28 a b).2 :=
  verified_pair check_c3e7ee6c0924_28 a b
example : tests check_c3e7ee6c0924_28 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement
