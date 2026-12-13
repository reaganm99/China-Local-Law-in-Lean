import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公众人身安全，维护公共秩序和环境卫生，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3d12b3eb342e_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公众人身安全，维护公共秩序和环境卫生", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3d12b3eb342e_1 (e : Point → Fact) :
    review check_3d12b3eb342e_1 e = .consistent ↔
    e (.aim check_3d12b3eb342e_1.purpose) = .yes ∧ e (.localFacts check_3d12b3eb342e_1.locality) = .yes ∧
    (∀ s ∈ check_3d12b3eb342e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3d12b3eb342e_1.general, e (.general s) = .yes) :=
  consistent_iff check_3d12b3eb342e_1 e
example : tests check_3d12b3eb342e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第一条（节选）　为了加强城市建筑外立面管理，提升城市环境品质，彰显城市风格，根据《城市市容和环境卫生管理条例》《吉林省城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6e7b49deac7d_1 : Rule :=
  ⟨"加强城市建筑外立面管理，提升城市环境品质，彰显城市风格", ["城市市容和环境卫生管理条例", "吉林省城市市容和环境卫生管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_6e7b49deac7d_1 (e : Point → Fact) :
    review check_6e7b49deac7d_1 e = .consistent ↔
    e (.aim check_6e7b49deac7d_1.purpose) = .yes ∧ e (.localFacts check_6e7b49deac7d_1.locality) = .yes ∧
    (∀ s ∈ check_6e7b49deac7d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6e7b49deac7d_1.general, e (.general s) = .yes) :=
  consistent_iff check_6e7b49deac7d_1 e
example : tests check_6e7b49deac7d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第一条（节选）　为了强化城市绿化管理，加强城市生态环境建设，创建良好的人居环境，促进可持续发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d5bbabc1c327_1 : Rule :=
  ⟨"强化城市绿化管理，加强城市生态环境建设，创建良好的人居环境，促进可持续发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_d5bbabc1c327_1 (e : Point → Fact) :
    review check_d5bbabc1c327_1 e = .consistent ↔
    e (.aim check_d5bbabc1c327_1.purpose) = .yes ∧ e (.localFacts check_d5bbabc1c327_1.locality) = .yes ∧
    (∀ s ∈ check_d5bbabc1c327_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d5bbabc1c327_1.general, e (.general s) = .yes) :=
  consistent_iff check_d5bbabc1c327_1 e
example : tests check_d5bbabc1c327_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，引导促进文明行为，提升公民文明素质和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4bd7faafca9d_1 : Rule :=
  ⟨"弘扬和践行社会主义核心价值观，引导促进文明行为，提升公民文明素质和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4bd7faafca9d_1 (e : Point → Fact) :
    review check_4bd7faafca9d_1 e = .consistent ↔
    e (.aim check_4bd7faafca9d_1.purpose) = .yes ∧ e (.localFacts check_4bd7faafca9d_1.locality) = .yes ∧
    (∀ s ∈ check_4bd7faafca9d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4bd7faafca9d_1.general, e (.general s) = .yes) :=
  consistent_iff check_4bd7faafca9d_1 e
example : tests check_4bd7faafca9d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第一条（节选）　为了加强河道垃圾治理，维护河道环境卫生，保持水体清洁，优化生态环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5e7102f40bf4_1 : Rule :=
  ⟨"加强河道垃圾治理，维护河道环境卫生，保持水体清洁，优化生态环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_5e7102f40bf4_1 (e : Point → Fact) :
    review check_5e7102f40bf4_1 e = .consistent ↔
    e (.aim check_5e7102f40bf4_1.purpose) = .yes ∧ e (.localFacts check_5e7102f40bf4_1.locality) = .yes ∧
    (∀ s ∈ check_5e7102f40bf4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5e7102f40bf4_1.general, e (.general s) = .yes) :=
  consistent_iff check_5e7102f40bf4_1 e
example : tests check_5e7102f40bf4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第一条（节选）　为了加强对煤矿文化遗产的保护，展示煤矿特色的生产过程，纪念煤矿在辽源市建立、发展和繁荣过程中的重大贡献，传承煤矿历史文化，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_734a06b70d45_1 : Rule :=
  ⟨"加强对煤矿文化遗产的保护，展示煤矿特色的生产过程，纪念煤矿在辽源市建立、发展和繁荣过程中的重大贡献，传承煤矿历史文化", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_734a06b70d45_1 (e : Point → Fact) :
    review check_734a06b70d45_1 e = .consistent ↔
    e (.aim check_734a06b70d45_1.purpose) = .yes ∧ e (.localFacts check_734a06b70d45_1.locality) = .yes ∧
    (∀ s ∈ check_734a06b70d45_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_734a06b70d45_1.general, e (.general s) = .yes) :=
  consistent_iff check_734a06b70d45_1 e
example : tests check_734a06b70d45_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
