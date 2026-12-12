import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第十四条（节选）　市、县（市、区）人民政府住房和城乡建设、水行政、城市管理执法等部门应当加强对房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工扬尘的监督管理，
加强工作
-/
def check_a29ee4c416a5_14 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设、水行政、城市管理执法等部门", .strengthen, "对房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工扬尘的监督管理"⟩
theorem rule_a29ee4c416a5_14 (e : Evidence) :
    review check_a29ee4c416a5_14 e = .missing ↔ gap check_a29ee4c416a5_14 e :=
  gap_iff check_a29ee4c416a5_14 e
example : tests check_a29ee4c416a5_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强道路、广场、停车场和其他公共场所的清扫保洁管理，
加强工作
-/
def check_a29ee4c416a5_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "道路、广场、停车场和其他公共场所的清扫保洁管理"⟩
theorem rule_a29ee4c416a5_15 (e : Evidence) :
    review check_a29ee4c416a5_15 e = .missing ↔ gap check_a29ee4c416a5_15 e :=
  gap_iff check_a29ee4c416a5_15 e
example : tests check_a29ee4c416a5_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第六条（节选）　市场监督管理部门应当加强对电动自行车生产、销售市场的监督管理，
加强工作
-/
def check_ffa451c7b02c_6 : Rule := ⟨"市场监督管理部门", .strengthen, "对电动自行车生产、销售市场的监督管理"⟩
theorem rule_ffa451c7b02c_6 (e : Evidence) :
    review check_ffa451c7b02c_6 e = .missing ↔ gap check_ffa451c7b02c_6 e :=
  gap_iff check_ffa451c7b02c_6 e
example : tests check_ffa451c7b02c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十四条（节选）　市、县（市、区）人民政府农业农村主管部门应当加强技术指导与服务，
加强工作
-/
def check_8141e4b42705_14 : Rule := ⟨"市、县（市、区）人民政府农业农村主管部门", .strengthen, "技术指导与服务"⟩
theorem rule_8141e4b42705_14 (e : Evidence) :
    review check_8141e4b42705_14 e = .missing ↔ gap check_8141e4b42705_14 e :=
  gap_iff check_8141e4b42705_14 e
example : tests check_8141e4b42705_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强基础设施建设，
加强工作
-/
def check_5de7790272c4_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "基础设施建设"⟩
theorem rule_5de7790272c4_26 (e : Evidence) :
    review check_5de7790272c4_26 e = .missing ↔ gap check_5de7790272c4_26 e :=
  gap_iff check_5de7790272c4_26 e
example : tests check_5de7790272c4_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
