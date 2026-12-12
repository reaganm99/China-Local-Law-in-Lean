import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第十九条（节选）　因国家利益、社会公共利益依法需要改变政策承诺和合同约定的，各级人民政府和有关部门应当依照法定权限和程序进行，
明示办理权限和程序核对
-/
def check_b0874dab98fa_19 : Rule :=
  ⟨"因国家利益、社会公共利益依法需要改变政策承诺和合同约定的，各级人民政府和有关部门应当", false, "依照法定权限和程序", "进行", .power, true⟩
theorem rule_b0874dab98fa_19 (e : Evidence) :
    review check_b0874dab98fa_19 e = .met ↔ observed check_b0874dab98fa_19 e :=
  met_iff check_b0874dab98fa_19 e
example : tests check_b0874dab98fa_19 =
    [.met, .deviation, .pending, .processIssue, .pending, .bothIssues, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第五条（节选）　县级以上人民政府发展改革、财政、自然资源、市场监管等部门，应当按照职责依法做好房屋征收与补偿相关工作。
明示办理依据核对
-/
def check_4379b9a28128_5 : Rule :=
  ⟨"县级以上人民政府发展改革、财政、自然资源、市场监管等部门，应当", false, "按照职责", "依法做好房屋征收与补偿相关工作", .division, false⟩
theorem rule_4379b9a28128_5 (e : Evidence) :
    review check_4379b9a28128_5 e = .met ↔ observed check_4379b9a28128_5 e :=
  met_iff check_4379b9a28128_5 e
example : tests check_4379b9a28128_5 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第二十条（节选）　水利工程所有者、经营者或者管理单位应当按照规定制定应急预案，
明示办理依据核对
-/
def check_a5ccae2ed23d_20 : Rule :=
  ⟨"水利工程所有者、经营者或者管理单位应当", false, "按照规定", "制定应急预案", .rules, false⟩
theorem rule_a5ccae2ed23d_20 (e : Evidence) :
    review check_a5ccae2ed23d_20 e = .met ↔ observed check_a5ccae2ed23d_20 e :=
  met_iff check_a5ccae2ed23d_20 e
example : tests check_a5ccae2ed23d_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第四十九条（节选）　排放污染物的企业事业单位和其他生产经营者，应当按照规定设置规范化排污口，
明示办理依据核对
-/
def check_d11045ed66cf_49 : Rule :=
  ⟨"排放污染物的企业事业单位和其他生产经营者，应当", false, "按照规定", "设置规范化排污口", .rules, false⟩
theorem rule_d11045ed66cf_49 (e : Evidence) :
    review check_d11045ed66cf_49 e = .met ↔ observed check_d11045ed66cf_49 e :=
  met_iff check_d11045ed66cf_49 e
example : tests check_d11045ed66cf_49 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十九条（节选）　电信设施建设单位应当按照规定，向民用建筑物产权人或者使用人支付使用费。
明示办理依据核对
-/
def check_78c568db1442_19 : Rule :=
  ⟨"电信设施建设单位应当", false, "按照规定", "向民用建筑物产权人或者使用人支付使用费", .rules, false⟩
theorem rule_78c568db1442_19 (e : Evidence) :
    review check_78c568db1442_19 e = .met ↔ observed check_78c568db1442_19 e :=
  met_iff check_78c568db1442_19 e
example : tests check_78c568db1442_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
