import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第二十条（节选）　需要追究刑事责任的，由司法机关依法处理。
办理管理主体
-/
def check_fd41d37ee818_20 : Rule := ⟨"需要追究刑事责任的，", "司法机关", .administer, "处理", true, false⟩
theorem rule_fd41d37ee818_20 (e : Evidence) :
    review check_fd41d37ee818_20 e = .missing ↔ gap check_fd41d37ee818_20 e :=
  gap_iff check_fd41d37ee818_20 e
example : tests check_fd41d37ee818_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十九条（节选）　人民法院指定辩护的刑事法律援助案件，由人民法院所在地的同级法律援助机构受理。
办理管理主体
-/
def check_750fb3fb3356_19 : Rule := ⟨"人民法院指定辩护的刑事法律援助案件，", "人民法院所在地的同级法律援助机构", .administer, "受理", false, false⟩
theorem rule_750fb3fb3356_19 (e : Evidence) :
    review check_750fb3fb3356_19 e = .missing ↔ gap check_750fb3fb3356_19 e :=
  gap_iff check_750fb3fb3356_19 e
example : tests check_750fb3fb3356_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
