import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十一条（节选）　确需改变山水地貌原状，应当编制规划设计方案，
编制文件
-/
def check_216f9cbd1eb5_11 : Rule := ⟨.compile, "确需改变山水地貌原状，", "规划设计方案"⟩
theorem rule_216f9cbd1eb5_11 (e : Evidence) :
    review check_216f9cbd1eb5_11 e = .missing ↔ gap check_216f9cbd1eb5_11 e :=
  gap_iff check_216f9cbd1eb5_11 e
example : tests check_216f9cbd1eb5_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第六条（节选）　市、县（区）人民政府应当将工业企业大气污染防治纳入国民经济和社会发展计划；
纳入或列入事项
-/
def check_cf4631e12b72_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "工业企业大气污染防治"⟩
theorem rule_cf4631e12b72_6 (e : Evidence) :
    review check_cf4631e12b72_6 e = .missing ↔ gap check_cf4631e12b72_6 e :=
  gap_iff check_cf4631e12b72_6 e
example : tests check_cf4631e12b72_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十九条（节选）　产生挥发性有机物的工业企业应当建立泄漏检测与修复体系，
建立或设立事项
-/
def check_cf4631e12b72_19 : Rule := ⟨.establish, "产生挥发性有机物的工业企业", "泄漏检测与修复体系"⟩
theorem rule_cf4631e12b72_19 (e : Evidence) :
    review check_cf4631e12b72_19 e = .missing ↔ gap check_cf4631e12b72_19 e :=
  gap_iff check_cf4631e12b72_19 e
example : tests check_cf4631e12b72_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第二十二条（节选）　实行排污许可重点管理的工业企业应当编制重污染天气应急响应操作方案，
编制文件
-/
def check_cf4631e12b72_22 : Rule := ⟨.compile, "实行排污许可重点管理的工业企业", "重污染天气应急响应操作方案"⟩
theorem rule_cf4631e12b72_22 (e : Evidence) :
    review check_cf4631e12b72_22 e = .missing ↔ gap check_cf4631e12b72_22 e :=
  gap_iff check_cf4631e12b72_22 e
example : tests check_cf4631e12b72_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第十条（节选）　市、县（区）人民政府应当将工业固体废物污染环境防治工作纳入国民经济和社会发展规划、国土空间规划和生态环境保护规划。
纳入或列入事项
-/
def check_5a84f254ab96_10 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划和生态环境保护规划", "市、县（区）人民政府", "工业固体废物污染环境防治工作"⟩
theorem rule_5a84f254ab96_10 (e : Evidence) :
    review check_5a84f254ab96_10 e = .missing ↔ gap check_5a84f254ab96_10 e :=
  gap_iff check_5a84f254ab96_10 e
example : tests check_5a84f254ab96_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第十九条（节选）　工业遗产保护责任人应当建立工业遗产档案。
建立或设立事项
-/
def check_5d52a1278cf9_19 : Rule := ⟨.establish, "工业遗产保护责任人", "工业遗产档案"⟩
theorem rule_5d52a1278cf9_19 (e : Evidence) :
    review check_5d52a1278cf9_19 e = .missing ↔ gap check_5d52a1278cf9_19 e :=
  gap_iff check_5d52a1278cf9_19 e
example : tests check_5d52a1278cf9_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第五条（节选）　市、县（区）人民政府应当把市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_049b5ff1637b_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "市容和环境卫生事业"⟩
theorem rule_049b5ff1637b_5 (e : Evidence) :
    review check_049b5ff1637b_5 e = .missing ↔ gap check_049b5ff1637b_5 e :=
  gap_iff check_049b5ff1637b_5 e
example : tests check_049b5ff1637b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第十一条（节选）　市、县（区）人民政府应当将城市市容和环境卫生管理纳入城市网格化管理体系，
纳入或列入事项
-/
def check_049b5ff1637b_11 : Rule := ⟨.includeIn "城市网格化管理体系", "市、县（区）人民政府", "城市市容和环境卫生管理"⟩
theorem rule_049b5ff1637b_11 (e : Evidence) :
    review check_049b5ff1637b_11 e = .missing ↔ gap check_049b5ff1637b_11 e :=
  gap_iff check_049b5ff1637b_11 e
example : tests check_049b5ff1637b_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文节选
第三条（节选）　市、县（区）人民政府应当建立湿地保护目标责任制，
建立或设立事项
-/
def check_01a1ca8ec1fb_3 : Rule := ⟨.establish, "市、县（区）人民政府", "湿地保护目标责任制"⟩
theorem rule_01a1ca8ec1fb_3 (e : Evidence) :
    review check_01a1ca8ec1fb_3 e = .missing ↔ gap check_01a1ca8ec1fb_3 e :=
  gap_iff check_01a1ca8ec1fb_3 e
example : tests check_01a1ca8ec1fb_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
