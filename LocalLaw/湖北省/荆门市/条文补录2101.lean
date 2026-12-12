import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以根据区域、流域协调发展的需要，建立健全协同立法工作机制，协同制定地方性法规，在有关区域、流域内实施。
许可条件与依据
-/
def check_fcaf3647d60e_7 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", .basis "根据区域、流域协调发展的需要", "建立健全协同立法工作机制，协同制定地方性法规，在有关区域、流域内实施"⟩
theorem rule_fcaf3647d60e_7 (e : Evidence) :
    review check_fcaf3647d60e_7 e = .allowed ↔ established check_fcaf3647d60e_7 e :=
  established_iff check_fcaf3647d60e_7 e
example : tests check_fcaf3647d60e_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第十八条（节选）　专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_fcaf3647d60e_18 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_fcaf3647d60e_18 (e : Evidence) :
    review check_fcaf3647d60e_18 e = .allowed ↔ established check_fcaf3647d60e_18 e :=
  established_iff check_fcaf3647d60e_18 e
example : tests check_fcaf3647d60e_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第三十五条（节选）　有关专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员、常务委员会有关工作机构的人员、人民代表大会代表等列席会议，发表意见。
许可条件与完整事项
-/
def check_fcaf3647d60e_35 : Rule := ⟨.may, some "有关专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员、常务委员会有关工作机构的人员、人民代表大会代表等列席会议，发表意见"⟩
theorem rule_fcaf3647d60e_35 (e : Evidence) :
    review check_fcaf3647d60e_35 e = .allowed ↔ established check_fcaf3647d60e_35 e :=
  established_iff check_fcaf3647d60e_35 e
example : tests check_fcaf3647d60e_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五十一条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县级人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_fcaf3647d60e_51 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会以及县级人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_fcaf3647d60e_51 (e : Evidence) :
    review check_fcaf3647d60e_51 e = .allowed ↔ established check_fcaf3647d60e_51 e :=
  established_iff check_fcaf3647d60e_51 e
example : tests check_fcaf3647d60e_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第四十六条（节选）　县级以上人大常委会可以通过听取和审议专项工作报告、开展执法检查、组织人大代表视察等方式，加强对本行政区域内的文明行为促进工作的监督。
许可条件与方式
-/
def check_9d27e3a0d5f8_46 : Rule := ⟨.may, none, some "县级以上人大常委会", .method "通过听取和审议专项工作报告、开展执法检查、组织人大代表视察等方式", "加强对本行政区域内的文明行为促进工作的监督"⟩
theorem rule_9d27e3a0d5f8_46 (e : Evidence) :
    review check_9d27e3a0d5f8_46 e = .allowed ↔ established check_9d27e3a0d5f8_46 e :=
  established_iff check_9d27e3a0d5f8_46 e
example : tests check_9d27e3a0d5f8_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第二十六条（节选）　县级以上人民政府可以组织集中采购既有住宅加装电梯的工程设计、土建施工、工程监理、电梯安装、使用管理和维护保养等服务，推行成片加装和统一维护保养，降低建设和运行维护成本。
许可条件与完整事项
-/
def check_4f107cc1857d_26 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "组织集中采购既有住宅加装电梯的工程设计、土建施工、工程监理、电梯安装、使用管理和维护保养等服务，推行成片加装和统一维护保养，降低建设和运行维护成本"⟩
theorem rule_4f107cc1857d_26 (e : Evidence) :
    review check_4f107cc1857d_26 e = .allowed ↔ established check_4f107cc1857d_26 e :=
  established_iff check_4f107cc1857d_26 e
example : tests check_4f107cc1857d_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
