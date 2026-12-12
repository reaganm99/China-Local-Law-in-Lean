import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十三条（节选）　解释草案由常务委员会法制工作机构拟订，
制定编制主体
-/
def check_e4ca6d605263_53 : Rule := ⟨"解释草案", "常务委员会法制工作机构", .prepare, "拟订", false, false⟩
theorem rule_e4ca6d605263_53 (e : Evidence) :
    review check_e4ca6d605263_53 e = .missing ↔ gap check_e4ca6d605263_53 e :=
  gap_iff check_e4ca6d605263_53 e
example : tests check_e4ca6d605263_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第十八条（节选）　入廊管线材料费及安装费由各管线单位承担。
办理管理主体
-/
def check_f63c41f8068a_18 : Rule := ⟨"入廊管线材料费及安装费", "各管线单位", .administer, "承担", false, false⟩
theorem rule_f63c41f8068a_18 (e : Evidence) :
    review check_f63c41f8068a_18 e = .missing ↔ gap check_f63c41f8068a_18 e :=
  gap_iff check_f63c41f8068a_18 e
example : tests check_f63c41f8068a_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
