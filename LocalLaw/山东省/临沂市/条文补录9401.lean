import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第十五条（节选）　本市按照有关规定实行市场采购贸易方式，完善市场采购贸易服务平台功能，推行与市场采购贸易方式相适应的监管措施。
按明文援引核对办理
-/
def check_83876447cc30_15 : Rule :=
  ⟨"本市", "按照", "有关规定", "实行市场采购贸易方式，完善市场采购贸易服务平台功能，推行与市场采购贸易方式相适应的监管措施", .direct⟩
theorem rule_83876447cc30_15 (e : Evidence) :
    review check_83876447cc30_15 e = success check_83876447cc30_15.mode ↔
    e.scope check_83876447cc30_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_83876447cc30_15.authority = .yes ∧ e.version check_83876447cc30_15.authority = .yes ∧
    route check_83876447cc30_15 e = .yes ∧ e.performed check_83876447cc30_15.act = .yes ∧
    e.conformity check_83876447cc30_15.authority check_83876447cc30_15.act = .yes :=
  success_iff check_83876447cc30_15 e
example : tests check_83876447cc30_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十二条（节选）　在乡、村庄规划区内，使用国有建设用地进行建设的，依照本条例关于在城市、县城、镇规划区内使用国有建设用地进行建设的规定执行。
按明文援引核对办理
-/
def check_d85671a16a8c_42 : Rule :=
  ⟨"在乡、村庄规划区内，使用国有建设用地进行建设的，", "依照", "本条例关于在城市、县城、镇规划区内使用国有建设用地进行建设的规定", "执行", .direct⟩
theorem rule_d85671a16a8c_42 (e : Evidence) :
    review check_d85671a16a8c_42 e = success check_d85671a16a8c_42.mode ↔
    e.scope check_d85671a16a8c_42.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d85671a16a8c_42.authority = .yes ∧ e.version check_d85671a16a8c_42.authority = .yes ∧
    route check_d85671a16a8c_42 e = .yes ∧ e.performed check_d85671a16a8c_42.act = .yes ∧
    e.conformity check_d85671a16a8c_42.authority check_d85671a16a8c_42.act = .yes :=
  success_iff check_d85671a16a8c_42 e
example : tests check_d85671a16a8c_42 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第四十九条（节选）　乡村建设工程的规划管理工作，参照本条例关于规划实施管理的规定执行。
按参照援引核对办理
-/
def check_d85671a16a8c_49 : Rule :=
  ⟨"乡村建设工程的规划管理工作，", "参照", "本条例关于规划实施管理的规定", "执行", .analogous⟩
theorem rule_d85671a16a8c_49 (e : Evidence) :
    review check_d85671a16a8c_49 e = success check_d85671a16a8c_49.mode ↔
    e.scope check_d85671a16a8c_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d85671a16a8c_49.authority = .yes ∧ e.version check_d85671a16a8c_49.authority = .yes ∧
    route check_d85671a16a8c_49 e = .yes ∧ e.performed check_d85671a16a8c_49.act = .yes ∧
    e.conformity check_d85671a16a8c_49.authority check_d85671a16a8c_49.act = .yes :=
  success_iff check_d85671a16a8c_49 e
example : tests check_d85671a16a8c_49 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第四条（节选）　蒙山保护范围内的自然保护区，应当严格依照《中华人民共和国自然保护区条例》等有关法律、法规的规定进行保护、建设和管理。
按明文援引核对办理
-/
def check_211ac0401dbe_4 : Rule :=
  ⟨"蒙山保护范围内的自然保护区，应当严格", "依照", "《中华人民共和国自然保护区条例》等有关法律、法规的规定", "进行保护、建设和管理", .direct⟩
theorem rule_211ac0401dbe_4 (e : Evidence) :
    review check_211ac0401dbe_4 e = success check_211ac0401dbe_4.mode ↔
    e.scope check_211ac0401dbe_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_211ac0401dbe_4.authority = .yes ∧ e.version check_211ac0401dbe_4.authority = .yes ∧
    route check_211ac0401dbe_4 e = .yes ∧ e.performed check_211ac0401dbe_4.act = .yes ∧
    e.conformity check_211ac0401dbe_4.authority check_211ac0401dbe_4.act = .yes :=
  success_iff check_211ac0401dbe_4 e
example : tests check_211ac0401dbe_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
