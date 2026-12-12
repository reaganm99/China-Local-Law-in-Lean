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

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文
第二十一条　养犬人应当遵守下列行为规范：
（一）重点管理区内犬只在养犬人居住场所内饲养，不得占用楼顶、楼道等共有部分；一般管理区内，烈性犬拴养或者圈养，其他犬只提倡拴养；
（二）犬只吠叫干扰他人正常生活时，应采取有效措施及时制止；
（三）不得放任或者驱使犬只恐吓、伤害他人；
（四）不得遗弃、虐待犬只；
（五）犬只死亡后，将犬尸送至农业农村部门公布的无害化处理场所，不得乱弃犬只尸体；
（六）法律、法规规定的其他养犬行为。
分项义务 · 「养犬人应当遵守下列行为规范：」
-/
def check_15b3136bd09d_21 := review .obligation 6
theorem rule_15b3136bd09d_21 (xs : List Item) :
    check_15b3136bd09d_21 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_15b3136bd09d_21 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_15b3136bd09d_21 (List.replicate 6 .yes) = .clear := by decide
example : check_15b3136bd09d_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_15b3136bd09d_21 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文
第二十八条　乘坐公共交通车辆应当遵守下列规定：
（一）在站点区域内候车、有序乘车，爱护城市公共交通服务设施、设备；
（二）足额购票或者主动出示乘车票证，不使用过期、伪造的或者他人专用的乘车票证；
（三）使用手机等电子设备时保持静音或者控制外放音量；
（四）不携带超大、超重、超长或者可能污损车辆的物品；
（五）不得携带除导盲犬、导听犬、辅助犬等服务犬外的犬只和其他可能危及乘客人身安全或者行驶安全的动物乘车；
（六）不得携带易燃、易爆、毒害性、放射性、腐蚀性以及其他可能危及人身和财产安全的危险物品乘车；
（七）应当遵守的其他规定。
违反上述规定的，驾驶员应当及时制止，制止无效的，可以拒绝其乘车；违反第五项、第六项的，应当拒绝其乘车。
分项义务 · 「乘坐公共交通车辆应当遵守下列规定：」
-/
def check_9eb9a0c108b6_28 := review .obligation 7
theorem rule_9eb9a0c108b6_28 (xs : List Item) :
    check_9eb9a0c108b6_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_9eb9a0c108b6_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_9eb9a0c108b6_28 (List.replicate 7 .yes) = .clear := by decide
example : check_9eb9a0c108b6_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_9eb9a0c108b6_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文
第三十六条　任何单位和个人不得实施下列危害城市公共交通运营安全的行为：
（一）非法拦截或者强行上下城市公共交通车辆；
（二）非法占用城市公共交通场站或者出入口；
（三）擅自进入车辆基地、控制中心、驾驶室或者其他禁止非工作人员进入的区域；
（四）在公交停靠站点以及前后距离30米内路段停靠；
（五）向城市公共交通车辆投掷物品；
（六）故意损坏或者擅自移动、遮挡城市公共交通站牌、安全警示标志、监控设备、安全防护设备；
（七）在非紧急状态下擅自操作有安全警示标志的安全设备；
（八）干扰、阻碍城市公共交通车辆驾驶员安全驾驶；
（九）其他危害城市公共交通运营安全的行为。
城市公共交通企业发现有前款规定行为的，应当及时予以制止，并采取措施消除安全隐患，必要时报请有关部门依法处理。
分项禁止 · 「任何单位和个人不得实施下列危害城市公共交通运营安全的行为：」
-/
def check_9eb9a0c108b6_36 := review .prohibition 9
theorem rule_9eb9a0c108b6_36 (xs : List Item) :
    check_9eb9a0c108b6_36 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_9eb9a0c108b6_36 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_9eb9a0c108b6_36 (List.replicate 9 .no) = .clear := by decide
example : check_9eb9a0c108b6_36 (List.replicate 9 .unknown) = .pending := by decide
example : check_9eb9a0c108b6_36 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_0af3265117b0_2 : Domain := ⟨"陕西省", "宝鸡市", "大气污染防治及其监督管理活动", false⟩
def check_0af3265117b0_2 := route domain_0af3265117b0_2
theorem rule_0af3265117b0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0af3265117b0_2 p c fact other = .included ↔ territory domain_0af3265117b0_2 p c ∧
    fact domain_0af3265117b0_2.subject = .yes ∧ (domain_0af3265117b0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0af3265117b0_2 p c fact other
example : check_0af3265117b0_2 "陕西省" "宝鸡市" (fun _ => .yes) .no = .included := by decide
example : check_0af3265117b0_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0af3265117b0_2 "陕西省" "宝鸡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文
第十二条　餐厨废弃物产生单位和个人，应当遵守下列规定：
（一）设置符合要求和足够数量的餐厨废弃物收集容器，保持收集容器完好密闭及周边环境干净整洁；
（二）将餐厨废弃物单独收集存放，按规定设置油水分离器或者隔油池等污染防治设施；
（三）在餐厨废弃物产生二十四小时内，将其交付与其签订协议的餐厨废弃物收集、运输单位；
（四）建立餐厨废弃物产生收集台账，每日登记实际产生、交付的种类、数量等，并保存两年以上。
分项义务 · 「餐厨废弃物产生单位和个人，应当遵守下列规定：」
-/
def check_61bfda2ad365_12 := review .obligation 4
theorem rule_61bfda2ad365_12 (xs : List Item) :
    check_61bfda2ad365_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_61bfda2ad365_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_61bfda2ad365_12 (List.replicate 4 .yes) = .clear := by decide
example : check_61bfda2ad365_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_61bfda2ad365_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护和监督管理。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护和监督管理。」
-/
def domain_5fac70c1f092_2 : Domain := ⟨"陕西省", "宝鸡市", "饮用水水源地的保护和监督管理", false⟩
def check_5fac70c1f092_2 := route domain_5fac70c1f092_2
theorem rule_5fac70c1f092_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5fac70c1f092_2 p c fact other = .included ↔ territory domain_5fac70c1f092_2 p c ∧
    fact domain_5fac70c1f092_2.subject = .yes ∧ (domain_5fac70c1f092_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5fac70c1f092_2 p c fact other
example : check_5fac70c1f092_2 "陕西省" "宝鸡市" (fun _ => .yes) .no = .included := by decide
example : check_5fac70c1f092_2 "陕西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5fac70c1f092_2 "陕西省" "宝鸡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第二十三条　在地下水饮用水水源保护区内，除禁止第十八条、第十九条、第二十条、第二十一条、第二十二条规定的行为外，还应当遵守下列规定：
（一）人工回灌补给地下水的水质、农田灌溉的水质应当符合国家规定的标准；
（二）从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，应当采取防护措施，防止破坏和污染地下饮用水水源；
（三）禁止利用渗井、渗坑、裂隙和溶洞等排放污水和其他有毒有害废弃物。
分项义务 · 「在地下水饮用水水源保护区内，除禁止第十八条、第十九条、第二十条、第二十一条、第二十二条规定的行为外，还应当遵守下列规定：」
-/
def check_5fac70c1f092_23 := review .obligation 3
theorem rule_5fac70c1f092_23 (xs : List Item) :
    check_5fac70c1f092_23 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_5fac70c1f092_23 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_5fac70c1f092_23 (List.replicate 3 .yes) = .clear := by decide
example : check_5fac70c1f092_23 (List.replicate 3 .unknown) = .pending := by decide
example : check_5fac70c1f092_23 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宝鸡市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65abfc13502
原文
第二十五条　生态环境主管部门应履行下列职责：
（一）组织有关部门拟定饮用水水源保护区划定方案；
（二）组织有关部门编制饮用水水源地环境保护规划，经本级人民政府批准后组织实施；
（三）组织对本行政区域内饮用水水源地的水环境质量进行监测和评估，定期发布饮用水水源水质信息；
（四）负责饮用水水源保护区和分散式饮用水水源地保护范围隔离设施、地理界标和警示标志的监督管理；
（五）依法监督执行污染物排放总量控制制度和实施排污许可证制度；
（六）对本行政区域内影响饮用水水质的污染物排放行为进行调查、处理；
（七）组织有关饮用水水源地环境保护的法律法规的实施。
分项义务 · 「生态环境主管部门应履行下列职责：」
-/
def check_5fac70c1f092_25 := review .obligation 7
theorem rule_5fac70c1f092_25 (xs : List Item) :
    check_5fac70c1f092_25 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5fac70c1f092_25 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5fac70c1f092_25 (List.replicate 7 .yes) = .clear := by decide
example : check_5fac70c1f092_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_5fac70c1f092_25 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
