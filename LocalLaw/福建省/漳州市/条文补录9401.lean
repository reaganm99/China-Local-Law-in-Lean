import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第三十二条（节选）　漳州市人民政府依照本条例规定制定漳州古城保护管理细则。
按明文援引核对办理
-/
def check_ee2e672cd247_32 : Rule :=
  ⟨"漳州市人民政府", "依照", "本条例规定", "制定漳州古城保护管理细则", .direct⟩
theorem rule_ee2e672cd247_32 (e : Evidence) :
    review check_ee2e672cd247_32 e = success check_ee2e672cd247_32.mode ↔
    e.scope check_ee2e672cd247_32.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ee2e672cd247_32.authority = .yes ∧ e.version check_ee2e672cd247_32.authority = .yes ∧
    route check_ee2e672cd247_32 e = .yes ∧ e.performed check_ee2e672cd247_32.act = .yes ∧
    e.conformity check_ee2e672cd247_32.authority check_ee2e672cd247_32.act = .yes :=
  success_iff check_ee2e672cd247_32 e
example : tests check_ee2e672cd247_32 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第十条（节选）　除直接涉及国家安全、公共安全、金融业审慎监管、生态环境保护和直接关系人身健康、生命财产安全的以及重要涉外等风险较大、纠错成本较高、损害难以挽回的行政许可事项外，政务服务机构对能够通过事中事后监管达到行政许可条件且不会产生严重后果的行政许可事项，可以按照有关规定采取告知承诺的方式办理。
按明文援引核对办理
-/
def check_04c9c217521d_10 : Rule :=
  ⟨"除直接涉及国家安全、公共安全、金融业审慎监管、生态环境保护和直接关系人身健康、生命财产安全的以及重要涉外等风险较大、纠错成本较高、损害难以挽回的行政许可事项外，政务服务机构对能够通过事中事后监管达到行政许可条件且不会产生严重后果的行政许可事项，可以", "按照", "有关规定", "采取告知承诺的方式办理", .direct⟩
theorem rule_04c9c217521d_10 (e : Evidence) :
    review check_04c9c217521d_10 e = success check_04c9c217521d_10.mode ↔
    e.scope check_04c9c217521d_10.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_04c9c217521d_10.authority = .yes ∧ e.version check_04c9c217521d_10.authority = .yes ∧
    route check_04c9c217521d_10 e = .yes ∧ e.performed check_04c9c217521d_10.act = .yes ∧
    e.conformity check_04c9c217521d_10.authority check_04c9c217521d_10.act = .yes :=
  success_iff check_04c9c217521d_10 e
example : tests check_04c9c217521d_10 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
