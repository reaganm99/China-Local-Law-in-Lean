import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第四条（节选）　平原天然林保护遵循下列原则：（一）政府主导、社会参与；（二）全面保护、生态优先、合理利用；
按共同前提逐项核对前两项归属
-/
def check_4bcab60e3e1d_4 : Rule :=
  ⟨"平原天然林保护遵循下列原则", .member, "政府主导、社会参与", "全面保护、生态优先、合理利用"⟩
theorem rule_4bcab60e3e1d_4 (e : Evidence) (i : Position) :
    review check_4bcab60e3e1d_4 e i = .listed ↔
    e.applies check_4bcab60e3e1d_4 i (words check_4bcab60e3e1d_4 i) = .yes ∧
    e.fact check_4bcab60e3e1d_4 i (words check_4bcab60e3e1d_4 i) = .yes :=
  positive_iff check_4bcab60e3e1d_4 e i
example : tests check_4bcab60e3e1d_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区维吾尔木卡姆艺术保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ae9246862d2
原文节选
第十六条（节选）　木卡姆艺术保护工作专项经费，用于下列项目：（一）木卡姆艺术资源普查、重点调查、抢救性保护以及珍贵史料、实物的搜集、保存；（二）木卡姆艺术的整理、研究与翻译、出版；
按共同前提逐项核对前两项归属
-/
def check_76852e1327f0_16 : Rule :=
  ⟨"木卡姆艺术保护工作专项经费，用于下列项目", .member, "木卡姆艺术资源普查、重点调查、抢救性保护以及珍贵史料、实物的搜集、保存", "木卡姆艺术的整理、研究与翻译、出版"⟩
theorem rule_76852e1327f0_16 (e : Evidence) (i : Position) :
    review check_76852e1327f0_16 e i = .listed ↔
    e.applies check_76852e1327f0_16 i (words check_76852e1327f0_16 i) = .yes ∧
    e.fact check_76852e1327f0_16 i (words check_76852e1327f0_16 i) = .yes :=
  positive_iff check_76852e1327f0_16 e i
example : tests check_76852e1327f0_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
