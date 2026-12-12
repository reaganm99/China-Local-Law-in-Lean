import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第三条（节选）　住宅小区物业服务与管理坚持党建引领、政府监管、业主自治、协商共建的原则。
多项原则分项复核
-/
def check_2c1429b4073b_3 : Rule :=
  ⟨"住宅小区物业服务与管理", "坚持", "党建引领", "政府监管", ["业主自治", "协商共建"]⟩
theorem rule_2c1429b4073b_3 (e : Evidence) :
    review check_2c1429b4073b_3 e = .met ↔ confirmed check_2c1429b4073b_3 e :=
  met_iff check_2c1429b4073b_3 e
example : tests check_2c1429b4073b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第四条（节选）　恐龙地质遗迹保护遵循保护为主、科研优先、统筹规划、合理利用的原则。
多项原则分项复核
-/
def check_3641c42cccde_4 : Rule :=
  ⟨"恐龙地质遗迹保护", "遵循", "保护为主", "科研优先", ["统筹规划", "合理利用"]⟩
theorem rule_3641c42cccde_4 (e : Evidence) :
    review check_3641c42cccde_4 e = .met ↔ confirmed check_3641c42cccde_4 e :=
  met_iff check_3641c42cccde_4 e
example : tests check_3641c42cccde_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第四条（节选）　扬尘污染防治应当坚持预防为主、系统治理、损害担责的原则，
多项原则分项复核
-/
def check_9ac9a2dbc9d8_4 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "预防为主", "系统治理", ["损害担责"]⟩
theorem rule_9ac9a2dbc9d8_4 (e : Evidence) :
    review check_9ac9a2dbc9d8_4 e = .met ↔ confirmed check_9ac9a2dbc9d8_4 e :=
  met_iff check_9ac9a2dbc9d8_4 e
example : tests check_9ac9a2dbc9d8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、系统推进、奖惩结合的原则，
多项原则分项复核
-/
def check_5a029a726531_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "系统推进", ["奖惩结合"]⟩
theorem rule_5a029a726531_3 (e : Evidence) :
    review check_5a029a726531_3 e = .met ↔ confirmed check_5a029a726531_3 e :=
  met_iff check_5a029a726531_3 e
example : tests check_5a029a726531_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第四条（节选）　武当山古建筑群保护工作坚持保护为主、科学规划、合理利用、严格管理的方针，遵循不改变文物原状、修旧如旧、最小干预等文物保护原则。
多项原则分项复核
-/
def check_9e6c0abf6ecb_4 : Rule :=
  ⟨"武当山古建筑群保护工作坚持保护为主、科学规划、合理利用、严格管理的方针，", "遵循", "不改变文物原状", "修旧如旧", ["最小干预等文物保护"]⟩
theorem rule_9e6c0abf6ecb_4 (e : Evidence) :
    review check_9e6c0abf6ecb_4 e = .met ↔ confirmed check_9e6c0abf6ecb_4 e :=
  met_iff check_9e6c0abf6ecb_4 e
example : tests check_9e6c0abf6ecb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
