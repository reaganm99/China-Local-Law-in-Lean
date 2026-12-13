import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十四条（节选）　因服务对象不提供必要信息、无法联系、无正当理由拒不配合导致无法办理的诉求事项，承办单位应当向12345热线管理机构提供证明材料后终止办理。
向字限定与同案行为核对
-/
def check_59eb8441898c_24 : Rule :=
  ⟨"因服务对象不提供必要信息、无法联系、无正当理由拒不配合导致无法办理的诉求事项，承办单位", false, .toward, "12345热线管理机构", "提供", "证明材料后终止办理"⟩
theorem rule_59eb8441898c_24 (e : Evidence) :
    review check_59eb8441898c_24 e = .matched ↔ confirmed check_59eb8441898c_24 e :=
  matched_iff check_59eb8441898c_24 e
example : tests check_59eb8441898c_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第八条（节选）　历史文化街区保护主管部门应当将保护责任告知保护责任人。
将字限定与同案行为核对
-/
def check_32044757cabb_8 : Rule :=
  ⟨"历史文化街区保护主管部门", false, .object, "保护责任", "告知", "保护责任人"⟩
theorem rule_32044757cabb_8 (e : Evidence) :
    review check_32044757cabb_8 e = .matched ↔ confirmed check_32044757cabb_8 e :=
  matched_iff check_32044757cabb_8 e
example : tests check_32044757cabb_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十六条（节选）　历史文化街区自批准公布之日起，所在地的县（市、区）人民政府应当在一年内编制完成历史文化街区保护规划。
在字限定与同案行为核对
-/
def check_32044757cabb_16 : Rule :=
  ⟨"历史文化街区自批准公布之日起，所在地的县（市、区）人民政府", false, .setting, "一年内", "编制", "完成历史文化街区保护规划"⟩
theorem rule_32044757cabb_16 (e : Evidence) :
    review check_32044757cabb_16 e = .matched ↔ confirmed check_32044757cabb_16 e :=
  matched_iff check_32044757cabb_16 e
example : tests check_32044757cabb_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第二十一条（节选）　产生厨余垃圾的单位、家庭和个人应当将反餐饮浪费理念纳入食品采买、加工、制作、服务的全过程，
将字限定与同案行为核对
-/
def check_c455d5cc0af8_21 : Rule :=
  ⟨"产生厨余垃圾的单位、家庭和个人", false, .object, "反餐饮浪费理念", "纳入", "食品采买、加工、制作、服务的全过程"⟩
theorem rule_c455d5cc0af8_21 (e : Evidence) :
    review check_c455d5cc0af8_21 e = .matched ↔ confirmed check_c455d5cc0af8_21 e :=
  matched_iff check_c455d5cc0af8_21 e
example : tests check_c455d5cc0af8_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第六十四条（节选）　市人民代表大会常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_3ecba978946f_64 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_3ecba978946f_64 (e : Evidence) :
    review check_3ecba978946f_64 e = .matched ↔ confirmed check_3ecba978946f_64 e :=
  matched_iff check_3ecba978946f_64 e
example : tests check_3ecba978946f_64 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
