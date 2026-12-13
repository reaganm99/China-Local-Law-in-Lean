import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第二条（节选）　法律、法规对农村住房建设管理已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_f78c0f63a0fc_2 : Rule :=
  ⟨"", "法律、法规对农村住房建设管理已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f78c0f63a0fc_2 (e : Evidence) :
    review check_f78c0f63a0fc_2 e = branch check_f78c0f63a0fc_2 ↔ matched check_f78c0f63a0fc_2 e :=
  branch_iff check_f78c0f63a0fc_2 e
example : tests check_f78c0f63a0fc_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_f78c0f63a0fc_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_f78c0f63a0fc_42 (e : Evidence) :
    review check_f78c0f63a0fc_42 e = branch check_f78c0f63a0fc_42 ↔ matched check_f78c0f63a0fc_42 e :=
  branch_iff check_f78c0f63a0fc_42 e
example : tests check_f78c0f63a0fc_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_a9765f70e928_54 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_a9765f70e928_54 (e : Evidence) :
    review check_a9765f70e928_54 e = branch check_a9765f70e928_54 ↔ matched check_a9765f70e928_54 e :=
  branch_iff check_a9765f70e928_54 e
example : tests check_a9765f70e928_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，依照其规定执行。
另有规定援引核对
-/
def check_bfba18517205_16 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_bfba18517205_16 (e : Evidence) :
    review check_bfba18517205_16 e = branch check_bfba18517205_16 ↔ matched check_bfba18517205_16 e :=
  branch_iff check_bfba18517205_16 e
example : tests check_bfba18517205_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
