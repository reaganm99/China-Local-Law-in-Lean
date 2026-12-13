import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第十三条（节选）　工资应当以货币形式直接支付给劳动者本人，用人单位不得以实物或者有价证券等替代货币支付工资。
义务和禁令分句分别核对
-/
def check_6a04c9e59538_13 : Rule :=
  ⟨⟨"工资", .duty, "以货币形式直接支付给劳动者本人"⟩, ⟨"用人单位", .ban, "以实物或者有价证券等替代货币支付工资"⟩⟩
theorem rule_6a04c9e59538_13 (a b : Evidence) :
    verified check_6a04c9e59538_13.first a (review check_6a04c9e59538_13 a b).1 ∧
    verified check_6a04c9e59538_13.second b (review check_6a04c9e59538_13 a b).2 :=
  verified_pair check_6a04c9e59538_13 a b
example : tests check_6a04c9e59538_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十三条（节选）　劳动者在法定工作时间内依法参加社会活动的，应当事先告知用人单位，用人单位应当视其提供了正常劳动并支付工资。
义务和义务分句分别核对
-/
def check_6a04c9e59538_23 : Rule :=
  ⟨⟨"劳动者在法定工作时间内依法参加社会活动的，", .duty, "事先告知用人单位"⟩, ⟨"用人单位", .duty, "视其提供了正常劳动并支付工资"⟩⟩
theorem rule_6a04c9e59538_23 (a b : Evidence) :
    verified check_6a04c9e59538_23.first a (review check_6a04c9e59538_23 a b).1 ∧
    verified check_6a04c9e59538_23.second b (review check_6a04c9e59538_23 a b).2 :=
  verified_pair check_6a04c9e59538_23 a b
example : tests check_6a04c9e59538_23 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第三十四条（节选）　有关专业作业单位，应当确保垃圾日集日清，密闭运输，不得污染环境，并按照规定向市容环境卫生专业管理部门申报所产生的垃圾。
义务和禁令分句分别核对
-/
def check_d60bbb56fa37_34 : Rule :=
  ⟨⟨"有关专业作业单位，", .duty, "确保垃圾日集日清，密闭运输"⟩, ⟨"", .ban, "污染环境，并按照规定向市容环境卫生专业管理部门申报所产生的垃圾"⟩⟩
theorem rule_d60bbb56fa37_34 (a b : Evidence) :
    verified check_d60bbb56fa37_34.first a (review check_d60bbb56fa37_34 a b).1 ∧
    verified check_d60bbb56fa37_34.second b (review check_d60bbb56fa37_34 a b).2 :=
  verified_pair check_d60bbb56fa37_34 a b
example : tests check_d60bbb56fa37_34 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第八条（节选）　华侨中有各类专长的人员来本市定居参加建设的，人事部门应当按照双向选择的原则给予妥善安置，录用单位应当在工作条件和生活待遇上从优照顾。
义务和义务分句分别核对
-/
def check_7d9ddf058f06_8 : Rule :=
  ⟨⟨"华侨中有各类专长的人员来本市定居参加建设的，人事部门", .duty, "按照双向选择的原则给予妥善安置"⟩, ⟨"录用单位", .duty, "在工作条件和生活待遇上从优照顾"⟩⟩
theorem rule_7d9ddf058f06_8 (a b : Evidence) :
    verified check_7d9ddf058f06_8.first a (review check_7d9ddf058f06_8 a b).1 ∧
    verified check_7d9ddf058f06_8.second b (review check_7d9ddf058f06_8 a b).2 :=
  verified_pair check_7d9ddf058f06_8 a b
example : tests check_7d9ddf058f06_8 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
