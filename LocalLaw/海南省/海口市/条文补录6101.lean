import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第四条（节选）　本规定所称代表建议、批评和意见包括：（一）代表在市人民代表大会会议期间向大会提出和在市人民代表大会闭会期间向市人大常委会提出的建议、批评和意见；（二）代表在市人民代表大会会议期间依法提出的议案，经主席团决定不作为议案处理，或者在会议规定的议案截止时间之后提出，作为代表建议、批评和意见处理的。
列举前两项归类核对
-/
def check_d452c2f4128a_4 : Rule :=
  ⟨"本规定所称代表建议、批评和意见包括", .member, "代表在市人民代表大会会议期间向大会提出和在市人民代表大会闭会期间向市人大常委会提出的建议、批评和意见", "代表在市人民代表大会会议期间依法提出的议案，经主席团决定不作为议案处理，或者在会议规定的议案截止时间之后提出，作为代表建议、批评和意见处理的"⟩
theorem rule_d452c2f4128a_4 (e : Evidence) (i : Position) :
    review check_d452c2f4128a_4 e i = .listed ↔
    e.applies check_d452c2f4128a_4 i (words check_d452c2f4128a_4 i) = .yes ∧
    e.fact check_d452c2f4128a_4 i (words check_d452c2f4128a_4 i) = .yes :=
  positive_iff check_d452c2f4128a_4 e i
example : tests check_d452c2f4128a_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第十四条（节选）　房地产中介服务合同一般包括下列主要内容：（一）当事人姓名或者名称和住所；（二）项目名称、房地产权属、面积、使用年限、用途、使用限制；
列举前两项归类核对
-/
def check_30a32e3b248e_14 : Rule :=
  ⟨"房地产中介服务合同一般包括下列主要内容", .member, "当事人姓名或者名称和住所", "项目名称、房地产权属、面积、使用年限、用途、使用限制"⟩
theorem rule_30a32e3b248e_14 (e : Evidence) (i : Position) :
    review check_30a32e3b248e_14 e i = .listed ↔
    e.applies check_30a32e3b248e_14 i (words check_30a32e3b248e_14 i) = .yes ∧
    e.fact check_30a32e3b248e_14 i (words check_30a32e3b248e_14 i) = .yes :=
  positive_iff check_30a32e3b248e_14 e i
example : tests check_30a32e3b248e_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十四条（节选）　房屋租赁信息采集主要包括以下内容：（一）房屋租赁双方当事人的姓名（名称）、有效身份证件名称及号码；（二）出租房屋位置、租赁用途、租金数额、租赁期限；
列举前两项归类核对
-/
def check_817aa7a2d896_24 : Rule :=
  ⟨"房屋租赁信息采集主要包括以下内容", .member, "房屋租赁双方当事人的姓名（名称）、有效身份证件名称及号码", "出租房屋位置、租赁用途、租金数额、租赁期限"⟩
theorem rule_817aa7a2d896_24 (e : Evidence) (i : Position) :
    review check_817aa7a2d896_24 e i = .listed ↔
    e.applies check_817aa7a2d896_24 i (words check_817aa7a2d896_24 i) = .yes ∧
    e.fact check_817aa7a2d896_24 i (words check_817aa7a2d896_24 i) = .yes :=
  positive_iff check_817aa7a2d896_24 e i
example : tests check_817aa7a2d896_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第二十三条（节选）　燃气经营企业在燃气气瓶充装过程中，必须严格执行有关安全规定：（一）使用的气瓶必须按照市场监督管理部门规定的周期进行定期检验，不得给过期未检测的气瓶或者不合格的气瓶充装燃气；（二）对残液量超过规定的气瓶，必须进行清残处理；
列举前两项分别核对
-/
def check_a85441047056_23 : Rule :=
  ⟨"燃气经营企业在燃气气瓶充装过程中，必须严格执行有关安全规定", .must, "使用的气瓶必须按照市场监督管理部门规定的周期进行定期检验，不得给过期未检测的气瓶或者不合格的气瓶充装燃气", "对残液量超过规定的气瓶，必须进行清残处理"⟩
theorem rule_a85441047056_23 (e : Evidence) (i : Position) :
    review check_a85441047056_23 e i = .fulfilled ↔
    e.applies check_a85441047056_23 i (words check_a85441047056_23 i) = .yes ∧
    e.fact check_a85441047056_23 i (words check_a85441047056_23 i) = .yes :=
  positive_iff check_a85441047056_23 e i
example : tests check_a85441047056_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十九条（节选）　生活垃圾分类投放管理责任人应当履行以下职责：（一）建立生活垃圾分类投放日常管理制度，开展生活垃圾分类知识宣传；（二）组织生活垃圾分类投放，保持生活垃圾分类收集容器完好、整洁；
列举前两项分别核对
-/
def check_3275fa3ccb9d_19 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行以下职责", .must, "建立生活垃圾分类投放日常管理制度，开展生活垃圾分类知识宣传", "组织生活垃圾分类投放，保持生活垃圾分类收集容器完好、整洁"⟩
theorem rule_3275fa3ccb9d_19 (e : Evidence) (i : Position) :
    review check_3275fa3ccb9d_19 e i = .fulfilled ↔
    e.applies check_3275fa3ccb9d_19 i (words check_3275fa3ccb9d_19 i) = .yes ∧
    e.fact check_3275fa3ccb9d_19 i (words check_3275fa3ccb9d_19 i) = .yes :=
  positive_iff check_3275fa3ccb9d_19 e i
example : tests check_3275fa3ccb9d_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
