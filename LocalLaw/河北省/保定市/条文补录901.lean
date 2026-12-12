import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第二十八条（节选）　公共体育设施管理单位在提供服务过程中有服务成本开支的，可以适当收取成本费用。
条件许可行为
-/
def check_1191758c33a3_28 : Rule := ⟨.may, some "公共体育设施管理单位在提供服务过程中有服务成本开支的", none, "适当收取成本费用"⟩
theorem rule_1191758c33a3_28 (x : Request) :
    basis check_1191758c33a3_28 x = .allowed ↔ established check_1191758c33a3_28 x :=
  basis_iff check_1191758c33a3_28 x
example : tests check_1191758c33a3_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第二十五条（节选）　市、县(市、区)人民政府可以制定立体绿化奖励办法。
主体许可行为
-/
def check_c0c1300d0bb2_25 : Rule := ⟨.may, none, some "市、县(市、区)人民政府", "制定立体绿化奖励办法"⟩
theorem rule_c0c1300d0bb2_25 (x : Request) :
    basis check_c0c1300d0bb2_25 x = .allowed ↔ established check_c0c1300d0bb2_25 x :=
  basis_iff check_c0c1300d0bb2_25 x
example : tests check_c0c1300d0bb2_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第四十四条（节选）　养护管理责任人认为交通标志、交通信号灯、路灯等设置不合理的，可以向相关管理部门提出建议。
条件许可行为
-/
def check_c0c1300d0bb2_44 : Rule := ⟨.may, some "养护管理责任人认为交通标志、交通信号灯、路灯等设置不合理的", none, "向相关管理部门提出建议"⟩
theorem rule_c0c1300d0bb2_44 (x : Request) :
    basis check_c0c1300d0bb2_44 x = .allowed ↔ established check_c0c1300d0bb2_44 x :=
  basis_iff check_c0c1300d0bb2_44 x
example : tests check_c0c1300d0bb2_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第七条（节选）　任何单位和个人有权对破坏城市市容和环境卫生的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_85481e54e05b_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏城市市容和环境卫生的行为进行劝阻、投诉和举报"⟩
theorem rule_85481e54e05b_7 (x : Request) :
    basis check_85481e54e05b_7 x = .entitled ↔ established check_85481e54e05b_7 x :=
  basis_iff check_85481e54e05b_7 x
example : tests check_85481e54e05b_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第七条（节选）　任何单位和个人有权对破坏白石山景区旅游资源的行为进行投诉和举报。
主体权利行使
-/
def check_0fd1376cb0b7_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏白石山景区旅游资源的行为进行投诉和举报"⟩
theorem rule_0fd1376cb0b7_7 (x : Request) :
    basis check_0fd1376cb0b7_7 x = .entitled ↔ established check_0fd1376cb0b7_7 x :=
  basis_iff check_0fd1376cb0b7_7 x
example : tests check_0fd1376cb0b7_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
