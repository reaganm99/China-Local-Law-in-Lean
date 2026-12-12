import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第四条（节选）　市、三元区人民政府应当加强对山体保护工作的领导，
加强工作
-/
def check_ff7e433215ed_4 : Rule := ⟨"市、三元区人民政府", .strengthen, "对山体保护工作的领导"⟩
theorem rule_ff7e433215ed_4 (e : Evidence) :
    review check_ff7e433215ed_4 e = .missing ↔ gap check_ff7e433215ed_4 e :=
  gap_iff check_ff7e433215ed_4 e
example : tests check_ff7e433215ed_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第八条（节选）　市、三元区人民政府以及有关部门应当组织开展山体保护相关法律法规和科普知识的宣传教育，
组织开展活动
-/
def check_ff7e433215ed_8 : Rule := ⟨"市、三元区人民政府以及有关部门", .organizeConduct, "山体保护相关法律法规和科普知识的宣传教育"⟩
theorem rule_ff7e433215ed_8 (e : Evidence) :
    review check_ff7e433215ed_8 e = .missing ↔ gap check_ff7e433215ed_8 e :=
  gap_iff check_ff7e433215ed_8 e
example : tests check_ff7e433215ed_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第八条（节选）　市、水库水源保护区域所在的县级人民政府和有关单位应当组织开展水库水源保护的宣传教育，
组织开展活动
-/
def check_c728bf1fa98c_8 : Rule := ⟨"市、水库水源保护区域所在的县级人民政府和有关单位", .organizeConduct, "水库水源保护的宣传教育"⟩
theorem rule_c728bf1fa98c_8 (e : Evidence) :
    review check_c728bf1fa98c_8 e = .missing ↔ gap check_c728bf1fa98c_8 e :=
  gap_iff check_c728bf1fa98c_8 e
example : tests check_c728bf1fa98c_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二十五条（节选）　市、水库水源保护区域所在的县级人民政府应当加强政策扶持，
加强工作
-/
def check_c728bf1fa98c_25 : Rule := ⟨"市、水库水源保护区域所在的县级人民政府", .strengthen, "政策扶持"⟩
theorem rule_c728bf1fa98c_25 (e : Evidence) :
    review check_c728bf1fa98c_25 e = .missing ↔ gap check_c728bf1fa98c_25 e :=
  gap_iff check_c728bf1fa98c_25 e
example : tests check_c728bf1fa98c_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第七条（节选）　市、县（市）人民政府应当组织自然资源部门、城市园林绿化主管部门编制城市绿地系统规划，
组织活动
-/
def check_44748d93c05a_7 : Rule := ⟨"市、县（市）人民政府", .organize, "自然资源部门、城市园林绿化主管部门编制城市绿地系统规划"⟩
theorem rule_44748d93c05a_7 (e : Evidence) :
    review check_44748d93c05a_7 e = .missing ↔ gap check_44748d93c05a_7 e :=
  gap_iff check_44748d93c05a_7 e
example : tests check_44748d93c05a_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强市容和环境卫生工作的领导，
加强工作
-/
def check_54cd20e80166_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "市容和环境卫生工作的领导"⟩
theorem rule_54cd20e80166_4 (e : Evidence) :
    review check_54cd20e80166_4 e = .missing ↔ gap check_54cd20e80166_4 e :=
  gap_iff check_54cd20e80166_4 e
example : tests check_54cd20e80166_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第七条（节选）　市、县人民政府及其有关主管部门和名城保护管理机构应当加强名城保护的宣传教育，
加强工作
-/
def check_f75aaeb10db0_7 : Rule := ⟨"市、县人民政府及其有关主管部门和名城保护管理机构", .strengthen, "名城保护的宣传教育"⟩
theorem rule_f75aaeb10db0_7 (e : Evidence) :
    review check_f75aaeb10db0_7 e = .missing ↔ gap check_f75aaeb10db0_7 e :=
  gap_iff check_f75aaeb10db0_7 e
example : tests check_f75aaeb10db0_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
