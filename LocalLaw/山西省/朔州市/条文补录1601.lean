import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第四十四条（节选）　市人民代表大会进行选举，应当制定选举办法。
制定文件
-/
def check_6dfd6f3d15ff_44 : Rule := ⟨.formulate, "市人民代表大会进行选举，", "选举办法"⟩
theorem rule_6dfd6f3d15ff_44 (e : Evidence) :
    review check_6dfd6f3d15ff_44 e = .missing ↔ gap check_6dfd6f3d15ff_44 e :=
  gap_iff check_6dfd6f3d15ff_44 e
example : tests check_6dfd6f3d15ff_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第五十一条（节选）　市、县（市、区）物业管理主管部门应当建立健全物业服务人考核体系和信用评价体系，
建立与健全事项
-/
def check_038f39fadb8d_51 : Rule := ⟨.both, "市、县（市、区）物业管理主管部门", "物业服务人考核体系和信用评价体系"⟩
theorem rule_038f39fadb8d_51 (e : Evidence) :
    review check_038f39fadb8d_51 e = .missing ↔ gap check_038f39fadb8d_51 e :=
  gap_iff check_038f39fadb8d_51 e
example : tests check_038f39fadb8d_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将城乡生活垃圾利用、处置设施建设纳入政府公共服务体系，
纳入或列入事项
-/
def check_ed87aab0dcb2_28 : Rule := ⟨.includeIn "政府公共服务体系", "市、县（市、区）人民政府", "城乡生活垃圾利用、处置设施建设"⟩
theorem rule_ed87aab0dcb2_28 (e : Evidence) :
    review check_ed87aab0dcb2_28 e = .missing ↔ gap check_ed87aab0dcb2_28 e :=
  gap_iff check_ed87aab0dcb2_28 e
example : tests check_ed87aab0dcb2_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立和完善城市垃圾管理的考核评价制度。
建立与健全事项
-/
def check_266a91480f88_7 : Rule := ⟨.both, "市、县（市、区）人民政府", "城市垃圾管理的考核评价制度"⟩
theorem rule_266a91480f88_7 (e : Evidence) :
    review check_266a91480f88_7 e = .missing ↔ gap check_266a91480f88_7 e :=
  gap_iff check_266a91480f88_7 e
example : tests check_266a91480f88_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_65fbfef5b1cd_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_65fbfef5b1cd_4 (e : Evidence) :
    review check_65fbfef5b1cd_4 e = .missing ↔ gap check_65fbfef5b1cd_4 e :=
  gap_iff check_65fbfef5b1cd_4 e
example : tests check_65fbfef5b1cd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_65fbfef5b1cd_35 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（市、区）人民政府", "重污染天气应对"⟩
theorem rule_65fbfef5b1cd_35 (e : Evidence) :
    review check_65fbfef5b1cd_35 e = .missing ↔ gap check_65fbfef5b1cd_35 e :=
  gap_iff check_65fbfef5b1cd_35 e
example : tests check_65fbfef5b1cd_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第十五条（节选）　佛宫寺释迦塔保护管理机构实施佛宫寺释迦塔修缮、抢险加固、保护性设施建设等文物保护工程，应当制定文物保护工程方案，
制定文件
-/
def check_f3dfb5f6dd55_15 : Rule := ⟨.formulate, "佛宫寺释迦塔保护管理机构实施佛宫寺释迦塔修缮、抢险加固、保护性设施建设等文物保护工程，", "文物保护工程方案"⟩
theorem rule_f3dfb5f6dd55_15 (e : Evidence) :
    review check_f3dfb5f6dd55_15 e = .missing ↔ gap check_f3dfb5f6dd55_15 e :=
  gap_iff check_f3dfb5f6dd55_15 e
example : tests check_f3dfb5f6dd55_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十四条（节选）　市、县(市、区)人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_6584c37034c1_24 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县(市、区)人民政府", "文明行为促进工作"⟩
theorem rule_6584c37034c1_24 (e : Evidence) :
    review check_6584c37034c1_24 e = .missing ↔ gap check_6584c37034c1_24 e :=
  gap_iff check_6584c37034c1_24 e
example : tests check_6584c37034c1_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立健全文明行为促进工作目标责任制和考评制度。
建立与健全事项
-/
def check_6584c37034c1_25 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_6584c37034c1_25 (e : Evidence) :
    review check_6584c37034c1_25 e = .missing ↔ gap check_6584c37034c1_25 e :=
  gap_iff check_6584c37034c1_25 e
example : tests check_6584c37034c1_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十六条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全文明行为表彰奖励制度，
建立与健全事项
-/
def check_6584c37034c1_26 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "文明行为表彰奖励制度"⟩
theorem rule_6584c37034c1_26 (e : Evidence) :
    review check_6584c37034c1_26 e = .missing ↔ gap check_6584c37034c1_26 e :=
  gap_iff check_6584c37034c1_26 e
example : tests check_6584c37034c1_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第十条（节选）　电动自行车的销售者应当建立进货台账和实名制销售台账；
建立或设立事项
-/
def check_1ccf96265737_10 : Rule := ⟨.establish, "电动自行车的销售者", "进货台账和实名制销售台账"⟩
theorem rule_1ccf96265737_10 (e : Evidence) :
    review check_1ccf96265737_10 e = .missing ↔ gap check_1ccf96265737_10 e :=
  gap_iff check_1ccf96265737_10 e
example : tests check_1ccf96265737_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第六条（节选）　市、县（市、区）人民政府应当将长城及古堡保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_daef48505913_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "长城及古堡保护经费"⟩
theorem rule_daef48505913_6 (e : Evidence) :
    review check_daef48505913_6 e = .missing ↔ gap check_daef48505913_6 e :=
  gap_iff check_daef48505913_6 e
example : tests check_daef48505913_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十一条（节选）　县（市、区）人民政府文物主管部门应当建立长城及古堡记录档案，
建立或设立事项
-/
def check_daef48505913_11 : Rule := ⟨.establish, "县（市、区）人民政府文物主管部门", "长城及古堡记录档案"⟩
theorem rule_daef48505913_11 (e : Evidence) :
    review check_daef48505913_11 e = .missing ↔ gap check_daef48505913_11 e :=
  gap_iff check_daef48505913_11 e
example : tests check_daef48505913_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十三条（节选）　市、县（市、区）人民政府文物主管部门应当制定长城及古堡保护责任制度，
制定文件
-/
def check_daef48505913_23 : Rule := ⟨.formulate, "市、县（市、区）人民政府文物主管部门", "长城及古堡保护责任制度"⟩
theorem rule_daef48505913_23 (e : Evidence) :
    review check_daef48505913_23 e = .missing ↔ gap check_daef48505913_23 e :=
  gap_iff check_daef48505913_23 e
example : tests check_daef48505913_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
