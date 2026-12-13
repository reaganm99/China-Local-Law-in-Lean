import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第三十一条（节选）　铜仁古城内历史建筑在不改变主体结构、外观风貌以及不危害建筑及其附属设施安全的前提下，除不得开设大型餐馆外，可以进行活化利用。
禁令和选项分句分别核对
-/
def check_4e55d11009e5_31 : Rule :=
  ⟨⟨"铜仁古城内历史建筑在不改变主体结构、外观风貌以及不危害建筑及其附属设施安全的前提下，除", .ban, "开设大型餐馆外"⟩, ⟨"", .option, "进行活化利用"⟩⟩
theorem rule_4e55d11009e5_31 (a b : Evidence) :
    verified check_4e55d11009e5_31.first a (review check_4e55d11009e5_31 a b).1 ∧
    verified check_4e55d11009e5_31.second b (review check_4e55d11009e5_31 a b).2 :=
  verified_pair check_4e55d11009e5_31 a b
example : tests check_4e55d11009e5_31 =
    [.prohibitedSeen, .chosen, .prohibitedSeen, .unused, .notSeen, .chosen, .notSeen, .unused, .outside, .chosen,
     .notSeen, .outside, .pending, .chosen, .notSeen, .pending] := by rfl

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第十六条（节选）　二级保护山体内，除本条例第十五条规定允许建设的项目外，还可以建设观光休闲、文化体验、旅游民宿等文化、旅游、娱乐项目，禁止建设商品住宅。
选项和禁令分句分别核对
-/
def check_aa4f062b9e25_16 : Rule :=
  ⟨⟨"二级保护山体内，除本条例第十五条规定允许建设的项目外，还", .option, "建设观光休闲、文化体验、旅游民宿等文化、旅游、娱乐项目"⟩, ⟨"", .ban, "建设商品住宅"⟩⟩
theorem rule_aa4f062b9e25_16 (a b : Evidence) :
    verified check_aa4f062b9e25_16.first a (review check_aa4f062b9e25_16 a b).1 ∧
    verified check_aa4f062b9e25_16.second b (review check_aa4f062b9e25_16 a b).2 :=
  verified_pair check_aa4f062b9e25_16 a b
example : tests check_aa4f062b9e25_16 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第三十一条（节选）　列入常务委员会会议议程，各方面意见比较一致的法规案，可以经两次常务委员会会议审议后交付表决；调整事项较为单一或者部分修改的法规案，各方面的意见比较一致，或者遇有紧急情形的，也可以经一次常务委员会会议审议即交付表决。
选项和选项分句分别核对
-/
def check_dfa8fd5d6c45_31 : Rule :=
  ⟨⟨"列入常务委员会会议议程，各方面意见比较一致的法规案，", .option, "经两次常务委员会会议审议后交付表决"⟩, ⟨"调整事项较为单一或者部分修改的法规案，各方面的意见比较一致，或者遇有紧急情形的，也", .option, "经一次常务委员会会议审议即交付表决"⟩⟩
theorem rule_dfa8fd5d6c45_31 (a b : Evidence) :
    verified check_dfa8fd5d6c45_31.first a (review check_dfa8fd5d6c45_31 a b).1 ∧
    verified check_dfa8fd5d6c45_31.second b (review check_dfa8fd5d6c45_31 a b).2 :=
  verified_pair check_dfa8fd5d6c45_31 a b
example : tests check_dfa8fd5d6c45_31 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第六十条（节选）　有关专门委员会和法工委可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_dfa8fd5d6c45_60 : Rule :=
  ⟨⟨"有关专门委员会和法工委", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_dfa8fd5d6c45_60 (a b : Evidence) :
    verified check_dfa8fd5d6c45_60.first a (review check_dfa8fd5d6c45_60 a b).1 ∧
    verified check_dfa8fd5d6c45_60.second b (review check_dfa8fd5d6c45_60 a b).2 :=
  verified_pair check_dfa8fd5d6c45_60 a b
example : tests check_dfa8fd5d6c45_60 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第六十一条（节选）　有关专门委员会、法工委经审查认为市人民政府制定的规章同宪法、法律、行政法规、省和本市地方性法规相抵触，或者存在合法性问题的，可以向市人民政府提出书面审查意见；也可以由法制委员会与有关专门委员会、法工委召开联合审查会议，要求市人民政府到会说明情况，再向市人民政府提出书面审查意见。
选项和选项分句分别核对
-/
def check_dfa8fd5d6c45_61 : Rule :=
  ⟨⟨"有关专门委员会、法工委经审查认为市人民政府制定的规章同宪法、法律、行政法规、省和本市地方性法规相抵触，或者存在合法性问题的，", .option, "向市人民政府提出书面审查意见"⟩, ⟨"也", .option, "由法制委员会与有关专门委员会、法工委召开联合审查会议，要求市人民政府到会说明情况，再向市人民政府提出书面审查意见"⟩⟩
theorem rule_dfa8fd5d6c45_61 (a b : Evidence) :
    verified check_dfa8fd5d6c45_61.first a (review check_dfa8fd5d6c45_61 a b).1 ∧
    verified check_dfa8fd5d6c45_61.second b (review check_dfa8fd5d6c45_61 a b).2 :=
  verified_pair check_dfa8fd5d6c45_61 a b
example : tests check_dfa8fd5d6c45_61 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
