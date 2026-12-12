import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第五十三条（节选）　常务委员会应当加强立法智库建设，
加强工作
-/
def check_8d757626c2e2_53 : Rule := ⟨"常务委员会", .strengthen, "立法智库建设"⟩
theorem rule_8d757626c2e2_53 (e : Evidence) :
    review check_8d757626c2e2_53 e = .missing ↔ gap check_8d757626c2e2_53 e :=
  gap_iff check_8d757626c2e2_53 e
example : tests check_8d757626c2e2_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十六条（节选）　工业企业应当加强内部用水管理，
加强工作
-/
def check_0c97cf09bbbb_16 : Rule := ⟨"工业企业", .strengthen, "内部用水管理"⟩
theorem rule_0c97cf09bbbb_16 (e : Evidence) :
    review check_0c97cf09bbbb_16 e = .missing ↔ gap check_0c97cf09bbbb_16 e :=
  gap_iff check_0c97cf09bbbb_16 e
example : tests check_0c97cf09bbbb_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第三十八条（节选）　州、县（市）人民政府、大柴旦行委文化和旅游主管部门应当加强导游导览服务队伍的管理和培训，
加强工作
-/
def check_4c63a627c2ee_38 : Rule := ⟨"州、县（市）人民政府、大柴旦行委文化和旅游主管部门", .strengthen, "导游导览服务队伍的管理和培训"⟩
theorem rule_4c63a627c2ee_38 (e : Evidence) :
    review check_4c63a627c2ee_38 e = .missing ↔ gap check_4c63a627c2ee_38 e :=
  gap_iff check_4c63a627c2ee_38 e
example : tests check_4c63a627c2ee_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
