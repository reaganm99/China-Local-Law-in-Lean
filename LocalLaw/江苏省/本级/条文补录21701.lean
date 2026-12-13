import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第四十九条（节选）　信访事项办理过程中，信访人申请撤回提出的信访事项，可以撤回。
局部规范选项与范围
-/
def check_b6b5b679d27a_49 : Rule :=
  ⟨"信访事项办理过程中，信访人申请撤回提出的信访事项，", "本分句依上下文确定的适用主体", "", "撤回", .choice⟩
theorem rule_b6b5b679d27a_49 (e : Evidence) :
    review check_b6b5b679d27a_49 e = outcome check_b6b5b679d27a_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6b5b679d27a_49.context = .yes ∧ e.party check_b6b5b679d27a_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6b5b679d27a_49.action = .yes ∧ qualification check_b6b5b679d27a_49 e = .yes :=
  review_iff check_b6b5b679d27a_49 e
example : tests check_b6b5b679d27a_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第二十七条（节选）　母乳代用品生产商、销售商不得在医疗保健机构宣传其产品，或者以推销为目的向医疗保健机构有条件地提供设备、资金、产品及宣传资料等。
局部禁止事项与适用对象
-/
def check_74545fd0383b_27 : Rule :=
  ⟨"母乳代用品生产商、销售商", "本分句依上下文确定的适用主体", "", "在医疗保健机构宣传其产品，或者以推销为目的向医疗保健机构有条件地提供设备、资金、产品及宣传资料等", .ban⟩
theorem rule_74545fd0383b_27 (e : Evidence) :
    review check_74545fd0383b_27 e = outcome check_74545fd0383b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_74545fd0383b_27.context = .yes ∧ e.party check_74545fd0383b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74545fd0383b_27.action = .yes ∧ qualification check_74545fd0383b_27 e = .yes :=
  review_iff check_74545fd0383b_27 e
example : tests check_74545fd0383b_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第十一条（节选）　全国重点文物保护单位、省级文物保护单位应当自核定公布之日起两年内，由所在地县级以上自然资源部门会同文物行政部门商定保护措施，纳入国土空间规划。
局部规范明示行为与前置范围
-/
def check_42e7901bd425_11 : Rule :=
  ⟨"本条适用范围与共同条件", "全国重点文物保护单位、省级文物保护单位", "", "自核定公布之日起两年内", .duty⟩
theorem rule_42e7901bd425_11 (e : Evidence) :
    review check_42e7901bd425_11 e = outcome check_42e7901bd425_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_42e7901bd425_11.context = .yes ∧ e.party check_42e7901bd425_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42e7901bd425_11.action = .yes ∧ qualification check_42e7901bd425_11 e = .yes :=
  review_iff check_42e7901bd425_11 e
example : tests check_42e7901bd425_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第十一条（节选）　人民检察院应当依法对罪该追究刑事责任的犯罪分子及时提起公诉，对免予起诉人员加强考察教育，对监外罪犯的执行情况实行监督。
局部规范明示行为与前置范围
-/
def check_04dab6aed38c_11 : Rule :=
  ⟨"本条适用范围与共同条件", "人民检察院", "依法", "对罪该追究刑事责任的犯罪分子及时提起公诉，对免予起诉人员加强考察教育，对监外罪犯的执行情况实行监督", .duty⟩
theorem rule_04dab6aed38c_11 (e : Evidence) :
    review check_04dab6aed38c_11 e = outcome check_04dab6aed38c_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_04dab6aed38c_11.context = .yes ∧ e.party check_04dab6aed38c_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04dab6aed38c_11.action = .yes ∧ qualification check_04dab6aed38c_11 e = .yes :=
  review_iff check_04dab6aed38c_11 e
example : tests check_04dab6aed38c_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
