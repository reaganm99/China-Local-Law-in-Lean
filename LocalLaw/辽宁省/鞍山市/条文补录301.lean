import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文
第六十五条　有下列情形之一的，常务委员会应当组织对地方性法规进行清理：
（一）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会明确要求进行清理的；
（二）法律、行政法规、省地方性法规制定、修改或者废止后，地方性法规与其不一致的；
（三）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（四）地方性法规之间对同一事项规定不一致或者不协调的；
（五）其他需要进行清理的情形。
对现行有效的地方性法规进行清理，可以采用集中修改或者废止的方式，对多件地方性法规一并提出修改案或者废止案。
列举情形之一 · 「有下列情形之一的，常务委员会应当组织对地方性法规进行清理：」
-/
def check_f9df89fcc933_65 := review .alternative 5
theorem rule_f9df89fcc933_65 (xs : List Item) :
    check_f9df89fcc933_65 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_f9df89fcc933_65 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_f9df89fcc933_65 (List.replicate 5 .no) = .clear := by decide
example : check_f9df89fcc933_65 (List.replicate 5 .unknown) = .pending := by decide
example : check_f9df89fcc933_65 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《鞍山市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a
原文
第十条　就重大事项向市人民代表大会常务委员会报告或者征求意见的，应当提供下列材料：
（一）关于该重大事项的基本情况；
（二）与该重大事项有关的法律、法规、规章、政策依据；
（三）该重大事项的决策方案；
（四）该重大事项的有关统计数据、调查分析等资料。对需要提请市人民代表大会常务委员会审议，并作出决议、决定的重大事项，除需提供前款所列材料外，还应当提供有关重大事项的实施方案及其必要性、可行性说明。
分项义务 · 「就重大事项向市人民代表大会常务委员会报告或者征求意见的，应当提供下列材料：」
-/
def check_b0c5f2f61d67_10 := review .obligation 4
theorem rule_b0c5f2f61d67_10 (xs : List Item) :
    check_b0c5f2f61d67_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b0c5f2f61d67_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b0c5f2f61d67_10 (List.replicate 4 .yes) = .clear := by decide
example : check_b0c5f2f61d67_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_b0c5f2f61d67_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_0935029951d5_2 : Domain := ⟨"辽宁省", "鞍山市", "的优化营商环境工作", false⟩
def check_0935029951d5_2 := route domain_0935029951d5_2
theorem rule_0935029951d5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0935029951d5_2 p c fact other = .included ↔ territory domain_0935029951d5_2 p c ∧
    fact domain_0935029951d5_2.subject = .yes ∧ (domain_0935029951d5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0935029951d5_2 p c fact other
example : check_0935029951d5_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_0935029951d5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0935029951d5_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第十六条　商业银行等金融机构开展贷款业务时不得实施下列行为：
（一）设置不合理的授信条件；
（二）针对民营企业、中小微企业设置歧视性门槛；
（三）强制约定将企业的部分贷款转为存款或理财产品等。
分项禁止 · 「商业银行等金融机构开展贷款业务时不得实施下列行为：」
-/
def check_0935029951d5_16 := review .prohibition 3
theorem rule_0935029951d5_16 (xs : List Item) :
    check_0935029951d5_16 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_0935029951d5_16 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_0935029951d5_16 (List.replicate 3 .no) = .clear := by decide
example : check_0935029951d5_16 (List.replicate 3 .unknown) = .pending := by decide
example : check_0935029951d5_16 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文
第四十五条　各级机关和有关部门、单位及其工作人员不得有下列行为：
（一）干预工程建设、采购或者对合作者的自由选择；
（二）滥用权力袒护有关市场主体进行不正当竞争；
（三）借用市场主体财物，占用依法应当划拨给市场主体的拨款以及依法应当退还市场主体的税金、收费、政府性基金和补助资金等；
（四）强制或者变相强制市场主体参加各类社会团体，缴纳会费、活动经费及其他费用；
（五）未遵守国家和省有关规定，强制对市场主体进行评比、达标、升级、评优以及鉴定、考试等活动；
（六）要求市场主体接受有偿宣传，征订报刊、图书、音像资料；
（七）强制市场主体购买指定商品，接受指定服务，向市场主体索要产品或者强行低价购买产品；
（八）要求市场主体接受法律、法规规定之外的培训；
（九）限制或者变相限制符合准入条件的市场主体参与招投标采购活动；
（十）要求市场主体无偿或者廉价提供劳务以及无偿占用市场主体财物；
（十一）将行政管理职能转化为有偿服务；
（十二）侵害市场主体知识产权，或者未经市场主体允许，公开涉及市场主体商业秘密的信息；
（十三）强制或者变相强制市场主体为其他经济组织的金融借款提供信用担保，或者以市场主体名义借款给其他经济组织使用；
（十四）强制或者变相强制市场主体在接受有关专项性、阶段性监督检查时暂停法律、法规许可的正常生产经营活动；
（十五）向市场主体摊派、索要赞助以及强制市场主体捐赠捐献、参加商业保险；
（十六）其他损害营商环境或者侵害市场主体合法权益的行为。
分项禁止 · 「各级机关和有关部门、单位及其工作人员不得有下列行为：」
-/
def check_0935029951d5_45 := review .prohibition 16
theorem rule_0935029951d5_45 (xs : List Item) :
    check_0935029951d5_45 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_0935029951d5_45 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_0935029951d5_45 (List.replicate 16 .no) = .clear := by decide
example : check_0935029951d5_45 (List.replicate 16 .unknown) = .pending := by decide
example : check_0935029951d5_45 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第二条　本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。
地域和事项 · 「本条例适用于本市行政区域内住房公积金的缴存、提取、使用、管理和监督。」
-/
def domain_ed219cc9e0fa_2 : Domain := ⟨"辽宁省", "鞍山市", "住房公积金的缴存、提取、使用、管理和监督", false⟩
def check_ed219cc9e0fa_2 := route domain_ed219cc9e0fa_2
theorem rule_ed219cc9e0fa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed219cc9e0fa_2 p c fact other = .included ↔ territory domain_ed219cc9e0fa_2 p c ∧
    fact domain_ed219cc9e0fa_2.subject = .yes ∧ (domain_ed219cc9e0fa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed219cc9e0fa_2 p c fact other
example : check_ed219cc9e0fa_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_ed219cc9e0fa_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed219cc9e0fa_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文
第七条　市管理中心具体负责全市住房公积金的管理运作，履行下列职责：
（一）编制、执行住房公积金的归集、使用计划，负责住房公积金的核算；
（二）依据有关法律、法规和政策，结合本市实际，拟订住房公积金具体管理办法，经市管委会审议通过后实施；
（三）负责办理住房公积金的缴存登记、变更登记和注销登记；
（四）负责记载职工住房公积金的缴存、提取、使用等情况；
（五）审批职工个人住房公积金的提取和住房贷款申请；
（六）监督检查单位住房公积金的建立和缴存情况；
（七）负责住房公积金的保值和归还；
（八）受理与审核单位提高、降低住房公积金缴存比例和缓缴申请；
（九）承办市管委会及上级监督管理机构决定的其他事项。
市管理中心下设分支机构，实行统一管理、统一核算。
分项义务 · 「市管理中心具体负责全市住房公积金的管理运作，履行下列职责：」
-/
def check_ed219cc9e0fa_7 := review .obligation 9
theorem rule_ed219cc9e0fa_7 (xs : List Item) :
    check_ed219cc9e0fa_7 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_ed219cc9e0fa_7 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_ed219cc9e0fa_7 (List.replicate 9 .yes) = .clear := by decide
example : check_ed219cc9e0fa_7 (List.replicate 9 .unknown) = .pending := by decide
example : check_ed219cc9e0fa_7 (List.replicate 8 .no) = .wrongCount := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文
第四条　劳动争议调解，应当遵循下列原则：
（一）在当事人自愿、平等的基础上进行调解；
（二）不违背法律、法规和国家政策；
（三）尊重当事人的权利，不得因调解而阻止当事人依法通过仲裁、行政、司法等途径维护自己的权利。
分项义务 · 「劳动争议调解，应当遵循下列原则：」
-/
def check_64ea01b7d744_4 := review .obligation 3
theorem rule_64ea01b7d744_4 (xs : List Item) :
    check_64ea01b7d744_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_64ea01b7d744_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_64ea01b7d744_4 (List.replicate 3 .yes) = .clear := by decide
example : check_64ea01b7d744_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_64ea01b7d744_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文
第十条　劳动争议调解组织履行下列职责：
（一）建立和完善劳动争议调解工作制度；
（二）受理劳动争议当事人的调解申请，及时组织调解工作；
（三）督促双方当事人履行调解协议；
（四）配合相关部门对法律、法规、规章和政策的宣传，做好劳动争议的预防工作。
分项义务 · 「劳动争议调解组织履行下列职责：」
-/
def check_64ea01b7d744_10 := review .obligation 4
theorem rule_64ea01b7d744_10 (xs : List Item) :
    check_64ea01b7d744_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_64ea01b7d744_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_64ea01b7d744_10 (List.replicate 4 .yes) = .clear := by decide
example : check_64ea01b7d744_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_64ea01b7d744_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文
第十九条　调解员有下列情形之一的，应当回避，当事人有权提出回避申请：
（一）是劳动争议当事人或者当事人、代理人的近亲属的；
（二）与劳动争议有利害关系的；
（三）与劳动争议当事人、代理人有其他关系，可能影响公正调解的。
调解组织负责人对回避申请应当及时作出决定，以书面方式通知当事人，调解组织负责人的回避由调解组织集体研究决定。
列举情形之一 · 「调解员有下列情形之一的，应当回避，当事人有权提出回避申请：」
-/
def check_64ea01b7d744_19 := review .alternative 3
theorem rule_64ea01b7d744_19 (xs : List Item) :
    check_64ea01b7d744_19 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_64ea01b7d744_19 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_64ea01b7d744_19 (List.replicate 3 .no) = .clear := by decide
example : check_64ea01b7d744_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_64ea01b7d744_19 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第二条　在本市行政区域内从事城市供热（以下简称供热）规划、建设、经营、管理和用热活动，适用本条例。
地域和事项 · 「在本市行政区域内从事城市供热（以下简称供热）规划、建设、经营、管理和用热活动，适用本条例。」
-/
def domain_320040013689_2 : Domain := ⟨"辽宁省", "鞍山市", "从事城市供热（以下简称供热）规划、建设、经营、管理和用热活动", false⟩
def check_320040013689_2 := route domain_320040013689_2
theorem rule_320040013689_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_320040013689_2 p c fact other = .included ↔ territory domain_320040013689_2 p c ∧
    fact domain_320040013689_2.subject = .yes ∧ (domain_320040013689_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_320040013689_2 p c fact other
example : check_320040013689_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_320040013689_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_320040013689_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第二十三条　用户不得有下列行为：
（一）擅自改动室内供热设施，影响供热质量；
（二）擅自安装放水阀、循环泵；
（三）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（四）排放和取用供热设施内的热水或者蒸汽；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行改造、维护、管理。
用户出现上述行为造成室内温度不达标的或者造成其他用户温度不达标的，由其自行承担责任。
分项禁止 · 「用户不得有下列行为：」
-/
def check_320040013689_23 := review .prohibition 6
theorem rule_320040013689_23 (xs : List Item) :
    check_320040013689_23 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_320040013689_23 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_320040013689_23 (List.replicate 6 .no) = .clear := by decide
example : check_320040013689_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_320040013689_23 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文
第三十四条　供热单位有下列情形之一，经市或者县（市）区人民政府批准，供热行政主管部门应当立即实施应急接管：
（一）供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
（二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
（三）擅自停业或者歇业的；
（四）无故中断供热持续四十八小时或者缩短供热运行期的；
（五）用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
（六）供热单位弃管或者申请被接管的；
（七）其他严重影响供热公共利益和安全的。
实施应急接管的，供热行政主管部门应当听取被接管单位的陈述与申辩，确定接管单位，制定接管方案，组织接管单位对被接管单位的供热设施和供热区域实施应急接管，并在应急接管的供热区域内公告。接管期间，因保障正常供热所产生的费用，由被接管方承担。被接管单位应当配合供热行政主管部门和接管单位实施应急接管工作。所在地街道办事处、物业服务企业等单位应当予以配合。
列举情形之一 · 「供热单位有下列情形之一，经市或者县（市）区人民政府批准，供热行政主管部门应当立即实施应急接管：」
-/
def check_320040013689_34 := review .alternative 7
theorem rule_320040013689_34 (xs : List Item) :
    check_320040013689_34 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_320040013689_34 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_320040013689_34 (List.replicate 7 .no) = .clear := by decide
example : check_320040013689_34 (List.replicate 7 .unknown) = .pending := by decide
example : check_320040013689_34 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文
第十三条　有下列情形之一的，不得挖掘城市道路：
（一）新建、改建、扩建的城市道路交付使用后未满五年的；
（二）大修的城市道路竣工后未满三年的；
（三）当年十一月一日至次年三月三十一日城市道路冬季禁挖期内；
（四）法律、法规规定的其他情形。
属于前款所列情形，挖掘单位因特殊情况确需挖掘的，应当按照道路管理权限经市或者区人民政府批准。
列举情形之一 · 「有下列情形之一的，不得挖掘城市道路：」
-/
def check_b94fc1686d07_13 := review .alternative 4
theorem rule_b94fc1686d07_13 (xs : List Item) :
    check_b94fc1686d07_13 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_b94fc1686d07_13 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_b94fc1686d07_13 (List.replicate 4 .no) = .clear := by decide
example : check_b94fc1686d07_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_b94fc1686d07_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第三十二条　燃气汽车加气站经营者应当遵守下列规定：
（一）燃气汽车加气站应按照危险等级划分区域，并在区域显著位置悬挂危险等级标志；
（二）在加气场所的明显位置张贴安全须知；
（三）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；
（四）未经许可不得充装车用气瓶以外的其他装置；
（五）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷击天气等危险情况下加气或者卸气。
分项义务 · 「燃气汽车加气站经营者应当遵守下列规定：」
-/
def check_8474f0cee302_32 := review .obligation 5
theorem rule_8474f0cee302_32 (xs : List Item) :
    check_8474f0cee302_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8474f0cee302_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8474f0cee302_32 (List.replicate 5 .yes) = .clear := by decide
example : check_8474f0cee302_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_8474f0cee302_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文
第四十二条　瓶装燃气使用者必须遵守下列规定：
（一）不准擅自拆修瓶阀，改换检验标记或瓶体漆色；
（二）不准用明火加热钢瓶或用明火检漏；
（三）不准摔砸钢瓶、倒置或横卧使用钢瓶；
（四）不准自行排放残液。
分项义务 · 「瓶装燃气使用者必须遵守下列规定：」
-/
def check_8474f0cee302_42 := review .obligation 4
theorem rule_8474f0cee302_42 (xs : List Item) :
    check_8474f0cee302_42 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8474f0cee302_42 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8474f0cee302_42 (List.replicate 4 .yes) = .clear := by decide
example : check_8474f0cee302_42 (List.replicate 4 .unknown) = .pending := by decide
example : check_8474f0cee302_42 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_61235a447140_2 : Domain := ⟨"辽宁省", "鞍山市", "大气污染防治及其监督管理活动", false⟩
def check_61235a447140_2 := route domain_61235a447140_2
theorem rule_61235a447140_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61235a447140_2 p c fact other = .included ↔ territory domain_61235a447140_2 p c ∧
    fact domain_61235a447140_2.subject = .yes ∧ (domain_61235a447140_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61235a447140_2 p c fact other
example : check_61235a447140_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_61235a447140_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61235a447140_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_d40a66d9fc36_2 : Domain := ⟨"辽宁省", "鞍山市", "扬尘污染防治及其监督管理活动", false⟩
def check_d40a66d9fc36_2 := route domain_d40a66d9fc36_2
theorem rule_d40a66d9fc36_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d40a66d9fc36_2 p c fact other = .included ↔ territory domain_d40a66d9fc36_2 p c ∧
    fact domain_d40a66d9fc36_2.subject = .yes ∧ (domain_d40a66d9fc36_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d40a66d9fc36_2 p c fact other
example : check_d40a66d9fc36_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_d40a66d9fc36_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d40a66d9fc36_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第十六条　建设单位承担建设过程中的扬尘污染防治责任，并应当遵守下列规定：
（一）建设单位与施工单位签订施工合同，应当明确施工单位扬尘污染防治责任，将扬尘污染防治费用列入工程造价，及时足额拨付施工单位，专款专用；
（二）依法提交的生态环境影响评价文件中，应当包括施工扬尘对环境污染的评价内容和防治措施；
（三）在招标文件中应当要求投标人制定施工现场扬尘污染防治措施，施工现场扬尘污染防治措施应当在建设工程合同中明确约定；
（四）监督施工单位落实扬尘污染防治措施，监督监理单位落实扬尘污染防治监理责任；
（五）暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖；超过三个月的，应当进行绿化、铺装或者遮盖。
分项义务 · 「建设单位承担建设过程中的扬尘污染防治责任，并应当遵守下列规定：」
-/
def check_d40a66d9fc36_16 := review .obligation 5
theorem rule_d40a66d9fc36_16 (xs : List Item) :
    check_d40a66d9fc36_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d40a66d9fc36_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d40a66d9fc36_16 (List.replicate 5 .yes) = .clear := by decide
example : check_d40a66d9fc36_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_d40a66d9fc36_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文
第十七条　施工单位应当遵守下列规定：
（一）施工单位应当制定具体的施工扬尘污染防治实施方案；
（二）从事房屋建筑、市政基础设施建设、建（构）筑物拆除、河道整治等活动产生扬尘污染的，施工单位应当按照规定将作业时间、作业地点、排放扬尘污染物的种类及其防治措施等，报负有扬尘污染防治监督管理职责的部门备案，保证扬尘排放达到国家和省规定的标准；
（三）施工单位应当将列入建设工程造价的扬尘污染防治费用，用于扬尘污染防护用具及设施的采购和更新、扬尘污染防治措施的落实、施工扬尘条件的改善等，不得挪作他用。
分项义务 · 「施工单位应当遵守下列规定：」
-/
def check_d40a66d9fc36_17 := review .obligation 3
theorem rule_d40a66d9fc36_17 (xs : List Item) :
    check_d40a66d9fc36_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d40a66d9fc36_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d40a66d9fc36_17 (List.replicate 3 .yes) = .clear := by decide
example : check_d40a66d9fc36_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_d40a66d9fc36_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第二条　本条例适用于本市行政区域内的文明行为促进活动及其相关工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进活动及其相关工作。」
-/
def domain_b1296230f444_2 : Domain := ⟨"辽宁省", "鞍山市", "的文明行为促进活动及其相关工作", false⟩
def check_b1296230f444_2 := route domain_b1296230f444_2
theorem rule_b1296230f444_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1296230f444_2 p c fact other = .included ↔ territory domain_b1296230f444_2 p c ∧
    fact domain_b1296230f444_2.subject = .yes ∧ (domain_b1296230f444_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1296230f444_2 p c fact other
example : check_b1296230f444_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_b1296230f444_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1296230f444_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十条　在践行家庭美德方面，公民应当遵守下列文明行为规范：
（一）传承和弘扬良好家风，塑造家庭成员诚信品质，营造和谐家庭氛围；
（二）尊敬长辈，赡养老人；
（三）夫妻和睦，平等相待；
（四）关爱未成年人健康成长，培养文明行为习惯；
（五）家庭成员之间相互关爱，不虐待、遗弃；
（六）其他践行家庭美德的规定。
分项义务 · 「在践行家庭美德方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_10 := review .obligation 6
theorem rule_b1296230f444_10 (xs : List Item) :
    check_b1296230f444_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b1296230f444_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b1296230f444_10 (List.replicate 6 .yes) = .clear := by decide
example : check_b1296230f444_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_b1296230f444_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十一条　在维护公共秩序方面，公民应当遵守下列文明行为规范：
（一）着装整洁得体，言行举止得当；
（二）等候服务时，依次排队，有序礼让；
（三）乘坐电梯先下后上，上下楼梯右侧通行；
（四）不在禁烟场所吸烟；
（五）不违规燃放烟花爆竹；
（六）不劝酒、不拼酒、不酒后滋事；
（七）不损坏公共设施；
（八）不攀折花草树木，不践踏草坪；
（九）在公共场所内保持安静，轻声接打电话；
（十）观影观赛或参加其他公共活动时，不随意走动，不大声喧哗，不喝倒彩；
（十一）庆典、营销、娱乐、健身，不干扰他人正常工作、生活；
（十二）遇突发事件，服从现场指挥，配合应急处置，不盲目聚集、围观；
（十三）其他维护公共秩序的规定。
分项义务 · 「在维护公共秩序方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_11 := review .obligation 13
theorem rule_b1296230f444_11 (xs : List Item) :
    check_b1296230f444_11 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_b1296230f444_11 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_b1296230f444_11 (List.replicate 13 .yes) = .clear := by decide
example : check_b1296230f444_11 (List.replicate 13 .unknown) = .pending := by decide
example : check_b1296230f444_11 (List.replicate 12 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十二条　在维护公共卫生方面，公民应当遵守下列文明行为规范：
（一）不随地吐痰、便溺；
（二）不乱扔瓜果皮、包装物、纸屑、烟头、口香糖等废弃物；
（三）不乱倒垃圾、污水、粪便，不乱弃动物尸体；
（四）不随意张贴、喷涂、散发广告传单；
（五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（六）患有传染病时，如实提供有关情况，配合相关检验、隔离治疗等措施；
（七）不非法买卖、食用野生动物及其制品；
（八）其他维护公共卫生的规定。
分项义务 · 「在维护公共卫生方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_12 := review .obligation 8
theorem rule_b1296230f444_12 (xs : List Item) :
    check_b1296230f444_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b1296230f444_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b1296230f444_12 (List.replicate 8 .yes) = .clear := by decide
example : check_b1296230f444_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_b1296230f444_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十三条　在维护交通安全秩序方面，公民应当遵守下列文明行为规范：
（一）驾驶机动车时，不违规变道、鸣笛、停靠、使用灯光，不拨打接听手持电话、车窗抛物、观看视频等妨碍安全驾驶的行为，按照道路标志、标线、交通信号灯指示通行，主动避让消防、救护等救援车辆；
（二）行经人行横道时，应当减速行驶，遇到行人正在通过人行横道，应当停车礼让；
（三）在出入口和拥堵缓行路段互相礼让、有序通行，低速通过积水路段；
（四）驾驶非机动车时，不违规进入机动车道、人行道，不逆行，不乱穿马路，不违规载人、载物；
（五）行人遵守交通信号标志和交通规则，不违规乱穿马路、跨越道路隔离设施；
（六）乘坐公共交通工具时，应当自觉排队，主动为老、幼、病、残、孕等有需要的乘客让座，不携带宠物，不食用、携带散发异味的物品，不得影响驾驶人安全驾驶；
（七）停放车辆时，不得占用人行道、盲道、无障碍停车位和消防、医疗急救等公共通道，临时停车时，不得妨碍其他车辆和行人正常通行；
（八）公交车和出租车驾驶人应当保持车辆整洁，有序停靠，不得甩客、欺客和拒载；
（九）不得在车行道上乞讨、散发广告、兜售物品或作出其他妨碍交通安全的行为；
（十）其他维护道路交通秩序的规定。
分项义务 · 「在维护交通安全秩序方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_13 := review .obligation 10
theorem rule_b1296230f444_13 (xs : List Item) :
    check_b1296230f444_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_b1296230f444_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_b1296230f444_13 (List.replicate 10 .yes) = .clear := by decide
example : check_b1296230f444_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_b1296230f444_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十四条　在维护社区管理秩序方面，公民应当遵守下列文明行为规范：
（一）不占用或者损坏共用部位、共用设施设备；
（二）不在公共区域堆放杂物、私搭乱建，不占用、堵塞、封闭消防通道和疏散通道；
（三）不在阳台外、窗外、屋顶等空间悬挂或者堆放可能危害公共安全的物品；
（四）不向室外或楼下抛撒物品；
（五）分类投放生活垃圾；
（六）控制装修、装饰及娱乐、锻炼等活动噪声，不干扰他人；
（七）不违反规定饲养家禽、家畜和宠物；携犬出户时，携带养犬登记证，用牵引带牵领，及时清理粪便；
（八）不私搭灵棚，不吹丧送葬，不焚烧、不抛撒冥纸、冥钞；
（九）其他维护社区管理秩序的规定。
分项义务 · 「在维护社区管理秩序方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_14 := review .obligation 9
theorem rule_b1296230f444_14 (xs : List Item) :
    check_b1296230f444_14 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_b1296230f444_14 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_b1296230f444_14 (List.replicate 9 .yes) = .clear := by decide
example : check_b1296230f444_14 (List.replicate 9 .unknown) = .pending := by decide
example : check_b1296230f444_14 (List.replicate 8 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十五条　在维护旅游管理方面，公民应当遵守下列文明行为规范：
（一）尊重当地历史文化风貌、风俗习惯、文化传统和宗教信仰；
（二）保护英雄烈士纪念设施，不得损害纪念英雄烈士的环境和氛围；
（三）爱护文物古迹，不在文物古迹上刻划、涂画、张贴，不攀爬、触摸文物，遵守景区关于拍照摄像的规定；
（四）配合景区景点管理，爱护景区景点公共设施；
（五）其他维护旅游管理秩序的规定。
分项义务 · 「在维护旅游管理方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_15 := review .obligation 5
theorem rule_b1296230f444_15 (xs : List Item) :
    check_b1296230f444_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b1296230f444_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b1296230f444_15 (List.replicate 5 .yes) = .clear := by decide
example : check_b1296230f444_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_b1296230f444_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十六条　在维护网络文明方面，公民应当遵守下列文明行为规范：
（一）树立国家观念，维护国家安全、荣誉和利益；
（二）文明互动，理性表达，不恶意攻击、骚扰他人；
（三）拒绝网络暴力，不侮辱、谩骂他人；
（四）相信历史、敬畏历史，不歪曲丑化亵渎英雄烈士和历史人物；
（五）抵制不良信息，不造谣、不信谣、不传谣；
（六）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_16 := review .obligation 6
theorem rule_b1296230f444_16 (xs : List Item) :
    check_b1296230f444_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b1296230f444_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b1296230f444_16 (List.replicate 6 .yes) = .clear := by decide
example : check_b1296230f444_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_b1296230f444_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文
第十七条　在维护医疗秩序方面，公民应当遵守下列文明行为规范：
(一)遵守各项诊疗服务制度；
(二)尊重和配合医护人员工作，不侮辱、谩骂、威胁医务人员；
(三)通过合法途径解决医疗纠纷；
(四)其他维护医疗秩序的文明行为规范。
分项义务 · 「在维护医疗秩序方面，公民应当遵守下列文明行为规范：」
-/
def check_b1296230f444_17 := review .obligation 4
theorem rule_b1296230f444_17 (xs : List Item) :
    check_b1296230f444_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_b1296230f444_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_b1296230f444_17 (List.replicate 4 .yes) = .clear := by decide
example : check_b1296230f444_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_b1296230f444_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文
第二条　本条例适用于本市行政区域内的气象灾害防御活动。
本条例所称气象灾害，是指台风、暴雨、暴雪、寒潮、大风（沙尘暴）、低温、高温、干旱、雷电、冰雹、霜冻、大雾和霾等所造成的灾害。
水旱灾害、地质灾害、森林草原火灾等因气象因素引发的衍生、次生灾害的防御工作，适用有关法律、法规的规定。
地域和事项 · 「本条例适用于本市行政区域内的气象灾害防御活动。」
-/
def domain_7edc535ebdf6_2 : Domain := ⟨"辽宁省", "鞍山市", "的气象灾害防御活动", false⟩
def check_7edc535ebdf6_2 := route domain_7edc535ebdf6_2
theorem rule_7edc535ebdf6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7edc535ebdf6_2 p c fact other = .included ↔ territory domain_7edc535ebdf6_2 p c ∧
    fact domain_7edc535ebdf6_2.subject = .yes ∧ (domain_7edc535ebdf6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7edc535ebdf6_2 p c fact other
example : check_7edc535ebdf6_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_7edc535ebdf6_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7edc535ebdf6_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文
第十二条　气象灾害防御重点单位应当履行下列职责：
（一）制定、完善本单位应对气象灾害的应急预案，定期组织应急演练；
（二）确定气象灾害应急管理负责人，组织实施本单位的气象灾害应急管理和气象灾害防御培训工作；
（三）确定气象灾害防御重点部位，设置安全警示标志；
（四）建立定期巡查制度，定期巡查气象灾害防御设施设备和重点部位，做好巡查记录，发现问题或者隐患，及时整改；
（五）配备必要的救援装备，并根据需要组建救援抢险队伍；
（六）根据气象灾害预警信号等级，开展气象灾害应急响应行动；
（七）法律、法规规定的其他气象灾害防御职责。
气象主管机构应当会同行业主管部门对气象灾害防御重点单位的防御准备工作进行指导和监督检查，对发现的问题和隐患，督促、责令其及时整改。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_7edc535ebdf6_12 := review .obligation 7
theorem rule_7edc535ebdf6_12 (xs : List Item) :
    check_7edc535ebdf6_12 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7edc535ebdf6_12 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7edc535ebdf6_12 (List.replicate 7 .yes) = .clear := by decide
example : check_7edc535ebdf6_12 (List.replicate 7 .unknown) = .pending := by decide
example : check_7edc535ebdf6_12 (List.replicate 6 .no) = .wrongCount := by decide

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文
第十五条　纳入水土保持方案的水土保持设施建设，应当遵守下列规定：
（一）与主体工程同时编制水土保持设施初步设计和施工图设计；
（二）纳入主体工程实施计划，与主体工程同时建设；
（三）生产建设项目竣工验收时，水土保持设施由水行政主管部门负责验收。分期建设的生产建设项目，其水土保持设施应当分期同步验收。未进行水土保持设施验收或者验收不合格的，生产建设项目不得投产使用。
分项义务 · 「纳入水土保持方案的水土保持设施建设，应当遵守下列规定：」
-/
def check_bb56fd22be1f_15 := review .obligation 3
theorem rule_bb56fd22be1f_15 (xs : List Item) :
    check_bb56fd22be1f_15 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_bb56fd22be1f_15 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_bb56fd22be1f_15 (List.replicate 3 .yes) = .clear := by decide
example : check_bb56fd22be1f_15 (List.replicate 3 .unknown) = .pending := by decide
example : check_bb56fd22be1f_15 (List.replicate 2 .no) = .wrongCount := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第十九条　业主委员会成员应当认真履行职责，承担业主委员会安排的工作任务，不得实施下列行为：
（一）阻挠业主大会行使职权，拒不执行业主大会决定；
（二）虚构、转移、隐匿、篡改、毁弃或者拒绝、拖延提供物业管理有关文件、资料；
（三）未经业主大会决定与物业服务企业签订、变更物业服务合同；
（四）索取、收受建设单位、物业服务企业等与其履行职务有利害关系的单位或者个人提供的利益或者报酬；
（五）挪用或者侵占专项维修资金、公共收益等业主共有财产；
（六）法律、法规以及管理规约、业主大会议事规则规定的损害业主共同利益或者可能影响其公正履行职责的行为。
分项禁止 · 「业主委员会成员应当认真履行职责，承担业主委员会安排的工作任务，不得实施下列行为：」
-/
def check_88c5a80c8c16_19 := review .prohibition 6
theorem rule_88c5a80c8c16_19 (xs : List Item) :
    check_88c5a80c8c16_19 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_88c5a80c8c16_19 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_88c5a80c8c16_19 (List.replicate 6 .no) = .clear := by decide
example : check_88c5a80c8c16_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_88c5a80c8c16_19 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第二十二条　有下列情形之一的，业主委员会应当委托专业机构对共有收入的收支情况和业主大会、业主委员会运行经费的使用情况等进行审计：
（一）业主委员会任期届满的；
（二）业主委员会主任或者负责财务管理的业主委员会成员在任期内职务终止的；
（三）管理规约、业主大会议事规则约定的其他情形。
业主委员会任期届满或者在任期内终止的，应当由新一届业主委员会委托审计；新一届业主委员会尚未产生的，由物业管理委员会委托审计；业主委员会、物业管理委员会拒绝委托审计的，居（村）民委员会可以代为委托。
审计结果应当向全体业主公布。
列举情形之一 · 「有下列情形之一的，业主委员会应当委托专业机构对共有收入的收支情况和业主大会、业主委员会运行经费的使用情况等进行审计：」
-/
def check_88c5a80c8c16_22 := review .alternative 3
theorem rule_88c5a80c8c16_22 (xs : List Item) :
    check_88c5a80c8c16_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_88c5a80c8c16_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_88c5a80c8c16_22 (List.replicate 3 .no) = .clear := by decide
example : check_88c5a80c8c16_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_88c5a80c8c16_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第三十三条　物业服务企业不得有下列行为：
（一）擅自改变物业服务用房和物业共用部位、共用设施设备的用途；
（二）擅自占用、挖掘物业管理区域内道路或者场地，损害业主共同利益；
（三）擅自利用物业共用部位、共用设施设备进行经营；
（四）物业服务合同终止时，拒不退出物业管理区域或者不按照规定移交物业服务用房和有关财物、资料；
（五）擅自退出物业管理区域等违反物业服务合同的行为；
（六）采取停用或者以限时、限量等方式变相停用门禁卡、电梯卡或者停止供电、供水、供热、供燃气等方式催交物业费；
（七）出售、泄露或者非法提供、使用业主信息；
（八）强制业主通过指纹、人脸识别等生物信息方式使用共用设施设备；
（九）骗取、挪用或者侵占专项维修资金、公共收益等业主共有财产；
（十）擅自扩大收费范围、提高收费标准以及重复收费的；
（十一）其他违反法律、法规规定和合同约定的行为。
处理业主的个人信息应当依法进行并确保信息安全。
分项禁止 · 「物业服务企业不得有下列行为：」
-/
def check_88c5a80c8c16_33 := review .prohibition 11
theorem rule_88c5a80c8c16_33 (xs : List Item) :
    check_88c5a80c8c16_33 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_88c5a80c8c16_33 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_88c5a80c8c16_33 (List.replicate 11 .no) = .clear := by decide
example : check_88c5a80c8c16_33 (List.replicate 11 .unknown) = .pending := by decide
example : check_88c5a80c8c16_33 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文
第三十八条　物业管理区域内禁止下列行为：
（一）装修过程中擅自变动房屋建筑主体和承重结构；
（二）侵占、损坏物业的共用部位、共用设施设备；
（三）违法搭建建筑物、构筑物，私挖地下空间；
（四）擅自改变建筑物及其附属设施用途；
（五）擅自改变房屋外观；
（六）违反规定在建筑物、构筑物上涂写、刻画或者悬挂、张贴宣传品；
（七）堆放易燃、易爆、剧毒或者含有放射性物质的物品，排放有毒、有害物质或者发出超过规定标准的噪音；
（八）侵占、损坏公共绿地、道路、景观及其附属设施；
（九）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（十）违反规定停放车辆；
（十一）违反规定摆摊设点、占道经营；
（十二）违反规定饲养动物；
（十三）违反规定种植果树、蔬菜；
（十四）占用、堵塞、封闭疏散通道、消防车通道和安全出口；损坏、挪用或者擅自拆除、停用消防设施器材；
（十五）在公共门厅、疏散通道、楼梯间、安全出口等停放电动自行车、摩托车等或者违规充电行为；
（十六）法律、法规和管理规约禁止的其他行为。
违反上述规定的，物业服务企业、业主委员会应当制止。制止无效的，物业服务企业、业主委员会应当及时报告城市管理综合执法等主管部门。有关主管部门在接到报告后，应当依法予以处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_88c5a80c8c16_38 := review .prohibition 16
theorem rule_88c5a80c8c16_38 (xs : List Item) :
    check_88c5a80c8c16_38 xs = .prohibited ↔ xs.length = 16 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 16 xs
example : check_88c5a80c8c16_38 (.yes :: List.replicate 15 .unknown) = .prohibited := by decide
example : check_88c5a80c8c16_38 (List.replicate 16 .no) = .clear := by decide
example : check_88c5a80c8c16_38 (List.replicate 16 .unknown) = .pending := by decide
example : check_88c5a80c8c16_38 (List.replicate 15 .yes) = .wrongCount := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文
第二十六条　责任人应当履行下列职责：
（一）建立责任区生活垃圾分类日常管理制度，并公告不同种类生活垃圾的投放时间、投放地点、投放方式等；
（二）开展生活垃圾分类知识宣传，对责任区生活垃圾分类活动进行指导；
（三）监督责任区生活垃圾分类投放，发现生活垃圾投放不符合分类标准的，可以要求投放人按照标准进行分拣后再行投放；投放人不按标准分拣的，责任人可以拒绝其投放，并及时报告所在地县（市）区环境卫生主管部门；
（四）制止翻拣或者混合已分类投放的生活垃圾的行为；
（五）法律、法规规定的其他职责。
分项义务 · 「责任人应当履行下列职责：」
-/
def check_6b4fdfd03549_26 := review .obligation 5
theorem rule_6b4fdfd03549_26 (xs : List Item) :
    check_6b4fdfd03549_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6b4fdfd03549_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6b4fdfd03549_26 (List.replicate 5 .yes) = .clear := by decide
example : check_6b4fdfd03549_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b4fdfd03549_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文
第二十九条　从事生活垃圾分类收集、运输的单位，应当遵守下列规定：
（一）按照规定配备相应的收集、运输设备和作业人员，按时分类收集生活垃圾并分类运输至规定的转运站、贮存点或者处理场所；
（二）作业车辆应当具备分类收贮生活垃圾的功能，或者按照生活垃圾类别，配置相应的作业车辆，标示生活垃圾分类标识，保持功能完好、外观整洁；
（三）不得将已分类投放的生活垃圾混合收集，不得将已分类收集的生活垃圾混合运输；
（四）可回收物由生活垃圾分类运输单位或者再生资源回收利用单位运输；有害垃圾中属于危险废物的，应当遵守国家有关危险废物转移和危险货物运输管理的相关规定运输；厨余垃圾和其他垃圾按县（市）区环境卫生主管部门的规定运输；
（五）厨余垃圾和其他垃圾应当每天定时收集；有害垃圾和可回收物应当定期收集或者预约收集；
（六）不得在人行道、绿地、休闲区等公共区域堆放、分拣生活垃圾，不得在收集运输过程中对生活垃圾进行敞开式压缩、分拣、转运，不得在运输过程中丢弃、遗撒生活垃圾；
（七）对生活垃圾收集设施及时保洁、复位，清理作业场地，保持生活垃圾收集设施和周边环境的干净整洁；
（八）国家、省和本市的其他规定。
分项义务 · 「从事生活垃圾分类收集、运输的单位，应当遵守下列规定：」
-/
def check_6b4fdfd03549_29 := review .obligation 8
theorem rule_6b4fdfd03549_29 (xs : List Item) :
    check_6b4fdfd03549_29 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_6b4fdfd03549_29 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_6b4fdfd03549_29 (List.replicate 8 .yes) = .clear := by decide
example : check_6b4fdfd03549_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_6b4fdfd03549_29 (List.replicate 7 .no) = .wrongCount := by decide

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文
第三十一条　从事生活垃圾分类处理单位，应当遵守下列规定：
（一）按照规定配置处理设施以及相应的管理人员和操作人员；
（二）按照规定接收并分类处理生活垃圾，处理过程中产生的污水、废气、残渣等污染物，应当符合国家、省和本市有关污染物排放标准；
（三）定期进行水、气、噪声、土壤等环境影响监测，对废水、废气、废渣、噪声以及周边土壤污染等进行处理，并按照规定进行环境修复，防止污染周边环境；
（四）在处理设施运营场所安装污染物排放在线监测系统，实时监测污染物的排放情况，将污染排放数据实时公开，并保持在线监测系统与生态环境主管部门的生态环境监测系统互联互通；
（五）国家、省和本市的其他规定。
分项义务 · 「从事生活垃圾分类处理单位，应当遵守下列规定：」
-/
def check_6b4fdfd03549_31 := review .obligation 5
theorem rule_6b4fdfd03549_31 (xs : List Item) :
    check_6b4fdfd03549_31 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6b4fdfd03549_31 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6b4fdfd03549_31 (List.replicate 5 .yes) = .clear := by decide
example : check_6b4fdfd03549_31 (List.replicate 5 .unknown) = .pending := by decide
example : check_6b4fdfd03549_31 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文
第三条　本条例适用于本市行政区域内各类矿山，包括新建、生产、历史遗留和政策性关闭的停产、闭坑及废弃矿山的绿色植被恢复等地质环境治理恢复。
地域和事项 · 「本条例适用于本市行政区域内各类矿山，包括新建、生产、历史遗留和政策性关闭的停产、闭坑及废弃矿山的绿色植被恢复等地质环境治理恢复。」
-/
def domain_cab53316512f_3 : Domain := ⟨"辽宁省", "鞍山市", "各类矿山，包括新建、生产、历史遗留和政策性关闭的停产、闭坑及废弃矿山的绿色植被恢复等地质环境治理恢复", false⟩
def check_cab53316512f_3 := route domain_cab53316512f_3
theorem rule_cab53316512f_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cab53316512f_3 p c fact other = .included ↔ territory domain_cab53316512f_3 p c ∧
    fact domain_cab53316512f_3.subject = .yes ∧ (domain_cab53316512f_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_cab53316512f_3 p c fact other
example : check_cab53316512f_3 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_cab53316512f_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cab53316512f_3 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文
第二条　本规定适用于本市行政区域内矿山（包括在产、关停矿山，排岩场，尾矿库）扬尘污染防治及其监督管理活动。
本规定所称矿山扬尘污染，是指在矿山从事矿石、岩石开采和物料加工、储运等活动中以及矿山裸露区域产生的粉尘颗粒物对环境造成的污染。
地域和事项 · 「本规定适用于本市行政区域内矿山（包括在产、关停矿山，排岩场，尾矿库）扬尘污染防治及其监督管理活动。」
-/
def domain_4ef32c379922_2 : Domain := ⟨"辽宁省", "鞍山市", "矿山（包括在产、关停矿山，排岩场，尾矿库）扬尘污染防治及其监督管理活动", false⟩
def check_4ef32c379922_2 := route domain_4ef32c379922_2
theorem rule_4ef32c379922_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ef32c379922_2 p c fact other = .included ↔ territory domain_4ef32c379922_2 p c ∧
    fact domain_4ef32c379922_2.subject = .yes ∧ (domain_4ef32c379922_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ef32c379922_2 p c fact other
example : check_4ef32c379922_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_4ef32c379922_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ef32c379922_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
原文
第九条　市、县（市）区设立社会治安综合治理委员会，履行下列职责：
（一）贯彻执行社会治安综合治理方面的法律、法规、政策；
（二）研究部署本地区社会治安综合治理工作；
（三）组织、指导、协调、监督各部门、各单位社会治安综合治理工作；
（四）检查、考核本地区社会治安综合治理目标管理和领导责任制的执行情况，依照本条例决定或者建议奖惩；
（五）加强社会治安动态监测及稳定风险评估工作，适时向社会通报本地区社会治安状况，受理人民群众对社会治安工作的批评、建议和意见；
（六）办理社会治安综合治理其他事项。
市、县（市）区社会治安综合治理委员会下设办公室，负责日常工作。
分项义务 · 「市、县（市）区设立社会治安综合治理委员会，履行下列职责：」
-/
def check_83dc7b79cd7f_9 := review .obligation 6
theorem rule_83dc7b79cd7f_9 (xs : List Item) :
    check_83dc7b79cd7f_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_83dc7b79cd7f_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_83dc7b79cd7f_9 (List.replicate 6 .yes) = .clear := by decide
example : check_83dc7b79cd7f_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_83dc7b79cd7f_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《鞍山市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
原文
第十条　乡、镇、街道设立社会治安综合治理委员会，履行下列职责：
（一）贯彻执行社会治安综合治理方面的法律、法规、政策；
（二）落实本地区社会治安综合治理委员会制定的关于社会治安综合治理工作和平安创建活动等部署；
（三）排查化解辖区内矛盾纠纷；
（四）参与有关治安、安全排查整治等专项行动；
（五）协调落实流动人口服务和管理措施；
（六）组织开展刑满释放和解除劳动教养人员安置帮教和对社区矫正人员、吸毒人员等重点人员的帮教管控；
（七）加强对社区闲散青少年、服刑在教人员未成年子女、流浪儿童、农村留守儿童等青少年群体的教育、服务、救助和管理工作；
（八）协同做好法制宣传教育、国家安全教育、法律援助、安全生产监管、交通管理、消防管理等工作；
（九）全面掌握辖区社会治安和社会稳定形势，提出工作建议。
乡、镇、街道社会治安综合治理委员会下设办公室，负责日常工作。
分项义务 · 「乡、镇、街道设立社会治安综合治理委员会，履行下列职责：」
-/
def check_83dc7b79cd7f_10 := review .obligation 9
theorem rule_83dc7b79cd7f_10 (xs : List Item) :
    check_83dc7b79cd7f_10 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_83dc7b79cd7f_10 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_83dc7b79cd7f_10 (List.replicate 9 .yes) = .clear := by decide
example : check_83dc7b79cd7f_10 (List.replicate 9 .unknown) = .pending := by decide
example : check_83dc7b79cd7f_10 (List.replicate 8 .no) = .wrongCount := by decide

/- 《鞍山市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6
原文
第十一条　村民委员会、社区居民委员会在社会治安综合治理中应当履行下列职责：
（一）对村民、居民进行法制宣传教育以及防盗、防火等安全教育；
（二）动员和组织村民、居民和辖区单位、其他组织参与平安建设，开展群防群治活动，落实治安防范措施；
（三）组织开展矛盾纠纷排查活动，调处民间纠纷，收集、反馈涉及社会稳定的信息动态；
（四）协助有关部门做好社区矫正工作，以及对有轻微违法犯罪人员、刑满释放和解除劳动教养人员的帮教工作；
（五）办理社会治安综合治理的其他事项。
分项义务 · 「村民委员会、社区居民委员会在社会治安综合治理中应当履行下列职责：」
-/
def check_83dc7b79cd7f_11 := review .obligation 5
theorem rule_83dc7b79cd7f_11 (xs : List Item) :
    check_83dc7b79cd7f_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_83dc7b79cd7f_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_83dc7b79cd7f_11 (List.replicate 5 .yes) = .clear := by decide
example : check_83dc7b79cd7f_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_83dc7b79cd7f_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文
第二条　本市行政区域内从事科学研究、技术开发、科学技术成果的推广应用以及相关的服务和行政管理活动，适用本条例。
地域和事项 · 「本市行政区域内从事科学研究、技术开发、科学技术成果的推广应用以及相关的服务和行政管理活动，适用本条例。」
-/
def domain_fa3276c16b72_2 : Domain := ⟨"辽宁省", "鞍山市", "从事科学研究、技术开发、科学技术成果的推广应用以及相关的服务和行政管理活动", false⟩
def check_fa3276c16b72_2 := route domain_fa3276c16b72_2
theorem rule_fa3276c16b72_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa3276c16b72_2 p c fact other = .included ↔ territory domain_fa3276c16b72_2 p c ∧
    fact domain_fa3276c16b72_2.subject = .yes ∧ (domain_fa3276c16b72_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa3276c16b72_2 p c fact other
example : check_fa3276c16b72_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_fa3276c16b72_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa3276c16b72_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文
第四十五条　科学技术行政部门负责制定科技专项资金的使用方向，确定科技计划项目，实施项目管理。项目管理经费从科技专项资金中按一定比例提取。
科学技术行政部门应当履行下列职责：
（一）制定项目资金的申请、管理、监督办法，并通过政府网站予以公布；
（二）通过政府网站公布项目申请资格条件、重点支持的方向和领域等信息；
（三）组织专家评审，实行终审委员会制度；
（四）通过政府网站公布项目立项结果和项目承担者；
（五）实施项目执行中的全过程管理和项目执行后的验收。
法律、法规规定科学技术研究项目应当保密的，按照其规定执行。
分项义务 · 「科学技术行政部门应当履行下列职责：」
-/
def check_fa3276c16b72_45 := review .obligation 5
theorem rule_fa3276c16b72_45 (xs : List Item) :
    check_fa3276c16b72_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fa3276c16b72_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fa3276c16b72_45 (List.replicate 5 .yes) = .clear := by decide
example : check_fa3276c16b72_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_fa3276c16b72_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文
第二条　本条例适用于本市行政区域内的节约用水及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的节约用水及其相关活动。」
-/
def domain_28f13bc2917b_2 : Domain := ⟨"辽宁省", "鞍山市", "的节约用水及其相关活动", false⟩
def check_28f13bc2917b_2 := route domain_28f13bc2917b_2
theorem rule_28f13bc2917b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28f13bc2917b_2 p c fact other = .included ↔ territory domain_28f13bc2917b_2 p c ∧
    fact domain_28f13bc2917b_2.subject = .yes ∧ (domain_28f13bc2917b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28f13bc2917b_2 p c fact other
example : check_28f13bc2917b_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_28f13bc2917b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28f13bc2917b_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文
第二条　本条例适用于本市行政区域内的节能及其相关的管理活动。
地域和事项 · 「本条例适用于本市行政区域内的节能及其相关的管理活动。」
-/
def domain_8849bf7d82dd_2 : Domain := ⟨"辽宁省", "鞍山市", "的节能及其相关的管理活动", false⟩
def check_8849bf7d82dd_2 := route domain_8849bf7d82dd_2
theorem rule_8849bf7d82dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8849bf7d82dd_2 p c fact other = .included ↔ territory domain_8849bf7d82dd_2 p c ∧
    fact domain_8849bf7d82dd_2.subject = .yes ∧ (domain_8849bf7d82dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8849bf7d82dd_2 p c fact other
example : check_8849bf7d82dd_2 "辽宁省" "鞍山市" (fun _ => .yes) .no = .included := by decide
example : check_8849bf7d82dd_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8849bf7d82dd_2 "辽宁省" "鞍山市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
