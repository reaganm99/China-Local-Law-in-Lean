import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第四条（节选）　古城保护遵循统筹规划、整体保护、科学管理、合理利用的原则。
多项原则分项复核
-/
def check_be6abbd573cf_4 : Rule :=
  ⟨"古城保护", "遵循", "统筹规划", "整体保护", ["科学管理", "合理利用"]⟩
theorem rule_be6abbd573cf_4 (e : Evidence) :
    review check_be6abbd573cf_4 e = .met ↔ confirmed check_be6abbd573cf_4 e :=
  met_iff check_be6abbd573cf_4 e
example : tests check_be6abbd573cf_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第四条（节选）　扬尘污染防治应当坚持预防为主、防治结合、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_7c25b2964ba1_4 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_7c25b2964ba1_4 (e : Evidence) :
    review check_7c25b2964ba1_4 e = .met ↔ confirmed check_7c25b2964ba1_4 e :=
  met_iff check_7c25b2964ba1_4 e
example : tests check_7c25b2964ba1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第三条（节选）　长湖流域保护和发展，应当坚持生态优先、绿色发展，遵循统筹协调、科学规划、系统治理、协同推进的原则，
多项原则分项复核
-/
def check_da85bf6c716e_3 : Rule :=
  ⟨"长湖流域保护和发展，应当坚持生态优先、绿色发展，", "遵循", "统筹协调", "科学规划", ["系统治理", "协同推进"]⟩
theorem rule_da85bf6c716e_3 (e : Evidence) :
    review check_da85bf6c716e_3 e = .met ↔ confirmed check_da85bf6c716e_3 e :=
  met_iff check_da85bf6c716e_3 e
example : tests check_da85bf6c716e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
