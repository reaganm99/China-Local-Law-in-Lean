import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十四条（节选）　市、市辖区人民政府行业主管部门应当加强对桥梁、通信基站、架空管线、供用电设施等地上市政设施的风貌管理。
加强工作
-/
def check_6fdaed2cfb66_24 : Rule := ⟨"市、市辖区人民政府行业主管部门", .strengthen, "对桥梁、通信基站、架空管线、供用电设施等地上市政设施的风貌管理"⟩
theorem rule_6fdaed2cfb66_24 (e : Evidence) :
    review check_6fdaed2cfb66_24 e = .missing ↔ gap check_6fdaed2cfb66_24 e :=
  gap_iff check_6fdaed2cfb66_24 e
example : tests check_6fdaed2cfb66_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第二十七条（节选）　县级以上人民政府应当加强畜禽养殖监管，
加强工作
-/
def check_5322ac292f95_27 : Rule := ⟨"县级以上人民政府", .strengthen, "畜禽养殖监管"⟩
theorem rule_5322ac292f95_27 (e : Evidence) :
    review check_5322ac292f95_27 e = .missing ↔ gap check_5322ac292f95_27 e :=
  gap_iff check_5322ac292f95_27 e
example : tests check_5322ac292f95_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第三十四条（节选）　县级以上人民政府林业和园林主管部门应当加强沮漳河流域湿地保护与修复，
加强工作
-/
def check_5322ac292f95_34 : Rule := ⟨"县级以上人民政府林业和园林主管部门", .strengthen, "沮漳河流域湿地保护与修复"⟩
theorem rule_5322ac292f95_34 (e : Evidence) :
    review check_5322ac292f95_34 e = .missing ↔ gap check_5322ac292f95_34 e :=
  gap_iff check_5322ac292f95_34 e
example : tests check_5322ac292f95_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
