import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第七条（节选）　市、县（市）区人民政府应当加强对历史文化名城保护的宣传教育，
加强工作
-/
def check_5a7a2972cd09_7 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对历史文化名城保护的宣传教育"⟩
theorem rule_5a7a2972cd09_7 (e : Evidence) :
    review check_5a7a2972cd09_7 e = .missing ↔ gap check_5a7a2972cd09_7 e :=
  gap_iff check_5a7a2972cd09_7 e
example : tests check_5a7a2972cd09_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第十七条（节选）　市、县人民政府应当加强城市房地产开发经营管理信息平台建设，
加强工作
-/
def check_40da93d32d88_17 : Rule := ⟨"市、县人民政府", .strengthen, "城市房地产开发经营管理信息平台建设"⟩
theorem rule_40da93d32d88_17 (e : Evidence) :
    review check_40da93d32d88_17 e = .missing ↔ gap check_40da93d32d88_17 e :=
  gap_iff check_40da93d32d88_17 e
example : tests check_40da93d32d88_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710fb5acd513f3
原文节选
第六条（节选）　市、县人民政府应当加强城市绿化的宣传工作，
加强工作
-/
def check_b64c880e607e_6 : Rule := ⟨"市、县人民政府", .strengthen, "城市绿化的宣传工作"⟩
theorem rule_b64c880e607e_6 (e : Evidence) :
    review check_b64c880e607e_6 e = .missing ↔ gap check_b64c880e607e_6 e :=
  gap_iff check_b64c880e607e_6 e
example : tests check_b64c880e607e_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文节选
第二十五条（节选）　市、县（市）区人民政府及有关部门应当加强市政、交通、旅游、文体、无障碍等文明基础设施的规划、建设和管理，
加强工作
-/
def check_7584c1216666_25 : Rule := ⟨"市、县（市）区人民政府及有关部门", .strengthen, "市政、交通、旅游、文体、无障碍等文明基础设施的规划、建设和管理"⟩
theorem rule_7584c1216666_25 (e : Evidence) :
    review check_7584c1216666_25 e = .missing ↔ gap check_7584c1216666_25 e :=
  gap_iff check_7584c1216666_25 e
example : tests check_7584c1216666_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第九条（节选）　市、县（市）区人民政府应当组织气象主管机构等有关部门开展气象灾害普查，
组织活动
-/
def check_5f9258328499_9 : Rule := ⟨"市、县（市）区人民政府", .organize, "气象主管机构等有关部门开展气象灾害普查"⟩
theorem rule_5f9258328499_9 (e : Evidence) :
    review check_5f9258328499_9 e = .missing ↔ gap check_5f9258328499_9 e :=
  gap_iff check_5f9258328499_9 e
example : tests check_5f9258328499_9 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第八条（节选）　市、县人民政府应当加强矿山生态修复方面的宣传教育，
加强工作
-/
def check_727bdd820ceb_8 : Rule := ⟨"市、县人民政府", .strengthen, "矿山生态修复方面的宣传教育"⟩
theorem rule_727bdd820ceb_8 (e : Evidence) :
    review check_727bdd820ceb_8 e = .missing ↔ gap check_727bdd820ceb_8 e :=
  gap_iff check_727bdd820ceb_8 e
example : tests check_727bdd820ceb_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文节选
第二十五条（节选）　市、县人民政府自然资源、生态环境、公安等部门应当加强执法协作，
加强工作
-/
def check_727bdd820ceb_25 : Rule := ⟨"市、县人民政府自然资源、生态环境、公安等部门", .strengthen, "执法协作"⟩
theorem rule_727bdd820ceb_25 (e : Evidence) :
    review check_727bdd820ceb_25 e = .missing ↔ gap check_727bdd820ceb_25 e :=
  gap_iff check_727bdd820ceb_25 e
example : tests check_727bdd820ceb_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第八条（节选）　市、县（市）区人民政府及其有关部门应当加强社会信用体系建设宣传，
加强工作
-/
def check_a432044acb04_8 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "社会信用体系建设宣传"⟩
theorem rule_a432044acb04_8 (e : Evidence) :
    review check_a432044acb04_8 e = .missing ↔ gap check_a432044acb04_8 e :=
  gap_iff check_a432044acb04_8 e
example : tests check_a432044acb04_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第九条（节选）　市、县（市）区人民政府应当加强政务诚信建设，
加强工作
-/
def check_a432044acb04_9 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "政务诚信建设"⟩
theorem rule_a432044acb04_9 (e : Evidence) :
    review check_a432044acb04_9 e = .missing ↔ gap check_a432044acb04_9 e :=
  gap_iff check_a432044acb04_9 e
example : tests check_a432044acb04_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第十四条（节选）　公证、仲裁、律师、基层法律服务、司法鉴定等机构应当加强自身信用建设，
加强工作
-/
def check_a432044acb04_14 : Rule := ⟨"公证、仲裁、律师、基层法律服务、司法鉴定等机构", .strengthen, "自身信用建设"⟩
theorem rule_a432044acb04_14 (e : Evidence) :
    review check_a432044acb04_14 e = .missing ↔ gap check_a432044acb04_14 e :=
  gap_iff check_a432044acb04_14 e
example : tests check_a432044acb04_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
