import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第三十六条（节选）　城镇公共排水与污水处理设施的维护运营单位应当根据法律、法规的规定，按照有关技术标准对排水与污水处理设施进行维护管理，保证排水与污水处理设施完好和正常运行，履行下列义务：（一）配备相应的维护运营人员、设备和场地，建立相关管理制度；（二）按照有关技术标准和规范对井盖、泵站、污水处理等设施设置清晰、统一的标识；
列举前两项归类核对
-/
def check_a17d194bf51c_36 : Rule :=
  ⟨"城镇公共排水与污水处理设施的维护运营单位应当根据法律、法规的规定，按照有关技术标准对排水与污水处理设施进行维护管理，保证排水与污水处理设施完好和正常运行，履行下列义务", .member, "配备相应的维护运营人员、设备和场地，建立相关管理制度", "按照有关技术标准和规范对井盖、泵站、污水处理等设施设置清晰、统一的标识"⟩
theorem rule_a17d194bf51c_36 (e : Evidence) (i : Position) :
    review check_a17d194bf51c_36 e i = .listed ↔
    e.applies check_a17d194bf51c_36 i (words check_a17d194bf51c_36 i) = .yes ∧
    e.fact check_a17d194bf51c_36 i (words check_a17d194bf51c_36 i) = .yes :=
  positive_iff check_a17d194bf51c_36 e i
example : tests check_a17d194bf51c_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第三条（节选）　磨刀山遗址的保护对象包括：（一）已核定公布为全国重点文物保护单位的旧石器时代遗址；（二）已登记公布为未定级不可移动文物的旧石器时代遗址；
列举前两项归类核对
-/
def check_ff5339fdfd24_3 : Rule :=
  ⟨"磨刀山遗址的保护对象包括", .member, "已核定公布为全国重点文物保护单位的旧石器时代遗址", "已登记公布为未定级不可移动文物的旧石器时代遗址"⟩
theorem rule_ff5339fdfd24_3 (e : Evidence) (i : Position) :
    review check_ff5339fdfd24_3 e i = .listed ↔
    e.applies check_ff5339fdfd24_3 i (words check_ff5339fdfd24_3 i) = .yes ∧
    e.fact check_ff5339fdfd24_3 i (words check_ff5339fdfd24_3 i) = .yes :=
  positive_iff check_ff5339fdfd24_3 e i
example : tests check_ff5339fdfd24_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
