import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第四条（节选）　市、区人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_95e45d76a4ab_4 : Rule := ⟨"市、区人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_95e45d76a4ab_4 (e : Evidence) :
    review check_95e45d76a4ab_4 e = .missing ↔ gap check_95e45d76a4ab_4 e :=
  gap_iff check_95e45d76a4ab_4 e
example : tests check_95e45d76a4ab_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市绿化的科学研究和科技成果转化应用，
加强工作
-/
def check_a3f9aa505df8_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市绿化的科学研究和科技成果转化应用"⟩
theorem rule_a3f9aa505df8_7 (e : Evidence) :
    review check_a3f9aa505df8_7 e = .missing ↔ gap check_a3f9aa505df8_7 e :=
  gap_iff check_a3f9aa505df8_7 e
example : tests check_a3f9aa505df8_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第九条（节选）　市、县（市）人民政府应当组织城市规划部门和城市绿化主管部门编制城市绿地系统规划，
组织活动
-/
def check_a3f9aa505df8_9 : Rule := ⟨"市、县（市）人民政府", .organize, "城市规划部门和城市绿化主管部门编制城市绿地系统规划"⟩
theorem rule_a3f9aa505df8_9 (e : Evidence) :
    review check_a3f9aa505df8_9 e = .missing ↔ gap check_a3f9aa505df8_9 e :=
  gap_iff check_a3f9aa505df8_9 e
example : tests check_a3f9aa505df8_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当加强对城乡生活垃圾分类管理工作的统一领导，
加强工作
-/
def check_bc323a212755_27 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城乡生活垃圾分类管理工作的统一领导"⟩
theorem rule_bc323a212755_27 (e : Evidence) :
    review check_bc323a212755_27 e = .missing ↔ gap check_bc323a212755_27 e :=
  gap_iff check_bc323a212755_27 e
example : tests check_bc323a212755_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第八条（节选）　市、县（市、区）住房和城乡建设部门应当组织编制海绵城市专项规划，
组织活动
-/
def check_521d6bdf6a3e_8 : Rule := ⟨"市、县（市、区）住房和城乡建设部门", .organize, "编制海绵城市专项规划"⟩
theorem rule_521d6bdf6a3e_8 (e : Evidence) :
    review check_521d6bdf6a3e_8 e = .missing ↔ gap check_521d6bdf6a3e_8 e :=
  gap_iff check_521d6bdf6a3e_8 e
example : tests check_521d6bdf6a3e_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第九条（节选）　市、县（市、区）人民政府应当组织实施主体功能区战略，
组织实施事项
-/
def check_5aec7c0eed10_9 : Rule := ⟨"市、县（市、区）人民政府", .organizeImplement, "主体功能区战略"⟩
theorem rule_5aec7c0eed10_9 (e : Evidence) :
    review check_5aec7c0eed10_9 e = .missing ↔ gap check_5aec7c0eed10_9 e :=
  gap_iff check_5aec7c0eed10_9 e
example : tests check_5aec7c0eed10_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强城乡地名管理。
加强工作
-/
def check_5aec7c0eed10_30 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城乡地名管理"⟩
theorem rule_5aec7c0eed10_30 (e : Evidence) :
    review check_5aec7c0eed10_30 e = .missing ↔ gap check_5aec7c0eed10_30 e :=
  gap_iff check_5aec7c0eed10_30 e
example : tests check_5aec7c0eed10_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第十九条（节选）　市、江源区人民政府及其有关部门应当加强对石人血泪山遗存及史料的挖掘、整理、征集、研究、保护、利用等工作，
加强工作
-/
def check_97fb5d52596e_19 : Rule := ⟨"市、江源区人民政府及其有关部门", .strengthen, "对石人血泪山遗存及史料的挖掘、整理、征集、研究、保护、利用等工作"⟩
theorem rule_97fb5d52596e_19 (e : Evidence) :
    review check_97fb5d52596e_19 e = .missing ↔ gap check_97fb5d52596e_19 e :=
  gap_iff check_97fb5d52596e_19 e
example : tests check_97fb5d52596e_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第十七条（节选）　市、江源区人民政府应当组织编制西北岔水库饮用水水污染事故处理应急预案，
组织活动
-/
def check_4c3cfbd4396d_17 : Rule := ⟨"市、江源区人民政府", .organize, "编制西北岔水库饮用水水污染事故处理应急预案"⟩
theorem rule_4c3cfbd4396d_17 (e : Evidence) :
    review check_4c3cfbd4396d_17 e = .missing ↔ gap check_4c3cfbd4396d_17 e :=
  gap_iff check_4c3cfbd4396d_17 e
example : tests check_4c3cfbd4396d_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
