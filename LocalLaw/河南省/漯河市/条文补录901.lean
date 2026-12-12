import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四十一条（节选）　经市、县人民政府城乡规划主管部门规划核实合格后，可以覆土（地下工程）、竣工验收。
条件许可行为
-/
def check_a828623c4362_41 : Rule := ⟨.may, some "经市、县人民政府城乡规划主管部门规划核实合格后", none, "覆土（地下工程）、竣工验收"⟩
theorem rule_a828623c4362_41 (x : Request) :
    basis check_a828623c4362_41 x = .allowed ↔ established check_a828623c4362_41 x :=
  basis_iff check_a828623c4362_41 x
example : tests check_a828623c4362_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十三条（节选）　公民、法人或者其他组织有权举报或者控告违反城乡规划管理的行为。
主体权利行使
-/
def check_a828623c4362_53 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "举报或者控告违反城乡规划管理的行为"⟩
theorem rule_a828623c4362_53 (x : Request) :
    basis check_a828623c4362_53 x = .entitled ↔ established check_a828623c4362_53 x :=
  basis_iff check_a828623c4362_53 x
example : tests check_a828623c4362_53 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十九条（节选）　逾期不改正的，可以查封施工现场；
条件许可行为
-/
def check_a828623c4362_59 : Rule := ⟨.may, some "逾期不改正的", none, "查封施工现场"⟩
theorem rule_a828623c4362_59 (x : Request) :
    basis check_a828623c4362_59 x = .allowed ↔ established check_a828623c4362_59 x :=
  basis_iff check_a828623c4362_59 x
example : tests check_a828623c4362_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第二十一条（节选）　生态环境、住房城乡建设主管部门可以组织相关监督管理部门实施联合执法检查。
主体许可行为
-/
def check_da13e6aa35ea_21 : Rule := ⟨.may, none, some "生态环境、住房城乡建设主管部门", "组织相关监督管理部门实施联合执法检查"⟩
theorem rule_da13e6aa35ea_21 (x : Request) :
    basis check_da13e6aa35ea_21 x = .allowed ↔ established check_da13e6aa35ea_21 x :=
  basis_iff check_da13e6aa35ea_21 x
example : tests check_da13e6aa35ea_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第三十四条（节选）　对严重或者多次因不文明行为受到行政处罚的，可以通报其所在单位或者村（居）民委员会。
条件许可行为
-/
def check_85561b286fe0_34 : Rule := ⟨.may, some "对严重或者多次因不文明行为受到行政处罚的", none, "通报其所在单位或者村（居）民委员会"⟩
theorem rule_85561b286fe0_34 (x : Request) :
    basis check_85561b286fe0_34 x = .allowed ↔ established check_85561b286fe0_34 x :=
  basis_iff check_85561b286fe0_34 x
example : tests check_85561b286fe0_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第十七条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_d63706766b0d_17 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_d63706766b0d_17 (x : Request) :
    basis check_d63706766b0d_17 x = .allowed ↔ established check_d63706766b0d_17 x :=
  basis_iff check_d63706766b0d_17 x
example : tests check_d63706766b0d_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
