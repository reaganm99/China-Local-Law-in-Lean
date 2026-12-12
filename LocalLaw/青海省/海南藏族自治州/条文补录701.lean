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

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第三十一条（节选）　任何单位和个人不得擅自移动、覆盖、拆除、损坏供热安全警示标志。
普遍禁止
-/
def check_9c863a61df97_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、覆盖、拆除、损坏供热安全警示标志", true⟩
theorem rule_9c863a61df97_31 (xs : List Entry) :
    review check_9c863a61df97_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c863a61df97_31 x :=
  witness _ _
example : tests check_9c863a61df97_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第三条（节选）　任何单位或者个人不得利用快递服务从事危害国家安全、破坏民族团结、损害社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_8bb3989fbee3_3 : Rule := ⟨.publicActors, "任何单位或者个人", "利用快递服务从事危害国家安全、破坏民族团结、损害社会公共利益或者他人合法权益的活动", true⟩
theorem rule_8bb3989fbee3_3 (xs : List Entry) :
    review check_8bb3989fbee3_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bb3989fbee3_3 x :=
  witness _ _
example : tests check_8bb3989fbee3_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
