import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十三条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_0250b44c6cf1_63 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_0250b44c6cf1_63 (x : Request) :
    basis check_0250b44c6cf1_63 x = .allowed ↔ established check_0250b44c6cf1_63 x :=
  basis_iff check_0250b44c6cf1_63 x
example : tests check_0250b44c6cf1_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第十七条（节选）　市、旗县人民政府城乡规划行政主管部门和镇人民政府可以组织编制重要地块的修建性详细规划、城市设计；
主体许可行为
-/
def check_4e29d5ce8ad7_17 : Rule := ⟨.may, none, some "市、旗县人民政府城乡规划行政主管部门和镇人民政府", "组织编制重要地块的修建性详细规划、城市设计"⟩
theorem rule_4e29d5ce8ad7_17 (x : Request) :
    basis check_4e29d5ce8ad7_17 x = .allowed ↔ established check_4e29d5ce8ad7_17 x :=
  basis_iff check_4e29d5ce8ad7_17 x
example : tests check_4e29d5ce8ad7_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第三十六条（节选）　任何单位和个人有权劝阻、制止和举报损坏城市园林绿地以及园林设施的行为。
主体权利行使
-/
def check_3b4c1bf9b062_36 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、制止和举报损坏城市园林绿地以及园林设施的行为"⟩
theorem rule_3b4c1bf9b062_36 (x : Request) :
    basis check_3b4c1bf9b062_36 x = .entitled ↔ established check_3b4c1bf9b062_36 x :=
  basis_iff check_3b4c1bf9b062_36 x
example : tests check_3b4c1bf9b062_36 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第十五条（节选）　市、旗县级人民政府交通运输主管部门和公安机关可以在违法超限超载行为多发路段、收费站等节点对货物运输车辆违法超限超载行为进行流动检测。
主体许可行为
-/
def check_bdf1d6c99213_15 : Rule := ⟨.may, none, some "市、旗县级人民政府交通运输主管部门和公安机关", "在违法超限超载行为多发路段、收费站等节点对货物运输车辆违法超限超载行为进行流动检测"⟩
theorem rule_bdf1d6c99213_15 (x : Request) :
    basis check_bdf1d6c99213_15 x = .allowed ↔ established check_bdf1d6c99213_15 x :=
  basis_iff check_bdf1d6c99213_15 x
example : tests check_bdf1d6c99213_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
