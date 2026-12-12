import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五十八条（节选）　物业服务区域内依法属于全体业主所有的公共收益包括：（一）利用业主的共有部分、共用设施设备进行汽车停放、设置广告、出租场地等经营产生的收入，在扣除合理成本之后所得收益；（二）共用部分被依法征收的补偿费；
列举前两项归类核对
-/
def check_d7f796a17a9e_58 : Rule :=
  ⟨"物业服务区域内依法属于全体业主所有的公共收益包括", .member, "利用业主的共有部分、共用设施设备进行汽车停放、设置广告、出租场地等经营产生的收入，在扣除合理成本之后所得收益", "共用部分被依法征收的补偿费"⟩
theorem rule_d7f796a17a9e_58 (e : Evidence) (i : Position) :
    review check_d7f796a17a9e_58 e i = .listed ↔
    e.applies check_d7f796a17a9e_58 i (words check_d7f796a17a9e_58 i) = .yes ∧
    e.fact check_d7f796a17a9e_58 i (words check_d7f796a17a9e_58 i) = .yes :=
  positive_iff check_d7f796a17a9e_58 e i
example : tests check_d7f796a17a9e_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四十二条（节选）　农村公路建设、管理、养护和运营的资金包括：（一）各级人民政府安排的财政性资金；（二）中央和省级补助资金；
列举前两项归类核对
-/
def check_55469f52a95f_42 : Rule :=
  ⟨"农村公路建设、管理、养护和运营的资金包括", .member, "各级人民政府安排的财政性资金", "中央和省级补助资金"⟩
theorem rule_55469f52a95f_42 (e : Evidence) (i : Position) :
    review check_55469f52a95f_42 e i = .listed ↔
    e.applies check_55469f52a95f_42 i (words check_55469f52a95f_42 i) = .yes ∧
    e.fact check_55469f52a95f_42 i (words check_55469f52a95f_42 i) = .yes :=
  positive_iff check_55469f52a95f_42 e i
example : tests check_55469f52a95f_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十二条（节选）　长江岸线资源保护区的范围包括：（一）饮用水水源一级保护区、调水水源保护区等为保障供水安全划定的区域；（二）长江扬中段暗纹鲀刀鲚国家水产种质资源保护区核心区；
列举前两项归类核对
-/
def check_6e25e1714a0c_12 : Rule :=
  ⟨"长江岸线资源保护区的范围包括", .member, "饮用水水源一级保护区、调水水源保护区等为保障供水安全划定的区域", "长江扬中段暗纹鲀刀鲚国家水产种质资源保护区核心区"⟩
theorem rule_6e25e1714a0c_12 (e : Evidence) (i : Position) :
    review check_6e25e1714a0c_12 e i = .listed ↔
    e.applies check_6e25e1714a0c_12 i (words check_6e25e1714a0c_12 i) = .yes ∧
    e.fact check_6e25e1714a0c_12 i (words check_6e25e1714a0c_12 i) = .yes :=
  positive_iff check_6e25e1714a0c_12 e i
example : tests check_6e25e1714a0c_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十四条（节选）　长江岸线资源保留区的范围包括：（一）饮用水水源二级保护区；（二）长江扬中段暗纹鲀刀鲚国家水产种质资源保护区部分实验区；
列举前两项归类核对
-/
def check_6e25e1714a0c_14 : Rule :=
  ⟨"长江岸线资源保留区的范围包括", .member, "饮用水水源二级保护区", "长江扬中段暗纹鲀刀鲚国家水产种质资源保护区部分实验区"⟩
theorem rule_6e25e1714a0c_14 (e : Evidence) (i : Position) :
    review check_6e25e1714a0c_14 e i = .listed ↔
    e.applies check_6e25e1714a0c_14 i (words check_6e25e1714a0c_14 i) = .yes ∧
    e.fact check_6e25e1714a0c_14 i (words check_6e25e1714a0c_14 i) = .yes :=
  positive_iff check_6e25e1714a0c_14 e i
example : tests check_6e25e1714a0c_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市长江岸线资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f0bc032954
原文节选
第十六条（节选）　长江岸线资源控制利用区的范围包括：（一）开发利用对防洪安全、河势稳定、供水安全、航道稳定可能造成不利影响，需要控制其开发利用强度的区域；（二）险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区等需要控制其开发利用方式的区域；
列举前两项归类核对
-/
def check_6e25e1714a0c_16 : Rule :=
  ⟨"长江岸线资源控制利用区的范围包括", .member, "开发利用对防洪安全、河势稳定、供水安全、航道稳定可能造成不利影响，需要控制其开发利用强度的区域", "险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区等需要控制其开发利用方式的区域"⟩
theorem rule_6e25e1714a0c_16 (e : Evidence) (i : Position) :
    review check_6e25e1714a0c_16 e i = .listed ↔
    e.applies check_6e25e1714a0c_16 i (words check_6e25e1714a0c_16 i) = .yes ∧
    e.fact check_6e25e1714a0c_16 i (words check_6e25e1714a0c_16 i) = .yes :=
  positive_iff check_6e25e1714a0c_16 e i
example : tests check_6e25e1714a0c_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十六条（节选）　非遗代表性传承人享有以下权利：（一）取得非遗代表性传承人固定补助；（二）取得开展传承、传播或者其他活动相应的报酬；
列举前两项归类核对
-/
def check_7da007a04c20_16 : Rule :=
  ⟨"非遗代表性传承人享有以下权利", .member, "取得非遗代表性传承人固定补助", "取得开展传承、传播或者其他活动相应的报酬"⟩
theorem rule_7da007a04c20_16 (e : Evidence) (i : Position) :
    review check_7da007a04c20_16 e i = .listed ↔
    e.applies check_7da007a04c20_16 i (words check_7da007a04c20_16 i) = .yes ∧
    e.fact check_7da007a04c20_16 i (words check_7da007a04c20_16 i) = .yes :=
  positive_iff check_7da007a04c20_16 e i
example : tests check_7da007a04c20_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
