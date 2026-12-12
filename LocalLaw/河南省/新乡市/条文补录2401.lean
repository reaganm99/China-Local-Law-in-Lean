import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第八条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_91996095d3f3_8 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_91996095d3f3_8 (e : Evidence) :
    review check_91996095d3f3_8 e = .missing ↔ gap check_91996095d3f3_8 e :=
  gap_iff check_91996095d3f3_8 e
example : tests check_91996095d3f3_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第七条（节选）　编制户外广告设置专项规划应当向社会公告，
公示公开要求
-/
def check_fc66f68e80e6_7 : Rule := ⟨"编制户外广告设置专项规划", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_fc66f68e80e6_7 (e : Evidence) :
    review check_fc66f68e80e6_7 e = .missing ↔ gap check_fc66f68e80e6_7 e :=
  gap_iff check_fc66f68e80e6_7 e
example : tests check_fc66f68e80e6_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第六条（节选）　总河长、河长名单应当向社会公布。
公示公开要求
-/
def check_1804721f0bae_6 : Rule := ⟨"总河长、河长名单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_1804721f0bae_6 (e : Evidence) :
    review check_1804721f0bae_6 e = .missing ↔ gap check_1804721f0bae_6 e :=
  gap_iff check_1804721f0bae_6 e
example : tests check_1804721f0bae_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
