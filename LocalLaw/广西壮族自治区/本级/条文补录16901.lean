import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第二十七条（节选）　县级以上人民政府水行政和卫生健康主管部门,有权采取下列措施,对农村供水工程的水质进行监督检查:（一）进入农村供水工程现场实施检查和取样;（二）调查、询问农村供水工程产权所有者以及运行管护主体有关人员并作笔录;
按共同前提逐项核对前两项归属
-/
def check_a762b80d8c52_27 : Rule :=
  ⟨"县级以上人民政府水行政和卫生健康主管部门,有权采取下列措施,对农村供水工程的水质进行监督检查", .member, "进入农村供水工程现场实施检查和取样", "调查、询问农村供水工程产权所有者以及运行管护主体有关人员并作笔录"⟩
theorem rule_a762b80d8c52_27 (e : Evidence) (i : Position) :
    review check_a762b80d8c52_27 e i = .listed ↔
    e.applies check_a762b80d8c52_27 i (words check_a762b80d8c52_27 i) = .yes ∧
    e.fact check_a762b80d8c52_27 i (words check_a762b80d8c52_27 i) = .yes :=
  positive_iff check_a762b80d8c52_27 e i
example : tests check_a762b80d8c52_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第十三条（节选）　政府非税收入资金按其性质实行分类管理：（一）政府性基金收入、专项收入、国有资源有偿使用收入、国有资产有偿使用收入、国有资本经营收入、罚没收入，纳入预算管理；（二）行政事业性收费收入、彩票资金收入以及其他政府非税收入，依照国务院及其财政部门有关规定纳入预算管理或者财政专户管理。
按共同前提逐项核对前两项归属
-/
def check_875437753adb_13 : Rule :=
  ⟨"政府非税收入资金按其性质实行分类管理", .member, "政府性基金收入、专项收入、国有资源有偿使用收入、国有资产有偿使用收入、国有资本经营收入、罚没收入，纳入预算管理", "行政事业性收费收入、彩票资金收入以及其他政府非税收入，依照国务院及其财政部门有关规定纳入预算管理或者财政专户管理"⟩
theorem rule_875437753adb_13 (e : Evidence) (i : Position) :
    review check_875437753adb_13 e i = .listed ↔
    e.applies check_875437753adb_13 i (words check_875437753adb_13 i) = .yes ∧
    e.fact check_875437753adb_13 i (words check_875437753adb_13 i) = .yes :=
  positive_iff check_875437753adb_13 e i
example : tests check_875437753adb_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十条（节选）　电信设施应当按照下列规定设置安全保护范围：（一）架空设施保护距离：市区内、外架空通信线路（含附属拉线）分别向两侧水平延伸七十五厘米、二米并垂直于地面所形成的两平行面内的区域；（二）埋设设施保护距离：地下电信线路两侧各三米，水底电信线路两侧各五十米，内河港区内为水底电信线路两侧各一百米；
按共同前提逐项核对前两项归属
-/
def check_26eca55bd551_30 : Rule :=
  ⟨"电信设施应当按照下列规定设置安全保护范围", .member, "架空设施保护距离：市区内、外架空通信线路（含附属拉线）分别向两侧水平延伸七十五厘米、二米并垂直于地面所形成的两平行面内的区域", "埋设设施保护距离：地下电信线路两侧各三米，水底电信线路两侧各五十米，内河港区内为水底电信线路两侧各一百米"⟩
theorem rule_26eca55bd551_30 (e : Evidence) (i : Position) :
    review check_26eca55bd551_30 e i = .listed ↔
    e.applies check_26eca55bd551_30 i (words check_26eca55bd551_30 i) = .yes ∧
    e.fact check_26eca55bd551_30 i (words check_26eca55bd551_30 i) = .yes :=
  positive_iff check_26eca55bd551_30 e i
example : tests check_26eca55bd551_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十一条（节选）　禁止实施下列危及电信设施安全的行为：（一）在电信设施安全保护范围内挖沙、取土、挖沟、掘井、钻井、堆放垃圾，设置化粪池、牲畜圈、沼气池，倾倒含酸、碱、盐等腐蚀性的废液、废渣等；（二）在电信设施安全保护范围内烧荒、烧窑、堆放或者停放易燃易爆物品；
按共同前提逐项核对前两项归属
-/
def check_26eca55bd551_31 : Rule :=
  ⟨"禁止实施下列危及电信设施安全的行为", .member, "在电信设施安全保护范围内挖沙、取土、挖沟、掘井、钻井、堆放垃圾，设置化粪池、牲畜圈、沼气池，倾倒含酸、碱、盐等腐蚀性的废液、废渣等", "在电信设施安全保护范围内烧荒、烧窑、堆放或者停放易燃易爆物品"⟩
theorem rule_26eca55bd551_31 (e : Evidence) (i : Position) :
    review check_26eca55bd551_31 e i = .listed ↔
    e.applies check_26eca55bd551_31 i (words check_26eca55bd551_31 i) = .yes ∧
    e.fact check_26eca55bd551_31 i (words check_26eca55bd551_31 i) = .yes :=
  positive_iff check_26eca55bd551_31 e i
example : tests check_26eca55bd551_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十四条（节选）　违反本条例第二十条第一款第一项、第二项、第三项、第九项，第二十一条第一款、第二款规定，电梯使用管理单位有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上三万元以下罚款：（一）未根据电梯数量设置安全管理机构或者配备专职、兼职电梯安全管理人员的；（二）未在电梯轿厢显著位置或者自动扶梯、自动人行道显著位置张贴悬挂有效的使用标志、安全注意事项、安全警示标志、应急救援和投诉电话等信息的；
按共同前提逐项核对前两项归属
-/
def check_aa9480b84d91_44 : Rule :=
  ⟨"违反本条例第二十条第一款第一项、第二项、第三项、第九项，第二十一条第一款、第二款规定，电梯使用管理单位有下列行为之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上三万元以下罚款", .member, "未根据电梯数量设置安全管理机构或者配备专职、兼职电梯安全管理人员的", "未在电梯轿厢显著位置或者自动扶梯、自动人行道显著位置张贴悬挂有效的使用标志、安全注意事项、安全警示标志、应急救援和投诉电话等信息的"⟩
theorem rule_aa9480b84d91_44 (e : Evidence) (i : Position) :
    review check_aa9480b84d91_44 e i = .listed ↔
    e.applies check_aa9480b84d91_44 i (words check_aa9480b84d91_44 i) = .yes ∧
    e.fact check_aa9480b84d91_44 i (words check_aa9480b84d91_44 i) = .yes :=
  positive_iff check_aa9480b84d91_44 e i
example : tests check_aa9480b84d91_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十七条（节选）　违反本条例第二十五条规定，电梯使用管理单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款：（一）在电梯轿厢门或者层门设置除安全警示标志外的文字、图片、视频的；（二）在电梯轿厢内部设置视频、图片、文字等广告时，遮挡电梯使用标志、安全注意事项、安全警示标志、应急救援和投诉电话等公用信息的；
按共同前提逐项核对前两项归属
-/
def check_aa9480b84d91_47 : Rule :=
  ⟨"违反本条例第二十五条规定，电梯使用管理单位有下列情形之一的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款", .member, "在电梯轿厢门或者层门设置除安全警示标志外的文字、图片、视频的", "在电梯轿厢内部设置视频、图片、文字等广告时，遮挡电梯使用标志、安全注意事项、安全警示标志、应急救援和投诉电话等公用信息的"⟩
theorem rule_aa9480b84d91_47 (e : Evidence) (i : Position) :
    review check_aa9480b84d91_47 e i = .listed ↔
    e.applies check_aa9480b84d91_47 i (words check_aa9480b84d91_47 i) = .yes ∧
    e.fact check_aa9480b84d91_47 i (words check_aa9480b84d91_47 i) = .yes :=
  positive_iff check_aa9480b84d91_47 e i
example : tests check_aa9480b84d91_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第四十四条（节选）　对符合下列情形之一的吸毒人员，公安机关应当不再实行动态管控，并及时更新登记信息：（一）自愿戒毒人员，自公安机关登记之日起三年内没有吸毒行为的；（二）吸毒被查获后，未被认定为吸毒成瘾，自被查获之日起三年内没有吸毒行为的；
按共同前提逐项核对前两项归属
-/
def check_fc4f32a08667_44 : Rule :=
  ⟨"对符合下列情形之一的吸毒人员，公安机关应当不再实行动态管控，并及时更新登记信息", .member, "自愿戒毒人员，自公安机关登记之日起三年内没有吸毒行为的", "吸毒被查获后，未被认定为吸毒成瘾，自被查获之日起三年内没有吸毒行为的"⟩
theorem rule_fc4f32a08667_44 (e : Evidence) (i : Position) :
    review check_fc4f32a08667_44 e i = .listed ↔
    e.applies check_fc4f32a08667_44 i (words check_fc4f32a08667_44 i) = .yes ∧
    e.fact check_fc4f32a08667_44 i (words check_fc4f32a08667_44 i) = .yes :=
  positive_iff check_fc4f32a08667_44 e i
example : tests check_fc4f32a08667_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十一条（节选）　社区戒毒、社区康复协议应当包括以下内容：（一）社区戒毒人员、社区康复人员享有的权利和可以获得的帮助；（二）社区戒毒人员、社区康复人员应当遵守的规定；
按共同前提逐项核对前两项归属
-/
def check_fc4f32a08667_51 : Rule :=
  ⟨"社区戒毒、社区康复协议应当包括以下内容", .member, "社区戒毒人员、社区康复人员享有的权利和可以获得的帮助", "社区戒毒人员、社区康复人员应当遵守的规定"⟩
theorem rule_fc4f32a08667_51 (e : Evidence) (i : Position) :
    review check_fc4f32a08667_51 e i = .listed ↔
    e.applies check_fc4f32a08667_51 i (words check_fc4f32a08667_51 i) = .yes ∧
    e.fact check_fc4f32a08667_51 i (words check_fc4f32a08667_51 i) = .yes :=
  positive_iff check_fc4f32a08667_51 e i
example : tests check_fc4f32a08667_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第二十六条（节选）　保护责任人应当履行下列责任：（一）开展日常巡查、保养、维护；（二）采取防火、防盗、防损坏等安全措施；
按共同前提逐项核对前两项归属
-/
def check_0e52eec342f2_26 : Rule :=
  ⟨"保护责任人应当履行下列责任", .member, "开展日常巡查、保养、维护", "采取防火、防盗、防损坏等安全措施"⟩
theorem rule_0e52eec342f2_26 (e : Evidence) (i : Position) :
    review check_0e52eec342f2_26 e i = .listed ↔
    e.applies check_0e52eec342f2_26 i (words check_0e52eec342f2_26 i) = .yes ∧
    e.fact check_0e52eec342f2_26 i (words check_0e52eec342f2_26 i) = .yes :=
  positive_iff check_0e52eec342f2_26 e i
example : tests check_0e52eec342f2_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第二十四条（节选）　在地表水饮用水水源二级保护区内，除第二十三条规定的禁止行为外，还禁止下列行为：（一）设置排污口；（二）新建、改建、扩建屠宰场、高尔夫球场、制胶、制糖、化工以及其他排放污染物的建设项目或者设施；
按共同前提逐项核对前两项归属
-/
def check_7196138b4e4e_24 : Rule :=
  ⟨"在地表水饮用水水源二级保护区内，除第二十三条规定的禁止行为外，还禁止下列行为", .member, "设置排污口", "新建、改建、扩建屠宰场、高尔夫球场、制胶、制糖、化工以及其他排放污染物的建设项目或者设施"⟩
theorem rule_7196138b4e4e_24 (e : Evidence) (i : Position) :
    review check_7196138b4e4e_24 e i = .listed ↔
    e.applies check_7196138b4e4e_24 i (words check_7196138b4e4e_24 i) = .yes ∧
    e.fact check_7196138b4e4e_24 i (words check_7196138b4e4e_24 i) = .yes :=
  positive_iff check_7196138b4e4e_24 e i
example : tests check_7196138b4e4e_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
