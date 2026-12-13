import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第八条（节选）　地方铁路新建、改建、扩建、大中修、拆除以及与铁路线路接轨等工程项目的建设单位应当依照国家、省规定的铁路基本建设程序与技术标准组织建设。
义务限定核对·依据或标准
-/
def check_970e82d344b8_8 : Rule :=
  ⟨"地方铁路新建、改建、扩建、大中修、拆除以及与铁路线路接轨等工程项目的建设单位应当", .basis, "依照国家、省规定的铁路基本建设程序与技术标准组织建设"⟩
theorem rule_970e82d344b8_8 (e : Evidence) :
    (review check_970e82d344b8_8 e = .matched ↔
      e.scope check_970e82d344b8_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_970e82d344b8_8.conduct = .yes ∧ e.qualification check_970e82d344b8_8.aspect check_970e82d344b8_8.conduct = .yes) ∧
    (review check_970e82d344b8_8 e = .wrongQualification ↔
      e.scope check_970e82d344b8_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_970e82d344b8_8.conduct = .yes ∧ e.qualification check_970e82d344b8_8.aspect check_970e82d344b8_8.conduct = .no) :=
  outcomes check_970e82d344b8_8 e
example : tests check_970e82d344b8_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第七条（节选）　土葬改革区内死者的遗体应当在县级人民政府指定区域内深葬。
义务限定核对·时间地点或场合
-/
def check_7540a8dd8169_7 : Rule :=
  ⟨"土葬改革区内死者的遗体应当", .occasion, "在县级人民政府指定区域内深葬"⟩
theorem rule_7540a8dd8169_7 (e : Evidence) :
    (review check_7540a8dd8169_7 e = .matched ↔
      e.scope check_7540a8dd8169_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_7540a8dd8169_7.conduct = .yes ∧ e.qualification check_7540a8dd8169_7.aspect check_7540a8dd8169_7.conduct = .yes) ∧
    (review check_7540a8dd8169_7 e = .wrongQualification ↔
      e.scope check_7540a8dd8169_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_7540a8dd8169_7.conduct = .yes ∧ e.qualification check_7540a8dd8169_7.aspect check_7540a8dd8169_7.conduct = .no) :=
  outcomes check_7540a8dd8169_7 e
example : tests check_7540a8dd8169_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
