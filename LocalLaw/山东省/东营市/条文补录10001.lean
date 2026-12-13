import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第四条（节选）　制定地方性法规应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障。
义务限定核对·原则要求
-/
def check_797c8ad1598d_4 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障"⟩
theorem rule_797c8ad1598d_4 (e : Evidence) :
    (review check_797c8ad1598d_4 e = .matched ↔
      e.scope check_797c8ad1598d_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_797c8ad1598d_4.conduct = .yes ∧ e.qualification check_797c8ad1598d_4.aspect check_797c8ad1598d_4.conduct = .yes) ∧
    (review check_797c8ad1598d_4 e = .wrongQualification ↔
      e.scope check_797c8ad1598d_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_797c8ad1598d_4.conduct = .yes ∧ e.qualification check_797c8ad1598d_4.aspect check_797c8ad1598d_4.conduct = .no) :=
  outcomes check_797c8ad1598d_4 e
example : tests check_797c8ad1598d_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十四条（节选）　用水计划应当根据行业用水定额、用水需求、近三年实际用水情况以及取水许可水量或者供水单位供水能力等进行核定。
义务限定核对·依据或标准
-/
def check_106482520aac_14 : Rule :=
  ⟨"用水计划应当", .basis, "根据行业用水定额、用水需求、近三年实际用水情况以及取水许可水量或者供水单位供水能力等进行核定"⟩
theorem rule_106482520aac_14 (e : Evidence) :
    (review check_106482520aac_14 e = .matched ↔
      e.scope check_106482520aac_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_106482520aac_14.conduct = .yes ∧ e.qualification check_106482520aac_14.aspect check_106482520aac_14.conduct = .yes) ∧
    (review check_106482520aac_14 e = .wrongQualification ↔
      e.scope check_106482520aac_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_106482520aac_14.conduct = .yes ∧ e.qualification check_106482520aac_14.aspect check_106482520aac_14.conduct = .no) :=
  outcomes check_106482520aac_14 e
example : tests check_106482520aac_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
