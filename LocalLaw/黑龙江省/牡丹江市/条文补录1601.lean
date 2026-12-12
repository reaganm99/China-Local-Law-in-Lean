import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十五条（节选）　市、县（市）区人民政府应当建立老旧小区管理机制，
建立或设立事项
-/
def check_e0f78c6b535f_25 : Rule := ⟨.establish, "市、县（市）区人民政府", "老旧小区管理机制"⟩
theorem rule_e0f78c6b535f_25 (e : Evidence) :
    review check_e0f78c6b535f_25 e = .missing ↔ gap check_e0f78c6b535f_25 e :=
  gap_iff check_e0f78c6b535f_25 e
example : tests check_e0f78c6b535f_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十七条（节选）　有关行政主管部门应当建立违法行为报告和投诉登记制度，
建立或设立事项
-/
def check_e0f78c6b535f_27 : Rule := ⟨.establish, "有关行政主管部门", "违法行为报告和投诉登记制度"⟩
theorem rule_e0f78c6b535f_27 (e : Evidence) :
    review check_e0f78c6b535f_27 e = .missing ↔ gap check_e0f78c6b535f_27 e :=
  gap_iff check_e0f78c6b535f_27 e
example : tests check_e0f78c6b535f_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
原文节选
第十二条（节选）　市、县（市）区人民政府应当建立废弃食用菌菌包污染防治目标责任制和考核评价制度，
建立或设立事项
-/
def check_afcd06292221_12 : Rule := ⟨.establish, "市、县（市）区人民政府", "废弃食用菌菌包污染防治目标责任制和考核评价制度"⟩
theorem rule_afcd06292221_12 (e : Evidence) :
    review check_afcd06292221_12 e = .missing ↔ gap check_afcd06292221_12 e :=
  gap_iff check_afcd06292221_12 e
example : tests check_afcd06292221_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第三十条（节选）　市、县级人民政府应当将红色文化遗存的利用纳入本行政区域旅游发展规划，
纳入或列入事项
-/
def check_a2f0d393d55a_30 : Rule := ⟨.includeIn "本行政区域旅游发展规划", "市、县级人民政府", "红色文化遗存的利用"⟩
theorem rule_a2f0d393d55a_30 (e : Evidence) :
    review check_a2f0d393d55a_30 e = .missing ↔ gap check_a2f0d393d55a_30 e :=
  gap_iff check_a2f0d393d55a_30 e
example : tests check_a2f0d393d55a_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第六条（节选）　镜泊湖风景名胜区管理机构、牡丹江海事管理机构和牡丹江市人民政府有关部门，应当建立健全镜泊湖水域船舶管理重大事项通报制度，
建立与健全事项
-/
def check_e1e2cd7aaa95_6 : Rule := ⟨.both, "镜泊湖风景名胜区管理机构、牡丹江海事管理机构和牡丹江市人民政府有关部门，", "镜泊湖水域船舶管理重大事项通报制度"⟩
theorem rule_e1e2cd7aaa95_6 (e : Evidence) :
    review check_e1e2cd7aaa95_6 e = .missing ↔ gap check_e1e2cd7aaa95_6 e :=
  gap_iff check_e1e2cd7aaa95_6 e
example : tests check_e1e2cd7aaa95_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第十一条（节选）　牡丹江市人民政府生态环境、水行政、应急管理等主管部门应当建立镜泊湖水生态环境联合监测体系，
建立或设立事项
-/
def check_7621443fc67e_11 : Rule := ⟨.establish, "牡丹江市人民政府生态环境、水行政、应急管理等主管部门", "镜泊湖水生态环境联合监测体系"⟩
theorem rule_7621443fc67e_11 (e : Evidence) :
    review check_7621443fc67e_11 e = .missing ↔ gap check_7621443fc67e_11 e :=
  gap_iff check_7621443fc67e_11 e
example : tests check_7621443fc67e_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
