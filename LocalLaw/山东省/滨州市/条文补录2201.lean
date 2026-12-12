import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十五条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_de3dc0281809_65 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_de3dc0281809_65 (e : Evidence) :
    review check_de3dc0281809_65 e = .missing ↔ gap check_de3dc0281809_65 e :=
  gap_iff check_de3dc0281809_65 e
example : tests check_de3dc0281809_65 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第八条（节选）　城乡规划委员会的议事规则由同级人民政府制定，
制定编制主体
-/
def check_0c9ba6bfcf7f_8 : Rule := ⟨"城乡规划委员会的议事规则", "同级人民政府", .prepare, "制定", false, false⟩
theorem rule_0c9ba6bfcf7f_8 (e : Evidence) :
    review check_0c9ba6bfcf7f_8 e = .missing ↔ gap check_0c9ba6bfcf7f_8 e :=
  gap_iff check_0c9ba6bfcf7f_8 e
example : tests check_0c9ba6bfcf7f_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十五条（节选）　城镇环境卫生保洁由城镇容貌和环境卫生行政主管部门统一组织管理，
组织实施主体
-/
def check_2db1b8a357d7_35 : Rule := ⟨"城镇环境卫生保洁", "城镇容貌和环境卫生行政主管部门", .organize, "统一组织管理", false, false⟩
theorem rule_2db1b8a357d7_35 (e : Evidence) :
    review check_2db1b8a357d7_35 e = .missing ↔ gap check_2db1b8a357d7_35 e :=
  gap_iff check_2db1b8a357d7_35 e
example : tests check_2db1b8a357d7_35 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十七条（节选）　城镇规划区内未接入污水处理系统的粪便，由城镇容貌和环境卫生行政主管部门统一组织收集、运输。
组织实施主体
-/
def check_2db1b8a357d7_37 : Rule := ⟨"城镇规划区内未接入污水处理系统的粪便，", "城镇容貌和环境卫生行政主管部门", .organize, "统一组织收集、运输", false, false⟩
theorem rule_2db1b8a357d7_37 (e : Evidence) :
    review check_2db1b8a357d7_37 e = .missing ↔ gap check_2db1b8a357d7_37 e :=
  gap_iff check_2db1b8a357d7_37 e
example : tests check_2db1b8a357d7_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
