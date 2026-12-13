import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第六十条（节选）　市人民政府规章的审查程序，按照《河南省各级人民代表大会常务委员会规范性文件备案审查条例》等有关规定执行。
按明文援引核对办理
-/
def check_5839faa4836e_60 : Rule :=
  ⟨"市人民政府规章的审查程序，", "按照", "《河南省各级人民代表大会常务委员会规范性文件备案审查条例》等有关规定", "执行", .direct⟩
theorem rule_5839faa4836e_60 (e : Evidence) :
    review check_5839faa4836e_60 e = success check_5839faa4836e_60.mode ↔
    e.scope check_5839faa4836e_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5839faa4836e_60.authority = .yes ∧ e.version check_5839faa4836e_60.authority = .yes ∧
    route check_5839faa4836e_60 e = .yes ∧ e.performed check_5839faa4836e_60.act = .yes ∧
    e.conformity check_5839faa4836e_60.authority check_5839faa4836e_60.act = .yes :=
  success_iff check_5839faa4836e_60 e
example : tests check_5839faa4836e_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十四条（节选）　大型户外广告的设置应当报经市容环境卫生行政主管部门同意，并按照有关规定办理审批手续。
按明文援引核对办理
-/
def check_c9df224107f8_14 : Rule :=
  ⟨"大型户外广告的设置应当报经市容环境卫生行政主管部门同意，并", "按照", "有关规定", "办理审批手续", .direct⟩
theorem rule_c9df224107f8_14 (e : Evidence) :
    review check_c9df224107f8_14 e = success check_c9df224107f8_14.mode ↔
    e.scope check_c9df224107f8_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c9df224107f8_14.authority = .yes ∧ e.version check_c9df224107f8_14.authority = .yes ∧
    route check_c9df224107f8_14 e = .yes ∧ e.performed check_c9df224107f8_14.act = .yes ∧
    e.conformity check_c9df224107f8_14.authority check_c9df224107f8_14.act = .yes :=
  success_iff check_c9df224107f8_14 e
example : tests check_c9df224107f8_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
