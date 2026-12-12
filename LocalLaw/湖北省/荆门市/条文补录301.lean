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

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文
第三条　市人民代表大会及其常务委员会立法活动应当遵循下列原则：
（一）坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观，全面贯彻习近平新时代中国特色社会主义思想，把党的领导贯彻到立法工作的全过程和各方面；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，引领、推动高质量发展；
（三）符合宪法的规定、原则和精神，依照法定的权限和程序，维护社会主义法制的统一、尊严、权威；
（四）坚持和发展全过程人民民主，体现人民意志，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，增强立法的针对性、适用性和可操作性；
（六）倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，为中国式现代化湖北实践荆门篇章提供法制保障。
分项义务 · 「市人民代表大会及其常务委员会立法活动应当遵循下列原则：」
-/
def check_fcaf3647d60e_3 := review .obligation 7
theorem rule_fcaf3647d60e_3 (xs : List Item) :
    check_fcaf3647d60e_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_fcaf3647d60e_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_fcaf3647d60e_3 (List.replicate 7 .yes) = .clear := by decide
example : check_fcaf3647d60e_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_fcaf3647d60e_3 (List.replicate 6 .no) = .wrongCount := by decide

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文
第十三条　建筑垃圾处理场应当符合下列规定：
（一）按照建筑垃圾分类标准堆放或者填埋建筑垃圾，不得受纳工业固体废物、生活垃圾、危险废物；
（二）四周有符合相关标准的围挡，出入口道路实行硬化，并设置明显的指引标识；
（三）设置洗车槽、沉淀池、排水沟等设施，配备车辆冲洗设备，实行专人管理，保持相关设施、设备正常使用；
（四）具有相应的机械和设备，实施分区作业，并采取有效措施防治噪声和扬尘污染，防止滑坡；
（五）有健全的环境卫生和安全管理制度并有效执行；
（六）记录进入建筑垃圾处理场的运输车辆、受纳建筑垃圾数量，定期向所在地县级城市管理主管部门报告；
（七）法律、法规规定的其他要求。
分项义务 · 「建筑垃圾处理场应当符合下列规定：」
-/
def check_7d02ce5c07da_13 := review .obligation 7
theorem rule_7d02ce5c07da_13 (xs : List Item) :
    check_7d02ce5c07da_13 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_7d02ce5c07da_13 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_7d02ce5c07da_13 (List.replicate 7 .yes) = .clear := by decide
example : check_7d02ce5c07da_13 (List.replicate 7 .unknown) = .pending := by decide
example : check_7d02ce5c07da_13 (List.replicate 6 .no) = .wrongCount := by decide

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文
第五条　文化主管部门负责本行政区域内非物质文化遗产保护、保存工作，履行下列职责：
（一）宣传贯彻有关非物质文化遗产保护、保存工作的法律、法规和政策；
（二）组织实施非物质文化遗产总体保护规划；
（三）制定非物质文化遗产代表性项目保护规划，并监督实施；
（四）组织开展非物质文化遗产普查、调查、整理、研究和非物质文化遗产代表性项目评审、传播等工作；
（五）法律、法规规定的其他职责。
发展和改革、教育、经济和信息化、财政、人力资源、自然资源、城乡建设、体育、旅游、审计、中医药、药品监督、民族宗教等主管部门在各自的职责范围内，负责有关非物质文化遗产的保护、保存工作。
分项义务 · 「文化主管部门负责本行政区域内非物质文化遗产保护、保存工作，履行下列职责：」
-/
def check_06aadd6bd363_5 := review .obligation 5
theorem rule_06aadd6bd363_5 (xs : List Item) :
    check_06aadd6bd363_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_06aadd6bd363_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_06aadd6bd363_5 (List.replicate 5 .yes) = .clear := by decide
example : check_06aadd6bd363_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_06aadd6bd363_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法、法律和法规，践行社会主义核心价值观，恪守社会主义道德，维护公序良俗，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_9d27e3a0d5f8_2 : Domain := ⟨"湖北省", "荆门市", "的文明行为促进工作", false⟩
def check_9d27e3a0d5f8_2 := route domain_9d27e3a0d5f8_2
theorem rule_9d27e3a0d5f8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9d27e3a0d5f8_2 p c fact other = .included ↔ territory domain_9d27e3a0d5f8_2 p c ∧
    fact domain_9d27e3a0d5f8_2.subject = .yes ∧ (domain_9d27e3a0d5f8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9d27e3a0d5f8_2 p c fact other
example : check_9d27e3a0d5f8_2 "湖北省" "荆门市" (fun _ => .yes) .no = .included := by decide
example : check_9d27e3a0d5f8_2 "湖北省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9d27e3a0d5f8_2 "湖北省" "荆门市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第四十一条　在饮用水水源二级保护区内，除禁止第三十九条、第四十条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建排放污染物的建设项目；
（二）新增经济林种植面积；
（三）从事旅游活动；
（四）法律、法规禁止的其他行为。
已经建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭；已经种植的农作物和经济林，应当逐步退出。
分项禁止 · 「在饮用水水源二级保护区内，除禁止第三十九条、第四十条规定的行为外，还禁止下列行为：」
-/
def check_ba0116bd5c90_41 := review .prohibition 4
theorem rule_ba0116bd5c90_41 (xs : List Item) :
    check_ba0116bd5c90_41 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_ba0116bd5c90_41 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_ba0116bd5c90_41 (List.replicate 4 .no) = .clear := by decide
example : check_ba0116bd5c90_41 (List.replicate 4 .unknown) = .pending := by decide
example : check_ba0116bd5c90_41 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第四十二条　在饮用水水源一级保护区内，除禁止第三十九条至第四十一条规定的行为外，还禁止下列行为：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）停靠船舶；
（三）设置与供水、保护水源无关的浮动设施；
（四）垂钓；
（五）法律、法规禁止的其他行为。
已经建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭。
分项禁止 · 「在饮用水水源一级保护区内，除禁止第三十九条至第四十一条规定的行为外，还禁止下列行为：」
-/
def check_ba0116bd5c90_42 := review .prohibition 5
theorem rule_ba0116bd5c90_42 (xs : List Item) :
    check_ba0116bd5c90_42 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ba0116bd5c90_42 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ba0116bd5c90_42 (List.replicate 5 .no) = .clear := by decide
example : check_ba0116bd5c90_42 (List.replicate 5 .unknown) = .pending := by decide
example : check_ba0116bd5c90_42 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文
第四十五条　漳河水库船舶实行总量控制、分类管理和准入许可制度，具体办法由市人民政府交通运输主管部门会同生态环境、文化和旅游、农业农村、行政审批等相关部门和县级人民政府、漳河工程管理机构拟定，报市人民政府批准后公布实施。
在漳河水库通行的船舶应当遵守下列规定：
（一）按照核定的航路、时间航行；
（二）在县级人民政府划定的停靠点停泊；
（三）在依法取得许可的经营范围内从事水路运输经营；
（四）法律、法规关于船舶管理的其他规定。
分项义务 · 「在漳河水库通行的船舶应当遵守下列规定：」
-/
def check_ba0116bd5c90_45 := review .obligation 4
theorem rule_ba0116bd5c90_45 (xs : List Item) :
    check_ba0116bd5c90_45 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ba0116bd5c90_45 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ba0116bd5c90_45 (List.replicate 4 .yes) = .clear := by decide
example : check_ba0116bd5c90_45 (List.replicate 4 .unknown) = .pending := by decide
example : check_ba0116bd5c90_45 (List.replicate 3 .no) = .wrongCount := by decide

/- 《荆门市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d
原文
第五条　长湖管理机构应当在长湖保护范围内，依法履行下列职责：
（一）宣传、执行有关法律、法规，依据长湖流域保护和发展规划组织编制并实施长湖保护专项规划；
（二）负责湖泊、湿地、水产种质资源、野生动植物保护管理工作；
（三）组织开展长湖水资源保护、水污染防治、水环境整治、水生态保护和修复；
（四）集中行使生态环境保护、湿地保护、野生动植物保护、水资源管理、港航管理、渔业渔政管理、旅游市场管理等方面的行政处罚权；
（五）市人民政府确定的与长湖流域保护和发展相关的其他职责。
市人民政府应当按照前款规定，确定长湖管理机构和市人民政府相关主管部门关于长湖流域保护和发展工作的具体分工。
分项义务 · 「长湖管理机构应当在长湖保护范围内，依法履行下列职责：」
-/
def check_855748727ad2_5 := review .obligation 5
theorem rule_855748727ad2_5 (xs : List Item) :
    check_855748727ad2_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_855748727ad2_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_855748727ad2_5 (List.replicate 5 .yes) = .clear := by decide
example : check_855748727ad2_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_855748727ad2_5 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
