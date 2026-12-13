import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_c6344acd3aa4_44 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_c6344acd3aa4_44 (e : Evidence) :
    review check_c6344acd3aa4_44 e = branch check_c6344acd3aa4_44 ↔ matched check_c6344acd3aa4_44 e :=
  branch_iff check_c6344acd3aa4_44 e
example : tests check_c6344acd3aa4_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_b5b0f644db03_39 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_b5b0f644db03_39 (e : Evidence) :
    review check_b5b0f644db03_39 e = branch check_b5b0f644db03_39 ↔ matched check_b5b0f644db03_39 e :=
  branch_iff check_b5b0f644db03_39 e
example : tests check_b5b0f644db03_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_49e04f2055dd_31 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_49e04f2055dd_31 (e : Evidence) :
    review check_49e04f2055dd_31 e = branch check_49e04f2055dd_31 ↔ matched check_49e04f2055dd_31 e :=
  branch_iff check_49e04f2055dd_31 e
example : tests check_49e04f2055dd_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_714b3f54f059_39 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_714b3f54f059_39 (e : Evidence) :
    review check_714b3f54f059_39 e = branch check_714b3f54f059_39 ↔ matched check_714b3f54f059_39 e :=
  branch_iff check_714b3f54f059_39 e
example : tests check_714b3f54f059_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192e16bd4024271
原文节选
第十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_c3134cfab60c_19 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_c3134cfab60c_19 (e : Evidence) :
    review check_c3134cfab60c_19 e = branch check_c3134cfab60c_19 ↔ matched check_c3134cfab60c_19 e :=
  branch_iff check_c3134cfab60c_19 e
example : tests check_c3134cfab60c_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，适用其规定。
另有规定援引核对
-/
def check_cbe634df6daf_57 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已作出处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_cbe634df6daf_57 (e : Evidence) :
    review check_cbe634df6daf_57 e = branch check_cbe634df6daf_57 ↔ matched check_cbe634df6daf_57 e :=
  branch_iff check_cbe634df6daf_57 e
example : tests check_cbe634df6daf_57 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第四十四条（节选）　违反本条例规定的其他不文明行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_f0eecf66679a_44 : Rule :=
  ⟨"违反本条例规定的其他不文明行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f0eecf66679a_44 (e : Evidence) :
    review check_f0eecf66679a_44 e = branch check_f0eecf66679a_44 ↔ matched check_f0eecf66679a_44 e :=
  branch_iff check_f0eecf66679a_44 e
example : tests check_f0eecf66679a_44 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第三十七条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_184970c0b804_37 : Rule :=
  ⟨"违反本条例规定的其他行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_184970c0b804_37 (e : Evidence) :
    review check_184970c0b804_37 e = branch check_184970c0b804_37 ↔ matched check_184970c0b804_37 e :=
  branch_iff check_184970c0b804_37 e
example : tests check_184970c0b804_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_0193af348d4b_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_0193af348d4b_42 (e : Evidence) :
    review check_0193af348d4b_42 e = branch check_0193af348d4b_42 ↔ matched check_0193af348d4b_42 e :=
  branch_iff check_0193af348d4b_42 e
example : tests check_0193af348d4b_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_12aaa2da370d_47 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_12aaa2da370d_47 (e : Evidence) :
    review check_12aaa2da370d_47 e = branch check_12aaa2da370d_47 ↔ matched check_12aaa2da370d_47 e :=
  branch_iff check_12aaa2da370d_47 e
example : tests check_12aaa2da370d_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
