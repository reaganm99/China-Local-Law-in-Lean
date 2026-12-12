import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第四条（节选）　市、区（县）人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_057c25c95265_4 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_057c25c95265_4 (e : Evidence) :
    review check_057c25c95265_4 e = .missing ↔ gap check_057c25c95265_4 e :=
  gap_iff check_057c25c95265_4 e
example : tests check_057c25c95265_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第五条（节选）　市、区（县）人民政府应当组织文旅行政部门及其他有关部门对本市历史文化遗产进行普查、确认、登记，
组织活动
-/
def check_982e49a788dd_5 : Rule := ⟨"市、区（县）人民政府", .organize, "文旅行政部门及其他有关部门对本市历史文化遗产进行普查、确认、登记"⟩
theorem rule_982e49a788dd_5 (e : Evidence) :
    review check_982e49a788dd_5 e = .missing ↔ gap check_982e49a788dd_5 e :=
  gap_iff check_982e49a788dd_5 e
example : tests check_982e49a788dd_5 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《哈密市历史文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82
原文节选
第六条（节选）　市、区（县）人民政府应当加强历史文化遗产保护的宣传教育，
加强工作
-/
def check_982e49a788dd_6 : Rule := ⟨"市、区（县）人民政府", .strengthen, "历史文化遗产保护的宣传教育"⟩
theorem rule_982e49a788dd_6 (e : Evidence) :
    review check_982e49a788dd_6 e = .missing ↔ gap check_982e49a788dd_6 e :=
  gap_iff check_982e49a788dd_6 e
example : tests check_982e49a788dd_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第三十四条（节选）　市、区（县）人民政府应当加强对本行政区域内城市更新活动的监督；
加强工作
-/
def check_cf8fad24ff9a_34 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对本行政区域内城市更新活动的监督"⟩
theorem rule_cf8fad24ff9a_34 (e : Evidence) :
    review check_cf8fad24ff9a_34 e = .missing ↔ gap check_cf8fad24ff9a_34 e :=
  gap_iff check_cf8fad24ff9a_34 e
example : tests check_cf8fad24ff9a_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第十二条（节选）　市、区（县）人民政府应当加强对哈密东天山、冰川、河流、湖泊、地下水、湿地和自然植被等生态系统的保护，
加强工作
-/
def check_e74a124d20f1_12 : Rule := ⟨"市、区（县）人民政府", .strengthen, "对哈密东天山、冰川、河流、湖泊、地下水、湿地和自然植被等生态系统的保护"⟩
theorem rule_e74a124d20f1_12 (e : Evidence) :
    review check_e74a124d20f1_12 e = .missing ↔ gap check_e74a124d20f1_12 e :=
  gap_iff check_e74a124d20f1_12 e
example : tests check_e74a124d20f1_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
