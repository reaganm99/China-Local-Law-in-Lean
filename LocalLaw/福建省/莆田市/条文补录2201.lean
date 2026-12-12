import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第七条（节选）　市人民政府设立东圳库区水环境保护专项资金，具体办法由市人民政府制定。
制定编制主体
-/
def check_e06f906e2bcf_7 : Rule := ⟨"市人民政府设立东圳库区水环境保护专项资金，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e06f906e2bcf_7 (e : Evidence) :
    review check_e06f906e2bcf_7 e = .missing ↔ gap check_e06f906e2bcf_7 e :=
  gap_iff check_e06f906e2bcf_7 e
example : tests check_e06f906e2bcf_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十二条（节选）　报请批准的本市法规被依法退回的，由市人民代表大会法制委员会提出修改意见，
制定编制主体
-/
def check_2653133ec44d_42 : Rule := ⟨"报请批准的本市法规被依法退回的，", "市人民代表大会法制委员会", .prepare, "提出修改意见", false, false⟩
theorem rule_2653133ec44d_42 (e : Evidence) :
    review check_2653133ec44d_42 e = .missing ↔ gap check_2653133ec44d_42 e :=
  gap_iff check_2653133ec44d_42 e
example : tests check_2653133ec44d_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五十五条（节选）　常务委员会对规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_2653133ec44d_55 : Rule := ⟨"常务委员会对规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_2653133ec44d_55 (e : Evidence) :
    review check_2653133ec44d_55 e = .missing ↔ gap check_2653133ec44d_55 e :=
  gap_iff check_2653133ec44d_55 e
example : tests check_2653133ec44d_55 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十八条（节选）　紧急保护和预先保护管理办法，由市人民政府制定。
制定编制主体
-/
def check_13d559671429_18 : Rule := ⟨"紧急保护和预先保护管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_13d559671429_18 (e : Evidence) :
    review check_13d559671429_18 e = .missing ↔ gap check_13d559671429_18 e :=
  gap_iff check_13d559671429_18 e
example : tests check_13d559671429_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764
原文节选
第十八条（节选）　未实行物业管理的，由乡（镇）人民政府、街道办事处负责；
办理管理主体
-/
def check_11ff289ebeb2_18 : Rule := ⟨"未实行物业管理的，", "乡（镇）人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_11ff289ebeb2_18 (e : Evidence) :
    review check_11ff289ebeb2_18 e = .missing ↔ gap check_11ff289ebeb2_18 e :=
  gap_iff check_11ff289ebeb2_18 e
example : tests check_11ff289ebeb2_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第八条（节选）　绿心规划由市自然资源主管部门组织编制，
组织实施主体
-/
def check_f705b891eeef_8 : Rule := ⟨"绿心规划", "市自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_f705b891eeef_8 (e : Evidence) :
    review check_f705b891eeef_8 e = .missing ↔ gap check_f705b891eeef_8 e :=
  gap_iff check_f705b891eeef_8 e
example : tests check_f705b891eeef_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第十二条（节选）　具体实施办法由市人民政府制定并公布。
制定编制主体
-/
def check_d4e72af1d765_12 : Rule := ⟨"具体实施办法", "市人民政府", .prepare, "制定并公布", false, false⟩
theorem rule_d4e72af1d765_12 (e : Evidence) :
    review check_d4e72af1d765_12 e = .missing ↔ gap check_d4e72af1d765_12 e :=
  gap_iff check_d4e72af1d765_12 e
example : tests check_d4e72af1d765_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第十六条（节选）　严格控制岛上户籍人口总量，鼓励岛上居民外迁，具体方案由市人民政府制定。
制定编制主体
-/
def check_684a47b083b5_16 : Rule := ⟨"严格控制岛上户籍人口总量，鼓励岛上居民外迁，具体方案", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_684a47b083b5_16 (e : Evidence) :
    review check_684a47b083b5_16 e = .missing ↔ gap check_684a47b083b5_16 e :=
  gap_iff check_684a47b083b5_16 e
example : tests check_684a47b083b5_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
