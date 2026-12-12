import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十八条（节选）　县、乡（镇）人民政府应当将清理塑料废弃物纳入村庄、社区和单位清洁范围，
纳入或列入事项
-/
def check_91f41f89ee51_18 : Rule := ⟨.includeIn "村庄、社区和单位清洁范围", "县、乡（镇）人民政府", "清理塑料废弃物"⟩
theorem rule_91f41f89ee51_18 (e : Evidence) :
    review check_91f41f89ee51_18 e = .missing ↔ gap check_91f41f89ee51_18 e :=
  gap_iff check_91f41f89ee51_18 e
example : tests check_91f41f89ee51_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第十九条（节选）　旅游经营单位应当建立健全旅游景区生活垃圾常态化管理机制，
建立与健全事项
-/
def check_91f41f89ee51_19 : Rule := ⟨.both, "旅游经营单位", "旅游景区生活垃圾常态化管理机制"⟩
theorem rule_91f41f89ee51_19 (e : Evidence) :
    review check_91f41f89ee51_19 e = .missing ↔ gap check_91f41f89ee51_19 e :=
  gap_iff check_91f41f89ee51_19 e
example : tests check_91f41f89ee51_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第十七条（节选）　自治州、县人民政府应当制定开发利用太阳能、地热能、生物质能等清洁能源供热的支持政策，
制定文件
-/
def check_aa407425dced_17 : Rule := ⟨.formulate, "自治州、县人民政府", "开发利用太阳能、地热能、生物质能等清洁能源供热的支持政策"⟩
theorem rule_aa407425dced_17 (e : Evidence) :
    review check_aa407425dced_17 e = .missing ↔ gap check_aa407425dced_17 e :=
  gap_iff check_aa407425dced_17 e
example : tests check_aa407425dced_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十七条（节选）　自治州、县人民政府能源主管部门和自然资源、水利、林草等部门应当建立项目用地用林用草审查协调联动机制，
建立或设立事项
-/
def check_aa407425dced_27 : Rule := ⟨.establish, "自治州、县人民政府能源主管部门和自然资源、水利、林草等部门", "项目用地用林用草审查协调联动机制"⟩
theorem rule_aa407425dced_27 (e : Evidence) :
    review check_aa407425dced_27 e = .missing ↔ gap check_aa407425dced_27 e :=
  gap_iff check_aa407425dced_27 e
example : tests check_aa407425dced_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州促进清洁能源产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323
原文节选
第二十八条（节选）　自治州、县人民政府应当将清洁能源产业发展所需工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_aa407425dced_28 : Rule := ⟨.includeIn "本级财政预算", "自治州、县人民政府", "清洁能源产业发展所需工作经费"⟩
theorem rule_aa407425dced_28 (e : Evidence) :
    review check_aa407425dced_28 e = .missing ↔ gap check_aa407425dced_28 e :=
  gap_iff check_aa407425dced_28 e
example : tests check_aa407425dced_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第四条（节选）　自治州、县人民政府应当将城镇集中供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9c863a61df97_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "自治州、县人民政府", "城镇集中供热"⟩
theorem rule_9c863a61df97_4 (e : Evidence) :
    review check_9c863a61df97_4 e = .missing ↔ gap check_9c863a61df97_4 e :=
  gap_iff check_9c863a61df97_4 e
example : tests check_9c863a61df97_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第九条（节选）　库区管理单位应当建立健全库区管理保护制度，
建立与健全事项
-/
def check_cc3f7da3c0f6_9 : Rule := ⟨.both, "库区管理单位", "库区管理保护制度"⟩
theorem rule_cc3f7da3c0f6_9 (e : Evidence) :
    review check_cc3f7da3c0f6_9 e = .missing ↔ gap check_cc3f7da3c0f6_9 e :=
  gap_iff check_cc3f7da3c0f6_9 e
example : tests check_cc3f7da3c0f6_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
