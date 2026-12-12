import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二十六条（节选）　县级以上人民政府应当建立农村公路养护管理资金多渠道筹集保障机制，资金主要来源包括：（一）县级以上人民政府安排的财政资金；（二）村（居）民委员会或者农村集体经济组织筹集的资金；
列举前两项归类核对
-/
def check_a64842f22181_26 : Rule :=
  ⟨"县级以上人民政府应当建立农村公路养护管理资金多渠道筹集保障机制，资金主要来源包括", .member, "县级以上人民政府安排的财政资金", "村（居）民委员会或者农村集体经济组织筹集的资金"⟩
theorem rule_a64842f22181_26 (e : Evidence) (i : Position) :
    review check_a64842f22181_26 e i = .listed ↔
    e.applies check_a64842f22181_26 i (words check_a64842f22181_26 i) = .yes ∧
    e.fact check_a64842f22181_26 i (words check_a64842f22181_26 i) = .yes :=
  positive_iff check_a64842f22181_26 e i
example : tests check_a64842f22181_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十三条（节选）　起草地方性法规应当符合以下要求：（一）不得与宪法、法律、行政法规、省地方性法规抵触；（二）与本市地方性法规协调；
列举前两项分别核对
-/
def check_01f462d4213f_13 : Rule :=
  ⟨"起草地方性法规应当符合以下要求", .must, "不得与宪法、法律、行政法规、省地方性法规抵触", "与本市地方性法规协调"⟩
theorem rule_01f462d4213f_13 (e : Evidence) (i : Position) :
    review check_01f462d4213f_13 e i = .fulfilled ↔
    e.applies check_01f462d4213f_13 i (words check_01f462d4213f_13 i) = .yes ∧
    e.fact check_01f462d4213f_13 i (words check_01f462d4213f_13 i) = .yes :=
  positive_iff check_01f462d4213f_13 e i
example : tests check_01f462d4213f_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第十二条（节选）　综合行政执法部门应当履行查处下列违法行为的职责：（一）因养犬影响市容环境卫生；（二）违法占用城市道路等公共场地进行犬只经营活动；
列举前两项分别核对
-/
def check_36189ff49cb2_12 : Rule :=
  ⟨"综合行政执法部门应当履行查处下列违法行为的职责", .must, "因养犬影响市容环境卫生", "违法占用城市道路等公共场地进行犬只经营活动"⟩
theorem rule_36189ff49cb2_12 (e : Evidence) (i : Position) :
    review check_36189ff49cb2_12 e i = .fulfilled ↔
    e.applies check_36189ff49cb2_12 i (words check_36189ff49cb2_12 i) = .yes ∧
    e.fact check_36189ff49cb2_12 i (words check_36189ff49cb2_12 i) = .yes :=
  positive_iff check_36189ff49cb2_12 e i
example : tests check_36189ff49cb2_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十八条（节选）　房屋共用部位维修、更新、改造的范围包括下列情形：（一）屋面防水层破损或者渗漏的；（二）楼体外墙雨水渗漏导致外墙内表面浸湿的；
列举前两项归类核对
-/
def check_cc57744a5e67_18 : Rule :=
  ⟨"房屋共用部位维修、更新、改造的范围包括下列情形", .member, "屋面防水层破损或者渗漏的", "楼体外墙雨水渗漏导致外墙内表面浸湿的"⟩
theorem rule_cc57744a5e67_18 (e : Evidence) (i : Position) :
    review check_cc57744a5e67_18 e i = .listed ↔
    e.applies check_cc57744a5e67_18 i (words check_cc57744a5e67_18 i) = .yes ∧
    e.fact check_cc57744a5e67_18 i (words check_cc57744a5e67_18 i) = .yes :=
  positive_iff check_cc57744a5e67_18 e i
example : tests check_cc57744a5e67_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十八条（节选）　市人民政府房地产行政主管部门应当提供物业管理活动相关的示范文本：（一）业主临时公约和前期物业服务合同；（二）业主大会议事规则；
列举前两项分别核对
-/
def check_749d199b07f2_18 : Rule :=
  ⟨"市人民政府房地产行政主管部门应当提供物业管理活动相关的示范文本", .must, "业主临时公约和前期物业服务合同", "业主大会议事规则"⟩
theorem rule_749d199b07f2_18 (e : Evidence) (i : Position) :
    review check_749d199b07f2_18 e i = .fulfilled ↔
    e.applies check_749d199b07f2_18 i (words check_749d199b07f2_18 i) = .yes ∧
    e.fact check_749d199b07f2_18 i (words check_749d199b07f2_18 i) = .yes :=
  positive_iff check_749d199b07f2_18 e i
example : tests check_749d199b07f2_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
