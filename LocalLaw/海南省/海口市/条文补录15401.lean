import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第二十条（节选）　市人大常委会采取下列方式，对承办单位办理代表建议、批评和意见的情况进行检查、监督：（一）对办理情况进行通报；（二）通过新闻媒体公布办理情况；（三）必要时，组织代表对办理情况进行视察、专题询问等；（四）对涉及本市政治、经济、文化、社会生活等方面重大问题以及党委、政府中心工作的，由市人大常委会或者主任会议决定主任会议成员领衔重点督办；（五）其他检查、监督方式。
连续编号分项核对·列举事项的分项归属
-/
def check_d452c2f4128a_20 : Rule :=
  ⟨"市人大常委会采取下列方式，对承办单位办理代表建议、批评和意见的情况进行检查、监督：", .candidate, ["对办理情况进行通报", "通过新闻媒体公布办理情况", "必要时，组织代表对办理情况进行视察、专题询问等", "对涉及本市政治、经济、文化、社会生活等方面重大问题以及党委、政府中心工作的，由市人大常委会或者主任会议决定主任会议成员领衔重点督办", "其他检查、监督方式"]⟩
theorem rule_d452c2f4128a_20 (e : Evidence) :
    confirmed check_d452c2f4128a_20 e = true ↔ e.sameCase = true ∧ e.common check_d452c2f4128a_20.head = .yes ∧
      (∃ s ∈ check_d452c2f4128a_20.items, matched check_d452c2f4128a_20 e s = true) ∧
      (requiresAll check_d452c2f4128a_20.mode = true → ∀ s ∈ check_d452c2f4128a_20.items, accounted check_d452c2f4128a_20 e s = true) :=
  confirmed_iff check_d452c2f4128a_20 e
set_option maxRecDepth 4096 in
example : tests check_d452c2f4128a_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第五条（节选）　本行政区域内的下列重大事项，应当向市人大常委会报告，市人大常委会审议后认为有必要的，可以作出相应的决议或者决定：（一）国民经济和社会发展计划执行情况；（二）实施国民经济和社会发展规划纲要的中期评估情况；（三）市本级预算执行情况；（四）市本级预算执行和其他财政收支的审计情况及审计查出问题的整改情况；（五）事关全市发展重要领域和长远发展的重大改革举措；（六）海南自由贸易港建设相关重大政策落实情况、重大改革举措实施情况；（七）市人民政府法治政府建设情况；（八）环境状况和环境保护目标完成情况；（九）城乡建设和管理、教育、科学技术、文化、医疗卫生、体育、社会保障、社会救助、养老、物价、就业、收入分配、住房保障、食品安全、社会治安等涉及全市群众切身利益的重大决策和重大项目的实施，重大基础设施建设，重大财政支出项目；（十）国土空间规划的实施情况；（十一）国有资产监督管理情况；（十二）地方政府债务管理情况；（十三）关系人民群众切身利益的重要公用事业、公益性服务价格调整方案；（十四）重大自然灾害和事故灾难、重大环境事件和公共卫生事件、重大社会安全事件等突发性事件的应对处置情况；（十五）主要江河流域、沿海滩涂的开发利用，重点饮用水源保护区生态环境保护以及海防林的保护情况；（十六）市人民政府、市监察委员会、市中级人民法院、市人民检察院和海口海事法院认为需要报告的其他重大事项；（十七）法律、法规规定应当向市人大常委会报告的重大事项，或者市人大常委会认为需要报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c70c2068c099_5 : Rule :=
  ⟨"本行政区域内的下列重大事项，应当向市人大常委会报告，市人大常委会审议后认为有必要的，可以作出相应的决议或者决定：", .candidate, ["国民经济和社会发展计划执行情况", "实施国民经济和社会发展规划纲要的中期评估情况", "市本级预算执行情况", "市本级预算执行和其他财政收支的审计情况及审计查出问题的整改情况", "事关全市发展重要领域和长远发展的重大改革举措", "海南自由贸易港建设相关重大政策落实情况、重大改革举措实施情况", "市人民政府法治政府建设情况", "环境状况和环境保护目标完成情况", "城乡建设和管理、教育、科学技术、文化、医疗卫生、体育、社会保障、社会救助、养老、物价、就业、收入分配、住房保障、食品安全、社会治安等涉及全市群众切身利益的重大决策和重大项目的实施，重大基础设施建设，重大财政支出项目", "国土空间规划的实施情况", "国有资产监督管理情况", "地方政府债务管理情况", "关系人民群众切身利益的重要公用事业、公益性服务价格调整方案", "重大自然灾害和事故灾难、重大环境事件和公共卫生事件、重大社会安全事件等突发性事件的应对处置情况", "主要江河流域、沿海滩涂的开发利用，重点饮用水源保护区生态环境保护以及海防林的保护情况", "市人民政府、市监察委员会、市中级人民法院、市人民检察院和海口海事法院认为需要报告的其他重大事项", "法律、法规规定应当向市人大常委会报告的重大事项，或者市人大常委会认为需要报告的其他重大事项"]⟩
theorem rule_c70c2068c099_5 (e : Evidence) :
    confirmed check_c70c2068c099_5 e = true ↔ e.sameCase = true ∧ e.common check_c70c2068c099_5.head = .yes ∧
      (∃ s ∈ check_c70c2068c099_5.items, matched check_c70c2068c099_5 e s = true) ∧
      (requiresAll check_c70c2068c099_5.mode = true → ∀ s ∈ check_c70c2068c099_5.items, accounted check_c70c2068c099_5 e s = true) :=
  confirmed_iff check_c70c2068c099_5 e
set_option maxRecDepth 4096 in
example : tests check_c70c2068c099_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第三十五条（节选）　公园的安全管理应当达到下列要求：（一）各项安全管理制度健全、完善，水上娱乐、动（植）物展出、大型展览、节假日游园等活动要有专门的安全管理制度；（二）制定突发事件应急预案，出现突发事件时要能及时启动应急预案，采取应急措施，并立即向市园林绿化行政主管部门和其他有关部门报告;（三）设备设施经有关部门检验合格并定期维护检查，保证安全运行，操作人员按照要求持证上岗；（四）建立健全消防安全管理和责任制度；（五）路口指示标牌、危险区域警示标志和健身、游乐等设施的安全提示标志应当清晰明显、不缺不漏；（六）公开公园服务监督电话；（七）其他安全管理要求。
连续编号分项核对·逐项要求的履行记录
-/
def check_91a3e2e534f7_35 : Rule :=
  ⟨"公园的安全管理应当达到下列要求：", .duty, ["各项安全管理制度健全、完善，水上娱乐、动（植）物展出、大型展览、节假日游园等活动要有专门的安全管理制度", "制定突发事件应急预案，出现突发事件时要能及时启动应急预案，采取应急措施，并立即向市园林绿化行政主管部门和其他有关部门报告", "设备设施经有关部门检验合格并定期维护检查，保证安全运行，操作人员按照要求持证上岗", "建立健全消防安全管理和责任制度", "路口指示标牌、危险区域警示标志和健身、游乐等设施的安全提示标志应当清晰明显、不缺不漏", "公开公园服务监督电话", "其他安全管理要求"]⟩
theorem rule_91a3e2e534f7_35 (e : Evidence) :
    confirmed check_91a3e2e534f7_35 e = true ↔ e.sameCase = true ∧ e.common check_91a3e2e534f7_35.head = .yes ∧
      (∃ s ∈ check_91a3e2e534f7_35.items, matched check_91a3e2e534f7_35 e s = true) ∧
      (requiresAll check_91a3e2e534f7_35.mode = true → ∀ s ∈ check_91a3e2e534f7_35.items, accounted check_91a3e2e534f7_35 e s = true) :=
  confirmed_iff check_91a3e2e534f7_35 e
set_option maxRecDepth 4096 in
example : tests check_91a3e2e534f7_35 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五十三条（节选）　本条例所指各类公园的含义:（一）综合公园是指内容丰富，适合开展各类户外活动，具有完善的游憩和配套管理服务设施的绿地；（二）社区公园是指用地独立，具有基本的游憩和服务设施，主要为一定社区范围内居民就近开展日常休闲活动服务的绿地；（三）专类公园是指具有特定内容或者形式，有相应的游憩和服务设施的绿地，包括动物园、植物园、历史名园、遗址公园、游乐公园和其他专类公园；（四）游园是指除以上各种公园绿地外，用地独立，规模较小或者形状多样，方便居民就近进入，具有一定游憩功能的绿地。
连续编号分项核对·列举事项的分项归属
-/
def check_91a3e2e534f7_53 : Rule :=
  ⟨"本条例所指各类公园的含义:", .candidate, ["综合公园是指内容丰富，适合开展各类户外活动，具有完善的游憩和配套管理服务设施的绿地", "社区公园是指用地独立，具有基本的游憩和服务设施，主要为一定社区范围内居民就近开展日常休闲活动服务的绿地", "专类公园是指具有特定内容或者形式，有相应的游憩和服务设施的绿地，包括动物园、植物园、历史名园、遗址公园、游乐公园和其他专类公园", "游园是指除以上各种公园绿地外，用地独立，规模较小或者形状多样，方便居民就近进入，具有一定游憩功能的绿地"]⟩
theorem rule_91a3e2e534f7_53 (e : Evidence) :
    confirmed check_91a3e2e534f7_53 e = true ↔ e.sameCase = true ∧ e.common check_91a3e2e534f7_53.head = .yes ∧
      (∃ s ∈ check_91a3e2e534f7_53.items, matched check_91a3e2e534f7_53 e s = true) ∧
      (requiresAll check_91a3e2e534f7_53.mode = true → ∀ s ∈ check_91a3e2e534f7_53.items, accounted check_91a3e2e534f7_53 e s = true) :=
  confirmed_iff check_91a3e2e534f7_53 e
set_option maxRecDepth 4096 in
example : tests check_91a3e2e534f7_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第十一条（节选）　古树名木及古树后续资源的日常养护实行养护责任制，市古树名木行政主管部门应当按照下列规定确定日常养护责任人：（一）机关、团体、部队、企业、事业单位和园林、风景名胜区、林场、寺庙用地范围内的古树名木及古树后续资源，由所在单位养护；（二）铁路、公路、航道、河道用地范围内的古树名木及古树后续资源，分别由铁路、公路、航道、河道管理部门养护；（三）居住小区、居民庭院内属个人所有的古树名木及古树后续资源，由个人养护；不属于个人所有的，由物业管理单位或者街道办事处、镇人民政府指定专人养护；（四）城镇道路、街巷、公共绿地的古树名木及古树后续资源，由城镇绿化养护单位养护；（五）农村集体所有土地上属个人所有的古树名木及古树后续资源，由个人养护；不属于个人所有的，由村委会指定专人养护；（六）古树名木及古树后续资源因权属不明发生养护责任争议时，由市古树名木行政主管部门指定养护责任人。
连续编号分项核对·列举事项的分项归属
-/
def check_d1ddec3364b8_11 : Rule :=
  ⟨"古树名木及古树后续资源的日常养护实行养护责任制，市古树名木行政主管部门应当按照下列规定确定日常养护责任人：", .candidate, ["机关、团体、部队、企业、事业单位和园林、风景名胜区、林场、寺庙用地范围内的古树名木及古树后续资源，由所在单位养护", "铁路、公路、航道、河道用地范围内的古树名木及古树后续资源，分别由铁路、公路、航道、河道管理部门养护", "居住小区、居民庭院内属个人所有的古树名木及古树后续资源，由个人养护；不属于个人所有的，由物业管理单位或者街道办事处、镇人民政府指定专人养护", "城镇道路、街巷、公共绿地的古树名木及古树后续资源，由城镇绿化养护单位养护", "农村集体所有土地上属个人所有的古树名木及古树后续资源，由个人养护；不属于个人所有的，由村委会指定专人养护", "古树名木及古树后续资源因权属不明发生养护责任争议时，由市古树名木行政主管部门指定养护责任人"]⟩
theorem rule_d1ddec3364b8_11 (e : Evidence) :
    confirmed check_d1ddec3364b8_11 e = true ↔ e.sameCase = true ∧ e.common check_d1ddec3364b8_11.head = .yes ∧
      (∃ s ∈ check_d1ddec3364b8_11.items, matched check_d1ddec3364b8_11 e s = true) ∧
      (requiresAll check_d1ddec3364b8_11.mode = true → ∀ s ∈ check_d1ddec3364b8_11.items, accounted check_d1ddec3364b8_11 e s = true) :=
  confirmed_iff check_d1ddec3364b8_11 e
set_option maxRecDepth 4096 in
example : tests check_d1ddec3364b8_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第二十一条（节选）　市古树名木行政主管部门应当组织专业人员，从事古树名木及古树后续资源的治理、复壮和抢救工作，并按下列规定对古树名木及古树后续资源进行定期检查、保护和管理：（一）名木和一级保护古树每3个月1次；（二）二级保护古树每6个月1次；（三）古树后续资源每年1次。
连续编号分项核对·列举事项的分项归属
-/
def check_d1ddec3364b8_21 : Rule :=
  ⟨"市古树名木行政主管部门应当组织专业人员，从事古树名木及古树后续资源的治理、复壮和抢救工作，并按下列规定对古树名木及古树后续资源进行定期检查、保护和管理：", .candidate, ["名木和一级保护古树每3个月1次", "二级保护古树每6个月1次", "古树后续资源每年1次"]⟩
theorem rule_d1ddec3364b8_21 (e : Evidence) :
    confirmed check_d1ddec3364b8_21 e = true ↔ e.sameCase = true ∧ e.common check_d1ddec3364b8_21.head = .yes ∧
      (∃ s ∈ check_d1ddec3364b8_21.items, matched check_d1ddec3364b8_21 e s = true) ∧
      (requiresAll check_d1ddec3364b8_21.mode = true → ∀ s ∈ check_d1ddec3364b8_21.items, accounted check_d1ddec3364b8_21 e s = true) :=
  confirmed_iff check_d1ddec3364b8_21 e
set_option maxRecDepth 4096 in
example : tests check_d1ddec3364b8_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第二十八条（节选）　本办法中下列用语的含义：（一）噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物；（二）噪声敏感建筑物集中区域，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域，由市、区人民政府根据相关要求划定并向社会公布。
连续编号分项核对·列举事项的分项归属
-/
def check_c6b1965e2153_28 : Rule :=
  ⟨"本办法中下列用语的含义：", .candidate, ["噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物", "噪声敏感建筑物集中区域，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域，由市、区人民政府根据相关要求划定并向社会公布"]⟩
theorem rule_c6b1965e2153_28 (e : Evidence) :
    confirmed check_c6b1965e2153_28 e = true ↔ e.sameCase = true ∧ e.common check_c6b1965e2153_28.head = .yes ∧
      (∃ s ∈ check_c6b1965e2153_28.items, matched check_c6b1965e2153_28 e s = true) ∧
      (requiresAll check_c6b1965e2153_28.mode = true → ∀ s ∈ check_c6b1965e2153_28.items, accounted check_c6b1965e2153_28 e s = true) :=
  confirmed_iff check_c6b1965e2153_28 e
set_option maxRecDepth 4096 in
example : tests check_c6b1965e2153_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第九条（节选）　下列区域应当划定城市绿线：（一）已建成的和规划预留的公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等；（二）海岸带、海防林带，江河两岸、红树林保护区、地质公园、古树名木保护范围、林地、水库周围、饮用水源保护区、铁路、公路沿线两侧等的绿地控制区域；（三）其他对城市生态和景观产生积极作用的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_478a8727bc8a_9 : Rule :=
  ⟨"下列区域应当划定城市绿线：", .candidate, ["已建成的和规划预留的公共绿地、防护绿地、生产绿地、居住区绿地、单位附属绿地、风景林地等", "海岸带、海防林带，江河两岸、红树林保护区、地质公园、古树名木保护范围、林地、水库周围、饮用水源保护区、铁路、公路沿线两侧等的绿地控制区域", "其他对城市生态和景观产生积极作用的区域"]⟩
theorem rule_478a8727bc8a_9 (e : Evidence) :
    confirmed check_478a8727bc8a_9 e = true ↔ e.sameCase = true ∧ e.common check_478a8727bc8a_9.head = .yes ∧
      (∃ s ∈ check_478a8727bc8a_9.items, matched check_478a8727bc8a_9 e s = true) ∧
      (requiresAll check_478a8727bc8a_9.mode = true → ∀ s ∈ check_478a8727bc8a_9.items, accounted check_478a8727bc8a_9 e s = true) :=
  confirmed_iff check_478a8727bc8a_9 e
set_option maxRecDepth 4096 in
example : tests check_478a8727bc8a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第五十四条（节选）　市、区人民政府及其相关行政管理部门开展房屋安全应急抢险时，可以根据实际情况采取下列措施：（一）切断电力、可燃气体和液体的输送；（二）利用邻近建筑物和有关设施；（三）划定警示区、实行临时交通管理措施；（四）拆除或者破损毗邻的建筑物、构筑物，但事后应当负责修复；（五）依法可以采取的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_60382a2061a4_54 : Rule :=
  ⟨"市、区人民政府及其相关行政管理部门开展房屋安全应急抢险时，可以根据实际情况采取下列措施：", .candidate, ["切断电力、可燃气体和液体的输送", "利用邻近建筑物和有关设施", "划定警示区、实行临时交通管理措施", "拆除或者破损毗邻的建筑物、构筑物，但事后应当负责修复", "依法可以采取的其他措施"]⟩
theorem rule_60382a2061a4_54 (e : Evidence) :
    confirmed check_60382a2061a4_54 e = true ↔ e.sameCase = true ∧ e.common check_60382a2061a4_54.head = .yes ∧
      (∃ s ∈ check_60382a2061a4_54.items, matched check_60382a2061a4_54 e s = true) ∧
      (requiresAll check_60382a2061a4_54.mode = true → ∀ s ∈ check_60382a2061a4_54.items, accounted check_60382a2061a4_54 e s = true) :=
  confirmed_iff check_60382a2061a4_54 e
set_option maxRecDepth 4096 in
example : tests check_60382a2061a4_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第六十五条（节选）　本条例所称的用语含义：（一）承重结构，是指房屋的承重墙、梁、柱、楼板、基础结构或者剪力墙等构件；（二）房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定；（三）危险房屋，是指结构已严重损坏或者承重构件已处于危险状态，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋；（四）居民自建房屋，是指主城区范围内居民利用宅基地自行建造，并依法登记的房屋。
连续编号分项核对·列举事项的分项归属
-/
def check_60382a2061a4_65 : Rule :=
  ⟨"本条例所称的用语含义：", .candidate, ["承重结构，是指房屋的承重墙、梁、柱、楼板、基础结构或者剪力墙等构件", "房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定", "危险房屋，是指结构已严重损坏或者承重构件已处于危险状态，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋", "居民自建房屋，是指主城区范围内居民利用宅基地自行建造，并依法登记的房屋"]⟩
theorem rule_60382a2061a4_65 (e : Evidence) :
    confirmed check_60382a2061a4_65 e = true ↔ e.sameCase = true ∧ e.common check_60382a2061a4_65.head = .yes ∧
      (∃ s ∈ check_60382a2061a4_65.items, matched check_60382a2061a4_65 e s = true) ∧
      (requiresAll check_60382a2061a4_65.mode = true → ∀ s ∈ check_60382a2061a4_65.items, accounted check_60382a2061a4_65 e s = true) :=
  confirmed_iff check_60382a2061a4_65 e
set_option maxRecDepth 4096 in
example : tests check_60382a2061a4_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十五条（节选）　区房屋行政管理部门应当建立巡查制度，对房屋租赁情况进行日常检查，并做好下列工作：（一）发现房屋租赁和人口信息登记不实的，应当及时进行信息更改；（二）发现未进行房屋租赁备案的，告知房屋出租人及时办理；（三）发现房屋存在安全隐患的，督促房屋出租人及时整改；（四）发现违反治安、消防、城市管理、规划、卫生等法律、法规的行为，及时告知有关行政管理部门。
连续编号分项核对·逐项要求的履行记录
-/
def check_817aa7a2d896_25 : Rule :=
  ⟨"区房屋行政管理部门应当建立巡查制度，对房屋租赁情况进行日常检查，并做好下列工作：", .duty, ["发现房屋租赁和人口信息登记不实的，应当及时进行信息更改", "发现未进行房屋租赁备案的，告知房屋出租人及时办理", "发现房屋存在安全隐患的，督促房屋出租人及时整改", "发现违反治安、消防、城市管理、规划、卫生等法律、法规的行为，及时告知有关行政管理部门"]⟩
theorem rule_817aa7a2d896_25 (e : Evidence) :
    confirmed check_817aa7a2d896_25 e = true ↔ e.sameCase = true ∧ e.common check_817aa7a2d896_25.head = .yes ∧
      (∃ s ∈ check_817aa7a2d896_25.items, matched check_817aa7a2d896_25 e s = true) ∧
      (requiresAll check_817aa7a2d896_25.mode = true → ∀ s ∈ check_817aa7a2d896_25.items, accounted check_817aa7a2d896_25 e s = true) :=
  confirmed_iff check_817aa7a2d896_25 e
set_option maxRecDepth 4096 in
example : tests check_817aa7a2d896_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第二十五条（节选）　生活垃圾应当采取以下方式分类处置：（一）厨余垃圾采用先进技术工艺进行资源化或者无害化处置；（二）可回收物由再生资源回收利用企业或者资源综合利用企业采取循环利用的方式进行处置；（三）有害垃圾由具有危险废物经营许可证的单位进行无害化处置；（四）其他垃圾通过焚烧、填埋等方式进行资源化或者无害化处置。
连续编号分项核对·逐项要求的履行记录
-/
def check_3275fa3ccb9d_25 : Rule :=
  ⟨"生活垃圾应当采取以下方式分类处置：", .duty, ["厨余垃圾采用先进技术工艺进行资源化或者无害化处置", "可回收物由再生资源回收利用企业或者资源综合利用企业采取循环利用的方式进行处置", "有害垃圾由具有危险废物经营许可证的单位进行无害化处置", "其他垃圾通过焚烧、填埋等方式进行资源化或者无害化处置"]⟩
theorem rule_3275fa3ccb9d_25 (e : Evidence) :
    confirmed check_3275fa3ccb9d_25 e = true ↔ e.sameCase = true ∧ e.common check_3275fa3ccb9d_25.head = .yes ∧
      (∃ s ∈ check_3275fa3ccb9d_25.items, matched check_3275fa3ccb9d_25 e s = true) ∧
      (requiresAll check_3275fa3ccb9d_25.mode = true → ∀ s ∈ check_3275fa3ccb9d_25.items, accounted check_3275fa3ccb9d_25 e s = true) :=
  confirmed_iff check_3275fa3ccb9d_25 e
set_option maxRecDepth 4096 in
example : tests check_3275fa3ccb9d_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第十四条（节选）　下列区域或者场所的病媒生物预防控制工作分别由以下单位负责组织实施：（一）海岸、河道、湖泊、沟渠、水库、水源地等区域由管理或者使用单位负责；（二）林区由管理或者使用单位负责；（三）农田由镇人民政府或者经营单位负责；（四）公共交通工具以及相关场所由经营管理单位负责；（五）责任不明确的区域、场所由市或者区爱卫办负责。
连续编号分项核对·列举事项的分项归属
-/
def check_8d2962a991d6_14 : Rule :=
  ⟨"下列区域或者场所的病媒生物预防控制工作分别由以下单位负责组织实施：", .candidate, ["海岸、河道、湖泊、沟渠、水库、水源地等区域由管理或者使用单位负责", "林区由管理或者使用单位负责", "农田由镇人民政府或者经营单位负责", "公共交通工具以及相关场所由经营管理单位负责", "责任不明确的区域、场所由市或者区爱卫办负责"]⟩
theorem rule_8d2962a991d6_14 (e : Evidence) :
    confirmed check_8d2962a991d6_14 e = true ↔ e.sameCase = true ∧ e.common check_8d2962a991d6_14.head = .yes ∧
      (∃ s ∈ check_8d2962a991d6_14.items, matched check_8d2962a991d6_14 e s = true) ∧
      (requiresAll check_8d2962a991d6_14.mode = true → ∀ s ∈ check_8d2962a991d6_14.items, accounted check_8d2962a991d6_14 e s = true) :=
  confirmed_iff check_8d2962a991d6_14 e
set_option maxRecDepth 4096 in
example : tests check_8d2962a991d6_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十六条（节选）　科普的主要内容：（一）政治、经济、社会等科学知识；（二）当代科学发展的新思想、新理论、新方法、新成果；（三）新技术、新工艺、新材料、新能源、新产品的知识；（四）信息技术、生态与环境保护、资源合理开发与综合利用、气候与气候变化和抵御自然灾害等方面的科技知识；（五）有关医药康复卫生保健、疾病预防控制、优生优育和商品使用等日常生活中的科技知识；（六）其他科技知识。
连续编号分项核对·列举事项的分项归属
-/
def check_beea3571e9a6_26 : Rule :=
  ⟨"科普的主要内容：", .candidate, ["政治、经济、社会等科学知识", "当代科学发展的新思想、新理论、新方法、新成果", "新技术、新工艺、新材料、新能源、新产品的知识", "信息技术、生态与环境保护、资源合理开发与综合利用、气候与气候变化和抵御自然灾害等方面的科技知识", "有关医药康复卫生保健、疾病预防控制、优生优育和商品使用等日常生活中的科技知识", "其他科技知识"]⟩
theorem rule_beea3571e9a6_26 (e : Evidence) :
    confirmed check_beea3571e9a6_26 e = true ↔ e.sameCase = true ∧ e.common check_beea3571e9a6_26.head = .yes ∧
      (∃ s ∈ check_beea3571e9a6_26.items, matched check_beea3571e9a6_26 e s = true) ∧
      (requiresAll check_beea3571e9a6_26.mode = true → ∀ s ∈ check_beea3571e9a6_26.items, accounted check_beea3571e9a6_26 e s = true) :=
  confirmed_iff check_beea3571e9a6_26 e
set_option maxRecDepth 4096 in
example : tests check_beea3571e9a6_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第十二条（节选）　下列部门和单位应当协助防控和处置违法建筑：（一）工商、卫生、食品药品监管、文化广电、公安、消防等部门核发有关证照时，对无法提供有关建筑物、构筑物合法证明的，不得核发有关证照；（二）供水、供电、供气、生产销售商品混凝土等企业接到城管执法部门要求协助防控和处置违法建筑的书面通知之日起，不得向未依法取得建设工程规划许可证或者乡村建设规划许可证的在建项目供水、供电、供气或者供应商品混凝土；（三）建设工程设计单位不得为未依法取得建设工程规划许可证的建设项目出具正式的设计施工图纸；（四）建筑施工单位不得承建未取得建设工程规划许可证或者乡村建设规划许可证的建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_8ed4966f512e_12 : Rule :=
  ⟨"下列部门和单位应当协助防控和处置违法建筑：", .candidate, ["工商、卫生、食品药品监管、文化广电、公安、消防等部门核发有关证照时，对无法提供有关建筑物、构筑物合法证明的，不得核发有关证照", "供水、供电、供气、生产销售商品混凝土等企业接到城管执法部门要求协助防控和处置违法建筑的书面通知之日起，不得向未依法取得建设工程规划许可证或者乡村建设规划许可证的在建项目供水、供电、供气或者供应商品混凝土", "建设工程设计单位不得为未依法取得建设工程规划许可证的建设项目出具正式的设计施工图纸", "建筑施工单位不得承建未取得建设工程规划许可证或者乡村建设规划许可证的建设项目"]⟩
theorem rule_8ed4966f512e_12 (e : Evidence) :
    confirmed check_8ed4966f512e_12 e = true ↔ e.sameCase = true ∧ e.common check_8ed4966f512e_12.head = .yes ∧
      (∃ s ∈ check_8ed4966f512e_12.items, matched check_8ed4966f512e_12 e s = true) ∧
      (requiresAll check_8ed4966f512e_12.mode = true → ∀ s ∈ check_8ed4966f512e_12.items, accounted check_8ed4966f512e_12 e s = true) :=
  confirmed_iff check_8ed4966f512e_12 e
set_option maxRecDepth 4096 in
example : tests check_8ed4966f512e_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第十五条（节选）　城镇违法建筑有下列情形之一，可采取改正措施消除对规划实施影响的，城管执法部门应当责令停止建设，限期改正，处以建设工程造价5%以上10%以下的罚款：（一）未取得建设工程规划许可证，但已取得城乡规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后符合审查文件要求的；（二）取得建设工程规划许可证，但未按照许可证的规定进行建设，采取局部拆除或者改建等整改措施后能够符合建设工程规划许可证要求的。
连续编号分项核对·择一事由的触发
-/
def check_8ed4966f512e_15 : Rule :=
  ⟨"城镇违法建筑有下列情形之一，可采取改正措施消除对规划实施影响的，城管执法部门应当责令停止建设，限期改正，处以建设工程造价5%以上10%以下的罚款：", .reason, ["未取得建设工程规划许可证，但已取得城乡规划主管部门的建设工程设计方案审查文件，且建设内容符合或者采取局部拆除等整改措施后符合审查文件要求的", "取得建设工程规划许可证，但未按照许可证的规定进行建设，采取局部拆除或者改建等整改措施后能够符合建设工程规划许可证要求的"]⟩
theorem rule_8ed4966f512e_15 (e : Evidence) :
    confirmed check_8ed4966f512e_15 e = true ↔ e.sameCase = true ∧ e.common check_8ed4966f512e_15.head = .yes ∧
      (∃ s ∈ check_8ed4966f512e_15.items, matched check_8ed4966f512e_15 e s = true) ∧
      (requiresAll check_8ed4966f512e_15.mode = true → ∀ s ∈ check_8ed4966f512e_15.items, accounted check_8ed4966f512e_15 e s = true) :=
  confirmed_iff check_8ed4966f512e_15 e
set_option maxRecDepth 4096 in
example : tests check_8ed4966f512e_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
