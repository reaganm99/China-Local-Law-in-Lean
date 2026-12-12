import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第二十二条（节选）　区城市管理部门和农业农村部门应当加强犬只收容机构监管，
加强工作
-/
def check_04aa9fbc68e8_22 : Rule := ⟨"区城市管理部门和农业农村部门", .strengthen, "犬只收容机构监管"⟩
theorem rule_04aa9fbc68e8_22 (e : Evidence) :
    review check_04aa9fbc68e8_22 e = .missing ↔ gap check_04aa9fbc68e8_22 e :=
  gap_iff check_04aa9fbc68e8_22 e
example : tests check_04aa9fbc68e8_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市城区路面防滑规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
原文节选
第二条（节选）　市、区人民政府应当加强城区路面防滑工作领导和协调。
加强工作
-/
def check_e9449ab6540f_2 : Rule := ⟨"市、区人民政府", .strengthen, "城区路面防滑工作领导和协调"⟩
theorem rule_e9449ab6540f_2 (e : Evidence) :
    review check_e9449ab6540f_2 e = .missing ↔ gap check_e9449ab6540f_2 e :=
  gap_iff check_e9449ab6540f_2 e
example : tests check_e9449ab6540f_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第七条（节选）　市、区人民政府应当组织相关部门完善城市道路、停车场、道路配套设施建设，
组织活动
-/
def check_d722b24661b9_7 : Rule := ⟨"市、区人民政府", .organize, "相关部门完善城市道路、停车场、道路配套设施建设"⟩
theorem rule_d722b24661b9_7 (e : Evidence) :
    review check_d722b24661b9_7 e = .missing ↔ gap check_d722b24661b9_7 e :=
  gap_iff check_d722b24661b9_7 e
example : tests check_d722b24661b9_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十条（节选）　市、区人民政府应当加强公共停车场的规划、建设，
加强工作
-/
def check_d722b24661b9_10 : Rule := ⟨"市、区人民政府", .strengthen, "公共停车场的规划、建设"⟩
theorem rule_d722b24661b9_10 (e : Evidence) :
    review check_d722b24661b9_10 e = .missing ↔ gap check_d722b24661b9_10 e :=
  gap_iff check_d722b24661b9_10 e
example : tests check_d722b24661b9_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第四条（节选）　市、区人民政府应当加强对大气污染防治工作的领导，
加强工作
-/
def check_d3d6930a6fa9_4 : Rule := ⟨"市、区人民政府", .strengthen, "对大气污染防治工作的领导"⟩
theorem rule_d3d6930a6fa9_4 (e : Evidence) :
    review check_d3d6930a6fa9_4 e = .missing ↔ gap check_d3d6930a6fa9_4 e :=
  gap_iff check_d3d6930a6fa9_4 e
example : tests check_d3d6930a6fa9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第六条（节选）　市、区、乡（镇）人民政府以及有关部门应当加强政务诚信建设，
加强工作
-/
def check_7d8aeb5944ad_6 : Rule := ⟨"市、区、乡（镇）人民政府以及有关部门", .strengthen, "政务诚信建设"⟩
theorem rule_7d8aeb5944ad_6 (e : Evidence) :
    review check_7d8aeb5944ad_6 e = .missing ↔ gap check_7d8aeb5944ad_6 e :=
  gap_iff check_7d8aeb5944ad_6 e
example : tests check_7d8aeb5944ad_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
