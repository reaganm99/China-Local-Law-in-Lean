import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十条（节选）　规定本市行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa0e2ee84748_10 : Rule :=
  ⟨"规定本市行政区域特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_fa0e2ee84748_10 (e : Evidence) :
    review check_fa0e2ee84748_10 e = outcome check_fa0e2ee84748_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa0e2ee84748_10.context = .yes ∧ e.party check_fa0e2ee84748_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa0e2ee84748_10.action = .yes ∧ qualification check_fa0e2ee84748_10 e = .yes :=
  review_iff check_fa0e2ee84748_10 e
example : tests check_fa0e2ee84748_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的具体情况和实际需要，可以与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域内或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fa0e2ee84748_57 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的具体情况和实际需要，", "本分句依上下文确定的适用主体", "", "与有关设区的市人民代表大会及其常务委员会协同制定地方性法规，在本行政区域内或者有关区域内实施", .choice⟩
theorem rule_fa0e2ee84748_57 (e : Evidence) :
    review check_fa0e2ee84748_57 e = outcome check_fa0e2ee84748_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa0e2ee84748_57.context = .yes ∧ e.party check_fa0e2ee84748_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa0e2ee84748_57.action = .yes ∧ qualification check_fa0e2ee84748_57 e = .yes :=
  review_iff check_fa0e2ee84748_57 e
example : tests check_fa0e2ee84748_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第七条（节选）　接到举报的生态环境主管部门和其他负有土壤污染防治监督管理职责的部门应当及时处理，并对举报人的相关信息予以保密，处理结果向举报人反馈；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2a94ee0afa3_7 : Rule :=
  ⟨"接到举报的生态环境主管部门和其他负有土壤污染防治监督管理职责的部门", "接到举报的生态环境主管部门和其他负有土壤污染防治监督管理职责的部门", "及时", "处理，并对举报人的相关信息予以保密，处理结果向举报人反馈", .duty⟩
theorem rule_b2a94ee0afa3_7 (e : Evidence) :
    review check_b2a94ee0afa3_7 e = outcome check_b2a94ee0afa3_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2a94ee0afa3_7.context = .yes ∧ e.party check_b2a94ee0afa3_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2a94ee0afa3_7.action = .yes ∧ qualification check_b2a94ee0afa3_7 e = .yes :=
  review_iff check_b2a94ee0afa3_7 e
example : tests check_b2a94ee0afa3_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第十五条（节选）　市、县（区）人民政府应当合理布局设立农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜回收点，健全回收、贮运和综合利用网络，实施集中无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b2a94ee0afa3_15 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "合理布局设立农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜回收点，健全回收、贮运和综合利用网络，实施集中无害化处理", .duty⟩
theorem rule_b2a94ee0afa3_15 (e : Evidence) :
    review check_b2a94ee0afa3_15 e = outcome check_b2a94ee0afa3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2a94ee0afa3_15.context = .yes ∧ e.party check_b2a94ee0afa3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2a94ee0afa3_15.action = .yes ∧ qualification check_b2a94ee0afa3_15 e = .yes :=
  review_iff check_b2a94ee0afa3_15 e
example : tests check_b2a94ee0afa3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第二十四条（节选）　城市绿地养护管理责任人应当按照养护技术规范和标准进行养护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_599dd72c644a_24 : Rule :=
  ⟨"城市绿地养护管理责任人", "城市绿地养护管理责任人", "", "按照养护技术规范和标准进行养护", .duty⟩
theorem rule_599dd72c644a_24 (e : Evidence) :
    review check_599dd72c644a_24 e = outcome check_599dd72c644a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_599dd72c644a_24.context = .yes ∧ e.party check_599dd72c644a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_599dd72c644a_24.action = .yes ∧ qualification check_599dd72c644a_24 e = .yes :=
  review_iff check_599dd72c644a_24 e
example : tests check_599dd72c644a_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十七条（节选）　市、县（区）人民政府及其农业农村、林业等部门应当积极推广缓释控肥新技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_27cc98f88101_47 : Rule :=
  ⟨"市、县（区）人民政府及其农业农村、林业等部门", "市、县（区）人民政府及其农业农村、林业等部门", "", "积极推广缓释控肥新技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染", .duty⟩
theorem rule_27cc98f88101_47 (e : Evidence) :
    review check_27cc98f88101_47 e = outcome check_27cc98f88101_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_27cc98f88101_47.context = .yes ∧ e.party check_27cc98f88101_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27cc98f88101_47.action = .yes ∧ qualification check_27cc98f88101_47 e = .yes :=
  review_iff check_27cc98f88101_47 e
example : tests check_27cc98f88101_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第十八条（节选）　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏等措施，并建设地下水水质监测井进行监测，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0556c9396557_18 : Rule :=
  ⟨"化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，", "本分句依上下文确定的适用主体", "", "采取防渗漏等措施，并建设地下水水质监测井进行监测，防止地下水污染", .duty⟩
theorem rule_0556c9396557_18 (e : Evidence) :
    review check_0556c9396557_18 e = outcome check_0556c9396557_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0556c9396557_18.context = .yes ∧ e.party check_0556c9396557_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0556c9396557_18.action = .yes ∧ qualification check_0556c9396557_18 e = .yes :=
  review_iff check_0556c9396557_18 e
example : tests check_0556c9396557_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十八条（节选）　新建、改建、扩建城乡基础设施、居住小区、商业住宅、办公用房等建设项目，应当同步规划建设雨水收集利用和污水处理回用设施，并采取雨污分流等措施，减少水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0556c9396557_28 : Rule :=
  ⟨"新建、改建、扩建城乡基础设施、居住小区、商业住宅、办公用房等建设项目，", "本分句依上下文确定的适用主体", "同步", "规划建设雨水收集利用和污水处理回用设施，并采取雨污分流等措施，减少水污染", .duty⟩
theorem rule_0556c9396557_28 (e : Evidence) :
    review check_0556c9396557_28 e = outcome check_0556c9396557_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0556c9396557_28.context = .yes ∧ e.party check_0556c9396557_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0556c9396557_28.action = .yes ∧ qualification check_0556c9396557_28 e = .yes :=
  review_iff check_0556c9396557_28 e
example : tests check_0556c9396557_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《菏泽市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6
原文节选
第二十九条（节选）　业主委员会可以按照有关法律法规的规定，对侵害业主共同利益的行为申请仲裁或者提起诉讼。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1eda1e2d04f7_29 : Rule :=
  ⟨"业主委员会", "业主委员会", "", "按照有关法律法规的规定，对侵害业主共同利益的行为申请仲裁或者提起诉讼", .choice⟩
theorem rule_1eda1e2d04f7_29 (e : Evidence) :
    review check_1eda1e2d04f7_29 e = outcome check_1eda1e2d04f7_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1eda1e2d04f7_29.context = .yes ∧ e.party check_1eda1e2d04f7_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1eda1e2d04f7_29.action = .yes ∧ qualification check_1eda1e2d04f7_29 e = .yes :=
  review_iff check_1eda1e2d04f7_29 e
example : tests check_1eda1e2d04f7_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
