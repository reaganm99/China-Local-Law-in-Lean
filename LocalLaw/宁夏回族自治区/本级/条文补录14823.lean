import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第十三条（节选）　国家财政性中小学教育经费由县级以上人民政府统一管理，
办理管理主体
-/
def check_0b1039559448_13 : Rule := ⟨"国家财政性中小学教育经费", "县级以上人民政府", .administer, "统一管理", false, false⟩
theorem rule_0b1039559448_13 (e : Evidence) :
    review check_0b1039559448_13 e = .missing ↔ gap check_0b1039559448_13 e :=
  gap_iff check_0b1039559448_13 e
example : tests check_0b1039559448_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第二十七条（节选）　已经享受优惠政策的，由技术市场主管部门通知有关部门予以查处。
公告发布主体
-/
def check_3a00ab540ea8_27 : Rule := ⟨"已经享受优惠政策的，", "技术市场主管部门", .publish, "通知有关部门予以查处", false, false⟩
theorem rule_3a00ab540ea8_27 (e : Evidence) :
    review check_3a00ab540ea8_27 e = .missing ↔ gap check_3a00ab540ea8_27 e :=
  gap_iff check_3a00ab540ea8_27 e
example : tests check_3a00ab540ea8_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
