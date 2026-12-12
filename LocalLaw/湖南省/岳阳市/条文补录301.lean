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

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第十条　市人民政府设立保护区领导协调机构，市人民政府主要负责人担任保护区领导协调机构负责人，市人民政府有关部门和保护区所在地县（市、区）人民政府为成员单位。保护区领导协调机构履行下列职责：
（一）指导和统筹推进保护区的保护、管理、利用等有关工作；
（二）研究、协调保护区内各类相关规划的编制、修改及其实施；
（三）指导、督促、检查各项工作任务和法律法规的落实；
（四）指导、督促保护区工作考核与评估；
（五）研究保护区其他重大事项。
保护区领导协调机构设立办公室，负责其日常工作。
分项义务 · 「保护区领导协调机构履行下列职责：」
-/
def check_6c24c17b7428_10 := review .obligation 5
theorem rule_6c24c17b7428_10 (xs : List Item) :
    check_6c24c17b7428_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6c24c17b7428_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6c24c17b7428_10 (List.replicate 5 .yes) = .clear := by decide
example : check_6c24c17b7428_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_6c24c17b7428_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第十二条　市人民政府设立保护区管理机构，具体负责保护区的保护和管理工作，履行下列职责：
（一）贯彻执行有关法律、法规和规章；
（二）组织编制、实施保护区总体规划和生态旅游等专项规划；
（三）制定保护区的各项管理制度，并组织实施；
（四）组织实施保护区自然资源调查和生态监测，并建立档案，对保护区内的野生动植物依法进行保护；
（五）组织开展保护区保护、管理和利用等相关科学研究和公众宣传教育工作，参与国际、国内相关学术交流与技术合作，建立保护区信息管理系统；
（六）监督管理在保护区实验区开展的生态旅游等活动；
（七）会同当地人民政府组织实施保护区生态修复；
（八）会同当地人民政府组织实施保护区野生动物疫源疫病防控工作以及野生动物栖息地修复等国家生态环境保护建设项目；
（九）会同当地人民政府组织实施保护区范围内野生动物损害补偿工作；
（十）法律、法规规定的其他职责。
分项义务 · 「市人民政府设立保护区管理机构，具体负责保护区的保护和管理工作，履行下列职责：」
-/
def check_6c24c17b7428_12 := review .obligation 10
theorem rule_6c24c17b7428_12 (xs : List Item) :
    check_6c24c17b7428_12 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_6c24c17b7428_12 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_6c24c17b7428_12 (List.replicate 10 .yes) = .clear := by decide
example : check_6c24c17b7428_12 (List.replicate 10 .unknown) = .pending := by decide
example : check_6c24c17b7428_12 (List.replicate 9 .no) = .wrongCount := by decide

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文
第二十四条　有下列情形之一的，市人民政府或者市环境保护行政主管部门约谈相关县（市、区）人民政府、乡镇或者街道主要负责人：
（一）导致保护区自然资源严重破坏的；
（二）超总量排放污染物或者未完成环境质量改善目标的；
（三）引发环境纠纷或者群众反复集体上访的；
（四）触犯生态保护红线，对生物多样性造成严重威胁和破坏的；
（五）发生重特大突发环境事件，或者落实重特大突发环境事件相关处置整改要求不到位的；
（六）法律、法规规定的其他情形。
约谈情况应当向社会公开。
列举情形之一 · 「有下列情形之一的，市人民政府或者市环境保护行政主管部门约谈相关县（市、区）人民政府、乡镇或者街道主要负责人：」
-/
def check_6c24c17b7428_24 := review .alternative 6
theorem rule_6c24c17b7428_24 (xs : List Item) :
    check_6c24c17b7428_24 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_6c24c17b7428_24 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_6c24c17b7428_24 (List.replicate 6 .no) = .clear := by decide
example : check_6c24c17b7428_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_6c24c17b7428_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文
第八条　养犬人应当遵守下列规定：
（一）不得占用楼顶、楼道、绿地、地下停车场等公共区域饲养或者放置犬只；
（二）不得放任犬吠干扰他人正常生活；
（三）不得随意弃置死亡犬只；
（四）不得遗弃、虐待犬只；
（五）不得放任或者驱使犬只恐吓、伤害他人。
分项义务 · 「养犬人应当遵守下列规定：」
-/
def check_76c4aca612f7_8 := review .obligation 5
theorem rule_76c4aca612f7_8 (xs : List Item) :
    check_76c4aca612f7_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_76c4aca612f7_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_76c4aca612f7_8 (List.replicate 5 .yes) = .clear := by decide
example : check_76c4aca612f7_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_76c4aca612f7_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文
第二十一条　地下管线权属单位或者管理维护单位负责地下管线的日常管理与维护，保障地下管线安全运行，应当遵守下列规定：
（一）按照有关规定和标准设置安全技术防范设施，严格执行安全技术规程，定期进行地下管线运行状态评估；
（二）建立巡查和隐患排查制度，及时制止危害地下管线安全的违法行为，定期排查、及时修复破损、老化、缺失的地下管线及其附属设施，消除安全隐患；
（三）编制完善地下管线安全应急预案，加强应急队伍建设，配套、完善安全检测及应急装备，并定期组织事故应急演练；
（四）法律、法规规定的其他职责。
分项义务 · 「地下管线权属单位或者管理维护单位负责地下管线的日常管理与维护，保障地下管线安全运行，应当遵守下列规定：」
-/
def check_3e4fb5724ef6_21 := review .obligation 4
theorem rule_3e4fb5724ef6_21 (xs : List Item) :
    check_3e4fb5724ef6_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3e4fb5724ef6_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3e4fb5724ef6_21 (List.replicate 4 .yes) = .clear := by decide
example : check_3e4fb5724ef6_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_3e4fb5724ef6_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文
第七条　市人民政府建立山体水体保护工作联席会议制度。联席会议由市人民政府负责召集、组织。主要履行下列职责：
（一）研究、审议山体水体保护工作的规划、政策、方案；
（二）协调解决山体水体保护工作中的问题；
（三）督促、检查、评估有关山体水体保护工作开展情况；
（四）有关山体水体保护工作的其他事项。
分项义务 · 「主要履行下列职责：」
-/
def check_0a46cba3cfdc_7 := review .obligation 4
theorem rule_0a46cba3cfdc_7 (xs : List Item) :
    check_0a46cba3cfdc_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0a46cba3cfdc_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0a46cba3cfdc_7 (List.replicate 4 .yes) = .clear := by decide
example : check_0a46cba3cfdc_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a46cba3cfdc_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文
第十二条　经批准并公布实施的山体水体保护规划不得擅自修改。
有下列情形之一的，应当按照法定权限对山体水体保护规划作出修改：
（一）所依据的国土空间规划发生变更确需修改的；
（二）因国家或者省批准的重大基础设施、公共服务设施、防灾减灾等工程项目确需占用一级保护山体水体修改的；
（三）因国家、省级、市级重大项目建设等确需占用二级保护山体水体修改的；
（四）经评估论证、规划委员会审议同意确需修改的。
市自然资源和规划部门应当在征求林业、城市管理和综合执法、水利等部门意见之后修改山体水体保护规划，并报市人民政府审批。市人民政府应当将修改的山体水体保护规划报市人民代表大会常务委员会备案。
列举情形之一 · 「有下列情形之一的，应当按照法定权限对山体水体保护规划作出修改：」
-/
def check_0a46cba3cfdc_12 := review .alternative 4
theorem rule_0a46cba3cfdc_12 (xs : List Item) :
    check_0a46cba3cfdc_12 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_0a46cba3cfdc_12 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_0a46cba3cfdc_12 (List.replicate 4 .no) = .clear := by decide
example : check_0a46cba3cfdc_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_0a46cba3cfdc_12 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文
第十四条　在一级保护山体范围内禁止实施下列行为：
（一）倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物；
（二）采伐、移植、毁坏林木，采挖重点保护野生植物，非法狩猎；
（三）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（四）在森林防火区内野外用火；
（五）挖山、开矿、采石、采砂、毁林开垦；
（六）擅自新建、改建、扩建建筑物、构筑物和设施；
（七）新建、改建、扩建墓地；
（八）其他破坏山体生态、景观的行为。
在二级保护山体范围内禁止实施上述规定的第三项、第四项和第五项行为；未经相关行政主管部门同意，不得实施上述规定的第一项、第二项、第六项、第七项和第八项行为。
分项禁止 · 「在一级保护山体范围内禁止实施下列行为：」
-/
def check_0a46cba3cfdc_14 := review .prohibition 8
theorem rule_0a46cba3cfdc_14 (xs : List Item) :
    check_0a46cba3cfdc_14 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_0a46cba3cfdc_14 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_0a46cba3cfdc_14 (List.replicate 8 .no) = .clear := by decide
example : check_0a46cba3cfdc_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_0a46cba3cfdc_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文
第十五条　在一级保护水体范围内禁止实施下列行为：
（一）投肥、投饵养殖；
（二）排放、倾倒工业废渣、城镇垃圾和其他废弃物；
（三）排放未经处理或者处理未达标的废水和油类、酸液、碱液等有毒有害液体；
（四）丢弃动物尸体，排放未经处理或者处理未达标的畜禽养殖废弃物；
（五）围填、采砂、挖泥；
（六）其他破坏水体生态、景观，影响水体（地下水）水质的行为。
在二级保护水体范围内禁止实施上述规定的第二项、第三项和第四项行为；未经相关行政主管部门同意，不得实施上述规定的第一项、第五项和第六项行为。
分项禁止 · 「在一级保护水体范围内禁止实施下列行为：」
-/
def check_0a46cba3cfdc_15 := review .prohibition 6
theorem rule_0a46cba3cfdc_15 (xs : List Item) :
    check_0a46cba3cfdc_15 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_0a46cba3cfdc_15 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_0a46cba3cfdc_15 (List.replicate 6 .no) = .clear := by decide
example : check_0a46cba3cfdc_15 (List.replicate 6 .unknown) = .pending := by decide
example : check_0a46cba3cfdc_15 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文
第二条　本条例适用于本市行政区域内居家养老服务及其监督管理。
本条例所称居家养老服务，是指以家庭为基础，以社区为依托，以社会保障制度为支撑，充分利用各类社会资源，为居家老年人提供的养老服务。
居家养老服务主要包括以下内容：
（一）助餐、助浴、助洁、助急、助医、助行、日间照料、短期托养等生活照料服务；
（二）保健指导、医疗康复、家庭护理、安宁疗护等康复护理服务；
（三）文化娱乐、体育健身、老年教育等文体教育服务；
（四）关怀访视、心理咨询、情绪疏导等精神慰藉服务；
（五）安全指导、紧急救援、消防培训、识骗防骗等安全保障服务；
（六）法律咨询、权益保护等其他服务。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务及其监督管理。」
-/
def domain_aa3aadd37932_2 : Domain := ⟨"湖南省", "岳阳市", "居家养老服务及其监督管理", false⟩
def check_aa3aadd37932_2 := route domain_aa3aadd37932_2
theorem rule_aa3aadd37932_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aa3aadd37932_2 p c fact other = .included ↔ territory domain_aa3aadd37932_2 p c ∧
    fact domain_aa3aadd37932_2.subject = .yes ∧ (domain_aa3aadd37932_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aa3aadd37932_2 p c fact other
example : check_aa3aadd37932_2 "湖南省" "岳阳市" (fun _ => .yes) .no = .included := by decide
example : check_aa3aadd37932_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aa3aadd37932_2 "湖南省" "岳阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文
第四条　市、县（市、区）人民政府应当履行下列职责：
（一）统筹推进城乡居家养老服务体系建设，建立居家养老服务联席会议制度，协调解决居家养老服务设施规划和配置等重大问题；
（二）将居家养老服务工作纳入国民经济和社会发展规划，建立与经济社会发展和人口老龄化水平相适应的经费保障机制；
（三）制定扶持政策，引导、支持社会力量参与居家养老服务；
（四）建立居家养老服务综合监管制度，明确相关部门工作职责；
（五）按国家和省有关规定表彰和奖励在居家养老服务中有突出贡献的组织和个人；
（六）法律、法规规定的其他职责。
岳阳经济技术开发区、岳阳市南湖新区、屈原管理区管理委员会依照本条例做好辖区内居家养老服务工作。
分项义务 · 「市、县（市、区）人民政府应当履行下列职责：」
-/
def check_aa3aadd37932_4 := review .obligation 6
theorem rule_aa3aadd37932_4 (xs : List Item) :
    check_aa3aadd37932_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_aa3aadd37932_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_aa3aadd37932_4 (List.replicate 6 .yes) = .clear := by decide
example : check_aa3aadd37932_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_aa3aadd37932_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文
第六条　街道办事处、乡（镇）人民政府负责实施本辖区内居家养老服务工作，应当履行下列职责：
（一）整合养老服务资源，协调、推进和落实居家养老服务工作；
（二）负责对配套建设、配置的居家养老服务设施进行管理；
（三）协助有关部门做好居家养老服务监督管理工作；
（四）指导居（村）民委员会开展居家养老服务工作；
（五）法律、法规规定的其他职责。
分项义务 · 「街道办事处、乡（镇）人民政府负责实施本辖区内居家养老服务工作，应当履行下列职责：」
-/
def check_aa3aadd37932_6 := review .obligation 5
theorem rule_aa3aadd37932_6 (xs : List Item) :
    check_aa3aadd37932_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_aa3aadd37932_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_aa3aadd37932_6 (List.replicate 5 .yes) = .clear := by decide
example : check_aa3aadd37932_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_aa3aadd37932_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指建设工程施工，物料混合、装卸、堆放，运输，石材、建材加工，采矿，取（弃）土，市容和环境卫生作业，绿化养护等活动以及裸露泥地产生的颗粒物对大气造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_0aa6eda68f80_2 : Domain := ⟨"湖南省", "岳阳市", "扬尘污染防治及其监督管理活动", false⟩
def check_0aa6eda68f80_2 := route domain_0aa6eda68f80_2
theorem rule_0aa6eda68f80_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0aa6eda68f80_2 p c fact other = .included ↔ territory domain_0aa6eda68f80_2 p c ∧
    fact domain_0aa6eda68f80_2.subject = .yes ∧ (domain_0aa6eda68f80_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0aa6eda68f80_2 p c fact other
example : check_0aa6eda68f80_2 "湖南省" "岳阳市" (fun _ => .yes) .no = .included := by decide
example : check_0aa6eda68f80_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0aa6eda68f80_2 "湖南省" "岳阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文
第二条　本市行政区域内的文明行为促进及其相关工作，适用本条例。
本条例所称文明行为，是指以社会主义核心价值观为引领，恪守社会主义道德、遵守法律法规、维护公序良俗、尊重他人合法权益、体现社会进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进及其相关工作，适用本条例。」
-/
def domain_b11a3c6d4e53_2 : Domain := ⟨"湖南省", "岳阳市", "的文明行为促进及其相关工作", false⟩
def check_b11a3c6d4e53_2 := route domain_b11a3c6d4e53_2
theorem rule_b11a3c6d4e53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b11a3c6d4e53_2 p c fact other = .included ↔ territory domain_b11a3c6d4e53_2 p c ∧
    fact domain_b11a3c6d4e53_2.subject = .yes ∧ (domain_b11a3c6d4e53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b11a3c6d4e53_2 p c fact other
example : check_b11a3c6d4e53_2 "湖南省" "岳阳市" (fun _ => .yes) .no = .included := by decide
example : check_b11a3c6d4e53_2 "湖南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b11a3c6d4e53_2 "湖南省" "岳阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文
第二十八条　公共停车场收取停车费的，其管理单位和个人应当遵守下列规定：
（一）依法办理登记、价格核定及价格备案等手续；
（二）在显著位置公告停车设施名称、服务项目、收费标准、车位数量及监督电话；
（三）按照公告的标准收费，并出具合法票据；
（四）实行计时（次）收费的停车服务单位，应当公告免收停车费的时限；
（五）不得擅自停止经营，确有特殊原因需要停止经营的，应当报经城市管理主管部门同意，并在停止经营的十五日前向社会公告；
（六）按本条例第十九条设置的停车设施停止使用的，应当在停止使用十五日前向社会公告，并到原审定部门办理相关手续；
（七）确需改变停车设施用途的，应当依法报原审批部门办理变更手续。
分项义务 · 「公共停车场收取停车费的，其管理单位和个人应当遵守下列规定：」
-/
def check_32942594e3c1_28 := review .obligation 7
theorem rule_32942594e3c1_28 (xs : List Item) :
    check_32942594e3c1_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_32942594e3c1_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_32942594e3c1_28 (List.replicate 7 .yes) = .clear := by decide
example : check_32942594e3c1_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_32942594e3c1_28 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement
