import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第三条（节选）　优化营商环境应当遵循市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_4042fff46363_3 : Rule :=
  ⟨"优化营商环境应当", "遵循", "市场化", "法治化", ["国际化"]⟩
theorem rule_4042fff46363_3 (e : Evidence) :
    review check_4042fff46363_3 e = .met ↔ confirmed check_4042fff46363_3 e :=
  met_iff check_4042fff46363_3 e
example : tests check_4042fff46363_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三条（节选）　供热事业应当纳入国民经济和社会发展规划，遵循政府主导、统一规划、企业经营、保障安全、节能环保的原则。
多项原则分项复核
-/
def check_48a761f06ac4_3 : Rule :=
  ⟨"供热事业应当纳入国民经济和社会发展规划，", "遵循", "政府主导", "统一规划", ["企业经营", "保障安全", "节能环保"]⟩
theorem rule_48a761f06ac4_3 (e : Evidence) :
    review check_48a761f06ac4_3 e = .met ↔ confirmed check_48a761f06ac4_3 e :=
  met_iff check_48a761f06ac4_3 e
example : tests check_48a761f06ac4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三条（节选）　健康乡村工作应当坚持以人为本、健康优先、预防为主、共建共享的原则。
多项原则分项复核
-/
def check_a2182ab675fe_3 : Rule :=
  ⟨"健康乡村工作应当", "坚持", "以人为本", "健康优先", ["预防为主", "共建共享"]⟩
theorem rule_a2182ab675fe_3 (e : Evidence) :
    review check_a2182ab675fe_3 e = .met ↔ confirmed check_a2182ab675fe_3 e :=
  met_iff check_a2182ab675fe_3 e
example : tests check_a2182ab675fe_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合，遵循以人为本、社会共治、奖惩结合、突出重点、统筹推进的原则。
多项原则分项复核
-/
def check_73eaa93fea6d_3 : Rule :=
  ⟨"文明行为促进工作应当坚持法治和德治相结合，", "遵循", "以人为本", "社会共治", ["奖惩结合", "突出重点", "统筹推进"]⟩
theorem rule_73eaa93fea6d_3 (e : Evidence) :
    review check_73eaa93fea6d_3 e = .met ↔ confirmed check_73eaa93fea6d_3 e :=
  met_iff check_73eaa93fea6d_3 e
example : tests check_73eaa93fea6d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第三条（节选）　普惠金融服务乡村振兴促进工作应当坚持以人民为中心，遵循市场导向、政策激励、包容审慎、改革创新、健康可持续的原则。
多项原则分项复核
-/
def check_3fefb085defd_3 : Rule :=
  ⟨"普惠金融服务乡村振兴促进工作应当坚持以人民为中心，", "遵循", "市场导向", "政策激励", ["包容审慎", "改革创新", "健康可持续"]⟩
theorem rule_3fefb085defd_3 (e : Evidence) :
    review check_3fefb085defd_3 e = .met ↔ confirmed check_3fefb085defd_3 e :=
  met_iff check_3fefb085defd_3 e
example : tests check_3fefb085defd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
