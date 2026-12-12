import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十三条（节选）　保护管理责任人承担维修费用确有困难的，可以提出申请，经县级人民政府住房和城乡建设主管部门审核并报本级人民政府批准后，从历史建筑保护经费中给予补助。
许可条件与完整事项
-/
def check_1df13cb0f7ea_23 : Rule := ⟨.may, some "保护管理责任人承担维修费用确有困难的", none, .none, "提出申请，经县级人民政府住房和城乡建设主管部门审核并报本级人民政府批准后，从历史建筑保护经费中给予补助"⟩
theorem rule_1df13cb0f7ea_23 (e : Evidence) :
    review check_1df13cb0f7ea_23 e = .allowed ↔ established check_1df13cb0f7ea_23 e :=
  established_iff check_1df13cb0f7ea_23 e
example : tests check_1df13cb0f7ea_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第六十条（节选）　县级以上人民政府城市管理主管部门可以配置城市管理执法协管人员，配合执法人员从事执法辅助事务。
许可条件与完整事项
-/
def check_b173d151d448_60 : Rule := ⟨.may, none, some "县级以上人民政府城市管理主管部门", .none, "配置城市管理执法协管人员，配合执法人员从事执法辅助事务"⟩
theorem rule_b173d151d448_60 (e : Evidence) :
    review check_b173d151d448_60 e = .allowed ↔ established check_b173d151d448_60 e :=
  established_iff check_b173d151d448_60 e
example : tests check_b173d151d448_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第八条（节选）　市、县（市、区）人民政府可以按照国家、省有关规定，对在弋阳腔保护传承工作中做出显著成绩的单位和个人给予表扬、奖励。
许可条件与依据
-/
def check_40f0c8934f18_8 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .basis "按照国家、省有关规定", "对在弋阳腔保护传承工作中做出显著成绩的单位和个人给予表扬、奖励"⟩
theorem rule_40f0c8934f18_8 (e : Evidence) :
    review check_40f0c8934f18_8 e = .allowed ↔ established check_40f0c8934f18_8 e :=
  established_iff check_40f0c8934f18_8 e
example : tests check_40f0c8934f18_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
