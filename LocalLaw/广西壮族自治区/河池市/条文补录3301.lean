import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第二条（节选）　军犬、警犬以及动物园、专业表演团体、科研机构等单位或者个人因特殊需要饲养犬只的管理，其他法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_02590ca1111b_2 : Rule := ⟨"军犬、警犬以及动物园、专业表演团体、科研机构等单位或者个人因特殊需要饲养犬只的管理，", "其他法律法规", "有规定", .existing⟩
theorem rule_02590ca1111b_2 (e : Evidence) :
    review check_02590ca1111b_2 e = .refer ↔ directs check_02590ca1111b_2 e :=
  refer_iff check_02590ca1111b_2 e
example : tests check_02590ca1111b_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河池市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af
原文节选
第十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_02590ca1111b_15 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_02590ca1111b_15 (e : Evidence) :
    review check_02590ca1111b_15 e = .refer ↔ directs check_02590ca1111b_15 e :=
  refer_iff check_02590ca1111b_15 e
example : tests check_02590ca1111b_15 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第三十四条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_95c5dd905a4d_34 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_95c5dd905a4d_34 (e : Evidence) :
    review check_95c5dd905a4d_34 e = .refer ↔ directs check_95c5dd905a4d_34 e :=
  refer_iff check_95c5dd905a4d_34 e
example : tests check_95c5dd905a4d_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第十七条（节选）　违反本条例规定的行为，有关法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_74554da5cc20_17 : Rule := ⟨"违反本条例规定的行为，", "有关法律法规", "已有法律责任规定", .liability⟩
theorem rule_74554da5cc20_17 (e : Evidence) :
    review check_74554da5cc20_17 e = .refer ↔ directs check_74554da5cc20_17 e :=
  refer_iff check_74554da5cc20_17 e
example : tests check_74554da5cc20_17 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第二条（节选）　法律、法规对公共交通、道路客货运输等车辆停车管理活动另有规定的，从其规定。
另有规定转致核对
-/
def check_73ed7a73f7ae_2 : Rule := ⟨"", "法律、法规对公共交通、道路客货运输等车辆停车管理活动", "另有规定", .alternative⟩
theorem rule_73ed7a73f7ae_2 (e : Evidence) :
    review check_73ed7a73f7ae_2 e = .refer ↔ directs check_73ed7a73f7ae_2 e :=
  refer_iff check_73ed7a73f7ae_2 e
example : tests check_73ed7a73f7ae_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第二十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_73ed7a73f7ae_20 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_73ed7a73f7ae_20 (e : Evidence) :
    review check_73ed7a73f7ae_20 e = .refer ↔ directs check_73ed7a73f7ae_20 e :=
  refer_iff check_73ed7a73f7ae_20 e
example : tests check_73ed7a73f7ae_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第六条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_905f717b5231_6 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_905f717b5231_6 (e : Evidence) :
    review check_905f717b5231_6 e = .refer ↔ directs check_905f717b5231_6 e :=
  refer_iff check_905f717b5231_6 e
example : tests check_905f717b5231_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
