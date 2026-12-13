import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第十九条（节选）　地名标志的材质、规格、形式应当符合国家标准。
义务限定核对·依据或标准
-/
def check_6990b51241d3_19 : Rule :=
  ⟨"地名标志的材质、规格、形式应当", .basis, "符合国家标准"⟩
theorem rule_6990b51241d3_19 (e : Evidence) :
    (review check_6990b51241d3_19 e = .matched ↔
      e.scope check_6990b51241d3_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_6990b51241d3_19.conduct = .yes ∧ e.qualification check_6990b51241d3_19.aspect check_6990b51241d3_19.conduct = .yes) ∧
    (review check_6990b51241d3_19 e = .wrongQualification ↔
      e.scope check_6990b51241d3_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_6990b51241d3_19.conduct = .yes ∧ e.qualification check_6990b51241d3_19.aspect check_6990b51241d3_19.conduct = .no) :=
  outcomes check_6990b51241d3_19 e
example : tests check_6990b51241d3_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三十五条（节选）　旅行社应当依照法律、法规的规定投保旅行社责任险。
义务限定核对·依据或标准
-/
def check_9154d71e5356_35 : Rule :=
  ⟨"旅行社应当", .basis, "依照法律、法规的规定投保旅行社责任险"⟩
theorem rule_9154d71e5356_35 (e : Evidence) :
    (review check_9154d71e5356_35 e = .matched ↔
      e.scope check_9154d71e5356_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_9154d71e5356_35.conduct = .yes ∧ e.qualification check_9154d71e5356_35.aspect check_9154d71e5356_35.conduct = .yes) ∧
    (review check_9154d71e5356_35 e = .wrongQualification ↔
      e.scope check_9154d71e5356_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_9154d71e5356_35.conduct = .yes ∧ e.qualification check_9154d71e5356_35.aspect check_9154d71e5356_35.conduct = .no) :=
  outcomes check_9154d71e5356_35 e
example : tests check_9154d71e5356_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第十一条（节选）　部门档案馆和企业事业单位档案馆应当按照档案行政管理部门规定的范围收集和保管档案。
义务限定核对·依据或标准
-/
def check_3bcc3d766935_11 : Rule :=
  ⟨"部门档案馆和企业事业单位档案馆应当", .basis, "按照档案行政管理部门规定的范围收集和保管档案"⟩
theorem rule_3bcc3d766935_11 (e : Evidence) :
    (review check_3bcc3d766935_11 e = .matched ↔
      e.scope check_3bcc3d766935_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_3bcc3d766935_11.conduct = .yes ∧ e.qualification check_3bcc3d766935_11.aspect check_3bcc3d766935_11.conduct = .yes) ∧
    (review check_3bcc3d766935_11 e = .wrongQualification ↔
      e.scope check_3bcc3d766935_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_3bcc3d766935_11.conduct = .yes ∧ e.qualification check_3bcc3d766935_11.aspect check_3bcc3d766935_11.conduct = .no) :=
  outcomes check_3bcc3d766935_11 e
example : tests check_3bcc3d766935_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
