import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第七条（节选）　下列场所和部位应当安装相应的技防系统：（一）广播电台、电视台、报社等重要新闻单位；（二）机场、港口、车站等重要交通枢纽；
按共同前提逐项核对前两项归属
-/
def check_c5560bdb8e23_7 : Rule :=
  ⟨"下列场所和部位应当安装相应的技防系统", .member, "广播电台、电视台、报社等重要新闻单位", "机场、港口、车站等重要交通枢纽"⟩
theorem rule_c5560bdb8e23_7 (e : Evidence) (i : Position) :
    review check_c5560bdb8e23_7 e i = .listed ↔
    e.applies check_c5560bdb8e23_7 i (words check_c5560bdb8e23_7 i) = .yes ∧
    e.fact check_c5560bdb8e23_7 i (words check_c5560bdb8e23_7 i) = .yes :=
  positive_iff check_c5560bdb8e23_7 e i
example : tests check_c5560bdb8e23_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十六条（节选）　职工符合本条例第十四条、第十五条的规定，但是有下列情形之一，不得认定为工伤或者视同工伤：（一）故意犯罪的；（二）醉酒或者吸毒的；
按共同前提逐项核对前两项归属
-/
def check_8c347c7af640_16 : Rule :=
  ⟨"职工符合本条例第十四条、第十五条的规定，但是有下列情形之一，不得认定为工伤或者视同工伤", .member, "故意犯罪的", "醉酒或者吸毒的"⟩
theorem rule_8c347c7af640_16 (e : Evidence) (i : Position) :
    review check_8c347c7af640_16 e i = .listed ↔
    e.applies check_8c347c7af640_16 i (words check_8c347c7af640_16 i) = .yes ∧
    e.fact check_8c347c7af640_16 i (words check_8c347c7af640_16 i) = .yes :=
  positive_iff check_8c347c7af640_16 e i
example : tests check_8c347c7af640_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十二条（节选）　下列人员应当接受消防安全专业培训：（一）单位消防安全管理人员；（二）易燃易爆场所和公共娱乐场所的从业人员；
按共同前提逐项核对前两项归属
-/
def check_c61207ddad50_42 : Rule :=
  ⟨"下列人员应当接受消防安全专业培训", .member, "单位消防安全管理人员", "易燃易爆场所和公共娱乐场所的从业人员"⟩
theorem rule_c61207ddad50_42 (e : Evidence) (i : Position) :
    review check_c61207ddad50_42 e i = .listed ↔
    e.applies check_c61207ddad50_42 i (words check_c61207ddad50_42 i) = .yes ∧
    e.fact check_c61207ddad50_42 i (words check_c61207ddad50_42 i) = .yes :=
  positive_iff check_c61207ddad50_42 e i
example : tests check_c61207ddad50_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十七条（节选）　动态管控期间的吸毒人员在下列岗位工作的，公安机关应当通报其所在单位，所在单位应当根据相关规定予以调离：（一）机动车、船舶、轨道交通、航空器等运载工具的驾驶、信号、指挥等岗位；（二）电力、燃气、供热、供水、石油、化工、仓储等行业对公共安全负有重大责任的岗位；
按共同前提逐项核对前两项归属
-/
def check_cfdbd5f9f651_27 : Rule :=
  ⟨"动态管控期间的吸毒人员在下列岗位工作的，公安机关应当通报其所在单位，所在单位应当根据相关规定予以调离", .member, "机动车、船舶、轨道交通、航空器等运载工具的驾驶、信号、指挥等岗位", "电力、燃气、供热、供水、石油、化工、仓储等行业对公共安全负有重大责任的岗位"⟩
theorem rule_cfdbd5f9f651_27 (e : Evidence) (i : Position) :
    review check_cfdbd5f9f651_27 e i = .listed ↔
    e.applies check_cfdbd5f9f651_27 i (words check_cfdbd5f9f651_27 i) = .yes ∧
    e.fact check_cfdbd5f9f651_27 i (words check_cfdbd5f9f651_27 i) = .yes :=
  positive_iff check_cfdbd5f9f651_27 e i
example : tests check_cfdbd5f9f651_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十八条（节选）　对符合下列情形之一的吸毒人员，公安机关应当及时取消动态管控，更新登记信息：（一）自愿戒毒人员，自公安机关登记之日起三年内没有吸毒行为的；（二）吸毒被查获后，未被认定为吸毒成瘾，并且自被查获之日起三年内没有吸毒行为的；
按共同前提逐项核对前两项归属
-/
def check_cfdbd5f9f651_28 : Rule :=
  ⟨"对符合下列情形之一的吸毒人员，公安机关应当及时取消动态管控，更新登记信息", .member, "自愿戒毒人员，自公安机关登记之日起三年内没有吸毒行为的", "吸毒被查获后，未被认定为吸毒成瘾，并且自被查获之日起三年内没有吸毒行为的"⟩
theorem rule_cfdbd5f9f651_28 (e : Evidence) (i : Position) :
    review check_cfdbd5f9f651_28 e i = .listed ↔
    e.applies check_cfdbd5f9f651_28 i (words check_cfdbd5f9f651_28 i) = .yes ∧
    e.fact check_cfdbd5f9f651_28 i (words check_cfdbd5f9f651_28 i) = .yes :=
  positive_iff check_cfdbd5f9f651_28 e i
example : tests check_cfdbd5f9f651_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
