import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第六十八条（节选）　违反本条例第四十二条和第五十条规定，有下列行为之一的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任：（一）携带易燃、易爆、剧毒等危险品乘车的；（二）非法拦截或者强行上下公共汽车的；
按共同前提逐项核对前两项归属
-/
def check_deb1de553f84_68 : Rule :=
  ⟨"违反本条例第四十二条和第五十条规定，有下列行为之一的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任", .member, "携带易燃、易爆、剧毒等危险品乘车的", "非法拦截或者强行上下公共汽车的"⟩
theorem rule_deb1de553f84_68 (e : Evidence) (i : Position) :
    review check_deb1de553f84_68 e i = .listed ↔
    e.applies check_deb1de553f84_68 i (words check_deb1de553f84_68 i) = .yes ∧
    e.fact check_deb1de553f84_68 i (words check_deb1de553f84_68 i) = .yes :=
  positive_iff check_deb1de553f84_68 e i
example : tests check_deb1de553f84_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第四十条（节选）　出租汽车行业管理机构工作人员在管理和服务时应当做到：（一）公开办事制度，接受社会监督；（二）履行服务和管理职责，热情服务、秉公办事、文明执法。
按共同前提逐项核对前两项归属
-/
def check_64a2967834fa_40 : Rule :=
  ⟨"出租汽车行业管理机构工作人员在管理和服务时应当做到", .member, "公开办事制度，接受社会监督", "履行服务和管理职责，热情服务、秉公办事、文明执法"⟩
theorem rule_64a2967834fa_40 (e : Evidence) (i : Position) :
    review check_64a2967834fa_40 e i = .listed ↔
    e.applies check_64a2967834fa_40 i (words check_64a2967834fa_40 i) = .yes ∧
    e.fact check_64a2967834fa_40 i (words check_64a2967834fa_40 i) = .yes :=
  positive_iff check_64a2967834fa_40 e i
example : tests check_64a2967834fa_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三条（节选）　本条例所称市政工程设施包括：（一）城市道路：车行道、人行道、隔车带、路肩、广场及其附属设施；（二）城市桥涵：桥梁、地下通道、涵洞、隧道及其附属设施；
按共同前提逐项核对前两项归属
-/
def check_138cc67b1861_3 : Rule :=
  ⟨"本条例所称市政工程设施包括", .member, "城市道路：车行道、人行道、隔车带、路肩、广场及其附属设施", "城市桥涵：桥梁、地下通道、涵洞、隧道及其附属设施"⟩
theorem rule_138cc67b1861_3 (e : Evidence) (i : Position) :
    review check_138cc67b1861_3 e i = .listed ↔
    e.applies check_138cc67b1861_3 i (words check_138cc67b1861_3 i) = .yes ∧
    e.fact check_138cc67b1861_3 i (words check_138cc67b1861_3 i) = .yes :=
  positive_iff check_138cc67b1861_3 e i
example : tests check_138cc67b1861_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十三条（节选）　下列易遭受雷电灾害的建（构）筑物、设施或场所，应当按照国家或者地方技术规范（标准）设计、安装防雷装置，并按照国家规定进行设计审核与竣工验收：（一）《建筑物防雷设计规范》划定的一、二、三类防雷建（构）筑物和含有电子信息系统的建（构）筑物；（二）易燃易爆物品和其他危险化学品的生产和储存场所；
按共同前提逐项核对前两项归属
-/
def check_d54a50f9525d_23 : Rule :=
  ⟨"下列易遭受雷电灾害的建（构）筑物、设施或场所，应当按照国家或者地方技术规范（标准）设计、安装防雷装置，并按照国家规定进行设计审核与竣工验收", .member, "《建筑物防雷设计规范》划定的一、二、三类防雷建（构）筑物和含有电子信息系统的建（构）筑物", "易燃易爆物品和其他危险化学品的生产和储存场所"⟩
theorem rule_d54a50f9525d_23 (e : Evidence) (i : Position) :
    review check_d54a50f9525d_23 e i = .listed ↔
    e.applies check_d54a50f9525d_23 i (words check_d54a50f9525d_23 i) = .yes ∧
    e.fact check_d54a50f9525d_23 i (words check_d54a50f9525d_23 i) = .yes :=
  positive_iff check_d54a50f9525d_23 e i
example : tests check_d54a50f9525d_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第十六条（节选）　特种行业的经营者履行下列义务：（一）教育从业人员遵守法律、法规、规章和社会公德、职业道德；（二）建立和完善治安防范制度，排查治安隐患，落实治安防范措施；
按共同前提逐项核对前两项归属
-/
def check_89ac5b2ca3da_16 : Rule :=
  ⟨"特种行业的经营者履行下列义务", .member, "教育从业人员遵守法律、法规、规章和社会公德、职业道德", "建立和完善治安防范制度，排查治安隐患，落实治安防范措施"⟩
theorem rule_89ac5b2ca3da_16 (e : Evidence) (i : Position) :
    review check_89ac5b2ca3da_16 e i = .listed ↔
    e.applies check_89ac5b2ca3da_16 i (words check_89ac5b2ca3da_16 i) = .yes ∧
    e.fact check_89ac5b2ca3da_16 i (words check_89ac5b2ca3da_16 i) = .yes :=
  positive_iff check_89ac5b2ca3da_16 e i
example : tests check_89ac5b2ca3da_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第二十七条（节选）　公安机关实施特种行业治安管理，应当履行下列职责：（一）指导、监督经营者建立内部治安防范制度，落实治安防范措施；（二）实施特种行业的许可和备案，定期将许可和备案的特种行业经营者名单向社会公布；
按共同前提逐项核对前两项归属
-/
def check_89ac5b2ca3da_27 : Rule :=
  ⟨"公安机关实施特种行业治安管理，应当履行下列职责", .member, "指导、监督经营者建立内部治安防范制度，落实治安防范措施", "实施特种行业的许可和备案，定期将许可和备案的特种行业经营者名单向社会公布"⟩
theorem rule_89ac5b2ca3da_27 (e : Evidence) (i : Position) :
    review check_89ac5b2ca3da_27 e i = .listed ↔
    e.applies check_89ac5b2ca3da_27 i (words check_89ac5b2ca3da_27 i) = .yes ∧
    e.fact check_89ac5b2ca3da_27 i (words check_89ac5b2ca3da_27 i) = .yes :=
  positive_iff check_89ac5b2ca3da_27 e i
example : tests check_89ac5b2ca3da_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第十六条（节选）　黑河引水系统水源保护区的划分：（一）一级保护区：河流从取水口起上游一千米至下游一百米的水域及其两侧河岸外延一百米的陆域，水库从水库大坝至回水末端的水域及其正常水位线外延一百米的陆域；（二）二级保护区：河流从一级保护区上界起上溯二千米的水域及其两侧河岸外延二百米的陆域，水库从流入水库的河流的入口上溯二千米的水域，以及河岸两侧外延二百米的陆域，及其一级保护区以外库区两侧的全部汇水坡面；
按共同前提逐项核对前两项归属
-/
def check_f1c3fa3435d7_16 : Rule :=
  ⟨"黑河引水系统水源保护区的划分", .member, "一级保护区：河流从取水口起上游一千米至下游一百米的水域及其两侧河岸外延一百米的陆域，水库从水库大坝至回水末端的水域及其正常水位线外延一百米的陆域", "二级保护区：河流从一级保护区上界起上溯二千米的水域及其两侧河岸外延二百米的陆域，水库从流入水库的河流的入口上溯二千米的水域，以及河岸两侧外延二百米的陆域，及其一级保护区以外库区两侧的全部汇水坡面"⟩
theorem rule_f1c3fa3435d7_16 (e : Evidence) (i : Position) :
    review check_f1c3fa3435d7_16 e i = .listed ↔
    e.applies check_f1c3fa3435d7_16 i (words check_f1c3fa3435d7_16 i) = .yes ∧
    e.fact check_f1c3fa3435d7_16 i (words check_f1c3fa3435d7_16 i) = .yes :=
  positive_iff check_f1c3fa3435d7_16 e i
example : tests check_f1c3fa3435d7_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
