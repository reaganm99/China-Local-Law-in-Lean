import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文节选
第四条（节选）　市、区人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_5e5821c84c33_4 : Rule := ⟨"市、区人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_5e5821c84c33_4 (e : Evidence) :
    review check_5e5821c84c33_4 e = .missing ↔ gap check_5e5821c84c33_4 e :=
  gap_iff check_5e5821c84c33_4 e
example : tests check_5e5821c84c33_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十五条（节选）　市、区人民政府应当加强非常规水源的开发利用，
加强工作
-/
def check_8e3948ef8961_25 : Rule := ⟨"市、区人民政府", .strengthen, "非常规水源的开发利用"⟩
theorem rule_8e3948ef8961_25 (e : Evidence) :
    review check_8e3948ef8961_25 e = .missing ↔ gap check_8e3948ef8961_25 e :=
  gap_iff check_8e3948ef8961_25 e
example : tests check_8e3948ef8961_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第五条（节选）　市、区人民政府应当加强黄河河道保护和管理工作的组织领导，
加强工作
-/
def check_913cf19ad073_5 : Rule := ⟨"市、区人民政府", .strengthen, "黄河河道保护和管理工作的组织领导"⟩
theorem rule_913cf19ad073_5 (e : Evidence) :
    review check_913cf19ad073_5 e = .missing ↔ gap check_913cf19ad073_5 e :=
  gap_iff check_913cf19ad073_5 e
example : tests check_913cf19ad073_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第二十一条（节选）　区人民政府自然资源、水行政主管部门应当加强黄河河道管理范围内历史煤炭开采、采砂形成坑道的监督管理，
加强工作
-/
def check_913cf19ad073_21 : Rule := ⟨"区人民政府自然资源、水行政主管部门", .strengthen, "黄河河道管理范围内历史煤炭开采、采砂形成坑道的监督管理"⟩
theorem rule_913cf19ad073_21 (e : Evidence) :
    review check_913cf19ad073_21 e = .missing ↔ gap check_913cf19ad073_21 e :=
  gap_iff check_913cf19ad073_21 e
example : tests check_913cf19ad073_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
