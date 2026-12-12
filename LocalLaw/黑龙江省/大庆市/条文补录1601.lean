import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第四条（节选）　市、县（区）人民政府应当将水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f29a83a2fd30_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "水环境保护工作"⟩
theorem rule_f29a83a2fd30_4 (e : Evidence) :
    review check_f29a83a2fd30_4 e = .missing ↔ gap check_f29a83a2fd30_4 e :=
  gap_iff check_f29a83a2fd30_4 e
example : tests check_f29a83a2fd30_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第三十七条（节选）　市、县（区）人民政府及有关主管部门应当建立健全文明行为激励机制，
建立与健全事项
-/
def check_7db97db6278d_37 : Rule := ⟨.both, "市、县（区）人民政府及有关主管部门", "文明行为激励机制"⟩
theorem rule_7db97db6278d_37 (e : Evidence) :
    review check_7db97db6278d_37 e = .missing ↔ gap check_7db97db6278d_37 e :=
  gap_iff check_7db97db6278d_37 e
example : tests check_7db97db6278d_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第五条（节选）　市、县（区）人民政府应当将机动车停车场管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ca3aba27e2bb_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "机动车停车场管理工作"⟩
theorem rule_ca3aba27e2bb_5 (e : Evidence) :
    review check_ca3aba27e2bb_5 e = .missing ↔ gap check_ca3aba27e2bb_5 e :=
  gap_iff check_ca3aba27e2bb_5 e
example : tests check_ca3aba27e2bb_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第八条（节选）　城市管理、自然资源、住房和城乡建设、公安机关交通管理、市场监督管理、消防救援、人防等部门应当建立协调联动工作机制，
建立或设立事项
-/
def check_ca3aba27e2bb_8 : Rule := ⟨.establish, "城市管理、自然资源、住房和城乡建设、公安机关交通管理、市场监督管理、消防救援、人防等部门", "协调联动工作机制"⟩
theorem rule_ca3aba27e2bb_8 (e : Evidence) :
    review check_ca3aba27e2bb_8 e = .missing ↔ gap check_ca3aba27e2bb_8 e :=
  gap_iff check_ca3aba27e2bb_8 e
example : tests check_ca3aba27e2bb_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第八条（节选）　市、县（区）人民政府应当将残疾人社会保障所需经费和残疾人专门协会工作经费列入本级财政预算，
纳入或列入事项
-/
def check_4df25df5a7c3_8 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "残疾人社会保障所需经费和残疾人专门协会工作经费"⟩
theorem rule_4df25df5a7c3_8 (e : Evidence) :
    review check_4df25df5a7c3_8 e = .missing ↔ gap check_4df25df5a7c3_8 e :=
  gap_iff check_4df25df5a7c3_8 e
example : tests check_4df25df5a7c3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第十七条（节选）　各级人民政府和有关部门应当将符合农村住房改造政策的残疾人纳入住房救助范围，
纳入或列入事项
-/
def check_4df25df5a7c3_17 : Rule := ⟨.includeIn "住房救助范围", "各级人民政府和有关部门", "符合农村住房改造政策的残疾人"⟩
theorem rule_4df25df5a7c3_17 (e : Evidence) :
    review check_4df25df5a7c3_17 e = .missing ↔ gap check_4df25df5a7c3_17 e :=
  gap_iff check_4df25df5a7c3_17 e
example : tests check_4df25df5a7c3_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十八条（节选）　社会救助管理部门以及相关机构应当建立社会力量参与残疾人社会救助的机制和渠道，
建立或设立事项
-/
def check_4df25df5a7c3_28 : Rule := ⟨.establish, "社会救助管理部门以及相关机构", "社会力量参与残疾人社会救助的机制和渠道"⟩
theorem rule_4df25df5a7c3_28 (e : Evidence) :
    review check_4df25df5a7c3_28 e = .missing ↔ gap check_4df25df5a7c3_28 e :=
  gap_iff check_4df25df5a7c3_28 e
example : tests check_4df25df5a7c3_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第十三条（节选）　市、县（区）人民政府应当建立海绵城市建设项目储备制度。
建立或设立事项
-/
def check_bf5663d9e07e_13 : Rule := ⟨.establish, "市、县（区）人民政府", "海绵城市建设项目储备制度"⟩
theorem rule_bf5663d9e07e_13 (e : Evidence) :
    review check_bf5663d9e07e_13 e = .missing ↔ gap check_bf5663d9e07e_13 e :=
  gap_iff check_bf5663d9e07e_13 e
example : tests check_bf5663d9e07e_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十一条（节选）　建设项目竣工后，建设单位应当将海绵城市设施纳入竣工验收范围，
纳入或列入事项
-/
def check_bf5663d9e07e_21 : Rule := ⟨.includeIn "竣工验收范围", "建设项目竣工后，建设单位", "海绵城市设施"⟩
theorem rule_bf5663d9e07e_21 (e : Evidence) :
    review check_bf5663d9e07e_21 e = .missing ↔ gap check_bf5663d9e07e_21 e :=
  gap_iff check_bf5663d9e07e_21 e
example : tests check_bf5663d9e07e_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立海绵城市考核评价制度，
建立或设立事项
-/
def check_bf5663d9e07e_28 : Rule := ⟨.establish, "市、县（区）人民政府", "海绵城市考核评价制度"⟩
theorem rule_bf5663d9e07e_28 (e : Evidence) :
    review check_bf5663d9e07e_28 e = .missing ↔ gap check_bf5663d9e07e_28 e :=
  gap_iff check_bf5663d9e07e_28 e
example : tests check_bf5663d9e07e_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第四条（节选）　县（区）人民政府应当将街道办事处、乡镇人民政府履行物业管理职责所需经费纳入财政预算。
纳入或列入事项
-/
def check_cbae8a51b995_4 : Rule := ⟨.includeIn "财政预算", "县（区）人民政府", "街道办事处、乡镇人民政府履行物业管理职责所需经费"⟩
theorem rule_cbae8a51b995_4 (e : Evidence) :
    review check_cbae8a51b995_4 e = .missing ↔ gap check_cbae8a51b995_4 e :=
  gap_iff check_cbae8a51b995_4 e
example : tests check_cbae8a51b995_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第六十二条（节选）　市、县（区）物业行政主管部门及其他行政主管部门应当建立健全投诉举报和联合执法制度，
建立与健全事项
-/
def check_cbae8a51b995_62 : Rule := ⟨.both, "市、县（区）物业行政主管部门及其他行政主管部门", "投诉举报和联合执法制度"⟩
theorem rule_cbae8a51b995_62 (e : Evidence) :
    review check_cbae8a51b995_62 e = .missing ↔ gap check_cbae8a51b995_62 e :=
  gap_iff check_cbae8a51b995_62 e
example : tests check_cbae8a51b995_62 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
