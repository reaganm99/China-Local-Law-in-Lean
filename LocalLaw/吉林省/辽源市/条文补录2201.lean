import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十九条（节选）　对从保护区内迁出坟墓的，由市、县、区人民政府提供安葬公墓或给予相应的补助。
办理管理主体
-/
def check_84ac870ae1df_19 : Rule := ⟨"对从保护区内迁出坟墓的，", "市、县、区人民政府", .administer, "提供安葬公墓或给予相应的补助", false, false⟩
theorem rule_84ac870ae1df_19 (e : Evidence) :
    review check_84ac870ae1df_19 e = .missing ↔ gap check_84ac870ae1df_19 e :=
  gap_iff check_84ac870ae1df_19 e
example : tests check_84ac870ae1df_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二十二条（节选）　柞蚕放养频率和投种数量等具体规定由柞蚕产区的县级人民政府制定。
制定编制主体
-/
def check_70e8aa592c56_22 : Rule := ⟨"柞蚕放养频率和投种数量等具体规定", "柞蚕产区的县级人民政府", .prepare, "制定", false, false⟩
theorem rule_70e8aa592c56_22 (e : Evidence) :
    review check_70e8aa592c56_22 e = .missing ↔ gap check_70e8aa592c56_22 e :=
  gap_iff check_70e8aa592c56_22 e
example : tests check_70e8aa592c56_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第三条（节选）　河道管理范围是指依照法律、法规规定纳入河道管理的区域，由县级以上人民政府负责划定。
办理管理主体
-/
def check_5e7102f40bf4_3 : Rule := ⟨"河道管理范围是指依照法律、法规规定纳入河道管理的区域，", "县级以上人民政府", .administer, "负责划定", false, false⟩
theorem rule_5e7102f40bf4_3 (e : Evidence) :
    review check_5e7102f40bf4_3 e = .missing ↔ gap check_5e7102f40bf4_3 e :=
  gap_iff check_5e7102f40bf4_3 e
example : tests check_5e7102f40bf4_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十一条（节选）　因特殊情况需要在原址重建的，由市人民政府文化主管部门提出方案，
制定编制主体
-/
def check_734a06b70d45_21 : Rule := ⟨"因特殊情况需要在原址重建的，", "市人民政府文化主管部门", .prepare, "提出方案", false, false⟩
theorem rule_734a06b70d45_21 (e : Evidence) :
    review check_734a06b70d45_21 e = .missing ↔ gap check_734a06b70d45_21 e :=
  gap_iff check_734a06b70d45_21 e
example : tests check_734a06b70d45_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十三条（节选）　撤销煤矿文化遗产称号的，由市人民政府文化主管部门审核，
决定审批主体
-/
def check_734a06b70d45_23 : Rule := ⟨"撤销煤矿文化遗产称号的，", "市人民政府文化主管部门", .decide, "审核", false, false⟩
theorem rule_734a06b70d45_23 (e : Evidence) :
    review check_734a06b70d45_23 e = .missing ↔ gap check_734a06b70d45_23 e :=
  gap_iff check_734a06b70d45_23 e
example : tests check_734a06b70d45_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
