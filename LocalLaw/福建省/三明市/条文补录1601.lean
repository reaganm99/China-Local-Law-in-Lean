import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二十条（节选）　市、三元区人民政府应当建立山体保护监测预警体系，
建立或设立事项
-/
def check_ff7e433215ed_20 : Rule := ⟨.establish, "市、三元区人民政府", "山体保护监测预警体系"⟩
theorem rule_ff7e433215ed_20 (e : Evidence) :
    review check_ff7e433215ed_20 e = .missing ↔ gap check_ff7e433215ed_20 e :=
  gap_iff check_ff7e433215ed_20 e
example : tests check_ff7e433215ed_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第二十六条（节选）　犬只收容留检场所应当建立犬只领养制度。
建立或设立事项
-/
def check_09e3fa417a65_26 : Rule := ⟨.establish, "犬只收容留检场所", "犬只领养制度"⟩
theorem rule_09e3fa417a65_26 (e : Evidence) :
    review check_09e3fa417a65_26 e = .missing ↔ gap check_09e3fa417a65_26 e :=
  gap_iff check_09e3fa417a65_26 e
example : tests check_09e3fa417a65_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市园林绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_44748d93c05a_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市园林绿化建设"⟩
theorem rule_44748d93c05a_4 (e : Evidence) :
    review check_44748d93c05a_4 e = .missing ↔ gap check_44748d93c05a_4 e :=
  gap_iff check_44748d93c05a_4 e
example : tests check_44748d93c05a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f
原文节选
第二十八条（节选）　城市园林绿化主管部门应当建立健全有关城市园林绿化建设和养护的管理制度，
建立与健全事项
-/
def check_44748d93c05a_28 : Rule := ⟨.both, "城市园林绿化主管部门", "有关城市园林绿化建设和养护的管理制度"⟩
theorem rule_44748d93c05a_28 (e : Evidence) :
    review check_44748d93c05a_28 e = .missing ↔ gap check_44748d93c05a_28 e :=
  gap_iff check_44748d93c05a_28 e
example : tests check_44748d93c05a_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立和完善城市市容和环境卫生网络管理信息平台，
建立与健全事项
-/
def check_54cd20e80166_8 : Rule := ⟨.both, "市、县（市、区）人民政府", "城市市容和环境卫生网络管理信息平台"⟩
theorem rule_54cd20e80166_8 (e : Evidence) :
    review check_54cd20e80166_8 e = .missing ↔ gap check_54cd20e80166_8 e :=
  gap_iff check_54cd20e80166_8 e
example : tests check_54cd20e80166_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立扬尘污染防治投诉举报和协调处理工作机制，
建立或设立事项
-/
def check_51ba0741494a_25 : Rule := ⟨.establish, "市、县（市、区）人民政府", "扬尘污染防治投诉举报和协调处理工作机制"⟩
theorem rule_51ba0741494a_25 (e : Evidence) :
    review check_51ba0741494a_25 e = .missing ↔ gap check_51ba0741494a_25 e :=
  gap_iff check_51ba0741494a_25 e
example : tests check_51ba0741494a_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第六条（节选）　县人民政府应当建立名城保护补偿制度，
建立或设立事项
-/
def check_f75aaeb10db0_6 : Rule := ⟨.establish, "县人民政府", "名城保护补偿制度"⟩
theorem rule_f75aaeb10db0_6 (e : Evidence) :
    review check_f75aaeb10db0_6 e = .missing ↔ gap check_f75aaeb10db0_6 e :=
  gap_iff check_f75aaeb10db0_6 e
example : tests check_f75aaeb10db0_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第四条（节选）　市、县（市、区）人民政府是海绵城市规划建设管理的责任主体，应当将海绵城市建设目标纳入国民经济和社会发展规划、国土空间总体规划，
纳入或列入事项
-/
def check_53a1c2d03c6e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间总体规划", "市、县（市、区）人民政府是海绵城市规划建设管理的责任主体，", "海绵城市建设目标"⟩
theorem rule_53a1c2d03c6e_4 (e : Evidence) :
    review check_53a1c2d03c6e_4 e = .missing ↔ gap check_53a1c2d03c6e_4 e :=
  gap_iff check_53a1c2d03c6e_4 e
example : tests check_53a1c2d03c6e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
