import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第三条（节选）　太平湖风景区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_11481a4da9fc_3 : Rule :=
  ⟨"太平湖风景区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_11481a4da9fc_3 (e : Evidence) :
    review check_11481a4da9fc_3 e = .met ↔ confirmed check_11481a4da9fc_3 e :=
  met_iff check_11481a4da9fc_3 e
example : tests check_11481a4da9fc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第五条（节选）　徽州文书档案保护工作实行统一领导、分级管理、保护为主、合理利用的原则，
多项原则分项复核
-/
def check_29a86f92f04e_5 : Rule :=
  ⟨"徽州文书档案保护工作", "实行", "统一领导", "分级管理", ["保护为主", "合理利用"]⟩
theorem rule_29a86f92f04e_5 (e : Evidence) :
    review check_29a86f92f04e_5 e = .met ↔ confirmed check_29a86f92f04e_5 e :=
  met_iff check_29a86f92f04e_5 e
example : tests check_29a86f92f04e_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第四条（节选）　文明行为促进工作应当坚持党委领导、政府推进、社会共治原则，
多项原则分项复核
-/
def check_96bf4bd3dc1d_4 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "党委领导", "政府推进", ["社会共治"]⟩
theorem rule_96bf4bd3dc1d_4 (e : Evidence) :
    review check_96bf4bd3dc1d_4 e = .met ↔ confirmed check_96bf4bd3dc1d_4 e :=
  met_iff check_96bf4bd3dc1d_4 e
example : tests check_96bf4bd3dc1d_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第四条（节选）　松材线虫病防治工作，遵循预防为主、综合治理、科学防控、分类施策、依法监管的原则，
多项原则分项复核
-/
def check_664bf67f0ee1_4 : Rule :=
  ⟨"松材线虫病防治工作，", "遵循", "预防为主", "综合治理", ["科学防控", "分类施策", "依法监管"]⟩
theorem rule_664bf67f0ee1_4 (e : Evidence) :
    review check_664bf67f0ee1_4 e = .met ↔ confirmed check_664bf67f0ee1_4 e :=
  met_iff check_664bf67f0ee1_4 e
example : tests check_664bf67f0ee1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
