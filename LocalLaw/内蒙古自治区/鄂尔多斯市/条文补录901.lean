import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第六十八条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者其中的有关规定进行立法后评估。
主体许可行为
-/
def check_9a8ce6c14dde_68 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者其中的有关规定进行立法后评估"⟩
theorem rule_9a8ce6c14dde_68 (x : Request) :
    basis check_9a8ce6c14dde_68 x = .allowed ↔ established check_9a8ce6c14dde_68 x :=
  basis_iff check_9a8ce6c14dde_68 x
example : tests check_9a8ce6c14dde_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
原文节选
第七条（节选）　任何单位和个人有权对违反停车场规划、建设、使用和管理规定的行为进行投诉举报。
主体权利行使
-/
def check_445459cded0a_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反停车场规划、建设、使用和管理规定的行为进行投诉举报"⟩
theorem rule_445459cded0a_7 (x : Request) :
    basis check_445459cded0a_7 x = .entitled ↔ established check_445459cded0a_7 x :=
  basis_iff check_445459cded0a_7 x
example : tests check_445459cded0a_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第七条（节选）　任何组织和个人发现有违法养犬行为的，可以通过12345政务服务便民热线、110报警电话等途径进行举报或者投诉。
条件许可行为
-/
def check_aa6199ec458d_7 : Rule := ⟨.may, some "任何组织和个人发现有违法养犬行为的", none, "通过12345政务服务便民热线、110报警电话等途径进行举报或者投诉"⟩
theorem rule_aa6199ec458d_7 (x : Request) :
    basis check_aa6199ec458d_7 x = .allowed ↔ established check_aa6199ec458d_7 x :=
  basis_iff check_aa6199ec458d_7 x
example : tests check_aa6199ec458d_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第八条（节选）　公民、法人和其他组织有权对污染大气环境的行为和大气污染监督管理部门及其工作人员不依法履行职责的行为进行举报。
主体权利行使
-/
def check_b092dfed780c_8 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对污染大气环境的行为和大气污染监督管理部门及其工作人员不依法履行职责的行为进行举报"⟩
theorem rule_b092dfed780c_8 (x : Request) :
    basis check_b092dfed780c_8 x = .entitled ↔ established check_b092dfed780c_8 x :=
  basis_iff check_b092dfed780c_8 x
example : tests check_b092dfed780c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第七条（节选）　任何组织和个人有权对天然气开发中污染环境和破坏生态的行为进行投诉举报。
主体权利行使
-/
def check_f22cbfba19cb_7 : Rule := ⟨.right, none, some "任何组织和个人", "对天然气开发中污染环境和破坏生态的行为进行投诉举报"⟩
theorem rule_f22cbfba19cb_7 (x : Request) :
    basis check_f22cbfba19cb_7 x = .entitled ↔ established check_f22cbfba19cb_7 x :=
  basis_iff check_f22cbfba19cb_7 x
example : tests check_f22cbfba19cb_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
原文节选
第四十二条（节选）　实施平安建设考核评价时，可以委托第三方机构开展群众安全感和平安工作满意度调查。
条件许可行为
-/
def check_3d709e33ad1e_42 : Rule := ⟨.may, some "实施平安建设考核评价时", none, "委托第三方机构开展群众安全感和平安工作满意度调查"⟩
theorem rule_3d709e33ad1e_42 (x : Request) :
    basis check_3d709e33ad1e_42 x = .allowed ↔ established check_3d709e33ad1e_42 x :=
  basis_iff check_3d709e33ad1e_42 x
example : tests check_3d709e33ad1e_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十六条（节选）　确实无能力完成治理任务的，可以委托他人治理或者与他人合作治理。
条件许可行为
-/
def check_d1405020d9d6_16 : Rule := ⟨.may, some "确实无能力完成治理任务的", none, "委托他人治理或者与他人合作治理"⟩
theorem rule_d1405020d9d6_16 (x : Request) :
    basis check_d1405020d9d6_16 x = .allowed ↔ established check_d1405020d9d6_16 x :=
  basis_iff check_d1405020d9d6_16 x
example : tests check_d1405020d9d6_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第三十八条（节选）　任何单位和个人有权对有关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举和控告。
主体权利行使
-/
def check_23258f84f155_38 : Rule := ⟨.right, none, some "任何单位和个人", "对有关部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举和控告"⟩
theorem rule_23258f84f155_38 (x : Request) :
    basis check_23258f84f155_38 x = .entitled ↔ established check_23258f84f155_38 x :=
  basis_iff check_23258f84f155_38 x
example : tests check_23258f84f155_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第三十五条（节选）　疏干水、再生水符合农田灌溉用水水质标准的，可以推广用于农牧业灌溉。
条件许可行为
-/
def check_50b22565abb8_35 : Rule := ⟨.may, some "疏干水、再生水符合农田灌溉用水水质标准的", none, "推广用于农牧业灌溉"⟩
theorem rule_50b22565abb8_35 (x : Request) :
    basis check_50b22565abb8_35 x = .allowed ↔ established check_50b22565abb8_35 x :=
  basis_iff check_50b22565abb8_35 x
example : tests check_50b22565abb8_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第二十八条（节选）　业主就加装电梯不能达成一致意见的，可以按照有关法律、法规的规定进行表决。
条件许可行为
-/
def check_7071c553e9c2_28 : Rule := ⟨.may, some "业主就加装电梯不能达成一致意见的", none, "按照有关法律、法规的规定进行表决"⟩
theorem rule_7071c553e9c2_28 (x : Request) :
    basis check_7071c553e9c2_28 x = .allowed ↔ established check_7071c553e9c2_28 x :=
  basis_iff check_7071c553e9c2_28 x
example : tests check_7071c553e9c2_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
