import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第二十七条（节选）　县级以上人民政府应当加强畜禽养殖监管，
加强工作
-/
def check_ba0116bd5c90_27 : Rule := ⟨"县级以上人民政府", .strengthen, "畜禽养殖监管"⟩
theorem rule_ba0116bd5c90_27 (e : Evidence) :
    review check_ba0116bd5c90_27 e = .missing ↔ gap check_ba0116bd5c90_27 e :=
  gap_iff check_ba0116bd5c90_27 e
example : tests check_ba0116bd5c90_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第三十四条（节选）　县级以上人民政府自然资源和城乡建设主管部门应当加强沮漳河流域湿地保护与修复，
加强工作
-/
def check_ba0116bd5c90_34 : Rule := ⟨"县级以上人民政府自然资源和城乡建设主管部门", .strengthen, "沮漳河流域湿地保护与修复"⟩
theorem rule_ba0116bd5c90_34 (e : Evidence) :
    review check_ba0116bd5c90_34 e = .missing ↔ gap check_ba0116bd5c90_34 e :=
  gap_iff check_ba0116bd5c90_34 e
example : tests check_ba0116bd5c90_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第二十条（节选）　市人民政府应当实施长湖重点水污染物排放总量削减和控制计划，
实施事项
-/
def check_855748727ad2_20 : Rule := ⟨"市人民政府", .implement, "长湖重点水污染物排放总量削减和控制计划"⟩
theorem rule_855748727ad2_20 (e : Evidence) :
    review check_855748727ad2_20 e = .missing ↔ gap check_855748727ad2_20 e :=
  gap_iff check_855748727ad2_20 e
example : tests check_855748727ad2_20 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
