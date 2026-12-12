import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第八条（节选）　市、县级人民政府应当加强赣南客家围屋保护的研究、宣传、教育工作，
加强工作
-/
def check_c6344acd3aa4_8 : Rule := ⟨"市、县级人民政府", .strengthen, "赣南客家围屋保护的研究、宣传、教育工作"⟩
theorem rule_c6344acd3aa4_8 (e : Evidence) :
    review check_c6344acd3aa4_8 e = .missing ↔ gap check_c6344acd3aa4_8 e :=
  gap_iff check_c6344acd3aa4_8 e
example : tests check_c6344acd3aa4_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十五条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当加强农村住房建设质量安全工作的检查和指导。
加强工作
-/
def check_714b3f54f059_25 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", .strengthen, "农村住房建设质量安全工作的检查和指导"⟩
theorem rule_714b3f54f059_25 (e : Evidence) :
    review check_714b3f54f059_25 e = .missing ↔ gap check_714b3f54f059_25 e :=
  gap_iff check_714b3f54f059_25 e
example : tests check_714b3f54f059_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当加强城市排水和污水集中处理设施的建设、监督和管理，
加强工作
-/
def check_cbe634df6daf_24 : Rule := ⟨"县级以上人民政府及其有关部门", .strengthen, "城市排水和污水集中处理设施的建设、监督和管理"⟩
theorem rule_cbe634df6daf_24 (e : Evidence) :
    review check_cbe634df6daf_24 e = .missing ↔ gap check_cbe634df6daf_24 e :=
  gap_iff check_cbe634df6daf_24 e
example : tests check_cbe634df6daf_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当加强扬尘污染防治法律法规的宣传教育，
加强工作
-/
def check_7c48223a669e_8 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "扬尘污染防治法律法规的宣传教育"⟩
theorem rule_7c48223a669e_8 (e : Evidence) :
    review check_7c48223a669e_8 e = .missing ↔ gap check_7c48223a669e_8 e :=
  gap_iff check_7c48223a669e_8 e
example : tests check_7c48223a669e_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第四条（节选）　市、县级人民政府应当加强对水土保持工作的统一领导，
加强工作
-/
def check_184970c0b804_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对水土保持工作的统一领导"⟩
theorem rule_184970c0b804_4 (e : Evidence) :
    review check_184970c0b804_4 e = .missing ↔ gap check_184970c0b804_4 e :=
  gap_iff check_184970c0b804_4 e
example : tests check_184970c0b804_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第十条（节选）　市、县（市、区）人民政府应当组织编制燃气应急预案，
组织活动
-/
def check_0193af348d4b_10 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制燃气应急预案"⟩
theorem rule_0193af348d4b_10 (e : Evidence) :
    review check_0193af348d4b_10 e = .missing ↔ gap check_0193af348d4b_10 e :=
  gap_iff check_0193af348d4b_10 e
example : tests check_0193af348d4b_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
