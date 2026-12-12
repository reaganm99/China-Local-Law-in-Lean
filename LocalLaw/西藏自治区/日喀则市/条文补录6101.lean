import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第四条（节选）　执法检查的范围包括：（一）法律、法规或者相关法律制度实施情况；（二）全国人大及其常委会和自治区人大及其常委会决议、决定的落实情况；
列举前两项归类核对
-/
def check_a497df2b440f_4 : Rule :=
  ⟨"执法检查的范围包括", .member, "法律、法规或者相关法律制度实施情况", "全国人大及其常委会和自治区人大及其常委会决议、决定的落实情况"⟩
theorem rule_a497df2b440f_4 (e : Evidence) (i : Position) :
    review check_a497df2b440f_4 e i = .listed ↔
    e.applies check_a497df2b440f_4 i (words check_a497df2b440f_4 i) = .yes ∧
    e.fact check_a497df2b440f_4 i (words check_a497df2b440f_4 i) = .yes :=
  positive_iff check_a497df2b440f_4 e i
example : tests check_a497df2b440f_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十条（节选）　执法检查实施方案应当包括：（一）检查的目的和依据；（二）检查的内容和对象；
列举前两项分别核对
-/
def check_a497df2b440f_10 : Rule :=
  ⟨"执法检查实施方案应当包括", .must, "检查的目的和依据", "检查的内容和对象"⟩
theorem rule_a497df2b440f_10 (e : Evidence) (i : Position) :
    review check_a497df2b440f_10 e i = .fulfilled ↔
    e.applies check_a497df2b440f_10 i (words check_a497df2b440f_10 i) = .yes ∧
    e.fact check_a497df2b440f_10 i (words check_a497df2b440f_10 i) = .yes :=
  positive_iff check_a497df2b440f_10 e i
example : tests check_a497df2b440f_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十七条（节选）　实施情况汇报包括下列内容：（一）法律、法规或者相关法律制度实施情况；（二）存在的问题及其原因；
列举前两项归类核对
-/
def check_a497df2b440f_17 : Rule :=
  ⟨"实施情况汇报包括下列内容", .member, "法律、法规或者相关法律制度实施情况", "存在的问题及其原因"⟩
theorem rule_a497df2b440f_17 (e : Evidence) (i : Position) :
    review check_a497df2b440f_17 e i = .listed ↔
    e.applies check_a497df2b440f_17 i (words check_a497df2b440f_17 i) = .yes ∧
    e.fact check_a497df2b440f_17 i (words check_a497df2b440f_17 i) = .yes :=
  positive_iff check_a497df2b440f_17 e i
example : tests check_a497df2b440f_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十五条（节选）　业主委员会应当定期向业主公示以下内容：（一）上一年度物业管理情况；（二）上一年度业主委员会工作情况；
列举前两项分别核对
-/
def check_b6f896f333dd_15 : Rule :=
  ⟨"业主委员会应当定期向业主公示以下内容", .must, "上一年度物业管理情况", "上一年度业主委员会工作情况"⟩
theorem rule_b6f896f333dd_15 (e : Evidence) (i : Position) :
    review check_b6f896f333dd_15 e i = .fulfilled ↔
    e.applies check_b6f896f333dd_15 i (words check_b6f896f333dd_15 i) = .yes ∧
    e.fact check_b6f896f333dd_15 i (words check_b6f896f333dd_15 i) = .yes :=
  positive_iff check_b6f896f333dd_15 e i
example : tests check_b6f896f333dd_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
