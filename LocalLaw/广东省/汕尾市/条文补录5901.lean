import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第二条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_485ca466dd1f_2 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_485ca466dd1f_2 (e : Evidence) :
    review check_485ca466dd1f_2 e = .met ↔ confirmed check_485ca466dd1f_2 e :=
  met_iff check_485ca466dd1f_2 e
example : tests check_485ca466dd1f_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第三条（节选）　城市管理应当坚持以人为本、绿色发展、依法管理、安全有序、综合治理的原则。
多项原则分项复核
-/
def check_a24f30ef88c4_3 : Rule :=
  ⟨"城市管理应当", "坚持", "以人为本", "绿色发展", ["依法管理", "安全有序", "综合治理"]⟩
theorem rule_a24f30ef88c4_3 (e : Evidence) :
    review check_a24f30ef88c4_3 e = .met ↔ confirmed check_a24f30ef88c4_3 e :=
  met_iff check_a24f30ef88c4_3 e
example : tests check_a24f30ef88c4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市居住出租房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84
原文节选
第三条（节选）　居住出租房屋安全管理遵循源头预防、部门协同、属地管理、综合治理的原则。
多项原则分项复核
-/
def check_1f7a8b958c6a_3 : Rule :=
  ⟨"居住出租房屋安全管理", "遵循", "源头预防", "部门协同", ["属地管理", "综合治理"]⟩
theorem rule_1f7a8b958c6a_3 (e : Evidence) :
    review check_1f7a8b958c6a_3 e = .met ↔ confirmed check_1f7a8b958c6a_3 e :=
  met_iff check_1f7a8b958c6a_3 e
example : tests check_1f7a8b958c6a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第四条（节选）　扬尘污染防治应当遵循预防为主、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_6f3808e8ec6e_4 : Rule :=
  ⟨"扬尘污染防治应当", "遵循", "预防为主", "综合治理", ["损害担责"]⟩
theorem rule_6f3808e8ec6e_4 (e : Evidence) :
    review check_6f3808e8ec6e_4 e = .met ↔ confirmed check_6f3808e8ec6e_4 e :=
  met_iff check_6f3808e8ec6e_4 e
example : tests check_6f3808e8ec6e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三条（节选）　文化旅游发展应当彰显汕尾多元文化内涵，发挥东方红城、冬养汕尾、中国民间文化艺术之乡、中国滨海休闲旅游优秀目的地等品牌效应，坚持以文塑旅、以旅彰文、全域促进、因地制宜、创新驱动、共建共享的原则。
多项原则分项复核
-/
def check_fb670b6773b9_3 : Rule :=
  ⟨"文化旅游发展应当彰显汕尾多元文化内涵，发挥东方红城、冬养汕尾、中国民间文化艺术之乡、中国滨海休闲旅游优秀目的地等品牌效应，", "坚持", "以文塑旅", "以旅彰文", ["全域促进", "因地制宜", "创新驱动", "共建共享"]⟩
theorem rule_fb670b6773b9_3 (e : Evidence) :
    review check_fb670b6773b9_3 e = .met ↔ confirmed check_fb670b6773b9_3 e :=
  met_iff check_fb670b6773b9_3 e
example : tests check_fb670b6773b9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
