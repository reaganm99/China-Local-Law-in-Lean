import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
原文节选
第五条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_22728c35aecf_5 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_22728c35aecf_5 (e : Evidence) :
    review check_22728c35aecf_5 e = .missing ↔ gap check_22728c35aecf_5 e :=
  gap_iff check_22728c35aecf_5 e
example : tests check_22728c35aecf_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第九条（节选）　市、县（区）人民政府应当对具有历史价值和纪念意义的茶园、茶道、茶碑、茶厂、茶号等开展调查、登记，
登记备案要求
-/
def check_804c3d8efeb6_9 : Rule := ⟨"市、县（区）人民政府", none, "对具有历史价值和纪念意义的茶园、茶道、茶碑、茶厂、茶号等开展调查、", none, .register, "登记", ""⟩
theorem rule_804c3d8efeb6_9 (e : Evidence) :
    review check_804c3d8efeb6_9 e = .missing ↔ gap check_804c3d8efeb6_9 e :=
  gap_iff check_804c3d8efeb6_9 e
example : tests check_804c3d8efeb6_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第十三条（节选）　重点保护目录应当向社会公布。
公示公开要求
-/
def check_29a86f92f04e_13 : Rule := ⟨"重点保护目录", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_29a86f92f04e_13 (e : Evidence) :
    review check_29a86f92f04e_13 e = .missing ↔ gap check_29a86f92f04e_13 e :=
  gap_iff check_29a86f92f04e_13 e
example : tests check_29a86f92f04e_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
