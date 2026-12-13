import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
原文节选
第五条（节选）　制定地方性法规应当坚持正确处理改革、发展、稳定的关系，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
义务限定核对·原则要求
-/
def check_1a1ff0c24bb8_5 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持正确处理改革、发展、稳定的关系，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_1a1ff0c24bb8_5 (e : Evidence) :
    (review check_1a1ff0c24bb8_5 e = .matched ↔
      e.scope check_1a1ff0c24bb8_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_1a1ff0c24bb8_5.conduct = .yes ∧ e.qualification check_1a1ff0c24bb8_5.aspect check_1a1ff0c24bb8_5.conduct = .yes) ∧
    (review check_1a1ff0c24bb8_5 e = .wrongQualification ↔
      e.scope check_1a1ff0c24bb8_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_1a1ff0c24bb8_5.conduct = .yes ∧ e.qualification check_1a1ff0c24bb8_5.aspect check_1a1ff0c24bb8_5.conduct = .no) :=
  outcomes check_1a1ff0c24bb8_5 e
example : tests check_1a1ff0c24bb8_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第七条（节选）　国家工作人员、教育工作者、人大代表、政协委员和公众人物应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_47f0f1481999_7 : Rule :=
  ⟨"国家工作人员、教育工作者、人大代表、政协委员和公众人物应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_47f0f1481999_7 (e : Evidence) :
    (review check_47f0f1481999_7 e = .matched ↔
      e.scope check_47f0f1481999_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_47f0f1481999_7.conduct = .yes ∧ e.qualification check_47f0f1481999_7.aspect check_47f0f1481999_7.conduct = .yes) ∧
    (review check_47f0f1481999_7 e = .wrongQualification ↔
      e.scope check_47f0f1481999_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_47f0f1481999_7.conduct = .yes ∧ e.qualification check_47f0f1481999_7.aspect check_47f0f1481999_7.conduct = .no) :=
  outcomes check_47f0f1481999_7 e
example : tests check_47f0f1481999_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
