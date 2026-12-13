import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十五条（节选）　其他区域架设的各类杆管线应当符合行业标准和市容标准。
义务限定核对·依据或标准
-/
def check_e4c724de63d9_15 : Rule :=
  ⟨"其他区域架设的各类杆管线应当", .basis, "符合行业标准和市容标准"⟩
theorem rule_e4c724de63d9_15 (e : Evidence) :
    (review check_e4c724de63d9_15 e = .matched ↔
      e.scope check_e4c724de63d9_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_e4c724de63d9_15.conduct = .yes ∧ e.qualification check_e4c724de63d9_15.aspect check_e4c724de63d9_15.conduct = .yes) ∧
    (review check_e4c724de63d9_15 e = .wrongQualification ↔
      e.scope check_e4c724de63d9_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_e4c724de63d9_15.conduct = .yes ∧ e.qualification check_e4c724de63d9_15.aspect check_e4c724de63d9_15.conduct = .no) :=
  outcomes check_e4c724de63d9_15 e
example : tests check_e4c724de63d9_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十一条（节选）　广播、电视、报刊、新兴媒体等应当坚持正确舆论导向，拓展传播渠道，加强公益宣传，弘扬红色文化，增强全社会的红色资源保护传承意识。
义务限定核对·原则要求
-/
def check_4236045c0ac9_31 : Rule :=
  ⟨"广播、电视、报刊、新兴媒体等应当", .principle, "坚持正确舆论导向，拓展传播渠道，加强公益宣传，弘扬红色文化，增强全社会的红色资源保护传承意识"⟩
theorem rule_4236045c0ac9_31 (e : Evidence) :
    (review check_4236045c0ac9_31 e = .matched ↔
      e.scope check_4236045c0ac9_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_4236045c0ac9_31.conduct = .yes ∧ e.qualification check_4236045c0ac9_31.aspect check_4236045c0ac9_31.conduct = .yes) ∧
    (review check_4236045c0ac9_31 e = .wrongQualification ↔
      e.scope check_4236045c0ac9_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_4236045c0ac9_31.conduct = .yes ∧ e.qualification check_4236045c0ac9_31.aspect check_4236045c0ac9_31.conduct = .no) :=
  outcomes check_4236045c0ac9_31 e
example : tests check_4236045c0ac9_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
