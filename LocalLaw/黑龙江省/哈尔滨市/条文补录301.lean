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

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文
第二条　本市行政区域内东北抗联文化的保护和传承，适用本条例。
本条例所称东北抗联文化，是指抗日战争时期形成的，与中国共产党领导的东北抗日联军以及东北抗日义勇军、其他抗日武装有关的，具有历史价值、纪念意义、教育意义的物质文化和精神文化。
地域和事项 · 「本市行政区域内东北抗联文化的保护和传承，适用本条例。」
-/
def domain_99afa30fb275_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "东北抗联文化的保护和传承", false⟩
def check_99afa30fb275_2 := route domain_99afa30fb275_2
theorem rule_99afa30fb275_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_99afa30fb275_2 p c fact other = .included ↔ territory domain_99afa30fb275_2 p c ∧
    fact domain_99afa30fb275_2.subject = .yes ∧ (domain_99afa30fb275_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_99afa30fb275_2 p c fact other
example : check_99afa30fb275_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_99afa30fb275_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_99afa30fb275_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
原文
第十二条　中小学校生均用地面积应当符合下列标准：
（一）小学生均用地面积不低于十四点五平方米；
（二）中学生均用地面积不低于二十一点七平方米；
（三）九年一贯制学校生均用地面积不低于十七点二平方米。
现有中小学校生均用地面积未达到前款规定标准的，在区域开发建设和旧区改建时，应当通过就近增加学校网点、增加现有学校用地面积等方式逐步解决。
新建中小学校，有条件的可以适当提高生均用地面积标准。
国家、省调整中小学校生均用地面积标准高于本条例规定的，按照国家、省有关规定执行。
分项义务 · 「中小学校生均用地面积应当符合下列标准：」
-/
def check_88fd3e1c00e3_12 := review .obligation 3
theorem rule_88fd3e1c00e3_12 (xs : List Item) :
    check_88fd3e1c00e3_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_88fd3e1c00e3_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_88fd3e1c00e3_12 (List.replicate 3 .yes) = .clear := by decide
example : check_88fd3e1c00e3_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_88fd3e1c00e3_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
原文
第二条　本条例适用于本市行政区域内侵华日军第七三一部队旧址（以下简称旧址）的保护。
地域和事项 · 「本条例适用于本市行政区域内侵华日军第七三一部队旧址（以下简称旧址）的保护。」
-/
def domain_5b477d01b66e_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "侵华日军第七三一部队旧址（以下简称旧址）的保护", false⟩
def check_5b477d01b66e_2 := route domain_5b477d01b66e_2
theorem rule_5b477d01b66e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5b477d01b66e_2 p c fact other = .included ↔ territory domain_5b477d01b66e_2 p c ∧
    fact domain_5b477d01b66e_2.subject = .yes ∧ (domain_5b477d01b66e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5b477d01b66e_2 p c fact other
example : check_5b477d01b66e_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_5b477d01b66e_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5b477d01b66e_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文
第二条　本条例适用于本市行政区域内全民体育健身活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内全民体育健身活动及其管理。」
-/
def domain_9caed8fef630_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "全民体育健身活动及其管理", false⟩
def check_9caed8fef630_2 := route domain_9caed8fef630_2
theorem rule_9caed8fef630_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9caed8fef630_2 p c fact other = .included ↔ territory domain_9caed8fef630_2 p c ∧
    fact domain_9caed8fef630_2.subject = .yes ∧ (domain_9caed8fef630_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9caed8fef630_2 p c fact other
example : check_9caed8fef630_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_9caed8fef630_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9caed8fef630_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文
第二十三条　公共体育设施的管护责任单位应当加强日常管理和维护，确保公共体育设施的完好和正常使用，并履行下列职责：
（一）建立日常管理制度；
（二）对设施登记造册；
（三）配备专兼职管理人员，做好设施的维护和保养工作；
（四）对损坏的设施，应当及时修复，不能及时修复的，应当设置警示标志或者予以拆除，并按规定向体育行政部门报告；
（五）做好日常开放管理工作，配备相应数量的社会体育指导员，为群众提供体育健身指导服务。
分项义务 · 「公共体育设施的管护责任单位应当加强日常管理和维护，确保公共体育设施的完好和正常使用，并履行下列职责：」
-/
def check_9caed8fef630_23 := review .obligation 5
theorem rule_9caed8fef630_23 (xs : List Item) :
    check_9caed8fef630_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9caed8fef630_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9caed8fef630_23 (List.replicate 5 .yes) = .clear := by decide
example : check_9caed8fef630_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_9caed8fef630_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第七条　公安机关履行下列职责：
（一）办理养犬登记；
（二）建立养犬信息化管理系统，为公众提供养犬信息服务；
（三）巡查、处理违法养犬行为；
（四）处理犬只扰民、伤人引起的治安案件；
（五）公布举报、投诉电话，受理对违法养犬行为的举报、投诉，并告知处理结果；
（六）收留、处理养犬人送交的犬只和流浪犬只；
（七）捕杀狂犬；
（八）其他依法应当履行的职责。
分项义务 · 「公安机关履行下列职责：」
-/
def check_fe3a14d16910_7 := review .obligation 8
theorem rule_fe3a14d16910_7 (xs : List Item) :
    check_fe3a14d16910_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fe3a14d16910_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fe3a14d16910_7 (List.replicate 8 .yes) = .clear := by decide
example : check_fe3a14d16910_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_fe3a14d16910_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第八条　畜牧兽医行政管理部门履行下列职责：
（一）对犬只进行免疫，建立犬只免疫档案；
（二）建立犬只疫情监测网络，对狂犬病进行预防和控制；
（三）对犬只尸体的无害化处理实施监督；
（四）其他依法应当履行的职责。
分项义务 · 「畜牧兽医行政管理部门履行下列职责：」
-/
def check_fe3a14d16910_8 := review .obligation 4
theorem rule_fe3a14d16910_8 (xs : List Item) :
    check_fe3a14d16910_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fe3a14d16910_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fe3a14d16910_8 (List.replicate 4 .yes) = .clear := by decide
example : check_fe3a14d16910_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_fe3a14d16910_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文
第五十一条　公安机关和其他有关行政管理部门及其工作人员有下列行为之一的，由上级行政机关或者监察部门责令改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）违反本条例规定办理养犬登记或者拖延不办的；
（二）对违法行为的举报、投诉不依法处理或者相互推诿的；
（三）违法实施行政处罚、行政强制措施或者其他执法行为，造成公共利益或者养犬人、利害关系人利益损失的；
（四）违法要求行政相对人作为或者不作为、谋取私利的；
（五）泄露举报人个人信息的；
（六）违反规定泄露养犬登记信息致使养犬人合法权益受到损害的。
公安机关和其他有关行政管理部门及其工作人员侵犯养犬人及其他利害关系人的合法权益，造成损失的，应当依法承担赔偿责任。
列举情形之一 · 「公安机关和其他有关行政管理部门及其工作人员有下列行为之一的，由上级行政机关或者监察部门责令改正，并对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_fe3a14d16910_51 := review .alternative 6
theorem rule_fe3a14d16910_51 (xs : List Item) :
    check_fe3a14d16910_51 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_fe3a14d16910_51 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_fe3a14d16910_51 (List.replicate 6 .no) = .clear := by decide
example : check_fe3a14d16910_51 (List.replicate 6 .unknown) = .pending := by decide
example : check_fe3a14d16910_51 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文
第二条　本市行政区域内城市、镇建成区和市、区县（市）人民政府确定的其他实行城市市容和环境卫生管理的区域之外的农村环境卫生工作，适用本条例。
地域和事项 · 「本市行政区域内城市、镇建成区和市、区县（市）人民政府确定的其他实行城市市容和环境卫生管理的区域之外的农村环境卫生工作，适用本条例。」
-/
def domain_88a5f9195744_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "城市、镇建成区和市、区县（市）人民政府确定的其他实行城市市容和环境卫生管理的区域之外的农村环境卫生工作", false⟩
def check_88a5f9195744_2 := route domain_88a5f9195744_2
theorem rule_88a5f9195744_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_88a5f9195744_2 p c fact other = .included ↔ territory domain_88a5f9195744_2 p c ∧
    fact domain_88a5f9195744_2.subject = .yes ∧ (domain_88a5f9195744_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_88a5f9195744_2 p c fact other
example : check_88a5f9195744_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_88a5f9195744_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_88a5f9195744_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文
第二条　本市行政区域内冰雪运动及冰雪运动产业的发展促进，适用本条例。
地域和事项 · 「本市行政区域内冰雪运动及冰雪运动产业的发展促进，适用本条例。」
-/
def domain_f34730251f66_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "冰雪运动及冰雪运动产业的发展促进", false⟩
def check_f34730251f66_2 := route domain_f34730251f66_2
theorem rule_f34730251f66_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f34730251f66_2 p c fact other = .included ↔ territory domain_f34730251f66_2 p c ∧
    fact domain_f34730251f66_2.subject = .yes ∧ (domain_f34730251f66_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f34730251f66_2 p c fact other
example : check_f34730251f66_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_f34730251f66_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f34730251f66_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第十四条　投诉文书应当载明下列事项：
（一）投诉人的姓名、身份证号码、住所和联系方式；
（二）被投诉用人单位的名称、住所、法定代表人或者主要负责人姓名、职务和联系电话；
（三）明确具体的投诉请求事项；
（四）权益受侵害的事实和理由及相关的证据材料。
投诉人不签署真实姓名，按照举报处理。
分项义务 · 「投诉文书应当载明下列事项：」
-/
def check_0827004afcca_14 := review .obligation 4
theorem rule_0827004afcca_14 (xs : List Item) :
    check_0827004afcca_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0827004afcca_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0827004afcca_14 (List.replicate 4 .yes) = .clear := by decide
example : check_0827004afcca_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_0827004afcca_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文
第二十条　有下列情形之一的，应当终止行政调解程序：
（一）投诉人撤回调解申请或者一方拒绝继续调解的；
（二）劳动者与用人单位已经和解的；
（三）双方分歧较大，在五个工作日内未调解成功的。
因双方意见不一致而终止行政调解或达成一致意见后在调解协议书生效前一方反悔的，应当通过劳动争议处理程序解决。
列举情形之一 · 「有下列情形之一的，应当终止行政调解程序：」
-/
def check_0827004afcca_20 := review .alternative 3
theorem rule_0827004afcca_20 (xs : List Item) :
    check_0827004afcca_20 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_0827004afcca_20 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_0827004afcca_20 (List.replicate 3 .no) = .clear := by decide
example : check_0827004afcca_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_0827004afcca_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文
第四十七条　单位和个人不得实施下列行为：
（一）在历史建筑和不可移动文物中的建筑物、构筑物上刻划、涂污；
（二）在历史建筑和不可移动文物中的建筑物、构筑物的核心保护范围内生产、储存具有毒害、腐蚀、爆炸、易燃等性质的危险物品；
（三）在历史建筑和不可移动文物中的建筑物、构筑物上设置户外广告、灯箱、条幅、电子显示屏等严重影响外观的外部设施；
（四）在历史建筑及其附属建筑设施内安装影响其使用寿命的设备；
（五）违反法律、法规、保护规划等其他行为。
分项禁止 · 「单位和个人不得实施下列行为：」
-/
def check_826390397154_47 := review .prohibition 5
theorem rule_826390397154_47 (xs : List Item) :
    check_826390397154_47 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_826390397154_47 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_826390397154_47 (List.replicate 5 .no) = .clear := by decide
example : check_826390397154_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_826390397154_47 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文
第二十二条　居住小区和居民庭院容貌应当符合下列规定：
（一）外墙及公共区域墙面无乱张贴、乱刻画、乱涂写；
（二）道路路面完好，排水通畅；
（三）公共设施和公共娱乐、健身休闲设施规范设置，合理布局，整洁完好；
（四）垃圾收集容器、垃圾转运站、公共厕所等环卫设施规范设置，定期保洁和维护；
（五）绿化植物适时养护，生长良好，无枯枝死树、缺苗断空；
（六）裸土地面实施铺装或者绿化；
（七）不得在共有区域内违法搭建、摆摊设点、乱堆乱停、种植农作物，毁坏、侵占绿地。
分项义务 · 「居住小区和居民庭院容貌应当符合下列规定：」
-/
def check_3dc8d3147aba_22 := review .obligation 7
theorem rule_3dc8d3147aba_22 (xs : List Item) :
    check_3dc8d3147aba_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_3dc8d3147aba_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_3dc8d3147aba_22 (List.replicate 7 .yes) = .clear := by decide
example : check_3dc8d3147aba_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_3dc8d3147aba_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文
第四十六条　有下列情形之一，为了公共利益的需要，城乡规划主管部门可以依法变更或者撤回已作出的规划许可：
（一）因城市总体规划、控制性详细规划修改造成建设用地发展条件变化的；
（二）因公共安全、历史建筑、历史文化街区保护、生态环境保护造成建设用地发展条件变化的；
（三）因城市基础设施、公共服务设施建设需要，导致建设用地的位置、范围及相关建设条件发生变化的；
（四）现状条件与土地出让前现状调查情况不符，造成建设用地发展条件变化的；
（五）作出规划许可时所依据的法律、法规、规章修改或者废止的。
因依法变更或者撤回规划许可给被许可人造成损失的，应当依法补偿。
列举情形之一 · 「有下列情形之一，为了公共利益的需要，城乡规划主管部门可以依法变更或者撤回已作出的规划许可：」
-/
def check_74a9f6ad62ef_46 := review .alternative 5
theorem rule_74a9f6ad62ef_46 (xs : List Item) :
    check_74a9f6ad62ef_46 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_74a9f6ad62ef_46 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_74a9f6ad62ef_46 (List.replicate 5 .no) = .clear := by decide
example : check_74a9f6ad62ef_46 (List.replicate 5 .unknown) = .pending := by decide
example : check_74a9f6ad62ef_46 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第二条　本市行政区域内城市（含县实行城市供水的镇）建成区的城市供水用水及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内城市（含县实行城市供水的镇）建成区的城市供水用水及其相关管理活动，适用本条例。」
-/
def domain_5631913bfe46_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "城市（含县实行城市供水的镇）建成区的城市供水用水及其相关管理活动", false⟩
def check_5631913bfe46_2 := route domain_5631913bfe46_2
theorem rule_5631913bfe46_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5631913bfe46_2 p c fact other = .included ↔ territory domain_5631913bfe46_2 p c ∧
    fact domain_5631913bfe46_2.subject = .yes ∧ (domain_5631913bfe46_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5631913bfe46_2 p c fact other
example : check_5631913bfe46_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_5631913bfe46_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5631913bfe46_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文
第二十七条　未经供水单位同意，任何单位和个人不得有下列行为：
（一）占用、移动供水设施及其附属设施、电力等配套设施；
（二）启闭供水设施阀门；
（三）穿越供水设施敷设工程管线；
（四）改建、改装二次供水设施。
未经城市公共供水企业同意，任何单位或者个人不得将自建供水设施与城市公共供水管网系统连接。
分项禁止 · 「未经供水单位同意，任何单位和个人不得有下列行为：」
-/
def check_5631913bfe46_27 := review .prohibition 4
theorem rule_5631913bfe46_27 (xs : List Item) :
    check_5631913bfe46_27 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5631913bfe46_27 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5631913bfe46_27 (List.replicate 4 .no) = .clear := by decide
example : check_5631913bfe46_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_5631913bfe46_27 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第三十五条　乘客乘坐公交车辆、轮渡船应当遵守下列规定：
（一）在站点、码头依次候乘，老、幼、病、残、孕乘客可以优先乘车（船）；
（二）不得携带易燃、易爆、有毒等危险品以及有碍乘客安全和健康的物品；
（三）乘坐公共汽车、电车不得携带重量超过30公斤，体积超过0.2立方米或者长度超过2米的物品，乘坐轮渡船不得携带摩托车；
（四）不得吸烟、随地吐痰或者乱扔果皮、纸屑等；
（五）不得携带猫、狗等动物；
（六）精神病患者和学龄前儿童乘车应当有人监护。
分项义务 · 「乘客乘坐公交车辆、轮渡船应当遵守下列规定：」
-/
def check_b5fb1aad4ce3_35 := review .obligation 6
theorem rule_b5fb1aad4ce3_35 (xs : List Item) :
    check_b5fb1aad4ce3_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b5fb1aad4ce3_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b5fb1aad4ce3_35 (List.replicate 6 .yes) = .clear := by decide
example : check_b5fb1aad4ce3_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5fb1aad4ce3_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文
第五十二条　交通运输行政主管部门及其工作人员，应当遵守下列规定：
（一）在经营权授予、转让过程中，坚持公开、公平、公正的原则，严格审查，加强监督，按时核发相关证件；
（二）加强对非法营运活动的查处，不得参与非法营运活动，或者为非法营运活动提供保护；
（三）按照规定及时受理投诉；
（四）依法加强对公共汽车、电车和轮渡船客运行业的管理，维护运营秩序，不得干涉经营者正常的经营活动；
（五）不得利用职务之便索取、收受他人财物或者牟取其他利益；
（六）在管理过程中应当遵守的其他规定。
分项义务 · 「交通运输行政主管部门及其工作人员，应当遵守下列规定：」
-/
def check_b5fb1aad4ce3_52 := review .obligation 6
theorem rule_b5fb1aad4ce3_52 (xs : List Item) :
    check_b5fb1aad4ce3_52 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b5fb1aad4ce3_52 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b5fb1aad4ce3_52 (List.replicate 6 .yes) = .clear := by decide
example : check_b5fb1aad4ce3_52 (List.replicate 6 .unknown) = .pending := by decide
example : check_b5fb1aad4ce3_52 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文
第二条　本市行政区域内城市(含建制镇)规划区的排水与污水处理的规划、管理，排水与污水处理设施的建设、运行和维护，以及内涝防治，适用本条例。
地域和事项 · 「本市行政区域内城市(含建制镇)规划区的排水与污水处理的规划、管理，排水与污水处理设施的建设、运行和维护，以及内涝防治，适用本条例。」
-/
def domain_36aa82c3d685_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "城市(含建制镇)规划区的排水与污水处理的规划、管理，排水与污水处理设施的建设、运行和维护，以及内涝防治", false⟩
def check_36aa82c3d685_2 := route domain_36aa82c3d685_2
theorem rule_36aa82c3d685_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36aa82c3d685_2 p c fact other = .included ↔ territory domain_36aa82c3d685_2 p c ∧
    fact domain_36aa82c3d685_2.subject = .yes ∧ (domain_36aa82c3d685_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36aa82c3d685_2 p c fact other
example : check_36aa82c3d685_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_36aa82c3d685_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36aa82c3d685_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第三十条　建设单位与城市绿化主管部门进行城市绿化工程建管交接时，应当符合下列条件：
（一）按照设计文件完成全部项目建设；
（二）植物长势良好，成活率百分之百；
（三）附属设施及建筑小品完好率达到百分之百；
（四）竣工验收合格，竣工资料齐全，竣工决算已由有关部门审定。
其他城市绿化工程的建管交接条件参照前款规定执行。
分项义务 · 「建设单位与城市绿化主管部门进行城市绿化工程建管交接时，应当符合下列条件：」
-/
def check_89070957948b_30 := review .obligation 4
theorem rule_89070957948b_30 (xs : List Item) :
    check_89070957948b_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_89070957948b_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_89070957948b_30 (List.replicate 4 .yes) = .clear := by decide
example : check_89070957948b_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_89070957948b_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文
第三十四条　城市绿化保护管理责任单位应当履行下列职责：
（一）建立管理制度；
（二）做好绿化植物养护巡视,按照绿化养护规范修剪、浇水、防治病虫害、施肥扶壮等，保证植物正常生长；
（三）加强绿化设施日常维护，保持完整美观；
（四）发现枯死树木，及时报告，并按照有关规定清除、补植。
分项义务 · 「城市绿化保护管理责任单位应当履行下列职责：」
-/
def check_89070957948b_34 := review .obligation 4
theorem rule_89070957948b_34 (xs : List Item) :
    check_89070957948b_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_89070957948b_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_89070957948b_34 (List.replicate 4 .yes) = .clear := by decide
example : check_89070957948b_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_89070957948b_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文
第五条　施划道路停车泊位应当符合下列要求：
（一）保障道路交通安全有序畅通；
（二）保障车辆、行人通行及消防安全；
（三）集约利用道路资源，提高道路停车泊位周转率；
（四）按照国家标准划设道路停车泊位标志和标线；
（五）符合道路停车泊位设置规范的其他要求。
分项义务 · 「施划道路停车泊位应当符合下列要求：」
-/
def check_cad4bcf4d01a_5 := review .obligation 5
theorem rule_cad4bcf4d01a_5 (xs : List Item) :
    check_cad4bcf4d01a_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cad4bcf4d01a_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cad4bcf4d01a_5 (List.replicate 5 .yes) = .clear := by decide
example : check_cad4bcf4d01a_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_cad4bcf4d01a_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文
第十四条　受委托的道路停车泊位管理单位应当遵守下列规定：
（一）建立健全管理制度，配备佩戴统一标识的管理人员；
（二）设置统一的道路停车泊位标志，保持停车标志、标线清晰完整；
（三）引导车辆有序停放，维护停车秩序；
（四）保持停车泊位环境卫生整洁；
（五）协助公安机关交通管理部门劝阻、告知道路停车违法行为；
（六）依法应当遵守的其他规定。
管理单位应当在显著位置设置公示牌，明示道路停车泊位名称、车位数量、监督电话、收费依据、收费标准、计费方式等信息；实行智能电子收费的，应当公示收费二维码。
分项义务 · 「受委托的道路停车泊位管理单位应当遵守下列规定：」
-/
def check_cad4bcf4d01a_14 := review .obligation 6
theorem rule_cad4bcf4d01a_14 (xs : List Item) :
    check_cad4bcf4d01a_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cad4bcf4d01a_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cad4bcf4d01a_14 (List.replicate 6 .yes) = .clear := by decide
example : check_cad4bcf4d01a_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_cad4bcf4d01a_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文
第十五条　机动车驾驶人在道路停车泊位停放机动车时，应当遵守下列规定：
（一）在收费道路停车泊位停放车辆的，应当按照收费标准在驶离停车泊位时缴纳停车泊位费；
（二）将车辆停放在停车泊位内；
（三）按照标识方向或者道路顺行方向停放；
（四）法律、法规关于停车管理的其他规定。
分项义务 · 「机动车驾驶人在道路停车泊位停放机动车时，应当遵守下列规定：」
-/
def check_cad4bcf4d01a_15 := review .obligation 4
theorem rule_cad4bcf4d01a_15 (xs : List Item) :
    check_cad4bcf4d01a_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cad4bcf4d01a_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cad4bcf4d01a_15 (List.replicate 4 .yes) = .clear := by decide
example : check_cad4bcf4d01a_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_cad4bcf4d01a_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文
第四十四条　申请挖掘城市道路的，应当提供下列材料：
（一）挖掘城市道路申请；
（二）年度挖道计划；
（三）上级主管部门批准的工程计划文件；
（四）建设工程规划许可证；
（五）各地下管线设施管护责任单位和其他障碍物主管单位的会签文件；
（六）施工作业图纸和具体施工方案；
（七）文明施工方案。
申请单位提交的申请材料齐全的，城管部门应当在收到材料二个工作日内完成审批，情况复杂的在五个工作日内完成审批。
分项义务 · 「申请挖掘城市道路的，应当提供下列材料：」
-/
def check_764f5b15458f_44 := review .obligation 7
theorem rule_764f5b15458f_44 (xs : List Item) :
    check_764f5b15458f_44 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_764f5b15458f_44 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_764f5b15458f_44 (List.replicate 7 .yes) = .clear := by decide
example : check_764f5b15458f_44 (List.replicate 7 .unknown) = .pending := by decide
example : check_764f5b15458f_44 (List.replicate 6 .no) = .wrongCount := by decide

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文
第二条　本规定适用于本市行政区域内学校食品安全的监督管理活动。
本规定所称学校，包括小学、初级中学、高级中学、职业高中、特殊教育学校及托幼机构。
地域和事项 · 「本规定适用于本市行政区域内学校食品安全的监督管理活动。」
-/
def domain_1d5d10721ebf_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "学校食品安全的监督管理活动", false⟩
def check_1d5d10721ebf_2 := route domain_1d5d10721ebf_2
theorem rule_1d5d10721ebf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d5d10721ebf_2 p c fact other = .included ↔ territory domain_1d5d10721ebf_2 p c ∧
    fact domain_1d5d10721ebf_2.subject = .yes ∧ (domain_1d5d10721ebf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d5d10721ebf_2 p c fact other
example : check_1d5d10721ebf_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_1d5d10721ebf_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d5d10721ebf_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文
第十五条　学校食堂、配餐单位不得有下列行为：
（一）使用非食品原料加工制作食品；
（二）在食品中添加食品添加剂以外的化学物质和其他可能危害人体健康的物质；
（三）使用回收食品作为原料，再次加工制作食品；
（四）使用超过保质期的食品原料、食品添加剂；
（五）超范围、超限量使用食品添加剂；
（六）使用腐败变质、油脂酸败、霉变生虫、污秽不洁、混有异物、掺假掺杂或者感官性状异常的食品、食品添加剂；
（七）使用病死、毒死或者死因不明的禽、畜、兽、水产动物肉类及其制品；
（八）使用未按规定进行检疫或者检疫不合格的肉类，或者未经检验或者检验不合格的肉类制品；
（九）使用散装食用油；
（十）使用无标签的预包装食品、食品添加剂；
（十一）采购、贮存、使用亚硝酸盐；
（十二）加工制作冷食类食品、生食类食品、裱花蛋糕；
（十三）其他违反法律、法规规定的行为。
分项禁止 · 「学校食堂、配餐单位不得有下列行为：」
-/
def check_1d5d10721ebf_15 := review .prohibition 13
theorem rule_1d5d10721ebf_15 (xs : List Item) :
    check_1d5d10721ebf_15 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_1d5d10721ebf_15 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_1d5d10721ebf_15 (List.replicate 13 .no) = .clear := by decide
example : check_1d5d10721ebf_15 (List.replicate 13 .unknown) = .pending := by decide
example : check_1d5d10721ebf_15 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文
第二条　本市行政区域内小学、初级中学、普通高中、职业高中、普通中专的学生身心健康促进活动，适用本条例。
地域和事项 · 「本市行政区域内小学、初级中学、普通高中、职业高中、普通中专的学生身心健康促进活动，适用本条例。」
-/
def domain_a8eb9c3d8121_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "小学、初级中学、普通高中、职业高中、普通中专的学生身心健康促进活动", false⟩
def check_a8eb9c3d8121_2 := route domain_a8eb9c3d8121_2
theorem rule_a8eb9c3d8121_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a8eb9c3d8121_2 p c fact other = .included ↔ territory domain_a8eb9c3d8121_2 p c ∧
    fact domain_a8eb9c3d8121_2.subject = .yes ∧ (domain_a8eb9c3d8121_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a8eb9c3d8121_2 p c fact other
example : check_a8eb9c3d8121_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_a8eb9c3d8121_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a8eb9c3d8121_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第二条　本条例适用于本市行政区域内客运出租汽车的经营及其监督管理活动。
本条例所称客运出租汽车，是指经许可根据乘客需求提供客运服务，并按照行驶里程和时间计费的七座以下乘用车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营及其监督管理活动。」
-/
def domain_cde91cab2cd8_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "客运出租汽车的经营及其监督管理活动", false⟩
def check_cde91cab2cd8_2 := route domain_cde91cab2cd8_2
theorem rule_cde91cab2cd8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_cde91cab2cd8_2 p c fact other = .included ↔ territory domain_cde91cab2cd8_2 p c ∧
    fact domain_cde91cab2cd8_2.subject = .yes ∧ (domain_cde91cab2cd8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_cde91cab2cd8_2 p c fact other
example : check_cde91cab2cd8_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_cde91cab2cd8_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_cde91cab2cd8_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十五条　巡游车经营者有下列情形之一的，市、县（市）交通运输部门应当无偿收回相应的巡游车车辆经营权：
（一）车辆经营权期限届满，未在规定期限内提出继续从事客运经营活动申请或者提出申请未准予延续；
（二）擅自转让车辆经营权；
（三）经营过程中出现重大服务质量问题；
（四）经营过程中发生重大交通事故且负全部或者主要责任；
（五）客运经营服务质量信誉考核结果不合格；
（六）因破产、解散或者其他原因不能经营；
（七）取得客运经营许可后，无正当理由超过一百八十天不投入符合要求的车辆营运或者营运后连续一百八十天以上停运；
（八）客运经营许可依法被撤销、撤回，或者客运经营许可证依法被吊销、注销；
（九）车辆经营权对应的车辆道路运输许可依法被撤销、撤回，或者车辆道路运输证依法被吊销、注销；
（十）以分摊购车款等方式向驾驶员转嫁经营风险；
（十一）法律、法规规定的其他情形。
市、县（市）人民政府可以根据客运经营服务质量信誉考核等情况，以奖励等方式择优配置收回的车辆经营权。
列举情形之一 · 「巡游车经营者有下列情形之一的，市、县（市）交通运输部门应当无偿收回相应的巡游车车辆经营权：」
-/
def check_cde91cab2cd8_15 := review .alternative 11
theorem rule_cde91cab2cd8_15 (xs : List Item) :
    check_cde91cab2cd8_15 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_cde91cab2cd8_15 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_cde91cab2cd8_15 (List.replicate 11 .no) = .clear := by decide
example : check_cde91cab2cd8_15 (List.replicate 11 .unknown) = .pending := by decide
example : check_cde91cab2cd8_15 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第十八条　个人申请车辆道路运输证，应当委托巡游车经营企业或者网约车平台公司办理。
一个自然人只能取得一个车辆道路运输证。
巡游车经营企业、网约车平台公司向市、县（市）交通运输部门申请办理车辆道路运输证，应当提供符合本条例第十六条、第十七条规定的证明材料。
个人申请网约车车辆道路运输证，除提供符合本条例第十七条规定的证明材料外，还应当提供下列材料：
（一）车辆所有人的身份证明；
（二）驾驶员从业资格证；
（三）与网约车平台公司签订的相关协议。
分项义务 · 「个人申请网约车车辆道路运输证，除提供符合本条例第十七条规定的证明材料外，还应当提供下列材料：」
-/
def check_cde91cab2cd8_18 := review .obligation 3
theorem rule_cde91cab2cd8_18 (xs : List Item) :
    check_cde91cab2cd8_18 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cde91cab2cd8_18 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_18 (List.replicate 3 .yes) = .clear := by decide
example : check_cde91cab2cd8_18 (List.replicate 3 .unknown) = .pending := by decide
example : check_cde91cab2cd8_18 (List.replicate 2 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第三十条　巡游车经营企业除应当遵守本条例第二十九条规定外，还应当遵守下列规定：
（一）制定突发公共事件应急预案，应急预案应当包括报告程序、应急指挥、应急车辆以及处置措施等内容；
（二）建立节能环保车辆的安全管理制度和操作规程，配备相应的检测仪器和安全、技术、检修人员；
（三）智能服务车载设备发生故障，不能正常使用时，按照规定及时安排维修；
（四）及时领购和发放客运出租汽车发票，建立发票流向登记簿，不得借用、串用发票；
（五）依法与驾驶员签订劳动合同或者经营合同，合同期限不得超过巡游车车辆经营权期限；
（六）为驾驶员办理、注销服务监督卡；
（七）不得将巡游车交给未办理服务监督卡的人员进行营运；
（八）不得克扣、截留驾驶员政策性补贴；
（九）根据经营成本、运价变化等因素及时调整承包费标准或者定额任务。
巡游车个体经营者应当遵守本条例第二十九条第四项、第五项、第七项、第八项和本条前款第七项、第八项规定。
分项义务 · 「巡游车经营企业除应当遵守本条例第二十九条规定外，还应当遵守下列规定：」
-/
def check_cde91cab2cd8_30 := review .obligation 9
theorem rule_cde91cab2cd8_30 (xs : List Item) :
    check_cde91cab2cd8_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_cde91cab2cd8_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_30 (List.replicate 9 .yes) = .clear := by decide
example : check_cde91cab2cd8_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_cde91cab2cd8_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第三十一条　网约车平台公司除应当遵守本条例第二十九条规定外，还应当遵守下列规定：
（一）按照公布的运价规则结算运费，如实提供客运出租汽车发票；
（二）不得指派未进行从业资格注册的驾驶员进行营运；
（三）国家有关网约车管理的其他规定。
网约车驾驶员及其车辆提供营运服务的，相应的网约车平台公司应当承担管理服务责任。
分项义务 · 「网约车平台公司除应当遵守本条例第二十九条规定外，还应当遵守下列规定：」
-/
def check_cde91cab2cd8_31 := review .obligation 3
theorem rule_cde91cab2cd8_31 (xs : List Item) :
    check_cde91cab2cd8_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cde91cab2cd8_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_31 (List.replicate 3 .yes) = .clear := by decide
example : check_cde91cab2cd8_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_cde91cab2cd8_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第三十二条　客运出租汽车驾驶员在营运中应当遵守下列规定：
（一）按照规定着装，规范使用服务用语，文明礼貌；
（二）不得在车内吸烟或者向车外抛物、吐痰；
（三）保持车身外观整洁、车辆附属设施完好，车厢、行李厢整洁、卫生；
（四）保持车辆服务设施、标志、标识齐全完好；
（五）按照乘客合理要求升降车窗玻璃和使用车内空调、音响、视频等服务设备；
（六）发现乘客遗失财物，主动提醒和归还，无法归还的，及时上交客运出租汽车企业或者有关部门。
分项义务 · 「客运出租汽车驾驶员在营运中应当遵守下列规定：」
-/
def check_cde91cab2cd8_32 := review .obligation 6
theorem rule_cde91cab2cd8_32 (xs : List Item) :
    check_cde91cab2cd8_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cde91cab2cd8_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_32 (List.replicate 6 .yes) = .clear := by decide
example : check_cde91cab2cd8_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_cde91cab2cd8_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第三十三条　巡游车驾驶员在营运中除应当遵守本条例第三十二条规定外，还应当遵守下列规定：
（一）使用计价器计费，不得使用未经检定或者检定不合格的计价器，不得破坏计价器准确度；
（二）执行定价标准；
（三）如实打印或者按照乘客要求如实给付有效发票，不得转借、串用发票；
（四）在客流集散地停车待租时，依次候客、载客，服从管理人员指挥；
（五）不得拒绝载客或者以自定营运目的地等方式挑选乘客；
（六）不得途中甩客、倒换乘客乘坐的车辆，未经乘客同意不得绕道行驶或者合载；
（七）不得议价，但是乘客同意合载时，可以与乘客协议租价；
（八）不得以叫喊、推拉、举牌、拦截等方式招揽乘客；
（九）不得破坏、拆卸、改装统一安装的智能服务车载设备；
（十）不得将巡游车交给无从业资格或者未办理服务监督卡的人员驾驶；
（十一）不得私自在车体外部和车厢内部粘贴张贴物。
分项义务 · 「巡游车驾驶员在营运中除应当遵守本条例第三十二条规定外，还应当遵守下列规定：」
-/
def check_cde91cab2cd8_33 := review .obligation 11
theorem rule_cde91cab2cd8_33 (xs : List Item) :
    check_cde91cab2cd8_33 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_cde91cab2cd8_33 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_33 (List.replicate 11 .yes) = .clear := by decide
example : check_cde91cab2cd8_33 (List.replicate 11 .unknown) = .pending := by decide
example : check_cde91cab2cd8_33 (List.replicate 10 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第三十四条　网约车驾驶员在营运中除应当遵守本条例第三十二条规定外，还应当遵守下列规定：
（一）按照承诺到达约定地点提供预约服务；
（二）按照网络平台规划路线或者乘客要求的路线行驶；
（三）不得通过网络平台支付系统以外的方式收费。
分项义务 · 「网约车驾驶员在营运中除应当遵守本条例第三十二条规定外，还应当遵守下列规定：」
-/
def check_cde91cab2cd8_34 := review .obligation 3
theorem rule_cde91cab2cd8_34 (xs : List Item) :
    check_cde91cab2cd8_34 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_cde91cab2cd8_34 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_34 (List.replicate 3 .yes) = .clear := by decide
example : check_cde91cab2cd8_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_cde91cab2cd8_34 (List.replicate 2 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第三十五条　乘客乘坐客运出租汽车应当遵守下列规定：
（一）不得随身携带或者在行李中夹带易燃、易爆、有毒、有腐蚀性、有放射性等危险物品或者管制器具等违禁物品乘车；
（二）不得携带影响车内卫生的物品乘车；
（三）不得在车内吸烟、吐痰、扔杂物、向车外抛洒物品；
（四）不得向驾驶员提出违反道路交通安全法律法规的要求；
（五）不得损坏、污损车辆及其设施设备；
（六）醉酒者、精神病患者或者学龄前儿童乘车的，需要有陪同（监护）人员；
（七）通过预约服务出行的，按照约定的时间和地点乘车；
（八）按照规定支付车费，交纳租乘中发生的路桥通行费；
（九）出城区或者去偏远地区的，需要配合驾驶员到公安机关设置的出城登记点或者就近的公安派出机构办理安全登记手续。
乘客违反本条前款规定的，驾驶员可以拒绝其乘车或者终止服务；驾驶员终止服务的，乘客应当据实交付已提供服务所产生的车费。
分项义务 · 「乘客乘坐客运出租汽车应当遵守下列规定：」
-/
def check_cde91cab2cd8_35 := review .obligation 9
theorem rule_cde91cab2cd8_35 (xs : List Item) :
    check_cde91cab2cd8_35 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_cde91cab2cd8_35 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_35 (List.replicate 9 .yes) = .clear := by decide
example : check_cde91cab2cd8_35 (List.replicate 9 .unknown) = .pending := by decide
example : check_cde91cab2cd8_35 (List.replicate 8 .no) = .wrongCount := by decide

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文
第四十五条　交通运输部门及其工作人员在客运出租汽车管理过程中，应当遵守下列规定：
（一）坚持公开、公平、公正的原则，遵守程序，严格审查，按照时限核发相关证件；
（二）维护客运出租汽车个体经营者自主选择客运出租汽车经营企业实行委托管理的权利，不得指定委托；
（三）加强对客运出租汽车非法营运活动的查处，不得参与非法营运活动或者为非法营运活动提供保护；
（四）不得利用职务之便干涉经营者合法的经营活动；
（五）国家、省和市的其他有关规定。
分项义务 · 「交通运输部门及其工作人员在客运出租汽车管理过程中，应当遵守下列规定：」
-/
def check_cde91cab2cd8_45 := review .obligation 5
theorem rule_cde91cab2cd8_45 (xs : List Item) :
    check_cde91cab2cd8_45 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_cde91cab2cd8_45 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_cde91cab2cd8_45 (List.replicate 5 .yes) = .clear := by decide
example : check_cde91cab2cd8_45 (List.replicate 5 .unknown) = .pending := by decide
example : check_cde91cab2cd8_45 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文
第二条　本市行政区域内居家养老服务设施的规划、建设、使用及监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内居家养老服务设施的规划、建设、使用及监督管理工作，适用本条例。」
-/
def domain_4e8c88a4fc02_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "居家养老服务设施的规划、建设、使用及监督管理工作", false⟩
def check_4e8c88a4fc02_2 := route domain_4e8c88a4fc02_2
theorem rule_4e8c88a4fc02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e8c88a4fc02_2 p c fact other = .included ↔ territory domain_4e8c88a4fc02_2 p c ∧
    fact domain_4e8c88a4fc02_2.subject = .yes ∧ (domain_4e8c88a4fc02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e8c88a4fc02_2 p c fact other
example : check_4e8c88a4fc02_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_4e8c88a4fc02_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e8c88a4fc02_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文
第二条　本市行政区域内散装水泥和预拌混凝土（含砂浆，下同）的应用管理，适用本条例。
地域和事项 · 「本市行政区域内散装水泥和预拌混凝土（含砂浆，下同）的应用管理，适用本条例。」
-/
def domain_09fb2516b39b_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "散装水泥和预拌混凝土（含砂浆，下同）的应用管理", false⟩
def check_09fb2516b39b_2 := route domain_09fb2516b39b_2
theorem rule_09fb2516b39b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_09fb2516b39b_2 p c fact other = .included ↔ territory domain_09fb2516b39b_2 p c ∧
    fact domain_09fb2516b39b_2.subject = .yes ∧ (domain_09fb2516b39b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_09fb2516b39b_2 p c fact other
example : check_09fb2516b39b_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_09fb2516b39b_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_09fb2516b39b_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文
第十四条　预拌混凝土生产企业应当遵守下列规定：
（一）建立健全质量保证体系，全面实行标准化作业；
（二）按照国家质量标准和建设工程设计要求生产预拌混凝土；
（三）使用合格原材料；
（四）销售经检验合格的预拌混凝土；
（五）向使用单位出具预拌混凝土出厂合格证。
分项义务 · 「预拌混凝土生产企业应当遵守下列规定：」
-/
def check_09fb2516b39b_14 := review .obligation 5
theorem rule_09fb2516b39b_14 (xs : List Item) :
    check_09fb2516b39b_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_09fb2516b39b_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_09fb2516b39b_14 (List.replicate 5 .yes) = .clear := by decide
example : check_09fb2516b39b_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_09fb2516b39b_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文
第二十八条　  中介服务机构及其执业人员不得有下列行为：
（一）超越资质等级承揽工程任务；
（二）出具虚假检验检测、鉴定验收报告、证明文件及其他文件；
（三）利用执业便利谋取不正当利益；
（四）采取欺诈、胁迫、贿赂、串通等非法手段，损害委托人或者他人利益；
（五）以回扣等不正当竞争手段承揽业务；
（六）转让所承揽的业务；
（七）法律、法规及行业规范禁止的其他行为。
中介服务机构及其执业人员不得与行政机关存在隶属关系或者利益关系。
违反本条前两款规定的，责令改正。情节严重的，建议资质和执业资格批准机关降低其资质和资格等级或者吊销其资质和资格证书。
分项禁止 · 「中介服务机构及其执业人员不得有下列行为：」
-/
def check_8b7cb6ae18ec_28 := review .prohibition 7
theorem rule_8b7cb6ae18ec_28 (xs : List Item) :
    check_8b7cb6ae18ec_28 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_8b7cb6ae18ec_28 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_8b7cb6ae18ec_28 (List.replicate 7 .no) = .clear := by decide
example : check_8b7cb6ae18ec_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_8b7cb6ae18ec_28 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文
第三十条　网络交易平台经营者不得有下列行为：
（一）允许未备案的房地产经纪机构、未实名登记的房地产经纪从业人员发布房源信息；
（二）允许被列入经营异常名录或者严重违法失信、失信被执行人名单的房地产经纪机构和房地产经纪从业人员发布房源信息；
（三）发布未经房源核验的房源信息。
网络交易平台经营者发现房地产经纪从业人员以非执业的房地产经纪机构名义发布房源信息等违规行为的，应当采取暂停或者限制其发布房源信息等措施，并及时向住房和城乡建设主管部门报告。
分项禁止 · 「网络交易平台经营者不得有下列行为：」
-/
def check_149080b38a14_30 := review .prohibition 3
theorem rule_149080b38a14_30 (xs : List Item) :
    check_149080b38a14_30 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_149080b38a14_30 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_149080b38a14_30 (List.replicate 3 .no) = .clear := by decide
example : check_149080b38a14_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_149080b38a14_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文
第二条　本市行政区域内列入老旧住宅小区改造计划并完成改造的老旧住宅小区的物业管理以及相关监督管理活动，适用本规定。
地域和事项 · 「本市行政区域内列入老旧住宅小区改造计划并完成改造的老旧住宅小区的物业管理以及相关监督管理活动，适用本规定。」
-/
def domain_335e4d9a679b_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "列入老旧住宅小区改造计划并完成改造的老旧住宅小区的物业管理以及相关监督管理活动", false⟩
def check_335e4d9a679b_2 := route domain_335e4d9a679b_2
theorem rule_335e4d9a679b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_335e4d9a679b_2 p c fact other = .included ↔ territory domain_335e4d9a679b_2 p c ∧
    fact domain_335e4d9a679b_2.subject = .yes ∧ (domain_335e4d9a679b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_335e4d9a679b_2 p c fact other
example : check_335e4d9a679b_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_335e4d9a679b_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_335e4d9a679b_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文
第五条　街道办事处或者乡镇人民政府负责本辖区内改造后老旧住宅小区物业管理的日常工作，具体履行下列职责：
（一）组织、协助、指导业主大会成立和业主委员会选举换届、物业管理委员会组建，指导、监督其依法履行职责；
（二）查询或者组织居（村）民委员会逐户登记成立首次业主大会所需业主名册等资料；
（三）组织确定应急物业服务人或者组织实施基本物业服务；
（四）研究协调解决物业管理中出现的问题和矛盾纠纷；
（五）配合有关部门排查危险房屋、违规改建、楼道堆放、高空坠物、非机动车违规充电、违规群租等安全隐患；
（六）法律、法规规定或者市、县（市、区）人民政府依法确定的其他职责。
分项义务 · 「街道办事处或者乡镇人民政府负责本辖区内改造后老旧住宅小区物业管理的日常工作，具体履行下列职责：」
-/
def check_335e4d9a679b_5 := review .obligation 6
theorem rule_335e4d9a679b_5 (xs : List Item) :
    check_335e4d9a679b_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_335e4d9a679b_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_335e4d9a679b_5 (List.replicate 6 .yes) = .clear := by decide
example : check_335e4d9a679b_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_335e4d9a679b_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文
第二条　本条例适用于本市行政区域内文明行为促进工作。
本条例所称文明行为，是指遵守法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会进步的行为。
地域和事项 · 「本条例适用于本市行政区域内文明行为促进工作。」
-/
def domain_0f638236db51_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "文明行为促进工作", false⟩
def check_0f638236db51_2 := route domain_0f638236db51_2
theorem rule_0f638236db51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f638236db51_2 p c fact other = .included ↔ territory domain_0f638236db51_2 p c ∧
    fact domain_0f638236db51_2.subject = .yes ∧ (domain_0f638236db51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f638236db51_2 p c fact other
example : check_0f638236db51_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_0f638236db51_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f638236db51_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第二十八条　公共停车场的经营、管理者应当遵守下列规定：
（一）建立健全管理制度，配备佩戴统一标识的管理人员；
（二）配置监控系统、停车信息系统，与全市公共停车信息系统联网，将停车信息实时纳入全市公共停车信息系统；
（三）在停车场出入口的显著位置明示管理制度、开放时间、准停车型、停车位数量、投诉举报电话等，经营性停车场还应当明示收费标准；
（四）保持场内设施完好，交通标志、标线准确清晰；
（五）引导机动车有序进出和停放，维护场内机动车停放秩序；
（六）做好场内安全防范工作，发生火警、盗窃、抢劫及场内交通事故等情况，应当采取相应紧急措施并及时向有关部门报告；
（七）定期清点场内机动车，发现可疑机动车，应当向公安机关报告；
（八）保持停车场环境卫生整洁。
分项义务 · 「公共停车场的经营、管理者应当遵守下列规定：」
-/
def check_5bb1250bb6e6_28 := review .obligation 8
theorem rule_5bb1250bb6e6_28 (xs : List Item) :
    check_5bb1250bb6e6_28 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_5bb1250bb6e6_28 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_5bb1250bb6e6_28 (List.replicate 8 .yes) = .clear := by decide
example : check_5bb1250bb6e6_28 (List.replicate 8 .unknown) = .pending := by decide
example : check_5bb1250bb6e6_28 (List.replicate 7 .no) = .wrongCount := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第三十四条　施划道路停车泊位应当遵守下列规定：
（一）保障道路交通有序畅通；
（二）保障车辆和行人通行安全；
（三）集约利用道路资源，提高道路停车泊位周转率；
（四）按照国家标准划设道路停车泊位标志和标线；
（五）符合国家道路停车泊位施划规范的其他要求。
分项义务 · 「施划道路停车泊位应当遵守下列规定：」
-/
def check_5bb1250bb6e6_34 := review .obligation 5
theorem rule_5bb1250bb6e6_34 (xs : List Item) :
    check_5bb1250bb6e6_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5bb1250bb6e6_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5bb1250bb6e6_34 (List.replicate 5 .yes) = .clear := by decide
example : check_5bb1250bb6e6_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_5bb1250bb6e6_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文
第三十八条　道路停车泊位经营者应当遵守下列规定：
（一）建立健全管理制度，配备佩戴统一标识的管理人员；
（二）按照施划位置、面积经营管理；
（三）设置统一的道路停车泊位标志，保持停车标志、标线清晰和完整，明示收费标准；
（四）引导车辆有序停放，维护停车秩序；
（五）保持停车泊位环境卫生整洁。
分项义务 · 「道路停车泊位经营者应当遵守下列规定：」
-/
def check_5bb1250bb6e6_38 := review .obligation 5
theorem rule_5bb1250bb6e6_38 (xs : List Item) :
    check_5bb1250bb6e6_38 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_5bb1250bb6e6_38 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_5bb1250bb6e6_38 (List.replicate 5 .yes) = .clear := by decide
example : check_5bb1250bb6e6_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_5bb1250bb6e6_38 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文
第二条　本条例适用于本市行政区域内松花江新发饮用水水源的保护、监督管理和跨区域保护协作等活动。
本条例所称松花江新发饮用水水源，是指经依法批准的位于松花江干流运粮河入江口上游4.7公里处的取水口及其周边按照《饮用水水源保护区划分技术规范》划定加以特殊保护的一定范围的水域和陆域。
地域和事项 · 「本条例适用于本市行政区域内松花江新发饮用水水源的保护、监督管理和跨区域保护协作等活动。」
-/
def domain_56d712278cb2_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "松花江新发饮用水水源的保护、监督管理和跨区域保护协作等活动", false⟩
def check_56d712278cb2_2 := route domain_56d712278cb2_2
theorem rule_56d712278cb2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56d712278cb2_2 p c fact other = .included ↔ territory domain_56d712278cb2_2 p c ∧
    fact domain_56d712278cb2_2.subject = .yes ∧ (domain_56d712278cb2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56d712278cb2_2 p c fact other
example : check_56d712278cb2_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_56d712278cb2_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56d712278cb2_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文
第二条　本条例适用于本市行政区域内松花江沿江旅游发展的规划布局、服务保障、设施建设、监督管理等工作及相关活动。
本条例所称松花江沿江旅游发展范围，是指松花江干流西起双城区义马哈拉林河入江口，东至依兰县小砬子沟村的水域，以及沿江区、县辖区内具有旅游发展基础和发展潜力的区域。具体范围由市人民政府依据松花江沿江旅游发展专项规划确定后向社会公布。
地域和事项 · 「本条例适用于本市行政区域内松花江沿江旅游发展的规划布局、服务保障、设施建设、监督管理等工作及相关活动。」
-/
def domain_f97717d27600_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "松花江沿江旅游发展的规划布局、服务保障、设施建设、监督管理等工作及相关活动", false⟩
def check_f97717d27600_2 := route domain_f97717d27600_2
theorem rule_f97717d27600_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f97717d27600_2 p c fact other = .included ↔ territory domain_f97717d27600_2 p c ∧
    fact domain_f97717d27600_2.subject = .yes ∧ (domain_f97717d27600_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f97717d27600_2 p c fact other
example : check_f97717d27600_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_f97717d27600_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f97717d27600_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
原文
第二条　本市行政区域内查处假冒巡游出租汽车活动，适用本规定。
本规定所称巡游出租汽车，是指依法取得行政许可，喷涂、安装出租汽车标识，在道路上巡游揽客、站点候客，为乘客提供出行服务的七座以下乘用车辆。
地域和事项 · 「本市行政区域内查处假冒巡游出租汽车活动，适用本规定。」
-/
def domain_274815285f86_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "查处假冒巡游出租汽车活动", false⟩
def check_274815285f86_2 := route domain_274815285f86_2
theorem rule_274815285f86_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_274815285f86_2 p c fact other = .included ↔ territory domain_274815285f86_2 p c ∧
    fact domain_274815285f86_2.subject = .yes ∧ (domain_274815285f86_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_274815285f86_2 p c fact other
example : check_274815285f86_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_274815285f86_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_274815285f86_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文
第十五条　向综合档案馆移交相关材料和物品，应当遵守下列规定：
（一）公开出版的期刊、报纸、各种政策法规汇编、文集、史志、年鉴等资料出版后一年内移交两套；
（二）授予和赠予市或者区、县（市）人民政府的奖状、荣誉证书等有纪念意义和凭证性实物十年内移交。
分项义务 · 「向综合档案馆移交相关材料和物品，应当遵守下列规定：」
-/
def check_0dff670eab84_15 := review .obligation 2
theorem rule_0dff670eab84_15 (xs : List Item) :
    check_0dff670eab84_15 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_0dff670eab84_15 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_0dff670eab84_15 (List.replicate 2 .yes) = .clear := by decide
example : check_0dff670eab84_15 (List.replicate 2 .unknown) = .pending := by decide
example : check_0dff670eab84_15 (List.replicate 1 .no) = .wrongCount := by decide

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文
第二十四条　机关、团体、企业事业单位或者其他组织及个人查阅综合档案馆、专业档案馆保存的档案，应当遵守下列规定：
（一）不得泄露属于保密的档案内容；
（二）不得篡改、损毁、变造、伪造档案；
（三）未经档案馆批准，不得抄录、复制档案。
机关、团体、企业事业单位和其他组织的档案室，应当按照前款规定建立相应的档案查阅制度。
分项义务 · 「机关、团体、企业事业单位或者其他组织及个人查阅综合档案馆、专业档案馆保存的档案，应当遵守下列规定：」
-/
def check_0dff670eab84_24 := review .obligation 3
theorem rule_0dff670eab84_24 (xs : List Item) :
    check_0dff670eab84_24 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_0dff670eab84_24 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_0dff670eab84_24 (List.replicate 3 .yes) = .clear := by decide
example : check_0dff670eab84_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_0dff670eab84_24 (List.replicate 2 .no) = .wrongCount := by decide

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文
第二条　本条例适用于本市行政区域内的殡葬管理。
地域和事项 · 「本条例适用于本市行政区域内的殡葬管理。」
-/
def domain_1b7ca53c8619_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "的殡葬管理", false⟩
def check_1b7ca53c8619_2 := route domain_1b7ca53c8619_2
theorem rule_1b7ca53c8619_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1b7ca53c8619_2 p c fact other = .included ↔ territory domain_1b7ca53c8619_2 p c ∧
    fact domain_1b7ca53c8619_2.subject = .yes ∧ (domain_1b7ca53c8619_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1b7ca53c8619_2 p c fact other
example : check_1b7ca53c8619_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_1b7ca53c8619_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1b7ca53c8619_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文
第二十九条　行政机关制定涉及民营企业的规章、规范性文件或者其他政策措施，应当遵守下列规定：
（一）充分征求民营企业、行业协会、商会意见，并将采纳情况予以反馈；
（二）进行公平竞争审查；
（三）定期采取委托第三方等方式评估执行情况和实施效果；
（四）及时清理阻碍民营企业发展的规定；
（五）法律、法规规定的其他要求。
对专门事项需要制定实施细则或者具体配套规定的，除另有规定外，行政机关应当自规章、规范性文件或者政策措施施行之日起六个月内制定。
分项义务 · 「行政机关制定涉及民营企业的规章、规范性文件或者其他政策措施，应当遵守下列规定：」
-/
def check_afde33c0db01_29 := review .obligation 5
theorem rule_afde33c0db01_29 (xs : List Item) :
    check_afde33c0db01_29 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_afde33c0db01_29 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_afde33c0db01_29 (List.replicate 5 .yes) = .clear := by decide
example : check_afde33c0db01_29 (List.replicate 5 .unknown) = .pending := by decide
example : check_afde33c0db01_29 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文
第三十五条　民营企业及其经营者、管理者的合法权益受法律保护。
任何组织或者个人不得实施下列行为：
（一）干预应当由民营企业自主决策的事项；
（二）强制或者变相强制民营企业捐助或者向民营企业摊派财物；
（三）违法要求民营企业参加考核、评比、表彰、培训等活动；
（四）强制或者变相强制民营企业参加社团、接受指定服务、订购报刊、接受有偿新闻、购买指定产品或者法律、法规规定以外的保险；
（五）越权收费、超标准收费、自立项目收费、对同一收费项目在法定期限内重复收费等违法收费；
（六）其他干扰民营企业正常生产经营活动或者侵害民营企业合法权益的行为。
分项禁止 · 「任何组织或者个人不得实施下列行为：」
-/
def check_afde33c0db01_35 := review .prohibition 6
theorem rule_afde33c0db01_35 (xs : List Item) :
    check_afde33c0db01_35 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_afde33c0db01_35 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_afde33c0db01_35 (List.replicate 6 .no) = .clear := by decide
example : check_afde33c0db01_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_afde33c0db01_35 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文
第二条　本条例适用于本市行政区域内水生态监测及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内水生态监测及其相关活动。」
-/
def domain_06f057ae29d9_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "水生态监测及其相关活动", false⟩
def check_06f057ae29d9_2 := route domain_06f057ae29d9_2
theorem rule_06f057ae29d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_06f057ae29d9_2 p c fact other = .included ↔ territory domain_06f057ae29d9_2 p c ∧
    fact domain_06f057ae29d9_2.subject = .yes ∧ (domain_06f057ae29d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_06f057ae29d9_2 p c fact other
example : check_06f057ae29d9_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_06f057ae29d9_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_06f057ae29d9_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第二十六条　在河道管理范围内，不得有下列行为：
（一）倾倒矿渣、煤灰、残土、垃圾等废弃物和带有杂物、融雪剂的冰雪；
（二）种植高棵树木、农作物（护堤林、防浪林除外）；
（三）排放、掩埋有毒有害物质；
（四）在堤身及护堤地内建房、打井、埋葬、晒粮、挖掘草皮、取土挖洞、扒道口、开采地下资源、进行考古发掘及开展集市贸易活动等；
（五）损坏防洪工程、水文监测、防洪照明通讯等设施；
（六）擅自砍伐或者损坏防浪、护堤林木；
（七）在各种水利标志附近设置障碍物；
（八）搬动、破坏护坡石，在堤顶、堤坡插钎；
（九）其它有碍河道治理、防洪安全及水文监测环境的行为。
分项禁止 · 「在河道管理范围内，不得有下列行为：」
-/
def check_1011717703fe_26 := review .prohibition 9
theorem rule_1011717703fe_26 (xs : List Item) :
    check_1011717703fe_26 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_1011717703fe_26 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_1011717703fe_26 (List.replicate 9 .no) = .clear := by decide
example : check_1011717703fe_26 (List.replicate 9 .unknown) = .pending := by decide
example : check_1011717703fe_26 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文
第三十三条　采砂的单位和个人应当遵守下列规定：
（一）按照批准的地点、范围、深度、开采量、开采期限、作业方式实施开采，随采随运；
（二）按照河道整治要求对开采后的河床及时平复，保持平顺，无坑无坨；
（三）在采砂区域设置警示标志；
（四）将采砂许可证正本留存在采砂地点备查；
（五）不得出租、转让、出售《河道采砂许可证》和采砂场地；
（六）法律、法规规定应当遵守的其它行为。
分项义务 · 「采砂的单位和个人应当遵守下列规定：」
-/
def check_1011717703fe_33 := review .obligation 6
theorem rule_1011717703fe_33 (xs : List Item) :
    check_1011717703fe_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1011717703fe_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1011717703fe_33 (List.replicate 6 .yes) = .clear := by decide
example : check_1011717703fe_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_1011717703fe_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作。」
-/
def domain_1f3345a79058_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "的爱国卫生工作", false⟩
def check_1f3345a79058_2 := route domain_1f3345a79058_2
theorem rule_1f3345a79058_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1f3345a79058_2 p c fact other = .included ↔ territory domain_1f3345a79058_2 p c ∧
    fact domain_1f3345a79058_2.subject = .yes ∧ (domain_1f3345a79058_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1f3345a79058_2 p c fact other
example : check_1f3345a79058_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_1f3345a79058_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1f3345a79058_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文
第五条　市、区县（市）人民政府设立的爱国卫生运动委员会（以下称爱卫会）是同级人民政府的议事协调机构，负责组织协调辖区内的爱国卫生工作。
市、区县（市）爱卫会应当履行下列职责：
（一）贯彻实施爱国卫生工作相关法律、法规、规章和政策；
（二）制定爱国卫生工作规划和年度计划；
（三）组织动员全社会参加爱国卫生活动，开展卫生创建和健康创建；
（四）协调开展重大疾病防治和突发公共卫生事件的群防群控、重大自然灾害的卫生防疫工作；
（五）指导、协调、监督、检查和考核爱国卫生工作；
（六）开展爱国卫生工作科学研究和交流合作；
（七）受理爱国卫生建议和投诉，协调、督促解决群众反映的问题；
（八）组织开展爱国卫生其他工作。
市、区县（市）爱卫会由同级人民政府有关部门和单位组成。各成员单位应当根据各自职能和爱卫会职责分工，做好爱国卫生工作。
市、区县（市）爱卫会下设办公室（以下称爱卫办），承担同级爱卫会的日常工作。
分项义务 · 「市、区县（市）爱卫会应当履行下列职责：」
-/
def check_1f3345a79058_5 := review .obligation 8
theorem rule_1f3345a79058_5 (xs : List Item) :
    check_1f3345a79058_5 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_1f3345a79058_5 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_1f3345a79058_5 (List.replicate 8 .yes) = .clear := by decide
example : check_1f3345a79058_5 (List.replicate 8 .unknown) = .pending := by decide
example : check_1f3345a79058_5 (List.replicate 7 .no) = .wrongCount := by decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文
第二十条　生活垃圾收集、运输单位应当遵守下列规定：
（一）按时、分类收集、运输生活垃圾，根据生活垃圾收集量、分类方式、作业时间等因素，配备、使用符合标准的收集工具、运输车辆；
（二）将生活垃圾分类收集、运输至规定场所，不得将已经分类的生活垃圾混收混运；
（三）建立生活垃圾管理台账，记录生活垃圾来源、种类、数量、去向等情况，定期向区县（市）市容环卫部门报告；
（四）法律、法规的其他规定。
生活垃圾分类投放管理责任人发现生活垃圾收集、运输单位未按照前款规定进行收集、运输作业的，应当要求其改正；拒不改正的，应当向所在地街道办事处或者乡镇人民政府和区县（市）市容环卫部门报告。
生活垃圾收集、运输单位发现生活垃圾分类投放管理责任人所交付运输的生活垃圾不符合分类标准的，应当要求其改正；拒不改正的，生活垃圾收集、运输单位可以拒绝接收，并应当向相关行业主管部门报告，由相关行业主管部门依法处理。
分项义务 · 「生活垃圾收集、运输单位应当遵守下列规定：」
-/
def check_c24cfc0948b1_20 := review .obligation 4
theorem rule_c24cfc0948b1_20 (xs : List Item) :
    check_c24cfc0948b1_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c24cfc0948b1_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c24cfc0948b1_20 (List.replicate 4 .yes) = .clear := by decide
example : check_c24cfc0948b1_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_c24cfc0948b1_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文
第二十二条　生活垃圾处理单位应当遵守下列规定：
（一）保持生活垃圾处理设施、设备正常运行；
（二）按照技术标准处理生活垃圾，不得将已分类的生活垃圾混合处理；
（三）制定应对设施故障、事故等突发事件的应急预案；
（四）定期向本行业主管部门报送接收、处理生活垃圾的来源、数量、类别等信息；
（五）法律、法规的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_c24cfc0948b1_22 := review .obligation 5
theorem rule_c24cfc0948b1_22 (xs : List Item) :
    check_c24cfc0948b1_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c24cfc0948b1_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c24cfc0948b1_22 (List.replicate 5 .yes) = .clear := by decide
example : check_c24cfc0948b1_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_c24cfc0948b1_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文
第二条　本市行政区域内电梯的设置、安装、改造、修理、运行使用、维护保养、检验检测和监督管理等活动，适用本条例。
地域和事项 · 「本市行政区域内电梯的设置、安装、改造、修理、运行使用、维护保养、检验检测和监督管理等活动，适用本条例。」
-/
def domain_7772e4cc1411_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "电梯的设置、安装、改造、修理、运行使用、维护保养、检验检测和监督管理等活动", false⟩
def check_7772e4cc1411_2 := route domain_7772e4cc1411_2
theorem rule_7772e4cc1411_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7772e4cc1411_2 p c fact other = .included ↔ territory domain_7772e4cc1411_2 p c ∧
    fact domain_7772e4cc1411_2.subject = .yes ∧ (domain_7772e4cc1411_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7772e4cc1411_2 p c fact other
example : check_7772e4cc1411_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_7772e4cc1411_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7772e4cc1411_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文
第十四条　在一级保护区内除应当遵守本条例第十一条、第十三条规定外，不得有下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在水体中清洗衣物或者其他器具；
（三）旅游、游泳、垂钓或者其他可能污染饮用水水体的活动；
（四）放养畜禽；
（五）水上训练以及其他水上体育、娱乐活动；
（六）挖砂、取土、埋坟、丢弃及掩埋动物尸体；
（七）与水源保护无关或者产生污染的船舶下水；
（八）可能影响水质的其他行为。
对已建成的与水源保护无关的建设项目，由市人民政府依法责令拆除或者关闭。
分项禁止 · 「在一级保护区内除应当遵守本条例第十一条、第十三条规定外，不得有下列行为：」
-/
def check_11efe21df3fe_14 := review .prohibition 8
theorem rule_11efe21df3fe_14 (xs : List Item) :
    check_11efe21df3fe_14 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_11efe21df3fe_14 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_11efe21df3fe_14 (List.replicate 8 .no) = .clear := by decide
example : check_11efe21df3fe_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_11efe21df3fe_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文
第二条　本条例适用于本市行政区域内促进社会信用体系建设的相关活动。
地域和事项 · 「本条例适用于本市行政区域内促进社会信用体系建设的相关活动。」
-/
def domain_94544702489d_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "促进社会信用体系建设的相关活动", false⟩
def check_94544702489d_2 := route domain_94544702489d_2
theorem rule_94544702489d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_94544702489d_2 p c fact other = .included ↔ territory domain_94544702489d_2 p c ∧
    fact domain_94544702489d_2.subject = .yes ∧ (domain_94544702489d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_94544702489d_2 p c fact other
example : check_94544702489d_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_94544702489d_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_94544702489d_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文
第三十四条　社会信用主管部门、信用信息提供单位及其工作人员，不得实施下列行为：
（一）泄露、窃取、篡改、违规删除社会信用信息；
（二）非法收集、买卖社会信用信息；
（三）法律、法规禁止的其他行为。
分项禁止 · 「社会信用主管部门、信用信息提供单位及其工作人员，不得实施下列行为：」
-/
def check_94544702489d_34 := review .prohibition 3
theorem rule_94544702489d_34 (xs : List Item) :
    check_94544702489d_34 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_94544702489d_34 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_94544702489d_34 (List.replicate 3 .no) = .clear := by decide
example : check_94544702489d_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_94544702489d_34 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文
第二十二条　有下列情形之一的，延期举行听证会：
（一）参加听证会的听证陈述人不足公告要求人数的半数的；
（二）参加听证会代表不同意见的听证陈述人人数严重不对等的；
（三）听证事项发生变化的；
（四）需要延期的其他情况。
不再举行听证会的，听证会组织机构应当书面通知听证陈述人和旁听人。
列举情形之一 · 「有下列情形之一的，延期举行听证会：」
-/
def check_38db80434386_22 := review .alternative 4
theorem rule_38db80434386_22 (xs : List Item) :
    check_38db80434386_22 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_38db80434386_22 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_38db80434386_22 (List.replicate 4 .no) = .clear := by decide
example : check_38db80434386_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_38db80434386_22 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文
第三十九条　听证报告应当包括下列内容：
（一）听证会的时间、地点；
（二）听证会公告的发布途径；
（三）听证事项和争论的焦点问题；
（四）听证人、听证陈述人的构成情况；
（五）听证陈述人提出的主要观点和证据；
（六）总结听证过程中形成的一致性意见和主要分歧，提出供参考的意见、建议及理由；
（七）其他有关情况。
分项义务 · 「听证报告应当包括下列内容：」
-/
def check_38db80434386_39 := review .obligation 7
theorem rule_38db80434386_39 (xs : List Item) :
    check_38db80434386_39 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_38db80434386_39 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_38db80434386_39 (List.replicate 7 .yes) = .clear := by decide
example : check_38db80434386_39 (List.replicate 7 .unknown) = .pending := by decide
example : check_38db80434386_39 (List.replicate 6 .no) = .wrongCount := by decide

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文
第十四条　在遗址保护范围内，禁止实施下列行为：
（一）超过四十厘米深层耕作；
（二）将旱田改为水田；
（三）搭建需要地基的温室、塑料大棚；
（四）种植深根系树木、水生作物、深根系农作物；
（五）非遗址保护范围内的常住居民随意倾倒垃圾、废料、污水；
（六）危及遗址安全、破坏遗址地形地貌的其他行为。
遗址保护范围内的常住居民应当在区人民政府指定的地点倾倒垃圾、废料、污水,区人民政府应当及时清运、回收。
区人民政府应当公布遗址保护范围内禁止种植的深根系树木和深根系农作物的品种，并及时更新。
分项禁止 · 「在遗址保护范围内，禁止实施下列行为：」
-/
def check_0413cc6581f6_14 := review .prohibition 6
theorem rule_0413cc6581f6_14 (xs : List Item) :
    check_0413cc6581f6_14 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_0413cc6581f6_14 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_0413cc6581f6_14 (List.replicate 6 .no) = .clear := by decide
example : check_0413cc6581f6_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_0413cc6581f6_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文
第二条　本条例适用于本市行政区域内的院前医疗急救活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的院前医疗急救活动及其监督管理。」
-/
def domain_f83d7fcb1036_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "的院前医疗急救活动及其监督管理", false⟩
def check_f83d7fcb1036_2 := route domain_f83d7fcb1036_2
theorem rule_f83d7fcb1036_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f83d7fcb1036_2 p c fact other = .included ↔ territory domain_f83d7fcb1036_2 p c ∧
    fact domain_f83d7fcb1036_2.subject = .yes ∧ (domain_f83d7fcb1036_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f83d7fcb1036_2 p c fact other
example : check_f83d7fcb1036_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_f83d7fcb1036_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f83d7fcb1036_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文
第八条　市急救中心负责承担道里区、道外区、南岗区、香坊区、平房区、松北区的院前医疗急救任务；呼兰区、阿城区、双城区和其他县级卫生健康主管部门分别独立设置或者依托本级医疗机构设置县级急救中心，负责承担本辖区院前医疗急救任务，并接受市急救中心的业务指导和突发情况下的指挥、调度。
市、县级急救中心按照职责分工履行下列职责：
（一）负责管辖范围内院前医疗急救的指挥、调度及院前医疗急救服务工作；
（二）集中受理院前医疗急救电话呼叫，收集、处理和储存院前医疗急救信息；
（三）保障急救站的正常运行；
（四）组织开展急救知识和技能的宣传、培训；
（五）接受本级人民政府或者卫生健康主管部门的指派，参与重大活动的医疗急救保障和突发公共事件的紧急医疗救援工作；
（六）法律、法规和规章规定的其他院前医疗急救职责。
分项义务 · 「市、县级急救中心按照职责分工履行下列职责：」
-/
def check_f83d7fcb1036_8 := review .obligation 6
theorem rule_f83d7fcb1036_8 (xs : List Item) :
    check_f83d7fcb1036_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f83d7fcb1036_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f83d7fcb1036_8 (List.replicate 6 .yes) = .clear := by decide
example : check_f83d7fcb1036_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_f83d7fcb1036_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文
第二条　本条例适用于本市行政区域内雷电灾害防御及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内雷电灾害防御及其相关活动。」
-/
def domain_3f0691cf53a6_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "雷电灾害防御及其相关活动", false⟩
def check_3f0691cf53a6_2 := route domain_3f0691cf53a6_2
theorem rule_3f0691cf53a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3f0691cf53a6_2 p c fact other = .included ↔ territory domain_3f0691cf53a6_2 p c ∧
    fact domain_3f0691cf53a6_2.subject = .yes ∧ (domain_3f0691cf53a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3f0691cf53a6_2 p c fact other
example : check_3f0691cf53a6_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_3f0691cf53a6_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3f0691cf53a6_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文
第十六条　雷电灾害防御重点单位应当履行下列职责：
（一）确定雷电灾害防御责任人，组织实施雷电灾害防御工作；
（二）制定雷电灾害应急预案，并定期组织应急演练；
（三）组织开展雷电灾害风险分级管控和隐患排查治理；
（四）保持雷电灾害预报预警信息接收终端等安全设施正常运转；
（五）确定雷电灾害防御重点部位，并设置安全警示标志；
（六）留存雷电防护装置检测报告、原始记录以及现场检测过程见证记录；
（七）组织或者参加雷电灾害防御知识培训；
（八）按照国家规定委托具有相应资质的单位对雷电防护装置进行定期检测；
（九）法律、法规规定的其他职责。
分项义务 · 「雷电灾害防御重点单位应当履行下列职责：」
-/
def check_3f0691cf53a6_16 := review .obligation 9
theorem rule_3f0691cf53a6_16 (xs : List Item) :
    check_3f0691cf53a6_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_3f0691cf53a6_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_3f0691cf53a6_16 (List.replicate 9 .yes) = .clear := by decide
example : check_3f0691cf53a6_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_3f0691cf53a6_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文
第二条　本市行政区域内开放促进活动，适用本条例。
地域和事项 · 「本市行政区域内开放促进活动，适用本条例。」
-/
def domain_d11c90ac11e8_2 : Domain := ⟨"黑龙江省", "哈尔滨市", "开放促进活动", false⟩
def check_d11c90ac11e8_2 := route domain_d11c90ac11e8_2
theorem rule_d11c90ac11e8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d11c90ac11e8_2 p c fact other = .included ↔ territory domain_d11c90ac11e8_2 p c ∧
    fact domain_d11c90ac11e8_2.subject = .yes ∧ (domain_d11c90ac11e8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d11c90ac11e8_2 p c fact other
example : check_d11c90ac11e8_2 "黑龙江省" "哈尔滨市" (fun _ => .yes) .no = .included := by decide
example : check_d11c90ac11e8_2 "黑龙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d11c90ac11e8_2 "黑龙江省" "哈尔滨市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
