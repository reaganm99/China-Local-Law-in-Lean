import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十六条（节选）　行政机关、公共企事业单位处理公共数据，应当遵循合法、正当、必要原则，在其法定职责范围内依照法律法规规定的条件和程序进行，对在履行职责中知悉的个人隐私、个人信息、商业秘密、保密商务信息等数据应当依法予以保密，不得泄露或者非法向他人提供。
局部规范明示行为与前置范围
-/
def check_d64efb7df639_26 : Rule :=
  ⟨"行政机关、公共企事业单位处理公共数据，", "本分句依上下文确定的适用主体", "", "遵循合法、正当、必要原则，在其法定职责范围内依照法律法规规定的条件和程序进行", .duty⟩
theorem rule_d64efb7df639_26 (e : Evidence) :
    review check_d64efb7df639_26 e = outcome check_d64efb7df639_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d64efb7df639_26.context = .yes ∧ e.party check_d64efb7df639_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d64efb7df639_26.action = .yes ∧ qualification check_d64efb7df639_26 e = .yes :=
  review_iff check_d64efb7df639_26 e
example : tests check_d64efb7df639_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第十九条（节选）　罚没、扣押财物收据必须在规定的范围和项目中使用，不得转借、转让和买卖，不得利用罚没、扣押财物收据从事违法活动。
局部规范明示行为与前置范围
-/
def check_f01f6b2c7517_19 : Rule :=
  ⟨"罚没、扣押财物收据", "本分句依上下文确定的适用主体", "", "在规定的范围和项目中使用", .duty⟩
theorem rule_f01f6b2c7517_19 (e : Evidence) :
    review check_f01f6b2c7517_19 e = outcome check_f01f6b2c7517_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_f01f6b2c7517_19.context = .yes ∧ e.party check_f01f6b2c7517_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f01f6b2c7517_19.action = .yes ∧ qualification check_f01f6b2c7517_19 e = .yes :=
  review_iff check_f01f6b2c7517_19 e
example : tests check_f01f6b2c7517_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十一条（节选）　对于生活不能自理、属于城市低保家庭或者农村特困户的见义勇为致残人员，在低保和正常补助之外，由其户籍所在地县级人民政府按月给予生活补助，还可以经其户籍所在地的县级人民政府民政部门批准入住福利机构，经费由人民政府统筹解决。
局部规范选项与范围
-/
def check_3fee857051a3_21 : Rule :=
  ⟨"对于生活不能自理、属于城市低保家庭或者农村特困户的见义勇为致残人员，在低保和正常补助之外，由其户籍所在地县级人民政府按月给予生活补助，还", "本分句依上下文确定的适用主体", "", "经其户籍所在地的县级人民政府民政部门批准入住福利机构，经费由人民政府统筹解决", .choice⟩
theorem rule_3fee857051a3_21 (e : Evidence) :
    review check_3fee857051a3_21 e = outcome check_3fee857051a3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fee857051a3_21.context = .yes ∧ e.party check_3fee857051a3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fee857051a3_21.action = .yes ∧ qualification check_3fee857051a3_21 e = .yes :=
  review_iff check_3fee857051a3_21 e
example : tests check_3fee857051a3_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十六条（节选）　在矿泉水水源保护区内，应采取有效措施，防止水土流失，保护植被，涵养水源。
局部规范明示行为与前置范围
-/
def check_c29aecaf7aab_26 : Rule :=
  ⟨"在矿泉水水源保护区内，", "本分句依上下文确定的适用主体", "", "采取有效措施，防止水土流失，保护植被，涵养水源", .duty⟩
theorem rule_c29aecaf7aab_26 (e : Evidence) :
    review check_c29aecaf7aab_26 e = outcome check_c29aecaf7aab_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_c29aecaf7aab_26.context = .yes ∧ e.party check_c29aecaf7aab_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c29aecaf7aab_26.action = .yes ∧ qualification check_c29aecaf7aab_26 e = .yes :=
  review_iff check_c29aecaf7aab_26 e
example : tests check_c29aecaf7aab_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
