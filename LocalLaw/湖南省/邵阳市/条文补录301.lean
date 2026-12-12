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

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文
第二条　本规定适用于本市行政区域内乡村公路的管理、养护及其相关活动。
本规定所称乡村公路，是指经省人民政府划定的乡道和村道，由县（市、区）人民政府划定作为乡道和村道进行管理养护的其他公路（以下简称其他乡村公路），以及其桥梁、隧道和渡口。
地域和事项 · 「本规定适用于本市行政区域内乡村公路的管理、养护及其相关活动。」
-/
def domain_193bcf9ccfb6_2 : Domain := ⟨"湖南省", "邵阳市", "乡村公路的管理、养护及其相关活动", false⟩
def check_193bcf9ccfb6_2 := route domain_193bcf9ccfb6_2
theorem rule_193bcf9ccfb6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_193bcf9ccfb6_2 p c fact other = .included ↔ territory domain_193bcf9ccfb6_2 p c ∧
    fact domain_193bcf9ccfb6_2.subject = .yes ∧ (domain_193bcf9ccfb6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_193bcf9ccfb6_2 p c fact other
example : check_193bcf9ccfb6_2 "湖南省" "邵阳市" (fun _ => .yes) .no = .included := by decide
example : check_193bcf9ccfb6_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_193bcf9ccfb6_2 "湖南省" "邵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文
第二条　本市行政区域内传统村落的保护、修缮和利用，适用本规定。
本规定所称传统村落，是指形成较早，拥有较为丰富的物质形态和非物质形态文化遗产，具有较高的历史、文化、科学、艺术、经济、社会价值，列入中国传统村落名录的村落。
地域和事项 · 「本市行政区域内传统村落的保护、修缮和利用，适用本规定。」
-/
def domain_01c33a4a831a_2 : Domain := ⟨"湖南省", "邵阳市", "传统村落的保护、修缮和利用", false⟩
def check_01c33a4a831a_2 := route domain_01c33a4a831a_2
theorem rule_01c33a4a831a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_01c33a4a831a_2 p c fact other = .included ↔ territory domain_01c33a4a831a_2 p c ∧
    fact domain_01c33a4a831a_2.subject = .yes ∧ (domain_01c33a4a831a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_01c33a4a831a_2 p c fact other
example : check_01c33a4a831a_2 "湖南省" "邵阳市" (fun _ => .yes) .no = .included := by decide
example : check_01c33a4a831a_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_01c33a4a831a_2 "湖南省" "邵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第六条　管理机构应当履行下列职责：
（一）建立健全城市公园、广场管理制度；
（二）制定突发事件应急预案和防灾避险预案；
（三）负责安全管理、卫生保洁、园林绿化、动植物保护、游览秩序维护；
（四）管理维护城市公园、广场内游憩、服务、公用、健身、文化等设施和景观；
（五）管理和规范城市公园、广场内游憩、健身、文化娱乐及商业配套服务等活动；
（六）建立健全城市公园、广场档案，并予以妥善保存；
（七）鼓励、支持并引导社会组织和个人参与城市公园、广场管理服务活动；
（八）法律法规规定的其他职责。
分项义务 · 「管理机构应当履行下列职责：」
-/
def check_fce4dcc2ca80_6 := review .obligation 8
theorem rule_fce4dcc2ca80_6 (xs : List Item) :
    check_fce4dcc2ca80_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_fce4dcc2ca80_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_fce4dcc2ca80_6 (List.replicate 8 .yes) = .clear := by decide
example : check_fce4dcc2ca80_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_fce4dcc2ca80_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第七条　城市公园、广场的卫生保洁、景观管理应当符合下列要求：
（一）植被品种适生、形态美观、养护精细；
（二）建（构）筑物以及城市公园、广场内各类设施、标识标牌外观完好，符合技术规范，损毁、缺失的设施得到及时更换或者修复；
（三）古树名木及其后备资源、文物古迹、寺庙道观、历史建筑保护完好；
（四）环境卫生整洁，符合国家卫生城市标准，无暴露垃圾、污物、痰迹及烟头等杂物；
（五）湖泊、水池等景观水体水面整洁，水质符合国家有关景观水域的地表水环境质量标准。
分项义务 · 「城市公园、广场的卫生保洁、景观管理应当符合下列要求：」
-/
def check_fce4dcc2ca80_7 := review .obligation 5
theorem rule_fce4dcc2ca80_7 (xs : List Item) :
    check_fce4dcc2ca80_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fce4dcc2ca80_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fce4dcc2ca80_7 (List.replicate 5 .yes) = .clear := by decide
example : check_fce4dcc2ca80_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_fce4dcc2ca80_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文
第八条　城市公园、广场的安全管理应当符合下列要求：
（一）游乐设施定期维护保养，确保安全运行；
（二）危险区域应当有安全警示标识和防护措施，健身、游乐等设施应当有安全警示标识；
（三）定期组织突发事件应急演练，发生突发事件时，按照应急预案采取应急措施，并向有关行政主管部门报告；
（四）保障无障碍设施及通道完好、通畅；
（五）科学合理设置视频监控和照明、广播设施。
分项义务 · 「城市公园、广场的安全管理应当符合下列要求：」
-/
def check_fce4dcc2ca80_8 := review .obligation 5
theorem rule_fce4dcc2ca80_8 (xs : List Item) :
    check_fce4dcc2ca80_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fce4dcc2ca80_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fce4dcc2ca80_8 (List.replicate 5 .yes) = .clear := by decide
example : check_fce4dcc2ca80_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_fce4dcc2ca80_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文
第二条　本条例适用于本市行政区域内大气颗粒物污染防治及其监督管理活动。
本条例所称大气颗粒物污染，是指建设工程施工、建（构）筑物拆除、预拌混凝土和砂浆生产使用、散装流体物料和废弃物的运输堆放、建材加工、工业生产、矿产开采、火力发电、城市保洁、餐饮经营、燃油机动车辆和非道路移动机械尾气排放等，以及裸露地面所产生扬尘、烟尘、粉尘等颗粒物对大气造成的污染。
地域和事项 · 「本条例适用于本市行政区域内大气颗粒物污染防治及其监督管理活动。」
-/
def domain_a75f9036b285_2 : Domain := ⟨"湖南省", "邵阳市", "大气颗粒物污染防治及其监督管理活动", false⟩
def check_a75f9036b285_2 := route domain_a75f9036b285_2
theorem rule_a75f9036b285_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a75f9036b285_2 p c fact other = .included ↔ territory domain_a75f9036b285_2 p c ∧
    fact domain_a75f9036b285_2.subject = .yes ∧ (domain_a75f9036b285_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a75f9036b285_2 p c fact other
example : check_a75f9036b285_2 "湖南省" "邵阳市" (fun _ => .yes) .no = .included := by decide
example : check_a75f9036b285_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a75f9036b285_2 "湖南省" "邵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文
第二条　本规定适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定的其他实行城市化管理区域的小广告发布及其管理等活动。
本规定所称小广告发布，是指通过喷涂、刻画、张贴、悬挂、摆放、散发等方式，利用建（构）筑物、公共设施、公共场所、地面、树木等载体，发布卡片、传单、宣传册、张贴画、宣传实物等图文信息的行为。
地域和事项 · 「本规定适用于本市行政区域内城市建成区以及市、县（市、区）人民政府划定的其他实行城市化管理区域的小广告发布及其管理等活动。」
-/
def domain_e0c8da5680cb_2 : Domain := ⟨"湖南省", "邵阳市", "城市建成区以及市、县（市、区）人民政府划定的其他实行城市化管理区域的小广告发布及其管理等活动", false⟩
def check_e0c8da5680cb_2 := route domain_e0c8da5680cb_2
theorem rule_e0c8da5680cb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0c8da5680cb_2 p c fact other = .included ↔ territory domain_e0c8da5680cb_2 p c ∧
    fact domain_e0c8da5680cb_2.subject = .yes ∧ (domain_e0c8da5680cb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0c8da5680cb_2 p c fact other
example : check_e0c8da5680cb_2 "湖南省" "邵阳市" (fun _ => .yes) .no = .included := by decide
example : check_e0c8da5680cb_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0c8da5680cb_2 "湖南省" "邵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文
第二条　本市行政区域内的文明行为促进活动，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德，维护公序良俗，树立新风正气，体现社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进活动，适用本条例。」
-/
def domain_e495f8387536_2 : Domain := ⟨"湖南省", "邵阳市", "的文明行为促进活动", false⟩
def check_e495f8387536_2 := route domain_e495f8387536_2
theorem rule_e495f8387536_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e495f8387536_2 p c fact other = .included ↔ territory domain_e495f8387536_2 p c ∧
    fact domain_e495f8387536_2.subject = .yes ∧ (domain_e495f8387536_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e495f8387536_2 p c fact other
example : check_e495f8387536_2 "湖南省" "邵阳市" (fun _ => .yes) .no = .included := by decide
example : check_e495f8387536_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e495f8387536_2 "湖南省" "邵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文
第二条　本市行政区域内社区戒毒、社区康复的管理、指导、服务、协调等工作，适用本条例。
本条例所称社区戒毒，是指乡（镇）人民政府、街道办事处根据公安机关的决定，对吸毒成瘾人员依法采取的戒毒措施。
本条例所称社区康复，是指乡（镇）人民政府、街道办事处根据公安机关的决定，对被解除强制隔离戒毒人员依法采取的戒毒康复措施。
地域和事项 · 「本市行政区域内社区戒毒、社区康复的管理、指导、服务、协调等工作，适用本条例。」
-/
def domain_890f385df282_2 : Domain := ⟨"湖南省", "邵阳市", "社区戒毒、社区康复的管理、指导、服务、协调等工作", false⟩
def check_890f385df282_2 := route domain_890f385df282_2
theorem rule_890f385df282_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_890f385df282_2 p c fact other = .included ↔ territory domain_890f385df282_2 p c ∧
    fact domain_890f385df282_2.subject = .yes ∧ (domain_890f385df282_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_890f385df282_2 p c fact other
example : check_890f385df282_2 "湖南省" "邵阳市" (fun _ => .yes) .no = .included := by decide
example : check_890f385df282_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_890f385df282_2 "湖南省" "邵阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《邵阳市社区戒毒社区康复条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6
原文
第四条　乡（镇）人民政府、街道办事处负责本辖区内社区戒毒、社区康复工作，履行下列职责：
（一）建立完善党委领导、政府负责、部门协同、社会参与的社区戒毒社区康复工作机制，组织、协调、指导社区戒毒社区康复工作；
（二）办理社区戒毒社区康复人员接收、报到和变更执行地手续，与社区戒毒社区康复人员签订社区戒毒社区康复协议，并督促其履行协议；
（三）建立和管理社区戒毒社区康复人员档案，如实记录检测结果、治疗进展、心理评估以及日常行为表现；
（四）向公安机关及时报告社区戒毒社区康复人员拒绝接受社区戒毒社区康复、执行期间吸食或者注射毒品以及其他严重违反协议的情况；
（五）对社区戒毒社区康复人员进行风险评估，落实分级分类管理措施；
（六）根据工作需要，与其他乡（镇）人民政府、街道办事处联合开展社区戒毒社区康复工作；
（七）其他依法应当履行的职责。
社区戒毒社区康复工作小组在乡（镇）人民政府、街道办事处的领导下开展工作，具体实施社区戒毒社区康复。
社区戒毒社区康复工作小组的人员由社区戒毒社区康复专职工作人员、社区民警、社区医务人员、社区戒毒社区康复人员的家属、社会工作者以及禁毒志愿者等组成。社区戒毒社区康复人员有女性的，社区戒毒社区康复工作小组中应当有女性工作人员。
分项义务 · 「乡（镇）人民政府、街道办事处负责本辖区内社区戒毒、社区康复工作，履行下列职责：」
-/
def check_890f385df282_4 := review .obligation 7
theorem rule_890f385df282_4 (xs : List Item) :
    check_890f385df282_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_890f385df282_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_890f385df282_4 (List.replicate 7 .yes) = .clear := by decide
example : check_890f385df282_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_890f385df282_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文
第三十条　资江流域水生生物保护区、饮用水水源一级保护区禁止垂钓。资江干流其他区域进行休闲垂钓的，应当遵守下列规定：
（一）不得一人多杆、一线多钩、多线多钩垂钓；
（二）不得使用视频辅助装置、探鱼设备垂钓；
（三）不得使用船艇、排筏等水上漂浮物进行垂钓；
（四）不得使用含有毒有害物质的钓饵、窝料和添加剂以及鱼虾类活体水生生物饵料垂钓。
垂钓人员应当及时清理垂钓活动产生的垃圾、废弃物。
分项义务 · 「资江干流其他区域进行休闲垂钓的，应当遵守下列规定：」
-/
def check_35b2af2797c6_30 := review .obligation 4
theorem rule_35b2af2797c6_30 (xs : List Item) :
    check_35b2af2797c6_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_35b2af2797c6_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_35b2af2797c6_30 (List.replicate 4 .yes) = .clear := by decide
example : check_35b2af2797c6_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_35b2af2797c6_30 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement
