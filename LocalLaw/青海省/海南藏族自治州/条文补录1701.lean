import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第四条（节选）　自治州、县人民政府应当加强对不可降解塑料制品监督管理工作的领导，
加强工作
-/
def check_91f41f89ee51_4 : Rule := ⟨"自治州、县人民政府", .strengthen, "对不可降解塑料制品监督管理工作的领导"⟩
theorem rule_91f41f89ee51_4 (e : Evidence) :
    review check_91f41f89ee51_4 e = .missing ↔ gap check_91f41f89ee51_4 e :=
  gap_iff check_91f41f89ee51_4 e
example : tests check_91f41f89ee51_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十七条（节选）　自治州、县人民政府工业商务和信息化部门应当加强涉及风、光、热、水、储及其装备制造、电力基础设施等相关企业的管理，
加强工作
-/
def check_91f41f89ee51_17 : Rule := ⟨"自治州、县人民政府工业商务和信息化部门", .strengthen, "涉及风、光、热、水、储及其装备制造、电力基础设施等相关企业的管理"⟩
theorem rule_91f41f89ee51_17 (e : Evidence) :
    review check_91f41f89ee51_17 e = .missing ↔ gap check_91f41f89ee51_17 e :=
  gap_iff check_91f41f89ee51_17 e
example : tests check_91f41f89ee51_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第八条（节选）　自治州、县人民政府统计部门应当加强对清洁能源产业的统计调查和监测分析，
加强工作
-/
def check_aa407425dced_8 : Rule := ⟨"自治州、县人民政府统计部门", .strengthen, "对清洁能源产业的统计调查和监测分析"⟩
theorem rule_aa407425dced_8 (e : Evidence) :
    review check_aa407425dced_8 e = .missing ↔ gap check_aa407425dced_8 e :=
  gap_iff check_aa407425dced_8 e
example : tests check_aa407425dced_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第三十三条（节选）　自治州、县人民政府应当加强对本级人民政府相关部门和下级人民政府清洁能源产业发展工作的监督检查。
加强工作
-/
def check_aa407425dced_33 : Rule := ⟨"自治州、县人民政府", .strengthen, "对本级人民政府相关部门和下级人民政府清洁能源产业发展工作的监督检查"⟩
theorem rule_aa407425dced_33 (e : Evidence) :
    review check_aa407425dced_33 e = .missing ↔ gap check_aa407425dced_33 e :=
  gap_iff check_aa407425dced_33 e
example : tests check_aa407425dced_33 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第二十八条（节选）　自治州、县人民政府住房城乡建设主管部门应当加强对供热单位经营活动、服务情况及供热设施安全的监督检查，
加强工作
-/
def check_9c863a61df97_28 : Rule := ⟨"自治州、县人民政府住房城乡建设主管部门", .strengthen, "对供热单位经营活动、服务情况及供热设施安全的监督检查"⟩
theorem rule_9c863a61df97_28 (e : Evidence) :
    review check_9c863a61df97_28 e = .missing ↔ gap check_9c863a61df97_28 e :=
  gap_iff check_9c863a61df97_28 e
example : tests check_9c863a61df97_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第十一条（节选）　自治州、县人民政府公安、交通运输等部门和邮政管理部门应当加强协调配合，
加强工作
-/
def check_8bb3989fbee3_11 : Rule := ⟨"自治州、县人民政府公安、交通运输等部门和邮政管理部门", .strengthen, "协调配合"⟩
theorem rule_8bb3989fbee3_11 (e : Evidence) :
    review check_8bb3989fbee3_11 e = .missing ↔ gap check_8bb3989fbee3_11 e :=
  gap_iff check_8bb3989fbee3_11 e
example : tests check_8bb3989fbee3_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第十七条（节选）　库区上游、左右岸的县、乡（镇）人民政府应当加强水库集水区域内放牧、养殖、生产加工以及生活垃圾处理等行为的水污染防治，
加强工作
-/
def check_cc3f7da3c0f6_17 : Rule := ⟨"库区上游、左右岸的县、乡（镇）人民政府", .strengthen, "水库集水区域内放牧、养殖、生产加工以及生活垃圾处理等行为的水污染防治"⟩
theorem rule_cc3f7da3c0f6_17 (e : Evidence) :
    review check_cc3f7da3c0f6_17 e = .missing ↔ gap check_cc3f7da3c0f6_17 e :=
  gap_iff check_cc3f7da3c0f6_17 e
example : tests check_cc3f7da3c0f6_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
