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

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文
第四条　县人民政府应当履行下列职责：
（一）制定并组织实施乡村清洁基础设施建设规划；
（二）统筹配备卫生保洁专用设施设备；
（三）统筹协调、检查考核、督促指导乡（镇）、街道开展乡村清洁工作；
（四）制定保洁员聘用和管理办法，明确保洁员职责，保障保洁员工资待遇；
（五）按照产生者付费原则，建立生活垃圾处理收费制度；
（六）其他与乡村清洁工作有关的事项。
分项义务 · 「县人民政府应当履行下列职责：」
-/
def check_2d3b9e49639d_4 := review .obligation 6
theorem rule_2d3b9e49639d_4 (xs : List Item) :
    check_2d3b9e49639d_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2d3b9e49639d_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2d3b9e49639d_4 (List.replicate 6 .yes) = .clear := by decide
example : check_2d3b9e49639d_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_2d3b9e49639d_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文
第六条　乡（镇）人民政府、街道办事处应当履行下列职责：
（一）协助建设乡村清洁基础设施；
（二）协助配备乡村清洁设施设备，并负责日常维护；
（三）组织开展乡村垃圾的收集处置以及污水的处理工作；
（四）督促指导村（居）民委员会和辖区内有关单位开展乡村清洁活动；
（五）其他与乡村清洁工作有关的事项。
分项义务 · 「乡（镇）人民政府、街道办事处应当履行下列职责：」
-/
def check_2d3b9e49639d_6 := review .obligation 5
theorem rule_2d3b9e49639d_6 (xs : List Item) :
    check_2d3b9e49639d_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2d3b9e49639d_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2d3b9e49639d_6 (List.replicate 5 .yes) = .clear := by decide
example : check_2d3b9e49639d_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_2d3b9e49639d_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文
第二条　本市行政区域内从事城市供热规划、建设、经营、监督管理和用热活动，适用本条例。
本条例所称城市，是指城市规划区及其他实行城市化管理的地区。
实行城市化管理地区的具体范围由市、县（市）区人民政府划定并公布。
地域和事项 · 「本市行政区域内从事城市供热规划、建设、经营、监督管理和用热活动，适用本条例。」
-/
def domain_61d3247671f5_2 : Domain := ⟨"辽宁省", "朝阳市", "从事城市供热规划、建设、经营、监督管理和用热活动", false⟩
def check_61d3247671f5_2 := route domain_61d3247671f5_2
theorem rule_61d3247671f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61d3247671f5_2 p c fact other = .included ↔ territory domain_61d3247671f5_2 p c ∧
    fact domain_61d3247671f5_2.subject = .yes ∧ (domain_61d3247671f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61d3247671f5_2 p c fact other
example : check_61d3247671f5_2 "辽宁省" "朝阳市" (fun _ => .yes) .no = .included := by decide
example : check_61d3247671f5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61d3247671f5_2 "辽宁省" "朝阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朝阳市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943f7ab1384c68
原文
第二十三条　热用户不得有下列行为：
（一）擅自改动室内供热设施，影响供热质量；
（二）擅自安装过水热、放水阀、循环泵；
（三）排放和取用供热设施内的热水和蒸汽；
（四）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（五）擅自扩大供热面积；
（六）阻碍供热单位对供热设施进行改造、维护和管理。
热用户因上述行为造成温度未达标的，应当自行承担责任。
分项禁止 · 「热用户不得有下列行为：」
-/
def check_61d3247671f5_23 := review .prohibition 6
theorem rule_61d3247671f5_23 (xs : List Item) :
    check_61d3247671f5_23 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_61d3247671f5_23 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_61d3247671f5_23 (List.replicate 6 .no) = .clear := by decide
example : check_61d3247671f5_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_61d3247671f5_23 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文
第十九条　房地产开发企业或者代理销售机构销售商品房时有下列行为之一的，由市场监督管理部门依据《中华人民共和国价格法》《价格违法行为行政处罚规定》《关于商品和服务实行明码标价的规定》《禁止价格欺诈行为的规定》等法律、法规和规章实施行政处罚：
（一）未公示商品房预售许可等与商品房价格密切相关的因素的；
（二）未按明码标价规定进行价格公示或者公示不全的；
（三）在标价之外加价或者收取未标明的费用的；
（四）采取价格欺诈手段销售商品房的；
（五）违反价格管理法规规定的其他行为。
列举情形之一 · 「房地产开发企业或者代理销售机构销售商品房时有下列行为之一的，由市场监督管理部门依据《中华人民共和国价格法》《价格违法行为行政处罚规定》《关于商品和服务实行明码标价的规定》《禁止价格欺诈行为的规定》等法律、法规和规章实施行政处罚：」
-/
def check_40da93d32d88_19 := review .alternative 5
theorem rule_40da93d32d88_19 (xs : List Item) :
    check_40da93d32d88_19 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_40da93d32d88_19 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_40da93d32d88_19 (List.replicate 5 .no) = .clear := by decide
example : check_40da93d32d88_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_40da93d32d88_19 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第二十四条　公共停车场经营者应当遵守下列规定：
（一）在停车场入口处显著位置设置统一的机动车停车标志，明示车辆停放、安全防范、消防应急等管理制度；
（二）在停车场出入口设置电子导视牌，适时发布停车场出入口的拥堵预警和场内剩余车位数量信息，提供智能化停车服务；
（三）停车收费实行明码标价，在停车场出入口显著位置设置统一标价牌，标明停放服务收费定价主体、收费标准、计费办法、收费依据和投诉举报电话等；
（四）按规定的标准收费，并出具合法票据；
（五）不得擅自停止经营，确有特殊原因需要停止经营的，应当报经相关停车管理部门同意，并在停止经营十五日前向社会公告；
（六）法律、法规的其他规定。
分项义务 · 「公共停车场经营者应当遵守下列规定：」
-/
def check_5464e99e9e12_24 := review .obligation 6
theorem rule_5464e99e9e12_24 (xs : List Item) :
    check_5464e99e9e12_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5464e99e9e12_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5464e99e9e12_24 (List.replicate 6 .yes) = .clear := by decide
example : check_5464e99e9e12_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_5464e99e9e12_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文
第三十条　在道路停车泊位和公共停车场停放机动车，应当遵守下列规定：
（一）按照指定的方向停放；
（二）在停车泊位线内停放；
（三）不得占用人行道、盲道，依法施划的道路停车泊位除外；
（四）不得擅自占用残疾人无障碍停车位，影响肢体残疾人使用；
（五）不得停放装载易燃、易爆、有毒、有害等危险物品的车辆；
（六）因交通管制、突发事件处置、应急抢险等需要立即驶离的，应当立即驶离；
（七）法律、法规的其他规定。
分项义务 · 「在道路停车泊位和公共停车场停放机动车，应当遵守下列规定：」
-/
def check_5464e99e9e12_30 := review .obligation 7
theorem rule_5464e99e9e12_30 (xs : List Item) :
    check_5464e99e9e12_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_5464e99e9e12_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_5464e99e9e12_30 (List.replicate 7 .yes) = .clear := by decide
example : check_5464e99e9e12_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_5464e99e9e12_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《朝阳市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc2354165ac3
原文
第十六条　设置大型户外广告设施，应当按照本条例的规定办理许可手续。
申请设置大型户外广告设施，应当提交下列材料：
（一）设置申请表；
（二）申请人身份证、营业执照；
（三）设置位置平面图；
（四）电脑合成效果图；
（五）场地、设施产权证明或者使用权证明；
（六）安全承诺书；
（七）法律、法规规定的其他材料。
变更大型户外广告设施设置地点、形式、规格等许可事项的，设置人应当向原许可机关提出申请，经批准后方可变更。
分项义务 · 「申请设置大型户外广告设施，应当提交下列材料：」
-/
def check_7f7d1a29a307_16 := review .obligation 7
theorem rule_7f7d1a29a307_16 (xs : List Item) :
    check_7f7d1a29a307_16 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7f7d1a29a307_16 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7f7d1a29a307_16 (List.replicate 7 .yes) = .clear := by decide
example : check_7f7d1a29a307_16 (List.replicate 7 .unknown) = .pending := by decide
example : check_7f7d1a29a307_16 (List.replicate 6 .no) = .wrongCount := by decide

/- 《朝阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a12edb72ef0
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规，符合社会主义道德要求，体现社会主义文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_7584c1216666_2 : Domain := ⟨"辽宁省", "朝阳市", "文明行为促进工作", false⟩
def check_7584c1216666_2 := route domain_7584c1216666_2
theorem rule_7584c1216666_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7584c1216666_2 p c fact other = .included ↔ territory domain_7584c1216666_2 p c ∧
    fact domain_7584c1216666_2.subject = .yes ∧ (domain_7584c1216666_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7584c1216666_2 p c fact other
example : check_7584c1216666_2 "辽宁省" "朝阳市" (fun _ => .yes) .no = .included := by decide
example : check_7584c1216666_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7584c1216666_2 "辽宁省" "朝阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文
第二条　本条例适用于本市行政区域内的气象灾害防御活动。
本条例所称气象灾害，是指暴雨、暴雪、寒潮、大风（沙尘暴）、台风、低温、高温、干旱、雷电、冰雹、霜冻、冰冻、大雾和霾等造成的灾害。
地域和事项 · 「本条例适用于本市行政区域内的气象灾害防御活动。」
-/
def domain_5f9258328499_2 : Domain := ⟨"辽宁省", "朝阳市", "的气象灾害防御活动", false⟩
def check_5f9258328499_2 := route domain_5f9258328499_2
theorem rule_5f9258328499_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f9258328499_2 p c fact other = .included ↔ territory domain_5f9258328499_2 p c ∧
    fact domain_5f9258328499_2.subject = .yes ∧ (domain_5f9258328499_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f9258328499_2 p c fact other
example : check_5f9258328499_2 "辽宁省" "朝阳市" (fun _ => .yes) .no = .included := by decide
example : check_5f9258328499_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f9258328499_2 "辽宁省" "朝阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文
第十三条　市、县（市）区人民政府应当组织气象主管机构和有关部门，根据本行政区域的气象灾害特点和实际情况，将可能遭受气象灾害影响较大的单位确定为气象灾害防御重点单位，并向社会公布。
气象灾害防御重点单位应当履行下列职责：
（一）明确气象灾害应急管理人员及其工作职责；
（二）制定气象灾害应急预案，定期组织应急演练；
（三）确定气象灾害防御重点部位和关键环节，设置安全警示标志，对重点部位和关键环节开展定期巡查并做好巡查记录，发现问题及时整改；
（四）配备必要的救援装备，并根据需要组建救援抢险队伍；
（五）定期开展气象灾害防御知识培训；
（六）法律、法规规定的其他职责。
气象主管机构应当会同有关部门对气象灾害防御重点单位的防御准备工作进行指导和监督检查。
分项义务 · 「气象灾害防御重点单位应当履行下列职责：」
-/
def check_5f9258328499_13 := review .obligation 6
theorem rule_5f9258328499_13 (xs : List Item) :
    check_5f9258328499_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5f9258328499_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5f9258328499_13 (List.replicate 6 .yes) = .clear := by decide
example : check_5f9258328499_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_5f9258328499_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第二条　本市行政区域内生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量及相关管理活动，适用本条例。」
-/
def domain_56f412c2b1ac_2 : Domain := ⟨"辽宁省", "朝阳市", "生活垃圾分类投放、分类收集、分类运输、分类处理、源头减量及相关管理活动", false⟩
def check_56f412c2b1ac_2 := route domain_56f412c2b1ac_2
theorem rule_56f412c2b1ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_56f412c2b1ac_2 p c fact other = .included ↔ territory domain_56f412c2b1ac_2 p c ∧
    fact domain_56f412c2b1ac_2.subject = .yes ∧ (domain_56f412c2b1ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_56f412c2b1ac_2 p c fact other
example : check_56f412c2b1ac_2 "辽宁省" "朝阳市" (fun _ => .yes) .no = .included := by decide
example : check_56f412c2b1ac_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_56f412c2b1ac_2 "辽宁省" "朝阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第二十二条　生活垃圾分类管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放日常管理制度，在显著位置公示管理制度以及分类标准、投放指南等；
（二）按照环境卫生主管部门制定的分类收集容器设置规范，合理配置、更新和维护生活垃圾分类收集容器，保持生活垃圾收集容器完好及周边环境整洁；城市住宅区、农村居民点生活垃圾分类收集容器的首次配置，由县（市）区人民政府负责；
（三）在责任区范围内开展生活垃圾分类投放知识宣传，引导相关单位和个人进行生活垃圾分类；
（四）将生活垃圾交由符合规定的单位分类收集、运输；
（五）法律、法规规定的其他职责。
管理责任人按照上述规定履行管理职责的，有关单位和个人应当予以配合。
乡（镇）人民政府、街道办事处应当对所辖区域的管理责任人履行管理责任的情况进行监督。
分项义务 · 「生活垃圾分类管理责任人应当履行下列职责：」
-/
def check_56f412c2b1ac_22 := review .obligation 5
theorem rule_56f412c2b1ac_22 (xs : List Item) :
    check_56f412c2b1ac_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_56f412c2b1ac_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_56f412c2b1ac_22 (List.replicate 5 .yes) = .clear := by decide
example : check_56f412c2b1ac_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_56f412c2b1ac_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第二十五条　从事生活垃圾分类收集、运输的单位，应当遵守下列规定：
（一）按照规定配备相应的收集、运输设备和作业人员，按时分类收集生活垃圾并分类运输至规定的转运站、贮存点或者处理场所；
（二）作业车辆应当具备分类收贮生活垃圾的功能，或者按照生活垃圾类别，配置相应的作业车辆，标示生活垃圾分类标识，保持功能完好、外观整洁；
（三）不得将已经分类投放的生活垃圾混合收集、运输；
（四）可回收物由生活垃圾分类运输单位或者再生资源回收利用单位运输；有害垃圾中属于危险废物的，应当遵守国家有关危险废物转移和运输管理的相关规定；
（五）厨余垃圾和其他垃圾应当每天定时收集；有害垃圾和可回收物应当定期收集或者预约收集；
（六）不得在人行道、绿地、休闲区、园（景）区、河道等公共区域堆放、分拣生活垃圾，不得在收集、运输过程中对生活垃圾进行敞开式压缩、分拣、转运，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（七）对生活垃圾收集设施、场所及时保洁、复位，保持生活垃圾收集设施、场所和周边环境的干净整洁；
（八）国家、省和本市的其他规定。
分项义务 · 「从事生活垃圾分类收集、运输的单位，应当遵守下列规定：」
-/
def check_56f412c2b1ac_25 := review .obligation 8
theorem rule_56f412c2b1ac_25 (xs : List Item) :
    check_56f412c2b1ac_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_56f412c2b1ac_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_56f412c2b1ac_25 (List.replicate 8 .yes) = .clear := by decide
example : check_56f412c2b1ac_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_56f412c2b1ac_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文
第二十七条　从事生活垃圾分类处理的单位，应当遵守下列规定：
（一）按照规定配置处理设施、场所以及相应的管理人员和操作人员；
（二）处理设施、场所应当按照国家规定运行和管理；
（三）按照规定接收并分类处理生活垃圾，处理过程中产生的污水、废气等污染物，应当符合国家、省和本市有关污染物排放标准；
（四）定期进行水、气、噪声、土壤等环境影响监测，对废水、废气、废渣、噪声以及周边土壤污染等进行处理，并按照规定进行环境修复，防止污染周边环境；
（五）生活垃圾处理单位应当按照国家规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时向社会公开；监测设备应当与所在地住房和城乡建设、生态环境主管部门的监控设备联网；
（六）国家、省和本市的其他规定。
分项义务 · 「从事生活垃圾分类处理的单位，应当遵守下列规定：」
-/
def check_56f412c2b1ac_27 := review .obligation 6
theorem rule_56f412c2b1ac_27 (xs : List Item) :
    check_56f412c2b1ac_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_56f412c2b1ac_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_56f412c2b1ac_27 (List.replicate 6 .yes) = .clear := by decide
example : check_56f412c2b1ac_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_56f412c2b1ac_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《朝阳市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61ee223629ca
原文
第二条　本条例适用于本市行政区域内的矿山生态修复及其监督管理等活动。
本条例所称矿山生态修复，是指对因矿山开采造成的矿山生态环境破坏，采取植被修复、水土保持和土地复垦等方式进行的治理修复。
本条例所称历史遗留矿山，是指由于历史原因无法确定修复责任人或者责任人灭失的矿山、因政策性关闭确定由政府修复的矿山。
本条例所称绿色矿山，是指在矿产资源开发全过程中，实施科学有序开采，对矿区及周边生态环境扰动控制在可控制范围内，实现矿区环境生态化、开采方式科学化、资源利用高效化、管理信息数字化和矿区社区和谐化的矿山。
地域和事项 · 「本条例适用于本市行政区域内的矿山生态修复及其监督管理等活动。」
-/
def domain_727bdd820ceb_2 : Domain := ⟨"辽宁省", "朝阳市", "的矿山生态修复及其监督管理等活动", false⟩
def check_727bdd820ceb_2 := route domain_727bdd820ceb_2
theorem rule_727bdd820ceb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_727bdd820ceb_2 p c fact other = .included ↔ territory domain_727bdd820ceb_2 p c ∧
    fact domain_727bdd820ceb_2.subject = .yes ∧ (domain_727bdd820ceb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_727bdd820ceb_2 p c fact other
example : check_727bdd820ceb_2 "辽宁省" "朝阳市" (fun _ => .yes) .no = .included := by decide
example : check_727bdd820ceb_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_727bdd820ceb_2 "辽宁省" "朝阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文
第二条　本市行政区域内社会信用体系建设、社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、社会信用服务行业发展等活动，适用本条例。
地域和事项 · 「本市行政区域内社会信用体系建设、社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、社会信用服务行业发展等活动，适用本条例。」
-/
def domain_a432044acb04_2 : Domain := ⟨"辽宁省", "朝阳市", "社会信用体系建设、社会信用信息管理、守信激励与失信惩戒、信用主体权益保护、社会信用服务行业发展等活动", false⟩
def check_a432044acb04_2 := route domain_a432044acb04_2
theorem rule_a432044acb04_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a432044acb04_2 p c fact other = .included ↔ territory domain_a432044acb04_2 p c ∧
    fact domain_a432044acb04_2.subject = .yes ∧ (domain_a432044acb04_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a432044acb04_2 p c fact other
example : check_a432044acb04_2 "辽宁省" "朝阳市" (fun _ => .yes) .no = .included := by decide
example : check_a432044acb04_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a432044acb04_2 "辽宁省" "朝阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
