import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强对本行政区域内公共文化体育设施的开放、服务和管理工作的领导。
加强工作
-/
def check_95eacf9f6f5d_7 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内公共文化体育设施的开放、服务和管理工作的领导"⟩
theorem rule_95eacf9f6f5d_7 (e : Evidence) :
    review check_95eacf9f6f5d_7 e = .missing ↔ gap check_95eacf9f6f5d_7 e :=
  gap_iff check_95eacf9f6f5d_7 e
example : tests check_95eacf9f6f5d_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域公共消防设施管理工作的领导，
加强工作
-/
def check_db3a414dc42e_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域公共消防设施管理工作的领导"⟩
theorem rule_db3a414dc42e_3 (e : Evidence) :
    review check_db3a414dc42e_3 e = .missing ↔ gap check_db3a414dc42e_3 e :=
  gap_iff check_db3a414dc42e_3 e
example : tests check_db3a414dc42e_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十六条（节选）　市、北之江流域县（区）人民政府应当加强北之江流域河流湿地、湖泊湿地、溪源湿地等重要水源涵养空间的保护，
加强工作
-/
def check_657404751534_26 : Rule := ⟨"市、北之江流域县（区）人民政府", .strengthen, "北之江流域河流湿地、湖泊湿地、溪源湿地等重要水源涵养空间的保护"⟩
theorem rule_657404751534_26 (e : Evidence) :
    review check_657404751534_26 e = .missing ↔ gap check_657404751534_26 e :=
  gap_iff check_657404751534_26 e
example : tests check_657404751534_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对本行政区域内城市二次供水管理工作的领导，
加强工作
-/
def check_e378c312b932_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内城市二次供水管理工作的领导"⟩
theorem rule_e378c312b932_5 (e : Evidence) :
    review check_e378c312b932_5 e = .missing ↔ gap check_e378c312b932_5 e :=
  gap_iff check_e378c312b932_5 e
example : tests check_e378c312b932_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第十六条（节选）　忻城县人民政府文物行政部门应当加强对莫土司衙署的管理监督。
加强工作
-/
def check_d6eb366b492e_16 : Rule := ⟨"忻城县人民政府文物行政部门", .strengthen, "对莫土司衙署的管理监督"⟩
theorem rule_d6eb366b492e_16 (e : Evidence) :
    review check_d6eb366b492e_16 e = .missing ↔ gap check_d6eb366b492e_16 e :=
  gap_iff check_d6eb366b492e_16 e
example : tests check_d6eb366b492e_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十四条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当组织做好立法调研活动。
组织活动
-/
def check_7e25c278474b_24 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .organize, "做好立法调研活动"⟩
theorem rule_7e25c278474b_24 (e : Evidence) :
    review check_7e25c278474b_24 e = .missing ↔ gap check_7e25c278474b_24 e :=
  gap_iff check_7e25c278474b_24 e
example : tests check_7e25c278474b_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
