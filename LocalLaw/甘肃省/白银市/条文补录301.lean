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

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_e4ca6d605263_3 := review .obligation 7
theorem rule_e4ca6d605263_3 (xs : List Item) :
    check_e4ca6d605263_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e4ca6d605263_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e4ca6d605263_3 (List.replicate 7 .yes) = .clear := by decide
example : check_e4ca6d605263_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_e4ca6d605263_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
原文
第二条　本市行政区域内农作物秸秆露天禁烧、利用及其监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内农作物秸秆露天禁烧、利用及其监督管理工作，适用本条例。」
-/
def domain_16ae6e7e3757_2 : Domain := ⟨"甘肃省", "白银市", "农作物秸秆露天禁烧、利用及其监督管理工作", false⟩
def check_16ae6e7e3757_2 := route domain_16ae6e7e3757_2
theorem rule_16ae6e7e3757_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16ae6e7e3757_2 p c fact other = .included ↔ territory domain_16ae6e7e3757_2 p c ∧
    fact domain_16ae6e7e3757_2.subject = .yes ∧ (domain_16ae6e7e3757_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16ae6e7e3757_2 p c fact other
example : check_16ae6e7e3757_2 "甘肃省" "白银市" (fun _ => .yes) .no = .included := by decide
example : check_16ae6e7e3757_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16ae6e7e3757_2 "甘肃省" "白银市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第二条　本办法适用于本市行政区域内管廊的规划、建设、运营、维护、管理等活动。
地域和事项 · 「本办法适用于本市行政区域内管廊的规划、建设、运营、维护、管理等活动。」
-/
def domain_f63c41f8068a_2 : Domain := ⟨"甘肃省", "白银市", "管廊的规划、建设、运营、维护、管理等活动", false⟩
def check_f63c41f8068a_2 := route domain_f63c41f8068a_2
theorem rule_f63c41f8068a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f63c41f8068a_2 p c fact other = .included ↔ territory domain_f63c41f8068a_2 p c ∧
    fact domain_f63c41f8068a_2.subject = .yes ∧ (domain_f63c41f8068a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f63c41f8068a_2 p c fact other
example : check_f63c41f8068a_2 "甘肃省" "白银市" (fun _ => .yes) .no = .included := by decide
example : check_f63c41f8068a_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f63c41f8068a_2 "甘肃省" "白银市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文
第二十三条　管线单位应当履行下列职责：
（一）建立健全安全责任制，配合管廊运营管理单位做好管廊的安全运行工作；
（二）制定管线应急预案，并抄送管廊运营管理单位；
（三）负责组织各自管线的入廊敷设、竣工验收、迁移、变更、废弃、巡查、养护和维修，严格执行相关安全技术规程；
（四）编制并实施管廊内管线的维护和巡检计划，接受管廊运营管理单位的监督以及有关行政主管部门的监督检查；
（五）在管廊内实施明火作业的，应当事先报告有关行政主管部门，制定安全施工方案和应急预案，落实安全责任；
（六）应当履行的其他职责。
分项义务 · 「管线单位应当履行下列职责：」
-/
def check_f63c41f8068a_23 := review .obligation 6
theorem rule_f63c41f8068a_23 (xs : List Item) :
    check_f63c41f8068a_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f63c41f8068a_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f63c41f8068a_23 (List.replicate 6 .yes) = .clear := by decide
example : check_f63c41f8068a_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_f63c41f8068a_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文
第二条　本条例适用于本市行政区域内的城市管理综合执法及其监督管理活动。
本条例所称的城市管理综合执法，是指城市管理综合执法部门依法相对集中行使有关行政管理部门在城市管理领域的全部或者部分行政处罚权和采取相关的行政检查、行政强制措施的行为。
地域和事项 · 「本条例适用于本市行政区域内的城市管理综合执法及其监督管理活动。」
-/
def domain_8915c30b0427_2 : Domain := ⟨"甘肃省", "白银市", "的城市管理综合执法及其监督管理活动", false⟩
def check_8915c30b0427_2 := route domain_8915c30b0427_2
theorem rule_8915c30b0427_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8915c30b0427_2 p c fact other = .included ↔ territory domain_8915c30b0427_2 p c ∧
    fact domain_8915c30b0427_2.subject = .yes ∧ (domain_8915c30b0427_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8915c30b0427_2 p c fact other
example : check_8915c30b0427_2 "甘肃省" "白银市" (fun _ => .yes) .no = .included := by decide
example : check_8915c30b0427_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8915c30b0427_2 "甘肃省" "白银市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文
第二十二条　城市管理综合执法人员有下列情形之一的，应当自行回避：
（一）是当事人或者当事人的近亲属；
（二）本人或者近亲属与案件有利害关系；
（三）与当事人有其他关系，可能影响案件公正处理的。
有前款规定情形之一的，当事人及其法定代理人有权申请回避。
列举情形之一 · 「城市管理综合执法人员有下列情形之一的，应当自行回避：」
-/
def check_8915c30b0427_22 := review .alternative 3
theorem rule_8915c30b0427_22 (xs : List Item) :
    check_8915c30b0427_22 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8915c30b0427_22 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8915c30b0427_22 (List.replicate 3 .no) = .clear := by decide
example : check_8915c30b0427_22 (List.replicate 3 .unknown) = .pending := by decide
example : check_8915c30b0427_22 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文
第十四条　承办单位应当遵守下列规定：
（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况，告知办理程序及期限；
（二）依法履行职责，限时办结；
（三）限时向诉求人和平台反馈办理情况；
（四）不得泄露诉求人要求保密或者不宜公开的内容；
（五）其他应当遵守的规定。
分项义务 · 「承办单位应当遵守下列规定：」
-/
def check_6a8630801f77_14 := review .obligation 5
theorem rule_6a8630801f77_14 (xs : List Item) :
    check_6a8630801f77_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6a8630801f77_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6a8630801f77_14 (List.replicate 5 .yes) = .clear := by decide
example : check_6a8630801f77_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_6a8630801f77_14 (List.replicate 4 .no) = .wrongCount := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文
第五条　市、县（区）人民政府领导本行政区域内的爱国卫生工作。
市、县（区）卫生健康主管部门负责爱国卫生工作的组织协调和监督管理工作，履行下列职责：
（一）宣传贯彻爱国卫生工作的有关法律、法规、规章和政策，开展公众卫生意识教育；
（二）制定爱国卫生工作规划计划，组织、动员、指导和协调爱国卫生工作，督促各部门各单位履行所承担的爱国卫生工作职责，对社会卫生状况进行监督、检查和评价；
（三）组织开展爱国卫生工作的学习培训和交流合作；
（四）受理爱国卫生工作的建议和投诉，协调、督促解决群众反映的问题；
（五）完成同级人民政府交办的其他爱国卫生方面的工作。
国家机关、社会团体、企业事业单位和其他组织可以根据实际情况设立爱国卫生工作组织或者确定专人负责本单位的爱国卫生工作。
分项义务 · 「市、县（区）卫生健康主管部门负责爱国卫生工作的组织协调和监督管理工作，履行下列职责：」
-/
def check_e01d2490cd33_5 := review .obligation 5
theorem rule_e01d2490cd33_5 (xs : List Item) :
    check_e01d2490cd33_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e01d2490cd33_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e01d2490cd33_5 (List.replicate 5 .yes) = .clear := by decide
example : check_e01d2490cd33_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_e01d2490cd33_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文
第九条　城市环境卫生治理应当符合下列要求：
（一）街道、广场、车站等公共区域干净整洁；
（二）城市建筑外立面、商铺等悬挂牌匾规范，敷设线网有序、整齐；
（三）公共厕所、环卫设施满足需要，布局合理，管理规范；
（四）垃圾、污水、粪便无害化处理设施齐备，运行管理符合国家有关规定；
（五）生活饮用水水质符合国家卫生标准；
（六）农贸市场环境卫生、活禽交易、标准化建设等符合国家有关规定；
（七）建筑施工现场环境卫生符合国家有关规定；
（八）居民区庭院、楼道干净整洁，无违规饲养禽畜；
（九）法律法规规定的其他环境卫生要求。
分项义务 · 「城市环境卫生治理应当符合下列要求：」
-/
def check_e01d2490cd33_9 := review .obligation 9
theorem rule_e01d2490cd33_9 (xs : List Item) :
    check_e01d2490cd33_9 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_e01d2490cd33_9 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_e01d2490cd33_9 (List.replicate 9 .yes) = .clear := by decide
example : check_e01d2490cd33_9 (List.replicate 9 .unknown) = .pending := by decide
example : check_e01d2490cd33_9 (List.replicate 8 .no) = .wrongCount := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文
第十条　农村环境卫生治理应当符合下列要求：
（一）路边、河边、桥边等公共环境无暴露的生活垃圾和建筑垃圾；
（二）河道、水塘、水沟等水体无漂浮垃圾；
（三）农户房前屋后整洁干净，无乱堆乱放乱搭乱建；
（四）生活饮用水水质符合国家卫生标准；
（五）村内家畜家禽实行圈养；
（六）户内厕所达到卫生厕所标准；
（七）主干道路无土堆、粪堆、柴草堆及污水坑；
（八）法律法规规定的其他环境卫生要求。
分项义务 · 「农村环境卫生治理应当符合下列要求：」
-/
def check_e01d2490cd33_10 := review .obligation 8
theorem rule_e01d2490cd33_10 (xs : List Item) :
    check_e01d2490cd33_10 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_e01d2490cd33_10 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_e01d2490cd33_10 (List.replicate 8 .yes) = .clear := by decide
example : check_e01d2490cd33_10 (List.replicate 8 .unknown) = .pending := by decide
example : check_e01d2490cd33_10 (List.replicate 7 .no) = .wrongCount := by decide

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文
第十一条　旅游景区环境卫生治理应当符合下列要求：
（一）环境整洁，无垃圾和其他废弃物；
（二）供游人游览休憩的设施设备完好、整洁，建筑物墙壁无乱刻乱画；
（三）河、湖等水域无倾倒的废弃物和超标排放污水，保持水面清洁；
（四）垃圾箱、果皮箱等设置规范，标识明显，清理及时；
（五）公共厕所（含残疾人蹲位）布局合理，标识标准规范；
（六）食品安全符合国家有关规定；
（七）法律法规规定的其他环境卫生要求。
分项义务 · 「旅游景区环境卫生治理应当符合下列要求：」
-/
def check_e01d2490cd33_11 := review .obligation 7
theorem rule_e01d2490cd33_11 (xs : List Item) :
    check_e01d2490cd33_11 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e01d2490cd33_11 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e01d2490cd33_11 (List.replicate 7 .yes) = .clear := by decide
example : check_e01d2490cd33_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_e01d2490cd33_11 (List.replicate 6 .no) = .wrongCount := by decide

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文
第二条　本市行政区域内黄河文化的保护传承弘扬活动，适用本条例。
本条例所称黄河文化，包括：
（一）文物；
（二）古生物化石遗址、水文化遗产、农耕文化遗产、工业文化遗产；
（三）历史文化名城名镇名村、历史文化街区、历史建筑、城址遗存、传统村落、传统街巷和少数民族特色村寨；
（四）具有革命纪念意义的旧址、遗址、纪念设施或者场所和实物；
（五）传统戏剧、曲艺、音乐、舞蹈、美术、书法、雕塑、民间文学、医药、体育、游艺、饮食以及传统礼仪、民间节庆等；
（六）地方特有的传统工艺和制作技艺；
（七）传统地名、地方特有的语言；
（八）反映社会发展变迁的重大历史事件和历史文化名人的典籍、档案、书画音像、手稿抄本、口传文化等资料；
（九）具有黄河文化特征的文化景观；
（十）其他需要保护传承弘扬的黄河文化。
法律、法规对黄河文化的保护传承弘扬活动已有规定的，依照其规定执行。
地域和事项 · 「本市行政区域内黄河文化的保护传承弘扬活动，适用本条例。」
-/
def domain_4f6fbe856662_2 : Domain := ⟨"甘肃省", "白银市", "黄河文化的保护传承弘扬活动", false⟩
def check_4f6fbe856662_2 := route domain_4f6fbe856662_2
theorem rule_4f6fbe856662_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f6fbe856662_2 p c fact other = .included ↔ territory domain_4f6fbe856662_2 p c ∧
    fact domain_4f6fbe856662_2.subject = .yes ∧ (domain_4f6fbe856662_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f6fbe856662_2 p c fact other
example : check_4f6fbe856662_2 "甘肃省" "白银市" (fun _ => .yes) .no = .included := by decide
example : check_4f6fbe856662_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f6fbe856662_2 "甘肃省" "白银市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
