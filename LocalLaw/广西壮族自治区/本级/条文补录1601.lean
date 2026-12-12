import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十四条（节选）　村民委员会、村民小组应当建立日常卫生保洁制度，
建立或设立事项
-/
def check_72bb4eca39cd_14 : Rule := ⟨.establish, "村民委员会、村民小组", "日常卫生保洁制度"⟩
theorem rule_72bb4eca39cd_14 (e : Evidence) :
    review check_72bb4eca39cd_14 e = .missing ↔ gap check_72bb4eca39cd_14 e :=
  gap_iff check_72bb4eca39cd_14 e
example : tests check_72bb4eca39cd_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第四条（节选）　自治区和平陆运河沿线设区的市、县级人民政府应当制定政策措施，
制定文件
-/
def check_f953ef1d4022_4 : Rule := ⟨.formulate, "自治区和平陆运河沿线设区的市、县级人民政府", "政策措施"⟩
theorem rule_f953ef1d4022_4 (e : Evidence) :
    review check_f953ef1d4022_4 e = .missing ↔ gap check_f953ef1d4022_4 e :=
  gap_iff check_f953ef1d4022_4 e
example : tests check_f953ef1d4022_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第七条（节选）　向水体排放污染物的企业事业单位和其他生产经营者应当建立健全水环境保护管理制度，
建立与健全事项
-/
def check_3d2ad24e5d8b_7 : Rule := ⟨.both, "向水体排放污染物的企业事业单位和其他生产经营者", "水环境保护管理制度"⟩
theorem rule_3d2ad24e5d8b_7 (e : Evidence) :
    review check_3d2ad24e5d8b_7 e = .missing ↔ gap check_3d2ad24e5d8b_7 e :=
  gap_iff check_3d2ad24e5d8b_7 e
example : tests check_3d2ad24e5d8b_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十五条（节选）　江河、湖泊、水库流域上下游和两岸、周边县级以上人民政府应当建立联合协调和定期会商机制，
建立或设立事项
-/
def check_3d2ad24e5d8b_65 : Rule := ⟨.establish, "江河、湖泊、水库流域上下游和两岸、周边县级以上人民政府", "联合协调和定期会商机制"⟩
theorem rule_3d2ad24e5d8b_65 (e : Evidence) :
    review check_3d2ad24e5d8b_65 e = .missing ↔ gap check_3d2ad24e5d8b_65 e :=
  gap_iff check_3d2ad24e5d8b_65 e
example : tests check_3d2ad24e5d8b_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第九条（节选）　自治区、设区的市人民政府生态文明建设综合协调部门应当编制生态文明建设规划。
编制文件
-/
def check_d8d4949f1a9a_9 : Rule := ⟨.compile, "自治区、设区的市人民政府生态文明建设综合协调部门", "生态文明建设规划"⟩
theorem rule_d8d4949f1a9a_9 (e : Evidence) :
    review check_d8d4949f1a9a_9 e = .missing ↔ gap check_d8d4949f1a9a_9 e :=
  gap_iff check_d8d4949f1a9a_9 e
example : tests check_d8d4949f1a9a_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十八条（节选）　食品生产经营者应当建立食品安全追溯体系，
建立或设立事项
-/
def check_17b6ffb4d880_58 : Rule := ⟨.establish, "食品生产经营者", "食品安全追溯体系"⟩
theorem rule_17b6ffb4d880_58 (e : Evidence) :
    review check_17b6ffb4d880_58 e = .missing ↔ gap check_17b6ffb4d880_58 e :=
  gap_iff check_17b6ffb4d880_58 e
example : tests check_17b6ffb4d880_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
