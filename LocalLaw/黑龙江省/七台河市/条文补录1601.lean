import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十六条（节选）　市人民政府应当建立健全废弃农膜以及农药等包装物回收、利用和无害化处理监管制度。
建立与健全事项
-/
def check_4f04aee2ba23_26 : Rule := ⟨.both, "市人民政府", "废弃农膜以及农药等包装物回收、利用和无害化处理监管制度"⟩
theorem rule_4f04aee2ba23_26 (e : Evidence) :
    review check_4f04aee2ba23_26 e = .missing ↔ gap check_4f04aee2ba23_26 e :=
  gap_iff check_4f04aee2ba23_26 e
example : tests check_4f04aee2ba23_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第五条（节选）　市、县（区）人民政府应当编制本行政区域冰雪产业发展规划，
编制文件
-/
def check_eddd041e01e6_5 : Rule := ⟨.compile, "市、县（区）人民政府", "本行政区域冰雪产业发展规划"⟩
theorem rule_eddd041e01e6_5 (e : Evidence) :
    review check_eddd041e01e6_5 e = .missing ↔ gap check_eddd041e01e6_5 e :=
  gap_iff check_eddd041e01e6_5 e
example : tests check_eddd041e01e6_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第四条（节选）　市、县（区）人民政府应当把城市绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_3394170469fc_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "城市绿化建设"⟩
theorem rule_3394170469fc_4 (e : Evidence) :
    review check_3394170469fc_4 e = .missing ↔ gap check_3394170469fc_4 e :=
  gap_iff check_3394170469fc_4 e
example : tests check_3394170469fc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立完善建筑垃圾处置和资源化利用体系，
建立与健全事项
-/
def check_0404b09ee550_22 : Rule := ⟨.both, "市、县（区）人民政府", "建筑垃圾处置和资源化利用体系"⟩
theorem rule_0404b09ee550_22 (e : Evidence) :
    review check_0404b09ee550_22 e = .missing ↔ gap check_0404b09ee550_22 e :=
  gap_iff check_0404b09ee550_22 e
example : tests check_0404b09ee550_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_eeaafe91fb3f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_eeaafe91fb3f_4 (e : Evidence) :
    review check_eeaafe91fb3f_4 e = .missing ↔ gap check_eeaafe91fb3f_4 e :=
  gap_iff check_eeaafe91fb3f_4 e
example : tests check_eeaafe91fb3f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十九条（节选）　县（区）人民政府应当建立符合农村实际和农民习惯、简便易行的垃圾分类处理模式，
建立或设立事项
-/
def check_e0e6eb9a73f8_19 : Rule := ⟨.establish, "县（区）人民政府", "符合农村实际和农民习惯、简便易行的垃圾分类处理模式"⟩
theorem rule_e0e6eb9a73f8_19 (e : Evidence) :
    review check_e0e6eb9a73f8_19 e = .missing ↔ gap check_e0e6eb9a73f8_19 e :=
  gap_iff check_e0e6eb9a73f8_19 e
example : tests check_e0e6eb9a73f8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十二条（节选）　市、县（区）人民政府应当制定鼓励和支持政策，
制定文件
-/
def check_e0e6eb9a73f8_22 : Rule := ⟨.formulate, "市、县（区）人民政府", "鼓励和支持政策"⟩
theorem rule_e0e6eb9a73f8_22 (e : Evidence) :
    review check_e0e6eb9a73f8_22 e = .missing ↔ gap check_e0e6eb9a73f8_22 e :=
  gap_iff check_e0e6eb9a73f8_22 e
example : tests check_e0e6eb9a73f8_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
