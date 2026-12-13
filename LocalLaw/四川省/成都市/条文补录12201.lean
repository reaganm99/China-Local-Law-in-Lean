import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第一条（节选）　为了加强城乡供水管理服务，保障生活、生产以及其他用水，助力公园城市示范区建设，促进经济社会高质量发展，根据国务院《城市供水条例》、《四川省城市供水条例》、《四川省村镇供水条例》等法律、法规，结合成都市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2b41c3236617_1 : Rule :=
  ⟨["加强城乡供水管理服务", "保障生活、生产以及其他用水", "助力公园城市示范区建设", "促进经济社会高质量发展"], some "根据国务院《城市供水条例》、《四川省城市供水条例》、《四川省村镇供水条例》等法律、法规", some "结合成都市实际"⟩
theorem rule_2b41c3236617_1 (e : Review) :
    linked check_2b41c3236617_1 e = true ↔ e.sameVersion = true ∧ check_2b41c3236617_1.goals ≠ [] ∧
      (∀ g ∈ check_2b41c3236617_1.goals, e.supported g = true) ∧
      (∀ s, check_2b41c3236617_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b41c3236617_1.background = some s → e.identified s = true) :=
  linked_iff check_2b41c3236617_1 e
set_option maxRecDepth 4096 in
example : tests check_2b41c3236617_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第一条（节选）　为了加强公园的规划、建设、管理和保护，促进公园事业的发展，改善生态环境，美化城市，根据国务院《城市绿化条例》、《四川省城市园林绿化条例》等法律、法规的有关规定，结合成都市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_150ddaea0c1c_1 : Rule :=
  ⟨["加强公园的规划、建设、管理和保护", "促进公园事业的发展", "改善生态环境", "美化城市"], some "根据国务院《城市绿化条例》、《四川省城市园林绿化条例》等法律、法规的有关规定", some "结合成都市实际"⟩
theorem rule_150ddaea0c1c_1 (e : Review) :
    linked check_150ddaea0c1c_1 e = true ↔ e.sameVersion = true ∧ check_150ddaea0c1c_1.goals ≠ [] ∧
      (∀ g ∈ check_150ddaea0c1c_1.goals, e.supported g = true) ∧
      (∀ s, check_150ddaea0c1c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_150ddaea0c1c_1.background = some s → e.identified s = true) :=
  linked_iff check_150ddaea0c1c_1 e
set_option maxRecDepth 4096 in
example : tests check_150ddaea0c1c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第一条（节选）　为了规范户外广告和招牌的规划、设置和管理，根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等法律、法规的规定，结合成都市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1d3a7abe210d_1 : Rule :=
  ⟨["规范户外广告和招牌的规划、设置和管理"], some "根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》和国务院《城市市容和环境卫生管理条例》等法律、法规的规定", some "结合成都市实际"⟩
theorem rule_1d3a7abe210d_1 (e : Review) :
    linked check_1d3a7abe210d_1 e = true ↔ e.sameVersion = true ∧ check_1d3a7abe210d_1.goals ≠ [] ∧
      (∀ g ∈ check_1d3a7abe210d_1.goals, e.supported g = true) ∧
      (∀ s, check_1d3a7abe210d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1d3a7abe210d_1.background = some s → e.identified s = true) :=
  linked_iff check_1d3a7abe210d_1 e
set_option maxRecDepth 4096 in
example : tests check_1d3a7abe210d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
