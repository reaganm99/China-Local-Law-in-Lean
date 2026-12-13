import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第三条（节选）　城市绿化应当坚持以人为本、生态优先、以水定绿、规划引领、因地制宜、建管并重的原则，注重自然景观与历史文化统一协调，体现地域特色，实现人居环境与自然的和谐。
义务限定核对·原则要求
-/
def check_5a6c76bd6ca1_3 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持以人为本、生态优先、以水定绿、规划引领、因地制宜、建管并重的原则，注重自然景观与历史文化统一协调，体现地域特色，实现人居环境与自然的和谐"⟩
theorem rule_5a6c76bd6ca1_3 (e : Evidence) :
    (review check_5a6c76bd6ca1_3 e = .matched ↔
      e.scope check_5a6c76bd6ca1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6c76bd6ca1_3.conduct = .yes ∧ e.qualification check_5a6c76bd6ca1_3.aspect check_5a6c76bd6ca1_3.conduct = .yes) ∧
    (review check_5a6c76bd6ca1_3 e = .wrongQualification ↔
      e.scope check_5a6c76bd6ca1_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6c76bd6ca1_3.conduct = .yes ∧ e.qualification check_5a6c76bd6ca1_3.aspect check_5a6c76bd6ca1_3.conduct = .no) :=
  outcomes check_5a6c76bd6ca1_3 e
example : tests check_5a6c76bd6ca1_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十七条（节选）　信用主体受到表彰奖励、志愿服务、慈善捐赠等守信信息应当依法或者经本人同意后公开。
义务限定核对·依据或标准
-/
def check_409d5a319aa2_47 : Rule :=
  ⟨"信用主体受到表彰奖励、志愿服务、慈善捐赠等守信信息应当", .basis, "依法或者经本人同意后公开"⟩
theorem rule_409d5a319aa2_47 (e : Evidence) :
    (review check_409d5a319aa2_47 e = .matched ↔
      e.scope check_409d5a319aa2_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_409d5a319aa2_47.conduct = .yes ∧ e.qualification check_409d5a319aa2_47.aspect check_409d5a319aa2_47.conduct = .yes) ∧
    (review check_409d5a319aa2_47 e = .wrongQualification ↔
      e.scope check_409d5a319aa2_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_409d5a319aa2_47.conduct = .yes ∧ e.qualification check_409d5a319aa2_47.aspect check_409d5a319aa2_47.conduct = .no) :=
  outcomes check_409d5a319aa2_47 e
example : tests check_409d5a319aa2_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
