import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第二条（节选）　军犬、警犬、搜救犬等特种犬只以及科研机构、专业表演团体等单位饲养的特定用途犬只的管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_70207eab974d_2 : Rule := ⟨"军犬、警犬、搜救犬等特种犬只以及科研机构、专业表演团体等单位饲养的特定用途犬只的管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_70207eab974d_2 (e : Evidence) :
    review check_70207eab974d_2 e = .refer ↔ directs check_70207eab974d_2 e :=
  refer_iff check_70207eab974d_2 e
example : tests check_70207eab974d_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第二条（节选）　在城市建成区、其他实行城市化管理区域内公路用地以及公路建筑控制区范围内的户外广告设置及其监督管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_dbce7bd39cdd_2 : Rule := ⟨"在城市建成区、其他实行城市化管理区域内公路用地以及公路建筑控制区范围内的户外广告设置及其监督管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_dbce7bd39cdd_2 (e : Evidence) :
    review check_dbce7bd39cdd_2 e = .refer ↔ directs check_dbce7bd39cdd_2 e :=
  refer_iff check_dbce7bd39cdd_2 e
example : tests check_dbce7bd39cdd_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_89df44f09412_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_89df44f09412_6 (e : Evidence) :
    review check_89df44f09412_6 e = .refer ↔ directs check_89df44f09412_6 e :=
  refer_iff check_89df44f09412_6 e
example : tests check_89df44f09412_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_feb7e2f8412a_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_feb7e2f8412a_23 (e : Evidence) :
    review check_feb7e2f8412a_23 e = .refer ↔ directs check_feb7e2f8412a_23 e :=
  refer_iff check_feb7e2f8412a_23 e
example : tests check_feb7e2f8412a_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
