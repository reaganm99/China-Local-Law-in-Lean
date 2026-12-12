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

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文
第三十五条　代表有下列情形之一的，暂时停止执行代表职务：
（一）因刑事案件被羁押正在受侦查、起诉、审判的；
（二）被依法判处管制、拘役或者有期徒刑而没有附加剥夺政治权利，正在服刑的。
前款所列情形在代表任期内消失后，恢复其执行代表职务，但代表资格终止者除外。
列举情形之一 · 「代表有下列情形之一的，暂时停止执行代表职务：」
-/
def check_271db2382d6f_35 := review .alternative 2
theorem rule_271db2382d6f_35 (xs : List Item) :
    check_271db2382d6f_35 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_271db2382d6f_35 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_271db2382d6f_35 (List.replicate 2 .no) = .clear := by decide
example : check_271db2382d6f_35 (List.replicate 2 .unknown) = .pending := by decide
example : check_271db2382d6f_35 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文
第二条　本市行政区域内国道、省道、县道、乡道的公路路政管理，适用本条例。
本条例所称公路路政管理，是指为发展公路事业对保护公路、公路用地及公路附属设施等依法实施的行政管理。
地域和事项 · 「本市行政区域内国道、省道、县道、乡道的公路路政管理，适用本条例。」
-/
def domain_36fb88c595ba_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "国道、省道、县道、乡道的公路路政管理", false⟩
def check_36fb88c595ba_2 := route domain_36fb88c595ba_2
theorem rule_36fb88c595ba_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36fb88c595ba_2 p c fact other = .included ↔ territory domain_36fb88c595ba_2 p c ∧
    fact domain_36fb88c595ba_2.subject = .yes ∧ (domain_36fb88c595ba_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36fb88c595ba_2 p c fact other
example : check_36fb88c595ba_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_36fb88c595ba_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36fb88c595ba_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第六条　公安机关是养犬管理工作的主管部门，负责养犬的监督管理工作，并履行下列职责：
（一）办理养犬登记和年检；
（二）建立犬类信息化管理服务系统；
（三）查处违法养犬行为；
（四）负责送交、没收、扣押、收容犬只等收养管理及处置工作；
（五）管理犬只收容场所；
（六）依法受理涉犬治安案件；
（七）法律法规规定的其他职责。
分项义务 · 「公安机关是养犬管理工作的主管部门，负责养犬的监督管理工作，并履行下列职责：」
-/
def check_56534298c201_6 := review .obligation 7
theorem rule_56534298c201_6 (xs : List Item) :
    check_56534298c201_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_56534298c201_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_56534298c201_6 (List.replicate 7 .yes) = .clear := by decide
example : check_56534298c201_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_56534298c201_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文
第八条　在养犬管理工作中，农牧管理部门应当履行下列职责：
（一）负责犬只的免疫管理、检疫；
（二）负责犬只养殖场防疫条件检查；
（三）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预防和控制。
分项义务 · 「在养犬管理工作中，农牧管理部门应当履行下列职责：」
-/
def check_56534298c201_8 := review .obligation 3
theorem rule_56534298c201_8 (xs : List Item) :
    check_56534298c201_8 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_56534298c201_8 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_56534298c201_8 (List.replicate 3 .yes) = .clear := by decide
example : check_56534298c201_8 (List.replicate 3 .unknown) = .pending := by decide
example : check_56534298c201_8 (List.replicate 2 .no) = .wrongCount := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第二条　本条例适用于本市行政区域内再生水利用的规划、建设、管理和经营。
地域和事项 · 「本条例适用于本市行政区域内再生水利用的规划、建设、管理和经营。」
-/
def domain_f939f8f6d0f4_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "再生水利用的规划、建设、管理和经营", false⟩
def check_f939f8f6d0f4_2 := route domain_f939f8f6d0f4_2
theorem rule_f939f8f6d0f4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f939f8f6d0f4_2 p c fact other = .included ↔ territory domain_f939f8f6d0f4_2 p c ∧
    fact domain_f939f8f6d0f4_2.subject = .yes ∧ (domain_f939f8f6d0f4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f939f8f6d0f4_2 p c fact other
example : check_f939f8f6d0f4_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_f939f8f6d0f4_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f939f8f6d0f4_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文
第十九条　再生水经营单位应当履行下列职责：
（一）建立健全各项管理制度，建立相应的应急抢险队伍，配备相应的专业技术人员，落实安全生产管理责任；
（二）加强对再生水利用设施、设备的检测维护管理，建立台账，确保数据信息真实准确，设施、设备运行安全；
（三）按照国家规定的检测规范，做好再生水水质日常检测工作，确保再生水水质符合国家标准；
（四）按照规定向建设单位提供施工现场有关再生水供水管线的信息；
（五）做好其他经营维护管理工作。
分项义务 · 「再生水经营单位应当履行下列职责：」
-/
def check_f939f8f6d0f4_19 := review .obligation 5
theorem rule_f939f8f6d0f4_19 (xs : List Item) :
    check_f939f8f6d0f4_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f939f8f6d0f4_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f939f8f6d0f4_19 (List.replicate 5 .yes) = .clear := by decide
example : check_f939f8f6d0f4_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_f939f8f6d0f4_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文
第二条　本市行政区域内从事博物馆规划、建设、管理、服务、保障等相关活动，适用本条例。
本条例所称博物馆，是指以教育、研究和欣赏为目的，收藏、保护并向公众展示人类活动和自然环境的见证物，经登记管理机关依法登记的非营利组织，包括各类博物馆、纪念馆、展览馆、陈列馆等。
地域和事项 · 「本市行政区域内从事博物馆规划、建设、管理、服务、保障等相关活动，适用本条例。」
-/
def domain_088866b86a31_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "从事博物馆规划、建设、管理、服务、保障等相关活动", false⟩
def check_088866b86a31_2 := route domain_088866b86a31_2
theorem rule_088866b86a31_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_088866b86a31_2 p c fact other = .included ↔ territory domain_088866b86a31_2 p c ∧
    fact domain_088866b86a31_2.subject = .yes ∧ (domain_088866b86a31_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_088866b86a31_2 p c fact other
example : check_088866b86a31_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_088866b86a31_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_088866b86a31_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文
第十五条　控制性详细规划应当包括下列内容：
（一）规划范围内具体地块的建设用地范围和性质；
（二）规划橙线、黄线、绿线、蓝线和紫线等控制线；
（三）各地块的建筑高度、建筑密度、容积率、绿地率等控制指标，以及公共设施配套、出入口方位、停车泊位、建筑后退红线距离等要求；
（四）各地块的建筑体量、体型、色彩等城市设计指导原则；
（五）公共交通场站用地布局、各级道路的红线、断面、交叉口形式及渠化措施、控制点坐标和标高；
（六）市政管线系统和地下空间开发利用具体要求等。
城乡规划主管部门编制控制性详细规划，可以根据本市实际情况，结合规划管理要求确定规划控制单元，组织编制单元规划。
分项义务 · 「控制性详细规划应当包括下列内容：」
-/
def check_24cb41f81f3e_15 := review .obligation 6
theorem rule_24cb41f81f3e_15 (xs : List Item) :
    check_24cb41f81f3e_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_24cb41f81f3e_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_24cb41f81f3e_15 (List.replicate 6 .yes) = .clear := by decide
example : check_24cb41f81f3e_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_24cb41f81f3e_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文
第四十六条　任何单位和个人不得有下列行为：
（一）非法取用或者转供公共供水；
（二）擅自在城市供水管道上直接装泵抽水；
（三）擅自将自建供水设施或者未经批准的补压井与城市供水管网连接；
（四）擅自改变用水类别、范围；
（五）擅自开启消火栓、消防水鹤、绿化、市政等闸阀取水；
（六）擅自绕过结算水表接管取水或者在结算水表前直接装泵取水；
（七）非法拆除、伪造、开启法定计量检定机构加封的结算水表或者设施封印；
（八）非法私装、改装、拆卸、倒装、毁坏结算水表或者干扰结算水表正常计量；
（九）破坏智能水表以及其他影响正常计量的行为。
用水户非法取水的，非法取水时间无法认定的，按照用水户开始营业或者入住时间起算。
分项禁止 · 「任何单位和个人不得有下列行为：」
-/
def check_b3d531296679_46 := review .prohibition 9
theorem rule_b3d531296679_46 (xs : List Item) :
    check_b3d531296679_46 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_b3d531296679_46 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_b3d531296679_46 (List.replicate 9 .no) = .clear := by decide
example : check_b3d531296679_46 (List.replicate 9 .unknown) = .pending := by decide
example : check_b3d531296679_46 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第二十一条　经营者应当遵守下列规定：
(一)采用先进的科学技术和管理方法，合理配置运力，提高运营效率；
(二)使用清洁能源，减少环境污染；
(三)建立安全管理制度，制定应急措施，保证运营安全；
(四)承担社会公益性服务和政府指令性任务；
(五)按照审批的线路、班次、站点和时间组织运营；
(六)按照核定运价标准收费，执行查验票证规定；
(七)执行有关免费乘车规定；
(八)车辆在运行中由于临时故障不能继续运行时，应当安排乘客免费转乘同线路同方向运营车辆或者调派车辆，并及时清障；
(九)不得擅自停业、歇业或者终止运营；
(十)定期向监管部门上报相关运营资料。
分项义务 · 「经营者应当遵守下列规定：」
-/
def check_207b63113ee8_21 := review .obligation 10
theorem rule_207b63113ee8_21 (xs : List Item) :
    check_207b63113ee8_21 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_207b63113ee8_21 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_207b63113ee8_21 (List.replicate 10 .yes) = .clear := by decide
example : check_207b63113ee8_21 (List.replicate 10 .unknown) = .pending := by decide
example : check_207b63113ee8_21 (List.replicate 9 .no) = .wrongCount := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第二十二条　运营车辆应当符合下列要求：
(一)国家机动车行业技术标准；
(二)标明经营者名称，设置头牌、腰牌、尾牌、车辆编号等运营标志；
(三)在车内设置警示标志、线路图、乘车规则、监督电话号码；
(四)设置老、幼、病、残、孕专席；
(五)无人售票车应当使用电子报站设施；
(六)配置消防器材；
(七)保持车厢内外整洁卫生，空调车应当开启通风设备。
分项义务 · 「运营车辆应当符合下列要求：」
-/
def check_207b63113ee8_22 := review .obligation 7
theorem rule_207b63113ee8_22 (xs : List Item) :
    check_207b63113ee8_22 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_207b63113ee8_22 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_207b63113ee8_22 (List.replicate 7 .yes) = .clear := by decide
example : check_207b63113ee8_22 (List.replicate 7 .unknown) = .pending := by decide
example : check_207b63113ee8_22 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第二十四条　城市公共汽车从业人员应当遵守下列规定：
(一)安全行车，文明服务；
(二)按照规定的线路、班次运行，在规定的站点上下乘客，不得越站或者在站点滞留等候乘客；
(三)维护车内秩序，发现车内有危害乘客生命财产安全的行为应当及时报警；
(四)正确及时播报站名，电子报站设施因故障不能使用时，应当进行人工报站；
(五)不得抢客、中途逐客、无正当理由拒载；
(六)客运服务规范的其他规定。
分项义务 · 「城市公共汽车从业人员应当遵守下列规定：」
-/
def check_207b63113ee8_24 := review .obligation 6
theorem rule_207b63113ee8_24 (xs : List Item) :
    check_207b63113ee8_24 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_207b63113ee8_24 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_207b63113ee8_24 (List.replicate 6 .yes) = .clear := by decide
example : check_207b63113ee8_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_207b63113ee8_24 (List.replicate 5 .no) = .wrongCount := by decide

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文
第三十条　任何单位和个人都有保护城市公共汽车客运服务设施的义务，不得有下列行为：
(一)损坏、关闭、拆除城市公共汽车客运服务设施或者移做他用；
(二)覆盖、涂改、污损、毁坏或者迁移、拆除站牌；
(三)其他影响城市公共汽车客运服务设施使用安全的行为。
因城市建设确需拆除、迁移、占用城市公共汽车客运服务设施的，应当按照有关规定予以还建或者补偿。
分项禁止 · 「任何单位和个人都有保护城市公共汽车客运服务设施的义务，不得有下列行为：」
-/
def check_207b63113ee8_30 := review .prohibition 3
theorem rule_207b63113ee8_30 (xs : List Item) :
    check_207b63113ee8_30 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_207b63113ee8_30 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_207b63113ee8_30 (List.replicate 3 .no) = .clear := by decide
example : check_207b63113ee8_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_207b63113ee8_30 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文
第二十一条　有下列情形之一的，抵押权人有权要求处分抵押的房地产：
（一）债务履行期满，抵押权人未受清偿的，债务人又未能与抵押权人达成延期履行协议的；
（二）抵押人死亡，或者被宣告死亡而无人代为履行到期债务的，或者抵押人的合法继承人、受遗赠人拒绝履行到期债务的；
（三）抵押人被依法宣告解散或者破产的；
（四）抵押人违反本条例的有关规定，擅自处分抵押房地产的；
（五）抵押合同约定的其他情况。
抵押权人处分抵押房地产时，应当事先书面通知抵押人；抵押房地产为共有或者出租的，还应当同时书面通知共有人或者承租人；在同等条件下，共有人或者承租人依法享有优先购买权。
列举情形之一 · 「有下列情形之一的，抵押权人有权要求处分抵押的房地产：」
-/
def check_fc7e751185bc_21 := review .alternative 5
theorem rule_fc7e751185bc_21 (xs : List Item) :
    check_fc7e751185bc_21 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_fc7e751185bc_21 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_fc7e751185bc_21 (List.replicate 5 .no) = .clear := by decide
example : check_fc7e751185bc_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_fc7e751185bc_21 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文
第三条　本条例适用于本市行政区域内城市排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，城市内涝防治及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内城市排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，城市内涝防治及其监督管理等活动。」
-/
def domain_8b736f9ce5ff_3 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "城市排水规划，排水与污水处理设施建设、运行、维护，向排水设施排水与污水处理，城市内涝防治及其监督管理等活动", false⟩
def check_8b736f9ce5ff_3 := route domain_8b736f9ce5ff_3
theorem rule_8b736f9ce5ff_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8b736f9ce5ff_3 p c fact other = .included ↔ territory domain_8b736f9ce5ff_3 p c ∧
    fact domain_8b736f9ce5ff_3.subject = .yes ∧ (domain_8b736f9ce5ff_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_8b736f9ce5ff_3 p c fact other
example : check_8b736f9ce5ff_3 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_8b736f9ce5ff_3 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8b736f9ce5ff_3 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文
第十六条　新增排水设施与城市排水管网连接的，应当符合下列规定：
（一）民用建筑物应当设置符合国家规范要求的化粪池；
（二）从事餐饮业的应当设置符合国家规定的隔油设施；
（三）洗车场应当设置符合国家规定的沉淀池；
（四）新增排水设施接口应当增设沉泥井和拦物格栅；
（五）其他特殊行业的排放依据国家有关规定执行。
分项义务 · 「新增排水设施与城市排水管网连接的，应当符合下列规定：」
-/
def check_8b736f9ce5ff_16 := review .obligation 5
theorem rule_8b736f9ce5ff_16 (xs : List Item) :
    check_8b736f9ce5ff_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8b736f9ce5ff_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8b736f9ce5ff_16 (List.replicate 5 .yes) = .clear := by decide
example : check_8b736f9ce5ff_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_8b736f9ce5ff_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文
第二条　本条例适用于本市行政区域内基本菜田的保护工作。
地域和事项 · 「本条例适用于本市行政区域内基本菜田的保护工作。」
-/
def domain_e87c20c9ba9e_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "基本菜田的保护工作", false⟩
def check_e87c20c9ba9e_2 := route domain_e87c20c9ba9e_2
theorem rule_e87c20c9ba9e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e87c20c9ba9e_2 p c fact other = .included ↔ territory domain_e87c20c9ba9e_2 p c ∧
    fact domain_e87c20c9ba9e_2.subject = .yes ∧ (domain_e87c20c9ba9e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e87c20c9ba9e_2 p c fact other
example : check_e87c20c9ba9e_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_e87c20c9ba9e_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e87c20c9ba9e_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_27e40f54ab2c_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "的大气污染防治及其监督管理活动", false⟩
def check_27e40f54ab2c_2 := route domain_27e40f54ab2c_2
theorem rule_27e40f54ab2c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_27e40f54ab2c_2 p c fact other = .included ↔ territory domain_27e40f54ab2c_2 p c ∧
    fact domain_27e40f54ab2c_2.subject = .yes ∧ (domain_27e40f54ab2c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_27e40f54ab2c_2 p c fact other
example : check_27e40f54ab2c_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_27e40f54ab2c_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_27e40f54ab2c_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文
第四条　维护职工合法权益、竭诚服务职工群众是工会的基本职责。
工会履行下列职责：
（一）坚持以职工为中心的工作导向，竭诚服务职工群众、促进职工全面发展；
（二）健全以职工代表大会为基本形式的企业、事业单位民主管理制度，积极构建和谐劳动关系，切实维护职工合法权益；
（三）加强技能培训、收入分配、安全生产、劳动保护等重点环节，着力完善职工维权服务工作体系；
（四）法律、法规规定的其他职责。
分项义务 · 「工会履行下列职责：」
-/
def check_267bdf562330_4 := review .obligation 4
theorem rule_267bdf562330_4 (xs : List Item) :
    check_267bdf562330_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_267bdf562330_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_267bdf562330_4 (List.replicate 4 .yes) = .clear := by decide
example : check_267bdf562330_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_267bdf562330_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文
第二十五条　工会应当加强与政府部门、司法机关和社会团体协作联动，参与社会综合治理，完善劳动争议多元化解机制。
职工与用人单位发生劳动纠纷时，工会应当根据实际情况履行下列职责：
（一）代表职工向用人单位反映职工的意见和要求，参与或者协助职工与用人单位进行协商；
（二）对用人单位违反劳动法律法规的行为，可以通过向用人单位发放工会劳动法律监督提示函、工会劳动法律监督意见书或者向同级人力资源和社会保障部门发出工会劳动法律监督建议书等形式予以督促整改；
（三）发现侵害新就业形态、特定群体等劳动者权益且属于检察机关公益诉讼监督范围的问题线索，依法移交检察机关；
（四）依法参加劳动争议调解工作，做好调解与仲裁、诉讼衔接；
（五）职工申请劳动争议仲裁或者向人民法院起诉的，依法为职工提供法律咨询、法律援助等服务。
分项义务 · 「职工与用人单位发生劳动纠纷时，工会应当根据实际情况履行下列职责：」
-/
def check_267bdf562330_25 := review .obligation 5
theorem rule_267bdf562330_25 (xs : List Item) :
    check_267bdf562330_25 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_267bdf562330_25 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_267bdf562330_25 (List.replicate 5 .yes) = .clear := by decide
example : check_267bdf562330_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_267bdf562330_25 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第二条　本条例适用于本市行政区域内客运出租汽车的经营服务及其监督管理活动。
本条例所称客运出租汽车（以下简称出租汽车），是指经许可根据乘客需求提供客运服务，并按照行驶里程和时间计费的七座以下乘用车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地域和事项 · 「本条例适用于本市行政区域内客运出租汽车的经营服务及其监督管理活动。」
-/
def domain_36f1bc958b6e_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "客运出租汽车的经营服务及其监督管理活动", false⟩
def check_36f1bc958b6e_2 := route domain_36f1bc958b6e_2
theorem rule_36f1bc958b6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_36f1bc958b6e_2 p c fact other = .included ↔ territory domain_36f1bc958b6e_2 p c ∧
    fact domain_36f1bc958b6e_2.subject = .yes ∧ (domain_36f1bc958b6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_36f1bc958b6e_2 p c fact other
example : check_36f1bc958b6e_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_36f1bc958b6e_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_36f1bc958b6e_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第十四条　有下列情形之一的，交通运输主管部门应当及时办理运输证的注销手续：
（一）运输证有效期届满或者车辆达到使用年限的；
（二）车辆已达到机动车报废标准的；
（三）车辆退出经营的；
（四）车辆对应的车辆经营权被依法吊销、收回的；
（五）其他应当依法注销的情形。
运输证被注销后车辆继续使用的，车辆所有人应当按照有关规定向公安机关交通管理部门申请变更登记；巡游车应当清除与运营相关的车身颜色和标志、标识、设备。
列举情形之一 · 「有下列情形之一的，交通运输主管部门应当及时办理运输证的注销手续：」
-/
def check_36f1bc958b6e_14 := review .alternative 5
theorem rule_36f1bc958b6e_14 (xs : List Item) :
    check_36f1bc958b6e_14 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_36f1bc958b6e_14 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_36f1bc958b6e_14 (List.replicate 5 .no) = .clear := by decide
example : check_36f1bc958b6e_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_36f1bc958b6e_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第十五条　在本市行政区域内从事出租汽车服务的驾驶员，应当取得出租汽车驾驶员从业资格证并经注册后方可从事出租汽车经营活动。
申请出租汽车驾驶员从业资格证的，应当符合下列条件：
（一）取得相应准驾车型机动车驾驶证并具有三年以上驾驶经历；最近连续三个记分周期内无记满十二分记录；
（二）三年内无较大以上交通事故责任记录；
（三）自申请之日起前三年内无被吊销出租汽车驾驶员从业资格证的记录；
（四）无暴力犯罪、交通肇事犯罪、危险驾驶犯罪记录，无吸毒记录，无饮酒后驾驶记录；
（五）年龄不超过六十五周岁；
（六）无传染性疾病，身体健康；
（七）法律、法规规定的其他条件。
交通运输主管部门接到前款规定的相关材料后，应当组织考试并为考试合格的人员核发证件。
分项义务 · 「申请出租汽车驾驶员从业资格证的，应当符合下列条件：」
-/
def check_36f1bc958b6e_15 := review .obligation 7
theorem rule_36f1bc958b6e_15 (xs : List Item) :
    check_36f1bc958b6e_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_36f1bc958b6e_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_36f1bc958b6e_15 (List.replicate 7 .yes) = .clear := by decide
example : check_36f1bc958b6e_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_36f1bc958b6e_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第二十一条　为网约车经营者与乘客提供信息中介、交易撮合服务的网约车聚合平台应当遵守下列规定：
（一）对接入的网约车经营者进行核验登记，不得接入未经交通运输主管部门许可的网约车经营者；
（二）在移动互联网应用程序显著位置展示接入网约车经营者的名称、经营许可、投诉举报方式以及服务协议、服务规则等信息；
（三）依法建立健全咨询服务和投诉处理的首问负责制度，及时妥善处理乘客和驾驶员的咨询投诉；
（四）维护公平竞争市场秩序，不得干预接入的网约车经营者运营服务价格；
（五）法律、法规的其他规定。
分项义务 · 「为网约车经营者与乘客提供信息中介、交易撮合服务的网约车聚合平台应当遵守下列规定：」
-/
def check_36f1bc958b6e_21 := review .obligation 5
theorem rule_36f1bc958b6e_21 (xs : List Item) :
    check_36f1bc958b6e_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36f1bc958b6e_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36f1bc958b6e_21 (List.replicate 5 .yes) = .clear := by decide
example : check_36f1bc958b6e_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_36f1bc958b6e_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼和浩特市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48d6e88c0b15
原文
第二十三条　出租汽车驾驶员应当遵守下列规定：
（一）不得涂改、出租、出借、伪造、变造出租汽车驾驶员从业资格证、运输证；
（二）每日出车前、收车后和交接班时应当对车辆安全技术指标、服务设施设备进行检查，确保符合规定的标准；保持车内清洁卫生；不得擅自粘贴、悬挂广告、宣传品和其他个性化装饰；
（三）仪表端庄，服装整洁，态度热情，语言文明；
（四）出租汽车载客后，应当按照乘客要求的路线行驶；乘客未提出要求的，应当选择合理路线行驶；不得故意绕道，确需绕道行驶时，应当提前向乘客说明情况并经乘客同意；
（五）得知乘客去向后不得拒绝载客或者途中甩客、不得在经营区域内以自设运营目的地等方式挑选乘客；
（六）按照计程计价器或者平台显示金额收取租费，不得议价，不得擅自提价或者改变计费方法；载客后未经乘客同意不得搭载其他乘客；
（七）不得损坏、擅自改动、遮挡、不按照规定使用车载设施设备；
（八）在规定位置设置、张贴公司名称、价格标准、服务监督卡（牌）、监督举报电话等服务标志；
（九）拾到乘客遗失的钱物，应当及时交还乘客或者交到有关部门；
（十）不得在驾驶出租汽车过程中存在接打手持电话、使用电子产品等影响安全驾驶的行为；
（十一）运营过程中不得利用车载对讲设施或者通讯设备使用不文明语言、传播与运营无关的信息或者从事与运营无关的活动；
（十二）巡游车进入飞机场、火车站、汽车客运站等出租汽车服务管理站点的，驾驶员应当服从调度，按照规定上下乘客和停车候客，不得擅自离开车辆私自招揽乘客，不得通过电召、网约等方式招揽乘客；网约车驾驶员不得违反规定巡游揽客、站点候客；
（十三）不得诱导乘客取消线上订单进行线下交易；
（十四）约车成功后主动与乘客联系，确认上车时间、地点等信息，按照承诺提供预约服务；
（十五）不得对举报投诉其服务质量或者对其服务作出不满意评价的乘客实施报复。
分项义务 · 「出租汽车驾驶员应当遵守下列规定：」
-/
def check_36f1bc958b6e_23 := review .obligation 15
theorem rule_36f1bc958b6e_23 (xs : List Item) :
    check_36f1bc958b6e_23 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_36f1bc958b6e_23 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_36f1bc958b6e_23 (List.replicate 15 .yes) = .clear := by decide
example : check_36f1bc958b6e_23 (List.replicate 15 .unknown) = .pending := by decide
example : check_36f1bc958b6e_23 (List.replicate 14 .no) = .wrongCount := by decide

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文
第二条　本市行政区域内的促进就业相关服务与管理活动，适用本条例。
地域和事项 · 「本市行政区域内的促进就业相关服务与管理活动，适用本条例。」
-/
def domain_b867e2a67988_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "的促进就业相关服务与管理活动", false⟩
def check_b867e2a67988_2 := route domain_b867e2a67988_2
theorem rule_b867e2a67988_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b867e2a67988_2 p c fact other = .included ↔ territory domain_b867e2a67988_2 p c ∧
    fact domain_b867e2a67988_2.subject = .yes ∧ (domain_b867e2a67988_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b867e2a67988_2 p c fact other
example : check_b867e2a67988_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_b867e2a67988_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b867e2a67988_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第七条　产生排放单位必须遵守下列规定：
（一）按期如实向生态环境主管部门申报废弃食用油脂的种类、数量、去向和污染防治设施、设备等有关情况，申报事项如有变更，应当及时报告；
（二）使用标有“废弃食用油脂”字样的容器存放废弃食用油脂，并指定专人负责管理；
（三）采用油水分离器或者隔油池等处理设施有效地将油水分离；
（四）产生排放的含油废水，必须达到国家或地方的排放标准，并按规定缴纳排污费或污水处理费。
分项义务 · 「产生排放单位必须遵守下列规定：」
-/
def check_cea6d59afd3e_7 := review .obligation 4
theorem rule_cea6d59afd3e_7 (xs : List Item) :
    check_cea6d59afd3e_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_cea6d59afd3e_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_cea6d59afd3e_7 (List.replicate 4 .yes) = .clear := by decide
example : check_cea6d59afd3e_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_cea6d59afd3e_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《呼和浩特市废弃食用油脂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca77e88017cbaa9d35121a3
原文
第九条　收集加工单位必须遵守下列规定：
（一）废弃食用油脂实行集中收集、统一加工处理；
（二）有符合环境卫生要求的运输工具；
（三） 建立废弃食用油脂来源、数量和去向的生产经营台账；
（四）执行生产、经营月报制度，按期如实向生态环境主管部门上报加工再生油品量、销售量、销售去向等情况；
（五）废弃食用油脂的贮存和加工场所必须标有“废弃食用油脂”的识别标志；
（六）废弃食用油脂回收人员必须经生态环境主管部门定期培训，取得“废弃食用油脂清收证”后方可从事废弃食用油脂收集工作。
分项义务 · 「收集加工单位必须遵守下列规定：」
-/
def check_cea6d59afd3e_9 := review .obligation 6
theorem rule_cea6d59afd3e_9 (xs : List Item) :
    check_cea6d59afd3e_9 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_cea6d59afd3e_9 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_cea6d59afd3e_9 (List.replicate 6 .yes) = .clear := by decide
example : check_cea6d59afd3e_9 (List.replicate 6 .unknown) = .pending := by decide
example : check_cea6d59afd3e_9 (List.replicate 5 .no) = .wrongCount := by decide

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文
第二条　本市行政区域内建设工程的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等采购的招标投标活动，适用本条例。
地域和事项 · 「本市行政区域内建设工程的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等采购的招标投标活动，适用本条例。」
-/
def domain_ec59706402f5_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "建设工程的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等采购的招标投标活动", false⟩
def check_ec59706402f5_2 := route domain_ec59706402f5_2
theorem rule_ec59706402f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec59706402f5_2 p c fact other = .included ↔ territory domain_ec59706402f5_2 p c ∧
    fact domain_ec59706402f5_2.subject = .yes ∧ (domain_ec59706402f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec59706402f5_2 p c fact other
example : check_ec59706402f5_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_ec59706402f5_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec59706402f5_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第三十四条　有下列情形之一的，危险房屋所在地的房屋使用安全管理行政主管部门应当及时到现场勘查：
（一）接到报告、投诉的；
（二）相关单位反映在房屋使用安全检查中发现存在安全隐患的；
（三）通过其他方式和渠道获知房屋存在安全隐患的。
房屋使用安全管理行政主管部门经现场勘查后发现确有房屋使用安全隐患的，应当告知房屋使用安全责任人委托房屋安全鉴定机构进行鉴定。发现房屋存在重大险情的，应当及时采取应急排险措施。
列举情形之一 · 「有下列情形之一的，危险房屋所在地的房屋使用安全管理行政主管部门应当及时到现场勘查：」
-/
def check_c6254c05db57_34 := review .alternative 3
theorem rule_c6254c05db57_34 (xs : List Item) :
    check_c6254c05db57_34 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_c6254c05db57_34 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_c6254c05db57_34 (List.replicate 3 .no) = .clear := by decide
example : check_c6254c05db57_34 (List.replicate 3 .unknown) = .pending := by decide
example : check_c6254c05db57_34 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第三十七条　市房屋使用安全管理行政主管部门履行下列职责：
（一）负责全市房屋使用安全管理工作的统筹和政策研究，制定相关政策和标准；
（二）建立向社会开放的房屋使用安全信息系统平台；
（三）承担房屋使用安全突发事故应急鉴定工作；
（四）配合旗县区人民政府做好房屋使用安全应急处置工作；
（五）指导旗县区房屋使用安全管理行政主管部门开展监管工作；
（六）定期组织全市范围内危旧房屋排查；
（七）监督、管理房屋安全鉴定机构，依法查处房屋安全鉴定违法违规行为；
（八）组织房屋使用安全培训、宣传教育；
（九）法律、法规规定的其他职责。
分项义务 · 「市房屋使用安全管理行政主管部门履行下列职责：」
-/
def check_c6254c05db57_37 := review .obligation 9
theorem rule_c6254c05db57_37 (xs : List Item) :
    check_c6254c05db57_37 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c6254c05db57_37 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c6254c05db57_37 (List.replicate 9 .yes) = .clear := by decide
example : check_c6254c05db57_37 (List.replicate 9 .unknown) = .pending := by decide
example : check_c6254c05db57_37 (List.replicate 8 .no) = .wrongCount := by decide

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文
第三十八条　旗县区房屋使用安全管理行政主管部门在辖区内履行下列职责：
（一）监督、检查和指导乡镇、街道办事处开展房屋使用安全管理工作；
（二）建立健全房屋使用安全管理责任制，并制定监管制度；
（三）督促、指导房屋使用安全责任人及时进行危险房屋治理；
（四）按照市、旗县区人民政府关于应急管理的相关规定，组织开展本辖区内的房屋使用安全突发事故的应急处置；
（五）建立辖区内的危险房屋台帐和房屋使用安全管理档案；
（六）受理辖区内房屋使用安全方面的信访、咨询和举报投诉，依法查处房屋使用安全违法违规行为；
（七）组织房屋使用安全教育、宣传和培训；
（八）法律、法规规定的其他职责。
分项义务 · 「旗县区房屋使用安全管理行政主管部门在辖区内履行下列职责：」
-/
def check_c6254c05db57_38 := review .obligation 8
theorem rule_c6254c05db57_38 (xs : List Item) :
    check_c6254c05db57_38 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c6254c05db57_38 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c6254c05db57_38 (List.replicate 8 .yes) = .clear := by decide
example : check_c6254c05db57_38 (List.replicate 8 .unknown) = .pending := by decide
example : check_c6254c05db57_38 (List.replicate 7 .no) = .wrongCount := by decide

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文
第二条　在本市行政区域内开发旅游资源，经营旅游业务，从事旅游业管理，进行旅游活动，适用本条例。
地域和事项 · 「在本市行政区域内开发旅游资源，经营旅游业务，从事旅游业管理，进行旅游活动，适用本条例。」
-/
def domain_664afed4335e_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "开发旅游资源，经营旅游业务，从事旅游业管理，进行旅游活动", false⟩
def check_664afed4335e_2 := route domain_664afed4335e_2
theorem rule_664afed4335e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_664afed4335e_2 p c fact other = .included ↔ territory domain_664afed4335e_2 p c ∧
    fact domain_664afed4335e_2.subject = .yes ∧ (domain_664afed4335e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_664afed4335e_2 p c fact other
example : check_664afed4335e_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_664afed4335e_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_664afed4335e_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文
第十三条　村庄、集镇新建建筑物之间的间距应当符合下列规定：
（一）正向住宅的日照间距系数不得小于１７；
（二）建筑物与医院病房、托儿所、社会福利院（敬老院）、学校教室的日照间距系数不得小于20；
（三）两楼房山墙间距不得小于６米；
（四）乡（镇）主干道建设突出部分离道路红线不得小于６米，次干道不得小于４米，并应符合绿化、停车要求。
分项义务 · 「村庄、集镇新建建筑物之间的间距应当符合下列规定：」
-/
def check_5da3b8f500b4_13 := review .obligation 4
theorem rule_5da3b8f500b4_13 (xs : List Item) :
    check_5da3b8f500b4_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5da3b8f500b4_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5da3b8f500b4_13 (List.replicate 4 .yes) = .clear := by decide
example : check_5da3b8f500b4_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_5da3b8f500b4_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文
第二条　本条例适用于本市行政区域内的殡葬活动及其管理。
地域和事项 · 「本条例适用于本市行政区域内的殡葬活动及其管理。」
-/
def domain_8804e5c6d0ff_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "的殡葬活动及其管理", false⟩
def check_8804e5c6d0ff_2 := route domain_8804e5c6d0ff_2
theorem rule_8804e5c6d0ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8804e5c6d0ff_2 p c fact other = .included ↔ territory domain_8804e5c6d0ff_2 p c ∧
    fact domain_8804e5c6d0ff_2.subject = .yes ∧ (domain_8804e5c6d0ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8804e5c6d0ff_2 p c fact other
example : check_8804e5c6d0ff_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_8804e5c6d0ff_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8804e5c6d0ff_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文
第二条　本市行政区域内水资源的开发、利用、节约、保护和管理，适用本条例。
本条例所称水资源包括地表水和地下水，以及再生水、矿坑（井）水、集蓄雨（雪）水等非常规水。
地域和事项 · 「本市行政区域内水资源的开发、利用、节约、保护和管理，适用本条例。」
-/
def domain_254c8a2a0995_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "水资源的开发、利用、节约、保护和管理", false⟩
def check_254c8a2a0995_2 := route domain_254c8a2a0995_2
theorem rule_254c8a2a0995_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_254c8a2a0995_2 p c fact other = .included ↔ territory domain_254c8a2a0995_2 p c ∧
    fact domain_254c8a2a0995_2.subject = .yes ∧ (domain_254c8a2a0995_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_254c8a2a0995_2 p c fact other
example : check_254c8a2a0995_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_254c8a2a0995_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_254c8a2a0995_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文
第二条　本市行政区域内海绵城市规划建设、运营维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市规划建设、运营维护和监督管理等活动，适用本条例。」
-/
def domain_ca3361116b48_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "海绵城市规划建设、运营维护和监督管理等活动", false⟩
def check_ca3361116b48_2 := route domain_ca3361116b48_2
theorem rule_ca3361116b48_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ca3361116b48_2 p c fact other = .included ↔ territory domain_ca3361116b48_2 p c ∧
    fact domain_ca3361116b48_2.subject = .yes ∧ (domain_ca3361116b48_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ca3361116b48_2 p c fact other
example : check_ca3361116b48_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_ca3361116b48_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ca3361116b48_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文
第二条　本市行政区域内烟花爆竹的生产、经营、储存、运输和燃放的安全管理活动，适用本条例。
地域和事项 · 「本市行政区域内烟花爆竹的生产、经营、储存、运输和燃放的安全管理活动，适用本条例。」
-/
def domain_f589ed6a6f43_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "烟花爆竹的生产、经营、储存、运输和燃放的安全管理活动", false⟩
def check_f589ed6a6f43_2 := route domain_f589ed6a6f43_2
theorem rule_f589ed6a6f43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f589ed6a6f43_2 p c fact other = .included ↔ territory domain_f589ed6a6f43_2 p c ∧
    fact domain_f589ed6a6f43_2.subject = .yes ∧ (domain_f589ed6a6f43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f589ed6a6f43_2 p c fact other
example : check_f589ed6a6f43_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_f589ed6a6f43_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f589ed6a6f43_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第二十八条　管道燃气经营者应当遵守下列规定：
（一）燃气经营者在向燃气用户供气前，应当根据国家法律、法规的规定与燃气用户签订供用气合同，向燃气用户提供供气使用凭证，明确双方的权利和义务；
（二）建立燃气用户信息档案，登记燃气用户业主、使用者基本情况，连接管、燃烧器具使用年限等信息并及时更新；
（三）建立燃气用户入户安全检查操作规范和年度计划，并报燃气管理部门备案；对单位燃气用户每六个月安全检查不少于一次，对居民燃气用户每年安全检查不少于一次，将检查结果书面告知燃气用户，并对燃气用户进行安全用气指导，向燃气用户发放安全用气手册；从事上门服务、安全检查时，工作人员应当佩戴统一标识并出示有效工作证件；
（四）对不配合燃气经营者入户检查或者超过一年无法入户检查确定存在安全隐患的，可以履行告知义务后采取暂停供气措施；
（五）工作人员入户查表时，应当对燃气用户使用燃气进行安全检查和指导；
（六）工作人员发现燃气用户不遵守安全用气规范存在安全隐患的，应当告知燃气用户整改；存在严重安全隐患且不按照要求整改可能危及自身或者公共安全的，应当采取暂停供气措施，直至隐患消除；对燃气燃烧器具、连接管使用年限已届满或者国家明令淘汰的，应当告知燃气用户及时更换；对拒不更换的燃气用户，可以采取暂停供气措施；对不具备安全使用燃气行为能力的燃气用户，经与其监护人协商无法通过其他措施保证安全用气的，可以采取暂停供气措施；
（七）设立并公布二十四小时燃气抢修抢险电话，配备专业抢险人员和相应的设施设备。
分项义务 · 「管道燃气经营者应当遵守下列规定：」
-/
def check_88d370355f8e_28 := review .obligation 7
theorem rule_88d370355f8e_28 (xs : List Item) :
    check_88d370355f8e_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_88d370355f8e_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_88d370355f8e_28 (List.replicate 7 .yes) = .clear := by decide
example : check_88d370355f8e_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_88d370355f8e_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第二十九条　瓶装燃气经营者应当遵守下列规定：
（一）在经营服务场所明示燃气经营许可证；
（二）建立气瓶管理台账制度，对自有气瓶喷涂权属单位标记，保证气瓶在灌装、运输、配送、使用环节全程跟踪记录，并具备身份信息识别功能，对进出站气瓶实行登记管理；
（三）充装完毕后应当逐瓶检漏，对合格的粘贴合格标识；
（四）不得给不符合国家标准的、超期限未检验以及检验不合格的、报废的、改装的气瓶充装燃气，不得给未取得危险货物运输资质的车辆拉载的气瓶充装燃气；
（五）储存和使用瓶装燃气应当符合国家规定的核定数量，不得在不符合规定的场所储存、使用瓶装燃气；
（六）不得用槽车直接向气瓶充装燃气或者气瓶间相互倒灌燃气；
（七）不得向气瓶中充装、掺混二甲醚或者其他物质；
（八）不得向无燃气经营许可证的单位和个人提供用于燃气经营的气源；
（九）统一购置标准危险品运输车辆，聘用专职工人进行气瓶的运输和入户配送服务；
（十）建立燃气用户服务平台系统，建立燃气用户安全用气档案，承担对燃气用户的安全用气指导、配送气服务时入户对用气环境安全检查、燃气燃烧器具安全检查等责任，并提供相关服务；
（十一）不得向地下室、半地下室、高层民用建筑供应瓶装燃气，不得使用电梯运输瓶装燃气；
（十二）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营者应当遵守下列规定：」
-/
def check_88d370355f8e_29 := review .obligation 12
theorem rule_88d370355f8e_29 (xs : List Item) :
    check_88d370355f8e_29 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_88d370355f8e_29 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_88d370355f8e_29 (List.replicate 12 .yes) = .clear := by decide
example : check_88d370355f8e_29 (List.replicate 12 .unknown) = .pending := by decide
example : check_88d370355f8e_29 (List.replicate 11 .no) = .wrongCount := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第三十条　汽车加气经营者应当遵守下列规定：
（一）对汽车加气前，主动提示驾驶员将加气车辆熄火并在车旁监护，乘客离车到安全区域等候；
（二）不得向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气；
（三）不得向汽车储气瓶以外的其他气瓶或者装置加气；
（四）不得在有燃气泄漏、燃气压力异常、附近发生火灾、雷电天气、使用非防爆无线通讯设备和电子产品等不安全情况下进行加气或者卸气作业；
（五）储气瓶拖车或者槽车在划定的区域内停放，站内拖车或者槽车储气瓶（罐）总容量不得超过核定的容量；
（六）定期检验燃气泄漏报警系统。
分项义务 · 「汽车加气经营者应当遵守下列规定：」
-/
def check_88d370355f8e_30 := review .obligation 6
theorem rule_88d370355f8e_30 (xs : List Item) :
    check_88d370355f8e_30 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_88d370355f8e_30 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_88d370355f8e_30 (List.replicate 6 .yes) = .clear := by decide
example : check_88d370355f8e_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_88d370355f8e_30 (List.replicate 5 .no) = .wrongCount := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第三十六条　从事餐饮业的瓶装燃气用户，应当遵守下列规定：
（一）储存燃气总重量超过100千克时，应当设置专用气瓶储存间；大于100千克、小于420千克时，气瓶储存间应当设置在与用气建筑相邻的单层专用房间内；大于420千克时，气瓶储存间应当设置在与其他民用建筑间距不小于10米的独立建筑内；
（二）气瓶储存间高度应当不低于2.2米，室内应当加装可燃气体浓度报警装置，使用防爆型照明等电气设备，电器开关设置在室外，并在储存间外部设置明显的安全警示标志；
（三）气瓶储存间地下不得有暖气沟、地漏及其他构筑物，禁止堆放易燃易爆物品和使用明火；
（四）禁止使用气液两相瓶，备用燃气气瓶应当分开放置或者用防火墙隔开；
（五）燃气气瓶与单台液化石油气灶具连接，应当使用符合规范标准的连接管，在气瓶和灶具连接处应当用卡箍紧固，并按照标注的使用期限更换，发现连接管出现老化、腐蚀等应当立即更换，使用燃气气瓶供应多台液化石油气灶具的，应当将燃气燃烧器具固定后采用连接管连接；
（六）使用橡胶软管不得有接口，长度一般控制在1.2米到2.0米之间，不得穿越墙壁、门窗；
（七）经营者和从业人员应当定期参加安全教育培训，树立安全用气意识，掌握燃气安全使用常识，建立健全并落实燃气作业安全生产管理制度。从业人员经燃气安全培训合格后方可上岗，严格按照安全用气规则使用燃气。
分项义务 · 「从事餐饮业的瓶装燃气用户，应当遵守下列规定：」
-/
def check_88d370355f8e_36 := review .obligation 7
theorem rule_88d370355f8e_36 (xs : List Item) :
    check_88d370355f8e_36 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_88d370355f8e_36 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_88d370355f8e_36 (List.replicate 7 .yes) = .clear := by decide
example : check_88d370355f8e_36 (List.replicate 7 .unknown) = .pending := by decide
example : check_88d370355f8e_36 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文
第四十四条　车辆运输燃气气瓶时，除法律、法规规定外，还应当遵守下列规定：
（一）车辆应当有明显的安全标志；
（二）运输燃气气瓶除有防护罩的气瓶外，应当配戴好瓶帽，除集装气瓶外还应当安装防震圈，妥善固定，防止出现气瓶串动、滚动，保证装载平衡，运输燃气气瓶应当轻装轻卸，禁止抛、滑、滚、碰气瓶，运输除集装气瓶外的车辆，应当配备与其相适应的防护装置和固定气瓶的相应装置；
（三）燃气运输企业应当制定完善的事故应急处理预案，开展燃气安全运输培训，使车辆驾驶员和押运人员能够熟练掌握应急处理措施，保证燃气气瓶运输安全。
分项义务 · 「车辆运输燃气气瓶时，除法律、法规规定外，还应当遵守下列规定：」
-/
def check_88d370355f8e_44 := review .obligation 3
theorem rule_88d370355f8e_44 (xs : List Item) :
    check_88d370355f8e_44 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_88d370355f8e_44 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_88d370355f8e_44 (List.replicate 3 .yes) = .clear := by decide
example : check_88d370355f8e_44 (List.replicate 3 .unknown) = .pending := by decide
example : check_88d370355f8e_44 (List.replicate 2 .no) = .wrongCount := by decide

/- 《呼和浩特市生物制造产业创新发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118decf6b7e98
原文
第二条　在本市行政区域内开展生物制造产业创新发展促进活动，适用本条例。
本条例所称生物制造产业，是指以合成生物、人工智能和工业生物等技术为支撑，利用生物体或者其机能，通过生物催化、发酵工程等绿色先进技术手段进行产品研发、生产和服务的产业，包括生物疫苗、生物医药、生物食品、生物农业、生物材料、生物能源、生物环保等产业领域。
地域和事项 · 「在本市行政区域内开展生物制造产业创新发展促进活动，适用本条例。」
-/
def domain_e636eba15350_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "开展生物制造产业创新发展促进活动", false⟩
def check_e636eba15350_2 := route domain_e636eba15350_2
theorem rule_e636eba15350_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e636eba15350_2 p c fact other = .included ↔ territory domain_e636eba15350_2 p c ∧
    fact domain_e636eba15350_2.subject = .yes ∧ (domain_e636eba15350_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e636eba15350_2 p c fact other
example : check_e636eba15350_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_e636eba15350_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e636eba15350_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第二条　本条例适用于本市行政区域内电动自行车（含蓄电池）的生产、销售、维修、停放、充电等涉及消防安全的管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动自行车（含蓄电池）的生产、销售、维修、停放、充电等涉及消防安全的管理活动。」
-/
def domain_fd4f3347fa18_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "电动自行车（含蓄电池）的生产、销售、维修、停放、充电等涉及消防安全的管理活动", false⟩
def check_fd4f3347fa18_2 := route domain_fd4f3347fa18_2
theorem rule_fd4f3347fa18_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd4f3347fa18_2 p c fact other = .included ↔ territory domain_fd4f3347fa18_2 p c ∧
    fact domain_fd4f3347fa18_2.subject = .yes ∧ (domain_fd4f3347fa18_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd4f3347fa18_2 p c fact other
example : check_fd4f3347fa18_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_fd4f3347fa18_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd4f3347fa18_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第六条　市、旗县区人民政府有关部门应当履行下列职责：
（一）工业和信息化主管部门负责电动自行车及配装蓄电池生产企业的行业管理；
（二）公安机关按照国家规定履行电动自行车安全管理职责，公安派出所开展电动自行车日常消防检查和消防宣传教育，督促和指导村民委员会、居民委员会、物业服务人等落实消防安全措施；
（三）住房和城乡建设主管部门负责指导新建、改建、扩建工程中的电动自行车停放、充电场所建设，并监督管理，对物业服务人等落实电动自行车消防安全管理责任进行监督检查；
（四）市场监督管理主管部门负责电动自行车产品质量及生产、销售的监督管理工作，加强对电动自行车及配装蓄电池产品质量的抽查，依法查处电动自行车生产、流通领域违法行为；
（五）其他相关部门应当在各自职责范围内做好电动自行车消防安全管理工作。
分项义务 · 「市、旗县区人民政府有关部门应当履行下列职责：」
-/
def check_fd4f3347fa18_6 := review .obligation 5
theorem rule_fd4f3347fa18_6 (xs : List Item) :
    check_fd4f3347fa18_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fd4f3347fa18_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fd4f3347fa18_6 (List.replicate 5 .yes) = .clear := by decide
example : check_fd4f3347fa18_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_fd4f3347fa18_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第十八条　使用电动自行车从事快递、外卖等经营活动的企业，应当履行下列职责：
（一）制定电动自行车消防安全管理规章制度，明确消防安全责任人、管理人；
（二）规范电动自行车集中停放、充电场所设置和管理，配备专门管理人员；
（三）教育、监督员工落实电动自行车维修、保养、充电、停放等消防安全管理要求，组织开展消防安全宣传教育；
（四）其他依法应当履行的消防安全责任。
分项义务 · 「使用电动自行车从事快递、外卖等经营活动的企业，应当履行下列职责：」
-/
def check_fd4f3347fa18_18 := review .obligation 4
theorem rule_fd4f3347fa18_18 (xs : List Item) :
    check_fd4f3347fa18_18 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fd4f3347fa18_18 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fd4f3347fa18_18 (List.replicate 4 .yes) = .clear := by decide
example : check_fd4f3347fa18_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_fd4f3347fa18_18 (List.replicate 3 .no) = .wrongCount := by decide

/- 《呼和浩特市电动自行车消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600a41e2a2f68
原文
第十九条　互联网租赁电动自行车企业，应当履行下列职责：
（一）制定电动自行车充电场所、调运环节消防安全管理规章制度，明确消防安全责任人、管理人；
（二）规范电动自行车集中充电场所设置和管理，配备专门管理人员；
（三）落实电动自行车维修、保养、充电等消防安全管理要求；
（四）其他依法应当履行的消防安全责任。
分项义务 · 「互联网租赁电动自行车企业，应当履行下列职责：」
-/
def check_fd4f3347fa18_19 := review .obligation 4
theorem rule_fd4f3347fa18_19 (xs : List Item) :
    check_fd4f3347fa18_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_fd4f3347fa18_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_fd4f3347fa18_19 (List.replicate 4 .yes) = .clear := by decide
example : check_fd4f3347fa18_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_fd4f3347fa18_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文
第二条　本条例适用于本市行政区域内的社会治理及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内的社会治理及其监督管理。」
-/
def domain_926fa9078f70_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "的社会治理及其监督管理", false⟩
def check_926fa9078f70_2 := route domain_926fa9078f70_2
theorem rule_926fa9078f70_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_926fa9078f70_2 p c fact other = .included ↔ territory domain_926fa9078f70_2 p c ∧
    fact domain_926fa9078f70_2.subject = .yes ∧ (domain_926fa9078f70_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_926fa9078f70_2 p c fact other
example : check_926fa9078f70_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_926fa9078f70_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_926fa9078f70_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文
第五十八条　平安建设（社会治理）领导小组负责对下级人民政府、同级有关部门和单位社会治理目标责任制的落实情况进行监督、检查与考核。
在监督、检查中发现有下列情形之一的，应当根据情节轻重，采取通报、约谈、挂牌督办等形式进行督导，并责令限期整改：
（一）不重视社会治理，相关工作措施落实不力的；
（二）对公众反映强烈的社会治理问题没有及时采取有效措施进行处置的；
（三）对本行政区域内人员密集场所未进行风险评估和等级划分的；
（四）其他需要督促整改的情形。
经考核不合格的单位，不得授予综合性荣誉称号，其单位主管人员和直接责任人员，不得评为先进个人。
列举情形之一 · 「在监督、检查中发现有下列情形之一的，应当根据情节轻重，采取通报、约谈、挂牌督办等形式进行督导，并责令限期整改：」
-/
def check_926fa9078f70_58 := review .alternative 4
theorem rule_926fa9078f70_58 (xs : List Item) :
    check_926fa9078f70_58 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_926fa9078f70_58 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_926fa9078f70_58 (List.replicate 4 .no) = .clear := by decide
example : check_926fa9078f70_58 (List.replicate 4 .unknown) = .pending := by decide
example : check_926fa9078f70_58 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文
第二条　在本市行政区域内从事科学研究、技术开发、科学技术成果推广及产业化、科学技术普及以及相关的服务和保障活动，适用本条例。
地域和事项 · 「在本市行政区域内从事科学研究、技术开发、科学技术成果推广及产业化、科学技术普及以及相关的服务和保障活动，适用本条例。」
-/
def domain_adc4bb2b4d44_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "从事科学研究、技术开发、科学技术成果推广及产业化、科学技术普及以及相关的服务和保障活动", false⟩
def check_adc4bb2b4d44_2 := route domain_adc4bb2b4d44_2
theorem rule_adc4bb2b4d44_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_adc4bb2b4d44_2 p c fact other = .included ↔ territory domain_adc4bb2b4d44_2 p c ∧
    fact domain_adc4bb2b4d44_2.subject = .yes ∧ (domain_adc4bb2b4d44_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_adc4bb2b4d44_2 p c fact other
example : check_adc4bb2b4d44_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_adc4bb2b4d44_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_adc4bb2b4d44_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文
第二条　本市行政区域内网络虚假信息治理活动，适用本办法。
本办法所称网络虚假信息，是指以网络为载体，通过文本、图像、音频、视频或者符号等形式制作、复制、发布、传播的，与基本事实不符，危害国家安全和社会公共利益，扰乱经济秩序和社会秩序，以及侵害他人名誉、隐私、知识产权和其他合法权益的信息。
地域和事项 · 「本市行政区域内网络虚假信息治理活动，适用本办法。」
-/
def domain_fd355c1b82ca_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "网络虚假信息治理活动", false⟩
def check_fd355c1b82ca_2 := route domain_fd355c1b82ca_2
theorem rule_fd355c1b82ca_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fd355c1b82ca_2 p c fact other = .included ↔ territory domain_fd355c1b82ca_2 p c ∧
    fact domain_fd355c1b82ca_2.subject = .yes ∧ (domain_fd355c1b82ca_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fd355c1b82ca_2 p c fact other
example : check_fd355c1b82ca_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_fd355c1b82ca_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fd355c1b82ca_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文
第二条　本办法适用于本市行政区域内耕地污染防治、安全利用、保护、管理及相关活动。
地域和事项 · 「本办法适用于本市行政区域内耕地污染防治、安全利用、保护、管理及相关活动。」
-/
def domain_869544b9b7d2_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "耕地污染防治、安全利用、保护、管理及相关活动", false⟩
def check_869544b9b7d2_2 := route domain_869544b9b7d2_2
theorem rule_869544b9b7d2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_869544b9b7d2_2 p c fact other = .included ↔ territory domain_869544b9b7d2_2 p c ∧
    fact domain_869544b9b7d2_2.subject = .yes ∧ (domain_869544b9b7d2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_869544b9b7d2_2 p c fact other
example : check_869544b9b7d2_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_869544b9b7d2_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_869544b9b7d2_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文
第二条　本市行政区域内节约用水及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内节约用水及其监督管理活动，适用本条例。」
-/
def domain_f1a076bad943_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "节约用水及其监督管理活动", false⟩
def check_f1a076bad943_2 := route domain_f1a076bad943_2
theorem rule_f1a076bad943_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f1a076bad943_2 p c fact other = .included ↔ territory domain_f1a076bad943_2 p c ∧
    fact domain_f1a076bad943_2.subject = .yes ∧ (domain_f1a076bad943_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f1a076bad943_2 p c fact other
example : check_f1a076bad943_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_f1a076bad943_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f1a076bad943_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文
第十二条　街道办事处应当依法履行下列职责：
（一）组织开展辖区与居民生活密切相关的公共服务工作，贯彻实施卫生健康、养老助残、社会救助、住房保障、就业创业、文化教育、体育事业、民族宗教和法律服务等领域的相关法律法规政策；
（二）组织开展辖区城镇管理、人口管理、环境保护、秩序治理、垃圾分类、物业管理、应急管理等城市管理工作，营造辖区良好发展环境；
（三）组织实施辖区平安建设工作，预防、排查、化解矛盾纠纷，维护社会和谐稳定；
（四）统筹辖区资源，组织动员辖区居民、单位和各类社会组织参与基层治理工作，实现共建共治共享；
（五）推进社区发展建设，完善社区服务功能，提升社区治理水平；
（六）协助做好国防教育、兵役、双拥、退役军人服务保障等相关工作；
（七）实施行政处罚；
（八）法律、法规、规章以及市、区人民政府作出的决定、命令规定的其他职责。
分项义务 · 「街道办事处应当依法履行下列职责：」
-/
def check_f0d140b1bfe4_12 := review .obligation 8
theorem rule_f0d140b1bfe4_12 (xs : List Item) :
    check_f0d140b1bfe4_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_f0d140b1bfe4_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_f0d140b1bfe4_12 (List.replicate 8 .yes) = .clear := by decide
example : check_f0d140b1bfe4_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_f0d140b1bfe4_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文
第十七条　长城保护员应当履行下列工作职责：
（一）巡查、看护长城本体及其历史环境风貌、长城保护标志和有关长城防护设施；
（二）定期向长城所在地旗县区文物主管部门报告长城保护状况和工作情况；及时报告长城自然损坏或者遭受环境地质灾害情况；
（三）发现破坏长城本体，在长城保护范围和建设控制地带内违法建设，擅自移除、破坏长城保护标志和其他有关防护设施，盗窃长城构件等违法犯罪行为，以及法律法规禁止在长城上从事的活动，及时报告当地文物主管部门，并积极协助做好相关工作；
（四）协助长城所在地旗县区人民政府文物主管部门做好长城日常养护、长城保护宣传等工作；
（五）编写工作日志，如实记录长城巡查、看护情况以及发现的问题；
（六）聘请协议规定的其他职责。
分项义务 · 「长城保护员应当履行下列工作职责：」
-/
def check_c3a324e72b22_17 := review .obligation 6
theorem rule_c3a324e72b22_17 (xs : List Item) :
    check_c3a324e72b22_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c3a324e72b22_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c3a324e72b22_17 (List.replicate 6 .yes) = .clear := by decide
example : check_c3a324e72b22_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_c3a324e72b22_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第二条　本市行政区域内的院前医疗急救服务及其监督管理活动，适用本条例。
本条例所称院前医疗急救服务，是指院前医疗急救机构按照120医疗急救（指挥）中心统一指挥调度，在患者送达医疗机构救治前开展的以现场抢救、转运途中紧急救治以及医疗监护为主的医疗活动。
本条例所称院前医疗急救机构，是指符合国家和本市规定的条件，从事院前医疗急救服务的医疗机构。
地域和事项 · 「本市行政区域内的院前医疗急救服务及其监督管理活动，适用本条例。」
-/
def domain_46212efc5109_2 : Domain := ⟨"内蒙古自治区", "呼和浩特市", "的院前医疗急救服务及其监督管理活动", false⟩
def check_46212efc5109_2 := route domain_46212efc5109_2
theorem rule_46212efc5109_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_46212efc5109_2 p c fact other = .included ↔ territory domain_46212efc5109_2 p c ∧
    fact domain_46212efc5109_2.subject = .yes ∧ (domain_46212efc5109_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_46212efc5109_2 p c fact other
example : check_46212efc5109_2 "内蒙古自治区" "呼和浩特市" (fun _ => .yes) .no = .included := by decide
example : check_46212efc5109_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_46212efc5109_2 "内蒙古自治区" "呼和浩特市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第十三条　120医疗急救（指挥）中心和旗县急救分中心应当履行下列职责：
（一）配备不同层级类别的指挥调度人员；
（二）实行二十四小时值班制度，随时接受呼救；
（三）及时发出调度指令，并协调处理院前医疗急救任务中遇到的问题；
（四）负责对急救呼救受理信息进行登记、汇总、统计、保存和报告，并接受查询申请；
（五）对院前医疗急救通信系统进行管理、维护，保障正常运行；
（六）负责监督管理和调配本行政区域内救护车；
（七）协助政府有关部门开展重大社会活动的医疗急救保障以及突发事件紧急医学救援工作；
（八）法律、法规规定的其他职责。
120医疗急救（指挥）中心设置“120”呼救专线电话，负责本市行政区域内院前急救资源的统筹调配，对指挥调度人员、院前急救人员进行培训和考核，开展院前医疗急救科研和宣传教育等工作。
旗县急救分中心接受市医疗急救（指挥）中心的统一指挥调度和业务指导。
分项义务 · 「120医疗急救（指挥）中心和旗县急救分中心应当履行下列职责：」
-/
def check_46212efc5109_13 := review .obligation 8
theorem rule_46212efc5109_13 (xs : List Item) :
    check_46212efc5109_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_46212efc5109_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_46212efc5109_13 (List.replicate 8 .yes) = .clear := by decide
example : check_46212efc5109_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_46212efc5109_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文
第十四条　急救站（点）应当符合医疗机构基本标准，并按照相关规定审批登记。
急救站（点）应当履行下列职责：
（一）服从120医疗急救（指挥）中心、旗县急救分中心调度指令，按照规定迅速出车，承担院前医疗急救任务，并及时准确完成院前医疗急救信息的登记、汇总、统计和报告等工作；
（二）实行二十四小时值班制；
（三）执行医疗急救操作规范；
（四）按照国家、自治区和本市的有关规定，对从事院前医疗急救服务的救护车及其医疗急救药品、器械、急救设备和医务人员等进行日常管理；
（五）建立和执行急救医师、护士、担架员、驾驶员岗前和岗位培训教育制度，定期开展急救培训和演练；
（六）履行特殊医疗保障、突发事件紧急医学救援支援等职责；
（七）法律、法规规定的其他职责。
分项义务 · 「急救站（点）应当履行下列职责：」
-/
def check_46212efc5109_14 := review .obligation 7
theorem rule_46212efc5109_14 (xs : List Item) :
    check_46212efc5109_14 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_46212efc5109_14 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_46212efc5109_14 (List.replicate 7 .yes) = .clear := by decide
example : check_46212efc5109_14 (List.replicate 7 .unknown) = .pending := by decide
example : check_46212efc5109_14 (List.replicate 6 .no) = .wrongCount := by decide

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文
第七条　开发区管理委员会（以下简称管委会）在规定的职责范围内行使经济管理权，负责开发区的规划、建设、发展、管理和服务等工作。
管委会应当依法履行下列职责：
（一）保证宪法、法律、法规和产业政策在开发区贯彻实施；
（二）依法制定和实施开发区各项管理制度；
（三）编制和实施开发区总体发展规划和各类专项规划；
（四）按照规定权限审批投资者在开发区的投资项目，管理开发区的进出口和对外经济技术合作；
（五）按照规定制定实施投资奖励、贷款贴息、设备补贴、培训补贴等产业引导扶持措施；
（六）建立健全招商引资机制，整合招商引资资源，搭建招商引资平台；
（七）建立健全创新创业制度，搭建招才引智平台，加强创新资源集聚，促进产才融合；
（八）负责开发区的财政、国有资产管理、自然资源、生态环境、住房和城乡建设、人力资源和社会保障、统计、安全生产等综合管理工作；
（九）发布公共信息，为开发区内的企业和相关机构等提供指导、咨询和服务；
（十）引导、保障开发区内的企业依法自主经营，协调解决企业发展中存在的难题，提供帮办、代办服务；
（十一）经依法授权或者委托的其他职责。
分项义务 · 「管委会应当依法履行下列职责：」
-/
def check_0cf026b22bab_7 := review .obligation 11
theorem rule_0cf026b22bab_7 (xs : List Item) :
    check_0cf026b22bab_7 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_0cf026b22bab_7 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_0cf026b22bab_7 (List.replicate 11 .yes) = .clear := by decide
example : check_0cf026b22bab_7 (List.replicate 11 .unknown) = .pending := by decide
example : check_0cf026b22bab_7 (List.replicate 10 .no) = .wrongCount := by decide

end LocalLaw.Supplement
