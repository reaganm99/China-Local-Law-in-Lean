import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《锦州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb
原文节选
第三条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a29ee4c416a5_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_a29ee4c416a5_3 (e : Evidence) :
    review check_a29ee4c416a5_3 e = .missing ↔ gap check_a29ee4c416a5_3 e :=
  gap_iff check_a29ee4c416a5_3 e
example : tests check_a29ee4c416a5_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立激励制度，
建立或设立事项
-/
def check_83f7e081f7a3_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "激励制度"⟩
theorem rule_83f7e081f7a3_13 (e : Evidence) :
    review check_83f7e081f7a3_13 e = .missing ↔ gap check_83f7e081f7a3_13 e :=
  gap_iff check_83f7e081f7a3_13 e
example : tests check_83f7e081f7a3_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立公共信用信息平台，
建立或设立事项
-/
def check_83f7e081f7a3_17 : Rule := ⟨.establish, "市、县（市、区）人民政府", "公共信用信息平台"⟩
theorem rule_83f7e081f7a3_17 (e : Evidence) :
    review check_83f7e081f7a3_17 e = .missing ↔ gap check_83f7e081f7a3_17 e :=
  gap_iff check_83f7e081f7a3_17 e
example : tests check_83f7e081f7a3_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第六条（节选）　市、县（市、区）人民政府应当将森林防火基础设施建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_05dff3cf953a_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "森林防火基础设施建设"⟩
theorem rule_05dff3cf953a_6 (e : Evidence) :
    review check_05dff3cf953a_6 e = .missing ↔ gap check_05dff3cf953a_6 e :=
  gap_iff check_05dff3cf953a_6 e
example : tests check_05dff3cf953a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第十五条（节选）　市、沿海县级人民政府应当建立健全海岸带保护与利用管理巡查制度，
建立与健全事项
-/
def check_305e53522c2a_15 : Rule := ⟨.both, "市、沿海县级人民政府", "海岸带保护与利用管理巡查制度"⟩
theorem rule_305e53522c2a_15 (e : Evidence) :
    review check_305e53522c2a_15 e = .missing ↔ gap check_305e53522c2a_15 e :=
  gap_iff check_305e53522c2a_15 e
example : tests check_305e53522c2a_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第四条（节选）　市、县（市、区）人民政府（含开发区管委会、高新区管委会，下同）是本行政区域红色资源保护与传承工作的责任主体，应当将红色资源保护与传承纳入本级国民经济和社会发展规划以及政府目标责任考核。
纳入或列入事项
-/
def check_5de7790272c4_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划以及政府目标责任考核", "市、县（市、区）人民政府（含开发区管委会、高新区管委会，下同）是本行政区域红色资源保护与传承工作的责任主体，", "红色资源保护与传承"⟩
theorem rule_5de7790272c4_4 (e : Evidence) :
    review check_5de7790272c4_4 e = .missing ↔ gap check_5de7790272c4_4 e :=
  gap_iff check_5de7790272c4_4 e
example : tests check_5de7790272c4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十二条（节选）　辽沈战役纪念馆等红色主题场馆应当建立多元传播平台，
建立或设立事项
-/
def check_5de7790272c4_22 : Rule := ⟨.establish, "辽沈战役纪念馆等红色主题场馆", "多元传播平台"⟩
theorem rule_5de7790272c4_22 (e : Evidence) :
    review check_5de7790272c4_22 e = .missing ↔ gap check_5de7790272c4_22 e :=
  gap_iff check_5de7790272c4_22 e
example : tests check_5de7790272c4_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
