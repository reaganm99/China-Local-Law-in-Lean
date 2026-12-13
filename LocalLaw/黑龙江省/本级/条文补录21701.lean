import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十五条（节选）　禁止任何单位和个人收购、加工、销售地质公园内的浮石、景石、火山砾、火山渣等地质遗迹产品、物品，或者将上述产品、物品运出地质公园。
局部禁止事项与适用对象
-/
def check_c8471662bcb3_25 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人收购、加工、销售地质公园内的浮石、景石、火山砾、火山渣等地质遗迹产品、物品，或者将上述产品、物品运出地质公园", .ban⟩
theorem rule_c8471662bcb3_25 (e : Evidence) :
    review check_c8471662bcb3_25 e = outcome check_c8471662bcb3_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8471662bcb3_25.context = .yes ∧ e.party check_c8471662bcb3_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8471662bcb3_25.action = .yes ∧ qualification check_c8471662bcb3_25 e = .yes :=
  review_iff check_c8471662bcb3_25 e
example : tests check_c8471662bcb3_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十三条（节选）　上级政府应采取各种措施，通过各种渠道，培养少数民族干部和经济管理、教育、科技人才。
局部规范明示行为与前置范围
-/
def check_8d80eb2d91e9_33 : Rule :=
  ⟨"本条适用范围与共同条件", "上级政府", "", "采取各种措施，通过各种渠道，培养少数民族干部和经济管理、教育、科技人才", .duty⟩
theorem rule_8d80eb2d91e9_33 (e : Evidence) :
    review check_8d80eb2d91e9_33 e = outcome check_8d80eb2d91e9_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d80eb2d91e9_33.context = .yes ∧ e.party check_8d80eb2d91e9_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d80eb2d91e9_33.action = .yes ∧ qualification check_8d80eb2d91e9_33 e = .yes :=
  review_iff check_8d80eb2d91e9_33 e
example : tests check_8d80eb2d91e9_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
