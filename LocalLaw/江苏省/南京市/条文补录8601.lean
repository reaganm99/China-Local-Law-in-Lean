import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第六十条（节选）　业主大会成立前，应当将收益的百分之七十纳入住宅专项维修资金，但业主依法共同决定的除外。
义务事项明示除外核对
-/
def check_0d36b2fd5de1_60 : Rule :=
  ⟨"业主大会成立前，", .duty, "将收益的百分之七十纳入住宅专项维修资金", "业主依法共同决定的"⟩
theorem rule_0d36b2fd5de1_60 (e : Evidence) :
    (review check_0d36b2fd5de1_60 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0d36b2fd5de1_60.exception = .yes) ∧
    (review check_0d36b2fd5de1_60 e = ordinary check_0d36b2fd5de1_60.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0d36b2fd5de1_60.exception = .no ∧ e.happened check_0d36b2fd5de1_60.action = .yes) :=
  ⟨exception_iff check_0d36b2fd5de1_60 e, main_iff check_0d36b2fd5de1_60 e⟩
example : tests check_0d36b2fd5de1_60 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南京市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11
原文节选
第二十五条（节选）　农村公路建筑控制区内禁止修建建筑物和构筑物。公路路面防护、养护需要和必要的农田水利设施等建设除外。
禁止事项明示除外核对
-/
def check_a7603b28a18e_25 : Rule :=
  ⟨"农村公路建筑控制区内", .ban, "修建建筑物和构筑物", "公路路面防护、养护需要和必要的农田水利设施等建设"⟩
theorem rule_a7603b28a18e_25 (e : Evidence) :
    (review check_a7603b28a18e_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a7603b28a18e_25.exception = .yes) ∧
    (review check_a7603b28a18e_25 e = ordinary check_a7603b28a18e_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a7603b28a18e_25.exception = .no ∧ e.happened check_a7603b28a18e_25.action = .yes) :=
  ⟨exception_iff check_a7603b28a18e_25 e, main_iff check_a7603b28a18e_25 e⟩
example : tests check_a7603b28a18e_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十五条（节选）　除依法批准的重特大建设或者布局国家级重大项目以外，城镇弹性发展区在规划期内应当严格管控。
义务事项明示除外核对
-/
def check_569a40208a01_35 : Rule :=
  ⟨"城镇弹性发展区在规划期内", .duty, "严格管控", "依法批准的重特大建设或者布局国家级重大项目"⟩
theorem rule_569a40208a01_35 (e : Evidence) :
    (review check_569a40208a01_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_569a40208a01_35.exception = .yes) ∧
    (review check_569a40208a01_35 e = ordinary check_569a40208a01_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_569a40208a01_35.exception = .no ∧ e.happened check_569a40208a01_35.action = .yes) :=
  ⟨exception_iff check_569a40208a01_35 e, main_iff check_569a40208a01_35 e⟩
example : tests check_569a40208a01_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第二十七条（节选）　收件人或者代收人拒绝签字的，投递人员应当予以注明。当事人另有约定或者法律另有规定的除外。
义务事项明示除外核对
-/
def check_263f170233a2_27 : Rule :=
  ⟨"收件人或者代收人拒绝签字的，投递人员", .duty, "予以注明", "当事人另有约定或者法律另有规定的"⟩
theorem rule_263f170233a2_27 (e : Evidence) :
    (review check_263f170233a2_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_263f170233a2_27.exception = .yes) ∧
    (review check_263f170233a2_27 e = ordinary check_263f170233a2_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_263f170233a2_27.exception = .no ∧ e.happened check_263f170233a2_27.action = .yes) :=
  ⟨exception_iff check_263f170233a2_27 e, main_iff check_263f170233a2_27 e⟩
example : tests check_263f170233a2_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
