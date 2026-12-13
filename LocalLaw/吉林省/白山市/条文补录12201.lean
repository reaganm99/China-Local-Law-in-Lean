import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第一条（节选）　为了加强城市建筑外立面管理，保持城市建筑外立面的整洁美观，构建统一、和谐的城市风貌，根据《吉林省城乡规划条例》《吉林省城市市容和环境卫生管理条例》等相关规定，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d2c355d8f302_1 : Rule :=
  ⟨["加强城市建筑外立面管理", "保持城市建筑外立面的整洁美观", "构建统一、和谐的城市风貌"], some "根据《吉林省城乡规划条例》《吉林省城市市容和环境卫生管理条例》等相关规定", some "结合实际"⟩
theorem rule_d2c355d8f302_1 (e : Review) :
    linked check_d2c355d8f302_1 e = true ↔ e.sameVersion = true ∧ check_d2c355d8f302_1.goals ≠ [] ∧
      (∀ g ∈ check_d2c355d8f302_1.goals, e.supported g = true) ∧
      (∀ s, check_d2c355d8f302_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2c355d8f302_1.background = some s → e.identified s = true) :=
  linked_iff check_d2c355d8f302_1 e
set_option maxRecDepth 4096 in
example : tests check_d2c355d8f302_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第一条（节选）　为了规范户外广告和招牌设置管理，创建整洁、优美、安全的城市环境，根据《中华人民共和国城乡规划法》《中华人民共和国广告法》和国务院《城市市容和环境卫生管理条例》等法律法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_966d6c2c0b57_1 : Rule :=
  ⟨["规范户外广告和招牌设置管理", "创建整洁、优美、安全的城市环境"], some "根据《中华人民共和国城乡规划法》《中华人民共和国广告法》和国务院《城市市容和环境卫生管理条例》等法律法规", some "结合实际"⟩
theorem rule_966d6c2c0b57_1 (e : Review) :
    linked check_966d6c2c0b57_1 e = true ↔ e.sameVersion = true ∧ check_966d6c2c0b57_1.goals ≠ [] ∧
      (∀ g ∈ check_966d6c2c0b57_1.goals, e.supported g = true) ∧
      (∀ s, check_966d6c2c0b57_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_966d6c2c0b57_1.background = some s → e.identified s = true) :=
  linked_iff check_966d6c2c0b57_1 e
set_option maxRecDepth 4096 in
example : tests check_966d6c2c0b57_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第一条（节选）　为了加强城市环境卫生管理，创建整洁、优美、文明、宜居的城市环境，根据国务院《城市市容和环境卫生管理条例》《吉林省城市市容和环境卫生管理条例》等法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_042c20f82110_1 : Rule :=
  ⟨["加强城市环境卫生管理", "创建整洁、优美、文明、宜居的城市环境"], some "根据国务院《城市市容和环境卫生管理条例》《吉林省城市市容和环境卫生管理条例》等法规", some "结合实际"⟩
theorem rule_042c20f82110_1 (e : Review) :
    linked check_042c20f82110_1 e = true ↔ e.sameVersion = true ∧ check_042c20f82110_1.goals ≠ [] ∧
      (∀ g ∈ check_042c20f82110_1.goals, e.supported g = true) ∧
      (∀ s, check_042c20f82110_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_042c20f82110_1.background = some s → e.identified s = true) :=
  linked_iff check_042c20f82110_1 e
set_option maxRecDepth 4096 in
example : tests check_042c20f82110_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第一条（节选）　为了规范祭祀行为，树立文明祭祀新风，推进生态文明城市建设，根据《中华人民共和国大气污染防治法》《殡葬管理条例》等法律法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4dbe3a627dbe_1 : Rule :=
  ⟨["规范祭祀行为", "树立文明祭祀新风", "推进生态文明城市建设"], some "根据《中华人民共和国大气污染防治法》《殡葬管理条例》等法律法规", some "结合实际"⟩
theorem rule_4dbe3a627dbe_1 (e : Review) :
    linked check_4dbe3a627dbe_1 e = true ↔ e.sameVersion = true ∧ check_4dbe3a627dbe_1.goals ≠ [] ∧
      (∀ g ∈ check_4dbe3a627dbe_1.goals, e.supported g = true) ∧
      (∀ s, check_4dbe3a627dbe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4dbe3a627dbe_1.background = some s → e.identified s = true) :=
  linked_iff check_4dbe3a627dbe_1 e
set_option maxRecDepth 4096 in
example : tests check_4dbe3a627dbe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和引导文明行为，提高新时代公民文明素质，促进社会文明进步，根据有关法律法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bc323a212755_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "规范和引导文明行为", "提高新时代公民文明素质", "促进社会文明进步"], some "根据有关法律法规", some "结合实际"⟩
theorem rule_bc323a212755_1 (e : Review) :
    linked check_bc323a212755_1 e = true ↔ e.sameVersion = true ∧ check_bc323a212755_1.goals ≠ [] ∧
      (∀ g ∈ check_bc323a212755_1.goals, e.supported g = true) ∧
      (∀ s, check_bc323a212755_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc323a212755_1.background = some s → e.identified s = true) :=
  linked_iff check_bc323a212755_1 e
set_option maxRecDepth 4096 in
example : tests check_bc323a212755_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
