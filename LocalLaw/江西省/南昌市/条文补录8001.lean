import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_34d68d0bc6cb_51 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_34d68d0bc6cb_51 (e : Evidence) :
    review check_34d68d0bc6cb_51 e = branch check_34d68d0bc6cb_51 ↔ matched check_34d68d0bc6cb_51 e :=
  branch_iff check_34d68d0bc6cb_51 e
example : tests check_34d68d0bc6cb_51 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南昌市城市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191690962063142
原文节选
第十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b73e223be60e_13 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b73e223be60e_13 (e : Evidence) :
    review check_b73e223be60e_13 e = branch check_b73e223be60e_13 ↔ matched check_b73e223be60e_13 e :=
  branch_iff check_b73e223be60e_13 e
example : tests check_b73e223be60e_13 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第九条（节选）　全部使用非国有资金投资的建设工程可以直接发包，法律法规另有规定的除外。
另有规定例外核对
-/
def check_dd59a274bea0_9 : Rule :=
  ⟨"全部使用非国有资金投资的建设工程可以直接发包，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_dd59a274bea0_9 (e : Evidence) :
    review check_dd59a274bea0_9 e = branch check_dd59a274bea0_9 ↔ matched check_dd59a274bea0_9 e :=
  branch_iff check_dd59a274bea0_9 e
example : tests check_dd59a274bea0_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b95c3b1f5bf4_48 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b95c3b1f5bf4_48 (e : Evidence) :
    review check_b95c3b1f5bf4_48 e = branch check_b95c3b1f5bf4_48 ↔ matched check_b95c3b1f5bf4_48 e :=
  branch_iff check_b95c3b1f5bf4_48 e
example : tests check_b95c3b1f5bf4_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南昌市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
原文节选
第四十条（节选）　违反本条例的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_0b990ed5de5e_40 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_0b990ed5de5e_40 (e : Evidence) :
    review check_0b990ed5de5e_40 e = branch check_0b990ed5de5e_40 ↔ matched check_0b990ed5de5e_40 e :=
  branch_iff check_0b990ed5de5e_40 e
example : tests check_0b990ed5de5e_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第四十三条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_acf80030145a_43 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_acf80030145a_43 (e : Evidence) :
    review check_acf80030145a_43 e = branch check_acf80030145a_43 ↔ matched check_acf80030145a_43 e :=
  branch_iff check_acf80030145a_43 e
example : tests check_acf80030145a_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
