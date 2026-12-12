import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十九条（节选）　主管法规实施的部门应当加强法规的宣传和贯彻落实，
加强工作
-/
def check_a97c2fdcdf8b_69 : Rule := ⟨"主管法规实施的部门", .strengthen, "法规的宣传和贯彻落实"⟩
theorem rule_a97c2fdcdf8b_69 (e : Evidence) :
    review check_a97c2fdcdf8b_69 e = .missing ↔ gap check_a97c2fdcdf8b_69 e :=
  gap_iff check_a97c2fdcdf8b_69 e
example : tests check_a97c2fdcdf8b_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第六条（节选）　市、县（区）人民政府应当加强大气环境保护宣传和普及工作，
加强工作
-/
def check_63f46cd41419_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "大气环境保护宣传和普及工作"⟩
theorem rule_63f46cd41419_6 (e : Evidence) :
    review check_63f46cd41419_6 e = .missing ↔ gap check_63f46cd41419_6 e :=
  gap_iff check_63f46cd41419_6 e
example : tests check_63f46cd41419_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内政务服务工作的领导，
加强工作
-/
def check_04c9c217521d_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内政务服务工作的领导"⟩
theorem rule_04c9c217521d_4 (e : Evidence) :
    review check_04c9c217521d_4 e = .missing ↔ gap check_04c9c217521d_4 e :=
  gap_iff check_04c9c217521d_4 e
example : tests check_04c9c217521d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第四条（节选）　市、沿海县级人民政府应当加强对本行政区域内海域养殖污染防治工作的统一领导，
加强工作
-/
def check_d9b4be4ef8e4_4 : Rule := ⟨"市、沿海县级人民政府", .strengthen, "对本行政区域内海域养殖污染防治工作的统一领导"⟩
theorem rule_d9b4be4ef8e4_4 (e : Evidence) :
    review check_d9b4be4ef8e4_4 e = .missing ↔ gap check_d9b4be4ef8e4_4 e :=
  gap_iff check_d9b4be4ef8e4_4 e
example : tests check_d9b4be4ef8e4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文节选
第十五条（节选）　市、县级人民政府应当组织编制饮用水水源地突发环境事件应急预案。
组织活动
-/
def check_2b80cc9487a2_15 : Rule := ⟨"市、县级人民政府", .organize, "编制饮用水水源地突发环境事件应急预案"⟩
theorem rule_2b80cc9487a2_15 (e : Evidence) :
    review check_2b80cc9487a2_15 e = .missing ↔ gap check_2b80cc9487a2_15 e :=
  gap_iff check_2b80cc9487a2_15 e
example : tests check_2b80cc9487a2_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
