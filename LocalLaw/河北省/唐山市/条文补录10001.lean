import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三条（节选）　旅游资源的利用应当坚持保护优先、合理有序开发，实现经济效益、社会效益、生态效益相互促进、共同提升。
义务限定核对·原则要求
-/
def check_7d91180beef9_3 : Rule :=
  ⟨"旅游资源的利用应当", .principle, "坚持保护优先、合理有序开发，实现经济效益、社会效益、生态效益相互促进、共同提升"⟩
theorem rule_7d91180beef9_3 (e : Evidence) :
    (review check_7d91180beef9_3 e = .matched ↔
      e.scope check_7d91180beef9_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d91180beef9_3.conduct = .yes ∧ e.qualification check_7d91180beef9_3.aspect check_7d91180beef9_3.conduct = .yes) ∧
    (review check_7d91180beef9_3 e = .wrongQualification ↔
      e.scope check_7d91180beef9_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_7d91180beef9_3.conduct = .yes ∧ e.qualification check_7d91180beef9_3.aspect check_7d91180beef9_3.conduct = .no) :=
  outcomes check_7d91180beef9_3 e
example : tests check_7d91180beef9_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十四条（节选）　幼儿园应当在保证安全的前提下，开展适合幼儿特点的健身活动。
义务限定核对·时间地点或场合
-/
def check_3a09da08384f_14 : Rule :=
  ⟨"幼儿园应当", .occasion, "在保证安全的前提下，开展适合幼儿特点的健身活动"⟩
theorem rule_3a09da08384f_14 (e : Evidence) :
    (review check_3a09da08384f_14 e = .matched ↔
      e.scope check_3a09da08384f_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_3a09da08384f_14.conduct = .yes ∧ e.qualification check_3a09da08384f_14.aspect check_3a09da08384f_14.conduct = .yes) ∧
    (review check_3a09da08384f_14 e = .wrongQualification ↔
      e.scope check_3a09da08384f_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_3a09da08384f_14.conduct = .yes ∧ e.qualification check_3a09da08384f_14.aspect check_3a09da08384f_14.conduct = .no) :=
  outcomes check_3a09da08384f_14 e
example : tests check_3a09da08384f_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第四条（节选）　城市绿化应当坚持生态优先、因地制宜、科学规划、建管并重的原则，实现生态效益、社会效益、经济效益相统一，建设海绵型城市绿地，促进自然生态与人居环境可持续发展。
义务限定核对·原则要求
-/
def check_5a6112abb562_4 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持生态优先、因地制宜、科学规划、建管并重的原则，实现生态效益、社会效益、经济效益相统一，建设海绵型城市绿地，促进自然生态与人居环境可持续发展"⟩
theorem rule_5a6112abb562_4 (e : Evidence) :
    (review check_5a6112abb562_4 e = .matched ↔
      e.scope check_5a6112abb562_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6112abb562_4.conduct = .yes ∧ e.qualification check_5a6112abb562_4.aspect check_5a6112abb562_4.conduct = .yes) ∧
    (review check_5a6112abb562_4 e = .wrongQualification ↔
      e.scope check_5a6112abb562_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_5a6112abb562_4.conduct = .yes ∧ e.qualification check_5a6112abb562_4.aspect check_5a6112abb562_4.conduct = .no) :=
  outcomes check_5a6112abb562_4 e
example : tests check_5a6112abb562_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第九条（节选）　业主大会、业主委员会、物业服务人等应当在社区党组织的领导下依法依规开展物业管理活动，接受居民委员会、村民委员会的指导和监督。
义务限定核对·时间地点或场合
-/
def check_25c00395baee_9 : Rule :=
  ⟨"业主大会、业主委员会、物业服务人等应当", .occasion, "在社区党组织的领导下依法依规开展物业管理活动，接受居民委员会、村民委员会的指导和监督"⟩
theorem rule_25c00395baee_9 (e : Evidence) :
    (review check_25c00395baee_9 e = .matched ↔
      e.scope check_25c00395baee_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_25c00395baee_9.conduct = .yes ∧ e.qualification check_25c00395baee_9.aspect check_25c00395baee_9.conduct = .yes) ∧
    (review check_25c00395baee_9 e = .wrongQualification ↔
      e.scope check_25c00395baee_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_25c00395baee_9.conduct = .yes ∧ e.qualification check_25c00395baee_9.aspect check_25c00395baee_9.conduct = .no) :=
  outcomes check_25c00395baee_9 e
example : tests check_25c00395baee_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
