import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第二条（节选）　任何单位和个人不得运输、销售、使用、储存非法开采的海砂。
普遍禁止
-/
def check_95a4e6def065_2 : Rule := ⟨.publicActors, "任何单位和个人", "运输、销售、使用、储存非法开采的海砂", true⟩
theorem rule_95a4e6def065_2 (xs : List Entry) :
    review check_95a4e6def065_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a4e6def065_2 x :=
  witness _ _
example : tests check_95a4e6def065_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当加强巡查，及时上报非法开采海砂等线索。
乡镇和街道职责
-/
def check_95a4e6def065_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强巡查，及时上报非法开采海砂等线索", false⟩
theorem rule_95a4e6def065_3 (xs : List Entry) :
    review check_95a4e6def065_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a4e6def065_3 x :=
  witness _ _
example : tests check_95a4e6def065_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第五条（节选）　任何单位和个人不得伪造、变造或者以买卖、出租、出借等方式非法转让海砂来源证明。
普遍禁止
-/
def check_95a4e6def065_5 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造或者以买卖、出租、出借等方式非法转让海砂来源证明", true⟩
theorem rule_95a4e6def065_5 (xs : List Entry) :
    review check_95a4e6def065_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a4e6def065_5 x :=
  witness _ _
example : tests check_95a4e6def065_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当协助做好优化营商环境工作。
乡镇和街道职责
-/
def check_cad716ad2233_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好优化营商环境工作", false⟩
theorem rule_cad716ad2233_2 (xs : List Entry) :
    review check_cad716ad2233_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cad716ad2233_2 x :=
  witness _ _
example : tests check_cad716ad2233_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第二十二条（节选）　任何单位和个人不得损坏、移动城市道路和其他公共场地上设置的窨井盖。
普遍禁止
-/
def check_4ea739918036_22 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、移动城市道路和其他公共场地上设置的窨井盖", true⟩
theorem rule_4ea739918036_22 (xs : List Entry) :
    review check_4ea739918036_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ea739918036_22 x :=
  witness _ _
example : tests check_4ea739918036_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第二十三条（节选）　任何单位和个人不得在城市道路和其他公共场所设置的各种设施以及树木上吊挂、晾晒物品。
普遍禁止
-/
def check_4ea739918036_23 : Rule := ⟨.publicActors, "任何单位和个人", "在城市道路和其他公共场所设置的各种设施以及树木上吊挂、晾晒物品", true⟩
theorem rule_4ea739918036_23 (xs : List Entry) :
    review check_4ea739918036_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ea739918036_23 x :=
  witness _ _
example : tests check_4ea739918036_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第二十九条（节选）　任何单位和个人应当按照市容和环境卫生行政主管部门规定的时间、地点、方式投放生活垃圾。
普遍义务
-/
def check_4ea739918036_29 : Rule := ⟨.publicActors, "任何单位和个人", "按照市容和环境卫生行政主管部门规定的时间、地点、方式投放生活垃圾", false⟩
theorem rule_4ea739918036_29 (xs : List Entry) :
    review check_4ea739918036_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ea739918036_29 x :=
  witness _ _
example : tests check_4ea739918036_29 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第三十八条（节选）　任何单位和个人不得占用城市道路清洗车辆。
普遍禁止
-/
def check_4ea739918036_38 : Rule := ⟨.publicActors, "任何单位和个人", "占用城市道路清洗车辆", true⟩
theorem rule_4ea739918036_38 (xs : List Entry) :
    review check_4ea739918036_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ea739918036_38 x :=
  witness _ _
example : tests check_4ea739918036_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内组织实施污水治理、畜禽养殖污染防治、垃圾收集处理、河面清洁等水环境保护工作。
乡镇和街道职责
-/
def check_dd01acd33b9b_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内组织实施污水治理、畜禽养殖污染防治、垃圾收集处理、河面清洁等水环境保护工作", false⟩
theorem rule_dd01acd33b9b_4 (xs : List Entry) :
    review check_dd01acd33b9b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd01acd33b9b_4 x :=
  witness _ _
example : tests check_dd01acd33b9b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
