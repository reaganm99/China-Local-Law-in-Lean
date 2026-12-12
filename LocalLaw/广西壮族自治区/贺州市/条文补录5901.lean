import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十五条（节选）　政府提供场所的农贸市场，应当按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_70c63090629f_15 : Rule :=
  ⟨"政府提供场所的农贸市场，应当", "按照", "公开", "公平", ["公正"]⟩
theorem rule_70c63090629f_15 (e : Evidence) :
    review check_70c63090629f_15 e = .met ↔ confirmed check_70c63090629f_15 e :=
  met_iff check_70c63090629f_15 e
example : tests check_70c63090629f_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十二条（节选）　历史文化街区保护范围内临街建筑外立面的修缮，应当遵循修旧如旧、以存其真、以复其貌的原则，
多项原则分项复核
-/
def check_cea88217bc4f_22 : Rule :=
  ⟨"历史文化街区保护范围内临街建筑外立面的修缮，应当", "遵循", "修旧如旧", "以存其真", ["以复其貌"]⟩
theorem rule_cea88217bc4f_22 (e : Evidence) :
    review check_cea88217bc4f_22 e = .met ↔ confirmed check_cea88217bc4f_22 e :=
  met_iff check_cea88217bc4f_22 e
example : tests check_cea88217bc4f_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
