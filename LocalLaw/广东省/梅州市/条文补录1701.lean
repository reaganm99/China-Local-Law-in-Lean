import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二条（节选）　市、县级人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_0d0b2a2cfba9_2 : Rule := ⟨"市、县级人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_0d0b2a2cfba9_2 (e : Evidence) :
    review check_0d0b2a2cfba9_2 e = .missing ↔ gap check_0d0b2a2cfba9_2 e :=
  gap_iff check_0d0b2a2cfba9_2 e
example : tests check_0d0b2a2cfba9_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十四条（节选）　各级人民政府以及人力资源社会保障、农业农村等部门应当开展乡村电子商务、直播带货等创新创业辅导培训，
开展活动
-/
def check_ca920355f6b8_34 : Rule := ⟨"各级人民政府以及人力资源社会保障、农业农村等部门", .conduct, "乡村电子商务、直播带货等创新创业辅导培训"⟩
theorem rule_ca920355f6b8_34 (e : Evidence) :
    review check_ca920355f6b8_34 e = .missing ↔ gap check_ca920355f6b8_34 e :=
  gap_iff check_ca920355f6b8_34 e
example : tests check_ca920355f6b8_34 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十九条（节选）　市、县（市、区）人民政府以及有关部门应当开展创新创业有关法律法规、政策措施、服务平台等的宣传。
开展活动
-/
def check_ca920355f6b8_39 : Rule := ⟨"市、县（市、区）人民政府以及有关部门", .conduct, "创新创业有关法律法规、政策措施、服务平台等的宣传"⟩
theorem rule_ca920355f6b8_39 (e : Evidence) :
    review check_ca920355f6b8_39 e = .missing ↔ gap check_ca920355f6b8_39 e :=
  gap_iff check_ca920355f6b8_39 e
example : tests check_ca920355f6b8_39 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第四条（节选）　市、县级人民政府应当加强对农村生活垃圾管理工作的组织领导，
加强工作
-/
def check_cf4c0f4f1741_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对农村生活垃圾管理工作的组织领导"⟩
theorem rule_cf4c0f4f1741_4 (e : Evidence) :
    review check_cf4c0f4f1741_4 e = .missing ↔ gap check_cf4c0f4f1741_4 e :=
  gap_iff check_cf4c0f4f1741_4 e
example : tests check_cf4c0f4f1741_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四条（节选）　市、县级人民政府应当加强对市容和环境卫生管理工作的领导，
加强工作
-/
def check_e4f9fb83b21e_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对市容和环境卫生管理工作的领导"⟩
theorem rule_e4f9fb83b21e_4 (e : Evidence) :
    review check_e4f9fb83b21e_4 e = .missing ↔ gap check_e4f9fb83b21e_4 e :=
  gap_iff check_e4f9fb83b21e_4 e
example : tests check_e4f9fb83b21e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十四条（节选）　市容和环境卫生行政主管部门应当加强对责任区市容和环境卫生的监督检查，
加强工作
-/
def check_e4f9fb83b21e_54 : Rule := ⟨"市容和环境卫生行政主管部门", .strengthen, "对责任区市容和环境卫生的监督检查"⟩
theorem rule_e4f9fb83b21e_54 (e : Evidence) :
    review check_e4f9fb83b21e_54 e = .missing ↔ gap check_e4f9fb83b21e_54 e :=
  gap_iff check_e4f9fb83b21e_54 e
example : tests check_e4f9fb83b21e_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对暴雨灾害预警与响应工作的组织和协调，
加强工作
-/
def check_4ea2c4fcaf04_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对暴雨灾害预警与响应工作的组织和协调"⟩
theorem rule_4ea2c4fcaf04_4 (e : Evidence) :
    review check_4ea2c4fcaf04_4 e = .missing ↔ gap check_4ea2c4fcaf04_4 e :=
  gap_iff check_4ea2c4fcaf04_4 e
example : tests check_4ea2c4fcaf04_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第四条（节选）　市、县级人民政府应当加强对海绵城市建设管理的统筹，
加强工作
-/
def check_28e0f18d3994_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对海绵城市建设管理的统筹"⟩
theorem rule_28e0f18d3994_4 (e : Evidence) :
    review check_28e0f18d3994_4 e = .missing ↔ gap check_28e0f18d3994_4 e :=
  gap_iff check_28e0f18d3994_4 e
example : tests check_28e0f18d3994_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第六条（节选）　市、县级人民政府及其有关部门应当开展海绵城市科普教育，
开展活动
-/
def check_28e0f18d3994_6 : Rule := ⟨"市、县级人民政府及其有关部门", .conduct, "海绵城市科普教育"⟩
theorem rule_28e0f18d3994_6 (e : Evidence) :
    review check_28e0f18d3994_6 e = .missing ↔ gap check_28e0f18d3994_6 e :=
  gap_iff check_28e0f18d3994_6 e
example : tests check_28e0f18d3994_6 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十四条（节选）　市、县级人民政府应当加强海绵城市建设管理的人才队伍建设，
加强工作
-/
def check_28e0f18d3994_24 : Rule := ⟨"市、县级人民政府", .strengthen, "海绵城市建设管理的人才队伍建设"⟩
theorem rule_28e0f18d3994_24 (e : Evidence) :
    review check_28e0f18d3994_24 e = .missing ↔ gap check_28e0f18d3994_24 e :=
  gap_iff check_28e0f18d3994_24 e
example : tests check_28e0f18d3994_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第五条（节选）　市、县级人民政府应当加强对本行政区域内红色资源保护工作的领导和统筹协调，
加强工作
-/
def check_dc5c40e35aa3_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对本行政区域内红色资源保护工作的领导和统筹协调"⟩
theorem rule_dc5c40e35aa3_5 (e : Evidence) :
    review check_dc5c40e35aa3_5 e = .missing ↔ gap check_dc5c40e35aa3_5 e :=
  gap_iff check_dc5c40e35aa3_5 e
example : tests check_dc5c40e35aa3_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第二十三条（节选）　市、县级人民政府应当加强青少年足球人才队伍建设，
加强工作
-/
def check_3a98f472df22_23 : Rule := ⟨"市、县级人民政府", .strengthen, "青少年足球人才队伍建设"⟩
theorem rule_3a98f472df22_23 (e : Evidence) :
    review check_3a98f472df22_23 e = .missing ↔ gap check_3a98f472df22_23 e :=
  gap_iff check_3a98f472df22_23 e
example : tests check_3a98f472df22_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
