import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第三条（节选）　城乡规划的编制,应当依据国民经济和社会发展规划，与土地利用、生态环境保护等规划相衔接，符合毕节试验区长远发展的需要。
义务限定核对·依据或标准
-/
def check_2022ca70e534_3 : Rule :=
  ⟨"城乡规划的编制,应当", .basis, "依据国民经济和社会发展规划，与土地利用、生态环境保护等规划相衔接，符合毕节试验区长远发展的需要"⟩
theorem rule_2022ca70e534_3 (e : Evidence) :
    (review check_2022ca70e534_3 e = .matched ↔
      e.scope check_2022ca70e534_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_2022ca70e534_3.conduct = .yes ∧ e.qualification check_2022ca70e534_3.aspect check_2022ca70e534_3.conduct = .yes) ∧
    (review check_2022ca70e534_3 e = .wrongQualification ↔
      e.scope check_2022ca70e534_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_2022ca70e534_3.conduct = .yes ∧ e.qualification check_2022ca70e534_3.aspect check_2022ca70e534_3.conduct = .no) :=
  outcomes check_2022ca70e534_3 e
example : tests check_2022ca70e534_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第三条（节选）　城市园林绿化应当坚持以人为本、生态优先、科学规划、因地制宜、建管并重的原则，注重生态效益、植物搭配和景观美化，体现本地文化特色。
义务限定核对·原则要求
-/
def check_5ffff0f50957_3 : Rule :=
  ⟨"城市园林绿化应当", .principle, "坚持以人为本、生态优先、科学规划、因地制宜、建管并重的原则，注重生态效益、植物搭配和景观美化，体现本地文化特色"⟩
theorem rule_5ffff0f50957_3 (e : Evidence) :
    (review check_5ffff0f50957_3 e = .matched ↔
      e.scope check_5ffff0f50957_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ffff0f50957_3.conduct = .yes ∧ e.qualification check_5ffff0f50957_3.aspect check_5ffff0f50957_3.conduct = .yes) ∧
    (review check_5ffff0f50957_3 e = .wrongQualification ↔
      e.scope check_5ffff0f50957_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ffff0f50957_3.conduct = .yes ∧ e.qualification check_5ffff0f50957_3.aspect check_5ffff0f50957_3.conduct = .no) :=
  outcomes check_5ffff0f50957_3 e
example : tests check_5ffff0f50957_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第十九条（节选）　城市园林绿化应当通过适宜本地气候和土壤的乔木、灌木、藤蔓、花草等植物科学合理配置，突出山水园林城市特色，注重主题公园建设，体现本地历史文化、少数民族文化等地域文化元素。
义务限定核对·行为方式
-/
def check_5ffff0f50957_19 : Rule :=
  ⟨"城市园林绿化应当", .means, "通过适宜本地气候和土壤的乔木、灌木、藤蔓、花草等植物科学合理配置，突出山水园林城市特色，注重主题公园建设，体现本地历史文化、少数民族文化等地域文化元素"⟩
theorem rule_5ffff0f50957_19 (e : Evidence) :
    (review check_5ffff0f50957_19 e = .matched ↔
      e.scope check_5ffff0f50957_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ffff0f50957_19.conduct = .yes ∧ e.qualification check_5ffff0f50957_19.aspect check_5ffff0f50957_19.conduct = .yes) ∧
    (review check_5ffff0f50957_19 e = .wrongQualification ↔
      e.scope check_5ffff0f50957_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ffff0f50957_19.conduct = .yes ∧ e.qualification check_5ffff0f50957_19.aspect check_5ffff0f50957_19.conduct = .no) :=
  outcomes check_5ffff0f50957_19 e
example : tests check_5ffff0f50957_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
