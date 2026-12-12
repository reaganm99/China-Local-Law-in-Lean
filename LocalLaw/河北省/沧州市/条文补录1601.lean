import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第十二条（节选）　市、黄骅市人民政府应当建立南大港湿地生态补水协调机制，
建立或设立事项
-/
def check_cfa38e4c2242_12 : Rule := ⟨.establish, "市、黄骅市人民政府", "南大港湿地生态补水协调机制"⟩
theorem rule_cfa38e4c2242_12 (e : Evidence) :
    review check_cfa38e4c2242_12 e = .missing ↔ gap check_cfa38e4c2242_12 e :=
  gap_iff check_cfa38e4c2242_12 e
example : tests check_cfa38e4c2242_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第四条（节选）　市、县级人民政府应当将建筑垃圾管理和资源化利用纳入国民经济和社会发展总体规划以及国土空间规划，
纳入或列入事项
-/
def check_449bf207f876_4 : Rule := ⟨.includeIn "国民经济和社会发展总体规划以及国土空间规划", "市、县级人民政府", "建筑垃圾管理和资源化利用"⟩
theorem rule_449bf207f876_4 (e : Evidence) :
    review check_449bf207f876_4 e = .missing ↔ gap check_449bf207f876_4 e :=
  gap_iff check_449bf207f876_4 e
example : tests check_449bf207f876_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第四条（节选）　市、县级人民政府应当将快递业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0f20c2466ad0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "快递业发展"⟩
theorem rule_0f20c2466ad0_4 (e : Evidence) :
    review check_0f20c2466ad0_4 e = .missing ↔ gap check_0f20c2466ad0_4 e :=
  gap_iff check_0f20c2466ad0_4 e
example : tests check_0f20c2466ad0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第六条（节选）　市、县级人民政府应当将文明行为促进工作作为精神文明建设重要内容纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_70fe7d2fcdf7_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "文明行为促进工作作为精神文明建设重要内容"⟩
theorem rule_70fe7d2fcdf7_6 (e : Evidence) :
    review check_70fe7d2fcdf7_6 e = .missing ↔ gap check_70fe7d2fcdf7_6 e :=
  gap_iff check_70fe7d2fcdf7_6 e
example : tests check_70fe7d2fcdf7_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573
原文节选
第十条（节选）　市、县级人民政府应当制定健康教育与健康促进规划，
制定文件
-/
def check_bb1eab8ac1fa_10 : Rule := ⟨.formulate, "市、县级人民政府", "健康教育与健康促进规划"⟩
theorem rule_bb1eab8ac1fa_10 (e : Evidence) :
    review check_bb1eab8ac1fa_10 e = .missing ↔ gap check_bb1eab8ac1fa_10 e :=
  gap_iff check_bb1eab8ac1fa_10 e
example : tests check_bb1eab8ac1fa_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第三十三条（节选）　设区的市、县级人民政府应当将电梯应急救援纳入本地区应急救援体系，
纳入或列入事项
-/
def check_729e86370a9c_33 : Rule := ⟨.includeIn "本地区应急救援体系", "设区的市、县级人民政府", "电梯应急救援"⟩
theorem rule_729e86370a9c_33 (e : Evidence) :
    review check_729e86370a9c_33 e = .missing ↔ gap check_729e86370a9c_33 e :=
  gap_iff check_729e86370a9c_33 e
example : tests check_729e86370a9c_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第二十四条（节选）　市、县级人民政府应当建立餐厨垃圾管理联动工作机制，
建立或设立事项
-/
def check_5d81d5b50af1_24 : Rule := ⟨.establish, "市、县级人民政府", "餐厨垃圾管理联动工作机制"⟩
theorem rule_5d81d5b50af1_24 (e : Evidence) :
    review check_5d81d5b50af1_24 e = .missing ↔ gap check_5d81d5b50af1_24 e :=
  gap_iff check_5d81d5b50af1_24 e
example : tests check_5d81d5b50af1_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
