import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鹰潭市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3
原文节选
第八条（节选）　市、区（市）人民政府应当加强政府性融资担保机构建设，
加强工作
-/
def check_cb71a0211777_8 : Rule := ⟨"市、区（市）人民政府", .strengthen, "政府性融资担保机构建设"⟩
theorem rule_cb71a0211777_8 (e : Evidence) :
    review check_cb71a0211777_8 e = .missing ↔ gap check_cb71a0211777_8 e :=
  gap_iff check_cb71a0211777_8 e
example : tests check_cb71a0211777_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第四条（节选）　市、区（市）人民政府应当加强本辖区建设工地扬尘污染防治工作的组织领导，
加强工作
-/
def check_344396f4155e_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "本辖区建设工地扬尘污染防治工作的组织领导"⟩
theorem rule_344396f4155e_4 (e : Evidence) :
    review check_344396f4155e_4 e = .missing ↔ gap check_344396f4155e_4 e :=
  gap_iff check_344396f4155e_4 e
example : tests check_344396f4155e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十一条（节选）　市、区（市）人民政府应当加强公共图书馆、文化馆等各类文化设施和爱国主义教育基地、革命纪念馆等设施建设，
加强工作
-/
def check_5847a1d72e0f_21 : Rule := ⟨"市、区（市）人民政府", .strengthen, "公共图书馆、文化馆等各类文化设施和爱国主义教育基地、革命纪念馆等设施建设"⟩
theorem rule_5847a1d72e0f_21 (e : Evidence) :
    review check_5847a1d72e0f_21 e = .missing ↔ gap check_5847a1d72e0f_21 e :=
  gap_iff check_5847a1d72e0f_21 e
example : tests check_5847a1d72e0f_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第二十二条（节选）　市、区（市）人民政府教育主管部门和学校应当加强校风师风学风建设，
加强工作
-/
def check_5847a1d72e0f_22 : Rule := ⟨"市、区（市）人民政府教育主管部门和学校", .strengthen, "校风师风学风建设"⟩
theorem rule_5847a1d72e0f_22 (e : Evidence) :
    review check_5847a1d72e0f_22 e = .missing ↔ gap check_5847a1d72e0f_22 e :=
  gap_iff check_5847a1d72e0f_22 e
example : tests check_5847a1d72e0f_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
