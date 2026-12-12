import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二条（节选）　县（市）实行城市管理区域内的湖泊，由县（市）人民政府拟定保护名录，
制定编制主体
-/
def check_a29c84314523_2 : Rule := ⟨"县（市）实行城市管理区域内的湖泊，", "县（市）人民政府", .prepare, "拟定保护名录", false, false⟩
theorem rule_a29c84314523_2 (e : Evidence) :
    review check_a29c84314523_2 e = .missing ↔ gap check_a29c84314523_2 e :=
  gap_iff check_a29c84314523_2 e
example : tests check_a29c84314523_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文节选
第二十条（节选）　不能就地补植的，由城市绿化主管部门安排建设单位易地补植，
办理管理主体
-/
def check_f39c8fc309c3_20 : Rule := ⟨"不能就地补植的，", "城市绿化主管部门", .administer, "安排建设单位易地补植", false, false⟩
theorem rule_f39c8fc309c3_20 (e : Evidence) :
    review check_f39c8fc309c3_20 e = .missing ↔ gap check_f39c8fc309c3_20 e :=
  gap_iff check_f39c8fc309c3_20 e
example : tests check_f39c8fc309c3_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第四十九条（节选）　市人民代表大会常务委员会法制工作机构负责研究拟订地方性法规解释草案，由市人民代表大会常务委员会主任会议决定提请市人民代表大会常务委员会会议审议。
决定审批主体
-/
def check_ea03e2b1a720_49 : Rule := ⟨"市人民代表大会常务委员会法制工作机构负责研究拟订地方性法规解释草案，", "市人民代表大会常务委员会主任会议", .decide, "决定提请市人民代表大会常务委员会会议审议", false, false⟩
theorem rule_ea03e2b1a720_49 (e : Evidence) :
    review check_ea03e2b1a720_49 e = .missing ↔ gap check_ea03e2b1a720_49 e :=
  gap_iff check_ea03e2b1a720_49 e
example : tests check_ea03e2b1a720_49 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
