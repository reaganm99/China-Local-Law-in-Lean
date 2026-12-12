import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第二十六条（节选）　滨江夜景照明应当贯彻安全环保、智慧节能原则，
并列原则分项复核
-/
def check_6fdaed2cfb66_26 : Rule :=
  ⟨"滨江夜景照明应当", "贯彻", "安全环保", "智慧节能", []⟩
theorem rule_6fdaed2cfb66_26 (e : Evidence) :
    review check_6fdaed2cfb66_26 e = .met ↔ confirmed check_6fdaed2cfb66_26 e :=
  met_iff check_6fdaed2cfb66_26 e
example : tests check_6fdaed2cfb66_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第四条（节选）　本市城区重点绿地保护，坚持生态优先、保护至上、科学利用原则，
多项原则分项复核
-/
def check_b0a44e93ee50_4 : Rule :=
  ⟨"本市城区重点绿地保护，", "坚持", "生态优先", "保护至上", ["科学利用"]⟩
theorem rule_b0a44e93ee50_4 (e : Evidence) :
    review check_b0a44e93ee50_4 e = .met ↔ confirmed check_b0a44e93ee50_4 e :=
  met_iff check_b0a44e93ee50_4 e
example : tests check_b0a44e93ee50_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第四条（节选）　扬尘污染防治应当坚持预防为主、防治结合、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_31de57e66cc9_4 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_31de57e66cc9_4 (e : Evidence) :
    review check_31de57e66cc9_4 e = .met ↔ confirmed check_31de57e66cc9_4 e :=
  met_iff check_31de57e66cc9_4 e
example : tests check_31de57e66cc9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第三条（节选）　本市文明行为促进工作坚持思想引领、以人为本、奖惩结合、系统治理的原则，
多项原则分项复核
-/
def check_ac409b269bea_3 : Rule :=
  ⟨"本市文明行为促进工作", "坚持", "思想引领", "以人为本", ["奖惩结合", "系统治理"]⟩
theorem rule_ac409b269bea_3 (e : Evidence) :
    review check_ac409b269bea_3 e = .met ↔ confirmed check_ac409b269bea_3 e :=
  met_iff check_ac409b269bea_3 e
example : tests check_ac409b269bea_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
