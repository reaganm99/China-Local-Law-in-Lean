import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三条（节选）　城乡社区治理工作应当坚持党的领导、固本强基，以人为本、服务居民，改革创新、依法治理，城乡统筹、协调发展，因地制宜、突出特色的原则。
义务限定核对·原则要求
-/
def check_dc728825f41d_3 : Rule :=
  ⟨"城乡社区治理工作应当", .principle, "坚持党的领导、固本强基，以人为本、服务居民，改革创新、依法治理，城乡统筹、协调发展，因地制宜、突出特色的原则"⟩
theorem rule_dc728825f41d_3 (e : Evidence) :
    (review check_dc728825f41d_3 e = .matched ↔
      e.scope check_dc728825f41d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_dc728825f41d_3.conduct = .yes ∧ e.qualification check_dc728825f41d_3.aspect check_dc728825f41d_3.conduct = .yes) ∧
    (review check_dc728825f41d_3 e = .wrongQualification ↔
      e.scope check_dc728825f41d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_dc728825f41d_3.conduct = .yes ∧ e.qualification check_dc728825f41d_3.aspect check_dc728825f41d_3.conduct = .no) :=
  outcomes check_dc728825f41d_3 e
example : tests check_dc728825f41d_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第三条（节选）　城市绿化应当坚持以人为本、生态优先、因地制宜、科学规划、建管并重、全民参与，注重自然山水风貌保护，体现地域历史人文特色。
义务限定核对·原则要求
-/
def check_413eaeab29a8_3 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持以人为本、生态优先、因地制宜、科学规划、建管并重、全民参与，注重自然山水风貌保护，体现地域历史人文特色"⟩
theorem rule_413eaeab29a8_3 (e : Evidence) :
    (review check_413eaeab29a8_3 e = .matched ↔
      e.scope check_413eaeab29a8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_413eaeab29a8_3.conduct = .yes ∧ e.qualification check_413eaeab29a8_3.aspect check_413eaeab29a8_3.conduct = .yes) ∧
    (review check_413eaeab29a8_3 e = .wrongQualification ↔
      e.scope check_413eaeab29a8_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_413eaeab29a8_3.conduct = .yes ∧ e.qualification check_413eaeab29a8_3.aspect check_413eaeab29a8_3.conduct = .no) :=
  outcomes check_413eaeab29a8_3 e
example : tests check_413eaeab29a8_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第二十三条（节选）　取得河道采砂许可证的采砂人应当按照许可证规定的开采地点、期限、范围、深度、数量、作业方式等进行采砂。
义务限定核对·依据或标准
-/
def check_2438e3e147ed_23 : Rule :=
  ⟨"取得河道采砂许可证的采砂人应当", .basis, "按照许可证规定的开采地点、期限、范围、深度、数量、作业方式等进行采砂"⟩
theorem rule_2438e3e147ed_23 (e : Evidence) :
    (review check_2438e3e147ed_23 e = .matched ↔
      e.scope check_2438e3e147ed_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_2438e3e147ed_23.conduct = .yes ∧ e.qualification check_2438e3e147ed_23.aspect check_2438e3e147ed_23.conduct = .yes) ∧
    (review check_2438e3e147ed_23 e = .wrongQualification ↔
      e.scope check_2438e3e147ed_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_2438e3e147ed_23.conduct = .yes ∧ e.qualification check_2438e3e147ed_23.aspect check_2438e3e147ed_23.conduct = .no) :=
  outcomes check_2438e3e147ed_23 e
example : tests check_2438e3e147ed_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
