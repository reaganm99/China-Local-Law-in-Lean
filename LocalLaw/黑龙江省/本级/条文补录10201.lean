import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十四条（节选）　违反本条例第十四条规定，擅自转让、转租公有房屋使用权的，由房产主管部门没收违法所得，并对转让人处以转让金额20%以下的罚款，对转租人处以月转租金额5倍以下罚款。
同版引条前件
-/
def check_3cb78e362f64_34 : Rule :=
  ⟨⟨"3cb78e362f64", 14, 0, 0⟩, "擅自转让、转租公有房屋使用权的，由房产主管部门没收违法所得，并对转让人处以转让金额20%以下的罚款，对转租人处以月转租金额5倍以下罚款"⟩
theorem rule_3cb78e362f64_34 (e : Evidence) :
    review check_3cb78e362f64_34 e = .triggerMatched ↔
      e.basis = check_3cb78e362f64_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3cb78e362f64_34.remainder = .yes :=
  trigger_iff check_3cb78e362f64_34 e
example : tests check_3cb78e362f64_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第三十七条（节选）　违反本办法第十一条规定，不送适龄女性儿童少年入学或者使其辍学的，由当地人民政府或者教育行政部门对女性儿童少年的父母或者其他监护人予以批评教育，并采取措施责令其送适龄女性儿童少年入学或者复学。
同版引条前件
-/
def check_2e9ac0e0265f_37 : Rule :=
  ⟨⟨"2e9ac0e0265f", 11, 0, 0⟩, "不送适龄女性儿童少年入学或者使其辍学的，由当地人民政府或者教育行政部门对女性儿童少年的父母或者其他监护人予以批评教育，并采取措施责令其送适龄女性儿童少年入学或者复学"⟩
theorem rule_2e9ac0e0265f_37 (e : Evidence) :
    review check_2e9ac0e0265f_37 e = .triggerMatched ↔
      e.basis = check_2e9ac0e0265f_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2e9ac0e0265f_37.remainder = .yes :=
  trigger_iff check_2e9ac0e0265f_37 e
example : tests check_2e9ac0e0265f_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第六十六条（节选）　违反本条例第四十五条规定的，由主管部门对主要负责人给予行政处分。
同版引条前件
-/
def check_8e306630cda0_66 : Rule :=
  ⟨⟨"8e306630cda0", 45, 0, 0⟩, "由主管部门对主要负责人给予行政处分"⟩
theorem rule_8e306630cda0_66 (e : Evidence) :
    review check_8e306630cda0_66 e = .triggerMatched ↔
      e.basis = check_8e306630cda0_66.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8e306630cda0_66.remainder = .yes :=
  trigger_iff check_8e306630cda0_66 e
example : tests check_8e306630cda0_66 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十五条（节选）　违反本条例第二十八条规定，由水行政主管部门，责令其停止违法行为，赔偿损失，限期采取补救措施，对责任人员可以并处100元至500元罚款。
同版引条前件
-/
def check_8db6c6f9919e_35 : Rule :=
  ⟨⟨"8db6c6f9919e", 28, 0, 0⟩, "由水行政主管部门，责令其停止违法行为，赔偿损失，限期采取补救措施，对责任人员可以并处100元至500元罚款"⟩
theorem rule_8db6c6f9919e_35 (e : Evidence) :
    review check_8db6c6f9919e_35 e = .triggerMatched ↔
      e.basis = check_8db6c6f9919e_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8db6c6f9919e_35.remainder = .yes :=
  trigger_iff check_8db6c6f9919e_35 e
example : tests check_8db6c6f9919e_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十七条（节选）　违反本条例第十四条规定的，对行为人处以十元罚款。
同版引条前件
-/
def check_7ef417de5629_27 : Rule :=
  ⟨⟨"7ef417de5629", 14, 0, 0⟩, "对行为人处以十元罚款"⟩
theorem rule_7ef417de5629_27 (e : Evidence) :
    review check_7ef417de5629_27 e = .triggerMatched ↔
      e.basis = check_7ef417de5629_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7ef417de5629_27.remainder = .yes :=
  trigger_iff check_7ef417de5629_27 e
example : tests check_7ef417de5629_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十八条（节选）　违反本条例第十五条第一款规定的，造成严重后果的单位，给予通报批评或处以五百元至一千元的罚款。
同版引款前件
-/
def check_7ef417de5629_28 : Rule :=
  ⟨⟨"7ef417de5629", 15, 1, 0⟩, "造成严重后果的单位，给予通报批评或处以五百元至一千元的罚款"⟩
theorem rule_7ef417de5629_28 (e : Evidence) :
    review check_7ef417de5629_28 e = .triggerMatched ↔
      e.basis = check_7ef417de5629_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7ef417de5629_28.remainder = .yes :=
  trigger_iff check_7ef417de5629_28 e
example : tests check_7ef417de5629_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十九条（节选）　违反本条例第十七条第二款规定，应当立即就地封存，并对责任人处以五百元至五千元的罚款。
同版引款前件
-/
def check_7ef417de5629_29 : Rule :=
  ⟨⟨"7ef417de5629", 17, 2, 0⟩, "应当立即就地封存，并对责任人处以五百元至五千元的罚款"⟩
theorem rule_7ef417de5629_29 (e : Evidence) :
    review check_7ef417de5629_29 e = .triggerMatched ↔
      e.basis = check_7ef417de5629_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7ef417de5629_29.remainder = .yes :=
  trigger_iff check_7ef417de5629_29 e
example : tests check_7ef417de5629_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三十条（节选）　违反本条例第十八条规定的，对单位和责任人给予通报批评。
同版引条前件
-/
def check_7ef417de5629_30 : Rule :=
  ⟨⟨"7ef417de5629", 18, 0, 0⟩, "对单位和责任人给予通报批评"⟩
theorem rule_7ef417de5629_30 (e : Evidence) :
    review check_7ef417de5629_30 e = .triggerMatched ↔
      e.basis = check_7ef417de5629_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7ef417de5629_30.remainder = .yes :=
  trigger_iff check_7ef417de5629_30 e
example : tests check_7ef417de5629_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四十二条（节选）　违反本条例第七条第二款规定，擅自变更电力发展规划的，由上级人民政府按照《中华人民共和国城乡规划法》的规定追究法律责任。
同版引款前件
-/
def check_6609f2a8cf6b_42 : Rule :=
  ⟨⟨"6609f2a8cf6b", 7, 2, 0⟩, "擅自变更电力发展规划的，由上级人民政府按照《中华人民共和国城乡规划法》的规定追究法律责任"⟩
theorem rule_6609f2a8cf6b_42 (e : Evidence) :
    review check_6609f2a8cf6b_42 e = .triggerMatched ↔
      e.basis = check_6609f2a8cf6b_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6609f2a8cf6b_42.remainder = .yes :=
  trigger_iff check_6609f2a8cf6b_42 e
example : tests check_6609f2a8cf6b_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第三十八条（节选）　违反本条例第十五条规定，油气勘探开发单位未达到污染物排放总量控制要求或者超标准排放污染物的，按照国家有关法律规定予以处罚。
同版引条前件
-/
def check_e1b3c5ba3ab0_38 : Rule :=
  ⟨⟨"e1b3c5ba3ab0", 15, 0, 0⟩, "油气勘探开发单位未达到污染物排放总量控制要求或者超标准排放污染物的，按照国家有关法律规定予以处罚"⟩
theorem rule_e1b3c5ba3ab0_38 (e : Evidence) :
    review check_e1b3c5ba3ab0_38 e = .triggerMatched ↔
      e.basis = check_e1b3c5ba3ab0_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e1b3c5ba3ab0_38.remainder = .yes :=
  trigger_iff check_e1b3c5ba3ab0_38 e
example : tests check_e1b3c5ba3ab0_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第四十条（节选）　违反本条例第二十一条规定，油气勘探开发设施在运行过程中，发生油井套管破损、气井泄漏等直接污染地下水资源事故的，按照国家有关法律规定予以处罚。
同版引条前件
-/
def check_e1b3c5ba3ab0_40 : Rule :=
  ⟨⟨"e1b3c5ba3ab0", 21, 0, 0⟩, "油气勘探开发设施在运行过程中，发生油井套管破损、气井泄漏等直接污染地下水资源事故的，按照国家有关法律规定予以处罚"⟩
theorem rule_e1b3c5ba3ab0_40 (e : Evidence) :
    review check_e1b3c5ba3ab0_40 e = .triggerMatched ↔
      e.basis = check_e1b3c5ba3ab0_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e1b3c5ba3ab0_40.remainder = .yes :=
  trigger_iff check_e1b3c5ba3ab0_40 e
example : tests check_e1b3c5ba3ab0_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
