import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第二十四条（节选）　重点管理区的养犬人应当将超过限养数量且无法自行处置的犬只，送交犬只收容救助场所。
义务限定核对·处置对象
-/
def check_65ac9a69cffc_24 : Rule :=
  ⟨"重点管理区的养犬人应当", .subjectMatter, "将超过限养数量且无法自行处置的犬只，送交犬只收容救助场所"⟩
theorem rule_65ac9a69cffc_24 (e : Evidence) :
    (review check_65ac9a69cffc_24 e = .matched ↔
      e.scope check_65ac9a69cffc_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_65ac9a69cffc_24.conduct = .yes ∧ e.qualification check_65ac9a69cffc_24.aspect check_65ac9a69cffc_24.conduct = .yes) ∧
    (review check_65ac9a69cffc_24 e = .wrongQualification ↔
      e.scope check_65ac9a69cffc_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_65ac9a69cffc_24.conduct = .yes ∧ e.qualification check_65ac9a69cffc_24.aspect check_65ac9a69cffc_24.conduct = .no) :=
  outcomes check_65ac9a69cffc_24 e
example : tests check_65ac9a69cffc_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第三条（节选）　本市科技创新工作应当坚持科技创新在现代化建设全局中的核心地位，坚持高水平科技自立自强，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，建立健全从基础研究、应用研究、成果转化到产业化发展的科技创新链条，进一步完善创新链产业链资金链人才链深度融合的创新生态。
义务限定核对·原则要求
-/
def check_fe5095ff7cc8_3 : Rule :=
  ⟨"本市科技创新工作应当", .principle, "坚持科技创新在现代化建设全局中的核心地位，坚持高水平科技自立自强，面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，建立健全从基础研究、应用研究、成果转化到产业化发展的科技创新链条，进一步完善创新链产业链资金链人才链深度融合的创新生态"⟩
theorem rule_fe5095ff7cc8_3 (e : Evidence) :
    (review check_fe5095ff7cc8_3 e = .matched ↔
      e.scope check_fe5095ff7cc8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe5095ff7cc8_3.conduct = .yes ∧ e.qualification check_fe5095ff7cc8_3.aspect check_fe5095ff7cc8_3.conduct = .yes) ∧
    (review check_fe5095ff7cc8_3 e = .wrongQualification ↔
      e.scope check_fe5095ff7cc8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_fe5095ff7cc8_3.conduct = .yes ∧ e.qualification check_fe5095ff7cc8_3.aspect check_fe5095ff7cc8_3.conduct = .no) :=
  outcomes check_fe5095ff7cc8_3 e
example : tests check_fe5095ff7cc8_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
