import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第十八条（节选）　卫辉古城、陈桥镇、小店河村等历史文化名城、名镇和传统村落所在地县级人民政府，应当编制保护规划，
编制文件
-/
def check_0b76e1a64b9a_18 : Rule := ⟨.compile, "卫辉古城、陈桥镇、小店河村等历史文化名城、名镇和传统村落所在地县级人民政府，", "保护规划"⟩
theorem rule_0b76e1a64b9a_18 (e : Evidence) :
    review check_0b76e1a64b9a_18 e = .missing ↔ gap check_0b76e1a64b9a_18 e :=
  gap_iff check_0b76e1a64b9a_18 e
example : tests check_0b76e1a64b9a_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第五条（节选）　市、县（市、区）人民政府应当将中小学校、幼儿园的规划和建设纳入国民经济和社会发展规划、城乡规划和土地利用总体规划。
纳入或列入事项
-/
def check_bc5d833a08e2_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、城乡规划和土地利用总体规划", "市、县（市、区）人民政府", "中小学校、幼儿园的规划和建设"⟩
theorem rule_bc5d833a08e2_5 (e : Evidence) :
    review check_bc5d833a08e2_5 e = .missing ↔ gap check_bc5d833a08e2_5 e :=
  gap_iff check_bc5d833a08e2_5 e
example : tests check_bc5d833a08e2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第四条（节选）　市、北部矿山所在地县级人民政府应当将北部矿山生态保护与修复工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_01f1c77c94f8_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、北部矿山所在地县级人民政府", "北部矿山生态保护与修复工作"⟩
theorem rule_01f1c77c94f8_4 (e : Evidence) :
    review check_01f1c77c94f8_4 e = .missing ↔ gap check_01f1c77c94f8_4 e :=
  gap_iff check_01f1c77c94f8_4 e
example : tests check_01f1c77c94f8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十三条（节选）　市、北部矿山所在地县级人民政府应当将矿山生态保护与修复工作纳入对其有关部门和下一级人民政府年度目标责任考核的内容。
纳入或列入事项
-/
def check_01f1c77c94f8_23 : Rule := ⟨.includeIn "对其有关部门和下一级人民政府年度目标责任考核的内容", "市、北部矿山所在地县级人民政府", "矿山生态保护与修复工作"⟩
theorem rule_01f1c77c94f8_23 (e : Evidence) :
    review check_01f1c77c94f8_23 e = .missing ↔ gap check_01f1c77c94f8_23 e :=
  gap_iff check_01f1c77c94f8_23 e
example : tests check_01f1c77c94f8_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十六条（节选）　已设立的工业园区未实现污水集中处理的，应当制定改造规划，
制定文件
-/
def check_83843349cb10_26 : Rule := ⟨.formulate, "已设立的工业园区未实现污水集中处理的，", "改造规划"⟩
theorem rule_83843349cb10_26 (e : Evidence) :
    review check_83843349cb10_26 e = .missing ↔ gap check_83843349cb10_26 e :=
  gap_iff check_83843349cb10_26 e
example : tests check_83843349cb10_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第四十六条（节选）　跨汛期施工的涉河工程项目，应当制定安全度汛方案，
制定文件
-/
def check_83843349cb10_46 : Rule := ⟨.formulate, "跨汛期施工的涉河工程项目，", "安全度汛方案"⟩
theorem rule_83843349cb10_46 (e : Evidence) :
    review check_83843349cb10_46 e = .missing ↔ gap check_83843349cb10_46 e :=
  gap_iff check_83843349cb10_46 e
example : tests check_83843349cb10_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十七条（节选）　城市绿化行政主管部门应当制定城市绿化养护技术规范，
制定文件
-/
def check_bb090d543ca6_37 : Rule := ⟨.formulate, "城市绿化行政主管部门", "城市绿化养护技术规范"⟩
theorem rule_bb090d543ca6_37 (e : Evidence) :
    review check_bb090d543ca6_37 e = .missing ↔ gap check_bb090d543ca6_37 e :=
  gap_iff check_bb090d543ca6_37 e
example : tests check_bb090d543ca6_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十一条（节选）　市、县（市）人民政府有关部门应当将公共消防设施、电动自行车、电动三轮车集中停放场所和充电设施纳入城镇老旧小区改造、城市更新专项规划和年度实施计划，
纳入或列入事项
-/
def check_589576e42ca4_21 : Rule := ⟨.includeIn "城镇老旧小区改造、城市更新专项规划和年度实施计划", "市、县（市）人民政府有关部门", "公共消防设施、电动自行车、电动三轮车集中停放场所和充电设施"⟩
theorem rule_589576e42ca4_21 (e : Evidence) :
    review check_589576e42ca4_21 e = .missing ↔ gap check_589576e42ca4_21 e :=
  gap_iff check_589576e42ca4_21 e
example : tests check_589576e42ca4_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立联动机制，
建立或设立事项
-/
def check_589576e42ca4_28 : Rule := ⟨.establish, "市、县（市、区）人民政府", "联动机制"⟩
theorem rule_589576e42ca4_28 (e : Evidence) :
    review check_589576e42ca4_28 e = .missing ↔ gap check_589576e42ca4_28 e :=
  gap_iff check_589576e42ca4_28 e
example : tests check_589576e42ca4_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第五条（节选）　市、县（市）、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_7455332e5ef5_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市）、区人民政府", "文明行为促进工作"⟩
theorem rule_7455332e5ef5_5 (e : Evidence) :
    review check_7455332e5ef5_5 e = .missing ↔ gap check_7455332e5ef5_5 e :=
  gap_iff check_7455332e5ef5_5 e
example : tests check_7455332e5ef5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十四条（节选）　暂时难以外迁的，应当制定防汛应急预案，
制定文件
-/
def check_1804721f0bae_24 : Rule := ⟨.formulate, "暂时难以外迁的，", "防汛应急预案"⟩
theorem rule_1804721f0bae_24 (e : Evidence) :
    review check_1804721f0bae_24 e = .missing ↔ gap check_1804721f0bae_24 e :=
  gap_iff check_1804721f0bae_24 e
example : tests check_1804721f0bae_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十四条（节选）　市、县（市）、区人民政府应当建立河道日常保洁、养护管理和常态化巡查制度，
建立或设立事项
-/
def check_1804721f0bae_34 : Rule := ⟨.establish, "市、县（市）、区人民政府", "河道日常保洁、养护管理和常态化巡查制度"⟩
theorem rule_1804721f0bae_34 (e : Evidence) :
    review check_1804721f0bae_34 e = .missing ↔ gap check_1804721f0bae_34 e :=
  gap_iff check_1804721f0bae_34 e
example : tests check_1804721f0bae_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第四条（节选）　市、县（市）人民政府应当将集中供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_31d9dd2d0ee7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "集中供热事业"⟩
theorem rule_31d9dd2d0ee7_4 (e : Evidence) :
    review check_31d9dd2d0ee7_4 e = .missing ↔ gap check_31d9dd2d0ee7_4 e :=
  gap_iff check_31d9dd2d0ee7_4 e
example : tests check_31d9dd2d0ee7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
