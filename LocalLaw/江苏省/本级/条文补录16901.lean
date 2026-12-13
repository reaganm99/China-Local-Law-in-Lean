import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第十一条（节选）　发展改革、自然资源、生态环境、住房城乡建设、城市管理、文化和旅游、应急、市场监管等部门和机构以及学校所在地乡（镇）人民政府、街道办事处，应当依法加强对学校及其周边区域建设活动和生产经营活动的监督管理，及时制止和查处下列行为：（一）建设易燃、易爆、有毒、有害等对学校安全有危害的项目的；（二）依傍学校围墙搭建建（构）筑物的；
按共同前提逐项核对前两项归属
-/
def check_14effadbe613_11 : Rule :=
  ⟨"发展改革、自然资源、生态环境、住房城乡建设、城市管理、文化和旅游、应急、市场监管等部门和机构以及学校所在地乡（镇）人民政府、街道办事处，应当依法加强对学校及其周边区域建设活动和生产经营活动的监督管理，及时制止和查处下列行为", .member, "建设易燃、易爆、有毒、有害等对学校安全有危害的项目的", "依傍学校围墙搭建建（构）筑物的"⟩
theorem rule_14effadbe613_11 (e : Evidence) (i : Position) :
    review check_14effadbe613_11 e i = .listed ↔
    e.applies check_14effadbe613_11 i (words check_14effadbe613_11 i) = .yes ∧
    e.fact check_14effadbe613_11 i (words check_14effadbe613_11 i) = .yes :=
  positive_iff check_14effadbe613_11 e i
example : tests check_14effadbe613_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第六十五条（节选）　常务委员会审查报请批准的地方性法规，如果发现其同省人民政府规章相抵触，应当根据情况作出处理：（一）认为报请批准的地方性法规不适当，但同宪法、法律、行政法规和本省的地方性法规不相抵触的，可以修改后予以批准；（二）认为省人民政府规章不适当的，应当批准报请批准的地方性法规，并对省人民政府规章依法作出处理决定。
按共同前提逐项核对前两项归属
-/
def check_b6c8d2f959a6_65 : Rule :=
  ⟨"常务委员会审查报请批准的地方性法规，如果发现其同省人民政府规章相抵触，应当根据情况作出处理", .member, "认为报请批准的地方性法规不适当，但同宪法、法律、行政法规和本省的地方性法规不相抵触的，可以修改后予以批准", "认为省人民政府规章不适当的，应当批准报请批准的地方性法规，并对省人民政府规章依法作出处理决定"⟩
theorem rule_b6c8d2f959a6_65 (e : Evidence) (i : Position) :
    review check_b6c8d2f959a6_65 e i = .listed ↔
    e.applies check_b6c8d2f959a6_65 i (words check_b6c8d2f959a6_65 i) = .yes ∧
    e.fact check_b6c8d2f959a6_65 i (words check_b6c8d2f959a6_65 i) = .yes :=
  positive_iff check_b6c8d2f959a6_65 e i
example : tests check_b6c8d2f959a6_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c
原文节选
第三十条（节选）　农业农村主管部门在执行监督检查任务，履行下列相关职责时，有关单位和个人应当予以支持、配合，不得阻挠、拒绝：（一）对动物饲养、经营、隔离场所和动物产品生产、运输、贮藏、经营场所进行检查；（二）对动物、动物产品采样、留验、抽检；
按共同前提逐项核对前两项归属
-/
def check_1328765c49c7_30 : Rule :=
  ⟨"农业农村主管部门在执行监督检查任务，履行下列相关职责时，有关单位和个人应当予以支持、配合，不得阻挠、拒绝", .member, "对动物饲养、经营、隔离场所和动物产品生产、运输、贮藏、经营场所进行检查", "对动物、动物产品采样、留验、抽检"⟩
theorem rule_1328765c49c7_30 (e : Evidence) (i : Position) :
    review check_1328765c49c7_30 e i = .listed ↔
    e.applies check_1328765c49c7_30 i (words check_1328765c49c7_30 i) = .yes ∧
    e.fact check_1328765c49c7_30 i (words check_1328765c49c7_30 i) = .yes :=
  positive_iff check_1328765c49c7_30 e i
example : tests check_1328765c49c7_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十七条（节选）　农药、兽药广告不得含有下列内容：（一）作出“无害”“无毒”“无残留”“保证高产”等表示安全性和功效的断言或者保证的；（二）使用科研单位、学术机构、技术推广机构、行业协会或者用户、有关专业人员的名义、形象作推荐、证明的；
按共同前提逐项核对前两项归属
-/
def check_48cf6f57df5d_17 : Rule :=
  ⟨"农药、兽药广告不得含有下列内容", .member, "作出“无害”“无毒”“无残留”“保证高产”等表示安全性和功效的断言或者保证的", "使用科研单位、学术机构、技术推广机构、行业协会或者用户、有关专业人员的名义、形象作推荐、证明的"⟩
theorem rule_48cf6f57df5d_17 (e : Evidence) (i : Position) :
    review check_48cf6f57df5d_17 e i = .listed ↔
    e.applies check_48cf6f57df5d_17 i (words check_48cf6f57df5d_17 i) = .yes ∧
    e.fact check_48cf6f57df5d_17 i (words check_48cf6f57df5d_17 i) = .yes :=
  positive_iff check_48cf6f57df5d_17 e i
example : tests check_48cf6f57df5d_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第三十四条（节选）　违反本条例规定，机动车维修经营者有下列情形之一的，责令限期整改；限期整改不合格的，予以通报：（一）虚报机动车维修项目、维修工时、诊断、加工、检测费用以及材料费用的；（二）未按照规定的技术标准进行维修的；
按共同前提逐项核对前两项归属
-/
def check_dfc0bd9a91ff_34 : Rule :=
  ⟨"违反本条例规定，机动车维修经营者有下列情形之一的，责令限期整改；限期整改不合格的，予以通报", .member, "虚报机动车维修项目、维修工时、诊断、加工、检测费用以及材料费用的", "未按照规定的技术标准进行维修的"⟩
theorem rule_dfc0bd9a91ff_34 (e : Evidence) (i : Position) :
    review check_dfc0bd9a91ff_34 e i = .listed ↔
    e.applies check_dfc0bd9a91ff_34 i (words check_dfc0bd9a91ff_34 i) = .yes ∧
    e.fact check_dfc0bd9a91ff_34 i (words check_dfc0bd9a91ff_34 i) = .yes :=
  positive_iff check_dfc0bd9a91ff_34 e i
example : tests check_dfc0bd9a91ff_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第三十二条（节选）　禁止在港口水域内从事下列活动：（一）养殖、种植和捕捞；（二）倾倒泥土、砂石、垃圾和其他废弃物，或者违法排放超过规定标准的有毒、有害物质；
按共同前提逐项核对前两项归属
-/
def check_cea0c0e1bcaa_32 : Rule :=
  ⟨"禁止在港口水域内从事下列活动", .member, "养殖、种植和捕捞", "倾倒泥土、砂石、垃圾和其他废弃物，或者违法排放超过规定标准的有毒、有害物质"⟩
theorem rule_cea0c0e1bcaa_32 (e : Evidence) (i : Position) :
    review check_cea0c0e1bcaa_32 e i = .listed ↔
    e.applies check_cea0c0e1bcaa_32 i (words check_cea0c0e1bcaa_32 i) = .yes ∧
    e.fact check_cea0c0e1bcaa_32 i (words check_cea0c0e1bcaa_32 i) = .yes :=
  positive_iff check_cea0c0e1bcaa_32 e i
example : tests check_cea0c0e1bcaa_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第二十三条（节选）　禁止在渔业港口内从事下列活动：（一）养殖、种植和捕捞；（二）倾倒泥土、砂石、垃圾和其他废弃物，弃置废旧船舶，或者排放油类、含油混合物以及其他有毒、有害物质；
按共同前提逐项核对前两项归属
-/
def check_8b440ac3f355_23 : Rule :=
  ⟨"禁止在渔业港口内从事下列活动", .member, "养殖、种植和捕捞", "倾倒泥土、砂石、垃圾和其他废弃物，弃置废旧船舶，或者排放油类、含油混合物以及其他有毒、有害物质"⟩
theorem rule_8b440ac3f355_23 (e : Evidence) (i : Position) :
    review check_8b440ac3f355_23 e i = .listed ↔
    e.applies check_8b440ac3f355_23 i (words check_8b440ac3f355_23 i) = .yes ∧
    e.fact check_8b440ac3f355_23 i (words check_8b440ac3f355_23 i) = .yes :=
  positive_iff check_8b440ac3f355_23 e i
example : tests check_8b440ac3f355_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十七条（节选）　社会工作服务机构可以为实施严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年罪犯、未成年被害人提供下列司法社会服务：（一）附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等；（二）拘留所、看守所、未成年犯管教所、戒毒所等场所的矫治教育；
按共同前提逐项核对前两项归属
-/
def check_e484e80ff537_47 : Rule :=
  ⟨"社会工作服务机构可以为实施严重不良行为的未成年人、未成年犯罪嫌疑人、未成年被告人、未成年罪犯、未成年被害人提供下列司法社会服务", .member, "附条件不起诉考察帮教、社会调查、合适成年人到场、心理辅导、法庭教育、社会观护、行为矫治、被害人救助等", "拘留所、看守所、未成年犯管教所、戒毒所等场所的矫治教育"⟩
theorem rule_e484e80ff537_47 (e : Evidence) (i : Position) :
    review check_e484e80ff537_47 e i = .listed ↔
    e.applies check_e484e80ff537_47 i (words check_e484e80ff537_47 i) = .yes ∧
    e.fact check_e484e80ff537_47 i (words check_e484e80ff537_47 i) = .yes :=
  positive_iff check_e484e80ff537_47 e i
example : tests check_e484e80ff537_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
