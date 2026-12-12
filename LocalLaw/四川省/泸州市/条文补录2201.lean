import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第十九条（节选）　保护建议名录由市人民政府住房城乡建设主管部门组织专家委员会论证，
组织实施主体
-/
def check_05671ee0ffd9_19 : Rule := ⟨"保护建议名录", "市人民政府住房城乡建设主管部门", .organize, "组织专家委员会论证", false, false⟩
theorem rule_05671ee0ffd9_19 (e : Evidence) :
    review check_05671ee0ffd9_19 e = .missing ↔ gap check_05671ee0ffd9_19 e :=
  gap_iff check_05671ee0ffd9_19 e
example : tests check_05671ee0ffd9_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十七条（节选）　腾迁和收购的具体办法，由市人民政府制定。
制定编制主体
-/
def check_05671ee0ffd9_47 : Rule := ⟨"腾迁和收购的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_05671ee0ffd9_47 (e : Evidence) :
    review check_05671ee0ffd9_47 e = .missing ↔ gap check_05671ee0ffd9_47 e :=
  gap_iff check_05671ee0ffd9_47 e
example : tests check_05671ee0ffd9_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十九条（节选）　海绵城市设施运营维护的具体管理办法，由市人民政府制定。
制定编制主体
-/
def check_23566d75acb0_19 : Rule := ⟨"海绵城市设施运营维护的具体管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_23566d75acb0_19 (e : Evidence) :
    review check_23566d75acb0_19 e = .missing ↔ gap check_23566d75acb0_19 e :=
  gap_iff check_23566d75acb0_19 e
example : tests check_23566d75acb0_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第十一条（节选）　对紧密关联、具有重要价值的跨县域红色资源，由市人民政府有关部门组织调查。
组织实施主体
-/
def check_4236045c0ac9_11 : Rule := ⟨"对紧密关联、具有重要价值的跨县域红色资源，", "市人民政府有关部门", .organize, "组织调查", false, false⟩
theorem rule_4236045c0ac9_11 (e : Evidence) :
    review check_4236045c0ac9_11 e = .missing ↔ gap check_4236045c0ac9_11 e :=
  gap_iff check_4236045c0ac9_11 e
example : tests check_4236045c0ac9_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
