import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四十三条（节选）　经进一步论证，各方面对制定该地方性法规的必要性、可行性以及规定的重大问题的意见协商一致的，由法制委员会审议并提出地方性法规有关重大问题的说明和表决稿，
决定审批主体
-/
def check_b1817d99a17d_43 : Rule := ⟨"经进一步论证，各方面对制定该地方性法规的必要性、可行性以及规定的重大问题的意见协商一致的，", "法制委员会", .decide, "审议并提出地方性法规有关重大问题的说明和表决稿", false, false⟩
theorem rule_b1817d99a17d_43 (e : Evidence) :
    review check_b1817d99a17d_43 e = .missing ↔ gap check_b1817d99a17d_43 e :=
  gap_iff check_b1817d99a17d_43 e
example : tests check_b1817d99a17d_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十八条（节选）　城市公共绿地、生产绿地、防护绿地、道路绿地和风景林地的绿化养护工作，由城市绿化主管部门具体负责。
办理管理主体
-/
def check_31bf17b1427c_18 : Rule := ⟨"城市公共绿地、生产绿地、防护绿地、道路绿地和风景林地的绿化养护工作，", "城市绿化主管部门", .administer, "具体负责", false, false⟩
theorem rule_31bf17b1427c_18 (e : Evidence) :
    review check_31bf17b1427c_18 e = .missing ↔ gap check_31bf17b1427c_18 e :=
  gap_iff check_31bf17b1427c_18 e
example : tests check_31bf17b1427c_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第二十三条（节选）　承担修剪、移栽、砍伐费用的办法，由市人民政府规定。
制定编制主体
-/
def check_31bf17b1427c_23 : Rule := ⟨"承担修剪、移栽、砍伐费用的办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_31bf17b1427c_23 (e : Evidence) :
    review check_31bf17b1427c_23 e = .missing ↔ gap check_31bf17b1427c_23 e :=
  gap_iff check_31bf17b1427c_23 e
example : tests check_31bf17b1427c_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十三条（节选）　开采量不足十万立方米规模的，由县（区）人民政府水行政主管部门审批；
决定审批主体
-/
def check_0bb8b763f17f_13 : Rule := ⟨"开采量不足十万立方米规模的，", "县（区）人民政府水行政主管部门", .decide, "审批", false, false⟩
theorem rule_0bb8b763f17f_13 (e : Evidence) :
    review check_0bb8b763f17f_13 e = .missing ↔ gap check_0bb8b763f17f_13 e :=
  gap_iff check_0bb8b763f17f_13 e
example : tests check_0bb8b763f17f_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十四条（节选）　饮用水水源保护区的划定，由水源地所在县（区）人民政府提出划定方案，
制定编制主体
-/
def check_a12d7e6b2700_14 : Rule := ⟨"饮用水水源保护区的划定，", "水源地所在县（区）人民政府", .prepare, "提出划定方案", false, false⟩
theorem rule_a12d7e6b2700_14 (e : Evidence) :
    review check_a12d7e6b2700_14 e = .missing ↔ gap check_a12d7e6b2700_14 e :=
  gap_iff check_a12d7e6b2700_14 e
example : tests check_a12d7e6b2700_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
