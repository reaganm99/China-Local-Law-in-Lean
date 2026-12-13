import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第十七条（节选）　支持依法成立的大数据行业组织依照法律、法规和章程的规定，制定行业安全规范和服务标准，对其会员的大数据安全行为进行自律管理，组织开展大数据安全教育、业务培训，推进大数据安全合作、交流，提高大数据安全管理水平和从业人员素质。
按明文援引核对办理
-/
def check_ff4c707c008f_17 : Rule :=
  ⟨"支持依法成立的大数据行业组织", "依照", "法律、法规和章程的规定", "制定行业安全规范和服务标准，对其会员的大数据安全行为进行自律管理，组织开展大数据安全教育、业务培训，推进大数据安全合作、交流，提高大数据安全管理水平和从业人员素质", .direct⟩
theorem rule_ff4c707c008f_17 (e : Evidence) :
    review check_ff4c707c008f_17 e = success check_ff4c707c008f_17.mode ↔
    e.scope check_ff4c707c008f_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ff4c707c008f_17.authority = .yes ∧ e.version check_ff4c707c008f_17.authority = .yes ∧
    route check_ff4c707c008f_17 e = .yes ∧ e.performed check_ff4c707c008f_17.act = .yes ∧
    e.conformity check_ff4c707c008f_17.authority check_ff4c707c008f_17.act = .yes :=
  success_iff check_ff4c707c008f_17 e
example : tests check_ff4c707c008f_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第十四条（节选）　非政府部门投资建设的市政设施，由所有权人按照本办法的规定，负责养护、维修，确保该市政设施完好、安全，并且接受市政设施管理部门的监督、检查。
按明文援引核对办理
-/
def check_4af20b95db40_14 : Rule :=
  ⟨"非政府部门投资建设的市政设施，由所有权人", "按照", "本办法的规定", "负责养护、维修，确保该市政设施完好、安全，并且接受市政设施管理部门的监督、检查", .direct⟩
theorem rule_4af20b95db40_14 (e : Evidence) :
    review check_4af20b95db40_14 e = success check_4af20b95db40_14.mode ↔
    e.scope check_4af20b95db40_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4af20b95db40_14.authority = .yes ∧ e.version check_4af20b95db40_14.authority = .yes ∧
    route check_4af20b95db40_14 e = .yes ∧ e.performed check_4af20b95db40_14.act = .yes ∧
    e.conformity check_4af20b95db40_14.authority check_4af20b95db40_14.act = .yes :=
  success_iff check_4af20b95db40_14 e
example : tests check_4af20b95db40_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十二条（节选）　业主大会决定划转自管维修资金的，应当按照前款规定在专户管理银行开立维修资金专户。
按明文援引核对办理
-/
def check_cc57744a5e67_12 : Rule :=
  ⟨"业主大会决定划转自管维修资金的，应当", "按照", "前款规定", "在专户管理银行开立维修资金专户", .direct⟩
theorem rule_cc57744a5e67_12 (e : Evidence) :
    review check_cc57744a5e67_12 e = success check_cc57744a5e67_12.mode ↔
    e.scope check_cc57744a5e67_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_cc57744a5e67_12.authority = .yes ∧ e.version check_cc57744a5e67_12.authority = .yes ∧
    route check_cc57744a5e67_12 e = .yes ∧ e.performed check_cc57744a5e67_12.act = .yes ∧
    e.conformity check_cc57744a5e67_12.authority check_cc57744a5e67_12.act = .yes :=
  success_iff check_cc57744a5e67_12 e
example : tests check_cc57744a5e67_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十三条（节选）　依法实行破产的国有企业，其档案处置按照前款的规定办理。
按明文援引核对办理
-/
def check_aeb66d2ed47f_13 : Rule :=
  ⟨"依法实行破产的国有企业，其档案处置", "按照", "前款的规定", "办理", .direct⟩
theorem rule_aeb66d2ed47f_13 (e : Evidence) :
    review check_aeb66d2ed47f_13 e = success check_aeb66d2ed47f_13.mode ↔
    e.scope check_aeb66d2ed47f_13.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_aeb66d2ed47f_13.authority = .yes ∧ e.version check_aeb66d2ed47f_13.authority = .yes ∧
    route check_aeb66d2ed47f_13 e = .yes ∧ e.performed check_aeb66d2ed47f_13.act = .yes ∧
    e.conformity check_aeb66d2ed47f_13.authority check_aeb66d2ed47f_13.act = .yes :=
  success_iff check_aeb66d2ed47f_13 e
example : tests check_aeb66d2ed47f_13 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第二十八条（节选）　因前款事由砍伐树木的，应当在24小时内报告园林绿化主管部门，并按照规定补办砍伐手续。
按明文援引核对办理
-/
def check_43158a6b936e_28 : Rule :=
  ⟨"因前款事由砍伐树木的，应当在24小时内报告园林绿化主管部门，并", "按照", "规定", "补办砍伐手续", .direct⟩
theorem rule_43158a6b936e_28 (e : Evidence) :
    review check_43158a6b936e_28 e = success check_43158a6b936e_28.mode ↔
    e.scope check_43158a6b936e_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_43158a6b936e_28.authority = .yes ∧ e.version check_43158a6b936e_28.authority = .yes ∧
    route check_43158a6b936e_28 e = .yes ∧ e.performed check_43158a6b936e_28.act = .yes ∧
    e.conformity check_43158a6b936e_28.authority check_43158a6b936e_28.act = .yes :=
  success_iff check_43158a6b936e_28 e
example : tests check_43158a6b936e_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第六条（节选）　街道办事处的设立、撤销、更名、驻地迁移、管辖范围的确定和变更，由所在地县级人民政府依照法律、行政法规和国家有关规定报请批准。
按明文援引核对办理
-/
def check_84d00649208b_6 : Rule :=
  ⟨"街道办事处的设立、撤销、更名、驻地迁移、管辖范围的确定和变更，由所在地县级人民政府", "依照", "法律、行政法规和国家有关规定", "报请批准", .direct⟩
theorem rule_84d00649208b_6 (e : Evidence) :
    review check_84d00649208b_6 e = success check_84d00649208b_6.mode ↔
    e.scope check_84d00649208b_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_84d00649208b_6.authority = .yes ∧ e.version check_84d00649208b_6.authority = .yes ∧
    route check_84d00649208b_6 e = .yes ∧ e.performed check_84d00649208b_6.act = .yes ∧
    e.conformity check_84d00649208b_6.authority check_84d00649208b_6.act = .yes :=
  success_iff check_84d00649208b_6 e
example : tests check_84d00649208b_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第三十四条（节选）　阿哈水库补水通道参照本条例关于阿哈水库支流的规定进行保护管理。
按参照援引核对办理
-/
def check_97601d8be6a2_34 : Rule :=
  ⟨"阿哈水库补水通道", "参照", "本条例关于阿哈水库支流的规定", "进行保护管理", .analogous⟩
theorem rule_97601d8be6a2_34 (e : Evidence) :
    review check_97601d8be6a2_34 e = success check_97601d8be6a2_34.mode ↔
    e.scope check_97601d8be6a2_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_97601d8be6a2_34.authority = .yes ∧ e.version check_97601d8be6a2_34.authority = .yes ∧
    route check_97601d8be6a2_34 e = .yes ∧ e.performed check_97601d8be6a2_34.act = .yes ∧
    e.conformity check_97601d8be6a2_34.authority check_97601d8be6a2_34.act = .yes :=
  success_iff check_97601d8be6a2_34 e
example : tests check_97601d8be6a2_34 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十七条（节选）　国家对综保区创新试点业务的政策发生调整，或者其他区域改革试点的政策措施经批准适用综保区的，按照规定执行。
按明文援引核对办理
-/
def check_61a23c41406f_17 : Rule :=
  ⟨"国家对综保区创新试点业务的政策发生调整，或者其他区域改革试点的政策措施经批准适用综保区的，", "按照", "规定", "执行", .direct⟩
theorem rule_61a23c41406f_17 (e : Evidence) :
    review check_61a23c41406f_17 e = success check_61a23c41406f_17.mode ↔
    e.scope check_61a23c41406f_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61a23c41406f_17.authority = .yes ∧ e.version check_61a23c41406f_17.authority = .yes ∧
    route check_61a23c41406f_17 e = .yes ∧ e.performed check_61a23c41406f_17.act = .yes ∧
    e.conformity check_61a23c41406f_17.authority check_61a23c41406f_17.act = .yes :=
  success_iff check_61a23c41406f_17 e
example : tests check_61a23c41406f_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
