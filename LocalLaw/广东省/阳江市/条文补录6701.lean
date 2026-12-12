import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第八条（节选）　在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的个人，应当遵守文明行为规范，
同一记录办理事项核对
-/
def check_f9df0532b0de_8 : Rule :=
  ⟨"在本市行政区域内居住、工作、生活、学习、旅游以及从事其他活动的个人，应当", false, .actObserve, "文明行为规范"⟩
theorem rule_f9df0532b0de_8 (e : Evidence) :
    review check_f9df0532b0de_8 e = .matched ↔ backed check_f9df0532b0de_8 e :=
  matched_iff check_f9df0532b0de_8 e
example : tests check_f9df0532b0de_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第十一条（节选）　采用集中处理方式的应当明确责任主体，
同一记录办理事项核对
-/
def check_9c88f3b46281_11 : Rule :=
  ⟨"采用集中处理方式的应当", false, .actSpecify, "责任主体"⟩
theorem rule_9c88f3b46281_11 (e : Evidence) :
    review check_9c88f3b46281_11 e = .matched ↔ backed check_9c88f3b46281_11 e :=
  matched_iff check_9c88f3b46281_11 e
example : tests check_9c88f3b46281_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第二十三条（节选）　对污染严重的畜禽养殖密集区域，市、县（市、区）人民政府应当制定综合治理方案，
同一记录办理事项核对
-/
def check_7819ce498627_23 : Rule :=
  ⟨"对污染严重的畜禽养殖密集区域，市、县（市、区）人民政府应当", false, .actMake, "综合治理方案"⟩
theorem rule_7819ce498627_23 (e : Evidence) :
    review check_7819ce498627_23 e = .matched ↔ backed check_7819ce498627_23 e :=
  matched_iff check_7819ce498627_23 e
example : tests check_7819ce498627_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十四条（节选）　在突发事件发生时及时启动应急预案，应当采取相应处置措施。
同一记录办理事项核对
-/
def check_e518e128b07e_14 : Rule :=
  ⟨"在突发事件发生时及时启动应急预案，应当", false, .actTake, "相应处置措施"⟩
theorem rule_e518e128b07e_14 (e : Evidence) :
    review check_e518e128b07e_14 e = .matched ↔ backed check_e518e128b07e_14 e :=
  matched_iff check_e518e128b07e_14 e
example : tests check_e518e128b07e_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
