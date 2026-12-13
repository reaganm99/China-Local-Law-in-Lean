import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第四条（节选）　传统村落保护与利用应当坚持党委领导、政府主导，村民自治、社会参与，科学规划、整体保护，因地制宜、合理利用的原则。
义务限定核对·原则要求
-/
def check_7e4f1afb9755_4 : Rule :=
  ⟨"传统村落保护与利用应当", .principle, "坚持党委领导、政府主导，村民自治、社会参与，科学规划、整体保护，因地制宜、合理利用的原则"⟩
theorem rule_7e4f1afb9755_4 (e : Evidence) :
    (review check_7e4f1afb9755_4 e = .matched ↔
      e.scope check_7e4f1afb9755_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_7e4f1afb9755_4.conduct = .yes ∧ e.qualification check_7e4f1afb9755_4.aspect check_7e4f1afb9755_4.conduct = .yes) ∧
    (review check_7e4f1afb9755_4 e = .wrongQualification ↔
      e.scope check_7e4f1afb9755_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_7e4f1afb9755_4.conduct = .yes ∧ e.qualification check_7e4f1afb9755_4.aspect check_7e4f1afb9755_4.conduct = .no) :=
  outcomes check_7e4f1afb9755_4 e
example : tests check_7e4f1afb9755_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_43791976b6d3_35 : Rule :=
  ⟨"列入常务委员会会议议程的法规案，除特殊情况外，常务委员会办事机构应当", .occasion, "在会议举行的七日前将法规草案及相关材料发给常务委员会组成人员"⟩
theorem rule_43791976b6d3_35 (e : Evidence) :
    (review check_43791976b6d3_35 e = .matched ↔
      e.scope check_43791976b6d3_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_43791976b6d3_35.conduct = .yes ∧ e.qualification check_43791976b6d3_35.aspect check_43791976b6d3_35.conduct = .yes) ∧
    (review check_43791976b6d3_35 e = .wrongQualification ↔
      e.scope check_43791976b6d3_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_43791976b6d3_35.conduct = .yes ∧ e.qualification check_43791976b6d3_35.aspect check_43791976b6d3_35.conduct = .no) :=
  outcomes check_43791976b6d3_35 e
example : tests check_43791976b6d3_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
