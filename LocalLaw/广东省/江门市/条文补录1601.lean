import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第二十七条（节选）　在旧城镇、旧厂房、旧村庄改造和新区建设中，建设项目涉及需抢救和保护历史建筑的，建设单位应当制订保护措施，
制定文件
-/
def check_0e2108622560_27 : Rule := ⟨.formulate, "在旧城镇、旧厂房、旧村庄改造和新区建设中，建设项目涉及需抢救和保护历史建筑的，建设单位", "保护措施"⟩
theorem rule_0e2108622560_27 (e : Evidence) :
    review check_0e2108622560_27 e = .missing ↔ gap check_0e2108622560_27 e :=
  gap_iff check_0e2108622560_27 e
example : tests check_0e2108622560_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第三条（节选）　市和县（市、区）人民政府应当将居家社区养老服务工作纳入国民经济和社会发展规划、政府年度工作计划，
纳入或列入事项
-/
def check_84d14424f208_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、政府年度工作计划", "市和县（市、区）人民政府", "居家社区养老服务工作"⟩
theorem rule_84d14424f208_3 (e : Evidence) :
    review check_84d14424f208_3 e = .missing ↔ gap check_84d14424f208_3 e :=
  gap_iff check_84d14424f208_3 e
example : tests check_84d14424f208_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第十六条（节选）　县（市、区）人民政府应当建立养老服务需求评估制度，
建立或设立事项
-/
def check_84d14424f208_16 : Rule := ⟨.establish, "县（市、区）人民政府", "养老服务需求评估制度"⟩
theorem rule_84d14424f208_16 (e : Evidence) :
    review check_84d14424f208_16 e = .missing ↔ gap check_84d14424f208_16 e :=
  gap_iff check_84d14424f208_16 e
example : tests check_84d14424f208_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文节选
第二十九条（节选）　卫生健康、医疗保障部门应当完善家庭病床制度，
健全或完善事项
-/
def check_84d14424f208_29 : Rule := ⟨.improve, "卫生健康、医疗保障部门", "家庭病床制度"⟩
theorem rule_84d14424f208_29 (e : Evidence) :
    review check_84d14424f208_29 e = .missing ↔ gap check_84d14424f208_29 e :=
  gap_iff check_84d14424f208_29 e
example : tests check_84d14424f208_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十二条（节选）　对停用的采矿、取土用地，应当制定生态恢复计划，
制定文件
-/
def check_03891d383d89_22 : Rule := ⟨.formulate, "对停用的采矿、取土用地，", "生态恢复计划"⟩
theorem rule_03891d383d89_22 (e : Evidence) :
    review check_03891d383d89_22 e = .missing ↔ gap check_03891d383d89_22 e :=
  gap_iff check_03891d383d89_22 e
example : tests check_03891d383d89_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第二十九条（节选）　县级以上人民政府应当制定重污染天气应急预案，
制定文件
-/
def check_03891d383d89_29 : Rule := ⟨.formulate, "县级以上人民政府", "重污染天气应急预案"⟩
theorem rule_03891d383d89_29 (e : Evidence) :
    review check_03891d383d89_29 e = .missing ↔ gap check_03891d383d89_29 e :=
  gap_iff check_03891d383d89_29 e
example : tests check_03891d383d89_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四条（节选）　市、县（市、区）应当建立健全精神文明建设专项工作机制，
建立与健全事项
-/
def check_a3288ac936e8_4 : Rule := ⟨.both, "市、县（市、区）", "精神文明建设专项工作机制"⟩
theorem rule_a3288ac936e8_4 (e : Evidence) :
    review check_a3288ac936e8_4 e = .missing ↔ gap check_a3288ac936e8_4 e :=
  gap_iff check_a3288ac936e8_4 e
example : tests check_a3288ac936e8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第十二条（节选）　有关国家机关和政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当制定文明服务规范标准，
制定文件
-/
def check_a3288ac936e8_12 : Rule := ⟨.formulate, "有关国家机关和政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等", "文明服务规范标准"⟩
theorem rule_a3288ac936e8_12 (e : Evidence) :
    review check_a3288ac936e8_12 e = .missing ↔ gap check_a3288ac936e8_12 e :=
  gap_iff check_a3288ac936e8_12 e
example : tests check_a3288ac936e8_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第三十一条（节选）　县级以上精神文明建设办公室应当建立健全文明行为促进与保障工作机制，
建立与健全事项
-/
def check_a3288ac936e8_31 : Rule := ⟨.both, "县级以上精神文明建设办公室", "文明行为促进与保障工作机制"⟩
theorem rule_a3288ac936e8_31 (e : Evidence) :
    review check_a3288ac936e8_31 e = .missing ↔ gap check_a3288ac936e8_31 e :=
  gap_iff check_a3288ac936e8_31 e
example : tests check_a3288ac936e8_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第九条（节选）　市、县（市、区）人民政府应当将气象人才培养和引进纳入当地人才计划，
纳入或列入事项
-/
def check_253c90111840_9 : Rule := ⟨.includeIn "当地人才计划", "市、县（市、区）人民政府", "气象人才培养和引进"⟩
theorem rule_253c90111840_9 (e : Evidence) :
    review check_253c90111840_9 e = .missing ↔ gap check_253c90111840_9 e :=
  gap_iff check_253c90111840_9 e
example : tests check_253c90111840_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二十三条（节选）　气象主管机构在开展人工影响天气作业前应当制定作业方案，
制定文件
-/
def check_253c90111840_23 : Rule := ⟨.formulate, "气象主管机构在开展人工影响天气作业前", "作业方案"⟩
theorem rule_253c90111840_23 (e : Evidence) :
    review check_253c90111840_23 e = .missing ↔ gap check_253c90111840_23 e :=
  gap_iff check_253c90111840_23 e
example : tests check_253c90111840_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第七条（节选）　教育主管部门应当将海丝史迹保护利用常识纳入中小学生教育内容，
纳入或列入事项
-/
def check_a943fb54a33d_7 : Rule := ⟨.includeIn "中小学生教育内容", "教育主管部门", "海丝史迹保护利用常识"⟩
theorem rule_a943fb54a33d_7 (e : Evidence) :
    review check_a943fb54a33d_7 e = .missing ↔ gap check_a943fb54a33d_7 e :=
  gap_iff check_a943fb54a33d_7 e
example : tests check_a943fb54a33d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第十九条（节选）　公安机关应当建立门楼号牌管理信息系统和标准地址二维码服务管理平台，
建立或设立事项
-/
def check_27c11633c76a_19 : Rule := ⟨.establish, "公安机关", "门楼号牌管理信息系统和标准地址二维码服务管理平台"⟩
theorem rule_27c11633c76a_19 (e : Evidence) :
    review check_27c11633c76a_19 e = .missing ↔ gap check_27c11633c76a_19 e :=
  gap_iff check_27c11633c76a_19 e
example : tests check_27c11633c76a_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文节选
第二十二条（节选）　公安机关应当建立健全门楼号档案管理制度，
建立与健全事项
-/
def check_27c11633c76a_22 : Rule := ⟨.both, "公安机关", "门楼号档案管理制度"⟩
theorem rule_27c11633c76a_22 (e : Evidence) :
    review check_27c11633c76a_22 e = .missing ↔ gap check_27c11633c76a_22 e :=
  gap_iff check_27c11633c76a_22 e
example : tests check_27c11633c76a_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
