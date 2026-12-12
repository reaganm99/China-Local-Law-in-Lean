import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第七条（节选）　地方立法所需经费，由本级财政保障。
办理管理主体
-/
def check_fe4c05c628f2_7 : Rule := ⟨"地方立法所需经费，", "本级财政", .administer, "保障", false, false⟩
theorem rule_fe4c05c628f2_7 (e : Evidence) :
    review check_fe4c05c628f2_7 e = .missing ↔ gap check_fe4c05c628f2_7 e :=
  gap_iff check_fe4c05c628f2_7 e
example : tests check_fe4c05c628f2_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十一条（节选）　市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，由市人民代表大会常务委员会主任会议决定提请市人民代表大会常务委员会会议审议。
决定审批主体
-/
def check_fe4c05c628f2_51 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究拟订地方性法规解释草案，", "市人民代表大会常务委员会主任会议", .decide, "决定提请市人民代表大会常务委员会会议审议", false, false⟩
theorem rule_fe4c05c628f2_51 (e : Evidence) :
    review check_fe4c05c628f2_51 e = .missing ↔ gap check_fe4c05c628f2_51 e :=
  gap_iff check_fe4c05c628f2_51 e
example : tests check_fe4c05c628f2_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十三条（节选）　地方性法规解释通过后，由市人民代表大会常务委员会发布公告予以公布，
公告发布主体
-/
def check_fe4c05c628f2_53 : Rule := ⟨"地方性法规解释通过后，", "市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_fe4c05c628f2_53 (e : Evidence) :
    review check_fe4c05c628f2_53 e = .missing ↔ gap check_fe4c05c628f2_53 e :=
  gap_iff check_fe4c05c628f2_53 e
example : tests check_fe4c05c628f2_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十六条（节选）　供热经营企业无法保障安全稳定供热影响公共利益的，经市、县（区）人民政府决定，由同级住房城乡建设主管部门组织供热。
组织实施主体
-/
def check_f61ebcd47d51_16 : Rule := ⟨"供热经营企业无法保障安全稳定供热影响公共利益的，经市、县（区）人民政府决定，", "同级住房城乡建设主管部门", .organize, "组织供热", false, false⟩
theorem rule_f61ebcd47d51_16 (e : Evidence) :
    review check_f61ebcd47d51_16 e = .missing ↔ gap check_f61ebcd47d51_16 e :=
  gap_iff check_f61ebcd47d51_16 e
example : tests check_f61ebcd47d51_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第二十一条（节选）　具体交纳基本热费标准由县（区）人民政府制定。
制定编制主体
-/
def check_f61ebcd47d51_21 : Rule := ⟨"具体交纳基本热费标准", "县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_f61ebcd47d51_21 (e : Evidence) :
    review check_f61ebcd47d51_21 e = .missing ↔ gap check_f61ebcd47d51_21 e :=
  gap_iff check_f61ebcd47d51_21 e
example : tests check_f61ebcd47d51_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第十一条（节选）　物业交付业主使用前发生的物业服务费用由建设单位承担；
办理管理主体
-/
def check_a5538cdc7801_11 : Rule := ⟨"物业交付业主使用前发生的物业服务费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_a5538cdc7801_11 (e : Evidence) :
    review check_a5538cdc7801_11 e = .missing ↔ gap check_a5538cdc7801_11 e :=
  gap_iff check_a5538cdc7801_11 e
example : tests check_a5538cdc7801_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
