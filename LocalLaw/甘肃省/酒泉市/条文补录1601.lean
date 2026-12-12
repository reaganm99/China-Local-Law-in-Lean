import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第五条（节选）　市、县（市、区）人民政府应当将建筑垃圾消纳场建设和综合利用纳入国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_331d1c6e4aec_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、县（市、区）人民政府", "建筑垃圾消纳场建设和综合利用"⟩
theorem rule_331d1c6e4aec_5 (e : Evidence) :
    review check_331d1c6e4aec_5 e = .missing ↔ gap check_331d1c6e4aec_5 e :=
  gap_iff check_331d1c6e4aec_5 e
example : tests check_331d1c6e4aec_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第三十条（节选）　市、县（市、区）人民政府应当将建筑垃圾综合利用项目列入科技发展规划和产业发展规划，
纳入或列入事项
-/
def check_331d1c6e4aec_30 : Rule := ⟨.includeIn "科技发展规划和产业发展规划", "市、县（市、区）人民政府", "建筑垃圾综合利用项目"⟩
theorem rule_331d1c6e4aec_30 (e : Evidence) :
    review check_331d1c6e4aec_30 e = .missing ↔ gap check_331d1c6e4aec_30 e :=
  gap_iff check_331d1c6e4aec_30 e
example : tests check_331d1c6e4aec_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立、健全城市绿化信息共享和工作协调长效机制，
建立与健全事项
-/
def check_bd3a2edd12a5_6 : Rule := ⟨.both, "市、县（市、区）人民政府", "城市绿化信息共享和工作协调长效机制"⟩
theorem rule_bd3a2edd12a5_6 (e : Evidence) :
    review check_bd3a2edd12a5_6 e = .missing ↔ gap check_bd3a2edd12a5_6 e :=
  gap_iff check_bd3a2edd12a5_6 e
example : tests check_bd3a2edd12a5_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设指导机构应当建立文明行为记录制度，
建立或设立事项
-/
def check_59343dd7948c_29 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导机构", "文明行为记录制度"⟩
theorem rule_59343dd7948c_29 (e : Evidence) :
    review check_59343dd7948c_29 e = .missing ↔ gap check_59343dd7948c_29 e :=
  gap_iff check_59343dd7948c_29 e
example : tests check_59343dd7948c_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第九条（节选）　酒泉市人民政府、瓜州县人民政府应当将锁阳城遗址保护经费纳入本级财政年度预算。
纳入或列入事项
-/
def check_a9636c9b0856_9 : Rule := ⟨.includeIn "本级财政年度预算", "酒泉市人民政府、瓜州县人民政府", "锁阳城遗址保护经费"⟩
theorem rule_a9636c9b0856_9 (e : Evidence) :
    review check_a9636c9b0856_9 e = .missing ↔ gap check_a9636c9b0856_9 e :=
  gap_iff check_a9636c9b0856_9 e
example : tests check_a9636c9b0856_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第二十三条（节选）　县（市、区）人民政府应当建立饮用水水源地保护补偿机制，
建立或设立事项
-/
def check_0d34ae0a35ec_23 : Rule := ⟨.establish, "县（市、区）人民政府", "饮用水水源地保护补偿机制"⟩
theorem rule_0d34ae0a35ec_23 (e : Evidence) :
    review check_0d34ae0a35ec_23 e = .missing ↔ gap check_0d34ae0a35ec_23 e :=
  gap_iff check_0d34ae0a35ec_23 e
example : tests check_0d34ae0a35ec_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
