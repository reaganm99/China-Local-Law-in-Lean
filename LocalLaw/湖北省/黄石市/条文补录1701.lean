import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第七条（节选）　市、县（市、区）人民政府及其相关部门应当开展依法养犬、文明养犬、狂犬病防治等宣传教育。
开展活动
-/
def check_10b47653f684_7 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .conduct, "依法养犬、文明养犬、狂犬病防治等宣传教育"⟩
theorem rule_10b47653f684_7 (e : Evidence) :
    review check_10b47653f684_7 e = .missing ↔ gap check_10b47653f684_7 e :=
  gap_iff check_10b47653f684_7 e
example : tests check_10b47653f684_7 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加强矿山生态修复方面的宣传教育，
加强工作
-/
def check_8b5312fe23c7_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "矿山生态修复方面的宣传教育"⟩
theorem rule_8b5312fe23c7_6 (e : Evidence) :
    review check_8b5312fe23c7_6 e = .missing ↔ gap check_8b5312fe23c7_6 e :=
  gap_iff check_8b5312fe23c7_6 e
example : tests check_8b5312fe23c7_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当组织开展饮用水水源地保护宣传教育。
组织开展活动
-/
def check_915e26d67ffc_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .organizeConduct, "饮用水水源地保护宣传教育"⟩
theorem rule_915e26d67ffc_7 (e : Evidence) :
    review check_915e26d67ffc_7 e = .missing ↔ gap check_915e26d67ffc_7 e :=
  gap_iff check_915e26d67ffc_7 e
example : tests check_915e26d67ffc_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第二十一条（节选）　生态环境主管部门、农业农村主管部门应当加强饮用水水源地的农业面源污染防治，
加强工作
-/
def check_915e26d67ffc_21 : Rule := ⟨"生态环境主管部门、农业农村主管部门", .strengthen, "饮用水水源地的农业面源污染防治"⟩
theorem rule_915e26d67ffc_21 (e : Evidence) :
    review check_915e26d67ffc_21 e = .missing ↔ gap check_915e26d67ffc_21 e :=
  gap_iff check_915e26d67ffc_21 e
example : tests check_915e26d67ffc_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
