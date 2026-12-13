import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第六十二条（节选）　县级以上人民政府及其有关部门应当推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用，推进互联网应用适老化改造；
并列行动分别核对
-/
def check_9d2660b36a4d_62 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", "推动人工智能、物联网、云计算、大数据等新一代信息技术在养老服务领域的应用", "", "推进互联网应用适老化改造", .must⟩
theorem rule_9d2660b36a4d_62 (e : Evidence) :
    review check_9d2660b36a4d_62 e = .met ↔ complete check_9d2660b36a4d_62 e :=
  met_iff check_9d2660b36a4d_62 e
example : tests check_9d2660b36a4d_62 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十四条（节选）　自然资源行政主管部门无正当理由不查处或者拖延查处土地违法案件的，当地人民政府或者上级自然资源行政主管部门应当责令其依法查处，并视情节轻重追究主要责任人的责任。
同案两步履行核对
-/
def check_0955e979829f_34 : Rule :=
  ⟨"自然资源行政主管部门无正当理由不查处或者拖延查处土地违法案件的，当地人民政府或者上级自然资源行政主管部门应当", "责令其依法查处", "并", "视情节轻重追究主要责任人的责任", .must⟩
theorem rule_0955e979829f_34 (e : Evidence) :
    review check_0955e979829f_34 e = .met ↔ complete check_0955e979829f_34 e :=
  met_iff check_0955e979829f_34 e
example : tests check_0955e979829f_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第四十一条（节选）　罚款必须使用财政部门统一印制的收据，并全额上缴同级财政。
同案两步履行核对
-/
def check_6dcfe50c32d3_41 : Rule :=
  ⟨"罚款必须", "使用财政部门统一印制的收据", "并", "全额上缴同级财政", .must⟩
theorem rule_6dcfe50c32d3_41 (e : Evidence) :
    review check_6dcfe50c32d3_41 e = .met ↔ complete check_6dcfe50c32d3_41 e :=
  met_iff check_6dcfe50c32d3_41 e
example : tests check_6dcfe50c32d3_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
