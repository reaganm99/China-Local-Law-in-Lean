import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第十一条（节选）　立法规划和年度立法计划由常务委员会工作机构、市人民政府司法行政部门分别组织实施。
组织实施主体
-/
def check_b974e8d83f89_11 : Rule := ⟨"立法规划和年度立法计划", "常务委员会工作机构、市人民政府司法行政部门分别组织", .organize, "实施", false, false⟩
theorem rule_b974e8d83f89_11 (e : Evidence) :
    review check_b974e8d83f89_11 e = .missing ↔ gap check_b974e8d83f89_11 e :=
  gap_iff check_b974e8d83f89_11 e
example : tests check_b974e8d83f89_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第二十二条（节选）　林长制工作考核评价实行日常评价与年终督查考核相结合，由林长制工作机构负责组织实施。
办理管理主体
-/
def check_76674ea6bbe2_22 : Rule := ⟨"林长制工作考核评价实行日常评价与年终督查考核相结合，", "林长制工作机构", .administer, "负责组织实施", false, false⟩
theorem rule_76674ea6bbe2_22 (e : Evidence) :
    review check_76674ea6bbe2_22 e = .missing ↔ gap check_76674ea6bbe2_22 e :=
  gap_iff check_76674ea6bbe2_22 e
example : tests check_76674ea6bbe2_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第二条（节选）　城市规划区以及其他实行城市化管理区域的具体范围，由市、县（市、区）人民政府确定并向社会公布。
决定审批主体
-/
def check_3da722b0da77_2 : Rule := ⟨"城市规划区以及其他实行城市化管理区域的具体范围，", "市、县（市、区）人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_3da722b0da77_2 (e : Evidence) :
    review check_3da722b0da77_2 e = .missing ↔ gap check_3da722b0da77_2 e :=
  gap_iff check_3da722b0da77_2 e
example : tests check_3da722b0da77_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第十四条（节选）　红色文化遗存保护名录需要调整的，由市文化（文物）主管部门组织专家咨询委员会进行论证，
组织实施主体
-/
def check_099bab24fe28_14 : Rule := ⟨"红色文化遗存保护名录需要调整的，", "市文化（文物）主管部门", .organize, "组织专家咨询委员会进行论证", false, false⟩
theorem rule_099bab24fe28_14 (e : Evidence) :
    review check_099bab24fe28_14 e = .missing ↔ gap check_099bab24fe28_14 e :=
  gap_iff check_099bab24fe28_14 e
example : tests check_099bab24fe28_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第十三条（节选）　市中心城区和跨县（市、区）饮用水水源保护区的划定，由市人民政府提出方案，
制定编制主体
-/
def check_c2062644816b_13 : Rule := ⟨"市中心城区和跨县（市、区）饮用水水源保护区的划定，", "市人民政府", .prepare, "提出方案", false, false⟩
theorem rule_c2062644816b_13 (e : Evidence) :
    review check_c2062644816b_13 e = .missing ↔ gap check_c2062644816b_13 e :=
  gap_iff check_c2062644816b_13 e
example : tests check_c2062644816b_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
