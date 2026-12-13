import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三条（节选）　儿童友好城市建设应当坚持中国共产党的领导，遵循儿童优先原则，坚持系统规划、协同推进，因地制宜、探索创新，城乡统筹、普惠共享。
义务限定核对·原则要求
-/
def check_d3c245e3de8e_3 : Rule :=
  ⟨"儿童友好城市建设应当", .principle, "坚持中国共产党的领导，遵循儿童优先原则，坚持系统规划、协同推进，因地制宜、探索创新，城乡统筹、普惠共享"⟩
theorem rule_d3c245e3de8e_3 (e : Evidence) :
    (review check_d3c245e3de8e_3 e = .matched ↔
      e.scope check_d3c245e3de8e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d3c245e3de8e_3.conduct = .yes ∧ e.qualification check_d3c245e3de8e_3.aspect check_d3c245e3de8e_3.conduct = .yes) ∧
    (review check_d3c245e3de8e_3 e = .wrongQualification ↔
      e.scope check_d3c245e3de8e_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d3c245e3de8e_3.conduct = .yes ∧ e.qualification check_d3c245e3de8e_3.aspect check_d3c245e3de8e_3.conduct = .no) :=
  outcomes check_d3c245e3de8e_3 e
example : tests check_d3c245e3de8e_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第三条（节选）　城市绿化应当坚持科学规划、生态优先、因地制宜、彰显特色、建管并重的原则，形成共建共治共享的长效机制，促进自然生态与人居环境可持续发展。
义务限定核对·原则要求
-/
def check_262b98132db9_3 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持科学规划、生态优先、因地制宜、彰显特色、建管并重的原则，形成共建共治共享的长效机制，促进自然生态与人居环境可持续发展"⟩
theorem rule_262b98132db9_3 (e : Evidence) :
    (review check_262b98132db9_3 e = .matched ↔
      e.scope check_262b98132db9_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_262b98132db9_3.conduct = .yes ∧ e.qualification check_262b98132db9_3.aspect check_262b98132db9_3.conduct = .yes) ∧
    (review check_262b98132db9_3 e = .wrongQualification ↔
      e.scope check_262b98132db9_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_262b98132db9_3.conduct = .yes ∧ e.qualification check_262b98132db9_3.aspect check_262b98132db9_3.conduct = .no) :=
  outcomes check_262b98132db9_3 e
example : tests check_262b98132db9_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
