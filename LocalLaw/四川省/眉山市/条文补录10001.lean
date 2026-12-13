import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第二十五条（节选）　具备国家规定的安全标准的三苏遗址遗迹应当向社会公众开放。
义务限定核对·接收方
-/
def check_75ab04cb9e41_25 : Rule :=
  ⟨"具备国家规定的安全标准的三苏遗址遗迹应当", .recipient, "向社会公众开放"⟩
theorem rule_75ab04cb9e41_25 (e : Evidence) :
    (review check_75ab04cb9e41_25 e = .matched ↔
      e.scope check_75ab04cb9e41_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_75ab04cb9e41_25.conduct = .yes ∧ e.qualification check_75ab04cb9e41_25.aspect check_75ab04cb9e41_25.conduct = .yes) ∧
    (review check_75ab04cb9e41_25 e = .wrongQualification ↔
      e.scope check_75ab04cb9e41_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_75ab04cb9e41_25.conduct = .yes ∧ e.qualification check_75ab04cb9e41_25.aspect check_75ab04cb9e41_25.conduct = .no) :=
  outcomes check_75ab04cb9e41_25 e
example : tests check_75ab04cb9e41_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十一条（节选）　有关部门在接到投诉举报后应当依法及时调查处理。
义务限定核对·依据或标准
-/
def check_e94d9ca5beb4_11 : Rule :=
  ⟨"有关部门在接到投诉举报后应当", .basis, "依法及时调查处理"⟩
theorem rule_e94d9ca5beb4_11 (e : Evidence) :
    (review check_e94d9ca5beb4_11 e = .matched ↔
      e.scope check_e94d9ca5beb4_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_e94d9ca5beb4_11.conduct = .yes ∧ e.qualification check_e94d9ca5beb4_11.aspect check_e94d9ca5beb4_11.conduct = .yes) ∧
    (review check_e94d9ca5beb4_11 e = .wrongQualification ↔
      e.scope check_e94d9ca5beb4_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_e94d9ca5beb4_11.conduct = .yes ∧ e.qualification check_e94d9ca5beb4_11.aspect check_e94d9ca5beb4_11.conduct = .no) :=
  outcomes check_e94d9ca5beb4_11 e
example : tests check_e94d9ca5beb4_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十三条（节选）　地下水型集中式饮用水水源保护区的划定应当根据含水介质类型、埋藏深度、承压状况、开采现状以及水源地傍河或者非傍河等综合因素确定。
义务限定核对·依据或标准
-/
def check_004236776583_13 : Rule :=
  ⟨"地下水型集中式饮用水水源保护区的划定应当", .basis, "根据含水介质类型、埋藏深度、承压状况、开采现状以及水源地傍河或者非傍河等综合因素确定"⟩
theorem rule_004236776583_13 (e : Evidence) :
    (review check_004236776583_13 e = .matched ↔
      e.scope check_004236776583_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_004236776583_13.conduct = .yes ∧ e.qualification check_004236776583_13.aspect check_004236776583_13.conduct = .yes) ∧
    (review check_004236776583_13 e = .wrongQualification ↔
      e.scope check_004236776583_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_004236776583_13.conduct = .yes ∧ e.qualification check_004236776583_13.aspect check_004236776583_13.conduct = .no) :=
  outcomes check_004236776583_13 e
example : tests check_004236776583_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
