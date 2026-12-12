import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第十二条（节选）　农业技术推广机构应当加强对村农业技术推广服务站点和农民技术人员的指导。
加强工作
-/
def check_d819d76c342a_12 : Rule := ⟨"农业技术推广机构", .strengthen, "对村农业技术推广服务站点和农民技术人员的指导"⟩
theorem rule_d819d76c342a_12 (e : Evidence) :
    review check_d819d76c342a_12 e = .missing ↔ gap check_d819d76c342a_12 e :=
  gap_iff check_d819d76c342a_12 e
example : tests check_d819d76c342a_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十五条（节选）　农业技术推广部门应当组织对重大农业技术进行评价，
组织活动
-/
def check_d819d76c342a_25 : Rule := ⟨"农业技术推广部门", .organize, "对重大农业技术进行评价"⟩
theorem rule_d819d76c342a_25 (e : Evidence) :
    review check_d819d76c342a_25 e = .missing ↔ gap check_d819d76c342a_25 e :=
  gap_iff check_d819d76c342a_25 e
example : tests check_d819d76c342a_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第五条（节选）　市、县（市）、区人民政府应当加强对历史街区、历史建筑保护工作的领导，
加强工作
-/
def check_7677cf8e5ebb_5 : Rule := ⟨"市、县（市）、区人民政府", .strengthen, "对历史街区、历史建筑保护工作的领导"⟩
theorem rule_7677cf8e5ebb_5 (e : Evidence) :
    review check_7677cf8e5ebb_5 e = .missing ↔ gap check_7677cf8e5ebb_5 e :=
  gap_iff check_7677cf8e5ebb_5 e
example : tests check_7677cf8e5ebb_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第七条（节选）　市、县（市）人民政府应当加强城乡空间基础地理信息资源建设，
加强工作
-/
def check_50564963874a_7 : Rule := ⟨"市、县（市）人民政府", .strengthen, "城乡空间基础地理信息资源建设"⟩
theorem rule_50564963874a_7 (e : Evidence) :
    review check_50564963874a_7 e = .missing ↔ gap check_50564963874a_7 e :=
  gap_iff check_50564963874a_7 e
example : tests check_50564963874a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第八条（节选）　城镇排水与污水处理行政主管部门应当加强城镇广场、立交桥下、地下构筑物、棚户区等易涝点的治理，
加强工作
-/
def check_e7ff7a4e0033_8 : Rule := ⟨"城镇排水与污水处理行政主管部门", .strengthen, "城镇广场、立交桥下、地下构筑物、棚户区等易涝点的治理"⟩
theorem rule_e7ff7a4e0033_8 (e : Evidence) :
    review check_e7ff7a4e0033_8 e = .missing ↔ gap check_e7ff7a4e0033_8 e :=
  gap_iff check_e7ff7a4e0033_8 e
example : tests check_e7ff7a4e0033_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第十四条（节选）　市、县（市、区）档案主管部门应当加强档案信息化工作，
加强工作
-/
def check_a537dee8cf8f_14 : Rule := ⟨"市、县（市、区）档案主管部门", .strengthen, "档案信息化工作"⟩
theorem rule_a537dee8cf8f_14 (e : Evidence) :
    review check_a537dee8cf8f_14 e = .missing ↔ gap check_a537dee8cf8f_14 e :=
  gap_iff check_a537dee8cf8f_14 e
example : tests check_a537dee8cf8f_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
