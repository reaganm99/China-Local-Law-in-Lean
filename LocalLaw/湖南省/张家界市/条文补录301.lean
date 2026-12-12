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

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文
第六条　县（区）以上人民政府有关部门应当履行下列职责：
（一）自然资源部门负责统筹城乡建筑风貌管理工作，承担本条例的组织实施工作，组织制定并发布城乡建筑风貌专项规划及相关技术导则，对建设项目批后建筑风貌实施监管；
（二）住房和城乡建设部门负责对城乡房屋建设、装饰装修等建筑活动的安全与质量进行监督管理，编制村民建房标准图集，管理乡村建设工匠；
（三）农业农村部门负责村民自建房宅基地监督管理，组织、协调改善乡村人居环境的相关工作；
（四）城市管理部门负责对城市规划区范围内的户外广告招牌、景观照明等建筑风貌要素实施监督管理，对建设项目竣工验收投入使用后的建筑风貌实施监管；
（五）公安、林业、水利、财政、人社、应急管理、消防救援、市场监管、生态环境、交通运输、文化旅游、民族宗教等部门应当按照各自职责，做好城乡建筑风貌管理工作。
分项义务 · 「县（区）以上人民政府有关部门应当履行下列职责：」
-/
def check_bad13381ab3a_6 := review .obligation 5
theorem rule_bad13381ab3a_6 (xs : List Item) :
    check_bad13381ab3a_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_bad13381ab3a_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_bad13381ab3a_6 (List.replicate 5 .yes) = .clear := by decide
example : check_bad13381ab3a_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_bad13381ab3a_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第二条　本市行政区域内户外广告和招牌的设置及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内户外广告和招牌的设置及其监督管理，适用本条例。」
-/
def domain_e14654e20914_2 : Domain := ⟨"湖南省", "张家界市", "户外广告和招牌的设置及其监督管理", false⟩
def check_e14654e20914_2 := route domain_e14654e20914_2
theorem rule_e14654e20914_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e14654e20914_2 p c fact other = .included ↔ territory domain_e14654e20914_2 p c ∧
    fact domain_e14654e20914_2.subject = .yes ∧ (domain_e14654e20914_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e14654e20914_2 p c fact other
example : check_e14654e20914_2 "湖南省" "张家界市" (fun _ => .yes) .no = .included := by decide
example : check_e14654e20914_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e14654e20914_2 "湖南省" "张家界市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十一条　户外广告设置应当符合下列规定：
（一）中华人民共和国城市容貌标准；
（二）户外广告和招牌设置专项规划；
（三）户外广告设施技术规范；
（四）本地旅游城市特色和风貌；
（五）环保和节能要求；
（六）法律法规规定的其他要求。
分项义务 · 「户外广告设置应当符合下列规定：」
-/
def check_e14654e20914_11 := review .obligation 6
theorem rule_e14654e20914_11 (xs : List Item) :
    check_e14654e20914_11 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e14654e20914_11 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e14654e20914_11 (List.replicate 6 .yes) = .clear := by decide
example : check_e14654e20914_11 (List.replicate 6 .unknown) = .pending := by decide
example : check_e14654e20914_11 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十二条　招牌设置应当符合下列规定：
（一）户外广告和招牌设置专项规划；
（二）本地旅游城市特色与民族风貌；
（三）不得突破建筑物规划控制性要求；
（四）不得在建筑物顶部或者超出建筑物外轮廓线设置；
（五）不得妨碍建筑物的通风、采光，不得影响居民的正常生活；
（六）与相邻招牌的高度、规格、造型、色彩相协调；
（七）除临街底层经营性用房外，由多个单位共用同一建筑物的，应当统一规划、规范设置；
（八）法律法规规定的其他要求。
分项义务 · 「招牌设置应当符合下列规定：」
-/
def check_e14654e20914_12 := review .obligation 8
theorem rule_e14654e20914_12 (xs : List Item) :
    check_e14654e20914_12 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e14654e20914_12 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e14654e20914_12 (List.replicate 8 .yes) = .clear := by decide
example : check_e14654e20914_12 (List.replicate 8 .unknown) = .pending := by decide
example : check_e14654e20914_12 (List.replicate 7 .no) = .wrongCount := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十五条　申请办理大型户外广告设施设置许可，应当提交下列材料：
（一）大型户外广告设施设置申请表；
（二）营业执照或者其他合法有效的主体资格证明；
（三）大型户外广告设施设置设计图和效果图；
（四）大型户外广告设施载体使用协议等使用权证明文件；
（五）户外广告设施制作说明以及安全维护措施；
（六）法律法规规定的其他材料。
分项义务 · 「申请办理大型户外广告设施设置许可，应当提交下列材料：」
-/
def check_e14654e20914_15 := review .obligation 6
theorem rule_e14654e20914_15 (xs : List Item) :
    check_e14654e20914_15 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e14654e20914_15 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e14654e20914_15 (List.replicate 6 .yes) = .clear := by decide
example : check_e14654e20914_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_e14654e20914_15 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家界市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8a770f7a30
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_9cc4ad6b4b80_2 : Domain := ⟨"湖南省", "张家界市", "扬尘污染防治及其监督管理活动", false⟩
def check_9cc4ad6b4b80_2 := route domain_9cc4ad6b4b80_2
theorem rule_9cc4ad6b4b80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9cc4ad6b4b80_2 p c fact other = .included ↔ territory domain_9cc4ad6b4b80_2 p c ∧
    fact domain_9cc4ad6b4b80_2.subject = .yes ∧ (domain_9cc4ad6b4b80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9cc4ad6b4b80_2 p c fact other
example : check_9cc4ad6b4b80_2 "湖南省" "张家界市" (fun _ => .yes) .no = .included := by decide
example : check_9cc4ad6b4b80_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9cc4ad6b4b80_2 "湖南省" "张家界市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文
第二条　本条例适用于本市行政区域内的文明行为促进活动。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会道德、公序良俗和文明旅游的要求，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进活动。」
-/
def domain_6ec67b33b8f9_2 : Domain := ⟨"湖南省", "张家界市", "的文明行为促进活动", false⟩
def check_6ec67b33b8f9_2 := route domain_6ec67b33b8f9_2
theorem rule_6ec67b33b8f9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6ec67b33b8f9_2 p c fact other = .included ↔ territory domain_6ec67b33b8f9_2 p c ∧
    fact domain_6ec67b33b8f9_2.subject = .yes ∧ (domain_6ec67b33b8f9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6ec67b33b8f9_2 p c fact other
example : check_6ec67b33b8f9_2 "湖南省" "张家界市" (fun _ => .yes) .no = .included := by decide
example : check_6ec67b33b8f9_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6ec67b33b8f9_2 "湖南省" "张家界市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文
第四条　市和县(区)精神文明建设指导委员会统一领导本行政区域内的文明行为促进工作。
市和县(区)精神文明建设指导委员会办公室（以下简称文明办）具体负责本行政区域内的文明行为促进工作，履行下列职责：
(一)拟定文明行为促进工作相关制度和计划；
(二)指导、协调相关单位开展文明行为促进工作；
(三)督促、检查文明行为促进工作落实情况；
(四)督导相关单位受理并按照规定办理有关建议、投诉；
(五)定期评估和通报本条例的实施情况；
(六)其他有关文明行为促进工作。
分项义务 · 「市和县(区)精神文明建设指导委员会办公室（以下简称文明办）具体负责本行政区域内的文明行为促进工作，履行下列职责：」
-/
def check_6ec67b33b8f9_4 := review .obligation 6
theorem rule_6ec67b33b8f9_4 (xs : List Item) :
    check_6ec67b33b8f9_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_6ec67b33b8f9_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_6ec67b33b8f9_4 (List.replicate 6 .yes) = .clear := by decide
example : check_6ec67b33b8f9_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_6ec67b33b8f9_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第二条　本市行政区域内停车设施的规划、建设、管理，以及机动车停放管理、服务等活动，适用本条例。
地域和事项 · 「本市行政区域内停车设施的规划、建设、管理，以及机动车停放管理、服务等活动，适用本条例。」
-/
def domain_ccf69c6c2aaf_2 : Domain := ⟨"湖南省", "张家界市", "停车设施的规划、建设、管理，以及机动车停放管理、服务等活动", false⟩
def check_ccf69c6c2aaf_2 := route domain_ccf69c6c2aaf_2
theorem rule_ccf69c6c2aaf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ccf69c6c2aaf_2 p c fact other = .included ↔ territory domain_ccf69c6c2aaf_2 p c ∧
    fact domain_ccf69c6c2aaf_2.subject = .yes ∧ (domain_ccf69c6c2aaf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ccf69c6c2aaf_2 p c fact other
example : check_ccf69c6c2aaf_2 "湖南省" "张家界市" (fun _ => .yes) .no = .included := by decide
example : check_ccf69c6c2aaf_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ccf69c6c2aaf_2 "湖南省" "张家界市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第十六条　公共停车场收取停车费的应当遵守下列规定：
（一）在显著位置明示停车场名称、开放时间、定价方式、收费单位、收费依据、收费标准、泊位数量、免费情形以及服务和投诉电话；
（二）制定并落实经营服务、车辆停放、安全保障等管理制度和突发事件应急预案；
（三）按照规范设置交通标志、标线，配置监控、照明、消防、排水、通风等必要的设施，并定期维护保养，确保设施正常使用；
（四）按照明示的收费标准收费，并出具合法的收费票据；
（五）不得无正当理由拒绝车辆停放；
（六）法律法规其他相关规定。
分项义务 · 「公共停车场收取停车费的应当遵守下列规定：」
-/
def check_ccf69c6c2aaf_16 := review .obligation 6
theorem rule_ccf69c6c2aaf_16 (xs : List Item) :
    check_ccf69c6c2aaf_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_ccf69c6c2aaf_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_ccf69c6c2aaf_16 (List.replicate 6 .yes) = .clear := by decide
example : check_ccf69c6c2aaf_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_ccf69c6c2aaf_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第二条　本市行政区域内的爱国卫生工作及其监督管理，适用本条例。
本条例所称爱国卫生工作，是指为改善卫生环境，倡导健康行为和生活方式，消除健康危害因素，预防和控制疾病，提高全民健康水平而开展的社会性、群众性卫生活动。
地域和事项 · 「本市行政区域内的爱国卫生工作及其监督管理，适用本条例。」
-/
def domain_ee65727510aa_2 : Domain := ⟨"湖南省", "张家界市", "的爱国卫生工作及其监督管理", false⟩
def check_ee65727510aa_2 := route domain_ee65727510aa_2
theorem rule_ee65727510aa_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee65727510aa_2 p c fact other = .included ↔ territory domain_ee65727510aa_2 p c ∧
    fact domain_ee65727510aa_2.subject = .yes ∧ (domain_ee65727510aa_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee65727510aa_2 p c fact other
example : check_ee65727510aa_2 "湖南省" "张家界市" (fun _ => .yes) .no = .included := by decide
example : check_ee65727510aa_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee65727510aa_2 "湖南省" "张家界市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文
第二条　本规定适用于本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置及其监督管理等活动。
本规定所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本规定适用于本市行政区域内生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置及其监督管理等活动。」
-/
def domain_c0c05191171b_2 : Domain := ⟨"湖南省", "张家界市", "生活垃圾源头减量、分类投放、分类收集、分类运输、分类处置及其监督管理等活动", false⟩
def check_c0c05191171b_2 := route domain_c0c05191171b_2
theorem rule_c0c05191171b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c0c05191171b_2 p c fact other = .included ↔ territory domain_c0c05191171b_2 p c ∧
    fact domain_c0c05191171b_2.subject = .yes ∧ (domain_c0c05191171b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c0c05191171b_2 p c fact other
example : check_c0c05191171b_2 "湖南省" "张家界市" (fun _ => .yes) .no = .included := by decide
example : check_c0c05191171b_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c0c05191171b_2 "湖南省" "张家界市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文
第五条　相关部门应当履行下列职责：
（一）城市管理部门主管生活垃圾分类管理工作，负责生活垃圾管理工作的督促指导以及生活垃圾分类投放、收集、运输、处置的监督管理等工作，制定、调整、公布生活垃圾分类指南，组织编制城市生活垃圾治理专项规划，开展城市生活垃圾设施的日常管理；
（二）住房和城乡建设部门或者区（县）人民政府确定的其他部门负责建设或指导建设城乡生活垃圾分类收集、处置设施，监督农村地区垃圾中转站之前的生活垃圾分类投放、清扫、收集、运输工作，督促物业服务企业开展生活垃圾分类管理工作；
（三）生态环境部门负责对生活垃圾污染环境防治工作以及有害垃圾贮存、运输、处置全过程监督管理；
（四）商务部门负责对再生资源回收利用进行监督管理，按照再生资源回收产业政策、回收标准负责制定和实施本辖区回收行业发展规划，推进农贸市场、超市等开展生活垃圾源头减量和分类工作；
（五）发改、教育、财政、工信、农业农村、民政、自然资源和规划、交通运输、文化旅游广电体育、卫健、市场监管、机关事务管理、邮政管理、供销等有关部门在各自职责范围内做好生活垃圾分类管理工作。
城市管理部门会同生态环境、商务、市场监管、机关事务管理等部门加强生活垃圾全过程联合监管。城市管理、市场监管等部门应当将厨余垃圾的处理和流向纳入日常监督管理范围；城市管理、公安、交通等部门应当加强对厨余垃圾收运车辆的执法检查。
分项义务 · 「相关部门应当履行下列职责：」
-/
def check_c0c05191171b_5 := review .obligation 5
theorem rule_c0c05191171b_5 (xs : List Item) :
    check_c0c05191171b_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c0c05191171b_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c0c05191171b_5 (List.replicate 5 .yes) = .clear := by decide
example : check_c0c05191171b_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_c0c05191171b_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文
第十二条　管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放日常管理制度，在显著位置公示管理责任人和收运责任人联系方式、各类生活垃圾的生活垃圾分类指南、投放时间、投放地点、投放方式等；
（二）开展生活垃圾分类宣传和投放指导，对不符合分类投放要求的行为进行劝阻；
（三）合理设置生活垃圾分类投放收集容器，保持收集设施、收集容器清洁完好及周边环境整洁，出现破旧、污损或者数量不足的，及时维修、更换、清洗或者补设；
（四）将分类投放的生活垃圾分类集中收置，并交由符合规定的单位收集运输；
（五）及时制止混合已分类投放的生活垃圾的行为；
（六）法律、法规和规章规定的其他职责。
分项义务 · 「管理责任人应当履行下列职责：」
-/
def check_c0c05191171b_12 := review .obligation 6
theorem rule_c0c05191171b_12 (xs : List Item) :
    check_c0c05191171b_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c0c05191171b_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c0c05191171b_12 (List.replicate 6 .yes) = .clear := by decide
example : check_c0c05191171b_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_c0c05191171b_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文
第十四条　生活垃圾应当进行资源化、无害化处置。可回收物采用资源化利用方式处置；有害垃圾、厨余垃圾、其他垃圾分别交由具备相应条件的单位进行处置，有害垃圾中属于危险废物的，由具有危险废物处置资质的单位进行处置。
生活垃圾分类处置单位应当遵守下列规定：
（一）按照国家、省有关规定和技术标准分类处置生活垃圾；
（二）确保设施设备安全运行，对接收的已分类的生活垃圾及时进行分类处置，防止或者减少对周边环境造成污染；
（三）建立管理台账，记录每日接收、处置生活垃圾的种类、数量，以及资源化利用产品质量检验报告、出厂销售流向等情况；
（四）按照国家有关规定，安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时公开，监测设备应当与生态环境主管部门的监控设备联网；
（五）遵守安全生产管理相关法律法规，安全处置已分类的生活垃圾，制定应对设施故障、事故等突发事件的应急预案；
（六）有关生活垃圾分类处置的其他规定。
处置单位发现收集、运输单位交付的生活垃圾不符合分类要求的，可以要求生活垃圾收集、运输单位进行分拣，拒不分类的，可以拒绝接收，并向城市管理部门报告。城市管理部门应当及时处置。
分项义务 · 「生活垃圾分类处置单位应当遵守下列规定：」
-/
def check_c0c05191171b_14 := review .obligation 6
theorem rule_c0c05191171b_14 (xs : List Item) :
    check_c0c05191171b_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c0c05191171b_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c0c05191171b_14 (List.replicate 6 .yes) = .clear := by decide
example : check_c0c05191171b_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_c0c05191171b_14 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement
