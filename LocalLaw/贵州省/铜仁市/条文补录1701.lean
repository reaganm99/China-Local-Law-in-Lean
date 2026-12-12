import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第八条（节选）　市人民政府、碧江区人民政府、古城所在地街道办事处和相关部门应当加强铜仁古城保护的宣传教育，
加强工作
-/
def check_4e55d11009e5_8 : Rule := ⟨"市人民政府、碧江区人民政府、古城所在地街道办事处和相关部门", .strengthen, "铜仁古城保护的宣传教育"⟩
theorem rule_4e55d11009e5_8 (e : Evidence) :
    review check_4e55d11009e5_8 e = .missing ↔ gap check_4e55d11009e5_8 e :=
  gap_iff check_4e55d11009e5_8 e
example : tests check_4e55d11009e5_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第四条（节选）　市、县级人民政府应当加强对传统村落保护发展工作的领导，
加强工作
-/
def check_04718a3f0212_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对传统村落保护发展工作的领导"⟩
theorem rule_04718a3f0212_4 (e : Evidence) :
    review check_04718a3f0212_4 e = .missing ↔ gap check_04718a3f0212_4 e :=
  gap_iff check_04718a3f0212_4 e
example : tests check_04718a3f0212_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第四条（节选）　市、县级人民政府应当加强对电动摩托车管理工作的领导，
加强工作
-/
def check_a1ac5bac45f4_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对电动摩托车管理工作的领导"⟩
theorem rule_a1ac5bac45f4_4 (e : Evidence) :
    review check_a1ac5bac45f4_4 e = .missing ↔ gap check_a1ac5bac45f4_4 e :=
  gap_iff check_a1ac5bac45f4_4 e
example : tests check_a1ac5bac45f4_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第十四条（节选）　慢行绿道管理单位应当加强对慢行绿道及其智慧系统、护栏、灯光等相关设施的巡查、管护，
加强工作
-/
def check_fb2863c7aff1_14 : Rule := ⟨"慢行绿道管理单位", .strengthen, "对慢行绿道及其智慧系统、护栏、灯光等相关设施的巡查、管护"⟩
theorem rule_fb2863c7aff1_14 (e : Evidence) :
    review check_fb2863c7aff1_14 e = .missing ↔ gap check_fb2863c7aff1_14 e :=
  gap_iff check_fb2863c7aff1_14 e
example : tests check_fb2863c7aff1_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
