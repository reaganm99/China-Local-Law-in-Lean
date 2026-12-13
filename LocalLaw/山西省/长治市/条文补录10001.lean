import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第七条（节选）　国家机关、企业事业单位、社会组织和新闻媒体应当践行社会主义核心价值观，开展敬老、养老、助老宣传教育，倡导健康养老新理念，在全社会营造尊重、关心、帮助老年人的良好氛围。
义务限定核对·原则要求
-/
def check_2a31c16b0e0b_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会组织和新闻媒体应当", .principle, "践行社会主义核心价值观，开展敬老、养老、助老宣传教育，倡导健康养老新理念，在全社会营造尊重、关心、帮助老年人的良好氛围"⟩
theorem rule_2a31c16b0e0b_7 (e : Evidence) :
    (review check_2a31c16b0e0b_7 e = .matched ↔
      e.scope check_2a31c16b0e0b_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_2a31c16b0e0b_7.conduct = .yes ∧ e.qualification check_2a31c16b0e0b_7.aspect check_2a31c16b0e0b_7.conduct = .yes) ∧
    (review check_2a31c16b0e0b_7 e = .wrongQualification ↔
      e.scope check_2a31c16b0e0b_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_2a31c16b0e0b_7.conduct = .yes ∧ e.qualification check_2a31c16b0e0b_7.aspect check_2a31c16b0e0b_7.conduct = .no) :=
  outcomes check_2a31c16b0e0b_7 e
example : tests check_2a31c16b0e0b_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第十条（节选）　地方立法经费应当由市人民政府列入本级财政预算予以保障。
义务限定核对·实施方
-/
def check_ff67299ea24b_10 : Rule :=
  ⟨"地方立法经费应当", .executor, "由市人民政府列入本级财政预算予以保障"⟩
theorem rule_ff67299ea24b_10 (e : Evidence) :
    (review check_ff67299ea24b_10 e = .matched ↔
      e.scope check_ff67299ea24b_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff67299ea24b_10.conduct = .yes ∧ e.qualification check_ff67299ea24b_10.aspect check_ff67299ea24b_10.conduct = .yes) ∧
    (review check_ff67299ea24b_10 e = .wrongQualification ↔
      e.scope check_ff67299ea24b_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ff67299ea24b_10.conduct = .yes ∧ e.qualification check_ff67299ea24b_10.aspect check_ff67299ea24b_10.conduct = .no) :=
  outcomes check_ff67299ea24b_10 e
example : tests check_ff67299ea24b_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
