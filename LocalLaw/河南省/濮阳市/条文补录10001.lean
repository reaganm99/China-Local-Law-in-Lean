import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第八条（节选）　公共资源交易平台应当利用信息网络推进交易数字化，推行网上预约和服务事项办理，实现全流程电子化、透明化管理。
义务限定核对·行为方式
-/
def check_93f837e9c1b0_8 : Rule :=
  ⟨"公共资源交易平台应当", .means, "利用信息网络推进交易数字化，推行网上预约和服务事项办理，实现全流程电子化、透明化管理"⟩
theorem rule_93f837e9c1b0_8 (e : Evidence) :
    (review check_93f837e9c1b0_8 e = .matched ↔
      e.scope check_93f837e9c1b0_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_93f837e9c1b0_8.conduct = .yes ∧ e.qualification check_93f837e9c1b0_8.aspect check_93f837e9c1b0_8.conduct = .yes) ∧
    (review check_93f837e9c1b0_8 e = .wrongQualification ↔
      e.scope check_93f837e9c1b0_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_93f837e9c1b0_8.conduct = .yes ∧ e.qualification check_93f837e9c1b0_8.aspect check_93f837e9c1b0_8.conduct = .no) :=
  outcomes check_93f837e9c1b0_8 e
example : tests check_93f837e9c1b0_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二十一条（节选）　卫河流域水资源利用应当坚持节水优先、统筹兼顾、集约使用、精打细算，实行水量的统一分配与调度，优先满足居民生活用水，保障基本生态用水，统筹生产用水。
义务限定核对·原则要求
-/
def check_ade3587b5d82_21 : Rule :=
  ⟨"卫河流域水资源利用应当", .principle, "坚持节水优先、统筹兼顾、集约使用、精打细算，实行水量的统一分配与调度，优先满足居民生活用水，保障基本生态用水，统筹生产用水"⟩
theorem rule_ade3587b5d82_21 (e : Evidence) :
    (review check_ade3587b5d82_21 e = .matched ↔
      e.scope check_ade3587b5d82_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_ade3587b5d82_21.conduct = .yes ∧ e.qualification check_ade3587b5d82_21.aspect check_ade3587b5d82_21.conduct = .yes) ∧
    (review check_ade3587b5d82_21 e = .wrongQualification ↔
      e.scope check_ade3587b5d82_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_ade3587b5d82_21.conduct = .yes ∧ e.qualification check_ade3587b5d82_21.aspect check_ade3587b5d82_21.conduct = .no) :=
  outcomes check_ade3587b5d82_21 e
example : tests check_ade3587b5d82_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
