import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四条（节选）　涉及本行政区域特别重大事项以及市人民代表大会职权范围内的事项，需要制定地方性法规的，由市人民代表大会制定。
制定编制主体
-/
def check_9a8ce6c14dde_4 : Rule := ⟨"涉及本行政区域特别重大事项以及市人民代表大会职权范围内的事项，需要制定地方性法规的，", "市人民代表大会", .prepare, "制定", false, false⟩
theorem rule_9a8ce6c14dde_4 (e : Evidence) :
    review check_9a8ce6c14dde_4 e = .missing ↔ gap check_9a8ce6c14dde_4 e :=
  gap_iff check_9a8ce6c14dde_4 e
example : tests check_9a8ce6c14dde_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第八条（节选）　常务委员会每届任期的最后一年由常务委员会主任会议提出下一届立法规划建议草案，
制定编制主体
-/
def check_9a8ce6c14dde_8 : Rule := ⟨"常务委员会每届任期的最后一年", "常务委员会主任会议", .prepare, "提出下一届立法规划建议草案", false, false⟩
theorem rule_9a8ce6c14dde_8 (e : Evidence) :
    review check_9a8ce6c14dde_8 e = .missing ↔ gap check_9a8ce6c14dde_8 e :=
  gap_iff check_9a8ce6c14dde_8 e
example : tests check_9a8ce6c14dde_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第二十条（节选）　鼓励社会力量投资建设公共停车场的具体办法，由市、旗区人民政府另行制定。
制定编制主体
-/
def check_445459cded0a_20 : Rule := ⟨"鼓励社会力量投资建设公共停车场的具体办法，", "市、旗区人民政府", .prepare, "制定", false, true⟩
theorem rule_445459cded0a_20 (e : Evidence) :
    review check_445459cded0a_20 e = .missing ↔ gap check_445459cded0a_20 e :=
  gap_iff check_445459cded0a_20 e
example : tests check_445459cded0a_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十六条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_7071c553e9c2_26 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7071c553e9c2_26 (e : Evidence) :
    review check_7071c553e9c2_26 e = .missing ↔ gap check_7071c553e9c2_26 e :=
  gap_iff check_7071c553e9c2_26 e
example : tests check_7071c553e9c2_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十条（节选）　市人民政府所在地的集中式饮用水水源，由市人民政府水行政主管部门提出意见，
制定编制主体
-/
def check_97982fe04933_10 : Rule := ⟨"市人民政府所在地的集中式饮用水水源，", "市人民政府水行政主管部门", .prepare, "提出意见", false, false⟩
theorem rule_97982fe04933_10 (e : Evidence) :
    review check_97982fe04933_10 e = .missing ↔ gap check_97982fe04933_10 e :=
  gap_iff check_97982fe04933_10 e
example : tests check_97982fe04933_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十五条（节选）　市、旗区集中式饮用水水源保护区的划定，由市、旗区人民政府提出划定方案，
制定编制主体
-/
def check_97982fe04933_15 : Rule := ⟨"市、旗区集中式饮用水水源保护区的划定，", "市、旗区人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_97982fe04933_15 (e : Evidence) :
    review check_97982fe04933_15 e = .missing ↔ gap check_97982fe04933_15 e :=
  gap_iff check_97982fe04933_15 e
example : tests check_97982fe04933_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
