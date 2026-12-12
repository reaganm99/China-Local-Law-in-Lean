import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十一条（节选）　市、县（区）人民政府应当加强冰雪产业品牌培育和保护，
加强工作
-/
def check_eddd041e01e6_11 : Rule := ⟨"市、县（区）人民政府", .strengthen, "冰雪产业品牌培育和保护"⟩
theorem rule_eddd041e01e6_11 (e : Evidence) :
    review check_eddd041e01e6_11 e = .missing ↔ gap check_eddd041e01e6_11 e :=
  gap_iff check_eddd041e01e6_11 e
example : tests check_eddd041e01e6_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第十三条（节选）　市、县（区）人民政府应当加强冰雪体育特色学校建设，
加强工作
-/
def check_eddd041e01e6_13 : Rule := ⟨"市、县（区）人民政府", .strengthen, "冰雪体育特色学校建设"⟩
theorem rule_eddd041e01e6_13 (e : Evidence) :
    review check_eddd041e01e6_13 e = .missing ↔ gap check_eddd041e01e6_13 e :=
  gap_iff check_eddd041e01e6_13 e
example : tests check_eddd041e01e6_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第九条（节选）　市、县（区）人民政府及相关主管部门应当加强城市绿化的宣传教育，
加强工作
-/
def check_3394170469fc_9 : Rule := ⟨"市、县（区）人民政府及相关主管部门", .strengthen, "城市绿化的宣传教育"⟩
theorem rule_3394170469fc_9 (e : Evidence) :
    review check_3394170469fc_9 e = .missing ↔ gap check_3394170469fc_9 e :=
  gap_iff check_3394170469fc_9 e
example : tests check_3394170469fc_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第八条（节选）　市、县（区）、乡（镇）人民政府应当加强文明祭祀宣传教育，
加强工作
-/
def check_5e45bb5eadd5_8 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .strengthen, "文明祭祀宣传教育"⟩
theorem rule_5e45bb5eadd5_8 (e : Evidence) :
    review check_5e45bb5eadd5_8 e = .missing ↔ gap check_5e45bb5eadd5_8 e :=
  gap_iff check_5e45bb5eadd5_8 e
example : tests check_5e45bb5eadd5_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第九条（节选）　市、县（区）、乡（镇）人民政府应当加强美丽乡村建设的宣传教育，
加强工作
-/
def check_e0e6eb9a73f8_9 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .strengthen, "美丽乡村建设的宣传教育"⟩
theorem rule_e0e6eb9a73f8_9 (e : Evidence) :
    review check_e0e6eb9a73f8_9 e = .missing ↔ gap check_e0e6eb9a73f8_9 e :=
  gap_iff check_e0e6eb9a73f8_9 e
example : tests check_e0e6eb9a73f8_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
