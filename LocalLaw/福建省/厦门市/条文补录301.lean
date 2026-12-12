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

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文
第二条　本市行政区域内的企业、个体经济组织（以下统称用人单位）和与之形成劳动关系的劳动者，适用本条例。
地域和事项 · 「本市行政区域内的企业、个体经济组织（以下统称用人单位）和与之形成劳动关系的劳动者，适用本条例。」
-/
def domain_6a04c9e59538_2 : Domain := ⟨"福建省", "厦门市", "的企业、个体经济组织（以下统称用人单位）和与之形成劳动关系的劳动者", false⟩
def check_6a04c9e59538_2 := route domain_6a04c9e59538_2
theorem rule_6a04c9e59538_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6a04c9e59538_2 p c fact other = .included ↔ territory domain_6a04c9e59538_2 p c ∧
    fact domain_6a04c9e59538_2.subject = .yes ∧ (domain_6a04c9e59538_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6a04c9e59538_2 p c fact other
example : check_6a04c9e59538_2 "福建省" "厦门市" (fun _ => .yes) .no = .included := by decide
example : check_6a04c9e59538_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6a04c9e59538_2 "福建省" "厦门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文
第十八条　有下列情形之一，涉及控制性详细规划强制性内容需要修改，可以修改控制性详细规划：
（一）因城市总体规划修改导致控制性详细规划相应修改的；
（二）因有关专项规划、城市设计的编制，需要完善控制性详细规划的；
（三）因重大基础设施、公共服务设施建设或者国家、省、市重点工程项目需要修改的；
（四）经评估、分析确需修改的。
控制性详细规划修改涉及城市总体规划的强制性内容的，应当先修改城市总体规划。
列举情形之一 · 「有下列情形之一，涉及控制性详细规划强制性内容需要修改，可以修改控制性详细规划：」
-/
def check_480b70ef33e5_18 := review .alternative 4
theorem rule_480b70ef33e5_18 (xs : List Item) :
    check_480b70ef33e5_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_480b70ef33e5_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_480b70ef33e5_18 (List.replicate 4 .no) = .clear := by decide
example : check_480b70ef33e5_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_480b70ef33e5_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第十一条　有下列情形之一的，不享受最低生活保障：
(一)在法定劳动年龄内、有劳动能力的无业人员，经人力资源和社会保障等有关部门推荐就业，无正当理由不就业达二次以上，或者无正当理由拒不接受人力资源和社会保障等有关部门组织的职业技能培训达三次以上的；
(二)在申请时已在本市以外地区居住一年以上的，但赴外地读书的在校学生除外；
(三)外地来厦就读的在校学生；
(四)申报的家庭人均收入低于最低生活保障标准，但是实际生活水平明显超过最低生活保障水平或者家庭财产状况不符合市人民政府规定条件的；
(五)未通过诉讼或者未通过有关单位向非共同生活的有承担能力的法定赡养人、抚养人或者扶养人要求给付赡养费、抚养费、扶养费的；
(六)通过赠与、转让等方式放弃自己应得财产，或者放弃法定应得赡养费、抚养费、扶养费和其他合法资产及收入的；
(七)其他法律、法规规定不予批准享受最低生活保障待遇的。
列举情形之一 · 「有下列情形之一的，不享受最低生活保障：」
-/
def check_1ae0a8d58382_11 := review .alternative 7
theorem rule_1ae0a8d58382_11 (xs : List Item) :
    check_1ae0a8d58382_11 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_1ae0a8d58382_11 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_1ae0a8d58382_11 (List.replicate 7 .no) = .clear := by decide
example : check_1ae0a8d58382_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_1ae0a8d58382_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《厦门市最低生活保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
原文
第二十四条　保障对象在享受最低生活保障待遇期间，应当履行下列义务：
(一)家庭收入、家庭财产情况或者家庭人口发生变化的，应当及时通过居民委员会、村民委员会告知镇(街道)；
(二)在法定劳动年龄内并具有劳动能力的无业人员，应当参加其所在居民委员会、村民委员会组织的公益性活动。
分项义务 · 「保障对象在享受最低生活保障待遇期间，应当履行下列义务：」
-/
def check_1ae0a8d58382_24 := review .obligation 2
theorem rule_1ae0a8d58382_24 (xs : List Item) :
    check_1ae0a8d58382_24 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_1ae0a8d58382_24 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_1ae0a8d58382_24 (List.replicate 2 .yes) = .clear := by decide
example : check_1ae0a8d58382_24 (List.replicate 2 .unknown) = .pending := by decide
example : check_1ae0a8d58382_24 (List.replicate 1 .no) = .wrongCount := by decide

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文
第八条　有下列情形之一的，海事机构可以根据需要在特定时间对特定水域、特定船舶采取划定交通管制区、封航、单向通航、限制航行等交通管制措施：
（一）天气、海况恶劣；
（二）进行影响通航安全的水上水下活动；
（三）发生影响航行的海上交通事故；
（四）应急抢险；
（五）进行文体、军事等重大活动；
（六）船舶密度短时间内急剧增大，通航秩序显著变化；
（七）出现对海上交通安全有较大影响的其他情形。
因前款第一项规定情形需要实施交通管制的，由海事机构明确管制标准、封（限）航措施、管制时间等内容，向社会公布后实施。
列举情形之一 · 「有下列情形之一的，海事机构可以根据需要在特定时间对特定水域、特定船舶采取划定交通管制区、封航、单向通航、限制航行等交通管制措施：」
-/
def check_476dde04e2fc_8 := review .alternative 7
theorem rule_476dde04e2fc_8 (xs : List Item) :
    check_476dde04e2fc_8 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_476dde04e2fc_8 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_476dde04e2fc_8 (List.replicate 7 .no) = .clear := by decide
example : check_476dde04e2fc_8 (List.replicate 7 .unknown) = .pending := by decide
example : check_476dde04e2fc_8 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文
第六条　有下列情形之一的，禁止使用海域：
（一）与厦门市海洋功能区划、海洋经济发展规划相抵触的；
（二）破坏环境、资源、景观和生态平衡的；
（三）导致航道、港区淤积及其他不利于港口建设发展的；
（四）导致岸滩侵蚀的；
（五）妨碍航行、消防、救护的；
（六）法律、法规规定的其他禁止使用海域的项目。
严格控制填海、围海等改变海域自然属性和其他减少纳潮量的用海活动。
法律、法规对海域使用有关行为作出其他禁止性或者限制性规定的，从其规定。
列举情形之一 · 「有下列情形之一的，禁止使用海域：」
-/
def check_f2cb1e6fbf80_6 := review .alternative 6
theorem rule_f2cb1e6fbf80_6 (xs : List Item) :
    check_f2cb1e6fbf80_6 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_f2cb1e6fbf80_6 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_f2cb1e6fbf80_6 (List.replicate 6 .no) = .clear := by decide
example : check_f2cb1e6fbf80_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_f2cb1e6fbf80_6 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第三条　市建设行政主管部门负责本市物业管理活动的监督管理工作，履行下列职责：
（一）组织实施本规定以及其他关于物业管理的法律、法规；
（二）研究拟定或者制定物业管理相关政策；
（三）指导、协调街道办事处（镇人民政府）、行业协会等依法开展物业管理相关工作；
（四）法律、法规规定的其他职责。
区建设行政主管部门负责辖区内物业管理活动的监督管理工作，并接受市建设行政主管部门的业务指导。
分项义务 · 「市建设行政主管部门负责本市物业管理活动的监督管理工作，履行下列职责：」
-/
def check_19c266686d9d_3 := review .obligation 4
theorem rule_19c266686d9d_3 (xs : List Item) :
    check_19c266686d9d_3 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_19c266686d9d_3 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_19c266686d9d_3 (List.replicate 4 .yes) = .clear := by decide
example : check_19c266686d9d_3 (List.replicate 4 .unknown) = .pending := by decide
example : check_19c266686d9d_3 (List.replicate 3 .no) = .wrongCount := by decide

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文
第四条　街道办事处（镇人民政府）对本行政区域内物业管理活动履行下列职责：
（一）指导、组织业主大会成立和业主委员会换届；
（二）办理业主委员会的备案工作；
（三）指导、监督业主大会和业主委员会依法开展活动；
（四）法律、法规规定的其他职责。
分项义务 · 「街道办事处（镇人民政府）对本行政区域内物业管理活动履行下列职责：」
-/
def check_19c266686d9d_4 := review .obligation 4
theorem rule_19c266686d9d_4 (xs : List Item) :
    check_19c266686d9d_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_19c266686d9d_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_19c266686d9d_4 (List.replicate 4 .yes) = .clear := by decide
example : check_19c266686d9d_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_19c266686d9d_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文
第四十一条　经营可能产生油烟、噪声污染的餐饮服务项目应当遵守下列规定：
（一）安装油烟净化等污染防治设施并保持正常使用，油烟通过餐饮业专用烟道排放，不得排入下水管道，专用烟道的排放口高度和位置不得影响周围居民生活、工作环境；
（二）油烟、噪声、振动排放符合规定标准；
（三）设置油水分离设施，污水经隔油预处理后排入市政污水管网，废油脂交由有资质的单位处置；
（四）餐厨垃圾按照规定予以处置。
分项义务 · 「经营可能产生油烟、噪声污染的餐饮服务项目应当遵守下列规定：」
-/
def check_993539fdd7ec_41 := review .obligation 4
theorem rule_993539fdd7ec_41 (xs : List Item) :
    check_993539fdd7ec_41 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_993539fdd7ec_41 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_993539fdd7ec_41 (List.replicate 4 .yes) = .clear := by decide
example : check_993539fdd7ec_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_993539fdd7ec_41 (List.replicate 3 .no) = .wrongCount := by decide

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文
第二条　本条例适用于本市行政区域内社会保障性住房的规划、建设、分配、使用和监督等管理与服务工作。
地域和事项 · 「本条例适用于本市行政区域内社会保障性住房的规划、建设、分配、使用和监督等管理与服务工作。」
-/
def domain_8714938a5e45_2 : Domain := ⟨"福建省", "厦门市", "社会保障性住房的规划、建设、分配、使用和监督等管理与服务工作", false⟩
def check_8714938a5e45_2 := route domain_8714938a5e45_2
theorem rule_8714938a5e45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8714938a5e45_2 p c fact other = .included ↔ territory domain_8714938a5e45_2 p c ∧
    fact domain_8714938a5e45_2.subject = .yes ∧ (domain_8714938a5e45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8714938a5e45_2 p c fact other
example : check_8714938a5e45_2 "福建省" "厦门市" (fun _ => .yes) .no = .included := by decide
example : check_8714938a5e45_2 "福建省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8714938a5e45_2 "福建省" "厦门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文
第二十九条　政府投融资的建筑项目，应当遵守下列规定：
（一）初步设计方案评审应当进行节能专项审查；
（二）公共照明系统应当使用节能产品；
（三）按照建筑节能规划要求，利用至少一种可再生能源。
分项义务 · 「政府投融资的建筑项目，应当遵守下列规定：」
-/
def check_ea9fad361c4a_29 := review .obligation 3
theorem rule_ea9fad361c4a_29 (xs : List Item) :
    check_ea9fad361c4a_29 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ea9fad361c4a_29 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ea9fad361c4a_29 (List.replicate 3 .yes) = .clear := by decide
example : check_ea9fad361c4a_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_ea9fad361c4a_29 (List.replicate 2 .no) = .wrongCount := by decide

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文
第五条　市园林风景行政主管部门对本市风景名胜资源的保护管理履行下列职责：
（一）组织风景名胜资源调查和评价；
（二）审查申报风景名胜区；
（三）组织编制全市风景名胜资源保护规划；
（四）负责贯彻实施与风景名胜资源保护管理有关的法律、法规；
（五）监督和检查风景名胜资源保护、建设、管理工作。
各有关部门依法在各自的职责范围内做好风景名胜资源的保护管理工作。
分项义务 · 「市园林风景行政主管部门对本市风景名胜资源的保护管理履行下列职责：」
-/
def check_7f80dd1bf002_5 := review .obligation 5
theorem rule_7f80dd1bf002_5 (xs : List Item) :
    check_7f80dd1bf002_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7f80dd1bf002_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7f80dd1bf002_5 (List.replicate 5 .yes) = .clear := by decide
example : check_7f80dd1bf002_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_7f80dd1bf002_5 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
