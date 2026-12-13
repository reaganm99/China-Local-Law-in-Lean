import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十三条（节选）　车身污损严重的车辆应当在规定的时间段入城。
义务限定核对·时间地点或场合
-/
def check_aca150766727_33 : Rule :=
  ⟨"车身污损严重的车辆应当", .occasion, "在规定的时间段入城"⟩
theorem rule_aca150766727_33 (e : Evidence) :
    (review check_aca150766727_33 e = .matched ↔
      e.scope check_aca150766727_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_aca150766727_33.conduct = .yes ∧ e.qualification check_aca150766727_33.aspect check_aca150766727_33.conduct = .yes) ∧
    (review check_aca150766727_33 e = .wrongQualification ↔
      e.scope check_aca150766727_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_aca150766727_33.conduct = .yes ∧ e.qualification check_aca150766727_33.aspect check_aca150766727_33.conduct = .no) :=
  outcomes check_aca150766727_33 e
example : tests check_aca150766727_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十二条（节选）　饮用水水源保护区应当根据饮用水水源的地理位置、水源类型、水文、气象、地质特征、环境状况等因素，按照国家相关技术规范划定。
义务限定核对·依据或标准
-/
def check_a12d7e6b2700_12 : Rule :=
  ⟨"饮用水水源保护区应当", .basis, "根据饮用水水源的地理位置、水源类型、水文、气象、地质特征、环境状况等因素，按照国家相关技术规范划定"⟩
theorem rule_a12d7e6b2700_12 (e : Evidence) :
    (review check_a12d7e6b2700_12 e = .matched ↔
      e.scope check_a12d7e6b2700_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_a12d7e6b2700_12.conduct = .yes ∧ e.qualification check_a12d7e6b2700_12.aspect check_a12d7e6b2700_12.conduct = .yes) ∧
    (review check_a12d7e6b2700_12 e = .wrongQualification ↔
      e.scope check_a12d7e6b2700_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_a12d7e6b2700_12.conduct = .yes ∧ e.qualification check_a12d7e6b2700_12.aspect check_a12d7e6b2700_12.conduct = .no) :=
  outcomes check_a12d7e6b2700_12 e
example : tests check_a12d7e6b2700_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
