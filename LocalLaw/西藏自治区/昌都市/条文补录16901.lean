import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第十七条（节选）　公民应当接受国防、爱国主义教育，自觉遵守下列行为规范：（一）遵守保密规定，不泄露国防方面的国家秘密，主动保护国防设施；（二）尊崇、铭记英雄烈士为国家、人民和民族作出的牺牲和贡献，维护英雄烈士尊严和合法权益，在英雄烈士纪念园（馆）等爱国主义教育基地场所瞻仰、祭扫、参观时，应当遵守祭扫制度和礼仪规范，保持英雄烈士纪念设施庄严、肃穆、清净的环境和氛围；
按共同前提逐项核对前两项归属
-/
def check_e4ea37d0610d_17 : Rule :=
  ⟨"公民应当接受国防、爱国主义教育，自觉遵守下列行为规范", .member, "遵守保密规定，不泄露国防方面的国家秘密，主动保护国防设施", "尊崇、铭记英雄烈士为国家、人民和民族作出的牺牲和贡献，维护英雄烈士尊严和合法权益，在英雄烈士纪念园（馆）等爱国主义教育基地场所瞻仰、祭扫、参观时，应当遵守祭扫制度和礼仪规范，保持英雄烈士纪念设施庄严、肃穆、清净的环境和氛围"⟩
theorem rule_e4ea37d0610d_17 (e : Evidence) (i : Position) :
    review check_e4ea37d0610d_17 e i = .listed ↔
    e.applies check_e4ea37d0610d_17 i (words check_e4ea37d0610d_17 i) = .yes ∧
    e.fact check_e4ea37d0610d_17 i (words check_e4ea37d0610d_17 i) = .yes :=
  positive_iff check_e4ea37d0610d_17 e i
example : tests check_e4ea37d0610d_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
