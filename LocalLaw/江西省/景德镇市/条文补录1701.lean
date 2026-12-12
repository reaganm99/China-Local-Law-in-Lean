import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第七条（节选）　市、县（市、区）人民政府和高新技术产业开发区管理委员会、昌南新区管理委员会以及有关部门应当组织开展城市山体保护相关法律法规和科普知识的宣传教育，
组织开展活动
-/
def check_01a0ac92ed24_7 : Rule := ⟨"市、县（市、区）人民政府和高新技术产业开发区管理委员会、昌南新区管理委员会以及有关部门", .organizeConduct, "城市山体保护相关法律法规和科普知识的宣传教育"⟩
theorem rule_01a0ac92ed24_7 (e : Evidence) :
    review check_01a0ac92ed24_7 e = .missing ↔ gap check_01a0ac92ed24_7 e :=
  gap_iff check_01a0ac92ed24_7 e
example : tests check_01a0ac92ed24_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第十一条（节选）　市人民政府应当组织编制御窑厂遗址保护规划，
组织活动
-/
def check_8e12f0863989_11 : Rule := ⟨"市人民政府", .organize, "编制御窑厂遗址保护规划"⟩
theorem rule_8e12f0863989_11 (e : Evidence) :
    review check_8e12f0863989_11 e = .missing ↔ gap check_8e12f0863989_11 e :=
  gap_iff check_8e12f0863989_11 e
example : tests check_8e12f0863989_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市路网建设，
加强工作
-/
def check_25e421d70eb8_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市路网建设"⟩
theorem rule_25e421d70eb8_7 (e : Evidence) :
    review check_25e421d70eb8_7 e = .missing ↔ gap check_25e421d70eb8_7 e :=
  gap_iff check_25e421d70eb8_7 e
example : tests check_25e421d70eb8_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a44b58eb85ded
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织交通运输、城市管理、公安机关交通管理等部门，
组织活动
-/
def check_25e421d70eb8_21 : Rule := ⟨"市、县（市、区）人民政府", .organize, "交通运输、城市管理、公安机关交通管理等部门"⟩
theorem rule_25e421d70eb8_21 (e : Evidence) :
    review check_25e421d70eb8_21 e = .missing ↔ gap check_25e421d70eb8_21 e :=
  gap_iff check_25e421d70eb8_21 e
example : tests check_25e421d70eb8_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强陶瓷文化传承创新工作的领导、组织和协调，
加强工作
-/
def check_1b8a3df69929_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "陶瓷文化传承创新工作的领导、组织和协调"⟩
theorem rule_1b8a3df69929_5 (e : Evidence) :
    review check_1b8a3df69929_5 e = .missing ↔ gap check_1b8a3df69929_5 e :=
  gap_iff check_1b8a3df69929_5 e
example : tests check_1b8a3df69929_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当加强陶瓷文化的宣传，
加强工作
-/
def check_1b8a3df69929_31 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "陶瓷文化的宣传"⟩
theorem rule_1b8a3df69929_31 (e : Evidence) :
    review check_1b8a3df69929_31 e = .missing ↔ gap check_1b8a3df69929_31 e :=
  gap_iff check_1b8a3df69929_31 e
example : tests check_1b8a3df69929_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
