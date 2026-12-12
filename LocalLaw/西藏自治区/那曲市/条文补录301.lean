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

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律法规规定，坚持社会主义核心价值观，符合社会主义道德规范，维护公序良俗，引领社会风尚，加强民族团结，推动新时代社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_ab5c970de08e_2 : Domain := ⟨"西藏自治区", "那曲市", "的文明行为促进工作", false⟩
def check_ab5c970de08e_2 := route domain_ab5c970de08e_2
theorem rule_ab5c970de08e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ab5c970de08e_2 p c fact other = .included ↔ territory domain_ab5c970de08e_2 p c ∧
    fact domain_ab5c970de08e_2.subject = .yes ∧ (domain_ab5c970de08e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ab5c970de08e_2 p c fact other
example : check_ab5c970de08e_2 "西藏自治区" "那曲市" (fun _ => .yes) .no = .included := by decide
example : check_ab5c970de08e_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ab5c970de08e_2 "西藏自治区" "那曲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文
第六十九条　国家机关、社会团体、企业事业组织以及公民发现本市地方性法规的内容有下列情形之一的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议：
（一）同宪法、法律、行政法规和自治区的地方性法规相抵触的；
（二）与本市其他地方性法规不协调的；
（三）不适应新的形势要求的。
市人民代表大会专门委员会、常务委员会工作机构应当根据各自职责范围分别对有关地方性法规定期进行清理。发现本市地方性法规的内容有前款所列情形之一的，应当及时提出处理意见。
地方性法规清理情况以及处理意见应当向主任会议报告。经主任会议同意的地方性法规清理意见，作为立法规划和立法计划编制和调整的依据。
列举情形之一 · 「国家机关、社会团体、企业事业组织以及公民发现本市地方性法规的内容有下列情形之一的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议：」
-/
def check_ad4a4313dbf9_69 := review .alternative 3
theorem rule_ad4a4313dbf9_69 (xs : List Item) :
    check_ad4a4313dbf9_69 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_ad4a4313dbf9_69 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_ad4a4313dbf9_69 (List.replicate 3 .no) = .clear := by decide
example : check_ad4a4313dbf9_69 (List.replicate 3 .unknown) = .pending := by decide
example : check_ad4a4313dbf9_69 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第十一条　市、县（区）人民政府市容和环境卫生主管部门应当履行下列职责：
（一）编制本行政区域的市容和环境卫生管理工作计划；
（二）编制城市道路和公共区域清扫、保洁以及生活垃圾收集、运输、处理等环境卫生定额标准和作业规范；
（三）组织落实、监督检查本行政区域内的市容和环境卫生管理工作；
（四）开展市容和环境卫生管理相关法律、法规、规章、政策和科学知识的宣传教育工作；
（五）其他应当依法履行的职责。
分项义务 · 「市、县（区）人民政府市容和环境卫生主管部门应当履行下列职责：」
-/
def check_758078a36296_11 := review .obligation 5
theorem rule_758078a36296_11 (xs : List Item) :
    check_758078a36296_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_758078a36296_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_758078a36296_11 (List.replicate 5 .yes) = .clear := by decide
example : check_758078a36296_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_758078a36296_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第二十条　街道两侧及公共场地范围内禁止下列行为：
（一）擅自堆放物料、搭建建（构）筑物或者其他设施；
（二）临街商户超出经营场所经营作业；
（三）擅自设置地桩、地锁、隔离墩等障碍物；
（四）擅自涂改停车泊位标线；
（五）在护栏、树木等处晾晒或者吊挂物品；
（六）法律法规禁止的其他行为。
经批准临时占用广场、公园等公共场所举办文化、商业等活动的，举办单位应当按照要求设置临时环境卫生设施，及时清除产生的垃圾等废弃物；活动结束后，应当及时清除设置的临时设施，恢复原貌。
分项禁止 · 「街道两侧及公共场地范围内禁止下列行为：」
-/
def check_758078a36296_20 := review .prohibition 6
theorem rule_758078a36296_20 (xs : List Item) :
    check_758078a36296_20 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_758078a36296_20 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_758078a36296_20 (List.replicate 6 .no) = .clear := by decide
example : check_758078a36296_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_758078a36296_20 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文
第二条　本市行政区域内那曲冬虫夏草的保护、管理及其他相关活动，适用本条例。
本条例所称那曲冬虫夏草，是指在本市色尼区、嘉黎县、比如县、索县、巴青县、聂荣县等国家公告的地理标志产品西藏那曲冬虫夏草产地范围内天然生长的国家二级保护野生植物冬虫夏草。
地域和事项 · 「本市行政区域内那曲冬虫夏草的保护、管理及其他相关活动，适用本条例。」
-/
def domain_5972f075a288_2 : Domain := ⟨"西藏自治区", "那曲市", "那曲冬虫夏草的保护、管理及其他相关活动", false⟩
def check_5972f075a288_2 := route domain_5972f075a288_2
theorem rule_5972f075a288_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5972f075a288_2 p c fact other = .included ↔ territory domain_5972f075a288_2 p c ∧
    fact domain_5972f075a288_2.subject = .yes ∧ (domain_5972f075a288_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5972f075a288_2 p c fact other
example : check_5972f075a288_2 "西藏自治区" "那曲市" (fun _ => .yes) .no = .included := by decide
example : check_5972f075a288_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5972f075a288_2 "西藏自治区" "那曲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文
第二十四条　使用那曲冬虫夏草专用标识的经营者，不得实施下列行为：
（一）在那曲冬虫夏草及其产品中，掺杂、掺假，以假充真、以次充好，以不合格产品冒充合格产品；
（二）以非那曲冬虫夏草及其产品冒充那曲冬虫夏草及其产品；
（三）转让、赠与、借用，或者故意遮挡、污损那曲冬虫夏草专用标识；
（四）法律法规禁止实施的其他行为。
分项禁止 · 「使用那曲冬虫夏草专用标识的经营者，不得实施下列行为：」
-/
def check_5972f075a288_24 := review .prohibition 4
theorem rule_5972f075a288_24 (xs : List Item) :
    check_5972f075a288_24 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_5972f075a288_24 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_5972f075a288_24 (List.replicate 4 .no) = .clear := by decide
example : check_5972f075a288_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_5972f075a288_24 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文
第二条　本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源地的保护及其监督管理活动。」
-/
def domain_fad54f77c27e_2 : Domain := ⟨"西藏自治区", "那曲市", "饮用水水源地的保护及其监督管理活动", false⟩
def check_fad54f77c27e_2 := route domain_fad54f77c27e_2
theorem rule_fad54f77c27e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fad54f77c27e_2 p c fact other = .included ↔ territory domain_fad54f77c27e_2 p c ∧
    fact domain_fad54f77c27e_2.subject = .yes ∧ (domain_fad54f77c27e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fad54f77c27e_2 p c fact other
example : check_fad54f77c27e_2 "西藏自治区" "那曲市" (fun _ => .yes) .no = .included := by decide
example : check_fad54f77c27e_2 "西藏自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fad54f77c27e_2 "西藏自治区" "那曲市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文
第十九条　在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：
（一）设置排污口；
（二）新建、改建、扩建排放污染物的建设项目；
（三）使用农药，丢弃农药、农药包装物或者清洗施药器械；
（四）建设畜禽养殖场、养殖小区；
（五）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；
（六）围垦河道、滩地或者在河道、水库等采石、采砂、取土、弃置砂石；
（七）丢弃、堆放病死或者死因不明的畜禽尸体；
（八）法律、法规禁止的其他行为。
在饮用水水源二级保护区内，已建成的排放污染物的建设项目、畜禽养殖场和养殖小区，由市、县（区）人民政府责令拆除或者关闭；已设置的排污口，由市、县（区）人民政府责令拆除、恢复原状。
分项禁止 · 「在饮用水水源二级保护区内，除饮用水水源准保护区内禁止的行为外，还禁止下列行为：」
-/
def check_fad54f77c27e_19 := review .prohibition 8
theorem rule_fad54f77c27e_19 (xs : List Item) :
    check_fad54f77c27e_19 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_fad54f77c27e_19 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_fad54f77c27e_19 (List.replicate 8 .no) = .clear := by decide
example : check_fad54f77c27e_19 (List.replicate 8 .unknown) = .pending := by decide
example : check_fad54f77c27e_19 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文
第二十条　在饮用水水源一级保护区内，除饮用水水源二级保护区内禁止的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）从事网箱养殖、旅游、游泳、垂钓、餐饮或者其他可能污染饮用水水体的活动；
（三）法律、法规禁止的其他行为。
在饮用水水源一级保护区内，已建成的与供水设施和保护水源无关的建设项目，由市、县（区）人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除饮用水水源二级保护区内禁止的行为外，还禁止下列行为：」
-/
def check_fad54f77c27e_20 := review .prohibition 3
theorem rule_fad54f77c27e_20 (xs : List Item) :
    check_fad54f77c27e_20 xs = .prohibited ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 3 xs
example : check_fad54f77c27e_20 (.yes :: List.replicate 2 .unknown) = .prohibited := by decide
example : check_fad54f77c27e_20 (List.replicate 3 .no) = .clear := by decide
example : check_fad54f77c27e_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_fad54f77c27e_20 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文
第二十二条　地下水饮用水水源地保护区和保护范围内，除不得实施相应的禁止行为外，还应当遵守下列规定：
（一）严格控制开采量，防止因超采引发地面沉降、草场退化等生态环境问题；
（二）禁止利用渗井、渗坑、裂隙、溶洞、废弃矿井、废弃井孔以及私设暗管等逃避监管的方式排放水污染物；
（三）对可能污染地下水的废弃矿井、钻井或者取水井等，产权单位应当限期采取封堵或者回填措施；
（四）在地下水饮用水水源补给区，应当严格控制化肥和农药使用量，推广测土配方施肥和绿色防控技术；
（五）法律、法规规定的其他保护措施。
分项义务 · 「地下水饮用水水源地保护区和保护范围内，除不得实施相应的禁止行为外，还应当遵守下列规定：」
-/
def check_fad54f77c27e_22 := review .obligation 5
theorem rule_fad54f77c27e_22 (xs : List Item) :
    check_fad54f77c27e_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fad54f77c27e_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fad54f77c27e_22 (List.replicate 5 .yes) = .clear := by decide
example : check_fad54f77c27e_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_fad54f77c27e_22 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
