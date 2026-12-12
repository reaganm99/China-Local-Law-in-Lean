import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十九条（节选）　市人民代表大会常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_f499fe853f4c_69 : Rule := ⟨"市人民代表大会常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_f499fe853f4c_69 (e : Evidence) :
    review check_f499fe853f4c_69 e = .missing ↔ gap check_f499fe853f4c_69 e :=
  gap_iff check_f499fe853f4c_69 e
example : tests check_f499fe853f4c_69 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第七十条（节选）　常务委员会法制工作机构应当加强对法律助理的培训、管理和考核，
加强工作
-/
def check_f499fe853f4c_70 : Rule := ⟨"常务委员会法制工作机构", .strengthen, "对法律助理的培训、管理和考核"⟩
theorem rule_f499fe853f4c_70 (e : Evidence) :
    review check_f499fe853f4c_70 e = .missing ↔ gap check_f499fe853f4c_70 e :=
  gap_iff check_f499fe853f4c_70 e
example : tests check_f499fe853f4c_70 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第九条（节选）　市、区人民政府及有关部门应当组织开展历史文化遗产保护宣传教育活动，
组织开展活动
-/
def check_f3a2a7d50f39_9 : Rule := ⟨"市、区人民政府及有关部门", .organizeConduct, "历史文化遗产保护宣传教育活动"⟩
theorem rule_f3a2a7d50f39_9 (e : Evidence) :
    review check_f3a2a7d50f39_9 e = .missing ↔ gap check_f3a2a7d50f39_9 e :=
  gap_iff check_f3a2a7d50f39_9 e
example : tests check_f3a2a7d50f39_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第四条（节选）　市、区人民政府应当加强对河道管理工作的组织领导，
加强工作
-/
def check_6dc159cc91c3_4 : Rule := ⟨"市、区人民政府", .strengthen, "对河道管理工作的组织领导"⟩
theorem rule_6dc159cc91c3_4 (e : Evidence) :
    review check_6dc159cc91c3_4 e = .missing ↔ gap check_6dc159cc91c3_4 e :=
  gap_iff check_6dc159cc91c3_4 e
example : tests check_6dc159cc91c3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第三条（节选）　市、区人民政府应当加强对电梯安全工作的领导，
加强工作
-/
def check_c81e1785719e_3 : Rule := ⟨"市、区人民政府", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_c81e1785719e_3 (e : Evidence) :
    review check_c81e1785719e_3 e = .missing ↔ gap check_c81e1785719e_3 e :=
  gap_iff check_c81e1785719e_3 e
example : tests check_c81e1785719e_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
