import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第三十五条（节选）　城市管理、公安交管部门应当建立健全停车场管理投诉举报制度。
建立与健全事项
-/
def check_be880f346a46_35 : Rule := ⟨.both, "城市管理、公安交管部门", "停车场管理投诉举报制度"⟩
theorem rule_be880f346a46_35 (e : Evidence) :
    review check_be880f346a46_35 e = .missing ↔ gap check_be880f346a46_35 e :=
  gap_iff check_be880f346a46_35 e
example : tests check_be880f346a46_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07
原文节选
第二十二条（节选）　犬只收容场所应当建立收容犬只的登记、公告、领养、处置等相关制度，
建立或设立事项
-/
def check_b8e19ce71264_22 : Rule := ⟨.establish, "犬只收容场所", "收容犬只的登记、公告、领养、处置等相关制度"⟩
theorem rule_b8e19ce71264_22 (e : Evidence) :
    review check_b8e19ce71264_22 e = .missing ↔ gap check_b8e19ce71264_22 e :=
  gap_iff check_b8e19ce71264_22 e
example : tests check_b8e19ce71264_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十七条（节选）　水务部门应当建立湿地补水协调机制，
建立或设立事项
-/
def check_cbccb66906a4_17 : Rule := ⟨.establish, "水务部门", "湿地补水协调机制"⟩
theorem rule_cbccb66906a4_17 (e : Evidence) :
    review check_cbccb66906a4_17 e = .missing ↔ gap check_cbccb66906a4_17 e :=
  gap_iff check_cbccb66906a4_17 e
example : tests check_cbccb66906a4_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
