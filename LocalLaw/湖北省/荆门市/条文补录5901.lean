import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第三条（节选）　屈家岭遗址保护，应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_7f8ef39a9961_3 : Rule :=
  ⟨"屈家岭遗址保护，应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_7f8ef39a9961_3 (e : Evidence) :
    review check_7f8ef39a9961_3 e = .met ↔ confirmed check_7f8ef39a9961_3 e :=
  met_iff check_7f8ef39a9961_3 e
example : tests check_7f8ef39a9961_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三条（节选）　文明行为促进工作应当遵循以人为本、社会共治、奖惩并举的原则，
多项原则分项复核
-/
def check_9d27e3a0d5f8_3 : Rule :=
  ⟨"文明行为促进工作应当", "遵循", "以人为本", "社会共治", ["奖惩并举"]⟩
theorem rule_9d27e3a0d5f8_3 (e : Evidence) :
    review check_9d27e3a0d5f8_3 e = .met ↔ confirmed check_9d27e3a0d5f8_3 e :=
  met_iff check_9d27e3a0d5f8_3 e
example : tests check_9d27e3a0d5f8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十三条（节选）　在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时，坚持公平公开、便民利民、稳定连续的原则，
多项原则分项复核
-/
def check_9d27e3a0d5f8_23 : Rule :=
  ⟨"在制定经济社会政策、重大改革措施以及与群众利益密切相关政策时，", "坚持", "公平公开", "便民利民", ["稳定连续"]⟩
theorem rule_9d27e3a0d5f8_23 (e : Evidence) :
    review check_9d27e3a0d5f8_23 e = .met ↔ confirmed check_9d27e3a0d5f8_23 e :=
  met_iff check_9d27e3a0d5f8_23 e
example : tests check_9d27e3a0d5f8_23 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第三条（节选）　既有住宅加装电梯应当坚持党建引领，遵循业主自愿、政府引导、兼顾各方、保障安全的原则。
多项原则分项复核
-/
def check_4f107cc1857d_3 : Rule :=
  ⟨"既有住宅加装电梯应当坚持党建引领，", "遵循", "业主自愿", "政府引导", ["兼顾各方", "保障安全"]⟩
theorem rule_4f107cc1857d_3 (e : Evidence) :
    review check_4f107cc1857d_3 e = .met ↔ confirmed check_4f107cc1857d_3 e :=
  met_iff check_4f107cc1857d_3 e
example : tests check_4f107cc1857d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文节选
第三条（节选）　长湖流域保护和发展，应当坚持生态优先、绿色发展，遵循统筹协调、科学规划、系统治理、协同推进的原则，
多项原则分项复核
-/
def check_855748727ad2_3 : Rule :=
  ⟨"长湖流域保护和发展，应当坚持生态优先、绿色发展，", "遵循", "统筹协调", "科学规划", ["系统治理", "协同推进"]⟩
theorem rule_855748727ad2_3 (e : Evidence) :
    review check_855748727ad2_3 e = .met ↔ confirmed check_855748727ad2_3 e :=
  met_iff check_855748727ad2_3 e
example : tests check_855748727ad2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
