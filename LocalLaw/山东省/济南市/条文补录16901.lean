import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第三十五条（节选）　禁止任何单位或者个人进行下列活动：（一）擅自迁移、拆除历史建筑；（二）堆放易燃、易爆和腐蚀性的物品，影响历史建筑安全；
按共同前提逐项核对前两项归属
-/
def check_bf198918c95b_35 : Rule :=
  ⟨"禁止任何单位或者个人进行下列活动", .member, "擅自迁移、拆除历史建筑", "堆放易燃、易爆和腐蚀性的物品，影响历史建筑安全"⟩
theorem rule_bf198918c95b_35 (e : Evidence) (i : Position) :
    review check_bf198918c95b_35 e i = .listed ↔
    e.applies check_bf198918c95b_35 i (words check_bf198918c95b_35 i) = .yes ∧
    e.fact check_bf198918c95b_35 i (words check_bf198918c95b_35 i) = .yes :=
  positive_iff check_bf198918c95b_35 e i
example : tests check_bf198918c95b_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第十八条（节选）　重点治理下列不文明行为：(一)行人乱穿马路、闯红灯、跨隔离栏；(二)非机动车闯红灯、逆向行驶、不按规定车道通行；
按共同前提逐项核对前两项归属
-/
def check_4a785150e67e_18 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "行人乱穿马路、闯红灯、跨隔离栏", "非机动车闯红灯、逆向行驶、不按规定车道通行"⟩
theorem rule_4a785150e67e_18 (e : Evidence) (i : Position) :
    review check_4a785150e67e_18 e i = .listed ↔
    e.applies check_4a785150e67e_18 i (words check_4a785150e67e_18 i) = .yes ∧
    e.fact check_4a785150e67e_18 i (words check_4a785150e67e_18 i) = .yes :=
  positive_iff check_4a785150e67e_18 e i
example : tests check_4a785150e67e_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第八条（节选）　未经国务院授权的有关主管部门同意，不得在下列地区开采矿产资源：（一）港口、机场、国防工程设施圈定地区以内；（二）重要工业区、大型水利工程设施、城镇市政工程设施附近一定距离以内；
按共同前提逐项核对前两项归属
-/
def check_beff04350110_8 : Rule :=
  ⟨"未经国务院授权的有关主管部门同意，不得在下列地区开采矿产资源", .member, "港口、机场、国防工程设施圈定地区以内", "重要工业区、大型水利工程设施、城镇市政工程设施附近一定距离以内"⟩
theorem rule_beff04350110_8 (e : Evidence) (i : Position) :
    review check_beff04350110_8 e i = .listed ↔
    e.applies check_beff04350110_8 i (words check_beff04350110_8 i) = .yes ∧
    e.fact check_beff04350110_8 i (words check_beff04350110_8 i) = .yes :=
  positive_iff check_beff04350110_8 e i
example : tests check_beff04350110_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第十五条（节选）　对钢结构建筑应用实行政策扶持：（一）市财政部门将钢结构装配式建筑纳入建筑节能与绿色建筑发展专项资金扶持范围，在享受省级补贴资金的基础上，给予一定的资金补贴，用于弥补装配式钢结构建筑的增量成本；（二）对采用钢结构装配式建筑建造形式的建设项目，依法落实相应的税费优惠政策；
按共同前提逐项核对前两项归属
-/
def check_f3f9f3acdb3d_15 : Rule :=
  ⟨"对钢结构建筑应用实行政策扶持", .member, "市财政部门将钢结构装配式建筑纳入建筑节能与绿色建筑发展专项资金扶持范围，在享受省级补贴资金的基础上，给予一定的资金补贴，用于弥补装配式钢结构建筑的增量成本", "对采用钢结构装配式建筑建造形式的建设项目，依法落实相应的税费优惠政策"⟩
theorem rule_f3f9f3acdb3d_15 (e : Evidence) (i : Position) :
    review check_f3f9f3acdb3d_15 e i = .listed ↔
    e.applies check_f3f9f3acdb3d_15 i (words check_f3f9f3acdb3d_15 i) = .yes ∧
    e.fact check_f3f9f3acdb3d_15 i (words check_f3f9f3acdb3d_15 i) = .yes :=
  positive_iff check_f3f9f3acdb3d_15 e i
example : tests check_f3f9f3acdb3d_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
