import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第四十四条（节选）　不能出席常务委员会会议审议地方性法规案时，可以提交书面审议意见。
条件许可行为
-/
def check_e95efa563557_44 : Rule := ⟨.may, some "不能出席常务委员会会议审议地方性法规案时", none, "提交书面审议意见"⟩
theorem rule_e95efa563557_44 (x : Request) :
    basis check_e95efa563557_44 x = .allowed ↔ established check_e95efa563557_44 x :=
  basis_iff check_e95efa563557_44 x
example : tests check_e95efa563557_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第六十一条（节选）　公民、法人及其他组织要求对地方性法规进行解释的，可以向常务委员会法制工作机构提出建议。
条件许可行为
-/
def check_e95efa563557_61 : Rule := ⟨.may, some "公民、法人及其他组织要求对地方性法规进行解释的", none, "向常务委员会法制工作机构提出建议"⟩
theorem rule_e95efa563557_61 (x : Request) :
    basis check_e95efa563557_61 x = .allowed ↔ established check_e95efa563557_61 x :=
  basis_iff check_e95efa563557_61 x
example : tests check_e95efa563557_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十一条（节选）　市容环境卫生责任人可以将责任区内的具体工作委托有关专业单位或者他人承担。
主体许可行为
-/
def check_d944cdefc289_11 : Rule := ⟨.may, none, some "市容环境卫生责任人", "将责任区内的具体工作委托有关专业单位或者他人承担"⟩
theorem rule_d944cdefc289_11 (x : Request) :
    basis check_d944cdefc289_11 x = .allowed ↔ established check_d944cdefc289_11 x :=
  basis_iff check_d944cdefc289_11 x
example : tests check_d944cdefc289_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第八条（节选）　任何单位和个人有权对不文明行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_f006f1565eb7_8 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为进行劝阻、投诉和举报"⟩
theorem rule_f006f1565eb7_8 (x : Request) :
    basis check_f006f1565eb7_8 x = .entitled ↔ established check_f006f1565eb7_8 x :=
  basis_iff check_f006f1565eb7_8 x
example : tests check_f006f1565eb7_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
