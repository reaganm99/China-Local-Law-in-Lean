import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力，推进政府治理体系和治理能力现代化建设，推动经济社会高质量发展，根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律、法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d25c599932f0_1 : Rule :=
  ⟨["持续优化营商环境", "维护市场主体合法权益", "激发市场主体活力", "推进政府治理体系和治理能力现代化建设", "推动经济社会高质量发展"], some "根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》、《四川省优化营商环境条例》等法律、法规", some "结合凉山彝族自治州（以下简称自治州）实际"⟩
theorem rule_d25c599932f0_1 (e : Review) :
    linked check_d25c599932f0_1 e = true ↔ e.sameVersion = true ∧ check_d25c599932f0_1.goals ≠ [] ∧
      (∀ g ∈ check_d25c599932f0_1.goals, e.supported g = true) ∧
      (∀ s, check_d25c599932f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d25c599932f0_1.background = some s → e.identified s = true) :=
  linked_iff check_d25c599932f0_1 e
set_option maxRecDepth 4096 in
example : tests check_d25c599932f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造和维护整洁、优美、文明的生活、工作环境，促进经济社会可持续发展，加快建设美丽幸福文明和谐新凉山，根据《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等相关法律法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_5fbb5c80a713_1 : Rule :=
  ⟨["加强城市市容和环境卫生管理", "创造和维护整洁、优美、文明的生活、工作环境", "促进经济社会可持续发展", "加快建设美丽幸福文明和谐新凉山"], some "根据《中华人民共和国城乡规划法》《城市市容和环境卫生管理条例》《四川省城乡环境综合治理条例》等相关法律法规", some "结合凉山彝族自治州（以下简称自治州）实际"⟩
theorem rule_5fbb5c80a713_1 (e : Review) :
    linked check_5fbb5c80a713_1 e = true ↔ e.sameVersion = true ∧ check_5fbb5c80a713_1.goals ≠ [] ∧
      (∀ g ∈ check_5fbb5c80a713_1.goals, e.supported g = true) ∧
      (∀ s, check_5fbb5c80a713_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5fbb5c80a713_1.background = some s → e.identified s = true) :=
  linked_iff check_5fbb5c80a713_1 e
set_option maxRecDepth 4096 in
example : tests check_5fbb5c80a713_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第一条（节选）　为了加强安宁河流域保护，优化水资源配置，强化耕地保护，促进资源合理高效利用，保障生态安全，牢固树立和践行绿水青山就是金山银山的理念，推进安宁河流域高质量发展，根据《中华人民共和国长江保护法》、《中华人民共和国土地管理法》、《中华人民共和国水污染防治法》等法律、法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_25d18bb74d44_1 : Rule :=
  ⟨["加强安宁河流域保护", "优化水资源配置", "强化耕地保护", "促进资源合理高效利用", "保障生态安全", "牢固树立和践行绿水青山就是金山银山的理念", "推进安宁河流域高质量发展"], some "根据《中华人民共和国长江保护法》、《中华人民共和国土地管理法》、《中华人民共和国水污染防治法》等法律、法规", some "结合凉山彝族自治州（以下简称自治州）实际"⟩
theorem rule_25d18bb74d44_1 (e : Review) :
    linked check_25d18bb74d44_1 e = true ↔ e.sameVersion = true ∧ check_25d18bb74d44_1.goals ≠ [] ∧
      (∀ g ∈ check_25d18bb74d44_1.goals, e.supported g = true) ∧
      (∀ s, check_25d18bb74d44_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25d18bb74d44_1.background = some s → e.identified s = true) :=
  linked_iff check_25d18bb74d44_1 e
set_option maxRecDepth 4096 in
example : tests check_25d18bb74d44_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，铸牢中华民族共同体意识，引导和促进文明行为，提升公民文明素养，促进社会文明进步，根据宪法和有关法律、法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_73fb3fb68f61_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "铸牢中华民族共同体意识", "引导和促进文明行为", "提升公民文明素养", "促进社会文明进步"], some "根据宪法和有关法律、法规", some "结合凉山彝族自治州（以下简称自治州）实际"⟩
theorem rule_73fb3fb68f61_1 (e : Review) :
    linked check_73fb3fb68f61_1 e = true ↔ e.sameVersion = true ∧ check_73fb3fb68f61_1.goals ≠ [] ∧
      (∀ g ∈ check_73fb3fb68f61_1.goals, e.supported g = true) ∧
      (∀ s, check_73fb3fb68f61_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_73fb3fb68f61_1.background = some s → e.identified s = true) :=
  linked_iff check_73fb3fb68f61_1 e
set_option maxRecDepth 4096 in
example : tests check_73fb3fb68f61_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
