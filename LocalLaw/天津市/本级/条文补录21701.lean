import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第四十四条（节选）　违反本条例，不服从管理的，城市道路管理部门可以暂扣其违法机具、物品，强行拆除或者清除其违法设施，由违法者支付拆除费用或者以料抵工。
局部规范选项与范围
-/
def check_8bb03f697d33_44 : Rule :=
  ⟨"违反本条例，不服从管理的", "城市道路管理部门", "", "暂扣其违法机具、物品，强行拆除或者清除其违法设施", .choice⟩
theorem rule_8bb03f697d33_44 (e : Evidence) :
    review check_8bb03f697d33_44 e = outcome check_8bb03f697d33_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bb03f697d33_44.context = .yes ∧ e.party check_8bb03f697d33_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bb03f697d33_44.action = .yes ∧ qualification check_8bb03f697d33_44 e = .yes :=
  review_iff check_8bb03f697d33_44 e
example : tests check_8bb03f697d33_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十八条（节选）　禁止在中心城区和区人民政府所在地人口密集地区，从事活禽销售或者现场屠宰交易。
局部禁止事项与适用对象
-/
def check_51f6bbf57ecc_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在中心城区和区人民政府所在地人口密集地区，从事活禽销售或者现场屠宰交易", .ban⟩
theorem rule_51f6bbf57ecc_28 (e : Evidence) :
    review check_51f6bbf57ecc_28 e = outcome check_51f6bbf57ecc_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_51f6bbf57ecc_28.context = .yes ∧ e.party check_51f6bbf57ecc_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51f6bbf57ecc_28.action = .yes ∧ qualification check_51f6bbf57ecc_28 e = .yes :=
  review_iff check_51f6bbf57ecc_28 e
example : tests check_51f6bbf57ecc_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文节选
第十九条（节选）　学校教职工应当平等对待学生,不得因学生的家庭背景、经济条件、学习成绩、行为习惯等因素对学生差别对待。
局部规范明示行为与前置范围
-/
def check_7c815777aa26_19 : Rule :=
  ⟨"学校教职工", "本分句依上下文确定的适用主体", "", "平等对待学生", .duty⟩
theorem rule_7c815777aa26_19 (e : Evidence) :
    review check_7c815777aa26_19 e = outcome check_7c815777aa26_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c815777aa26_19.context = .yes ∧ e.party check_7c815777aa26_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c815777aa26_19.action = .yes ∧ qualification check_7c815777aa26_19 e = .yes :=
  review_iff check_7c815777aa26_19 e
example : tests check_7c815777aa26_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
