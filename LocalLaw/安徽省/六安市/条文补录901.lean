import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第二十二条（节选）　市、县（区）人民政府可以组织城市管理、公安、市场监管、生态环境、交通运输等部门在城市广场、商业中心、主要道路、车站等重点区域依法开展联合执法活动。
主体许可行为
-/
def check_dd412df72c76_22 : Rule := ⟨.may, none, some "市、县（区）人民政府", "组织城市管理、公安、市场监管、生态环境、交通运输等部门在城市广场、商业中心、主要道路、车站等重点区域依法开展联合执法活动"⟩
theorem rule_dd412df72c76_22 (x : Request) :
    basis check_dd412df72c76_22 x = .allowed ↔ established check_dd412df72c76_22 x :=
  basis_iff check_dd412df72c76_22 x
example : tests check_dd412df72c76_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第三十二条（节选）　任何单位和个人发现执法人员有违法行为的，有权向其所在单位、上级主管部门、监察机关等检举、控告。
条件权利行使
-/
def check_dd412df72c76_32 : Rule := ⟨.right, some "任何单位和个人发现执法人员有违法行为的", none, "向其所在单位、上级主管部门、监察机关等检举、控告"⟩
theorem rule_dd412df72c76_32 (x : Request) :
    basis check_dd412df72c76_32 x = .entitled ↔ established check_dd412df72c76_32 x :=
  basis_iff check_dd412df72c76_32 x
example : tests check_dd412df72c76_32 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第六条（节选）　投资、捐资、认建、认养的单位或者个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_82f56865cb01_6 : Rule := ⟨.may, none, some "投资、捐资、认建、认养的单位或者个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_82f56865cb01_6 (x : Request) :
    basis check_82f56865cb01_6 x = .allowed ↔ established check_82f56865cb01_6 x :=
  basis_iff check_82f56865cb01_6 x
example : tests check_82f56865cb01_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十五条（节选）　安排分类投放指导员的，可以采用奖补等方式予以引导。
条件许可行为
-/
def check_fd6373e643ed_15 : Rule := ⟨.may, some "安排分类投放指导员的", none, "采用奖补等方式予以引导"⟩
theorem rule_fd6373e643ed_15 (x : Request) :
    basis check_fd6373e643ed_15 x = .allowed ↔ established check_fd6373e643ed_15 x :=
  basis_iff check_fd6373e643ed_15 x
example : tests check_fd6373e643ed_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十九条（节选）　生活垃圾投放不符合分类规定的，管理责任人可以要求投放人按照规定进行分拣后再行投放；
条件许可行为
-/
def check_fd6373e643ed_19 : Rule := ⟨.may, some "生活垃圾投放不符合分类规定的", some "管理责任人", "要求投放人按照规定进行分拣后再行投放"⟩
theorem rule_fd6373e643ed_19 (x : Request) :
    basis check_fd6373e643ed_19 x = .allowed ↔ established check_fd6373e643ed_19 x :=
  basis_iff check_fd6373e643ed_19 x
example : tests check_fd6373e643ed_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
