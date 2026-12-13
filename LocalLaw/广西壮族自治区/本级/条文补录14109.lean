import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十九条（节选）　没有违法所得的，可以处三百元以上三千元以下罚款。
条件许可行为
-/
def check_0506156c8070_59 : Rule := ⟨.may, some "没有违法所得的", none, "处三百元以上三千元以下罚款"⟩
theorem rule_0506156c8070_59 (x : Request) :
    basis check_0506156c8070_59 x = .allowed ↔ established check_0506156c8070_59 x :=
  basis_iff check_0506156c8070_59 x
example : tests check_0506156c8070_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十一条（节选）　情节严重的，可以并处暂扣15天驾驶操作证件。
条件许可行为
-/
def check_db16ac8789e5_31 : Rule := ⟨.may, some "情节严重的", none, "并处暂扣15天驾驶操作证件"⟩
theorem rule_db16ac8789e5_31 (x : Request) :
    basis check_db16ac8789e5_31 x = .allowed ↔ established check_db16ac8789e5_31 x :=
  basis_iff check_db16ac8789e5_31 x
example : tests check_db16ac8789e5_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十六条（节选）　当事人对监督检查部门作出的处罚决定不服的，可以依法申请复议或者提起行政诉讼。
条件许可行为
-/
def check_1249672d3bd7_36 : Rule := ⟨.may, some "当事人对监督检查部门作出的处罚决定不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_1249672d3bd7_36 (x : Request) :
    basis check_1249672d3bd7_36 x = .allowed ↔ established check_1249672d3bd7_36 x :=
  basis_iff check_1249672d3bd7_36 x
example : tests check_1249672d3bd7_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十一条（节选）　情节严重的，可以处一千元以上二万元以下的罚款。
条件许可行为
-/
def check_43bbf5a33ccd_31 : Rule := ⟨.may, some "情节严重的", none, "处一千元以上二万元以下的罚款"⟩
theorem rule_43bbf5a33ccd_31 (x : Request) :
    basis check_43bbf5a33ccd_31 x = .allowed ↔ established check_43bbf5a33ccd_31 x :=
  basis_iff check_43bbf5a33ccd_31 x
example : tests check_43bbf5a33ccd_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十三条（节选）　情节严重的，可以处一千元以上二万元以下的罚款。
条件许可行为
-/
def check_43bbf5a33ccd_33 : Rule := ⟨.may, some "情节严重的", none, "处一千元以上二万元以下的罚款"⟩
theorem rule_43bbf5a33ccd_33 (x : Request) :
    basis check_43bbf5a33ccd_33 x = .allowed ↔ established check_43bbf5a33ccd_33 x :=
  basis_iff check_43bbf5a33ccd_33 x
example : tests check_43bbf5a33ccd_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十条（节选）　财政部门可以通报或者公告监督对象的财政违法行为及处理、处罚、处分决定。
主体许可行为
-/
def check_39c6fad0c7ba_20 : Rule := ⟨.may, none, some "财政部门", "通报或者公告监督对象的财政违法行为及处理、处罚、处分决定"⟩
theorem rule_39c6fad0c7ba_20 (x : Request) :
    basis check_39c6fad0c7ba_20 x = .allowed ↔ established check_39c6fad0c7ba_20 x :=
  basis_iff check_39c6fad0c7ba_20 x
example : tests check_39c6fad0c7ba_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十条（节选）　非机动车驾驶人拒绝接受罚款处罚的，可以扣留其非机动车。
条件许可行为
-/
def check_2ae4e0e4396f_60 : Rule := ⟨.may, some "非机动车驾驶人拒绝接受罚款处罚的", none, "扣留其非机动车"⟩
theorem rule_2ae4e0e4396f_60 (x : Request) :
    basis check_2ae4e0e4396f_60 x = .allowed ↔ established check_2ae4e0e4396f_60 x :=
  basis_iff check_2ae4e0e4396f_60 x
example : tests check_2ae4e0e4396f_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十五条（节选）　情节严重的，可以并处二千元以上十万元以下的罚款。
条件许可行为
-/
def check_411729dea105_25 : Rule := ⟨.may, some "情节严重的", none, "并处二千元以上十万元以下的罚款"⟩
theorem rule_411729dea105_25 (x : Request) :
    basis check_411729dea105_25 x = .allowed ↔ established check_411729dea105_25 x :=
  basis_iff check_411729dea105_25 x
example : tests check_411729dea105_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第二十九条（节选）　逾期不改正的，可以处一万元以下的罚款。
条件许可行为
-/
def check_411729dea105_29 : Rule := ⟨.may, some "逾期不改正的", none, "处一万元以下的罚款"⟩
theorem rule_411729dea105_29 (x : Request) :
    basis check_411729dea105_29 x = .allowed ↔ established check_411729dea105_29 x :=
  basis_iff check_411729dea105_29 x
example : tests check_411729dea105_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
