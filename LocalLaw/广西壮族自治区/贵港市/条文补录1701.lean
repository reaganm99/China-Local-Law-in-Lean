import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十二条（节选）　市、县（市、区）文化旅游行政主管部门应当加强对古码头维护修缮工作的指导，
加强工作
-/
def check_1956de628438_22 : Rule := ⟨"市、县（市、区）文化旅游行政主管部门", .strengthen, "对古码头维护修缮工作的指导"⟩
theorem rule_1956de628438_22 (e : Evidence) :
    review check_1956de628438_22 e = .missing ↔ gap check_1956de628438_22 e :=
  gap_iff check_1956de628438_22 e
example : tests check_1956de628438_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十五条（节选）　市、县（市、区）文化旅游行政主管部门应当加强古码头非物质文化遗产的挖掘，
加强工作
-/
def check_1956de628438_25 : Rule := ⟨"市、县（市、区）文化旅游行政主管部门", .strengthen, "古码头非物质文化遗产的挖掘"⟩
theorem rule_1956de628438_25 (e : Evidence) :
    review check_1956de628438_25 e = .missing ↔ gap check_1956de628438_25 e :=
  gap_iff check_1956de628438_25 e
example : tests check_1956de628438_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强城市道路管理工作的组织领导。
加强工作
-/
def check_64044345efd6_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市道路管理工作的组织领导"⟩
theorem rule_64044345efd6_5 (e : Evidence) :
    review check_64044345efd6_5 e = .missing ↔ gap check_64044345efd6_5 e :=
  gap_iff check_64044345efd6_5 e
example : tests check_64044345efd6_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第七条（节选）　市、县（市）人民政府应当组织发展改革、住房建设、自然资源、城市管理、交通运输、公安、水利等行政主管部门，
组织活动
-/
def check_64044345efd6_7 : Rule := ⟨"市、县（市）人民政府", .organize, "发展改革、住房建设、自然资源、城市管理、交通运输、公安、水利等行政主管部门"⟩
theorem rule_64044345efd6_7 (e : Evidence) :
    review check_64044345efd6_7 e = .missing ↔ gap check_64044345efd6_7 e :=
  gap_iff check_64044345efd6_7 e
example : tests check_64044345efd6_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第九条（节选）　市、县级人民政府应当加强区域间的联系与合作，
加强工作
-/
def check_39860db91a69_9 : Rule := ⟨"市、县级人民政府", .strengthen, "区域间的联系与合作"⟩
theorem rule_39860db91a69_9 (e : Evidence) :
    review check_39860db91a69_9 e = .missing ↔ gap check_39860db91a69_9 e :=
  gap_iff check_39860db91a69_9 e
example : tests check_39860db91a69_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强扬尘污染防治信息化建设，
加强工作
-/
def check_796a87682c36_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "扬尘污染防治信息化建设"⟩
theorem rule_796a87682c36_11 (e : Evidence) :
    review check_796a87682c36_11 e = .missing ↔ gap check_796a87682c36_11 e :=
  gap_iff check_796a87682c36_11 e
example : tests check_796a87682c36_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第六条（节选）　市、县人民政府应当加强鹏山保护的宣传工作，
加强工作
-/
def check_9010004980d3_6 : Rule := ⟨"市、县人民政府", .strengthen, "鹏山保护的宣传工作"⟩
theorem rule_9010004980d3_6 (e : Evidence) :
    review check_9010004980d3_6 e = .missing ↔ gap check_9010004980d3_6 e :=
  gap_iff check_9010004980d3_6 e
example : tests check_9010004980d3_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
