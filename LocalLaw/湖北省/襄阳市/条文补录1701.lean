import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第九条（节选）　市人民政府、襄城区人民政府及相关部门应当组织开展古城保护宣传教育活动，
组织开展活动
-/
def check_afa446c5bbe6_9 : Rule := ⟨"市人民政府、襄城区人民政府及相关部门", .organizeConduct, "古城保护宣传教育活动"⟩
theorem rule_afa446c5bbe6_9 (e : Evidence) :
    review check_afa446c5bbe6_9 e = .missing ↔ gap check_afa446c5bbe6_9 e :=
  gap_iff check_afa446c5bbe6_9 e
example : tests check_afa446c5bbe6_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第二十一条（节选）　市、县（市、区）人民政府水行政（水产）主管部门应当加强对水产养殖污染防治的监督检查，
加强工作
-/
def check_2abe3c5e78cf_21 : Rule := ⟨"市、县（市、区）人民政府水行政（水产）主管部门", .strengthen, "对水产养殖污染防治的监督检查"⟩
theorem rule_2abe3c5e78cf_21 (e : Evidence) :
    review check_2abe3c5e78cf_21 e = .missing ↔ gap check_2abe3c5e78cf_21 e :=
  gap_iff check_2abe3c5e78cf_21 e
example : tests check_2abe3c5e78cf_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第二十七条（节选）　县级以上人民政府应当加强畜禽养殖监管，
加强工作
-/
def check_44290cc1c61a_27 : Rule := ⟨"县级以上人民政府", .strengthen, "畜禽养殖监管"⟩
theorem rule_44290cc1c61a_27 (e : Evidence) :
    review check_44290cc1c61a_27 e = .missing ↔ gap check_44290cc1c61a_27 e :=
  gap_iff check_44290cc1c61a_27 e
example : tests check_44290cc1c61a_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第三十四条（节选）　县级以上人民政府自然资源和城乡建设、林业主管部门应当加强沮漳河流域湿地保护与修复，
加强工作
-/
def check_44290cc1c61a_34 : Rule := ⟨"县级以上人民政府自然资源和城乡建设、林业主管部门", .strengthen, "沮漳河流域湿地保护与修复"⟩
theorem rule_44290cc1c61a_34 (e : Evidence) :
    review check_44290cc1c61a_34 e = .missing ↔ gap check_44290cc1c61a_34 e :=
  gap_iff check_44290cc1c61a_34 e
example : tests check_44290cc1c61a_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对海绵城市建设管理工作的领导，
加强工作
-/
def check_bc82e1c760da_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对海绵城市建设管理工作的领导"⟩
theorem rule_bc82e1c760da_4 (e : Evidence) :
    review check_bc82e1c760da_4 e = .missing ↔ gap check_bc82e1c760da_4 e :=
  gap_iff check_bc82e1c760da_4 e
example : tests check_bc82e1c760da_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强海绵城市建设管理工作的支持和保障，
加强工作
-/
def check_bc82e1c760da_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "海绵城市建设管理工作的支持和保障"⟩
theorem rule_bc82e1c760da_23 (e : Evidence) :
    review check_bc82e1c760da_23 e = .missing ↔ gap check_bc82e1c760da_23 e :=
  gap_iff check_bc82e1c760da_23 e
example : tests check_bc82e1c760da_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
