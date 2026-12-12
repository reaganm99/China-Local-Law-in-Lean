import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第十九条（节选）　市人民代表大会主席团交常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_465b776b4f52_19 : Rule := ⟨"市人民代表大会主席团交常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_465b776b4f52_19 (e : Evidence) :
    review check_465b776b4f52_19 e = .missing ↔ gap check_465b776b4f52_19 e :=
  gap_iff check_465b776b4f52_19 e
example : tests check_465b776b4f52_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十九条（节选）　历史建筑根据其历史文化、艺术价值以及存续年份、完好程度等实行分类保护，由市住房和城乡建设行政主管部门制定分类保护技术规范，
制定编制主体
-/
def check_082a4fa46c50_19 : Rule := ⟨"历史建筑根据其历史文化、艺术价值以及存续年份、完好程度等实行分类保护，", "市住房和城乡建设行政主管部门", .prepare, "制定分类保护技术规范", false, false⟩
theorem rule_082a4fa46c50_19 (e : Evidence) :
    review check_082a4fa46c50_19 e = .missing ↔ gap check_082a4fa46c50_19 e :=
  gap_iff check_082a4fa46c50_19 e
example : tests check_082a4fa46c50_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十六条（节选）　社会公益服务的具体办法，由市人民政府制定。
制定编制主体
-/
def check_d06fbeb054ee_36 : Rule := ⟨"社会公益服务的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d06fbeb054ee_36 (e : Evidence) :
    review check_d06fbeb054ee_36 e = .missing ↔ gap check_d06fbeb054ee_36 e :=
  gap_iff check_d06fbeb054ee_36 e
example : tests check_d06fbeb054ee_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十六条（节选）　灌区支渠及以下渠系工程由受益县（市、区）人民政府和乡镇人民政府负责管理和维护。
办理管理主体
-/
def check_21aae30947d7_16 : Rule := ⟨"灌区支渠及以下渠系工程", "受益县（市、区）人民政府和乡镇人民政府", .administer, "负责管理和维护", false, false⟩
theorem rule_21aae30947d7_16 (e : Evidence) :
    review check_21aae30947d7_16 e = .missing ↔ gap check_21aae30947d7_16 e :=
  gap_iff check_21aae30947d7_16 e
example : tests check_21aae30947d7_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
