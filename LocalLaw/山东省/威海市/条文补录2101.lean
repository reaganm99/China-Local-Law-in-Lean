import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第十二条（节选）　市人民政府可以对列入保护名录的非国有历史建筑的修缮和维护，给予资金补助和技术支持。
许可条件与完整事项
-/
def check_c4c35e0d212c_12 : Rule := ⟨.may, none, some "市人民政府", .none, "对列入保护名录的非国有历史建筑的修缮和维护，给予资金补助和技术支持"⟩
theorem rule_c4c35e0d212c_12 (e : Evidence) :
    review check_c4c35e0d212c_12 e = .allowed ↔ established check_c4c35e0d212c_12 e :=
  established_iff check_c4c35e0d212c_12 e
example : tests check_c4c35e0d212c_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第十九条（节选）　刘公岛管理机构可以根据景区规划、保护需求和环境承载能力，对岛上车辆实行限区域、限时段、限速度管理。
许可条件与依据
-/
def check_c4c35e0d212c_19 : Rule := ⟨.may, none, some "刘公岛管理机构", .basis "根据景区规划、保护需求和环境承载能力", "对岛上车辆实行限区域、限时段、限速度管理"⟩
theorem rule_c4c35e0d212c_19 (e : Evidence) :
    review check_c4c35e0d212c_19 e = .allowed ↔ established check_c4c35e0d212c_19 e :=
  established_iff check_c4c35e0d212c_19 e
example : tests check_c4c35e0d212c_19 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_8dabf71afec6_34 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_8dabf71afec6_34 (e : Evidence) :
    review check_8dabf71afec6_34 e = .allowed ↔ established check_8dabf71afec6_34 e :=
  established_iff check_8dabf71afec6_34 e
example : tests check_8dabf71afec6_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第七十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区市人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_8dabf71afec6_71 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区市人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_8dabf71afec6_71 (e : Evidence) :
    review check_8dabf71afec6_71 e = .allowed ↔ established check_8dabf71afec6_71 e :=
  established_iff check_8dabf71afec6_71 e
example : tests check_8dabf71afec6_71 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第五十六条（节选）　市、区（县级市）人民政府有关部门可以聘请文明行为协管员、监督员，协助做好文明行为宣传教育和公共秩序维护等工作。
许可条件与完整事项
-/
def check_7605d4e0e6dc_56 : Rule := ⟨.may, none, some "市、区（县级市）人民政府有关部门", .none, "聘请文明行为协管员、监督员，协助做好文明行为宣传教育和公共秩序维护等工作"⟩
theorem rule_7605d4e0e6dc_56 (e : Evidence) :
    review check_7605d4e0e6dc_56 e = .allowed ↔ established check_7605d4e0e6dc_56 e :=
  established_iff check_7605d4e0e6dc_56 e
example : tests check_7605d4e0e6dc_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第十三条（节选）　区（县级市）人民政府可以根据森林防火需要，将森林高火险区中的特定区域划定为常年森林防火区，并向社会公布。
许可条件与依据
-/
def check_58940e2b3e6b_13 : Rule := ⟨.may, none, some "区（县级市）人民政府", .basis "根据森林防火需要", "将森林高火险区中的特定区域划定为常年森林防火区，并向社会公布"⟩
theorem rule_58940e2b3e6b_13 (e : Evidence) :
    review check_58940e2b3e6b_13 e = .allowed ↔ established check_58940e2b3e6b_13 e :=
  established_iff check_58940e2b3e6b_13 e
example : tests check_58940e2b3e6b_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
