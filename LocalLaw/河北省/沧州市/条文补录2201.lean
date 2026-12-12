import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第四十一条（节选）　各机关、组织和公民提出的意见由常务委员会法制工作委员会负责收集汇总。
办理管理主体
-/
def check_97292c2c5e99_41 : Rule := ⟨"各机关、组织和公民提出的意见", "常务委员会法制工作委员会", .administer, "负责收集汇总", false, false⟩
theorem rule_97292c2c5e99_41 (e : Evidence) :
    review check_97292c2c5e99_41 e = .missing ↔ gap check_97292c2c5e99_41 e :=
  gap_iff check_97292c2c5e99_41 e
example : tests check_97292c2c5e99_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第五十二条（节选）　市人民代表大会常务委员会法制工作委员会会同有关部门研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_97292c2c5e99_52 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会会同有关部门研究拟订地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_97292c2c5e99_52 (e : Evidence) :
    review check_97292c2c5e99_52 e = .missing ↔ gap check_97292c2c5e99_52 e :=
  gap_iff check_97292c2c5e99_52 e
example : tests check_97292c2c5e99_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十九条（节选）　建设工程范围内保留的树木，在建设期间由建设单位负责养护管理。
办理管理主体
-/
def check_aa8f62a46f6d_19 : Rule := ⟨"建设工程范围内保留的树木，在建设期间", "建设单位", .administer, "负责养护管理", false, false⟩
theorem rule_aa8f62a46f6d_19 (e : Evidence) :
    review check_aa8f62a46f6d_19 e = .missing ↔ gap check_aa8f62a46f6d_19 e :=
  gap_iff check_aa8f62a46f6d_19 e
example : tests check_aa8f62a46f6d_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二十六条（节选）　承担修剪费用的办法，由市人民政府规定。
制定编制主体
-/
def check_aa8f62a46f6d_26 : Rule := ⟨"承担修剪费用的办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_aa8f62a46f6d_26 (e : Evidence) :
    review check_aa8f62a46f6d_26 e = .missing ↔ gap check_aa8f62a46f6d_26 e :=
  gap_iff check_aa8f62a46f6d_26 e
example : tests check_aa8f62a46f6d_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第十八条（节选）　转运联单管理的具体办法由市环境卫生主管部门制定。
制定编制主体
-/
def check_5d81d5b50af1_18 : Rule := ⟨"转运联单管理的具体办法", "市环境卫生主管部门", .prepare, "制定", false, false⟩
theorem rule_5d81d5b50af1_18 (e : Evidence) :
    review check_5d81d5b50af1_18 e = .missing ↔ gap check_5d81d5b50af1_18 e :=
  gap_iff check_5d81d5b50af1_18 e
example : tests check_5d81d5b50af1_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
