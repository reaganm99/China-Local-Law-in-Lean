import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十四条（节选）　县（区）人民政府应当建立执法事项公开、违法信息共享、联动巡查处置等物业管理执法协作机制，
建立或设立事项
-/
def check_fc821af5943a_24 : Rule := ⟨.establish, "县（区）人民政府", "执法事项公开、违法信息共享、联动巡查处置等物业管理执法协作机制"⟩
theorem rule_fc821af5943a_24 (e : Evidence) :
    review check_fc821af5943a_24 e = .missing ↔ gap check_fc821af5943a_24 e :=
  gap_iff check_fc821af5943a_24 e
example : tests check_fc821af5943a_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第四条（节选）　市、县（区）人民政府应当把城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cf94f0279985_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市绿化建设"⟩
theorem rule_cf94f0279985_4 (e : Evidence) :
    review check_cf94f0279985_4 e = .missing ↔ gap check_cf94f0279985_4 e :=
  gap_iff check_cf94f0279985_4 e
example : tests check_cf94f0279985_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第五条（节选）　教育行政部门、学校、幼儿园以及老年教育机构，应当将道路交通安全教育纳入法治教育内容，
纳入或列入事项
-/
def check_cec91aac5cfd_5 : Rule := ⟨.includeIn "法治教育内容", "教育行政部门、学校、幼儿园以及老年教育机构，", "道路交通安全教育"⟩
theorem rule_cec91aac5cfd_5 (e : Evidence) :
    review check_cec91aac5cfd_5 e = .missing ↔ gap check_cec91aac5cfd_5 e :=
  gap_iff check_cec91aac5cfd_5 e
example : tests check_cec91aac5cfd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第二十三条（节选）　公安机关交通管理部门应当建立健全路面巡查长效机制，
建立与健全事项
-/
def check_cec91aac5cfd_23 : Rule := ⟨.both, "公安机关交通管理部门", "路面巡查长效机制"⟩
theorem rule_cec91aac5cfd_23 (e : Evidence) :
    review check_cec91aac5cfd_23 e = .missing ↔ gap check_cec91aac5cfd_23 e :=
  gap_iff check_cec91aac5cfd_23 e
example : tests check_cec91aac5cfd_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第十七条（节选）　市、县（区）人民政府应当建立健全文明行为奖励、优待等保障制度，
建立与健全事项
-/
def check_6f4199595f01_17 : Rule := ⟨.both, "市、县（区）人民政府", "文明行为奖励、优待等保障制度"⟩
theorem rule_6f4199595f01_17 (e : Evidence) :
    review check_6f4199595f01_17 e = .missing ↔ gap check_6f4199595f01_17 e :=
  gap_iff check_6f4199595f01_17 e
example : tests check_6f4199595f01_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
原文节选
第二十条（节选）　教育行政部门和学校应当将文明行为培养纳入教育教学内容，
纳入或列入事项
-/
def check_6f4199595f01_20 : Rule := ⟨.includeIn "教育教学内容", "教育行政部门和学校", "文明行为培养"⟩
theorem rule_6f4199595f01_20 (e : Evidence) :
    review check_6f4199595f01_20 e = .missing ↔ gap check_6f4199595f01_20 e :=
  gap_iff check_6f4199595f01_20 e
example : tests check_6f4199595f01_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十七条（节选）　市、县（区）人民政府应当建立本地特色餐饮食品品牌推荐名录。
建立或设立事项
-/
def check_a488190405c7_17 : Rule := ⟨.establish, "市、县（区）人民政府", "本地特色餐饮食品品牌推荐名录"⟩
theorem rule_a488190405c7_17 (e : Evidence) :
    review check_a488190405c7_17 e = .missing ↔ gap check_a488190405c7_17 e :=
  gap_iff check_a488190405c7_17 e
example : tests check_a488190405c7_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第十八条（节选）　市、县（区）人民政府应当把乡村旅游发展纳入乡村振兴、新型城镇化建设等相关规划，
纳入或列入事项
-/
def check_a488190405c7_18 : Rule := ⟨.includeIn "乡村振兴、新型城镇化建设等相关规划", "市、县（区）人民政府", "乡村旅游发展"⟩
theorem rule_a488190405c7_18 (e : Evidence) :
    review check_a488190405c7_18 e = .missing ↔ gap check_a488190405c7_18 e :=
  gap_iff check_a488190405c7_18 e
example : tests check_a488190405c7_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第二十六条（节选）　市、县（区）人民政府应当制定扶持政策，
制定文件
-/
def check_a488190405c7_26 : Rule := ⟨.formulate, "市、县（区）人民政府", "扶持政策"⟩
theorem rule_a488190405c7_26 (e : Evidence) :
    review check_a488190405c7_26 e = .missing ↔ gap check_a488190405c7_26 e :=
  gap_iff check_a488190405c7_26 e
example : tests check_a488190405c7_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《亳州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08508259d3791
原文节选
第十六条（节选）　市、县（区）人民政府应当建立湿地保护执法协作、信息通报和数据共享机制，
建立或设立事项
-/
def check_3268dfc660fc_16 : Rule := ⟨.establish, "市、县（区）人民政府", "湿地保护执法协作、信息通报和数据共享机制"⟩
theorem rule_3268dfc660fc_16 (e : Evidence) :
    review check_3268dfc660fc_16 e = .missing ↔ gap check_3268dfc660fc_16 e :=
  gap_iff check_3268dfc660fc_16 e
example : tests check_3268dfc660fc_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
