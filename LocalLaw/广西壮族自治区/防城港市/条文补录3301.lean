import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3ef4a50c3a1c_39 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_3ef4a50c3a1c_39 (e : Evidence) :
    review check_3ef4a50c3a1c_39 e = .refer ↔ directs check_3ef4a50c3a1c_39 e :=
  refer_iff check_3ef4a50c3a1c_39 e
example : tests check_3ef4a50c3a1c_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规、自治区地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dde4cba85065_30 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、自治区地方性法规", "已有法律责任规定", .liability⟩
theorem rule_dde4cba85065_30 (e : Evidence) :
    review check_dde4cba85065_30 e = .refer ↔ directs check_dde4cba85065_30 e :=
  refer_iff check_dde4cba85065_30 e
example : tests check_dde4cba85065_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_738e59bdae18_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_738e59bdae18_6 (e : Evidence) :
    review check_738e59bdae18_6 e = .refer ↔ directs check_738e59bdae18_6 e :=
  refer_iff check_738e59bdae18_6 e
example : tests check_738e59bdae18_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dd01acd33b9b_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_dd01acd33b9b_35 (e : Evidence) :
    review check_dd01acd33b9b_35 e = .refer ↔ directs check_dd01acd33b9b_35 e :=
  refer_iff check_dd01acd33b9b_35 e
example : tests check_dd01acd33b9b_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
