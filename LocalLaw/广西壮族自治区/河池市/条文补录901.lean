import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十五条（节选）　机动车停车场经营者可以对不充电以及完成充电后未在规定时限内驶离充电车位的新能源机动车实施差别化车辆停放服务收费。
主体许可行为
-/
def check_73ed7a73f7ae_15 : Rule := ⟨.may, none, some "机动车停车场经营者", "对不充电以及完成充电后未在规定时限内驶离充电车位的新能源机动车实施差别化车辆停放服务收费"⟩
theorem rule_73ed7a73f7ae_15 (x : Request) :
    basis check_73ed7a73f7ae_15 x = .allowed ↔ established check_73ed7a73f7ae_15 x :=
  basis_iff check_73ed7a73f7ae_15 x
example : tests check_73ed7a73f7ae_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十九条（节选）　任何单位和个人有权对违法停车、改变停车场使用性质、擅自设置停车障碍物、擅自划设道路停车泊位等行为进行劝阻、举报。
主体权利行使
-/
def check_73ed7a73f7ae_19 : Rule := ⟨.right, none, some "任何单位和个人", "对违法停车、改变停车场使用性质、擅自设置停车障碍物、擅自划设道路停车泊位等行为进行劝阻、举报"⟩
theorem rule_73ed7a73f7ae_19 (x : Request) :
    basis check_73ed7a73f7ae_19 x = .entitled ↔ established check_73ed7a73f7ae_19 x :=
  basis_iff check_73ed7a73f7ae_19 x
example : tests check_73ed7a73f7ae_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第十七条（节选）　工作部门起草法规草案时，可以邀请有关的专门委员会、常务委员会法制工作机构参加调研、起草、论证等工作。
条件许可行为
-/
def check_905f717b5231_17 : Rule := ⟨.may, some "工作部门起草法规草案时", none, "邀请有关的专门委员会、常务委员会法制工作机构参加调研、起草、论证等工作"⟩
theorem rule_905f717b5231_17 (x : Request) :
    basis check_905f717b5231_17 x = .allowed ↔ established check_905f717b5231_17 x :=
  basis_iff check_905f717b5231_17 x
example : tests check_905f717b5231_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
