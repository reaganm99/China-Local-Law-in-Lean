import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《嘉兴市住房租赁管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae
原文节选
第四条（节选）　市、县（市）人民政府应当建立住房租金发布制度，
建立或设立事项
-/
def check_9ec12d692b17_4 : Rule := ⟨.establish, "市、县（市）人民政府", "住房租金发布制度"⟩
theorem rule_9ec12d692b17_4 (e : Evidence) :
    review check_9ec12d692b17_4 e = .missing ↔ gap check_9ec12d692b17_4 e :=
  gap_iff check_9ec12d692b17_4 e
example : tests check_9ec12d692b17_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第四条（节选）　市、县（市、区）人民政府应当将儿童友好城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7c267787f2b9_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "儿童友好城市建设"⟩
theorem rule_7c267787f2b9_4 (e : Evidence) :
    review check_7c267787f2b9_4 e = .missing ↔ gap check_7c267787f2b9_4 e :=
  gap_iff check_7c267787f2b9_4 e
example : tests check_7c267787f2b9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全儿童参与公共活动和公共事务机制，
建立与健全事项
-/
def check_7c267787f2b9_10 : Rule := ⟨.both, "市、县（市、区）人民政府", "儿童参与公共活动和公共事务机制"⟩
theorem rule_7c267787f2b9_10 (e : Evidence) :
    review check_7c267787f2b9_10 e = .missing ↔ gap check_7c267787f2b9_10 e :=
  gap_iff check_7c267787f2b9_10 e
example : tests check_7c267787f2b9_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十一条（节选）　市、县（市、区）人民政府应当完善儿童健康服务体系，
健全或完善事项
-/
def check_7c267787f2b9_11 : Rule := ⟨.improve, "市、县（市、区）人民政府", "儿童健康服务体系"⟩
theorem rule_7c267787f2b9_11 (e : Evidence) :
    review check_7c267787f2b9_11 e = .missing ↔ gap check_7c267787f2b9_11 e :=
  gap_iff check_7c267787f2b9_11 e
example : tests check_7c267787f2b9_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全公共文化服务人才引进、培训和激励机制。
建立与健全事项
-/
def check_261dd8764af0_21 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "公共文化服务人才引进、培训和激励机制"⟩
theorem rule_261dd8764af0_21 (e : Evidence) :
    review check_261dd8764af0_21 e = .missing ↔ gap check_261dd8764af0_21 e :=
  gap_iff check_261dd8764af0_21 e
example : tests check_261dd8764af0_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第六条（节选）　市、县两级人民政府应当将本行政区域内的大运河遗产保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_0731239c3c7e_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县两级人民政府", "本行政区域内的大运河遗产保护"⟩
theorem rule_0731239c3c7e_6 (e : Evidence) :
    review check_0731239c3c7e_6 e = .missing ↔ gap check_0731239c3c7e_6 e :=
  gap_iff check_0731239c3c7e_6 e
example : tests check_0731239c3c7e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立有关部门共同参与、协同配合的不文明行为信息共享和执法合作工作机制。
建立或设立事项
-/
def check_93a09c89a283_16 : Rule := ⟨.establish, "市、县（市、区）人民政府", "有关部门共同参与、协同配合的不文明行为信息共享和执法合作工作机制"⟩
theorem rule_93a09c89a283_16 (e : Evidence) :
    review check_93a09c89a283_16 e = .missing ↔ gap check_93a09c89a283_16 e :=
  gap_iff check_93a09c89a283_16 e
example : tests check_93a09c89a283_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第十八条（节选）　机关、团体、企事业单位等应当将文明行为教育纳入入职培训、岗位培训。
纳入或列入事项
-/
def check_93a09c89a283_18 : Rule := ⟨.includeIn "入职培训、岗位培训", "机关、团体、企事业单位等", "文明行为教育"⟩
theorem rule_93a09c89a283_18 (e : Evidence) :
    review check_93a09c89a283_18 e = .missing ↔ gap check_93a09c89a283_18 e :=
  gap_iff check_93a09c89a283_18 e
example : tests check_93a09c89a283_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立政府、金融机构和科创企业之间的信息对接机制，
建立或设立事项
-/
def check_5af9795e48ed_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "政府、金融机构和科创企业之间的信息对接机制"⟩
theorem rule_5af9795e48ed_13 (e : Evidence) :
    review check_5af9795e48ed_13 e = .missing ↔ gap check_5af9795e48ed_13 e :=
  gap_iff check_5af9795e48ed_13 e
example : tests check_5af9795e48ed_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
