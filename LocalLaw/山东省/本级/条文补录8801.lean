import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第七条（节选）　工会应当帮助、指导劳动者与用人单位依法订立和履行劳动合同，并与用人单位建立集体协商机制，
明示并列义务同案核对
-/
def check_7912c8cb29ce_7 : Rule :=
  ⟨"工会应当", "帮助、指导劳动者与用人单位依法订立和履行劳动合同", "与用人单位建立集体协商机制"⟩
theorem rule_7912c8cb29ce_7 (e : Evidence) :
    review check_7912c8cb29ce_7 e = .both ↔ e.scope = .yes ∧ e.record check_7912c8cb29ce_7.first = .yes ∧
    e.record check_7912c8cb29ce_7.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_7912c8cb29ce_7 e
example : tests check_7912c8cb29ce_7 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第十二条（节选）　残疾未成年人、孤独症未成年人的父母或者其他监护人应当根据残疾未成年人、孤独症未成年人的生理、心理、智力发展状况和个性特点履行监护职责，并为其接受教育和康复训练提供支持。
明示并列义务同案核对
-/
def check_bb709dcc5de3_12 : Rule :=
  ⟨"残疾未成年人、孤独症未成年人的父母或者其他监护人应当", "根据残疾未成年人、孤独症未成年人的生理、心理、智力发展状况和个性特点履行监护职责", "为其接受教育和康复训练提供支持"⟩
theorem rule_bb709dcc5de3_12 (e : Evidence) :
    review check_bb709dcc5de3_12 e = .both ↔ e.scope = .yes ∧ e.record check_bb709dcc5de3_12.first = .yes ∧
    e.record check_bb709dcc5de3_12.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_bb709dcc5de3_12 e
example : tests check_bb709dcc5de3_12 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二十五条（节选）　从事地下挖掘或者采用定向钻、顶管等方式进行施工作业的单位，应当事先向管道保护主管部门查询作业区域的管道数据资料，并进行现场确认，
明示并列义务同案核对
-/
def check_f8adb0b432aa_25 : Rule :=
  ⟨"从事地下挖掘或者采用定向钻、顶管等方式进行施工作业的单位，应当", "事先向管道保护主管部门查询作业区域的管道数据资料", "进行现场确认"⟩
theorem rule_f8adb0b432aa_25 (e : Evidence) :
    review check_f8adb0b432aa_25 e = .both ↔ e.scope = .yes ∧ e.record check_f8adb0b432aa_25.first = .yes ∧
    e.record check_f8adb0b432aa_25.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f8adb0b432aa_25 e
example : tests check_f8adb0b432aa_25 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
