import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十四条（节选）　下列建设工程，应当配套建设相应的公共交通设施：（一）新建、改建或者扩建商业中心、住宅小区、产业园区、旅游景区、学校、医院等人员密集场所，以及火车站、飞机场、汽车站等客流集散场所；（二）新建、改建或者扩建文化、卫生、体育、娱乐等大型公共设施。
按引导语核对前两项的归属
-/
def check_efc1c5e5ae5d_14 : Rule :=
  ⟨"下列建设工程，应当配套建设相应的公共交通设施", .member, "新建、改建或者扩建商业中心、住宅小区、产业园区、旅游景区、学校、医院等人员密集场所，以及火车站、飞机场、汽车站等客流集散场所", "新建、改建或者扩建文化、卫生、体育、娱乐等大型公共设施"⟩
theorem rule_efc1c5e5ae5d_14 (e : Evidence) (i : Position) :
    review check_efc1c5e5ae5d_14 e i = .listed ↔
    e.applies check_efc1c5e5ae5d_14 i (words check_efc1c5e5ae5d_14 i) = .yes ∧
    e.fact check_efc1c5e5ae5d_14 i (words check_efc1c5e5ae5d_14 i) = .yes :=
  positive_iff check_efc1c5e5ae5d_14 e i
example : tests check_efc1c5e5ae5d_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第十八条（节选）　城市供水设施管理和维护责任按照以下原则划分，供用水合同另有约定的从其约定：（一）已经实现抄表到户的，以结算水表为界，结算水表前（含结算水表）的部分由公共供水单位管理和维护，结算水表后的部分由所有权人管理和维护；（二）本条例实施前未实现抄表到户、以住宅小区或者住宅楼单元结算的，以进水管总闸门为界，进水管总闸门前（含进水管总闸门）的部分由公共供水单位管理和维护；进水管总闸门后的部分由所有权人或者其委托的单位管理和维护；
按引导语核对前两项的归属
-/
def check_5800c291cb21_18 : Rule :=
  ⟨"城市供水设施管理和维护责任按照以下原则划分，供用水合同另有约定的从其约定", .member, "已经实现抄表到户的，以结算水表为界，结算水表前（含结算水表）的部分由公共供水单位管理和维护，结算水表后的部分由所有权人管理和维护", "本条例实施前未实现抄表到户、以住宅小区或者住宅楼单元结算的，以进水管总闸门为界，进水管总闸门前（含进水管总闸门）的部分由公共供水单位管理和维护；进水管总闸门后的部分由所有权人或者其委托的单位管理和维护"⟩
theorem rule_5800c291cb21_18 (e : Evidence) (i : Position) :
    review check_5800c291cb21_18 e i = .listed ↔
    e.applies check_5800c291cb21_18 i (words check_5800c291cb21_18 i) = .yes ∧
    e.fact check_5800c291cb21_18 i (words check_5800c291cb21_18 i) = .yes :=
  positive_iff check_5800c291cb21_18 e i
example : tests check_5800c291cb21_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十条（节选）　禁止任何单位和个人实施下列用水行为：（一）擅自在城市公共供水管网上取水；（二）擅自转供城市供水或者改变用水性质；
按引导语核对前两项禁止事项
-/
def check_5800c291cb21_30 : Rule :=
  ⟨"禁止任何单位和个人实施下列用水行为", .ban, "擅自在城市公共供水管网上取水", "擅自转供城市供水或者改变用水性质"⟩
theorem rule_5800c291cb21_30 (e : Evidence) (i : Position) :
    review check_5800c291cb21_30 e i = .prohibited ↔
    e.applies check_5800c291cb21_30 i (words check_5800c291cb21_30 i) = .yes ∧
    e.fact check_5800c291cb21_30 i (words check_5800c291cb21_30 i) = .yes :=
  positive_iff check_5800c291cb21_30 e i
example : tests check_5800c291cb21_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三十三条（节选）　物业服务人应当按照物业服务合同的约定向物业管理区域派驻负责人员和必要的工作人员，履行下列义务：（一）提供清洁卫生、绿化养护、秩序维护等基本服务；（二）依法维护、管理物业管理区域内的公用设施；
按引导语核对前两项的归属
-/
def check_c1de956f4ed7_33 : Rule :=
  ⟨"物业服务人应当按照物业服务合同的约定向物业管理区域派驻负责人员和必要的工作人员，履行下列义务", .member, "提供清洁卫生、绿化养护、秩序维护等基本服务", "依法维护、管理物业管理区域内的公用设施"⟩
theorem rule_c1de956f4ed7_33 (e : Evidence) (i : Position) :
    review check_c1de956f4ed7_33 e i = .listed ↔
    e.applies check_c1de956f4ed7_33 i (words check_c1de956f4ed7_33 i) = .yes ∧
    e.fact check_c1de956f4ed7_33 i (words check_c1de956f4ed7_33 i) = .yes :=
  positive_iff check_c1de956f4ed7_33 e i
example : tests check_c1de956f4ed7_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第三十四条（节选）　物业服务人应当在物业管理区域内显著位置设置公示栏，如实公示并及时更新下列信息：（一）营业执照、负责人、二十四小时服务电话、投诉电话；（二）物业服务的等级标准、内容，收费的项目、计费方式、收费依据和标准等；
按引导语核对前两项的归属
-/
def check_c1de956f4ed7_34 : Rule :=
  ⟨"物业服务人应当在物业管理区域内显著位置设置公示栏，如实公示并及时更新下列信息", .member, "营业执照、负责人、二十四小时服务电话、投诉电话", "物业服务的等级标准、内容，收费的项目、计费方式、收费依据和标准等"⟩
theorem rule_c1de956f4ed7_34 (e : Evidence) (i : Position) :
    review check_c1de956f4ed7_34 e i = .listed ↔
    e.applies check_c1de956f4ed7_34 i (words check_c1de956f4ed7_34 i) = .yes ∧
    e.fact check_c1de956f4ed7_34 i (words check_c1de956f4ed7_34 i) = .yes :=
  positive_iff check_c1de956f4ed7_34 e i
example : tests check_c1de956f4ed7_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第二十五条（节选）　驾驶电动车禁止下列行为：（一）逆向行驶;（二）牵引动物及其他车辆；
按引导语核对前两项禁止事项
-/
def check_148d9875ddd9_25 : Rule :=
  ⟨"驾驶电动车禁止下列行为", .ban, "逆向行驶", "牵引动物及其他车辆"⟩
theorem rule_148d9875ddd9_25 (e : Evidence) (i : Position) :
    review check_148d9875ddd9_25 e i = .prohibited ↔
    e.applies check_148d9875ddd9_25 i (words check_148d9875ddd9_25 i) = .yes ∧
    e.fact check_148d9875ddd9_25 i (words check_148d9875ddd9_25 i) = .yes :=
  positive_iff check_148d9875ddd9_25 e i
example : tests check_148d9875ddd9_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十五条（节选）　使用电动车从事物流、配送、外卖等经营活动的企业应当落实安全管理主体责任，对本企业所属的电动车、驾驶人以及用于本企业业务经营的电动车进行管理，并遵守下列规定：（一）建立健全内部安全制度，明确安全责任人；（二）建立电动车及驾驶人信息台账，组织驾驶人开展交通安全、消防安全等法律、法规学习培训；
按引导语核对前两项义务
-/
def check_148d9875ddd9_35 : Rule :=
  ⟨"使用电动车从事物流、配送、外卖等经营活动的企业应当落实安全管理主体责任，对本企业所属的电动车、驾驶人以及用于本企业业务经营的电动车进行管理，并遵守下列规定", .must, "建立健全内部安全制度，明确安全责任人", "建立电动车及驾驶人信息台账，组织驾驶人开展交通安全、消防安全等法律、法规学习培训"⟩
theorem rule_148d9875ddd9_35 (e : Evidence) (i : Position) :
    review check_148d9875ddd9_35 e i = .fulfilled ↔
    e.applies check_148d9875ddd9_35 i (words check_148d9875ddd9_35 i) = .yes ∧
    e.fact check_148d9875ddd9_35 i (words check_148d9875ddd9_35 i) = .yes :=
  positive_iff check_148d9875ddd9_35 e i
example : tests check_148d9875ddd9_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
