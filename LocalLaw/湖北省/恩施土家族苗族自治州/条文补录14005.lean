import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十六条（节选）　传统村落、民族村寨保护范围内传统建筑、特色民居所有权人死亡无法确定继承人或者所有权人下落不明的，可以由村（居）民委员会代管。
完整前件与可选分支
-/
def check_d877b82cdf5d_26 : Rule :=
  ⟨"传统村落、民族村寨保护范围内传统建筑、特色民居所有权人死亡无法确定继承人或者所有权人下落不明的", "可以由村（居）民委员会代管", .option⟩
theorem rule_d877b82cdf5d_26 (e : Evidence) :
    applyRule check_d877b82cdf5d_26 e = result check_d877b82cdf5d_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d877b82cdf5d_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d877b82cdf5d_26.response = .yes :=
  triggered_iff check_d877b82cdf5d_26 e
example : tests check_d877b82cdf5d_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十四条（节选）　因保护需要造成村（居）民合法权益受到损害的，应当协商给予补偿。
完整前件与应办分支
-/
def check_d877b82cdf5d_34 : Rule :=
  ⟨"因保护需要造成村（居）民合法权益受到损害的", "应当协商给予补偿", .duty⟩
theorem rule_d877b82cdf5d_34 (e : Evidence) :
    applyRule check_d877b82cdf5d_34 e = result check_d877b82cdf5d_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d877b82cdf5d_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d877b82cdf5d_34.response = .yes :=
  triggered_iff check_d877b82cdf5d_34 e
example : tests check_d877b82cdf5d_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_d877b82cdf5d_38 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_d877b82cdf5d_38 (e : Evidence) :
    applyRule check_d877b82cdf5d_38 e = result check_d877b82cdf5d_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d877b82cdf5d_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d877b82cdf5d_38.response = .yes :=
  triggered_iff check_d877b82cdf5d_38 e
example : tests check_d877b82cdf5d_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十九条（节选）　违反本办法规定，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_da81aaf6bfe0_19 : Rule :=
  ⟨"违反本办法规定，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_da81aaf6bfe0_19 (e : Evidence) :
    applyRule check_da81aaf6bfe0_19 e = result check_da81aaf6bfe0_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da81aaf6bfe0_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da81aaf6bfe0_19.response = .yes :=
  triggered_iff check_da81aaf6bfe0_19 e
example : tests check_da81aaf6bfe0_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第三十一条（节选）　违反本条例，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_5dcd7165284e_31 : Rule :=
  ⟨"违反本条例，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_5dcd7165284e_31 (e : Evidence) :
    applyRule check_5dcd7165284e_31 e = result check_5dcd7165284e_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5dcd7165284e_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5dcd7165284e_31.response = .yes :=
  triggered_iff check_5dcd7165284e_31 e
example : tests check_5dcd7165284e_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十六条（节选）　违反本条例，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_8aceb647e993_26 : Rule :=
  ⟨"违反本条例，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_8aceb647e993_26 (e : Evidence) :
    applyRule check_8aceb647e993_26 e = result check_8aceb647e993_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8aceb647e993_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8aceb647e993_26.response = .yes :=
  triggered_iff check_8aceb647e993_26 e
example : tests check_8aceb647e993_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第三十条（节选）　未经授权滥用冒用硒产品品牌、作虚假或引人误解的商业宣传以及其他不正当竞争行为的，由市场监管、农业农村等主管部门依法查处。
完整前件与指定办理分支
-/
def check_8aceb647e993_30 : Rule :=
  ⟨"未经授权滥用冒用硒产品品牌、作虚假或引人误解的商业宣传以及其他不正当竞争行为的", "由市场监管、农业农村等主管部门依法查处", .assignment⟩
theorem rule_8aceb647e993_30 (e : Evidence) :
    applyRule check_8aceb647e993_30 e = result check_8aceb647e993_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8aceb647e993_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8aceb647e993_30.response = .yes :=
  triggered_iff check_8aceb647e993_30 e
example : tests check_8aceb647e993_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十条（节选）　有异议的，可以采取召开联席会议等方式协商解决。
完整前件与可选分支
-/
def check_7d43e321c21c_20 : Rule :=
  ⟨"有异议的", "可以采取召开联席会议等方式协商解决", .option⟩
theorem rule_7d43e321c21c_20 (e : Evidence) :
    applyRule check_7d43e321c21c_20 e = result check_7d43e321c21c_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d43e321c21c_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d43e321c21c_20.response = .yes :=
  triggered_iff check_7d43e321c21c_20 e
example : tests check_7d43e321c21c_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十二条（节选）　违反本条例，法律、法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_7d43e321c21c_32 : Rule :=
  ⟨"违反本条例，法律、法规有规定的", "从其规定", .referral⟩
theorem rule_7d43e321c21c_32 (e : Evidence) :
    applyRule check_7d43e321c21c_32 e = result check_7d43e321c21c_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d43e321c21c_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d43e321c21c_32.response = .yes :=
  triggered_iff check_7d43e321c21c_32 e
example : tests check_7d43e321c21c_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第三十二条（节选）　违反本条例，法律法规有规定的，从其规定。
完整前件与适用依据分支
-/
def check_ed6b243ef825_32 : Rule :=
  ⟨"违反本条例，法律法规有规定的", "从其规定", .referral⟩
theorem rule_ed6b243ef825_32 (e : Evidence) :
    applyRule check_ed6b243ef825_32 e = result check_ed6b243ef825_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed6b243ef825_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed6b243ef825_32.response = .yes :=
  triggered_iff check_ed6b243ef825_32 e
example : tests check_ed6b243ef825_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
