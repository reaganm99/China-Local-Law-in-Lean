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

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文
第二条　在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_4e48627bf47d_2 : Domain := ⟨"山东省", "聊城市", "从事供热规划、建设、经营、使用及相关管理活动", false⟩
def check_4e48627bf47d_2 := route domain_4e48627bf47d_2
theorem rule_4e48627bf47d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4e48627bf47d_2 p c fact other = .included ↔ territory domain_4e48627bf47d_2 p c ∧
    fact domain_4e48627bf47d_2.subject = .yes ∧ (domain_4e48627bf47d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4e48627bf47d_2 p c fact other
example : check_4e48627bf47d_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_4e48627bf47d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4e48627bf47d_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第十四条　申报市（县）历史文化名村，应当提交下列材料：
（一）历史沿革、地方特色和历史文化价值的说明；
（二）传统格局和历史风貌的现状说明以及相关影像资料；
（三）文物、历史建筑、传统风貌建筑、古树名木和非物质文化遗产等清单及其说明；
（四）保护范围、目标、要求以及采取的保护措施；
（五）村民会议或者村民代表会议讨论情况的材料。
分项义务 · 「申报市（县）历史文化名村，应当提交下列材料：」
-/
def check_3fcc33cad437_14 := review .obligation 5
theorem rule_3fcc33cad437_14 (xs : List Item) :
    check_3fcc33cad437_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3fcc33cad437_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3fcc33cad437_14 (List.replicate 5 .yes) = .clear := by decide
example : check_3fcc33cad437_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_3fcc33cad437_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第二十八条　保护规划应当包括下列内容：
（一）历史文化价值和现状评估；
（二）保护目标、保护原则、保护内容和保护范围；
（三）保护措施、开发强度和建设控制要求；
（四）传统格局、历史风貌、空间尺度及其相互依存的自然景观和环境的保护要求；
（五）核心保护范围和建设控制地带；
（六）继承和弘扬传统文化、非物质文化遗产的内容和措施；
（七）改善基础设施、公共服务设施、生产生活环境的方案；
（八）保护规划的分期实施方案；
（九）保护规划实施保障措施；
（十）其他有关要求和措施。
分项义务 · 「保护规划应当包括下列内容：」
-/
def check_3fcc33cad437_28 := review .obligation 10
theorem rule_3fcc33cad437_28 (xs : List Item) :
    check_3fcc33cad437_28 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_3fcc33cad437_28 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_3fcc33cad437_28 (List.replicate 10 .yes) = .clear := by decide
example : check_3fcc33cad437_28 (List.replicate 10 .unknown) = .pending := by decide
example : check_3fcc33cad437_28 (List.replicate 9 .no) = .wrongCount := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第三十条　保护规划成果应当包括下列内容：
（一）规划文本，包含各项保护内容；
（二）规划图纸，包含历史资料图、现状分析图和保护规划图；
（三）附件，包含规划说明书和基础资料汇编。
保护规划成果应当有纸质和电子两种文件。
分项义务 · 「保护规划成果应当包括下列内容：」
-/
def check_3fcc33cad437_30 := review .obligation 3
theorem rule_3fcc33cad437_30 (xs : List Item) :
    check_3fcc33cad437_30 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3fcc33cad437_30 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3fcc33cad437_30 (List.replicate 3 .yes) = .clear := by decide
example : check_3fcc33cad437_30 (List.replicate 3 .unknown) = .pending := by decide
example : check_3fcc33cad437_30 (List.replicate 2 .no) = .wrongCount := by decide

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文
第三十三条　经依法批准的保护规划不得擅自修改。有下列情形之一的，组织编制机关报经原审批机关批准后，方可编制修改方案：
（一）新发现重要历史文化遗存，或者重要历史文化遗存与环境发生重大变化，经评估需要修改的；
（二）因行政区划调整需要修改的；
（三）因国务院批准重大建设工程需要修改的；
（四）保护规划经实施发现重大疏漏或者无法达到保护效果，经评估需要修改的；
（五）其他依法需要修改的情形。
修改国家和省历史文化名城、名镇、名村等保护规划，法律、法规另有规定的，从其规定。
修改后的保护规划，应当按照原审批程序报送审批和备案。
列举情形之一 · 「有下列情形之一的，组织编制机关报经原审批机关批准后，方可编制修改方案：」
-/
def check_3fcc33cad437_33 := review .alternative 5
theorem rule_3fcc33cad437_33 (xs : List Item) :
    check_3fcc33cad437_33 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_3fcc33cad437_33 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_3fcc33cad437_33 (List.replicate 5 .no) = .clear := by decide
example : check_3fcc33cad437_33 (List.replicate 5 .unknown) = .pending := by decide
example : check_3fcc33cad437_33 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文
第十三条　网格员应当履行下列职责：
（一）依法采集、核实网格内实有人口、房屋、单位等基础数据、动态信息，及时了解、收集社情民意；
（二）协助有关部门为网格内居民提供养老助残、扶弱济困等便民服务；
（三）协助有关部门排查处置网格内矛盾纠纷以及其他影响社会稳定的问题隐患；
（四）参与做好网格内居民的社会心理服务工作；
（五）协助走访网格内社区矫正对象、刑满释放人员、吸毒解戒人员和严重精神障碍患者等重点人群；
（六）协助排查、上报网格内社会治安问题和公共安全隐患；
（七）协助开展网格内一般治安事件处置、应急事件预防处置；
（八）协助排查和制止非法宗教活动，协助开展反邪教、反传销、反电信网络诈骗等安全防范工作；
（九）宣传宪法、法律法规和国家方针政策，宣传、参与城乡精神文明建设，弘扬社会主义核心价值观；
（十）办理纳入网格开展的其他服务管理事项。
网格员不得实施行政许可、行政处罚、行政强制措施等依法应当由行政机关工作人员或者其他人员实施的事项。
网格员依法履行职责，任何单位和个人不得阻挠。以殴打、恐吓、威胁、侮辱、滋扰等方式阻挠网格员依法履行职责，构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任。
分项义务 · 「网格员应当履行下列职责：」
-/
def check_2e5a840703cc_13 := review .obligation 10
theorem rule_2e5a840703cc_13 (xs : List Item) :
    check_2e5a840703cc_13 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_2e5a840703cc_13 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_2e5a840703cc_13 (List.replicate 10 .yes) = .clear := by decide
example : check_2e5a840703cc_13 (List.replicate 10 .unknown) = .pending := by decide
example : check_2e5a840703cc_13 (List.replicate 9 .no) = .wrongCount := by decide

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文
第十四条　网格员履行职责应当遵守下列规定：
（一）遵守法律法规，贯彻落实国家方针政策；
（二）持证上岗，文明服务，遵守网格化服务管理规章制度和工作纪律，自觉接受网格内服务对象的监督；
（三）不得侵犯单位和个人的合法权益；
（四）保守在履行职责时知悉的国家秘密、商业秘密和个人隐私；
（五）不得违反职业道德、社会公德和公序良俗。
网格员履行职责违反前款规定的，给予批评教育、责令改正；造成严重后果或者重大影响的，按照规定予以辞退；构成犯罪的，依法追究刑事责任。
分项义务 · 「网格员履行职责应当遵守下列规定：」
-/
def check_2e5a840703cc_14 := review .obligation 5
theorem rule_2e5a840703cc_14 (xs : List Item) :
    check_2e5a840703cc_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2e5a840703cc_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2e5a840703cc_14 (List.replicate 5 .yes) = .clear := by decide
example : check_2e5a840703cc_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_2e5a840703cc_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_f51297b3b9c9_2 : Domain := ⟨"山东省", "聊城市", "的大气污染防治及其监督管理活动", false⟩
def check_f51297b3b9c9_2 := route domain_f51297b3b9c9_2
theorem rule_f51297b3b9c9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f51297b3b9c9_2 p c fact other = .included ↔ territory domain_f51297b3b9c9_2 p c ∧
    fact domain_f51297b3b9c9_2.subject = .yes ∧ (domain_f51297b3b9c9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f51297b3b9c9_2 p c fact other
example : check_f51297b3b9c9_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_f51297b3b9c9_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f51297b3b9c9_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文
第三十七条　市、县（市、区）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
非道路移动机械所有人或者使用人应当遵守下列规定：
（一）落实国家规定的非道路移动机械信息编码登记制度；
（二）定期对作业机械进行维修养护，确保达到规定的排放标准；
（三）对超标排放且经维修或者采用排放控制技术后仍不达标的机械，应当停止使用。
禁止伪造机械铭牌、发动机铭牌、信息编码标签、产品合格证。禁止销售、使用虚假的机械铭牌、发动机铭牌、信息编码标签、产品合格证。
工业企业、施工单位、货运企业、城市环境卫生管理单位等拥有非道路移动机械的单位和个人，不得使用非道路移动机械从事道路运输业务。
分项义务 · 「非道路移动机械所有人或者使用人应当遵守下列规定：」
-/
def check_f51297b3b9c9_37 := review .obligation 3
theorem rule_f51297b3b9c9_37 (xs : List Item) :
    check_f51297b3b9c9_37 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_f51297b3b9c9_37 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_f51297b3b9c9_37 (List.replicate 3 .yes) = .clear := by decide
example : check_f51297b3b9c9_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_f51297b3b9c9_37 (List.replicate 2 .no) = .wrongCount := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第二条　本条例适用于本市行政区域内户外广告设施和招牌的设置以及相关管理活动。
本条例下列用语的含义：
（一）户外广告设施，是指利用各类户外场所、空间和设施，以安装、悬挂、张贴、绘制、放送、投映等形式设置的广告设施。
（二）大型户外广告设施，是指任一边长大于等于四米或者单面面积大于等于十平方米的户外广告设施。
（三）招牌，是指在办公、经营场所或者建（构）筑物等设置的，用于表明单位名称、字号、商号或者标志等内容的各类标识、匾额、标牌等设施。
（四）设置人，是指户外广告设施和招牌的所有权人或者使用权人。
地域和事项 · 「本条例适用于本市行政区域内户外广告设施和招牌的设置以及相关管理活动。」
-/
def domain_6686af0e959d_2 : Domain := ⟨"山东省", "聊城市", "户外广告设施和招牌的设置以及相关管理活动", false⟩
def check_6686af0e959d_2 := route domain_6686af0e959d_2
theorem rule_6686af0e959d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6686af0e959d_2 p c fact other = .included ↔ territory domain_6686af0e959d_2 p c ∧
    fact domain_6686af0e959d_2.subject = .yes ∧ (domain_6686af0e959d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6686af0e959d_2 p c fact other
example : check_6686af0e959d_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_6686af0e959d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6686af0e959d_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第十五条　户外广告设施设置应当遵守下列规定：
（一）不得妨碍市政公共设施、消防设施、消防安全标志、应急疏散标志、无障碍设施的使用；
（二）不得影响交通安全设施、交通标志、交通管理设施的使用和道路交通安全；
（三）不得妨碍车站、机场、码头等交通场站的安全运行；
（四）不得超出建（构）筑物（含裙楼）顶部，属于坡屋顶的不得超过屋檐；
（五）不得危及户外广告设施载体安全；
（六）不得破坏城乡景观、建（构）筑物外观或者损害城乡容貌；
（七）不得违反设置方案或者技术规范确定的亮度控制要求；
（八）不得损毁绿地；
（九）不得妨碍建（构）筑物通风、采光，或者影响他人正常生产生活；
（十）不得妨碍河道行洪和堤防安全；
（十一）不得违反法律、法规关于户外广告设施设置的其他规定。
在高速公路和国道、省道、县道及其公路建筑控制区内设置户外广告设施，应当符合非公路标志设置的规定。
分项义务 · 「户外广告设施设置应当遵守下列规定：」
-/
def check_6686af0e959d_15 := review .obligation 11
theorem rule_6686af0e959d_15 (xs : List Item) :
    check_6686af0e959d_15 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_6686af0e959d_15 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_6686af0e959d_15 (List.replicate 11 .yes) = .clear := by decide
example : check_6686af0e959d_15 (List.replicate 11 .unknown) = .pending := by decide
example : check_6686af0e959d_15 (List.replicate 10 .no) = .wrongCount := by decide

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文
第三十条　招牌设置应当遵守下列规定：
（一）不得妨碍市政公共设施、消防设施、消防安全标志、应急疏散标志、无障碍设施的使用；
（二）不得在建（构）筑物（含裙楼）顶部设置，本条例第三十一条规定的情形除外；
（三）在墙体设置招牌的不得超出建（构）筑物（含裙楼）顶部，属于坡屋顶的不得超过屋檐；
（四）不得危及招牌设置载体安全；
（五）不得破坏城乡景观、建（构）筑物外观或者损害城乡容貌；
（六）不得妨碍他人正常生产生活；
（七）不得违反法律、法规关于招牌设置的其他规定。
分项义务 · 「招牌设置应当遵守下列规定：」
-/
def check_6686af0e959d_30 := review .obligation 7
theorem rule_6686af0e959d_30 (xs : List Item) :
    check_6686af0e959d_30 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6686af0e959d_30 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6686af0e959d_30 (List.replicate 7 .yes) = .clear := by decide
example : check_6686af0e959d_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_6686af0e959d_30 (List.replicate 6 .no) = .wrongCount := by decide

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文
第二条　本市行政区域内文物保护、管理、利用及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内文物保护、管理、利用及其相关活动，适用本条例。」
-/
def domain_306def16cd77_2 : Domain := ⟨"山东省", "聊城市", "文物保护、管理、利用及其相关活动", false⟩
def check_306def16cd77_2 := route domain_306def16cd77_2
theorem rule_306def16cd77_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_306def16cd77_2 p c fact other = .included ↔ territory domain_306def16cd77_2 p c ∧
    fact domain_306def16cd77_2.subject = .yes ∧ (domain_306def16cd77_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_306def16cd77_2 p c fact other
example : check_306def16cd77_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_306def16cd77_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_306def16cd77_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文
第二条　本条例适用于本市行政区域内的河流、湖泊、运河、渠道、水库、湿地、坑塘等地表水体和地下水体的水生态环境保护。
地域和事项 · 「本条例适用于本市行政区域内的河流、湖泊、运河、渠道、水库、湿地、坑塘等地表水体和地下水体的水生态环境保护。」
-/
def domain_c05b328b2e02_2 : Domain := ⟨"山东省", "聊城市", "的河流、湖泊、运河、渠道、水库、湿地、坑塘等地表水体和地下水体的水生态环境保护", false⟩
def check_c05b328b2e02_2 := route domain_c05b328b2e02_2
theorem rule_c05b328b2e02_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c05b328b2e02_2 p c fact other = .included ↔ territory domain_c05b328b2e02_2 p c ∧
    fact domain_c05b328b2e02_2.subject = .yes ∧ (domain_c05b328b2e02_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c05b328b2e02_2 p c fact other
example : check_c05b328b2e02_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_c05b328b2e02_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c05b328b2e02_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二条　本条例适用于本市行政区域内物业的管理及相关活动。
本条例所称物业管理是指业主通过委托物业服务人或者以自行管理的形式，对物业服务区域内的建筑物、构筑物及其配套的设施设备进行维修、养护，维护环境卫生和相关秩序的活动。
本条例所称物业服务人包括物业服务企业和其他管理人。
地域和事项 · 「本条例适用于本市行政区域内物业的管理及相关活动。」
-/
def domain_1d5ed61d42c6_2 : Domain := ⟨"山东省", "聊城市", "物业的管理及相关活动", false⟩
def check_1d5ed61d42c6_2 := route domain_1d5ed61d42c6_2
theorem rule_1d5ed61d42c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1d5ed61d42c6_2 p c fact other = .included ↔ territory domain_1d5ed61d42c6_2 p c ∧
    fact domain_1d5ed61d42c6_2.subject = .yes ∧ (domain_1d5ed61d42c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1d5ed61d42c6_2 p c fact other
example : check_1d5ed61d42c6_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_1d5ed61d42c6_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1d5ed61d42c6_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第二十五条　业主委员会是业主大会的执行机构，依照有关法律、法规和业主大会的授权开展活动，履行下列职责：
（一）召集并主持业主大会会议，报告物业管理的实施情况；
（二）定期向业主大会报告有关决定执行情况，提出物业管理建议；
（三）代表业主与业主大会选聘的物业服务人签订物业服务合同；
（四）及时了解业主、物业使用人的意见和建议，督促欠交物业服务费的业主限期交纳；
（五）监督和协助物业服务人履行物业服务合同；
（六）组织业主对物业共用部位、共用设施设备的维修、更新、改造方案进行书面确认，并监督实施；
（七）监督管理规约的实施；
（八）组织筹集专项维修资金；
（九）组织业主委员会换届和补选工作；
（十）完成业主大会交办的其他事项。
分项义务 · 「业主委员会是业主大会的执行机构，依照有关法律、法规和业主大会的授权开展活动，履行下列职责：」
-/
def check_1d5ed61d42c6_25 := review .obligation 10
theorem rule_1d5ed61d42c6_25 (xs : List Item) :
    check_1d5ed61d42c6_25 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_1d5ed61d42c6_25 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_1d5ed61d42c6_25 (List.replicate 10 .yes) = .clear := by decide
example : check_1d5ed61d42c6_25 (List.replicate 10 .unknown) = .pending := by decide
example : check_1d5ed61d42c6_25 (List.replicate 9 .no) = .wrongCount := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第三十二条　物业服务人应当遵守下列规定：
（一）严格执行国家、省、市规定的物业服务技术标准、服务规范；
（二）及时向业主、物业使用人告知安全合理使用物业的注意事项；
（三）按照法律、法规规定和合同约定，履行消防、电梯等公共安全设施管理和维护的相关义务，消除安全隐患；
（四）建立物业服务事项突发事件的应急处理机制和工作预案；
（五）在物业服务区域内公示服务监督电话，定期听取业主关于改进和完善服务的意见和建议，化解物业纠纷；
（六）配合有关部门、街道办事处、乡镇人民政府和居民委员会、村民委员会开展环境卫生、文明创建、志愿服务和物业管理相关工作。
分项义务 · 「物业服务人应当遵守下列规定：」
-/
def check_1d5ed61d42c6_32 := review .obligation 6
theorem rule_1d5ed61d42c6_32 (xs : List Item) :
    check_1d5ed61d42c6_32 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1d5ed61d42c6_32 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1d5ed61d42c6_32 (List.replicate 6 .yes) = .clear := by decide
example : check_1d5ed61d42c6_32 (List.replicate 6 .unknown) = .pending := by decide
example : check_1d5ed61d42c6_32 (List.replicate 5 .no) = .wrongCount := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第四十八条　物业服务区域内有下列情形之一的，可以应急使用专项维修资金：
（一）物业服务区域内发生的屋面、外墙防水严重损坏；
（二）电梯故障；
（三）消防设施出现功能障碍，存在火灾隐患；
（四）建筑外立面装饰和公共构件严重脱落松动；
（五）玻璃幕墙炸裂；
（六）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍；
（七）地下车库以及其他地下公共空间雨水倒灌；
（八）其它危及房屋安全和人身财产安全，需要实施应急维修、更新和改造的紧急情况。
前款规定的应急维修情形出现时，物业服务人或者相关业主应当立即报告业主委员会，经相关业主、业主委员会、物业服务人共同现场查验、确认后立即组织维修；未成立业主委员会的，应当立即向居民委员会或者村民委员会报告，经相关业主、物业服务人、居民委员会或者村民委员会共同现场查验、确认后立即组织维修。
列举情形之一 · 「物业服务区域内有下列情形之一的，可以应急使用专项维修资金：」
-/
def check_1d5ed61d42c6_48 := review .alternative 8
theorem rule_1d5ed61d42c6_48 (xs : List Item) :
    check_1d5ed61d42c6_48 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_1d5ed61d42c6_48 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_1d5ed61d42c6_48 (List.replicate 8 .no) = .clear := by decide
example : check_1d5ed61d42c6_48 (List.replicate 8 .unknown) = .pending := by decide
example : check_1d5ed61d42c6_48 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第六十条　街道办事处、乡镇人民政府履行下列职责：
（一）组织、指导本辖区内业主大会成立、业主委员会选举、换届和物业管理委员会的组建；
（二）指导、监督业主大会、业主委员会依法履行职责；
（三）指导、监督辖区内物业管理项目的移交和接管；
（四）统筹协调、监督管理辖区内物业管理活动，指导、监督业主和物业服务人依法履行义务，调处物业纠纷；
（五）依法履行其他物业服务监督管理职责。
未成立业主大会，发生重大事故或者紧急事件需要及时处理的，业主可以向街道办事处、乡镇人民政府反映，街道办事处、乡镇人民政府应当及时处理。
分项义务 · 「街道办事处、乡镇人民政府履行下列职责：」
-/
def check_1d5ed61d42c6_60 := review .obligation 5
theorem rule_1d5ed61d42c6_60 (xs : List Item) :
    check_1d5ed61d42c6_60 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1d5ed61d42c6_60 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1d5ed61d42c6_60 (List.replicate 5 .yes) = .clear := by decide
example : check_1d5ed61d42c6_60 (List.replicate 5 .unknown) = .pending := by decide
example : check_1d5ed61d42c6_60 (List.replicate 4 .no) = .wrongCount := by decide

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文
第六十一条　居民委员会、村民委员会履行下列职责：
（一）协助街道办事处、乡镇人民政府开展社区管理、社区服务中与物业管理有关的工作；
（二）指导、监督业主大会、业主委员会依法开展自治管理，就业主反映的物业管理事项向业主大会、业主委员会了解情况，引导其规范运作；
（三）指导、监督业主和物业服务人依法履行义务，调解物业纠纷；
（四）依法履行物业服务其他监督管理职责。
分项义务 · 「居民委员会、村民委员会履行下列职责：」
-/
def check_1d5ed61d42c6_61 := review .obligation 4
theorem rule_1d5ed61d42c6_61 (xs : List Item) :
    check_1d5ed61d42c6_61 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1d5ed61d42c6_61 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1d5ed61d42c6_61 (List.replicate 4 .yes) = .clear := by decide
example : check_1d5ed61d42c6_61 (List.replicate 4 .unknown) = .pending := by decide
example : check_1d5ed61d42c6_61 (List.replicate 3 .no) = .wrongCount := by decide

/- 《聊城市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
原文
第二条　本市行政区域内禁止燃放烟花爆竹的活动，适用本条例。
地域和事项 · 「本市行政区域内禁止燃放烟花爆竹的活动，适用本条例。」
-/
def domain_b47d31019182_2 : Domain := ⟨"山东省", "聊城市", "禁止燃放烟花爆竹的活动", false⟩
def check_b47d31019182_2 := route domain_b47d31019182_2
theorem rule_b47d31019182_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b47d31019182_2 p c fact other = .included ↔ territory domain_b47d31019182_2 p c ∧
    fact domain_b47d31019182_2.subject = .yes ∧ (domain_b47d31019182_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b47d31019182_2 p c fact other
example : check_b47d31019182_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_b47d31019182_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b47d31019182_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第三十五条　驾驶机动车在道路上行驶，应当遵守下列规定：
（一）进入导向车道后不得随意变更车道；
（二）行经没有交通信号的道路时，遇行人横过道路，应当避让；
（三）需要借用非机动车道、人行横道通行的，应当减速，让所借道路内行驶的车辆、行人先行，不得逆向行驶；
（四）通过有方向指示信号灯并设置待行区的交叉路口时，应当根据信号指示依次进入待行区停车等候；
（五）道路设有车辆左转借道口的，当借道口信号灯为红灯、左转车道内前方车辆未排至借道口时，后方车辆应当在左转车道内继续向前行驶，排队待转，不得在借道口处停车等候借道左转；
（六）不得在学校、住宅小区等禁鸣区域和禁鸣路段鸣喇叭；
（七）不得有吸烟、穿着拖鞋、拨打接听手持电话、查看信息、翻阅书籍和报刊资料、观看电视等妨碍安全驾驶的行为；
（八）等待通行信号时，不得允许乘车人上下车辆；
（九）不得用危险货物运输车牵引车辆；
（十）不得在道路上追逐竞驶；
（十一）不得在桥梁或者非指定的城市道路上试刹车。
分项义务 · 「驾驶机动车在道路上行驶，应当遵守下列规定：」
-/
def check_c558358b5288_35 := review .obligation 11
theorem rule_c558358b5288_35 (xs : List Item) :
    check_c558358b5288_35 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_c558358b5288_35 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_c558358b5288_35 (List.replicate 11 .yes) = .clear := by decide
example : check_c558358b5288_35 (List.replicate 11 .unknown) = .pending := by decide
example : check_c558358b5288_35 (List.replicate 10 .no) = .wrongCount := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第三十六条　机动车驾驶人使用远光灯应当遵守下列规定：
（一）在有路灯照明的城市道路上行驶时，不得使用远光灯；
（二）通过有交通信号灯的路口时不得使用远光灯；
（三）会车时，距相对方向来车一百五十米内不得使用远光灯；
（四）超车时，应当交替使用远近光灯；
（五）在没有中心隔离设施或者没有中心线的窄桥、窄路与非机动车会车时，不得使用远光灯。
分项义务 · 「机动车驾驶人使用远光灯应当遵守下列规定：」
-/
def check_c558358b5288_36 := review .obligation 5
theorem rule_c558358b5288_36 (xs : List Item) :
    check_c558358b5288_36 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c558358b5288_36 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c558358b5288_36 (List.replicate 5 .yes) = .clear := by decide
example : check_c558358b5288_36 (List.replicate 5 .unknown) = .pending := by decide
example : check_c558358b5288_36 (List.replicate 4 .no) = .wrongCount := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第四十二条　机动车停放应当遵守下列规定：
（一）在停车场或者交通标志、标线标明的道路停车泊位内停放；
（二）在道路停车泊位内，按顺行方向停放，车身不得超出停车泊位；
（三）借道进出停车场或者道路停车泊位，不得妨碍其他车辆或者行人正常通行；
（四）不得违反规定在医院、学校、大型商场等周边停放；
（五）不得违反规定在公园、广场等公共场所停放；
（六）不得长期持续占用城市道路停车泊位放置车辆。
分项义务 · 「机动车停放应当遵守下列规定：」
-/
def check_c558358b5288_42 := review .obligation 6
theorem rule_c558358b5288_42 (xs : List Item) :
    check_c558358b5288_42 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c558358b5288_42 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c558358b5288_42 (List.replicate 6 .yes) = .clear := by decide
example : check_c558358b5288_42 (List.replicate 6 .unknown) = .pending := by decide
example : check_c558358b5288_42 (List.replicate 5 .no) = .wrongCount := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第四十三条　驾驶自行车、电动自行车、人力三轮车等非机动车应当遵守下列规定：
（一）不得在机动车道内行驶；
（二）通过有交通信号控制的交叉路口，按照交通信号灯和交通标志、标线指示行驶，遇有停止信号时停车等候；
（三）行经人行横道时减速行驶，遇行人正在通过人行横道时停车让行；
（四）不得拨打接听手持电话，查看信息；
（五）不得超过法律规定的最高时速，不得违反规定载人、载物；
（六）电动自行车驾驶人以及乘坐人应当佩戴并正确使用安全头盔；
（七）经过泥泞、积水路段时，应当低速慢行，确保安全，防止污溅他人；
（八）按照规定停放，不得妨碍其他车辆和行人通行。
分项义务 · 「驾驶自行车、电动自行车、人力三轮车等非机动车应当遵守下列规定：」
-/
def check_c558358b5288_43 := review .obligation 8
theorem rule_c558358b5288_43 (xs : List Item) :
    check_c558358b5288_43 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c558358b5288_43 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c558358b5288_43 (List.replicate 8 .yes) = .clear := by decide
example : check_c558358b5288_43 (List.replicate 8 .unknown) = .pending := by decide
example : check_c558358b5288_43 (List.replicate 7 .no) = .wrongCount := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第四十四条　行人应当遵守下列规定：
（一）通过有交通信号灯的路口，按照交通信号灯的指示通行；
（二）不得跨越、倚坐道路隔离护栏（墩）等隔离设施；
（三）不得在车行道内停留、招呼车辆以及有其他妨碍道路交通安全的行为；
（四）不得在禁止停车的路段和逆行方向的道路一侧拦乘车辆；
（五）不得在机动车导向车道、机动车借道左转或者择机调头出口（护栏开口）横过道路；
（六）通过路口或者横过道路时，不得拨打接听手持电话、查看信息；
（七）通过路口或者横过道路时遇车辆停车等待，在确保安全的情况下应当快速通过。
分项义务 · 「行人应当遵守下列规定：」
-/
def check_c558358b5288_44 := review .obligation 7
theorem rule_c558358b5288_44 (xs : List Item) :
    check_c558358b5288_44 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c558358b5288_44 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c558358b5288_44 (List.replicate 7 .yes) = .clear := by decide
example : check_c558358b5288_44 (List.replicate 7 .unknown) = .pending := by decide
example : check_c558358b5288_44 (List.replicate 6 .no) = .wrongCount := by decide

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文
第五十八条　道路运输经营单位应当制定、落实车辆和驾驶人安全管理制度，并履行下列职责：
（一）设立交通安全管理机构或者确定专职管理人员；
（二）加强对驾驶人的道路交通安全教育；
（三）定期查验驾驶人驾驶资格，督促驾驶人及时处理道路交通安全违法行为、交通事故和参加机动车驾驶证审验；
（四）对车辆安全隐患进行排查和消除；
（五）协助有关部门处理道路交通事故。
道路运输经营单位发现驾驶人有饮酒、服用毒品或者长期服用依赖性精神药品成瘾尚未戒除的，不得安排其驾驶机动车。
分项义务 · 「道路运输经营单位应当制定、落实车辆和驾驶人安全管理制度，并履行下列职责：」
-/
def check_c558358b5288_58 := review .obligation 5
theorem rule_c558358b5288_58 (xs : List Item) :
    check_c558358b5288_58 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c558358b5288_58 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c558358b5288_58 (List.replicate 5 .yes) = .clear := by decide
example : check_c558358b5288_58 (List.replicate 5 .unknown) = .pending := by decide
example : check_c558358b5288_58 (List.replicate 4 .no) = .wrongCount := by decide

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文
第二条　本市行政区域内黄河水资源的节约集约利用及其监督管理活动，适用本办法。
地域和事项 · 「本市行政区域内黄河水资源的节约集约利用及其监督管理活动，适用本办法。」
-/
def domain_6f6df8c23dc0_2 : Domain := ⟨"山东省", "聊城市", "黄河水资源的节约集约利用及其监督管理活动", false⟩
def check_6f6df8c23dc0_2 := route domain_6f6df8c23dc0_2
theorem rule_6f6df8c23dc0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f6df8c23dc0_2 p c fact other = .included ↔ territory domain_6f6df8c23dc0_2 p c ∧
    fact domain_6f6df8c23dc0_2.subject = .yes ∧ (domain_6f6df8c23dc0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f6df8c23dc0_2 p c fact other
example : check_6f6df8c23dc0_2 "山东省" "聊城市" (fun _ => .yes) .no = .included := by decide
example : check_6f6df8c23dc0_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f6df8c23dc0_2 "山东省" "聊城市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
