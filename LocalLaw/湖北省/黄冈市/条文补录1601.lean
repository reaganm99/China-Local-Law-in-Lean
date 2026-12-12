import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《黄冈市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e
原文节选
第七条（节选）　街道办事处、乡镇人民政府应当建立健全人民调解、行业调解、行政调解、司法调解等构成的物业服务纠纷多元解决机制，
建立与健全事项
-/
def check_f1658a0f6288_7 : Rule := ⟨.both, "街道办事处、乡镇人民政府", "人民调解、行业调解、行政调解、司法调解等构成的物业服务纠纷多元解决机制"⟩
theorem rule_f1658a0f6288_7 (e : Evidence) :
    review check_f1658a0f6288_7 e = .missing ↔ gap check_f1658a0f6288_7 e :=
  gap_iff check_f1658a0f6288_7 e
example : tests check_f1658a0f6288_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十六条（节选）　民政部门应当建立城市与农村养老服务对口支援和合作机制，
建立或设立事项
-/
def check_2fd93f15a258_26 : Rule := ⟨.establish, "民政部门", "城市与农村养老服务对口支援和合作机制"⟩
theorem rule_2fd93f15a258_26 (e : Evidence) :
    review check_2fd93f15a258_26 e = .missing ↔ gap check_2fd93f15a258_26 e :=
  gap_iff check_2fd93f15a258_26 e
example : tests check_2fd93f15a258_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十五条（节选）　市和县（市、区）人民政府应当将生活照料、家政服务、康复护理、医疗保健、精神慰藉、家庭无障碍改造等服务纳入政府购买服务指导性目录。
纳入或列入事项
-/
def check_2fd93f15a258_45 : Rule := ⟨.includeIn "政府购买服务指导性目录", "市和县（市、区）人民政府", "生活照料、家政服务、康复护理、医疗保健、精神慰藉、家庭无障碍改造等服务"⟩
theorem rule_2fd93f15a258_45 (e : Evidence) :
    review check_2fd93f15a258_45 e = .missing ↔ gap check_2fd93f15a258_45 e :=
  gap_iff check_2fd93f15a258_45 e
example : tests check_2fd93f15a258_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第四十条（节选）　市、县（市）人民政府应当将城市公共交通发展资金纳入本级公共财政预算，
纳入或列入事项
-/
def check_828faf43a59b_40 : Rule := ⟨.includeIn "本级公共财政预算", "市、县（市）人民政府", "城市公共交通发展资金"⟩
theorem rule_828faf43a59b_40 (e : Evidence) :
    review check_828faf43a59b_40 e = .missing ↔ gap check_828faf43a59b_40 e :=
  gap_iff check_828faf43a59b_40 e
example : tests check_828faf43a59b_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十四条（节选）　市和县（市、区）人民政府应当将文明行为促进工作纳入精神文明创建考核目标，
纳入或列入事项
-/
def check_32969c8180e7_24 : Rule := ⟨.includeIn "精神文明创建考核目标", "市和县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_32969c8180e7_24 (e : Evidence) :
    review check_32969c8180e7_24 e = .missing ↔ gap check_32969c8180e7_24 e :=
  gap_iff check_32969c8180e7_24 e
example : tests check_32969c8180e7_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第二十七条（节选）　行政执法部门之间应当建立信息共享和执法合作机制。
建立或设立事项
-/
def check_32969c8180e7_27 : Rule := ⟨.establish, "行政执法部门之间", "信息共享和执法合作机制"⟩
theorem rule_32969c8180e7_27 (e : Evidence) :
    review check_32969c8180e7_27 e = .missing ↔ gap check_32969c8180e7_27 e :=
  gap_iff check_32969c8180e7_27 e
example : tests check_32969c8180e7_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第三十条（节选）　行政审批、公共资源交易、金融、邮政、通信、医院、公共交通等窗口服务行业应当制定优质服务标准和行业规范，
制定文件
-/
def check_32969c8180e7_30 : Rule := ⟨.formulate, "行政审批、公共资源交易、金融、邮政、通信、医院、公共交通等窗口服务行业", "优质服务标准和行业规范"⟩
theorem rule_32969c8180e7_30 (e : Evidence) :
    review check_32969c8180e7_30 e = .missing ↔ gap check_32969c8180e7_30 e :=
  gap_iff check_32969c8180e7_30 e
example : tests check_32969c8180e7_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第九条（节选）　市和县（市、区）人民政府应当建立畜禽养殖污染举报投诉制度，
建立或设立事项
-/
def check_6d3924ce6023_9 : Rule := ⟨.establish, "市和县（市、区）人民政府", "畜禽养殖污染举报投诉制度"⟩
theorem rule_6d3924ce6023_9 (e : Evidence) :
    review check_6d3924ce6023_9 e = .missing ↔ gap check_6d3924ce6023_9 e :=
  gap_iff check_6d3924ce6023_9 e
example : tests check_6d3924ce6023_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第七条（节选）　市、县(市、区)人民政府应当将违法建设治理工作经费纳入财政预算。
纳入或列入事项
-/
def check_3d4d48a10e05_7 : Rule := ⟨.includeIn "财政预算", "市、县(市、区)人民政府", "违法建设治理工作经费"⟩
theorem rule_3d4d48a10e05_7 (e : Evidence) :
    review check_3d4d48a10e05_7 e = .missing ↔ gap check_3d4d48a10e05_7 e :=
  gap_iff check_3d4d48a10e05_7 e
example : tests check_3d4d48a10e05_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄冈市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
原文节选
第十一条（节选）　市、县(市、区)人民政府应当建立违法建设巡查制度，
建立或设立事项
-/
def check_3d4d48a10e05_11 : Rule := ⟨.establish, "市、县(市、区)人民政府", "违法建设巡查制度"⟩
theorem rule_3d4d48a10e05_11 (e : Evidence) :
    review check_3d4d48a10e05_11 e = .missing ↔ gap check_3d4d48a10e05_11 e :=
  gap_iff check_3d4d48a10e05_11 e
example : tests check_3d4d48a10e05_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
