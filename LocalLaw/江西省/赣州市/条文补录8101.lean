import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十五条（节选）　市、县级人民政府文物主管部门应当对纳入保护名录的赣南客家围屋进行监督检查，
对字限定与同案行为核对
-/
def check_c6344acd3aa4_35 : Rule :=
  ⟨"市、县级人民政府文物主管部门", false, .regarding, "纳入保护名录的赣南客家围屋", "进行", "监督检查"⟩
theorem rule_c6344acd3aa4_35 (e : Evidence) :
    review check_c6344acd3aa4_35 e = .matched ↔ confirmed check_c6344acd3aa4_35 e :=
  matched_iff check_c6344acd3aa4_35 e
example : tests check_c6344acd3aa4_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第十二条（节选）　供水、供电、供气、邮政、通信、广播电视、公共交通等单位，应当在各自经营服务范围内提供公共服务，
在字限定与同案行为核对
-/
def check_cbe634df6daf_12 : Rule :=
  ⟨"供水、供电、供气、邮政、通信、广播电视、公共交通等单位，", false, .setting, "各自经营服务范围内", "提供", "公共服务"⟩
theorem rule_cbe634df6daf_12 (e : Evidence) :
    review check_cbe634df6daf_12 e = .matched ↔ confirmed check_cbe634df6daf_12 e :=
  matched_iff check_cbe634df6daf_12 e
example : tests check_cbe634df6daf_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第七条（节选）　立法规划项目库应当在新一届市人民代表大会常务委员会产生后六个月内编制完成，
在字限定与同案行为核对
-/
def check_b2672f70f034_7 : Rule :=
  ⟨"立法规划项目库", false, .setting, "新一届市人民代表大会常务委员会产生后六个月内", "编制", "完成"⟩
theorem rule_b2672f70f034_7 (e : Evidence) :
    review check_b2672f70f034_7 e = .matched ↔ confirmed check_b2672f70f034_7 e :=
  matched_iff check_b2672f70f034_7 e
example : tests check_b2672f70f034_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十五条（节选）　起草法规案，一般应当对制定法规的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，
对字限定与同案行为核对
-/
def check_b2672f70f034_15 : Rule :=
  ⟨"起草法规案，一般", false, .regarding, "制定法规的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等", "作出", "规定"⟩
theorem rule_b2672f70f034_15 (e : Evidence) :
    review check_b2672f70f034_15 e = .matched ↔ confirmed check_b2672f70f034_15 e :=
  matched_iff check_b2672f70f034_15 e
example : tests check_b2672f70f034_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第五十八条（节选）　常务委员会法制工作机构可以对具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_b2672f70f034_58 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_b2672f70f034_58 (e : Evidence) :
    review check_b2672f70f034_58 e = .matched ↔ confirmed check_b2672f70f034_58 e :=
  matched_iff check_b2672f70f034_58 e
example : tests check_b2672f70f034_58 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
