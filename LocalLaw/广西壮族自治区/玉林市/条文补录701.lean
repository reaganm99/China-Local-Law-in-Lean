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

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十三条（节选）　县级以上人民政府环境保护行政主管部门应当会同有关部门，根据国家、自治区水资源保护与水污染防治规划的要求，制定本行政区域九洲江水质保护的实施方案。
县级以上职责
-/
def check_5958eb69a7e1_13 : Rule := ⟨.countyUp, "县级以上人民政府环境保护行政主管部门", "会同有关部门，根据国家、自治区水资源保护与水污染防治规划的要求，制定本行政区域九洲江水质保护的实施方案", false⟩
theorem rule_5958eb69a7e1_13 (xs : List Entry) :
    review check_5958eb69a7e1_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5958eb69a7e1_13 x :=
  witness _ _
example : tests check_5958eb69a7e1_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第十四条（节选）　任何单位和个人不得损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志。
普遍禁止
-/
def check_5958eb69a7e1_14 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动饮用水水源保护区地理界标、警示标志", true⟩
theorem rule_5958eb69a7e1_14 (xs : List Entry) :
    review check_5958eb69a7e1_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5958eb69a7e1_14 x :=
  witness _ _
example : tests check_5958eb69a7e1_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第二十条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_654e8fc2e62e_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_654e8fc2e62e_20 (xs : List Entry) :
    review check_654e8fc2e62e_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_654e8fc2e62e_20 x :=
  witness _ _
example : tests check_654e8fc2e62e_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十条（节选）　村（居）民委员会应当对传统村落所在地村（居）民生产经营活动进行指导和管理。
村居委员会职责
-/
def check_654e8fc2e62e_30 : Rule := ⟨.committees, "村（居）民委员会", "对传统村落所在地村（居）民生产经营活动进行指导和管理", false⟩
theorem rule_654e8fc2e62e_30 (xs : List Entry) :
    review check_654e8fc2e62e_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_654e8fc2e62e_30 x :=
  witness _ _
example : tests check_654e8fc2e62e_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第八条（节选）　村民委员会、居民委员会应当确定巡河员，配合河长按照规定的巡查周期和巡查事项对责任区进行全面巡查，如实记录巡查情况等有关工作。
村居委员会职责
-/
def check_1a77aa2fed82_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "确定巡河员，配合河长按照规定的巡查周期和巡查事项对责任区进行全面巡查，如实记录巡查情况等有关工作", false⟩
theorem rule_1a77aa2fed82_8 (xs : List Entry) :
    review check_1a77aa2fed82_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a77aa2fed82_8 x :=
  witness _ _
example : tests check_1a77aa2fed82_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第二十四条（节选）　任何单位和个人不得损坏、移位、挪用城市道路和其他公共场地上设置的窨井盖。
普遍禁止
-/
def check_cd9587d1fa35_24 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、移位、挪用城市道路和其他公共场地上设置的窨井盖", true⟩
theorem rule_cd9587d1fa35_24 (xs : List Entry) :
    review check_cd9587d1fa35_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd9587d1fa35_24 x :=
  witness _ _
example : tests check_cd9587d1fa35_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第三十三条（节选）　任何单位和个人应当按照城市市容和环境卫生行政主管部门规定的时间、地点、方式投放生活垃圾。
普遍义务
-/
def check_cd9587d1fa35_33 : Rule := ⟨.publicActors, "任何单位和个人", "按照城市市容和环境卫生行政主管部门规定的时间、地点、方式投放生活垃圾", false⟩
theorem rule_cd9587d1fa35_33 (xs : List Entry) :
    review check_cd9587d1fa35_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd9587d1fa35_33 x :=
  witness _ _
example : tests check_cd9587d1fa35_33 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
