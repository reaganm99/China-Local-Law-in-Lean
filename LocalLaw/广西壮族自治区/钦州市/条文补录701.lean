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

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第二十三条（节选）　本市各级人民政府应当对农贸市场周边的临时摊点进行综合治理，加强服务和统一规划，促进临时摊点进入农贸市场经营。
各级职责
-/
def check_9e8259f8f749_23 : Rule := ⟨.localLevels, "本市各级人民政府", "对农贸市场周边的临时摊点进行综合治理，加强服务和统一规划，促进临时摊点进入农贸市场经营", false⟩
theorem rule_9e8259f8f749_23 (xs : List Entry) :
    review check_9e8259f8f749_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e8259f8f749_23 x :=
  witness _ _
example : tests check_9e8259f8f749_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第十三条（节选）　任何单位和个人不得损坏、移位、挪用设置在城市道路和其他公共场所上的窨井盖、渠盖。
普遍禁止
-/
def check_b837ab368e97_13 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、移位、挪用设置在城市道路和其他公共场所上的窨井盖、渠盖", true⟩
theorem rule_b837ab368e97_13 (xs : List Entry) :
    review check_b837ab368e97_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b837ab368e97_13 x :=
  witness _ _
example : tests check_b837ab368e97_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二十条（节选）　任何单位和个人不得擅自设置、占用、撤除公共停车泊位或者在公共停车泊位上设置路障、锥筒、地锁等阻碍车辆停放的设施。
普遍禁止
-/
def check_b837ab368e97_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、占用、撤除公共停车泊位或者在公共停车泊位上设置路障、锥筒、地锁等阻碍车辆停放的设施", true⟩
theorem rule_b837ab368e97_20 (xs : List Entry) :
    review check_b837ab368e97_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b837ab368e97_20 x :=
  witness _ _
example : tests check_b837ab368e97_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第八条（节选）　村民委员会、居民委员会应当成立用水户协会等用水组织，动员村民、居民等积极参与饮用水水源保护，协助各级人民政府和有关部门依法做好饮用水水源保护工作。
村居委员会职责
-/
def check_6f5d7de4f754_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "成立用水户协会等用水组织，动员村民、居民等积极参与饮用水水源保护，协助各级人民政府和有关部门依法做好饮用水水源保护工作", false⟩
theorem rule_6f5d7de4f754_8 (xs : List Entry) :
    review check_6f5d7de4f754_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f5d7de4f754_8 x :=
  witness _ _
example : tests check_6f5d7de4f754_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
