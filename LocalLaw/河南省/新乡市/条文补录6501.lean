import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第九条（节选）　实行空气质量生态补偿制度，补偿资金应当专项用于大气污染防治，具体办法由市人民政府制定，
明示承办与办理环节
-/
def check_91996095d3f3_9 : Rule :=
  ⟨"实行空气质量生态补偿制度，补偿资金应当专项用于大气污染防治，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_91996095d3f3_9 (e : Evidence) :
    review check_91996095d3f3_9 e = .matched ↔ confirmed check_91996095d3f3_9 e :=
  matched_iff check_91996095d3f3_9 e
example : tests check_91996095d3f3_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第二十四条（节选）　情节严重、性质恶劣的，可以由相关行政执法部门通报行为人所在单位或者社区。
可选承办与办理环节
-/
def check_7455332e5ef5_24 : Rule :=
  ⟨"情节严重、性质恶劣的，可以", true, .department, "相关行政执法部门", .publication, "通报行为人所在单位或者社区"⟩
theorem rule_7455332e5ef5_24 (e : Evidence) :
    review check_7455332e5ef5_24 e = .matched ↔ confirmed check_7455332e5ef5_24 e :=
  matched_iff check_7455332e5ef5_24 e
example : tests check_7455332e5ef5_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第三十七条（节选）　违反本条例第十七条第二款规定的，由水行政主管部门责令停止违法行为、恢复原状；
明示承办与办理环节
-/
def check_1804721f0bae_37 : Rule :=
  ⟨"违反本条例第十七条第二款规定的，", false, .department, "水行政主管部门", .order, "责令停止违法行为、恢复原状"⟩
theorem rule_1804721f0bae_37 (e : Evidence) :
    review check_1804721f0bae_37 e = .matched ↔ confirmed check_1804721f0bae_37 e :=
  matched_iff check_1804721f0bae_37 e
example : tests check_1804721f0bae_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
