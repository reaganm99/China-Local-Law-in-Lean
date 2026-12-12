import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文节选
第八条（节选）　丧失传承能力的，可以依法重新认定该项目的代表性传承人。
条件许可行为
-/
def check_a0ddec8975c2_8 : Rule := ⟨.may, some "丧失传承能力的", none, "依法重新认定该项目的代表性传承人"⟩
theorem rule_a0ddec8975c2_8 (x : Request) :
    basis check_a0ddec8975c2_8 x = .allowed ↔ established check_a0ddec8975c2_8 x :=
  basis_iff check_a0ddec8975c2_8 x
example : tests check_a0ddec8975c2_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第三十四条（节选）　县级以上人民政府可以对国有历史建筑进行统一管理。
主体许可行为
-/
def check_0e2108622560_34 : Rule := ⟨.may, none, some "县级以上人民政府", "对国有历史建筑进行统一管理"⟩
theorem rule_0e2108622560_34 (x : Request) :
    basis check_0e2108622560_34 x = .allowed ↔ established check_0e2108622560_34 x :=
  basis_iff check_0e2108622560_34 x
example : tests check_0e2108622560_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文节选
第三十条（节选）　生态环境主管部门可以组织相关负有扬尘污染防治监督管理职责的部门定期开展联合执法检查。
主体许可行为
-/
def check_03891d383d89_30 : Rule := ⟨.may, none, some "生态环境主管部门", "组织相关负有扬尘污染防治监督管理职责的部门定期开展联合执法检查"⟩
theorem rule_03891d383d89_30 (x : Request) :
    basis check_03891d383d89_30 x = .allowed ↔ established check_03891d383d89_30 x :=
  basis_iff check_03891d383d89_30 x
example : tests check_03891d383d89_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十六条（节选）　产地范围内生产经营者可以向新会柑、新会陈皮地理标志产品管理机构申请使用地理标志产品专用标志。
主体许可行为
-/
def check_ff05701a1763_16 : Rule := ⟨.may, none, some "产地范围内生产经营者", "向新会柑、新会陈皮地理标志产品管理机构申请使用地理标志产品专用标志"⟩
theorem rule_ff05701a1763_16 (x : Request) :
    basis check_ff05701a1763_16 x = .allowed ↔ established check_ff05701a1763_16 x :=
  basis_iff check_ff05701a1763_16 x
example : tests check_ff05701a1763_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十八条（节选）　产地范围内生产经营者可以向新会陈皮证明商标注册人申请使用证明商标。
主体许可行为
-/
def check_ff05701a1763_18 : Rule := ⟨.may, none, some "产地范围内生产经营者", "向新会陈皮证明商标注册人申请使用证明商标"⟩
theorem rule_ff05701a1763_18 (x : Request) :
    basis check_ff05701a1763_18 x = .allowed ↔ established check_ff05701a1763_18 x :=
  basis_iff check_ff05701a1763_18 x
example : tests check_ff05701a1763_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江门市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d
原文节选
第二十三条（节选）　驾驶人拒绝接受罚款处罚的，可以扣留其电动自行车。
条件许可行为
-/
def check_0ad1a04685be_23 : Rule := ⟨.may, some "驾驶人拒绝接受罚款处罚的", none, "扣留其电动自行车"⟩
theorem rule_0ad1a04685be_23 (x : Request) :
    basis check_0ad1a04685be_23 x = .allowed ↔ established check_0ad1a04685be_23 x :=
  basis_iff check_0ad1a04685be_23 x
example : tests check_0ad1a04685be_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
