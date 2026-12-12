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

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第六条（节选）　任何单位和个人都应当遵守经依法批准的城乡规划，服从规划管理。
普遍义务
-/
def check_4bcc27febdad_6 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准的城乡规划，服从规划管理", false⟩
theorem rule_4bcc27febdad_6 (xs : List Entry) :
    review check_4bcc27febdad_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4bcc27febdad_6 x :=
  witness _ _
example : tests check_4bcc27febdad_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第九条（节选）　任何单位和个人不得擅自占用城市公共汽车客运服务设施用地或者改变其土地用途。
普遍禁止
-/
def check_843d252c2bb0_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市公共汽车客运服务设施用地或者改变其土地用途", true⟩
theorem rule_843d252c2bb0_9 (xs : List Entry) :
    review check_843d252c2bb0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_843d252c2bb0_9 x :=
  witness _ _
example : tests check_843d252c2bb0_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第四十条（节选）　任何单位和个人不得妨碍公共汽车站点使用。
普遍禁止
-/
def check_843d252c2bb0_40 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍公共汽车站点使用", true⟩
theorem rule_843d252c2bb0_40 (xs : List Entry) :
    review check_843d252c2bb0_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_843d252c2bb0_40 x :=
  witness _ _
example : tests check_843d252c2bb0_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十九条（节选）　各级人民政府应当按照批准的水土保持规划，制定水土流失区域的治理方案或者治理计划，并组织实施。
各级职责
-/
def check_c36a0377ffda_19 : Rule := ⟨.localLevels, "各级人民政府", "按照批准的水土保持规划，制定水土流失区域的治理方案或者治理计划，并组织实施", false⟩
theorem rule_c36a0377ffda_19 (xs : List Entry) :
    review check_c36a0377ffda_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c36a0377ffda_19 x :=
  witness _ _
example : tests check_c36a0377ffda_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十七条（节选）　任何单位和个人不得擅自移动、毁损界桩。
普遍禁止
-/
def check_882f73f9d970_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、毁损界桩", true⟩
theorem rule_882f73f9d970_17 (xs : List Entry) :
    review check_882f73f9d970_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_882f73f9d970_17 x :=
  witness _ _
example : tests check_882f73f9d970_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第五条（节选）　任何单位和个人不得以科普为名传播有违科学原则和科学精神的内容或者从事有损于社会公共利益、道德风尚和公民身心健康的活动。
普遍禁止
-/
def check_db1eac3e8e24_5 : Rule := ⟨.publicActors, "任何单位和个人", "以科普为名传播有违科学原则和科学精神的内容或者从事有损于社会公共利益、道德风尚和公民身心健康的活动", true⟩
theorem rule_db1eac3e8e24_5 (xs : List Entry) :
    review check_db1eac3e8e24_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1eac3e8e24_5 x :=
  witness _ _
example : tests check_db1eac3e8e24_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十四条（节选）　任何单位和个人不得安排老年人从事危害其身心健康的劳动或者危险作业。
普遍禁止
-/
def check_a54a85d9a01c_44 : Rule := ⟨.publicActors, "任何单位和个人", "安排老年人从事危害其身心健康的劳动或者危险作业", true⟩
theorem rule_a54a85d9a01c_44 (xs : List Entry) :
    review check_a54a85d9a01c_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a54a85d9a01c_44 x :=
  witness _ _
example : tests check_a54a85d9a01c_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
