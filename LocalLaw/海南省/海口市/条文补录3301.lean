import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第三十一条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a0e81457488b_31 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_a0e81457488b_31 (e : Evidence) :
    review check_a0e81457488b_31 e = .refer ↔ directs check_a0e81457488b_31 e :=
  refer_iff check_a0e81457488b_31 e
example : tests check_a0e81457488b_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二条（节选）　国家、省和本市对风景名胜区、自然保护区、湿地公园、森林公园、地质遗迹保护区及历史文物景点等区域的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_91a3e2e534f7_2 : Rule := ⟨"", "国家、省和本市对风景名胜区、自然保护区、湿地公园、森林公园、地质遗迹保护区及历史文物景点等区域的管理", "另有规定", .alternative⟩
theorem rule_91a3e2e534f7_2 (e : Evidence) :
    review check_91a3e2e534f7_2 e = .refer ↔ directs check_91a3e2e534f7_2 e :=
  refer_iff check_91a3e2e534f7_2 e
example : tests check_91a3e2e534f7_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第二十三条（节选）　法律、法规和省人民政府规章另有规定的，从其规定。
另有规定转致核对
-/
def check_eb2336caf7cb_23 : Rule := ⟨"", "法律、法规和省人民政府规章", "另有规定", .alternative⟩
theorem rule_eb2336caf7cb_23 (e : Evidence) :
    review check_eb2336caf7cb_23 e = .refer ↔ directs check_eb2336caf7cb_23 e :=
  refer_iff check_eb2336caf7cb_23 e
example : tests check_eb2336caf7cb_23 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第六条（节选）　国家、本省和本办法另有规定的，从其规定。
另有规定转致核对
-/
def check_c6156c519629_6 : Rule := ⟨"", "国家、本省和本办法", "另有规定", .alternative⟩
theorem rule_c6156c519629_6 (e : Evidence) :
    review check_c6156c519629_6 e = .refer ↔ directs check_c6156c519629_6 e :=
  refer_iff check_c6156c519629_6 e
example : tests check_c6156c519629_6 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十一条（节选）　机动车不得在非机动车道内行驶、停放，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c6156c519629_31 : Rule := ⟨"机动车不得在非机动车道内行驶、停放，", "法律、法规", "另有规定", .alternative⟩
theorem rule_c6156c519629_31 (e : Evidence) :
    review check_c6156c519629_31 e = .refer ↔ directs check_c6156c519629_31 e :=
  refer_iff check_c6156c519629_31 e
example : tests check_c6156c519629_31 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二条（节选）　革命历史文化涉及的英雄烈士纪念设施、文物等保护和管理，相关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_b695aa2c037e_2 : Rule := ⟨"革命历史文化涉及的英雄烈士纪念设施、文物等保护和管理，", "相关法律、法规", "已有规定", .existing⟩
theorem rule_b695aa2c037e_2 (e : Evidence) :
    review check_b695aa2c037e_2 e = .refer ↔ directs check_b695aa2c037e_2 e :=
  refer_iff check_b695aa2c037e_2 e
example : tests check_b695aa2c037e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b695aa2c037e_25 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_b695aa2c037e_25 (e : Evidence) :
    review check_b695aa2c037e_25 e = .refer ↔ directs check_b695aa2c037e_25 e :=
  refer_iff check_b695aa2c037e_25 e
example : tests check_b695aa2c037e_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
