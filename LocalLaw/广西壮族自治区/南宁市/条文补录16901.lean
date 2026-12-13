import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第八条（节选）　下列区域范围内的森林、林木、林地应当纳入公益林区划范围：（一）江河源头：自源头起向上以分水岭为界，向下延伸10公里、汇水区内江河两侧最大10公里以内的区域；（二）江河两侧：干堤以外2公里以内从林缘起，为平地的向外延伸2公里、为山地的向外延伸至第一重山的区域；
按共同前提逐项核对前两项归属
-/
def check_849f0217b32c_8 : Rule :=
  ⟨"下列区域范围内的森林、林木、林地应当纳入公益林区划范围", .member, "江河源头：自源头起向上以分水岭为界，向下延伸10公里、汇水区内江河两侧最大10公里以内的区域", "江河两侧：干堤以外2公里以内从林缘起，为平地的向外延伸2公里、为山地的向外延伸至第一重山的区域"⟩
theorem rule_849f0217b32c_8 (e : Evidence) (i : Position) :
    review check_849f0217b32c_8 e i = .listed ↔
    e.applies check_849f0217b32c_8 i (words check_849f0217b32c_8 i) = .yes ∧
    e.fact check_849f0217b32c_8 i (words check_849f0217b32c_8 i) = .yes :=
  positive_iff check_849f0217b32c_8 e i
example : tests check_849f0217b32c_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第十一条（节选）　重点管理区内个人、单位申请养犬登记的，应当填写养犬登记申请表，并递交下列材料：（一）养犬人或者单位的身份证明；（二）合法有效的犬只免疫证明；
按共同前提逐项核对前两项归属
-/
def check_858182c09009_11 : Rule :=
  ⟨"重点管理区内个人、单位申请养犬登记的，应当填写养犬登记申请表，并递交下列材料", .member, "养犬人或者单位的身份证明", "合法有效的犬只免疫证明"⟩
theorem rule_858182c09009_11 (e : Evidence) (i : Position) :
    review check_858182c09009_11 e i = .listed ↔
    e.applies check_858182c09009_11 i (words check_858182c09009_11 i) = .yes ∧
    e.fact check_858182c09009_11 i (words check_858182c09009_11 i) = .yes :=
  positive_iff check_858182c09009_11 e i
example : tests check_858182c09009_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第三十四条（节选）　公安机关、乡（镇）人民政府在对违反本条例的下列行为进行调查处理时，可以扣押犬只：（一）在禁止养犬区内饲养犬只的；（二）在重点管理区内繁殖、经营、饲养危险犬只的；
按共同前提逐项核对前两项归属
-/
def check_858182c09009_34 : Rule :=
  ⟨"公安机关、乡（镇）人民政府在对违反本条例的下列行为进行调查处理时，可以扣押犬只", .member, "在禁止养犬区内饲养犬只的", "在重点管理区内繁殖、经营、饲养危险犬只的"⟩
theorem rule_858182c09009_34 (e : Evidence) (i : Position) :
    review check_858182c09009_34 e i = .listed ↔
    e.applies check_858182c09009_34 i (words check_858182c09009_34 i) = .yes ∧
    e.fact check_858182c09009_34 i (words check_858182c09009_34 i) = .yes :=
  positive_iff check_858182c09009_34 e i
example : tests check_858182c09009_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十五条（节选）　湖泊、水库集中式供水水源保护区范围是：（一）一级保护区范围：小型水库正常水位线以下的全部水域及取水口侧正常水位线以上200米范围内的陆域；小型湖泊、中型水库取水口半径300米范围内的水域及取水口侧正常水位线以上200米范围内的陆域；大型水库取水口半径500米范围内的水域及取水口侧正常水位线以上200米范围内的陆域；（二）二级保护区范围：小型水库一级保护区边界外的水域及上游整个流域（一级保护区陆域外区域）的陆域；小型湖泊一级保护区边界外的水域及正常水位线以上（一级保护区以外），水平距离2000米区域的陆域；中型水库一级保护区边界外的水域及水库周边山脊线以内（一级保护区外）和入库河流上溯3000米汇水区域的陆域；大型水库一级保护区外径向距离不小于2000米范围内的水域及一级保护区外不小于3000米范围的陆域。
按共同前提逐项核对前两项归属
-/
def check_0c6ee43ad832_15 : Rule :=
  ⟨"湖泊、水库集中式供水水源保护区范围是", .member, "一级保护区范围：小型水库正常水位线以下的全部水域及取水口侧正常水位线以上200米范围内的陆域；小型湖泊、中型水库取水口半径300米范围内的水域及取水口侧正常水位线以上200米范围内的陆域；大型水库取水口半径500米范围内的水域及取水口侧正常水位线以上200米范围内的陆域", "二级保护区范围：小型水库一级保护区边界外的水域及上游整个流域（一级保护区陆域外区域）的陆域；小型湖泊一级保护区边界外的水域及正常水位线以上（一级保护区以外），水平距离2000米区域的陆域；中型水库一级保护区边界外的水域及水库周边山脊线以内（一级保护区外）和入库河流上溯3000米汇水区域的陆域；大型水库一级保护区外径向距离不小于2000米范围内的水域及一级保护区外不小于3000米范围的陆域"⟩
theorem rule_0c6ee43ad832_15 (e : Evidence) (i : Position) :
    review check_0c6ee43ad832_15 e i = .listed ↔
    e.applies check_0c6ee43ad832_15 i (words check_0c6ee43ad832_15 i) = .yes ∧
    e.fact check_0c6ee43ad832_15 i (words check_0c6ee43ad832_15 i) = .yes :=
  positive_iff check_0c6ee43ad832_15 e i
example : tests check_0c6ee43ad832_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
