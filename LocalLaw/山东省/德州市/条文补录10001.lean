import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第四条（节选）　制定地方性法规应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进本市经济发展和社会建设提供法治保障。
义务限定核对·原则要求
-/
def check_36473c9b213a_4 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进本市经济发展和社会建设提供法治保障"⟩
theorem rule_36473c9b213a_4 (e : Evidence) :
    (review check_36473c9b213a_4 e = .matched ↔
      e.scope check_36473c9b213a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_36473c9b213a_4.conduct = .yes ∧ e.qualification check_36473c9b213a_4.aspect check_36473c9b213a_4.conduct = .yes) ∧
    (review check_36473c9b213a_4 e = .wrongQualification ↔
      e.scope check_36473c9b213a_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_36473c9b213a_4.conduct = .yes ∧ e.qualification check_36473c9b213a_4.aspect check_36473c9b213a_4.conduct = .no) :=
  outcomes check_36473c9b213a_4 e
example : tests check_36473c9b213a_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第十四条（节选）　新建居民住宅应当按照一户一表、水表出户、计量到户的要求进行设计和建设。
义务限定核对·依据或标准
-/
def check_85f4f6db0340_14 : Rule :=
  ⟨"新建居民住宅应当", .basis, "按照一户一表、水表出户、计量到户的要求进行设计和建设"⟩
theorem rule_85f4f6db0340_14 (e : Evidence) :
    (review check_85f4f6db0340_14 e = .matched ↔
      e.scope check_85f4f6db0340_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_85f4f6db0340_14.conduct = .yes ∧ e.qualification check_85f4f6db0340_14.aspect check_85f4f6db0340_14.conduct = .yes) ∧
    (review check_85f4f6db0340_14 e = .wrongQualification ↔
      e.scope check_85f4f6db0340_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_85f4f6db0340_14.conduct = .yes ∧ e.qualification check_85f4f6db0340_14.aspect check_85f4f6db0340_14.conduct = .no) :=
  outcomes check_85f4f6db0340_14 e
example : tests check_85f4f6db0340_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
