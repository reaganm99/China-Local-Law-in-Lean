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

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文
第二十一条　传承人应当履行下列义务：
（一）开展传承活动，培养后继人才；
（二）收集、整理和保存相关的实物、资料；
（三）配合进行非物质文化遗产调查；
（四）参与非物质文化遗产公益性宣传；
（五）对政府给予的补助按照规定使用。
分项义务 · 「传承人应当履行下列义务：」
-/
def check_68013b865e6c_21 := review .obligation 5
theorem rule_68013b865e6c_21 (xs : List Item) :
    check_68013b865e6c_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_68013b865e6c_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_68013b865e6c_21 (List.replicate 5 .yes) = .clear := by decide
example : check_68013b865e6c_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_68013b865e6c_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文
第三十三条　公民、法人或者其他组织不得实施下列行为：
（一）侵占、破坏与非物质文化遗产直接关联的建筑物、场所、遗迹及其附属物；
（二）乱采、滥挖、盗猎或者盗卖与代表性项目密切相关的珍稀矿产、植物、动物等原材料。
分项禁止 · 「公民、法人或者其他组织不得实施下列行为：」
-/
def check_68013b865e6c_33 := review .prohibition 2
theorem rule_68013b865e6c_33 (xs : List Item) :
    check_68013b865e6c_33 xs = .prohibited ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 2 xs
example : check_68013b865e6c_33 (.yes :: List.replicate 1 .unknown) = .prohibited := by decide
example : check_68013b865e6c_33 (List.replicate 2 .no) = .clear := by decide
example : check_68013b865e6c_33 (List.replicate 2 .unknown) = .pending := by decide
example : check_68013b865e6c_33 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文
第二条　本条例适用于本省行政区域内的预防接种及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的预防接种及其监督管理活动。」
-/
def domain_03ed492b3fcc_2 : Domain := ⟨"安徽省", "", "的预防接种及其监督管理活动", false⟩
def check_03ed492b3fcc_2 := route domain_03ed492b3fcc_2
theorem rule_03ed492b3fcc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03ed492b3fcc_2 p c fact other = .included ↔ territory domain_03ed492b3fcc_2 p c ∧
    fact domain_03ed492b3fcc_2.subject = .yes ∧ (domain_03ed492b3fcc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03ed492b3fcc_2 p c fact other
example : check_03ed492b3fcc_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_03ed492b3fcc_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03ed492b3fcc_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第六十三条　食品生产经营者有下列情形之一的，由县级以上人民政府食品安全监督管理部门对其主要负责人进行责任约谈：
（一）未及时采取有效措施消除存在的食品安全隐患的；
（二）未及时处理食品安全投诉举报的；
（三）国家或者省规定需要约谈的其他情形。
网络食品交易第三方平台多次出现入网食品经营者违法经营或者入网食品经营者的违法经营行为造成严重后果的，可以对平台提供者的法定代表人或者主要负责人进行责任约谈。
拒不接受约谈或者未按照约谈要求整改的，食品安全监督管理部门应当将其列为重点监督管理对象，增加监督检查频次，并依法予以处理。
责任约谈情况和按照约谈要求整改情况，纳入食品生产经营者的食品安全信用记录。
列举情形之一 · 「食品生产经营者有下列情形之一的，由县级以上人民政府食品安全监督管理部门对其主要负责人进行责任约谈：」
-/
def check_fc44524b33ec_63 := review .alternative 3
theorem rule_fc44524b33ec_63 (xs : List Item) :
    check_fc44524b33ec_63 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_fc44524b33ec_63 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_fc44524b33ec_63 (List.replicate 3 .no) = .clear := by decide
example : check_fc44524b33ec_63 (List.replicate 3 .unknown) = .pending := by decide
example : check_fc44524b33ec_63 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第二条　本条例适用于本省行政区域内城乡饮用水水源的环境保护。
本条例所称饮用水水源，是指用于城乡供水的江河、湖泊、水库、水井等地表水水源和地下水水源，包括集中式饮用水水源和分散式饮用水水源。
地域和事项 · 「本条例适用于本省行政区域内城乡饮用水水源的环境保护。」
-/
def domain_18b619e11c8a_2 : Domain := ⟨"安徽省", "", "城乡饮用水水源的环境保护", false⟩
def check_18b619e11c8a_2 := route domain_18b619e11c8a_2
theorem rule_18b619e11c8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_18b619e11c8a_2 p c fact other = .included ↔ territory domain_18b619e11c8a_2 p c ∧
    fact domain_18b619e11c8a_2.subject = .yes ∧ (domain_18b619e11c8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_18b619e11c8a_2 p c fact other
example : check_18b619e11c8a_2 "安徽省" "" (fun _ => .yes) .no = .included := by decide
example : check_18b619e11c8a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_18b619e11c8a_2 "安徽省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第十四条　在饮用水水源准保护区内，禁止下列行为：
（一）新建扩建制药、化工、造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼油、电镀、农药等对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）设置易溶性、有毒有害废弃物暂存和转运站；
（四）施用高毒、高残留农药；
（五）毁林开荒；
（六）法律、法规禁止的其他行为。
对准保护区内前款第一项规定的已建项目，县级以上人民政府应当制定方案，采取措施，逐步将其搬出。
分项禁止 · 「在饮用水水源准保护区内，禁止下列行为：」
-/
def check_18b619e11c8a_14 := review .prohibition 6
theorem rule_18b619e11c8a_14 (xs : List Item) :
    check_18b619e11c8a_14 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_18b619e11c8a_14 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_18b619e11c8a_14 (List.replicate 6 .no) = .clear := by decide
example : check_18b619e11c8a_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_18b619e11c8a_14 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第十五条　在饮用水水源二级保护区内，除遵守本条例第十四条的规定外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）堆放化工原料、危险化学品、矿物油类以及有毒有害矿产品；
（四）从事规模化畜禽养殖；
（五）从事经营性取土和采石（砂）等活动。
已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。
在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分项禁止 · 「在饮用水水源二级保护区内，除遵守本条例第十四条的规定外，还禁止下列行为：」
-/
def check_18b619e11c8a_15 := review .prohibition 5
theorem rule_18b619e11c8a_15 (xs : List Item) :
    check_18b619e11c8a_15 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_18b619e11c8a_15 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_18b619e11c8a_15 (List.replicate 5 .no) = .clear := by decide
example : check_18b619e11c8a_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_18b619e11c8a_15 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第十六条　在饮用水水源一级保护区内，除遵守本条例第十四条、第十五条的规定外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、畜禽养殖、施用化肥农药的种植以及旅游、游泳、垂钓等可能污染饮用水水源的行为；
（三）停靠与保护水源无关的机动船舶；
（四）堆放工业废渣、生活垃圾和其他废弃物。
已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除遵守本条例第十四条、第十五条的规定外，还禁止下列行为：」
-/
def check_18b619e11c8a_16 := review .prohibition 4
theorem rule_18b619e11c8a_16 (xs : List Item) :
    check_18b619e11c8a_16 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_18b619e11c8a_16 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_18b619e11c8a_16 (List.replicate 4 .no) = .clear := by decide
example : check_18b619e11c8a_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_18b619e11c8a_16 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第十七条　在地下水饮用水水源保护区内从事生产经营活动，除遵守本条例第十四条、第十五条、第十六条的规定外，还应当遵守下列规定：
（一）人工回灌补给地下饮用水的水质，不得低于国家《地表水环境质量标准》Ⅲ类标准；
（二）农田灌溉水的水质，应当符合国家农田灌溉水质标准；
（三）科学施用农药、化肥，递减农药、化肥用量，禁止使用国家明令禁止的农药；
（四）兴建地下工程设施或者进行地下勘探、采矿等活动，应当采取防止地下水污染的措施；
（五）对在地下水饮用水水源保护区内停止使用的取水口，有关单位应当将其及时封闭；
（六）法律、法规和国家其他有关规定。
分项义务 · 「在地下水饮用水水源保护区内从事生产经营活动，除遵守本条例第十四条、第十五条、第十六条的规定外，还应当遵守下列规定：」
-/
def check_18b619e11c8a_17 := review .obligation 6
theorem rule_18b619e11c8a_17 (xs : List Item) :
    check_18b619e11c8a_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_18b619e11c8a_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_18b619e11c8a_17 (List.replicate 6 .yes) = .clear := by decide
example : check_18b619e11c8a_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_18b619e11c8a_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第二十三条　水环境一、二、三级保护区内禁止下列行为：
（一）新建化学制浆造纸企业；
（二）新建制革、化工、印染、电镀、酿造、水泥、石棉、玻璃等水污染严重的小型项目；
（三）销售、使用含磷洗涤用品；
（四）围湖造地；
（五）法律、法规禁止的其他行为。
严格限制在水环境三级保护区内新建制革、化工、印染、电镀、酿造、水泥、石棉、玻璃等水污染严重的大中型项目；确需新建的，应当事先报经省人民政府生态环境主管部门同意。其中，排放含氮、磷等污染物的项目，按照不低于该项目氮、磷等重点水污染物年排放总量指标，实行减量替代。
分项禁止 · 「水环境一、二、三级保护区内禁止下列行为：」
-/
def check_f2a9deaf6849_23 := review .prohibition 5
theorem rule_f2a9deaf6849_23 (xs : List Item) :
    check_f2a9deaf6849_23 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_f2a9deaf6849_23 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_f2a9deaf6849_23 (List.replicate 5 .no) = .clear := by decide
example : check_f2a9deaf6849_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_f2a9deaf6849_23 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第二十五条　水环境一级保护区内除执行本条例第二十三条第一款、第二十四条规定外，还禁止下列行为：
（一）新建、扩建排放水污染物的建设项目；
（二）运输国家规定禁止通过内河运输的剧毒化学品以及其他危险化学品；
（三）设置剧毒物质、危险化学品的贮存、输送设施；
（四）从事网围、网箱养殖；
（五）利用机械吸螺、底拖网等进行捕捞作业；
（六）设立畜禽养殖场；
（七）从事水上餐饮经营；
（八）开垦、围垦、填埋等改变湿地用途或者占用湿地；
（九）法律、法规禁止的其他可能污染水质的活动。
必须建设的水生态环境治理与保护、防洪、抗旱、供水、道路、航道整治工程和项目以及由省人民政府报经国家批准的重大工程和项目，应当依照有关法律、行政法规的规定办理相关手续。有关部门在办理相关手续过程中，应当征求省巢湖管理局意见。
合肥市人民政府应当采取措施，明确期限，拆除水环境一级保护区内现有排放水污染物的生产项目。
分项禁止 · 「水环境一级保护区内除执行本条例第二十三条第一款、第二十四条规定外，还禁止下列行为：」
-/
def check_f2a9deaf6849_25 := review .prohibition 9
theorem rule_f2a9deaf6849_25 (xs : List Item) :
    check_f2a9deaf6849_25 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_f2a9deaf6849_25 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_f2a9deaf6849_25 (List.replicate 9 .no) = .clear := by decide
example : check_f2a9deaf6849_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_f2a9deaf6849_25 (List.replicate 8 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
