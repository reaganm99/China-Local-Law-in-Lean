import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第七条（节选）　国家工作人员、人大代表、政协委员、先进模范人物和社会公众人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_bc323a212755_7 : Rule :=
  ⟨"国家工作人员、人大代表、政协委员、先进模范人物和社会公众人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_bc323a212755_7 (e : Evidence) :
    (review check_bc323a212755_7 e = .matched ↔
      e.scope check_bc323a212755_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc323a212755_7.conduct = .yes ∧ e.qualification check_bc323a212755_7.aspect check_bc323a212755_7.conduct = .yes) ∧
    (review check_bc323a212755_7 e = .wrongQualification ↔
      e.scope check_bc323a212755_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_bc323a212755_7.conduct = .yes ∧ e.qualification check_bc323a212755_7.aspect check_bc323a212755_7.conduct = .no) :=
  outcomes check_bc323a212755_7 e
example : tests check_bc323a212755_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十九条（节选）　各级河湖长应当依法对其责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等管理保护工作予以组织领导、监督协调，督促或者建议政府及相关部门履行法定职责，解决其责任河湖管理保护存在的问题。
义务限定核对·依据或标准
-/
def check_5aec7c0eed10_19 : Rule :=
  ⟨"各级河湖长应当", .basis, "依法对其责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理等管理保护工作予以组织领导、监督协调，督促或者建议政府及相关部门履行法定职责，解决其责任河湖管理保护存在的问题"⟩
theorem rule_5aec7c0eed10_19 (e : Evidence) :
    (review check_5aec7c0eed10_19 e = .matched ↔
      e.scope check_5aec7c0eed10_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_5aec7c0eed10_19.conduct = .yes ∧ e.qualification check_5aec7c0eed10_19.aspect check_5aec7c0eed10_19.conduct = .yes) ∧
    (review check_5aec7c0eed10_19 e = .wrongQualification ↔
      e.scope check_5aec7c0eed10_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_5aec7c0eed10_19.conduct = .yes ∧ e.qualification check_5aec7c0eed10_19.aspect check_5aec7c0eed10_19.conduct = .no) :=
  outcomes check_5aec7c0eed10_19 e
example : tests check_5aec7c0eed10_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
