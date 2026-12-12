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

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十九条（节选）　任何单位和个人不得违反城乡规划或者城市容貌标准从事违法建设活动。
普遍禁止
-/
def check_c5a06f06bd49_19 : Rule := ⟨.publicActors, "任何单位和个人", "违反城乡规划或者城市容貌标准从事违法建设活动", true⟩
theorem rule_c5a06f06bd49_19 (xs : List Entry) :
    review check_c5a06f06bd49_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c5a06f06bd49_19 x :=
  witness _ _
example : tests check_c5a06f06bd49_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十二条（节选）　任何单位和个人不得擅自关闭、拆除、迁移公共环境卫生设施。
普遍禁止
-/
def check_c5a06f06bd49_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自关闭、拆除、迁移公共环境卫生设施", true⟩
theorem rule_c5a06f06bd49_32 (xs : List Entry) :
    review check_c5a06f06bd49_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c5a06f06bd49_32 x :=
  witness _ _
example : tests check_c5a06f06bd49_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第二十四条（节选）　任何单位和个人不得擅自在农贸市场设立活禽屠宰点。
普遍禁止
-/
def check_7783ed141a44_24 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在农贸市场设立活禽屠宰点", true⟩
theorem rule_7783ed141a44_24 (xs : List Entry) :
    review check_7783ed141a44_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7783ed141a44_24 x :=
  witness _ _
example : tests check_7783ed141a44_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十八条（节选）　任何单位和个人不得违反规划将机动车停车设施改作他用。
普遍禁止
-/
def check_be2d2b58c510_18 : Rule := ⟨.publicActors, "任何单位和个人", "违反规划将机动车停车设施改作他用", true⟩
theorem rule_be2d2b58c510_18 (xs : List Entry) :
    review check_be2d2b58c510_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be2d2b58c510_18 x :=
  witness _ _
example : tests check_be2d2b58c510_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第九条（节选）　任何单位和个人都应当增强环境保护意识，遵守大气污染防治法律法规，自觉履行大气环境保护义务，践行绿色、低碳生活方式，积极参与保护大气环境的活动。
普遍义务
-/
def check_575e05332953_9 : Rule := ⟨.publicActors, "任何单位和个人都", "增强环境保护意识，遵守大气污染防治法律法规，自觉履行大气环境保护义务，践行绿色、低碳生活方式，积极参与保护大气环境的活动", false⟩
theorem rule_575e05332953_9 (xs : List Entry) :
    review check_575e05332953_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_575e05332953_9 x :=
  witness _ _
example : tests check_575e05332953_9 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
