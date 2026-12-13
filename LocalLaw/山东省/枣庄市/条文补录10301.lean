import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第九条（节选）　任何单位和个人发现学校周边存在危害学生、教职工人身安全和身心健康以及学校安全的情形，都有权进行劝阻、制止或者向有关部门投诉、举报，有关部门应当依法及时处理。
权利和义务分句分别核对
-/
def check_97450335b7fc_9 : Rule :=
  ⟨⟨"任何单位和个人发现学校周边存在危害学生、教职工人身安全和身心健康以及学校安全的情形，都", .right, "进行劝阻、制止或者向有关部门投诉、举报"⟩, ⟨"有关部门", .duty, "依法及时处理"⟩⟩
theorem rule_97450335b7fc_9 (a b : Evidence) :
    verified check_97450335b7fc_9.first a (review check_97450335b7fc_9 a b).1 ∧
    verified check_97450335b7fc_9.second b (review check_97450335b7fc_9 a b).2 :=
  verified_pair check_97450335b7fc_9 a b
example : tests check_97450335b7fc_9 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第二十一条（节选）　暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；闲置土地和超过三个月不能开工的建设用地，应当进行绿化、铺装或者遮盖。
义务和义务分句分别核对
-/
def check_51c709f4ad2e_21 : Rule :=
  ⟨⟨"暂时不能开工的建设用地，建设单位", .duty, "对裸露地面进行覆盖"⟩, ⟨"闲置土地和超过三个月不能开工的建设用地，", .duty, "进行绿化、铺装或者遮盖"⟩⟩
theorem rule_51c709f4ad2e_21 (a b : Evidence) :
    verified check_51c709f4ad2e_21.first a (review check_51c709f4ad2e_21 a b).1 ∧
    verified check_51c709f4ad2e_21.second b (review check_51c709f4ad2e_21 a b).2 :=
  verified_pair check_51c709f4ad2e_21 a b
example : tests check_51c709f4ad2e_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
