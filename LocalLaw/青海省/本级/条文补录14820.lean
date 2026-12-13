import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第五条（节选）　省人大常委会主任因健康情况不能工作或者缺位时，由省人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止。
所列场合的承办核对
-/
def check_68dd06430c95_5 : Rule :=
  ⟨"省人大常委会主任因健康情况不能工作或者缺位时", .atOccasion, "省人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者人民代表大会选出新的主任为止"⟩
theorem rule_68dd06430c95_5 (e : Evidence) :
    review check_68dd06430c95_5 e = .recorded ↔ e.scope check_68dd06430c95_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_68dd06430c95_5 e = .yes ∧ e.office check_68dd06430c95_5.handling = .yes ∧
      e.action check_68dd06430c95_5.handling = .yes :=
  recorded_iff check_68dd06430c95_5 e
example : tests check_68dd06430c95_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十条（节选）　任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，西宁铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员，由省高级人民法院院长提请。
明列事项的承办核对
-/
def check_68dd06430c95_20 : Rule :=
  ⟨"任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员，西宁铁路运输法院院长、副院长、审判委员会委员、庭长、副庭长、审判员", .matter, "省高级人民法院院长提请"⟩
theorem rule_68dd06430c95_20 (e : Evidence) :
    review check_68dd06430c95_20 e = .recorded ↔ e.scope check_68dd06430c95_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_68dd06430c95_20 e = .yes ∧ e.office check_68dd06430c95_20.handling = .yes ∧
      e.action check_68dd06430c95_20.handling = .yes :=
  recorded_iff check_68dd06430c95_20 e
example : tests check_68dd06430c95_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十一条（节选）　批准撤换西宁市、海东市、各自治州人民法院院长的职务，由该级人大常委会作出决定，报省高级人民法院院长提请省人大常委会批准。
明列事项的承办核对
-/
def check_68dd06430c95_21 : Rule :=
  ⟨"批准撤换西宁市、海东市、各自治州人民法院院长的职务", .matter, "该级人大常委会作出决定，报省高级人民法院院长提请省人大常委会批准"⟩
theorem rule_68dd06430c95_21 (e : Evidence) :
    review check_68dd06430c95_21 e = .recorded ↔ e.scope check_68dd06430c95_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_68dd06430c95_21 e = .yes ∧ e.office check_68dd06430c95_21.handling = .yes ∧
      e.action check_68dd06430c95_21.handling = .yes :=
  recorded_iff check_68dd06430c95_21 e
example : tests check_68dd06430c95_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十二条（节选）　任免省人民检察院副检察长、检察委员会委员、检察员，省人民检察院派出的人民检察院和西宁铁路运输检察院检察长、副检察长、检察委员会委员、检察员，由省人民检察院检察长提请。
明列事项的承办核对
-/
def check_68dd06430c95_22 : Rule :=
  ⟨"任免省人民检察院副检察长、检察委员会委员、检察员，省人民检察院派出的人民检察院和西宁铁路运输检察院检察长、副检察长、检察委员会委员、检察员", .matter, "省人民检察院检察长提请"⟩
theorem rule_68dd06430c95_22 (e : Evidence) :
    review check_68dd06430c95_22 e = .recorded ↔ e.scope check_68dd06430c95_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_68dd06430c95_22 e = .yes ∧ e.office check_68dd06430c95_22.handling = .yes ∧
      e.action check_68dd06430c95_22.handling = .yes :=
  recorded_iff check_68dd06430c95_22 e
example : tests check_68dd06430c95_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171ab19b6661018
原文节选
第二十四条（节选）　请求辞职的人员，由本人向省人大常委会提出书面辞职请求。
明列事项的承办核对
-/
def check_68dd06430c95_24 : Rule :=
  ⟨"请求辞职的人员", .matter, "本人向省人大常委会提出书面辞职请求"⟩
theorem rule_68dd06430c95_24 (e : Evidence) :
    review check_68dd06430c95_24 e = .recorded ↔ e.scope check_68dd06430c95_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_68dd06430c95_24 e = .yes ∧ e.office check_68dd06430c95_24.handling = .yes ∧
      e.action check_68dd06430c95_24.handling = .yes :=
  recorded_iff check_68dd06430c95_24 e
example : tests check_68dd06430c95_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第二十二条（节选）　农业机械所使用的牌证、表册等，由省农业机械管理部门的安全监督管理机构监制。
明列事项的承办核对
-/
def check_1da674b2f354_22 : Rule :=
  ⟨"农业机械所使用的牌证、表册等", .matter, "省农业机械管理部门的安全监督管理机构监制"⟩
theorem rule_1da674b2f354_22 (e : Evidence) :
    review check_1da674b2f354_22 e = .recorded ↔ e.scope check_1da674b2f354_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1da674b2f354_22 e = .yes ∧ e.office check_1da674b2f354_22.handling = .yes ∧
      e.action check_1da674b2f354_22.handling = .yes :=
  recorded_iff check_1da674b2f354_22 e
example : tests check_1da674b2f354_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第九条（节选）　对在国务院和省人民政府批准规划范围内实施退耕还草的土地，由县级以上人民政府林业草原主管部门核实登记，依法履行土地用途变更手续，发放草原使用证。
明列事项的承办核对
-/
def check_d4ff5d87c899_9 : Rule :=
  ⟨"对在国务院和省人民政府批准规划范围内实施退耕还草的土地", .matter, "县级以上人民政府林业草原主管部门核实登记，依法履行土地用途变更手续，发放草原使用证"⟩
theorem rule_d4ff5d87c899_9 (e : Evidence) :
    review check_d4ff5d87c899_9 e = .recorded ↔ e.scope check_d4ff5d87c899_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d4ff5d87c899_9 e = .yes ∧ e.office check_d4ff5d87c899_9.handling = .yes ∧
      e.action check_d4ff5d87c899_9.handling = .yes :=
  recorded_iff check_d4ff5d87c899_9 e
example : tests check_d4ff5d87c899_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
