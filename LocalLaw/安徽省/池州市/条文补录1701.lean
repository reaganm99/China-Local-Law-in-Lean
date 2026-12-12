import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第四条（节选）　市和县、区人民政府应当组织开展系列宣传、对话、奖励等活动，
组织开展活动
-/
def check_61756dabb70e_4 : Rule := ⟨"市和县、区人民政府", .organizeConduct, "系列宣传、对话、奖励等活动"⟩
theorem rule_61756dabb70e_4 (e : Evidence) :
    review check_61756dabb70e_4 e = .missing ↔ gap check_61756dabb70e_4 e :=
  gap_iff check_61756dabb70e_4 e
example : tests check_61756dabb70e_4 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十条（节选）　市和县、区人民政府应当组织开展政务服务质量评价，
组织开展活动
-/
def check_61756dabb70e_20 : Rule := ⟨"市和县、区人民政府", .organizeConduct, "政务服务质量评价"⟩
theorem rule_61756dabb70e_20 (e : Evidence) :
    review check_61756dabb70e_20 e = .missing ↔ gap check_61756dabb70e_20 e :=
  gap_iff check_61756dabb70e_20 e
example : tests check_61756dabb70e_20 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第三条（节选）　市和县、区人民政府应当加强对住宅电梯安全工作的领导，
加强工作
-/
def check_2f5904455293_3 : Rule := ⟨"市和县、区人民政府", .strengthen, "对住宅电梯安全工作的领导"⟩
theorem rule_2f5904455293_3 (e : Evidence) :
    review check_2f5904455293_3 e = .missing ↔ gap check_2f5904455293_3 e :=
  gap_iff check_2f5904455293_3 e
example : tests check_2f5904455293_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十三条（节选）　市、县、区人民政府及其城市管理行政主管部门应当加强对城市管理执法队伍的建设和管理。
加强工作
-/
def check_9ddf1a8e5ec8_43 : Rule := ⟨"市、县、区人民政府及其城市管理行政主管部门", .strengthen, "对城市管理执法队伍的建设和管理"⟩
theorem rule_9ddf1a8e5ec8_43 (e : Evidence) :
    review check_9ddf1a8e5ec8_43 e = .missing ↔ gap check_9ddf1a8e5ec8_43 e :=
  gap_iff check_9ddf1a8e5ec8_43 e
example : tests check_9ddf1a8e5ec8_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第二十二条（节选）　市和县、区人民政府应当加强市政、交通、文体等基础设施的规划、建设和管理，
加强工作
-/
def check_13d2d2e04aa2_22 : Rule := ⟨"市和县、区人民政府", .strengthen, "市政、交通、文体等基础设施的规划、建设和管理"⟩
theorem rule_13d2d2e04aa2_22 (e : Evidence) :
    review check_13d2d2e04aa2_22 e = .missing ↔ gap check_13d2d2e04aa2_22 e :=
  gap_iff check_13d2d2e04aa2_22 e
example : tests check_13d2d2e04aa2_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十三条（节选）　市和县、区人民政府应当加强对海绵城市专项规划实施的监督检查。
加强工作
-/
def check_6f9b970f7a58_13 : Rule := ⟨"市和县、区人民政府", .strengthen, "对海绵城市专项规划实施的监督检查"⟩
theorem rule_6f9b970f7a58_13 (e : Evidence) :
    review check_6f9b970f7a58_13 e = .missing ↔ gap check_6f9b970f7a58_13 e :=
  gap_iff check_6f9b970f7a58_13 e
example : tests check_6f9b970f7a58_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第四条（节选）　市和县、区人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_1d40e6196a55_4 : Rule := ⟨"市和县、区人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_1d40e6196a55_4 (e : Evidence) :
    review check_1d40e6196a55_4 e = .missing ↔ gap check_1d40e6196a55_4 e :=
  gap_iff check_1d40e6196a55_4 e
example : tests check_1d40e6196a55_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
