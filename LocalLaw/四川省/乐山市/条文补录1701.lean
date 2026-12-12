import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十五条（节选）　乐山大佛保护管理机构应当加强智慧旅游建设；
加强工作
-/
def check_97f6520b1cbd_25 : Rule := ⟨"乐山大佛保护管理机构", .strengthen, "智慧旅游建设"⟩
theorem rule_97f6520b1cbd_25 (e : Evidence) :
    review check_97f6520b1cbd_25 e = .missing ↔ gap check_97f6520b1cbd_25 e :=
  gap_iff check_97f6520b1cbd_25 e
example : tests check_97f6520b1cbd_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市管理工作的领导，
加强工作
-/
def check_2aaf9b5d74ea_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市管理工作的领导"⟩
theorem rule_2aaf9b5d74ea_4 (e : Evidence) :
    review check_2aaf9b5d74ea_4 e = .missing ↔ gap check_2aaf9b5d74ea_4 e :=
  gap_iff check_2aaf9b5d74ea_4 e
example : tests check_2aaf9b5d74ea_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第二十一条（节选）　市场管理人和环境卫生责任人应当加强市场环境卫生管理，
加强工作
-/
def check_2aaf9b5d74ea_21 : Rule := ⟨"市场管理人和环境卫生责任人", .strengthen, "市场环境卫生管理"⟩
theorem rule_2aaf9b5d74ea_21 (e : Evidence) :
    review check_2aaf9b5d74ea_21 e = .missing ↔ gap check_2aaf9b5d74ea_21 e :=
  gap_iff check_2aaf9b5d74ea_21 e
example : tests check_2aaf9b5d74ea_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强建筑垃圾、危险废物集中处置能力建设，
加强工作
-/
def check_2aaf9b5d74ea_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "建筑垃圾、危险废物集中处置能力建设"⟩
theorem rule_2aaf9b5d74ea_26 (e : Evidence) :
    review check_2aaf9b5d74ea_26 e = .missing ↔ gap check_2aaf9b5d74ea_26 e :=
  gap_iff check_2aaf9b5d74ea_26 e
example : tests check_2aaf9b5d74ea_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第七条（节选）　畜禽、水产养殖相关行业协会应当加强畜禽、水产养殖污染防治的行业自律和诚信建设，
加强工作
-/
def check_5e7772b01814_7 : Rule := ⟨"畜禽、水产养殖相关行业协会", .strengthen, "畜禽、水产养殖污染防治的行业自律和诚信建设"⟩
theorem rule_5e7772b01814_7 (e : Evidence) :
    review check_5e7772b01814_7 e = .missing ↔ gap check_5e7772b01814_7 e :=
  gap_iff check_5e7772b01814_7 e
example : tests check_5e7772b01814_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第八条（节选）　市、县级人民政府应当组织生态环境、农业农村、自然资源和规划、林业园林等有关部门，
组织活动
-/
def check_5e7772b01814_8 : Rule := ⟨"市、县级人民政府", .organize, "生态环境、农业农村、自然资源和规划、林业园林等有关部门"⟩
theorem rule_5e7772b01814_8 (e : Evidence) :
    review check_5e7772b01814_8 e = .missing ↔ gap check_5e7772b01814_8 e :=
  gap_iff check_5e7772b01814_8 e
example : tests check_5e7772b01814_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十九条（节选）　峨眉山保护管理机构应当加强智慧旅游建设；
加强工作
-/
def check_6ddf28d3f5e0_29 : Rule := ⟨"峨眉山保护管理机构", .strengthen, "智慧旅游建设"⟩
theorem rule_6ddf28d3f5e0_29 (e : Evidence) :
    review check_6ddf28d3f5e0_29 e = .missing ↔ gap check_6ddf28d3f5e0_29 e :=
  gap_iff check_6ddf28d3f5e0_29 e
example : tests check_6ddf28d3f5e0_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
