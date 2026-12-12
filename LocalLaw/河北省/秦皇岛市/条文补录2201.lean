import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十二条（节选）　已批准的地方性法规，由常务委员会发布公告予以公布，
公告发布主体
-/
def check_cc8a510eee99_52 : Rule := ⟨"已批准的地方性法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_cc8a510eee99_52 (e : Evidence) :
    review check_cc8a510eee99_52 e = .missing ↔ gap check_cc8a510eee99_52 e :=
  gap_iff check_cc8a510eee99_52 e
example : tests check_cc8a510eee99_52 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十六条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_cc8a510eee99_56 : Rule := ⟨"常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_cc8a510eee99_56 (e : Evidence) :
    review check_cc8a510eee99_56 e = .missing ↔ gap check_cc8a510eee99_56 e :=
  gap_iff check_cc8a510eee99_56 e
example : tests check_cc8a510eee99_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第五十九条（节选）　已批准的地方性法规解释，由常务委员会发布公告予以公布，
公告发布主体
-/
def check_cc8a510eee99_59 : Rule := ⟨"已批准的地方性法规解释，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_cc8a510eee99_59 (e : Evidence) :
    review check_cc8a510eee99_59 e = .missing ↔ gap check_cc8a510eee99_59 e :=
  gap_iff check_cc8a510eee99_59 e
example : tests check_cc8a510eee99_59 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
原文节选
第三十三条（节选）　城镇公共排水设施的维护管理，在城镇公共排水设施移交前由建设单位负责，
办理管理主体
-/
def check_fad214dbd945_33 : Rule := ⟨"城镇公共排水设施的维护管理，在城镇公共排水设施移交前", "建设单位", .administer, "负责", false, false⟩
theorem rule_fad214dbd945_33 (e : Evidence) :
    review check_fad214dbd945_33 e = .missing ↔ gap check_fad214dbd945_33 e :=
  gap_iff check_fad214dbd945_33 e
example : tests check_fad214dbd945_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第九条（节选）　物业管理委员会的组成方式、职责和工作规则由市人民政府另行制定。
制定编制主体
-/
def check_a896823fe225_9 : Rule := ⟨"物业管理委员会的组成方式、职责和工作规则", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_a896823fe225_9 (e : Evidence) :
    review check_a896823fe225_9 e = .missing ↔ gap check_a896823fe225_9 e :=
  gap_iff check_a896823fe225_9 e
example : tests check_a896823fe225_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
