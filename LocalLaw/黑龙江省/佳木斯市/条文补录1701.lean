import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《佳木斯市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强垃圾源头减量和分类工作，
加强工作
-/
def check_a084b2183d8e_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "垃圾源头减量和分类工作"⟩
theorem rule_a084b2183d8e_11 (e : Evidence) :
    review check_a084b2183d8e_11 e = .missing ↔ gap check_a084b2183d8e_11 e :=
  gap_iff check_a084b2183d8e_11 e
example : tests check_a084b2183d8e_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73
原文节选
第二十五条（节选）　公安机关交通管理、城市管理综合执法部门应当加强日常巡逻检查，
加强工作
-/
def check_8f469c6285a3_25 : Rule := ⟨"公安机关交通管理、城市管理综合执法部门", .strengthen, "日常巡逻检查"⟩
theorem rule_8f469c6285a3_25 (e : Evidence) :
    review check_8f469c6285a3_25 e = .missing ↔ gap check_8f469c6285a3_25 e :=
  gap_iff check_8f469c6285a3_25 e
example : tests check_8f469c6285a3_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第四条（节选）　市、县(市、区)人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_ef3f9f89286a_4 : Rule := ⟨"市、县(市、区)人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_ef3f9f89286a_4 (e : Evidence) :
    review check_ef3f9f89286a_4 e = .missing ↔ gap check_ef3f9f89286a_4 e :=
  gap_iff check_ef3f9f89286a_4 e
example : tests check_ef3f9f89286a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对电梯安全工作的领导，
加强工作
-/
def check_f9bdb0fbea7b_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_f9bdb0fbea7b_3 (e : Evidence) :
    review check_f9bdb0fbea7b_3 e = .missing ↔ gap check_f9bdb0fbea7b_3 e :=
  gap_iff check_f9bdb0fbea7b_3 e
example : tests check_f9bdb0fbea7b_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《佳木斯市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强红色文化资源保护的宣传教育，
加强工作
-/
def check_1215724c5a0a_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "红色文化资源保护的宣传教育"⟩
theorem rule_1215724c5a0a_25 (e : Evidence) :
    review check_1215724c5a0a_25 e = .missing ↔ gap check_1215724c5a0a_25 e :=
  gap_iff check_1215724c5a0a_25 e
example : tests check_1215724c5a0a_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
