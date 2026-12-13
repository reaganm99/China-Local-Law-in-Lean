import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第三十条（节选）　自治区自治条例和单行条例案的提出、审议、表决程序及其他相关事项，依照本章、第五章和第八章的有关规定执行。
按明文援引核对办理
-/
def check_a43a4efdddf9_30 : Rule :=
  ⟨"自治区自治条例和单行条例案的提出、审议、表决程序及其他相关事项，", "依照", "本章、第五章和第八章的有关规定", "执行", .direct⟩
theorem rule_a43a4efdddf9_30 (e : Evidence) :
    review check_a43a4efdddf9_30 e = success check_a43a4efdddf9_30.mode ↔
    e.scope check_a43a4efdddf9_30.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a43a4efdddf9_30.authority = .yes ∧ e.version check_a43a4efdddf9_30.authority = .yes ∧
    route check_a43a4efdddf9_30 e = .yes ∧ e.performed check_a43a4efdddf9_30.act = .yes ∧
    e.conformity check_a43a4efdddf9_30.authority check_a43a4efdddf9_30.act = .yes :=
  success_iff check_a43a4efdddf9_30 e
example : tests check_a43a4efdddf9_30 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二条（节选）　自治区人民代表大会行使宪法和法律规定的本级地方国家权力机关的职权，同时依照宪法和法律的规定行使自治权。
按明文援引核对办理
-/
def check_f8fbae7d799a_2 : Rule :=
  ⟨"自治区人民代表大会行使宪法和法律规定的本级地方国家权力机关的职权，同时", "依照", "宪法和法律的规定", "行使自治权", .direct⟩
theorem rule_f8fbae7d799a_2 (e : Evidence) :
    review check_f8fbae7d799a_2 e = success check_f8fbae7d799a_2.mode ↔
    e.scope check_f8fbae7d799a_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f8fbae7d799a_2.authority = .yes ∧ e.version check_f8fbae7d799a_2.authority = .yes ∧
    route check_f8fbae7d799a_2 e = .yes ∧ e.performed check_f8fbae7d799a_2.act = .yes ∧
    e.conformity check_f8fbae7d799a_2.authority check_f8fbae7d799a_2.act = .yes :=
  success_iff check_f8fbae7d799a_2 e
example : tests check_f8fbae7d799a_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十八条（节选）　自治区国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_f8fbae7d799a_38 : Rule :=
  ⟨"自治区国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_f8fbae7d799a_38 (e : Evidence) :
    review check_f8fbae7d799a_38 e = success check_f8fbae7d799a_38.mode ↔
    e.scope check_f8fbae7d799a_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f8fbae7d799a_38.authority = .yes ∧ e.version check_f8fbae7d799a_38.authority = .yes ∧
    route check_f8fbae7d799a_38 e = .yes ∧ e.performed check_f8fbae7d799a_38.act = .yes ∧
    e.conformity check_f8fbae7d799a_38.authority check_f8fbae7d799a_38.act = .yes :=
  success_iff check_f8fbae7d799a_38 e
example : tests check_f8fbae7d799a_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第九条（节选）　自治区人民政府相关部门应当根据自治区有关规定将其行使的行政管理权限下放开发区管委会行使。
按明文援引核对办理
-/
def check_8dbf4e1cf7ea_9 : Rule :=
  ⟨"自治区人民政府相关部门应当", "根据", "自治区有关规定", "将其行使的行政管理权限下放开发区管委会行使", .direct⟩
theorem rule_8dbf4e1cf7ea_9 (e : Evidence) :
    review check_8dbf4e1cf7ea_9 e = success check_8dbf4e1cf7ea_9.mode ↔
    e.scope check_8dbf4e1cf7ea_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8dbf4e1cf7ea_9.authority = .yes ∧ e.version check_8dbf4e1cf7ea_9.authority = .yes ∧
    route check_8dbf4e1cf7ea_9 e = .yes ∧ e.performed check_8dbf4e1cf7ea_9.act = .yes ∧
    e.conformity check_8dbf4e1cf7ea_9.authority check_8dbf4e1cf7ea_9.act = .yes :=
  success_iff check_8dbf4e1cf7ea_9 e
example : tests check_8dbf4e1cf7ea_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
