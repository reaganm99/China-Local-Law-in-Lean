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

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文
第二条　本市行政区域内的临沂商城国际化促进工作，适用本条例。
地域和事项 · 「本市行政区域内的临沂商城国际化促进工作，适用本条例。」
-/
def domain_83876447cc30_2 : Domain := ⟨"山东省", "临沂市", "的临沂商城国际化促进工作", false⟩
def check_83876447cc30_2 := route domain_83876447cc30_2
theorem rule_83876447cc30_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_83876447cc30_2 p c fact other = .included ↔ territory domain_83876447cc30_2 p c ∧
    fact domain_83876447cc30_2.subject = .yes ∧ (domain_83876447cc30_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_83876447cc30_2 p c fact other
example : check_83876447cc30_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_83876447cc30_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_83876447cc30_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文
第十七条　承办单位办理诉求应当遵守下列规定：
（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况；
（二）依法履行职责，按照热线工作机构规定的时限及时办理诉求；
（三）在规定时限内向诉求人和热线工作机构反馈办理情况；
（四）因诉求人要求信息保密导致诉求无法准确落实的，承办单位应当使用热线保密联络系统进行办理。
分项义务 · 「承办单位办理诉求应当遵守下列规定：」
-/
def check_40881c0ebe39_17 := review .obligation 4
theorem rule_40881c0ebe39_17 (xs : List Item) :
    check_40881c0ebe39_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_40881c0ebe39_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_40881c0ebe39_17 (List.replicate 4 .yes) = .clear := by decide
example : check_40881c0ebe39_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_40881c0ebe39_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文
第三十条　承办单位有下列情形之一的，市、县（区）热线工作机构应当开展热线督办工作：
（一）属于职责范围但拒不接收工单的；
（二）超出办理时限未办结的；
（三）诉求人多次反映未解决的；
（四）多个诉求人集中反映同一类诉求未解决的；
（五）热线知识库更新不及时或者更新内容不符合要求的；
（六）其他需要督办的事项。
热线工作机构开展督办，可以通过电话督办、热线系统督办、书面督办、现场督办等方式进行。
列举情形之一 · 「承办单位有下列情形之一的，市、县（区）热线工作机构应当开展热线督办工作：」
-/
def check_40881c0ebe39_30 := review .alternative 6
theorem rule_40881c0ebe39_30 (xs : List Item) :
    check_40881c0ebe39_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_40881c0ebe39_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_40881c0ebe39_30 (List.replicate 6 .no) = .clear := by decide
example : check_40881c0ebe39_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_40881c0ebe39_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文
第二条　本市行政区域内优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内优化营商环境工作，适用本条例。」
-/
def domain_4042fff46363_2 : Domain := ⟨"山东省", "临沂市", "优化营商环境工作", false⟩
def check_4042fff46363_2 := route domain_4042fff46363_2
theorem rule_4042fff46363_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4042fff46363_2 p c fact other = .included ↔ territory domain_4042fff46363_2 p c ∧
    fact domain_4042fff46363_2.subject = .yes ∧ (domain_4042fff46363_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4042fff46363_2 p c fact other
example : check_4042fff46363_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_4042fff46363_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4042fff46363_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文
第二条　在本市行政区域内从事供热规划、建设、经营、使用以及相关管理活动，适用本条例。
本条例所称供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为。
地域和事项 · 「在本市行政区域内从事供热规划、建设、经营、使用以及相关管理活动，适用本条例。」
-/
def domain_48a761f06ac4_2 : Domain := ⟨"山东省", "临沂市", "从事供热规划、建设、经营、使用以及相关管理活动", false⟩
def check_48a761f06ac4_2 := route domain_48a761f06ac4_2
theorem rule_48a761f06ac4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48a761f06ac4_2 p c fact other = .included ↔ territory domain_48a761f06ac4_2 p c ∧
    fact domain_48a761f06ac4_2.subject = .yes ∧ (domain_48a761f06ac4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48a761f06ac4_2 p c fact other
example : check_48a761f06ac4_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_48a761f06ac4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48a761f06ac4_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文
第二条　本市行政区域内的健康乡村建设、管理及其相关活动，适用本条例。
本条例所称健康乡村，包括乡村的健康环境、健康生活、健康服务、健康保障等。
地域和事项 · 「本市行政区域内的健康乡村建设、管理及其相关活动，适用本条例。」
-/
def domain_a2182ab675fe_2 : Domain := ⟨"山东省", "临沂市", "的健康乡村建设、管理及其相关活动", false⟩
def check_a2182ab675fe_2 := route domain_a2182ab675fe_2
theorem rule_a2182ab675fe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a2182ab675fe_2 p c fact other = .included ↔ territory domain_a2182ab675fe_2 p c ∧
    fact domain_a2182ab675fe_2.subject = .yes ∧ (domain_a2182ab675fe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a2182ab675fe_2 p c fact other
example : check_a2182ab675fe_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_a2182ab675fe_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a2182ab675fe_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文
第二条　本条例适用于本市行政区域内的养老服务及其监督管理等活动。
本条例所称的养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本条例适用于本市行政区域内的养老服务及其监督管理等活动。」
-/
def domain_dfa819ccc36d_2 : Domain := ⟨"山东省", "临沂市", "的养老服务及其监督管理等活动", false⟩
def check_dfa819ccc36d_2 := route domain_dfa819ccc36d_2
theorem rule_dfa819ccc36d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dfa819ccc36d_2 p c fact other = .included ↔ territory domain_dfa819ccc36d_2 p c ∧
    fact domain_dfa819ccc36d_2.subject = .yes ∧ (domain_dfa819ccc36d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dfa819ccc36d_2 p c fact other
example : check_dfa819ccc36d_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_dfa819ccc36d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dfa819ccc36d_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文
第十二条　城镇容貌和环境卫生责任区的责任人应当履行下列责任：
（一）保持责任区内地面及建（构）筑物外立面整洁，无乱扯乱挂、乱停乱放、乱贴乱画、乱泼乱倒、乱种植、乱养殖等行为；
（二）做好责任区内清扫保洁工作，保持责任区内无暴露垃圾、粪便、污水、渣土及其他废弃物；
（三）按照规定扫雪除冰；
（四）及时劝阻、制止损害责任区内城镇容貌和环境卫生的行为；被劝阻人拒不改正的，应当及时向所在地城镇容貌和环境卫生主管部门报告。
分项义务 · 「城镇容貌和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_0321c164980a_12 := review .obligation 4
theorem rule_0321c164980a_12 (xs : List Item) :
    check_0321c164980a_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0321c164980a_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0321c164980a_12 (List.replicate 4 .yes) = .clear := by decide
example : check_0321c164980a_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_0321c164980a_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文
第二条　本条例适用于本市行政区域内大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内大气污染防治及其监督管理活动。」
-/
def domain_e9af02c37e22_2 : Domain := ⟨"山东省", "临沂市", "大气污染防治及其监督管理活动", false⟩
def check_e9af02c37e22_2 := route domain_e9af02c37e22_2
theorem rule_e9af02c37e22_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e9af02c37e22_2 p c fact other = .included ↔ territory domain_e9af02c37e22_2 p c ∧
    fact domain_e9af02c37e22_2.subject = .yes ∧ (domain_e9af02c37e22_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e9af02c37e22_2 p c fact other
example : check_e9af02c37e22_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_e9af02c37e22_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e9af02c37e22_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文
第二条　本市行政区域内的文明乡村建设、管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的文明乡村建设、管理及其相关活动，适用本条例。」
-/
def domain_5697bfb4a235_2 : Domain := ⟨"山东省", "临沂市", "的文明乡村建设、管理及其相关活动", false⟩
def check_5697bfb4a235_2 := route domain_5697bfb4a235_2
theorem rule_5697bfb4a235_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5697bfb4a235_2 p c fact other = .included ↔ territory domain_5697bfb4a235_2 p c ∧
    fact domain_5697bfb4a235_2.subject = .yes ∧ (domain_5697bfb4a235_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5697bfb4a235_2 p c fact other
example : check_5697bfb4a235_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_5697bfb4a235_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5697bfb4a235_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_73eaa93fea6d_2 : Domain := ⟨"山东省", "临沂市", "的文明行为促进工作", false⟩
def check_73eaa93fea6d_2 := route domain_73eaa93fea6d_2
theorem rule_73eaa93fea6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_73eaa93fea6d_2 p c fact other = .included ↔ territory domain_73eaa93fea6d_2 p c ∧
    fact domain_73eaa93fea6d_2.subject = .yes ∧ (domain_73eaa93fea6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_73eaa93fea6d_2 p c fact other
example : check_73eaa93fea6d_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_73eaa93fea6d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_73eaa93fea6d_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十一条　遵守公共秩序文明行为规范，不得实施下列行为：
（一）从建筑物、构筑物中抛掷物品；
（二）在公共场所开展广场舞、露天表演以及其他文体娱乐活动时，制造噪声干扰他人正常生活；
（三）损毁、侵占公共设施设备，占用、堵塞、封闭疏散通道、安全出口、消防车通道、无障碍通道；
（四）在互联网上编造或者传播暴力、淫秽、虚假信息，侵害他人名誉、隐私等合法权益的信息和违背公序良俗的信息；
（五）在医院、学校聚众闹事，侮辱、谩骂、威胁、殴打、挟持医务人员和教职工；
（六）其他违反公共秩序文明行为规范的行为。
分项禁止 · 「遵守公共秩序文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_11 := review .prohibition 6
theorem rule_73eaa93fea6d_11 (xs : List Item) :
    check_73eaa93fea6d_11 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_73eaa93fea6d_11 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_11 (List.replicate 6 .no) = .clear := by decide
example : check_73eaa93fea6d_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_73eaa93fea6d_11 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十二条　遵守环境文明行为规范，不得实施下列行为：
（一）在建筑物、构筑物的外墙、楼道、楼梯和人行道、树木、电线杆、户外管线以及其他户外设施上乱涂乱画或者非法张贴、挂置宣传物品；
（二）在学校、医院、广场等公共场所散发商业广告、宣传品；
（三）随地吐痰、便溺，乱扔果皮、纸屑、烟头、塑料袋、饮料瓶（盒）等废弃物，乱吐口香糖，乱倒污水；
（四）违反法律、法规规定在室内公共场所、公共交通工具和其他有禁烟标识的场所吸烟；
（五）在公共绿地内折摘花木果实、践踏草坪；
（六）在法律、法规和市、县（区）人民政府禁止的水域内从事洗涤、游泳、捕鱼等活动；
（七）在法律、法规和市、县（区）人民政府禁止或者限制的区域和时段燃放烟花爆竹；
（八）违反规定在禁止的区域和时段露天烧烤食品或者为露天烧烤食品提供场地；
（九）违反规定在禁止的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质，在禁止的区域和时段露天焚烧秸秆、落叶等产生烟尘污染的物质；
（十）在城乡道路抛撒焚烧冥纸、遗物和其他丧葬祭奠物品；
（十一）将建筑垃圾混入生活垃圾，在运输途中丢弃、遗撒建筑垃圾；
（十二）其他违反环境文明行为规范的行为。
分项禁止 · 「遵守环境文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_12 := review .prohibition 12
theorem rule_73eaa93fea6d_12 (xs : List Item) :
    check_73eaa93fea6d_12 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_73eaa93fea6d_12 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_12 (List.replicate 12 .no) = .clear := by decide
example : check_73eaa93fea6d_12 (List.replicate 12 .unknown) = .pending := by decide
example : check_73eaa93fea6d_12 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十三条　遵守交通文明行为规范，不得实施下列行为：
（一）机动车、非机动车驾驶人和行人不按照交通信号指示通行，不服从交通警察指挥，不让行执行紧急任务的警车、消防车、救护车、工程抢险车；
（二）驾驶机动车行经人行横道或者积水路段时不减速行驶，遇行人正在通过人行横道时不停车让行，行经没有交通信号的道路遇行人横过道路时不避让；
（三）驾驶机动车时强行变道加塞，违反规定使用远光灯、鸣喇叭，吸烟，以手持方式使用移动通讯工具；
（四）驾驶或者乘坐机动车时向车外抛撒物品；
（五）驾驶机动三轮车在禁止或者限制的区域和时段行驶；
（六）驾驶非机动车时不按照规定在非机动车道上行驶，随意变道、超速、抢行、逆行，多人并排行驶，违反规定载人载物；
（七）不按照规定时间、地点停放机动车，不规范停放共享单车等非机动车；
（八）行人通过路口或者横过道路时不按照规定走人行横道或者过街设施，跨越、倚坐道路隔离设施；
（九）在车行道内实施兜售、发送物品或者乞讨等妨碍交通安全的行为；
（十）其他违反交通文明行为规范的行为。
前款第五项规定的禁止或者限制机动三轮车行驶的区域和时段，由公安机关交通管理部门划定并向社会公布。
分项禁止 · 「遵守交通文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_13 := review .prohibition 10
theorem rule_73eaa93fea6d_13 (xs : List Item) :
    check_73eaa93fea6d_13 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_73eaa93fea6d_13 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_13 (List.replicate 10 .no) = .clear := by decide
example : check_73eaa93fea6d_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_73eaa93fea6d_13 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十四条　遵守社区公共文明行为规范，不得实施下列行为：
（一）违反规划私搭乱建、私开门窗；
（二）侵占公共绿地等场地围合庭院、种植花木果蔬等植物；
（三）堆放物品、私接管线等侵占、损坏物业共用部位、共用设施设备的行为；
（四）违反规定停放车辆，影响物业管理区域内正常通行；
（五）违反规定饲养家禽、家畜、食用鸽、信鸽等动物；
（六）装修房屋时损坏或者擅自变动房屋承重结构、主体结构，在午间和夜间从事产生噪声污染的装饰装修活动；
（七）其他违反社区公共文明行为规范的行为。
分项禁止 · 「遵守社区公共文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_14 := review .prohibition 7
theorem rule_73eaa93fea6d_14 (xs : List Item) :
    check_73eaa93fea6d_14 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_73eaa93fea6d_14 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_14 (List.replicate 7 .no) = .clear := by decide
example : check_73eaa93fea6d_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_73eaa93fea6d_14 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十五条　遵守旅游文明行为规范，不得实施下列行为：
（一）损毁旅游设施；
（二）在景物上刻划、涂污；
（三）在景区乱扔垃圾；
（四）违反规定拍照、摄像；
（五）不服从景区安全管理；
（六）其他违反旅游文明行为规范的行为。
分项禁止 · 「遵守旅游文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_15 := review .prohibition 6
theorem rule_73eaa93fea6d_15 (xs : List Item) :
    check_73eaa93fea6d_15 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_73eaa93fea6d_15 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_15 (List.replicate 6 .no) = .clear := by decide
example : check_73eaa93fea6d_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_73eaa93fea6d_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十六条　遵守商贸经营文明行为规范，不得实施下列行为：
（一）销售假冒伪劣商品，欺诈、诱骗、误导或者强迫消费者消费，侵害消费者合法权益；
（二）实施不正当竞争行为，扰乱市场竞争秩序，损害其他经营者或者消费者的合法权益；
（三）泄露、出售或者非法向他人提供消费者个人信息；
（四）违反规定摆摊设点、占道经营，城镇道路两侧的经营者超出门窗、外墙摆卖商品或者从事维修、清洗等经营活动；
（五）违反规定设置门店招牌、户外广告牌、标语牌、橱窗、显示屏幕等；
（六）使用高音喇叭或者通过其他高噪声的方式招揽顾客；
（七）在城市、县城、镇规划区内，利用店铺和摊点经营不履行卫生责任区清扫保洁义务；
（八）餐饮服务业经营者未采取有效油烟净化措施，超过排放标准排放油烟，对附近居民的正常生活环境造成污染；
（九）其他违反商贸经营文明行为规范的行为。
分项禁止 · 「遵守商贸经营文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_16 := review .prohibition 9
theorem rule_73eaa93fea6d_16 (xs : List Item) :
    check_73eaa93fea6d_16 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_73eaa93fea6d_16 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_16 (List.replicate 9 .no) = .clear := by decide
example : check_73eaa93fea6d_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_73eaa93fea6d_16 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文
第十七条　遵守养犬文明行为规范，不得实施下列行为：
（一）在居民生活区饲养列入禁养名录的烈性犬和大型犬；
（二）携犬进入机关、学校、幼儿园、医院（不含宠物医院）、博物馆、纪念馆、烈士陵园、美术馆、图书馆、科技馆、展览馆、体育场馆、影剧院、商场、宾馆、餐饮场所、候车（机）室，乘坐小型出租车以外的公共交通工具；
（三）携犬出户时不束犬链，不由成年人牵领，不主动避让行人，不及时清除犬粪；
（四）驱使或者放任犬只伤害、恐吓他人；
（五）其他违反养犬文明行为规范的行为。
前款第一项规定的列入禁养名录的烈性犬和大型犬的标准，由市公安机关会同农业农村主管部门确定并向社会公布。
第一款第二项规定以外其他场所的经营管理者，可以决定其经营管理场所禁止携犬进入。
盲人携带导盲犬和肢体重残人携带扶助犬的，不受第一款第二项和第三款规定的限制。
禁止携犬进入的区域，应当设置明显的禁入标识。
市公安机关应当会同城市管理、农业农村等有关主管部门根据有关法律、法规和本条例，制定养犬的具体管理办法。
分项禁止 · 「遵守养犬文明行为规范，不得实施下列行为：」
-/
def check_73eaa93fea6d_17 := review .prohibition 5
theorem rule_73eaa93fea6d_17 (xs : List Item) :
    check_73eaa93fea6d_17 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_73eaa93fea6d_17 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_73eaa93fea6d_17 (List.replicate 5 .no) = .clear := by decide
example : check_73eaa93fea6d_17 (List.replicate 5 .unknown) = .pending := by decide
example : check_73eaa93fea6d_17 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文
第二条　本市行政区域内促进普惠金融服务乡村振兴的相关活动，适用本条例。
本条例所称普惠金融服务乡村振兴，是指立足机会平等要求和商业可持续原则，以可负担的成本为有金融服务需求的乡村振兴领域服务对象提供适当、有效金融服务的活动。
地域和事项 · 「本市行政区域内促进普惠金融服务乡村振兴的相关活动，适用本条例。」
-/
def domain_3fefb085defd_2 : Domain := ⟨"山东省", "临沂市", "促进普惠金融服务乡村振兴的相关活动", false⟩
def check_3fefb085defd_2 := route domain_3fefb085defd_2
theorem rule_3fefb085defd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3fefb085defd_2 p c fact other = .included ↔ territory domain_3fefb085defd_2 p c ∧
    fact domain_3fefb085defd_2.subject = .yes ∧ (domain_3fefb085defd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3fefb085defd_2 p c fact other
example : check_3fefb085defd_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_3fefb085defd_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3fefb085defd_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文
第二条　本市行政区域内法治乡村建设及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内法治乡村建设及其相关活动，适用本条例。」
-/
def domain_a625f311ba97_2 : Domain := ⟨"山东省", "临沂市", "法治乡村建设及其相关活动", false⟩
def check_a625f311ba97_2 := route domain_a625f311ba97_2
theorem rule_a625f311ba97_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a625f311ba97_2 p c fact other = .included ↔ territory domain_a625f311ba97_2 p c ∧
    fact domain_a625f311ba97_2.subject = .yes ∧ (domain_a625f311ba97_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a625f311ba97_2 p c fact other
example : check_a625f311ba97_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_a625f311ba97_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a625f311ba97_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文
第二条　本市行政区域内海绵城市的规划建设、运行维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路、绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
本条例所称海绵城市设施，是指采用自然或者人工模拟自然生态系统控制城市雨水径流，具有“渗、滞、蓄、净、用、排”功能的城市设施，包括渗滞类设施、集蓄利用类设施、调蓄类设施、截污净化类设施、转输类设施等。
地域和事项 · 「本市行政区域内海绵城市的规划建设、运行维护和监督管理等活动，适用本条例。」
-/
def domain_8e079a8d6a6a_2 : Domain := ⟨"山东省", "临沂市", "海绵城市的规划建设、运行维护和监督管理等活动", false⟩
def check_8e079a8d6a6a_2 := route domain_8e079a8d6a6a_2
theorem rule_8e079a8d6a6a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e079a8d6a6a_2 p c fact other = .included ↔ territory domain_8e079a8d6a6a_2 p c ∧
    fact domain_8e079a8d6a6a_2.subject = .yes ∧ (domain_8e079a8d6a6a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e079a8d6a6a_2 p c fact other
example : check_8e079a8d6a6a_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_8e079a8d6a6a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e079a8d6a6a_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文
第二十四条　海绵城市设施的运行维护单位应当履行下列责任：
（一）建立健全海绵城市设施维护管理制度和操作规程，对运行维护人员开展教育培训；
（二）对海绵城市设施进行登记，设置必要的警示标识；
（三）开展日常巡查、养护和维修，保障海绵城市设施正常运行；
（四）针对特殊天气制定应急处理预案；
（五）法律、法规规定的其他责任。
因运行维护不当造成海绵城市设施损坏或者无法正常使用的，运行维护单位应当按照海绵城市建设技术标准和规范及时予以恢复。
分项义务 · 「海绵城市设施的运行维护单位应当履行下列责任：」
-/
def check_8e079a8d6a6a_24 := review .obligation 5
theorem rule_8e079a8d6a6a_24 (xs : List Item) :
    check_8e079a8d6a6a_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8e079a8d6a6a_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8e079a8d6a6a_24 (List.replicate 5 .yes) = .clear := by decide
example : check_8e079a8d6a6a_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_8e079a8d6a6a_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文
第二十五条　任何单位和个人不得实施下列危害海绵城市设施的行为：
（一）损坏或者擅自占用、改动、挖掘、拆除海绵城市设施；
（二）向海绵城市设施倾倒垃圾、渣土、施工泥浆等易堵塞物；
（三）向海绵城市设施排放、倾倒易燃易爆、腐蚀性废液废渣和其他有毒有害污染物质；
（四）其他危害海绵城市设施的行为。
确因工程建设等需要，占用、改动、挖掘、拆除海绵城市设施的，应当依法履行相关手续，并及时予以恢复或者改建。
分项禁止 · 「任何单位和个人不得实施下列危害海绵城市设施的行为：」
-/
def check_8e079a8d6a6a_25 := review .prohibition 4
theorem rule_8e079a8d6a6a_25 (xs : List Item) :
    check_8e079a8d6a6a_25 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_8e079a8d6a6a_25 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_8e079a8d6a6a_25 (List.replicate 4 .no) = .clear := by decide
example : check_8e079a8d6a6a_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_8e079a8d6a6a_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文
第二条　本市行政区域内烟花爆竹的燃放及其管理活动，适用本条例。
本条例所称烟花爆竹是指以火药为主要原料制成，引燃后能产生光、声、色、型、烟雾等效果，具有易燃易爆危险的物品。
地域和事项 · 「本市行政区域内烟花爆竹的燃放及其管理活动，适用本条例。」
-/
def domain_6699d9b01e21_2 : Domain := ⟨"山东省", "临沂市", "烟花爆竹的燃放及其管理活动", false⟩
def check_6699d9b01e21_2 := route domain_6699d9b01e21_2
theorem rule_6699d9b01e21_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6699d9b01e21_2 p c fact other = .included ↔ territory domain_6699d9b01e21_2 p c ∧
    fact domain_6699d9b01e21_2.subject = .yes ∧ (domain_6699d9b01e21_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6699d9b01e21_2 p c fact other
example : check_6699d9b01e21_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_6699d9b01e21_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6699d9b01e21_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
原文
第十条　在允许燃放烟花爆竹的区域、时间内，燃放烟花爆竹应当遵守下列规定：
（一）不得向人群、车辆、建筑物、地下管网、公共绿地抛掷；
（二）不得从建筑物屋顶、阳台、窗户等向公共场所抛掷；
（三）不得妨碍行人、车辆安全通行；
（四）不得采取其他危害公共安全和人身财产安全的方式燃放烟花爆竹。
燃放烟花爆竹后应当及时妥善处理燃放残留物。
分项义务 · 「在允许燃放烟花爆竹的区域、时间内，燃放烟花爆竹应当遵守下列规定：」
-/
def check_6699d9b01e21_10 := review .obligation 4
theorem rule_6699d9b01e21_10 (xs : List Item) :
    check_6699d9b01e21_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6699d9b01e21_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6699d9b01e21_10 (List.replicate 4 .yes) = .clear := by decide
example : check_6699d9b01e21_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_6699d9b01e21_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第十条　业主大会会议由业主委员会负责召集，每年至少召开一次。
有下列情形之一的，业主委员会应当召集业主大会临时会议：
（一）有百分之二十以上业主提议的；
（二）发生重大事故或者紧急事件需要及时处理的；
（三）业主大会议事规则或者管理规约约定的其他情形。
业主委员会不履行召集义务，或者业主大会会议未能及时召开的，经业主申请，街道办事处、乡镇人民政府应当责令业主委员会限期组织召开业主大会会议；逾期仍未召开的，由街道办事处、乡镇人民政府组织召开业主大会会议。
列举情形之一 · 「有下列情形之一的，业主委员会应当召集业主大会临时会议：」
-/
def check_690be2bd64f6_10 := review .alternative 3
theorem rule_690be2bd64f6_10 (xs : List Item) :
    check_690be2bd64f6_10 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_690be2bd64f6_10 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_690be2bd64f6_10 (List.replicate 3 .no) = .clear := by decide
example : check_690be2bd64f6_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_690be2bd64f6_10 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第十四条　业主委员会依照有关法律、法规的规定和业主大会的授权，履行下列职责：
（一）执行业主大会的决议、决定，维护业主合法权益；
（二）召集并主持业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（三）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（四）监督物业服务区域内物业共用部位、共用设施设备的使用；
（五）监督住宅专项维修资金的使用，按照业主大会的决定组织维修资金的归集、补交和续交；
（六）定期向业主通报工作情况，每季度向业主公布业主共有部分的经营与收益、住宅专项维修资金的筹集使用、经费开支等信息；
（七）及时了解业主、物业使用人的意见和建议，督促业主按时支付物业服务费，监督和协助物业服务人履行物业服务合同；
（八）督促业主配合或者执行各级人民政府依法实施的应急处置措施和其他管理措施；
（九）协调解决因物业使用、维护和管理产生的纠纷；
（十）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（十一）业主大会赋予的其他职责。
分项义务 · 「业主委员会依照有关法律、法规的规定和业主大会的授权，履行下列职责：」
-/
def check_690be2bd64f6_14 := review .obligation 11
theorem rule_690be2bd64f6_14 (xs : List Item) :
    check_690be2bd64f6_14 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_690be2bd64f6_14 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_690be2bd64f6_14 (List.replicate 11 .yes) = .clear := by decide
example : check_690be2bd64f6_14 (List.replicate 11 .unknown) = .pending := by decide
example : check_690be2bd64f6_14 (List.replicate 10 .no) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第十五条　业主委员会成员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业管理活动中形成的文件资料；
（三）拒绝、拖延提供物业管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）未经业主大会决定，擅自与物业服务人签订、修改物业服务合同；
（六）擅自将业主共有财产出售、出租、出借给他人或者设定担保等侵害业主共有财产权利；
（七）与物业服务人存在可能影响其公正履行职责的经济往来或者利益交换；
（八）出售、泄露或者非法提供、使用业主、物业使用人信息；
（九）侵害业主合法权益的其他行为。
业主委员会成员有前款规定行为之一的，由业主大会或者业主委员会根据业主大会的授权，决定是否终止其成员资格。
分项禁止 · 「业主委员会成员不得实施下列行为：」
-/
def check_690be2bd64f6_15 := review .prohibition 9
theorem rule_690be2bd64f6_15 (xs : List Item) :
    check_690be2bd64f6_15 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_690be2bd64f6_15 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_690be2bd64f6_15 (List.replicate 9 .no) = .clear := by decide
example : check_690be2bd64f6_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_690be2bd64f6_15 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第二十五条　物业服务人提供物业服务应当遵守下列规定：
（一）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（二）接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务；
（三）协助有关部门提供社区服务，开展社区文化活动；
（四）及时向街道办事处、乡镇人民政府和业主委员会告知更换物业项目负责人情况；
（五）对业主违反管理规约的行为进行劝阻和制止，并及时报告业主委员会；
（六）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
（七）配合街道办事处、乡镇人民政府、有关部门和居民委员会、村民委员会做好物业管理相关工作；
（八）法律、法规的其他有关规定。
分项义务 · 「物业服务人提供物业服务应当遵守下列规定：」
-/
def check_690be2bd64f6_25 := review .obligation 8
theorem rule_690be2bd64f6_25 (xs : List Item) :
    check_690be2bd64f6_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_690be2bd64f6_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_690be2bd64f6_25 (List.replicate 8 .yes) = .clear := by decide
example : check_690be2bd64f6_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_690be2bd64f6_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第三十一条　物业服务区域内不得实施下列行为：
（一）违法搭建建（构）筑物、障碍物或者挖掘地下空间；
（二）侵占绿地，毁坏绿化植物和绿化设施；
（三）侵占、损坏楼道等共用部位、共用设施设备；
（四）破坏或者擅自改变建（构）筑物外立面造型；
（五）未按照规定分类投放生活垃圾；
（六）将阳台或者没有防水要求的房间改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（七）损坏、擅自拆改建（构）筑物承重结构、主体结构；
（八）占用、堵塞、封闭消防车通道、疏散通道、安全出口；
（九）从建（构）筑物中向外抛掷物品；
（十）违反规定饲养动物；
（十一）产生超过规定标准的噪声干扰他人正常生活；
（十二）违反规定出租房屋；
（十三）法律、法规和临时管理规约、管理规约禁止的其他行为。
业主大会或者业主委员会发现有前款规定行为的，有权依照法律、法规以及管理规约，请求行为人停止侵害、排除妨碍、消除危险、恢复原状、赔偿损失；物业服务人发现有前款规定行为的，应当及时采取合理措施制止、向有关部门报告并协助处理。
分项禁止 · 「物业服务区域内不得实施下列行为：」
-/
def check_690be2bd64f6_31 := review .prohibition 13
theorem rule_690be2bd64f6_31 (xs : List Item) :
    check_690be2bd64f6_31 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_690be2bd64f6_31 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_690be2bd64f6_31 (List.replicate 13 .no) = .clear := by decide
example : check_690be2bd64f6_31 (List.replicate 13 .unknown) = .pending := by decide
example : check_690be2bd64f6_31 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第三十五条　物业服务区域内有下列情形之一的，可以应急使用住宅专项维修资金：
（一）屋面、外墙防水严重损坏的；
（二）电梯发生故障影响正常使用，需要立即维修的；
（三）消防设施存在严重故障，需要立即维修的；
（四）建筑外立面装饰和公共构件严重脱落松动的；
（五）玻璃幕墙炸裂的；
（六）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（七）地下车库以及其他地下公共空间雨水倒灌的；
（八）其他危及人身安全、房屋使用安全和公共安全的紧急情况，需要实施应急维修、更新和改造的。
出现需应急维修情形时，物业服务人或者相关业主应当立即报告业主委员会。业主委员会在街道办事处、乡镇人民政府的指导和监督下，对应急维修情形进行查验确认后，直接申请使用住宅专项维修资金。
应急维修工程竣工验收后，应当将使用维修资金总额，维修、更新、改造方案，工程决算报告、验收合格证明以及业主分摊情况等在物业服务区域内显著位置公示。
列举情形之一 · 「物业服务区域内有下列情形之一的，可以应急使用住宅专项维修资金：」
-/
def check_690be2bd64f6_35 := review .alternative 8
theorem rule_690be2bd64f6_35 (xs : List Item) :
    check_690be2bd64f6_35 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_690be2bd64f6_35 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_690be2bd64f6_35 (List.replicate 8 .no) = .clear := by decide
example : check_690be2bd64f6_35 (List.replicate 8 .unknown) = .pending := by decide
example : check_690be2bd64f6_35 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第三十六条　市人民政府住房城乡建设部门负责本市行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）制定物业管理相关政策，指导和监督县（区）人民政府住房城乡建设部门开展物业管理活动的监督管理工作；
（二）指导和监督住宅专项维修资金的归集、管理和使用；
（三）制定前期物业服务标准、服务质量评价办法，负责智慧物业管理服务平台的建设和管理；
（四）制定临时管理规约、管理规约、业主大会议事规则、前期物业服务合同等示范文本；
（五）指导物业管理行业协会制定和实施自律性规范；
（六）监督开发建设、房屋销售、供水、供气、供热、工程质量、房屋租赁、消防设计验收等方面规定的执行情况；
（七）法律、法规规定的其他监督管理职责。
分项义务 · 「市人民政府住房城乡建设部门负责本市行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_690be2bd64f6_36 := review .obligation 7
theorem rule_690be2bd64f6_36 (xs : List Item) :
    check_690be2bd64f6_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_690be2bd64f6_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_690be2bd64f6_36 (List.replicate 7 .yes) = .clear := by decide
example : check_690be2bd64f6_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_690be2bd64f6_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第三十七条　县（区）人民政府住房城乡建设部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）负责物业服务区域划分登记、业主委员会备案和物业服务合同备案；
（二）负责物业管理项目招投标管理和住宅专项维修资金使用监督；
（三）指导和监督物业承接查验活动；
（四）开展物业服务人信用等级评价，定期对信用等级情况进行公示；
（五）指导街道办事处、乡镇人民政府开展物业管理有关工作；
（六）法律、法规规定的其他监督管理职责。
分项义务 · 「县（区）人民政府住房城乡建设部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_690be2bd64f6_37 := review .obligation 6
theorem rule_690be2bd64f6_37 (xs : List Item) :
    check_690be2bd64f6_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_690be2bd64f6_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_690be2bd64f6_37 (List.replicate 6 .yes) = .clear := by decide
example : check_690be2bd64f6_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_690be2bd64f6_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文
第三十九条　街道办事处、乡镇人民政府统筹、协调本辖区内物业管理活动，履行下列职责：
（一）组织和指导业主大会成立、业主委员会换届选举和物业管理委员会组建工作，做好业主委员会备案有关工作；
（二）指导和监督业主大会、业主委员会依法履行职责；
（三）组织确定前期物业服务等级；
（四）指导和监督物业承接查验活动和物业管理项目的交接；
（五）组织开展物业服务质量评价；
（六）定期组织物业服务区域隐患排查，督促问题整改；
（七）协调处理物业管理中的重要问题和事项；
（八）与物业管理有关的其他职责。
居民委员会、村民委员会协助街道办事处、乡镇人民政府开展与物业管理有关的工作，负责指导和监督业主大会、业主委员会依法开展业主自治管理。
分项义务 · 「街道办事处、乡镇人民政府统筹、协调本辖区内物业管理活动，履行下列职责：」
-/
def check_690be2bd64f6_39 := review .obligation 8
theorem rule_690be2bd64f6_39 (xs : List Item) :
    check_690be2bd64f6_39 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_690be2bd64f6_39 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_690be2bd64f6_39 (List.replicate 8 .yes) = .clear := by decide
example : check_690be2bd64f6_39 (List.replicate 8 .unknown) = .pending := by decide
example : check_690be2bd64f6_39 (List.replicate 7 .no) = .wrongCount := by decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文
第二条　本市行政区域内的电力规划建设、供应使用、设施保护及其相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的电力规划建设、供应使用、设施保护及其相关监督管理活动，适用本条例。」
-/
def domain_a47a0798b4f2_2 : Domain := ⟨"山东省", "临沂市", "的电力规划建设、供应使用、设施保护及其相关监督管理活动", false⟩
def check_a47a0798b4f2_2 := route domain_a47a0798b4f2_2
theorem rule_a47a0798b4f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a47a0798b4f2_2 p c fact other = .included ↔ territory domain_a47a0798b4f2_2 p c ∧
    fact domain_a47a0798b4f2_2.subject = .yes ∧ (domain_a47a0798b4f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a47a0798b4f2_2 p c fact other
example : check_a47a0798b4f2_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_a47a0798b4f2_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a47a0798b4f2_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文
第三十条　在发供电系统正常情况下，供电企业应当连续向用户供应电力。
有下列情形之一的，供电企业可以依法中断供电：
（一）火灾、水灾等灾害发生后，灾害现场总指挥根据救灾需要，作出截断电力输送、限制用电决定的；
（二）存在重大事故隐患的生产经营单位对依法作出停产停业、停止施工、停止使用相关设施或者设备的决定拒不执行，有发生生产安全事故的现实危险，负有安全生产监督管理职责的部门通知停止供电的；
（三）用户窃电的；
（四）在电力设施保护区内违法作业，经供电企业通知后仍不改正的；
（五）用户接入电网的用电设备影响电网供电质量或者对电网的安全运行构成干扰、妨碍的；
（六）其他严重影响电力安全和公共安全，确需中断供电的情形。
供电企业中断供电前，应当按照规定事先通知用户。供用电双方应当采取安全措施，防止对人身和财产造成损害。引起中断供电的原因消除后，供电企业应当在二十四小时内恢复供电。
列举情形之一 · 「有下列情形之一的，供电企业可以依法中断供电：」
-/
def check_a47a0798b4f2_30 := review .alternative 6
theorem rule_a47a0798b4f2_30 (xs : List Item) :
    check_a47a0798b4f2_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_a47a0798b4f2_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_a47a0798b4f2_30 (List.replicate 6 .no) = .clear := by decide
example : check_a47a0798b4f2_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_a47a0798b4f2_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文
第三十五条　任何单位和个人应当严格遵守法律、法规关于电力设施保护的规定，并不得实施下列危害电力设施的行为：
（一）在发电厂、变电站围墙外缘三百米范围内，放风筝或者其他空中漂移物；
（二）在电力设施巡视检修专用通道内堆放杂物、堆晒谷物、停放车辆，或者在电缆竖井、电缆沟道中堆放杂物、易燃物、易爆物，倾倒垃圾；
（三）围建、侵占线路杆塔、环网柜、配电站（所）等电力设施；
（四）阻塞或者损坏变电站、配电室防汛排涝设施；
（五）损坏、涂改、遮挡、擅自移动用电信息采集与控制装置、电力设施标志、在线监测装置；
（六）排放导电性粉尘、腐蚀性气体等可能造成电力设施损害；
（七）其他危害电力设施的行为。
分项禁止 · 「任何单位和个人应当严格遵守法律、法规关于电力设施保护的规定，并不得实施下列危害电力设施的行为：」
-/
def check_a47a0798b4f2_35 := review .prohibition 7
theorem rule_a47a0798b4f2_35 (xs : List Item) :
    check_a47a0798b4f2_35 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_a47a0798b4f2_35 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_a47a0798b4f2_35 (List.replicate 7 .no) = .clear := by decide
example : check_a47a0798b4f2_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_a47a0798b4f2_35 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第十七条　电梯使用单位应当履行下列义务：
（一）依法设置电梯安全管理机构或者配备电梯安全管理人员，并进行必要的安全教育和技能培训；
（二）妥善保管电梯安全技术档案资料；
（三）在电梯显著位置张贴有效的特种设备使用标志、安全注意事项、应急救援标识；
（四）保持电梯紧急照明装置有效运行，紧急报警装置二十四小时有效应答，应急救援通道畅通；
（五）确保已安装的电梯应急救援备用电源、电梯机房环境温度控制设施设备、监控系统、电梯阻车系统等有效运行；
（六）委托具有相应资质的单位对电梯进行维护保养，对电梯维护保养质量进行监督；
（七）对公众聚集场所使用的电梯和使用年限超过十五年的电梯，根据日常运行的实际状况，与维护保养单位约定增加维护保养频次和维护保养项目；
（八）制定电梯应急专项预案，定期组织应急救援演练，在发生电梯困人故障时，立即启动预案，通知电梯维护保养单位实施救援；
（九）开展电梯隐患排查，消除事故隐患；
（十）保持电梯机房、井道、底坑干燥、无渗水；
（十一）装修电梯轿厢不得使用易燃、易碎、有毒、有害等材料，不得影响电梯安全性能；
（十二）对运载易造成电梯损坏的装修材料、装修垃圾和家具电器等物品的，采取有效的安全防护措施或者安排人员进行现场管理；
（十三）对电梯使用情况进行日常巡查，引导和监督乘客正确使用电梯；
（十四）按照规定管理和使用电梯机房钥匙、电梯层门钥匙；
（十五）停止使用电梯的，在显著位置设置停用标志，落实必要的防护措施；
（十六）法律、法规规定的其他义务。
分项义务 · 「电梯使用单位应当履行下列义务：」
-/
def check_43edd8188fe4_17 := review .obligation 16
theorem rule_43edd8188fe4_17 (xs : List Item) :
    check_43edd8188fe4_17 xs = .unmet ↔ xs.length = 16 ∧ Item.no ∈ xs :=
  finding_iff .obligation 16 xs
example : check_43edd8188fe4_17 (.no :: List.replicate 15 .unknown) = .unmet := by decide
example : check_43edd8188fe4_17 (List.replicate 16 .yes) = .clear := by decide
example : check_43edd8188fe4_17 (List.replicate 16 .unknown) = .pending := by decide
example : check_43edd8188fe4_17 (List.replicate 15 .no) = .wrongCount := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第二十条　电梯乘用人应当文明、安全使用电梯，遵守电梯安全注意事项和警示标志的要求，不得实施下列行为：
（一）乘用明示处于停止使用状态的电梯；
（二）超过电梯额定载重量使用电梯；
（三）强行开启电梯层门、轿厢门或者阻挡关闭电梯门；
（四）拆除、损坏电梯零部件、附属设施或者标识、标志；
（五）携带易燃、易爆、腐蚀性强的危险物品或者其他可能影响电梯安全的物品；
（六）用乘客电梯运载电动自行车、电动摩托车或者其蓄电池；
（七）倚靠电梯门或者扶梯扶手；
（八）在电梯轿厢内蹦跳、打闹、吸烟、使用明火；
（九）在运行的自动扶梯、自动人行道上攀爬、逆行，或者在出入口滞留；
（十）未采取安全防护措施、防洒漏措施运送装修材料、装修垃圾和家具电器等物品；
（十一）携带犬只乘坐电梯时不遵守养犬管理规定；
（十二）法律、法规规定的其他危及电梯安全运行或者人身安全的行为。
监护人应当履行对被监护人文明、安全使用电梯的监护职责。
发现乘用人违反第一款规定的，其他乘用人有权进行劝阻；电梯使用单位应当予以劝阻，不听劝阻的，应当报告有关部门依法处理。
分项禁止 · 「电梯乘用人应当文明、安全使用电梯，遵守电梯安全注意事项和警示标志的要求，不得实施下列行为：」
-/
def check_43edd8188fe4_20 := review .prohibition 12
theorem rule_43edd8188fe4_20 (xs : List Item) :
    check_43edd8188fe4_20 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_43edd8188fe4_20 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_43edd8188fe4_20 (List.replicate 12 .no) = .clear := by decide
example : check_43edd8188fe4_20 (List.replicate 12 .unknown) = .pending := by decide
example : check_43edd8188fe4_20 (List.replicate 11 .yes) = .wrongCount := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第二十一条　电梯维护保养单位应当履行下列义务：
（一）对维护保养人员进行安全教育和技能提升培训；
（二）按照安全技术规范和维护保养计划要求开展维护保养，不得以紧急维修代替日常维护保养；
（三）维护保养现场应当采取必要的安全防护措施，并设置警示标志；
（四）更换的电梯零部件应当具有产品质量合格证明，新安装或者更换的主要部件、安全保护装置应当同时具有型式试验证书；
（五）实行二十四小时值班制度，发现电梯故障或者接到故障通知后，应当及时排除故障；
（六）建立应急救援和故障处置等记录台账；
（七）质量检验（查）人员或者管理人员应当对电梯的维保质量进行不定期检查，并进行记录；
（八）法律、法规以及安全技术规范规定的其他义务。
住宅小区的业主有权对电梯维护保养单位的维护保养工作进行全过程监督。
分项义务 · 「电梯维护保养单位应当履行下列义务：」
-/
def check_43edd8188fe4_21 := review .obligation 8
theorem rule_43edd8188fe4_21 (xs : List Item) :
    check_43edd8188fe4_21 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_43edd8188fe4_21 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_43edd8188fe4_21 (List.replicate 8 .yes) = .clear := by decide
example : check_43edd8188fe4_21 (List.replicate 8 .unknown) = .pending := by decide
example : check_43edd8188fe4_21 (List.replicate 7 .no) = .wrongCount := by decide

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文
第二十五条　有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构对电梯进行安全评估，并根据评估结论确定继续使用或者进行修理、改造、更新：
（一）因故障导致人员死亡或者严重人身伤害的；
（二）因受水灾、火灾、地震、雷击等灾害影响电梯安全运行的；
（三）电梯故障率高、影响正常使用的；
（四）电梯使用年限超过十五年的；
（五）其他需要进行安全评估的。
经业主依法共同决定对住宅电梯进行安全评估的，应当委托电梯检验、检测机构进行安全评估。
受委托的电梯检验、检测机构应当对评估结论的真实性、准确性负责。
电梯使用单位应当将安全评估结论张贴在电梯轿厢内或者出入口处的显著位置。
列举情形之一 · 「有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构对电梯进行安全评估，并根据评估结论确定继续使用或者进行修理、改造、更新：」
-/
def check_43edd8188fe4_25 := review .alternative 5
theorem rule_43edd8188fe4_25 (xs : List Item) :
    check_43edd8188fe4_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_43edd8188fe4_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_43edd8188fe4_25 (List.replicate 5 .no) = .clear := by decide
example : check_43edd8188fe4_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_43edd8188fe4_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文
第二十二条　保护责任人应当履行下列责任：
（一）进行日常保养、修缮；
（二）落实安全防护措施，及时消除自然、人为因素引起的安全隐患；
（三）发生突发事件造成或者可能造成红色文化物质资源重大损失时，立即采取相应的保护措施并向市、县（区）人民政府文化和旅游主管部门报告；
（四）发现破坏红色文化物质资源行为的，及时制止并向有关部门报告；
（五）配合有关部门进行日常检查和宣传教育；
（六）法律、法规规定的其他保护责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_8f262eb76525_22 := review .obligation 6
theorem rule_8f262eb76525_22 (xs : List Item) :
    check_8f262eb76525_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8f262eb76525_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8f262eb76525_22 (List.replicate 6 .yes) = .clear := by decide
example : check_8f262eb76525_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_8f262eb76525_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文
第二条　本市行政区域内美丽乡村的规划、建设、管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内美丽乡村的规划、建设、管理及其相关活动，适用本条例。」
-/
def domain_43f16a4da418_2 : Domain := ⟨"山东省", "临沂市", "美丽乡村的规划、建设、管理及其相关活动", false⟩
def check_43f16a4da418_2 := route domain_43f16a4da418_2
theorem rule_43f16a4da418_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_43f16a4da418_2 p c fact other = .included ↔ territory domain_43f16a4da418_2 p c ∧
    fact domain_43f16a4da418_2.subject = .yes ∧ (domain_43f16a4da418_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_43f16a4da418_2 p c fact other
example : check_43f16a4da418_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_43f16a4da418_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_43f16a4da418_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文
第十一条　蒙山风景名胜区总体规划应当包括下列内容：
（一）界定蒙山风景名胜区和核心景区的范围边界，根据需要划定外围保护地带；
（二）明确风景名胜资源的类型和特色，评价资源价值和等级；
（三）确定生态资源保护措施、重大建设项目布局、开发利用强度；
（四）划定蒙山风景名胜区的功能结构和空间布局；
（五）明确禁止开发和限制开发的范围；
（六）核定蒙山风景名胜区的游客容量；
（七）风景游赏、基础设施、居民点协调等专项规划。
蒙山风景名胜区总体规划应当确定需要编制详细规划的区域，提出详细规划编制应当执行的重要控制指标或者要求。
分项义务 · 「蒙山风景名胜区总体规划应当包括下列内容：」
-/
def check_211ac0401dbe_11 := review .obligation 7
theorem rule_211ac0401dbe_11 (xs : List Item) :
    check_211ac0401dbe_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_211ac0401dbe_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_211ac0401dbe_11 (List.replicate 7 .yes) = .clear := by decide
example : check_211ac0401dbe_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_211ac0401dbe_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护以及有关管理活动。
本条例所称饮用水水源地是指提供城乡居民生活以及公共服务用水的取水水域和密切相关的陆域。
饮用水水源地根据供水规模分为集中式饮用水水源地和分散式饮用水水源地。集中式饮用水水源地，是指通过输配水管网集中提供饮用水，且供水人口在一千人以上的在用、备用和规划水源地。分散式饮用水水源地，是指供水人口不足一千人的在用、备用和规划水源地。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护以及有关管理活动。」
-/
def domain_24b216551924_2 : Domain := ⟨"山东省", "临沂市", "饮用水水源地的保护以及有关管理活动", false⟩
def check_24b216551924_2 := route domain_24b216551924_2
theorem rule_24b216551924_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_24b216551924_2 p c fact other = .included ↔ territory domain_24b216551924_2 p c ∧
    fact domain_24b216551924_2.subject = .yes ∧ (domain_24b216551924_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_24b216551924_2 p c fact other
example : check_24b216551924_2 "山东省" "临沂市" (fun _ => .yes) .no = .included := by decide
example : check_24b216551924_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_24b216551924_2 "山东省" "临沂市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文
第十四条　饮用水水源二级保护区内，除禁止本条例第十三条规定的行为以外，禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）建设工业固体废物集中贮存、处置设施、场所或者生活垃圾填埋场；
（四）设立装卸垃圾、粪便、油类和有毒物品的码头；
（五）围垦河道、滩地，在水库、河道等采石、采砂、取土、弃置砂石；
（六）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（七）从事围网、网箱养殖活动，建设畜禽养殖场、养殖小区或者从事有污染物排放的集中式畜禽养殖活动；
（八）法律、法规规定的其他禁止行为。
饮用水水源二级保护区内已建成的排放污染物的建设项目和原有排污口，由市、县（区）人民政府责令拆除或者关闭。
在饮用水水源二级保护区内从事旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
饮用水水源二级保护区内的城乡生活污水应当经集中收集处理后引到保护区外或者保护区下游排放。
分项禁止 · 「饮用水水源二级保护区内，除禁止本条例第十三条规定的行为以外，禁止下列行为：」
-/
def check_24b216551924_14 := review .prohibition 8
theorem rule_24b216551924_14 (xs : List Item) :
    check_24b216551924_14 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_24b216551924_14 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_24b216551924_14 (List.replicate 8 .no) = .clear := by decide
example : check_24b216551924_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_24b216551924_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文
第十五条　饮用水水源一级保护区内，除禁止本条例第十三条、第十四条规定的行为以外，禁止下列行为：
（一）新建、改建、扩建与供水设施和水源保护无关的建设项目；
（二）堆置和存放工业废渣、城乡垃圾、粪便或者其他废弃物；
（三）设置与供水需要无关的码头；
（四）从事畜禽养殖活动；
（五）新增农业种植和经济林；
（六）从事餐饮、旅游、游泳、垂钓、水上训练、露营、影视拍摄或者其他可能污染饮用水水体的活动；
（七）法律、法规规定的其他禁止行为。
饮用水水源一级保护区内已建成的与供水设施和水源保护无关的建设项目，由市、县（区）人民政府责令拆除或者关闭。
对饮用水水源一级保护区内的居民，市、县（区）人民政府应当根据饮用水水源地保护需要，有计划地实施搬迁，妥善安置，并依法给予补偿。
分项禁止 · 「饮用水水源一级保护区内，除禁止本条例第十三条、第十四条规定的行为以外，禁止下列行为：」
-/
def check_24b216551924_15 := review .prohibition 7
theorem rule_24b216551924_15 (xs : List Item) :
    check_24b216551924_15 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_24b216551924_15 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_24b216551924_15 (List.replicate 7 .no) = .clear := by decide
example : check_24b216551924_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_24b216551924_15 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
