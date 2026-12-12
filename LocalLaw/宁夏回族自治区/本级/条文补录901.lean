import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十六条（节选）　共同生活的家庭成员分属不同户籍地的，可以向任一成员的户籍所在地乡镇人民政府、街道办事处提出最低生活保障申请。
条件许可行为
-/
def check_719fa6e5c2d3_16 : Rule := ⟨.may, some "共同生活的家庭成员分属不同户籍地的", none, "向任一成员的户籍所在地乡镇人民政府、街道办事处提出最低生活保障申请"⟩
theorem rule_719fa6e5c2d3_16 (x : Request) :
    basis check_719fa6e5c2d3_16 x = .allowed ↔ established check_719fa6e5c2d3_16 x :=
  basis_iff check_719fa6e5c2d3_16 x
example : tests check_719fa6e5c2d3_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十一条（节选）　本人申请有困难的，可以委托村民委员会、居民委员会或者其他人员代为提出申请。
条件许可行为
-/
def check_719fa6e5c2d3_21 : Rule := ⟨.may, some "本人申请有困难的", none, "委托村民委员会、居民委员会或者其他人员代为提出申请"⟩
theorem rule_719fa6e5c2d3_21 (x : Request) :
    basis check_719fa6e5c2d3_21 x = .allowed ↔ established check_719fa6e5c2d3_21 x :=
  basis_iff check_719fa6e5c2d3_21 x
example : tests check_719fa6e5c2d3_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第二十二条（节选）　有条件的县级人民政府可以通过购买服务为分散供养特困人员提供照料服务。
主体许可行为
-/
def check_719fa6e5c2d3_22 : Rule := ⟨.may, none, some "有条件的县级人民政府", "通过购买服务为分散供养特困人员提供照料服务"⟩
theorem rule_719fa6e5c2d3_22 (x : Request) :
    basis check_719fa6e5c2d3_22 x = .allowed ↔ established check_719fa6e5c2d3_22 x :=
  basis_iff check_719fa6e5c2d3_22 x
example : tests check_719fa6e5c2d3_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
