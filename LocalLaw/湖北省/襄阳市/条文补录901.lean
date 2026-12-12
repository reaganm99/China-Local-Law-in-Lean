import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第七条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定地方性法规的建议和意见。
主体许可行为
-/
def check_4fa823215d34_7 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定地方性法规的建议和意见"⟩
theorem rule_4fa823215d34_7 (x : Request) :
    basis check_4fa823215d34_7 x = .allowed ↔ established check_4fa823215d34_7 x :=
  basis_iff check_4fa823215d34_7 x
example : tests check_4fa823215d34_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第二十八条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_4fa823215d34_28 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_4fa823215d34_28 (x : Request) :
    basis check_4fa823215d34_28 x = .allowed ↔ established check_4fa823215d34_28 x :=
  basis_iff check_4fa823215d34_28 x
example : tests check_4fa823215d34_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第八条（节选）　消费者购买的电动自行车因不符合国家安全技术标准、未获得强制性产品认证而不能登记上牌的，可以要求销售者退货或者换货；
条件许可行为
-/
def check_21b60e3b6c96_8 : Rule := ⟨.may, some "消费者购买的电动自行车因不符合国家安全技术标准、未获得强制性产品认证而不能登记上牌的", none, "要求销售者退货或者换货"⟩
theorem rule_21b60e3b6c96_8 (x : Request) :
    basis check_21b60e3b6c96_8 x = .allowed ↔ established check_21b60e3b6c96_8 x :=
  basis_iff check_21b60e3b6c96_8 x
example : tests check_21b60e3b6c96_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第三十条（节选）　拒绝接受罚款处罚的，可以扣留其车辆。
条件许可行为
-/
def check_21b60e3b6c96_30 : Rule := ⟨.may, some "拒绝接受罚款处罚的", none, "扣留其车辆"⟩
theorem rule_21b60e3b6c96_30 (x : Request) :
    basis check_21b60e3b6c96_30 x = .allowed ↔ established check_21b60e3b6c96_30 x :=
  basis_iff check_21b60e3b6c96_30 x
example : tests check_21b60e3b6c96_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第十二条（节选）　对培养后继人才富有成效的，可以给予奖励或者补助。
条件许可行为
-/
def check_0211900403ca_12 : Rule := ⟨.may, some "对培养后继人才富有成效的", none, "给予奖励或者补助"⟩
theorem rule_0211900403ca_12 (x : Request) :
    basis check_0211900403ca_12 x = .allowed ↔ established check_0211900403ca_12 x :=
  basis_iff check_0211900403ca_12 x
example : tests check_0211900403ca_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
