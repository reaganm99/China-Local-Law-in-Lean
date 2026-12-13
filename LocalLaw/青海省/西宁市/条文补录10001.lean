import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第四条（节选）　城市园林绿化应当坚持政府主导、公众参与，因地制宜、科学规划，保护优先、建管并重的原则。
义务限定核对·原则要求
-/
def check_1afd785b7837_4 : Rule :=
  ⟨"城市园林绿化应当", .principle, "坚持政府主导、公众参与，因地制宜、科学规划，保护优先、建管并重的原则"⟩
theorem rule_1afd785b7837_4 (e : Evidence) :
    (review check_1afd785b7837_4 e = .matched ↔
      e.scope check_1afd785b7837_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_1afd785b7837_4.conduct = .yes ∧ e.qualification check_1afd785b7837_4.aspect check_1afd785b7837_4.conduct = .yes) ∧
    (review check_1afd785b7837_4 e = .wrongQualification ↔
      e.scope check_1afd785b7837_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_1afd785b7837_4.conduct = .yes ∧ e.qualification check_1afd785b7837_4.aspect check_1afd785b7837_4.conduct = .no) :=
  outcomes check_1afd785b7837_4 e
example : tests check_1afd785b7837_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第十九条（节选）　殡仪馆、火葬场、殡仪服务站应当在许可的范围内承办遗体的运送、防腐、整容、冷藏、火化及骨灰存放等殡葬服务。
义务限定核对·时间地点或场合
-/
def check_907ec1880fad_19 : Rule :=
  ⟨"殡仪馆、火葬场、殡仪服务站应当", .occasion, "在许可的范围内承办遗体的运送、防腐、整容、冷藏、火化及骨灰存放等殡葬服务"⟩
theorem rule_907ec1880fad_19 (e : Evidence) :
    (review check_907ec1880fad_19 e = .matched ↔
      e.scope check_907ec1880fad_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_907ec1880fad_19.conduct = .yes ∧ e.qualification check_907ec1880fad_19.aspect check_907ec1880fad_19.conduct = .yes) ∧
    (review check_907ec1880fad_19 e = .wrongQualification ↔
      e.scope check_907ec1880fad_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_907ec1880fad_19.conduct = .yes ∧ e.qualification check_907ec1880fad_19.aspect check_907ec1880fad_19.conduct = .no) :=
  outcomes check_907ec1880fad_19 e
example : tests check_907ec1880fad_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
