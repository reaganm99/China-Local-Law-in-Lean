import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《景德镇市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176adbf4e382c37
原文节选
第八条（节选）　倡导下列文明行为：（一）发扬工匠精神，弘扬优秀陶瓷文化；（二）注重家庭、家教、家风，孝老爱亲，平等相待，邻里和睦，互帮互助；
按引导语核对前两项的归属
-/
def check_1a007cf594d0_8 : Rule :=
  ⟨"倡导下列文明行为", .member, "发扬工匠精神，弘扬优秀陶瓷文化", "注重家庭、家教、家风，孝老爱亲，平等相待，邻里和睦，互帮互助"⟩
theorem rule_1a007cf594d0_8 (e : Evidence) (i : Position) :
    review check_1a007cf594d0_8 e i = .listed ↔
    e.applies check_1a007cf594d0_8 i (words check_1a007cf594d0_8 i) = .yes ∧
    e.fact check_1a007cf594d0_8 i (words check_1a007cf594d0_8 i) = .yes :=
  positive_iff check_1a007cf594d0_8 e i
example : tests check_1a007cf594d0_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《景德镇市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813a9f6543e
原文节选
第五条（节选）　除应当由市人民代表大会制定地方性法规以外的下列事项，市人民代表大会常务委员会可以制定地方性法规：(一)市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项；(二)市人民代表大会依法授权常务委员会作出规定的事项；
按引导语核对前两项的归属
-/
def check_f5c889cb55a4_5 : Rule :=
  ⟨"除应当由市人民代表大会制定地方性法规以外的下列事项，市人民代表大会常务委员会可以制定地方性法规", .member, "市城乡建设与管理、环境保护、历史文化保护等方面需要具体规定的事项", "市人民代表大会依法授权常务委员会作出规定的事项"⟩
theorem rule_f5c889cb55a4_5 (e : Evidence) (i : Position) :
    review check_f5c889cb55a4_5 e i = .listed ↔
    e.applies check_f5c889cb55a4_5 i (words check_f5c889cb55a4_5 i) = .yes ∧
    e.fact check_f5c889cb55a4_5 i (words check_f5c889cb55a4_5 i) = .yes :=
  positive_iff check_f5c889cb55a4_5 e i
example : tests check_f5c889cb55a4_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《景德镇市陶瓷文化传承创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
原文节选
第十三条（节选）　本条例第十二条规定范围以外的下列陶瓷文化资源，可以经申请列入名录：（一）能够反映陶瓷传统制作技艺，连续生产三十年以上且保存完好的窑址、作坊和矿址；（二）体现景德镇特色的制瓷工艺和流程；
按引导语核对前两项的归属
-/
def check_1b8a3df69929_13 : Rule :=
  ⟨"本条例第十二条规定范围以外的下列陶瓷文化资源，可以经申请列入名录", .member, "能够反映陶瓷传统制作技艺，连续生产三十年以上且保存完好的窑址、作坊和矿址", "体现景德镇特色的制瓷工艺和流程"⟩
theorem rule_1b8a3df69929_13 (e : Evidence) (i : Position) :
    review check_1b8a3df69929_13 e i = .listed ↔
    e.applies check_1b8a3df69929_13 i (words check_1b8a3df69929_13 i) = .yes ∧
    e.fact check_1b8a3df69929_13 i (words check_1b8a3df69929_13 i) = .yes :=
  positive_iff check_1b8a3df69929_13 e i
example : tests check_1b8a3df69929_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
