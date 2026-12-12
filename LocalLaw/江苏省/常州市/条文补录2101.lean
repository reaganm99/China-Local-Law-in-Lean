import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第六十一条（节选）　市、县级市（区）人民代表大会常务委员会可以通过听取专项工作报告、执法检查、规范性文件备案审查、询问、质询、组织代表视察等方式，对优化营商环境工作进行监督。
许可条件与方式
-/
def check_1b1079f1390b_61 : Rule := ⟨.may, none, some "市、县级市（区）人民代表大会常务委员会", .method "通过听取专项工作报告、执法检查、规范性文件备案审查、询问、质询、组织代表视察等方式", "对优化营商环境工作进行监督"⟩
theorem rule_1b1079f1390b_61 (e : Evidence) :
    review check_1b1079f1390b_61 e = .allowed ↔ established check_1b1079f1390b_61 e :=
  established_iff check_1b1079f1390b_61 e
example : tests check_1b1079f1390b_61 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十六条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_35f278c2ae71_26 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_35f278c2ae71_26 (e : Evidence) :
    review check_35f278c2ae71_26 e = .allowed ↔ established check_35f278c2ae71_26 e :=
  established_iff check_35f278c2ae71_26 e
example : tests check_35f278c2ae71_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十八条（节选）　市、辖市（区）人民政府可以通过购买服务、设立片区保护管理组织等方式，对历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑等实施日常保护和管理。
许可条件与方式
-/
def check_b939f66f4944_28 : Rule := ⟨.may, none, some "市、辖市（区）人民政府", .method "通过购买服务、设立片区保护管理组织等方式", "对历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑等实施日常保护和管理"⟩
theorem rule_b939f66f4944_28 (e : Evidence) :
    review check_b939f66f4944_28 e = .allowed ↔ established check_b939f66f4944_28 e :=
  established_iff check_b939f66f4944_28 e
example : tests check_b939f66f4944_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十八条（节选）　涉及多部门执法的，可以建立执法联动机制，开展联合执法。
许可条件与完整事项
-/
def check_7972025b1b45_18 : Rule := ⟨.may, some "涉及多部门执法的", none, .none, "建立执法联动机制，开展联合执法"⟩
theorem rule_7972025b1b45_18 (e : Evidence) :
    review check_7972025b1b45_18 e = .allowed ↔ established check_7972025b1b45_18 e :=
  established_iff check_7972025b1b45_18 e
example : tests check_7972025b1b45_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第二十六条（节选）　天宁区人民政府和焦溪古镇所在地镇人民政府可以通过就业指导、技能培训、租金减免和经费补助等方式，鼓励当地居民在古镇继续居住、就业和创业，延续古镇的传统文化生活业态。
许可条件与方式
-/
def check_26eddc1a7457_26 : Rule := ⟨.may, none, some "天宁区人民政府和焦溪古镇所在地镇人民政府", .method "通过就业指导、技能培训、租金减免和经费补助等方式", "鼓励当地居民在古镇继续居住、就业和创业，延续古镇的传统文化生活业态"⟩
theorem rule_26eddc1a7457_26 (e : Evidence) :
    review check_26eddc1a7457_26 e = .allowed ↔ established check_26eddc1a7457_26 e :=
  established_iff check_26eddc1a7457_26 e
example : tests check_26eddc1a7457_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十一条（节选）　县级市（区）人民政府可以根据本地生活垃圾分类管理实际情况，决定实行生活垃圾定时定点分类投放的区域。
许可条件与依据
-/
def check_677d81819e91_21 : Rule := ⟨.may, none, some "县级市（区）人民政府", .basis "根据本地生活垃圾分类管理实际情况", "决定实行生活垃圾定时定点分类投放的区域"⟩
theorem rule_677d81819e91_21 (e : Evidence) :
    review check_677d81819e91_21 e = .allowed ↔ established check_677d81819e91_21 e :=
  established_iff check_677d81819e91_21 e
example : tests check_677d81819e91_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
