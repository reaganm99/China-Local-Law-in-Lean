import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第八条（节选）　经批准的供电建设用地储备计划由各县（市、区）人民政府组织实施。
组织实施主体
-/
def check_0ce5bdf6fc37_8 : Rule := ⟨"经批准的供电建设用地储备计划", "各县（市、区）人民政府", .organize, "组织实施", false, false⟩
theorem rule_0ce5bdf6fc37_8 (e : Evidence) :
    review check_0ce5bdf6fc37_8 e = .missing ↔ gap check_0ce5bdf6fc37_8 e :=
  gap_iff check_0ce5bdf6fc37_8 e
example : tests check_0ce5bdf6fc37_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十四条（节选）　具体收费办法由市、县（市、区）人民政府依法制定并公布。
制定编制主体
-/
def check_6b16d6615c3e_24 : Rule := ⟨"具体收费办法", "市、县（市、区）人民政府", .prepare, "制定并公布", true, false⟩
theorem rule_6b16d6615c3e_24 (e : Evidence) :
    review check_6b16d6615c3e_24 e = .missing ↔ gap check_6b16d6615c3e_24 e :=
  gap_iff check_6b16d6615c3e_24 e
example : tests check_6b16d6615c3e_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第三十一条（节选）　其他的依法由有关行政主管部门实施。
组织实施主体
-/
def check_7915c59f7f4d_31 : Rule := ⟨"其他的依法", "有关行政主管部门", .organize, "实施", false, false⟩
theorem rule_7915c59f7f4d_31 (e : Evidence) :
    review check_7915c59f7f4d_31 e = .missing ↔ gap check_7915c59f7f4d_31 e :=
  gap_iff check_7915c59f7f4d_31 e
example : tests check_7915c59f7f4d_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第二条（节选）　七星岩景区的具体范围按照国务院批准的《星湖风景名胜区总体规划》划定，由市人民政府向社会公布，
公告发布主体
-/
def check_ee056cda4e03_2 : Rule := ⟨"七星岩景区的具体范围按照国务院批准的《星湖风景名胜区总体规划》划定，", "市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_ee056cda4e03_2 (e : Evidence) :
    review check_ee056cda4e03_2 e = .missing ↔ gap check_ee056cda4e03_2 e :=
  gap_iff check_ee056cda4e03_2 e
example : tests check_ee056cda4e03_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
