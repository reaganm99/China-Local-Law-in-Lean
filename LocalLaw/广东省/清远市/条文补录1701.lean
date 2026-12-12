import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对传统村落保护和利用工作的领导，
加强工作
-/
def check_67f62a34b363_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对传统村落保护和利用工作的领导"⟩
theorem rule_67f62a34b363_3 (e : Evidence) :
    review check_67f62a34b363_3 e = .missing ↔ gap check_67f62a34b363_3 e :=
  gap_iff check_67f62a34b363_3 e
example : tests check_67f62a34b363_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第四条（节选）　市、县级人民政府应当加强对住宅小区物业管理活动监督管理工作的领导和组织，
加强工作
-/
def check_5f4a28452e50_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对住宅小区物业管理活动监督管理工作的领导和组织"⟩
theorem rule_5f4a28452e50_4 (e : Evidence) :
    review check_5f4a28452e50_4 e = .missing ↔ gap check_5f4a28452e50_4 e :=
  gap_iff check_5f4a28452e50_4 e
example : tests check_5f4a28452e50_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十条（节选）　市、英德市人民政府有关主管部门应当加强对英德红茶加工的指导和服务，
加强工作
-/
def check_91177504fb57_10 : Rule := ⟨"市、英德市人民政府有关主管部门", .strengthen, "对英德红茶加工的指导和服务"⟩
theorem rule_91177504fb57_10 (e : Evidence) :
    review check_91177504fb57_10 e = .missing ↔ gap check_91177504fb57_10 e :=
  gap_iff check_91177504fb57_10 e
example : tests check_91177504fb57_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十四条（节选）　市、英德市人民政府应当加强茶叶技术推广机构建设，
加强工作
-/
def check_91177504fb57_24 : Rule := ⟨"市、英德市人民政府", .strengthen, "茶叶技术推广机构建设"⟩
theorem rule_91177504fb57_24 (e : Evidence) :
    review check_91177504fb57_24 e = .missing ↔ gap check_91177504fb57_24 e :=
  gap_iff check_91177504fb57_24 e
example : tests check_91177504fb57_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第二十七条（节选）　市、英德市人民政府农业农村、林业等主管部门应当加强英德茶树种质资源的保护，
加强工作
-/
def check_91177504fb57_27 : Rule := ⟨"市、英德市人民政府农业农村、林业等主管部门", .strengthen, "英德茶树种质资源的保护"⟩
theorem rule_91177504fb57_27 (e : Evidence) :
    review check_91177504fb57_27 e = .missing ↔ gap check_91177504fb57_27 e :=
  gap_iff check_91177504fb57_27 e
example : tests check_91177504fb57_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第八十条（节选）　市人民代表大会有关的专门委员会、常务委员会办事机构和有关工作机构应当加强立法宣传工作，
加强工作
-/
def check_90a8829823c6_80 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会办事机构和有关工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_90a8829823c6_80 (e : Evidence) :
    review check_90a8829823c6_80 e = .missing ↔ gap check_90a8829823c6_80 e :=
  gap_iff check_90a8829823c6_80 e
example : tests check_90a8829823c6_80 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十三条（节选）　市、县（市、区）人民政府应当组织气象主管机构和有关部门开展暴雨灾害普查，
组织活动
-/
def check_c983fd148268_13 : Rule := ⟨"市、县（市、区）人民政府", .organize, "气象主管机构和有关部门开展暴雨灾害普查"⟩
theorem rule_c983fd148268_13 (e : Evidence) :
    review check_c983fd148268_13 e = .missing ↔ gap check_c983fd148268_13 e :=
  gap_iff check_c983fd148268_13 e
example : tests check_c983fd148268_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强暴雨灾害防御重点区域的防御暴雨基础能力建设和供电、供水、通信保障。
加强工作
-/
def check_c983fd148268_14 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "暴雨灾害防御重点区域的防御暴雨基础能力建设和供电、供水、通信保障"⟩
theorem rule_c983fd148268_14 (e : Evidence) :
    review check_c983fd148268_14 e = .missing ↔ gap check_c983fd148268_14 e :=
  gap_iff check_c983fd148268_14 e
example : tests check_c983fd148268_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强补充耕地项目的后期种植管护，
加强工作
-/
def check_c8a1bde6f8be_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "补充耕地项目的后期种植管护"⟩
theorem rule_c8a1bde6f8be_11 (e : Evidence) :
    review check_c8a1bde6f8be_11 e = .missing ↔ gap check_c8a1bde6f8be_11 e :=
  gap_iff check_c8a1bde6f8be_11 e
example : tests check_c8a1bde6f8be_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当组织开展撂荒耕地整治，
组织开展活动
-/
def check_c8a1bde6f8be_14 : Rule := ⟨"市、县（市、区）人民政府", .organizeConduct, "撂荒耕地整治"⟩
theorem rule_c8a1bde6f8be_14 (e : Evidence) :
    review check_c8a1bde6f8be_14 e = .missing ↔ gap check_c8a1bde6f8be_14 e :=
  gap_iff check_c8a1bde6f8be_14 e
example : tests check_c8a1bde6f8be_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强非物质文化遗产保护人才队伍建设，
加强工作
-/
def check_c8746c05a9b6_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "非物质文化遗产保护人才队伍建设"⟩
theorem rule_c8746c05a9b6_25 (e : Evidence) :
    review check_c8746c05a9b6_25 e = .missing ↔ gap check_c8746c05a9b6_25 e :=
  gap_iff check_c8746c05a9b6_25 e
example : tests check_c8746c05a9b6_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
