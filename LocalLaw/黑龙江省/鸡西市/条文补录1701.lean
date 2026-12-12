import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《鸡西市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e29cb39191d
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_703164445cdc_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_703164445cdc_4 (e : Evidence) :
    review check_703164445cdc_4 e = .missing ↔ gap check_703164445cdc_4 e :=
  gap_iff check_703164445cdc_4 e
example : tests check_703164445cdc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第十四条（节选）　公园管理单位应当加强对公园内古树名木的保护和管理，
加强工作
-/
def check_88088082a1b0_14 : Rule := ⟨"公园管理单位", .strengthen, "对公园内古树名木的保护和管理"⟩
theorem rule_88088082a1b0_14 (e : Evidence) :
    review check_88088082a1b0_14 e = .missing ↔ gap check_88088082a1b0_14 e :=
  gap_iff check_88088082a1b0_14 e
example : tests check_88088082a1b0_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城市市容和环境卫生工作的领导，
加强工作
-/
def check_d944cdefc289_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城市市容和环境卫生工作的领导"⟩
theorem rule_d944cdefc289_4 (e : Evidence) :
    review check_d944cdefc289_4 e = .missing ↔ gap check_d944cdefc289_4 e :=
  gap_iff check_d944cdefc289_4 e
example : tests check_d944cdefc289_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生法律、法规和科学知识的宣传，
加强工作
-/
def check_d944cdefc289_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市市容和环境卫生法律、法规和科学知识的宣传"⟩
theorem rule_d944cdefc289_7 (e : Evidence) :
    review check_d944cdefc289_7 e = .missing ↔ gap check_d944cdefc289_7 e :=
  gap_iff check_d944cdefc289_7 e
example : tests check_d944cdefc289_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体以及其他社会组织应当加强文明祭祀宣传教育工作，
加强工作
-/
def check_9d5192c0df9d_7 : Rule := ⟨"国家机关、企业事业单位、社会团体以及其他社会组织", .strengthen, "文明祭祀宣传教育工作"⟩
theorem rule_9d5192c0df9d_7 (e : Evidence) :
    review check_9d5192c0df9d_7 e = .missing ↔ gap check_9d5192c0df9d_7 e :=
  gap_iff check_9d5192c0df9d_7 e
example : tests check_9d5192c0df9d_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
