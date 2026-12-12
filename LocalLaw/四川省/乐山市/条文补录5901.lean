import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第三条（节选）　乐山大佛的保护和管理，应当坚持生态优先、绿色发展，遵循保护第一、科学规划、严格管理、永续利用的原则，
多项原则分项复核
-/
def check_97f6520b1cbd_3 : Rule :=
  ⟨"乐山大佛的保护和管理，应当坚持生态优先、绿色发展，", "遵循", "保护第一", "科学规划", ["严格管理", "永续利用"]⟩
theorem rule_97f6520b1cbd_3 (e : Evidence) :
    review check_97f6520b1cbd_3 e = .met ↔ confirmed check_97f6520b1cbd_3 e :=
  met_iff check_97f6520b1cbd_3 e
example : tests check_97f6520b1cbd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十一条（节选）　严格遵循先规划、后许可、再建设的原则，
多项原则分项复核
-/
def check_97f6520b1cbd_21 : Rule :=
  ⟨"严格", "遵循", "先规划", "后许可", ["再建设"]⟩
theorem rule_97f6520b1cbd_21 (e : Evidence) :
    review check_97f6520b1cbd_21 e = .met ↔ confirmed check_97f6520b1cbd_21 e :=
  met_iff check_97f6520b1cbd_21 e
example : tests check_97f6520b1cbd_21 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第三条（节选）　主城区的规划建设管理工作应当尊重城市发展规律，统筹发展和安全，遵循城乡统筹、合理布局、节约用地、集约发展和先规划后建设的原则，
多项原则分项复核
-/
def check_df4e2491fc71_3 : Rule :=
  ⟨"主城区的规划建设管理工作应当尊重城市发展规律，统筹发展和安全，", "遵循", "城乡统筹", "合理布局", ["节约用地", "集约发展和先规划后建设"]⟩
theorem rule_df4e2491fc71_3 (e : Evidence) :
    review check_df4e2491fc71_3 e = .met ↔ confirmed check_df4e2491fc71_3 e :=
  met_iff check_df4e2491fc71_3 e
example : tests check_df4e2491fc71_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第三条（节选）　扬尘污染防治坚持全民共治、源头防治、标本兼治、科学施治、厉行法治的原则，
多项原则分项复核
-/
def check_cedce146adaa_3 : Rule :=
  ⟨"扬尘污染防治", "坚持", "全民共治", "源头防治", ["标本兼治", "科学施治", "厉行法治"]⟩
theorem rule_cedce146adaa_3 (e : Evidence) :
    review check_cedce146adaa_3 e = .met ↔ confirmed check_cedce146adaa_3 e :=
  met_iff check_cedce146adaa_3 e
example : tests check_cedce146adaa_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三条（节选）　峨眉山的保护和管理，应当坚持生态优先、绿色发展，遵循保护第一、科学规划、严格管理、永续利用的原则，
多项原则分项复核
-/
def check_6ddf28d3f5e0_3 : Rule :=
  ⟨"峨眉山的保护和管理，应当坚持生态优先、绿色发展，", "遵循", "保护第一", "科学规划", ["严格管理", "永续利用"]⟩
theorem rule_6ddf28d3f5e0_3 (e : Evidence) :
    review check_6ddf28d3f5e0_3 e = .met ↔ confirmed check_6ddf28d3f5e0_3 e :=
  met_iff check_6ddf28d3f5e0_3 e
example : tests check_6ddf28d3f5e0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十四条（节选）　严格遵循先规划、后许可、再建设的原则，
多项原则分项复核
-/
def check_6ddf28d3f5e0_24 : Rule :=
  ⟨"严格", "遵循", "先规划", "后许可", ["再建设"]⟩
theorem rule_6ddf28d3f5e0_24 (e : Evidence) :
    review check_6ddf28d3f5e0_24 e = .met ↔ confirmed check_6ddf28d3f5e0_24 e :=
  met_iff check_6ddf28d3f5e0_24 e
example : tests check_6ddf28d3f5e0_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
