import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第一条（节选）　为了改善农牧区人居环境，建设宜居宜业和美乡村，根据《中华人民共和国乡村振兴促进法》《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_03f029b654ac_1 : Rule :=
  ⟨["改善农牧区人居环境", "建设宜居宜业和美乡村"], some "根据《中华人民共和国乡村振兴促进法》《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》等法律法规", some "结合自治州实际"⟩
theorem rule_03f029b654ac_1 (e : Review) :
    linked check_03f029b654ac_1 e = true ↔ e.sameVersion = true ∧ check_03f029b654ac_1.goals ≠ [] ∧
      (∀ g ∈ check_03f029b654ac_1.goals, e.supported g = true) ∧
      (∀ s, check_03f029b654ac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_03f029b654ac_1.background = some s → e.identified s = true) :=
  linked_iff check_03f029b654ac_1 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第一条（节选）　为了保护自治州冷湖天文观测环境，建设冷湖赛什腾山国际一流天文观测基地，根据《中华人民共和国科学技术进步法》《气象设施和气象探测环境保护条例》等法律、法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_96408371ba92_1 : Rule :=
  ⟨["保护自治州冷湖天文观测环境", "建设冷湖赛什腾山国际一流天文观测基地"], some "根据《中华人民共和国科学技术进步法》《气象设施和气象探测环境保护条例》等法律、法规", some "结合自治州实际"⟩
theorem rule_96408371ba92_1 (e : Review) :
    linked check_96408371ba92_1 e = true ↔ e.sameVersion = true ∧ check_96408371ba92_1.goals ≠ [] ∧
      (∀ g ∈ check_96408371ba92_1.goals, e.supported g = true) ∧
      (∀ s, check_96408371ba92_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_96408371ba92_1.background = some s → e.identified s = true) :=
  linked_iff check_96408371ba92_1 e
set_option maxRecDepth 4096 in
example : tests check_96408371ba92_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第一条（节选）　为了保护和改善天峻县木里矿区（以下简称木里矿区）生态环境，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国青藏高原生态保护法》《青海省生态环境保护条例》和有关法律法规，结合木里矿区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7316a843c8e0_1 : Rule :=
  ⟨["保护和改善天峻县木里矿区（以下简称木里矿区）生态环境", "推进生态文明建设", "促进人与自然和谐共生"], some "根据《中华人民共和国环境保护法》《中华人民共和国青藏高原生态保护法》《青海省生态环境保护条例》和有关法律法规", some "结合木里矿区实际"⟩
theorem rule_7316a843c8e0_1 (e : Review) :
    linked check_7316a843c8e0_1 e = true ↔ e.sameVersion = true ∧ check_7316a843c8e0_1.goals ≠ [] ∧
      (∀ g ∈ check_7316a843c8e0_1.goals, e.supported g = true) ∧
      (∀ s, check_7316a843c8e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7316a843c8e0_1.background = some s → e.identified s = true) :=
  linked_iff check_7316a843c8e0_1 e
set_option maxRecDepth 4096 in
example : tests check_7316a843c8e0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第一条（节选）　为了加强餐厨垃圾管理，促进餐厨垃圾减量化产生、资源化利用和无害化处理，保障食品安全和公众身体健康，根据《中华人民共和国固体废物污染环境防治法》和《城市市容和环境卫生管理条例》等法律、行政法规，结合自治州实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bbb4d94bbf9f_1 : Rule :=
  ⟨["加强餐厨垃圾管理", "促进餐厨垃圾减量化产生、资源化利用和无害化处理", "保障食品安全和公众身体健康"], some "根据《中华人民共和国固体废物污染环境防治法》和《城市市容和环境卫生管理条例》等法律、行政法规", some "结合自治州实际"⟩
theorem rule_bbb4d94bbf9f_1 (e : Review) :
    linked check_bbb4d94bbf9f_1 e = true ↔ e.sameVersion = true ∧ check_bbb4d94bbf9f_1.goals ≠ [] ∧
      (∀ g ∈ check_bbb4d94bbf9f_1.goals, e.supported g = true) ∧
      (∀ s, check_bbb4d94bbf9f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bbb4d94bbf9f_1.background = some s → e.identified s = true) :=
  linked_iff check_bbb4d94bbf9f_1 e
set_option maxRecDepth 4096 in
example : tests check_bbb4d94bbf9f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
