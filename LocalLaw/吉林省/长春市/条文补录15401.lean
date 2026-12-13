import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第四条（节选）　主任会议处理常务委员会的重要日常工作：（一）研究提出常务委员会会议的建议议题，决定每次会议会期，拟定会议议程草案和日程草案；（二）研究常务委员会的重要工作报告草案和专题报告草案；向常务委员会提出属于常务委员会职权范围内的议案；研究地方性法规草案和决定、决议草案，决定是否提请常务委员会会议审议或者表决；（三）研究提出常务委员会向市人民代表大会所作的工作报告草案和召开市人民代表大会会议有关准备事项的建议，提请常务委员会会议审议；（四）对市人民政府、市人民代表大会专门委员会向常务委员会提出的议案，研究决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再提请常务委员会会议审议；对常务委员会组成人员五人以上联名向常务委员会提出的议案，研究决定是否提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再决定是否提请常务委员会会议审议；（五）对依法向常务委员会书面提出的对市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案，研究决定交被质询机关答复，并明确答复质询的方式、时间和场合；（六）听取专门委员会和常务委员会办事机构、工作机构重要工作安排和工作情况的汇报；指导和协调专门委员会的日常工作；（七）听取和讨论市人民政府、市监察委员会、市中级人民法院、市人民检察院和专门委员会提请主任会议讨论和常务委员会审议的重要事项；（八）研究确定向常务委员会提请补充任命专门委员会的个别副主任委员和部分委员，任免常务委员会副秘书长、常务委员会各办事机构、工作机构负责人，以及依法应当由主任会议提请常务委员会任免的其他人事任免事项；（九）研究决定常务委员会立法规划、立法计划、专项工作报告的年度计划、年度执法检查计划及其变更；组织部署全市性执法检查、代表视察、专题调查研究等重要活动；决定专项工作报告、执法检查报告、视察报告以及市人民政府、市监察委员会、市中级人民法院和市人民检察院对其研究处理情况的报告提请常务委员会会议审议；（十）听取专门委员会提出的关于市人民代表大会主席团交付的代表议案的审议结果报告，决定是否提请常务委员会会议审议；检查督促代表议案和建议、批评、意见的办理工作；（十一）听取有关专门委员会提出的市人民政府不适当的决定、命令和县（市）区人大及其常务委员会不适当的决议、决定的初步审查意见和予以撤销议案，决定是否提请常务委员会会议审议；（十二）提出关于特定问题调查委员会组成人员建议名单及相关事项；决定常务委员会组成人员关于组织特定问题调查委员会的提议提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，再决定提请常务委员会会议审议；（十三）向常务委员会提请审议撤职案；决定常务委员会组成人员提出的撤职案是否提请常务委员会审议，或者由主任会议提议，组织调查委员会，根据调查委员会的报告提请常务委员会会议审议决定；（十四）讨论和拟定常务委员会年度工作要点草案，提请常务委员会会议审议通过，并组织实施；（十五）办理全国、省人民代表大会常务委员会交办的事项；（十六）处理常务委员会其他重要日常工作。
连续编号分项核对·列举事项的分项归属
-/
def check_9cd8f479527a_4 : Rule :=
  ⟨"主任会议处理常务委员会的重要日常工作：", .candidate, ["研究提出常务委员会会议的建议议题，决定每次会议会期，拟定会议议程草案和日程草案", "研究常务委员会的重要工作报告草案和专题报告草案；向常务委员会提出属于常务委员会职权范围内的议案；研究地方性法规草案和决定、决议草案，决定是否提请常务委员会会议审议或者表决", "研究提出常务委员会向市人民代表大会所作的工作报告草案和召开市人民代表大会会议有关准备事项的建议，提请常务委员会会议审议", "对市人民政府、市人民代表大会专门委员会向常务委员会提出的议案，研究决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再提请常务委员会会议审议；对常务委员会组成人员五人以上联名向常务委员会提出的议案，研究决定是否提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，再决定是否提请常务委员会会议审议", "对依法向常务委员会书面提出的对市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案，研究决定交被质询机关答复，并明确答复质询的方式、时间和场合", "听取专门委员会和常务委员会办事机构、工作机构重要工作安排和工作情况的汇报；指导和协调专门委员会的日常工作", "听取和讨论市人民政府、市监察委员会、市中级人民法院、市人民检察院和专门委员会提请主任会议讨论和常务委员会审议的重要事项", "研究确定向常务委员会提请补充任命专门委员会的个别副主任委员和部分委员，任免常务委员会副秘书长、常务委员会各办事机构、工作机构负责人，以及依法应当由主任会议提请常务委员会任免的其他人事任免事项", "研究决定常务委员会立法规划、立法计划、专项工作报告的年度计划、年度执法检查计划及其变更；组织部署全市性执法检查、代表视察、专题调查研究等重要活动；决定专项工作报告、执法检查报告、视察报告以及市人民政府、市监察委员会、市中级人民法院和市人民检察院对其研究处理情况的报告提请常务委员会会议审议", "听取专门委员会提出的关于市人民代表大会主席团交付的代表议案的审议结果报告，决定是否提请常务委员会会议审议；检查督促代表议案和建议、批评、意见的办理工作", "听取有关专门委员会提出的市人民政府不适当的决定、命令和县（市）区人大及其常务委员会不适当的决议、决定的初步审查意见和予以撤销议案，决定是否提请常务委员会会议审议", "提出关于特定问题调查委员会组成人员建议名单及相关事项；决定常务委员会组成人员关于组织特定问题调查委员会的提议提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，再决定提请常务委员会会议审议", "向常务委员会提请审议撤职案；决定常务委员会组成人员提出的撤职案是否提请常务委员会审议，或者由主任会议提议，组织调查委员会，根据调查委员会的报告提请常务委员会会议审议决定", "讨论和拟定常务委员会年度工作要点草案，提请常务委员会会议审议通过，并组织实施", "办理全国、省人民代表大会常务委员会交办的事项", "处理常务委员会其他重要日常工作"]⟩
theorem rule_9cd8f479527a_4 (e : Evidence) :
    confirmed check_9cd8f479527a_4 e = true ↔ e.sameCase = true ∧ e.common check_9cd8f479527a_4.head = .yes ∧
      (∃ s ∈ check_9cd8f479527a_4.items, matched check_9cd8f479527a_4 e s = true) ∧
      (requiresAll check_9cd8f479527a_4.mode = true → ∀ s ∈ check_9cd8f479527a_4.items, accounted check_9cd8f479527a_4 e s = true) :=
  confirmed_iff check_9cd8f479527a_4 e
set_option maxRecDepth 4096 in
example : tests check_9cd8f479527a_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第十三条（节选）　任何单位和个人不得违反法律、法规和国务院、省人民政府规定，要求企业做出下列行为：（一）购买指定的商品、有价证券；（二）为他人提供贷款担保，强制保险；（三）订购指定的报刊、杂志、图书，出资编纂各类图书、资料；（四）接受指定的有偿服务、培训、咨询等；（五）支付出国、旅游、考察、出差、会议、就餐、医疗、修理、购物、通讯等费用；（六）支付应当由行政机关承担的公务费用；（七）提供赞助、借款、垫付资金，提供劳务、财物；（八）接受评比、达标、升级等活动；（九）参加学术研究、展览、展销；（十）参加学会、协会、研究会等社会团体；（十一）支付行政许可申请书格式文本费用；（十二）其他不应当负担的事项。
连续编号分项核对·列举禁令的行为命中
-/
def check_b9d7096a1780_13 : Rule :=
  ⟨"任何单位和个人不得违反法律、法规和国务院、省人民政府规定，要求企业做出下列行为：", .prohibited, ["购买指定的商品、有价证券", "为他人提供贷款担保，强制保险", "订购指定的报刊、杂志、图书，出资编纂各类图书、资料", "接受指定的有偿服务、培训、咨询等", "支付出国、旅游、考察、出差、会议、就餐、医疗、修理、购物、通讯等费用", "支付应当由行政机关承担的公务费用", "提供赞助、借款、垫付资金，提供劳务、财物", "接受评比、达标、升级等活动", "参加学术研究、展览、展销", "参加学会、协会、研究会等社会团体", "支付行政许可申请书格式文本费用", "其他不应当负担的事项"]⟩
theorem rule_b9d7096a1780_13 (e : Evidence) :
    confirmed check_b9d7096a1780_13 e = true ↔ e.sameCase = true ∧ e.common check_b9d7096a1780_13.head = .yes ∧
      (∃ s ∈ check_b9d7096a1780_13.items, matched check_b9d7096a1780_13 e s = true) ∧
      (requiresAll check_b9d7096a1780_13.mode = true → ∀ s ∈ check_b9d7096a1780_13.items, accounted check_b9d7096a1780_13 e s = true) :=
  confirmed_iff check_b9d7096a1780_13 e
set_option maxRecDepth 4096 in
example : tests check_b9d7096a1780_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第十八条（节选）　市、县（市）区人民政府和有关部门应当构建亲清政商关系，建立政企沟通机制，可以通过下列方式听取有关企业等经营主体意见建议，帮助解决发展中的重大问题：（一）在官方网站、官方微博和微信公众号与经营主体交流；（二）向经营主体通报经济运行等情况；（三）邀请企业家开展调研；（四）组织经营主体和行业协会、商会参加旨在推广企业产品或者服务的展销会、推介会等经贸交流活动；（五）组织经营主体和行业协会、商会相关人员参加政策宣传、产业提升、人才培养和推广应用新技术、新模式等培训活动；（六）应邀参加经营主体和行业协会、商会举办的座谈会、年会等活动；（七）组织或者应邀参加旨在帮助经营主体解决发展中重大问题的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_45549668c7df_18 : Rule :=
  ⟨"市、县（市）区人民政府和有关部门应当构建亲清政商关系，建立政企沟通机制，可以通过下列方式听取有关企业等经营主体意见建议，帮助解决发展中的重大问题：", .candidate, ["在官方网站、官方微博和微信公众号与经营主体交流", "向经营主体通报经济运行等情况", "邀请企业家开展调研", "组织经营主体和行业协会、商会参加旨在推广企业产品或者服务的展销会、推介会等经贸交流活动", "组织经营主体和行业协会、商会相关人员参加政策宣传、产业提升、人才培养和推广应用新技术、新模式等培训活动", "应邀参加经营主体和行业协会、商会举办的座谈会、年会等活动", "组织或者应邀参加旨在帮助经营主体解决发展中重大问题的其他活动"]⟩
theorem rule_45549668c7df_18 (e : Evidence) :
    confirmed check_45549668c7df_18 e = true ↔ e.sameCase = true ∧ e.common check_45549668c7df_18.head = .yes ∧
      (∃ s ∈ check_45549668c7df_18.items, matched check_45549668c7df_18 e s = true) ∧
      (requiresAll check_45549668c7df_18.mode = true → ∀ s ∈ check_45549668c7df_18.items, accounted check_45549668c7df_18 e s = true) :=
  confirmed_iff check_45549668c7df_18 e
set_option maxRecDepth 4096 in
example : tests check_45549668c7df_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第十七条（节选）　城市公共供水设施及与其相连接的供水设施的维护责任，按照下列规定划分：（一）城市公共供水设施，验收合格后由城市公共供水企业负责；（二）新建居民住宅二次供水设施，建管交接后由城市公共供水企业负责；（三）既有居民住宅二次供水设施，建管交接后由城市公共供水企业负责；尚未移交城市公共供水企业的，由供水设施产权单位或者其委托的管理服务单位负责；（四）用户水表后的供水管道及其附属设施，由房屋产权人负责；（五）用户供水管道无支线连接阀门的，建筑物墙外五米（含五米）以外的供水设施，由城市公共供水企业管理、维护；五米以内的供水设施，由建筑物产权人维护；（六）单位专用供水管道及其附属设施，由产权单位负责；自建供水设施由产权单位、使用单位或者其委托的单位负责维护。
连续编号分项核对·列举事项的分项归属
-/
def check_7b8391d0e3f8_17 : Rule :=
  ⟨"城市公共供水设施及与其相连接的供水设施的维护责任，按照下列规定划分：", .candidate, ["城市公共供水设施，验收合格后由城市公共供水企业负责", "新建居民住宅二次供水设施，建管交接后由城市公共供水企业负责", "既有居民住宅二次供水设施，建管交接后由城市公共供水企业负责；尚未移交城市公共供水企业的，由供水设施产权单位或者其委托的管理服务单位负责", "用户水表后的供水管道及其附属设施，由房屋产权人负责", "用户供水管道无支线连接阀门的，建筑物墙外五米（含五米）以外的供水设施，由城市公共供水企业管理、维护；五米以内的供水设施，由建筑物产权人维护", "单位专用供水管道及其附属设施，由产权单位负责；自建供水设施由产权单位、使用单位或者其委托的单位负责维护"]⟩
theorem rule_7b8391d0e3f8_17 (e : Evidence) :
    confirmed check_7b8391d0e3f8_17 e = true ↔ e.sameCase = true ∧ e.common check_7b8391d0e3f8_17.head = .yes ∧
      (∃ s ∈ check_7b8391d0e3f8_17.items, matched check_7b8391d0e3f8_17 e s = true) ∧
      (requiresAll check_7b8391d0e3f8_17.mode = true → ∀ s ∈ check_7b8391d0e3f8_17.items, accounted check_7b8391d0e3f8_17 e s = true) :=
  confirmed_iff check_7b8391d0e3f8_17 e
set_option maxRecDepth 4096 in
example : tests check_7b8391d0e3f8_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第四十八条（节选）　禁止转供城市公共供水和下列盗用城市公共供水的行为：（一）擅自在城市公共供水管道及附属设施上打孔、连接管道取水；（二）在水表前取水；（三）故意损坏或者擅自更换、拆除水表（含开启铅封）取水；（四）故意干扰水表的正常运行，致使计量减少或不计量取水；（五）非消防需要动用公共消防供水设施取水；（六）其他盗用城市公共供水的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_7b8391d0e3f8_48 : Rule :=
  ⟨"禁止转供城市公共供水和下列盗用城市公共供水的行为：", .prohibited, ["擅自在城市公共供水管道及附属设施上打孔、连接管道取水", "在水表前取水", "故意损坏或者擅自更换、拆除水表（含开启铅封）取水", "故意干扰水表的正常运行，致使计量减少或不计量取水", "非消防需要动用公共消防供水设施取水", "其他盗用城市公共供水的行为"]⟩
theorem rule_7b8391d0e3f8_48 (e : Evidence) :
    confirmed check_7b8391d0e3f8_48 e = true ↔ e.sameCase = true ∧ e.common check_7b8391d0e3f8_48.head = .yes ∧
      (∃ s ∈ check_7b8391d0e3f8_48.items, matched check_7b8391d0e3f8_48 e s = true) ∧
      (requiresAll check_7b8391d0e3f8_48.mode = true → ∀ s ∈ check_7b8391d0e3f8_48.items, accounted check_7b8391d0e3f8_48 e s = true) :=
  confirmed_iff check_7b8391d0e3f8_48 e
set_option maxRecDepth 4096 in
example : tests check_7b8391d0e3f8_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6c0fb250cca
原文节选
第二十二条（节选）　禁止携带犬只进入下列场所：（一）机关、学校、幼儿园、少年儿童活动场所、医疗机构；（二）商场、超市、餐饮场所、宾馆、候车（机）室等公共场所；（三）体育场馆、文化馆、博物馆、图书馆、展览馆、影剧院等公共文化体育娱乐场所；（四）水源保护区；（五）烈士陵园、文物保护单位；（六）其他明示禁止携带犬只进入的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_f608e370159b_22 : Rule :=
  ⟨"禁止携带犬只进入下列场所：", .prohibited, ["机关、学校、幼儿园、少年儿童活动场所、医疗机构", "商场、超市、餐饮场所、宾馆、候车（机）室等公共场所", "体育场馆、文化馆、博物馆、图书馆、展览馆、影剧院等公共文化体育娱乐场所", "水源保护区", "烈士陵园、文物保护单位", "其他明示禁止携带犬只进入的区域"]⟩
theorem rule_f608e370159b_22 (e : Evidence) :
    confirmed check_f608e370159b_22 e = true ↔ e.sameCase = true ∧ e.common check_f608e370159b_22.head = .yes ∧
      (∃ s ∈ check_f608e370159b_22.items, matched check_f608e370159b_22 e s = true) ∧
      (requiresAll check_f608e370159b_22.mode = true → ∀ s ∈ check_f608e370159b_22.items, accounted check_f608e370159b_22 e s = true) :=
  confirmed_iff check_f608e370159b_22 e
set_option maxRecDepth 4096 in
example : tests check_f608e370159b_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第八十四条（节选）　本条例下列用语的含义：（一）基本养老服务，是指由国家直接提供或者通过一定方式支持相关主体向老年人提供的，旨在实现老有所养、老有所依必需的基础性、普惠性、兜底性服务；（二）居家社区养老服务，是指通过上门、远程支持等方式，为老年人在其住所内提供养老服务，以及依托社区（包含农村社区）养老服务设施，为城乡老年人提供养老服务；（三）养老服务机构，是指养老机构、居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业、事业单位和社会组织；（四）养老机构，是指依法登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构；（五）养老服务设施，是指专门为老年人提供生活照料、康复护理、托管照护、医疗卫生等服务的房屋和场地设施。
连续编号分项核对·列举事项的分项归属
-/
def check_1f7058b70cb9_84 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["基本养老服务，是指由国家直接提供或者通过一定方式支持相关主体向老年人提供的，旨在实现老有所养、老有所依必需的基础性、普惠性、兜底性服务", "居家社区养老服务，是指通过上门、远程支持等方式，为老年人在其住所内提供养老服务，以及依托社区（包含农村社区）养老服务设施，为城乡老年人提供养老服务", "养老服务机构，是指养老机构、居家社区养老服务机构，以及经营范围和组织章程中包含养老服务内容的其他企业、事业单位和社会组织", "养老机构，是指依法登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构", "养老服务设施，是指专门为老年人提供生活照料、康复护理、托管照护、医疗卫生等服务的房屋和场地设施"]⟩
theorem rule_1f7058b70cb9_84 (e : Evidence) :
    confirmed check_1f7058b70cb9_84 e = true ↔ e.sameCase = true ∧ e.common check_1f7058b70cb9_84.head = .yes ∧
      (∃ s ∈ check_1f7058b70cb9_84.items, matched check_1f7058b70cb9_84 e s = true) ∧
      (requiresAll check_1f7058b70cb9_84.mode = true → ∀ s ∈ check_1f7058b70cb9_84.items, accounted check_1f7058b70cb9_84 e s = true) :=
  confirmed_iff check_1f7058b70cb9_84 e
set_option maxRecDepth 4096 in
example : tests check_1f7058b70cb9_84 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e755b68e25f63
原文节选
第十二条（节选）　禁止销售下列农业机械：（一）伪劣、假冒的；（二）已到报废标准的；（三）售前检验不合格的。
连续编号分项核对·列举禁令的行为命中
-/
def check_9a302beea501_12 : Rule :=
  ⟨"禁止销售下列农业机械：", .prohibited, ["伪劣、假冒的", "已到报废标准的", "售前检验不合格的"]⟩
theorem rule_9a302beea501_12 (e : Evidence) :
    confirmed check_9a302beea501_12 e = true ↔ e.sameCase = true ∧ e.common check_9a302beea501_12.head = .yes ∧
      (∃ s ∈ check_9a302beea501_12.items, matched check_9a302beea501_12 e s = true) ∧
      (requiresAll check_9a302beea501_12.mode = true → ∀ s ∈ check_9a302beea501_12.items, accounted check_9a302beea501_12 e s = true) :=
  confirmed_iff check_9a302beea501_12 e
set_option maxRecDepth 4096 in
example : tests check_9a302beea501_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十三条（节选）　市、县（市）区人民政府应当加强下列与农村环境治理有关的基础设施建设：（一）生活饮用水、燃气、供热、排水设施；（二）公共厕所和生活垃圾、建筑垃圾、污水处理设施；（三）道路、桥涵、绿地、园林绿化设施；（四）秸秆、农膜、粪污、农药包装物、病死畜禽处理设施；（五）其他与农村环境治理有关的基础设施。
连续编号分项核对·列举事项的分项归属
-/
def check_b66879de6dcf_13 : Rule :=
  ⟨"市、县（市）区人民政府应当加强下列与农村环境治理有关的基础设施建设：", .candidate, ["生活饮用水、燃气、供热、排水设施", "公共厕所和生活垃圾、建筑垃圾、污水处理设施", "道路、桥涵、绿地、园林绿化设施", "秸秆、农膜、粪污、农药包装物、病死畜禽处理设施", "其他与农村环境治理有关的基础设施"]⟩
theorem rule_b66879de6dcf_13 (e : Evidence) :
    confirmed check_b66879de6dcf_13 e = true ↔ e.sameCase = true ∧ e.common check_b66879de6dcf_13.head = .yes ∧
      (∃ s ∈ check_b66879de6dcf_13.items, matched check_b66879de6dcf_13 e s = true) ∧
      (requiresAll check_b66879de6dcf_13.mode = true → ∀ s ∈ check_b66879de6dcf_13.items, accounted check_b66879de6dcf_13 e s = true) :=
  confirmed_iff check_b66879de6dcf_13 e
set_option maxRecDepth 4096 in
example : tests check_b66879de6dcf_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第二十七条（节选）　任何单位和个人不得实施影响垃圾治理的下列行为：（一）在非指定地点堆放、弃置、抛撒、焚烧、倾倒垃圾；（二）将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋；（三）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运设施、场所或者改变其用途；（四）擅自关闭、闲置或者拆除农村生活垃圾处理设施、场所；（五）其他影响垃圾治理的行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_b66879de6dcf_27 : Rule :=
  ⟨"任何单位和个人不得实施影响垃圾治理的下列行为：", .prohibited, ["在非指定地点堆放、弃置、抛撒、焚烧、倾倒垃圾", "将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物等向指定场所以外的农村转移、倾倒、填埋", "擅自拆除、迁移、改建、停用农村生活垃圾收集、转运设施、场所或者改变其用途", "擅自关闭、闲置或者拆除农村生活垃圾处理设施、场所", "其他影响垃圾治理的行为"]⟩
theorem rule_b66879de6dcf_27 (e : Evidence) :
    confirmed check_b66879de6dcf_27 e = true ↔ e.sameCase = true ∧ e.common check_b66879de6dcf_27.head = .yes ∧
      (∃ s ∈ check_b66879de6dcf_27.items, matched check_b66879de6dcf_27 e s = true) ∧
      (requiresAll check_b66879de6dcf_27.mode = true → ∀ s ∈ check_b66879de6dcf_27.items, accounted check_b66879de6dcf_27 e s = true) :=
  confirmed_iff check_b66879de6dcf_27 e
set_option maxRecDepth 4096 in
example : tests check_b66879de6dcf_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第八条（节选）　属于下列情况，可以制定法规：（一）法律、行政法规和本省法规有授权规定的；（二）为保证宪法、法律、行政法规和本省法规在本市实施的；（三）除国家专属立法权外国家和省尚未立法，本市实际需要的；（四）市人民政府制定的规章，根据需要应当制定法规的；（五）其他属于地方性事务需要的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3808b0159140_8 : Rule :=
  ⟨"属于下列情况，可以制定法规：", .candidate, ["法律、行政法规和本省法规有授权规定的", "为保证宪法、法律、行政法规和本省法规在本市实施的", "除国家专属立法权外国家和省尚未立法，本市实际需要的", "市人民政府制定的规章，根据需要应当制定法规的", "其他属于地方性事务需要的事项"]⟩
theorem rule_3808b0159140_8 (e : Evidence) :
    confirmed check_3808b0159140_8 e = true ↔ e.sameCase = true ∧ e.common check_3808b0159140_8.head = .yes ∧
      (∃ s ∈ check_3808b0159140_8.items, matched check_3808b0159140_8 e s = true) ∧
      (requiresAll check_3808b0159140_8.mode = true → ∀ s ∈ check_3808b0159140_8.items, accounted check_3808b0159140_8 e s = true) :=
  confirmed_iff check_3808b0159140_8 e
set_option maxRecDepth 4096 in
example : tests check_3808b0159140_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十五条（节选）　下列房地产不得转让：（一）未依法登记领取权属证书的；（二）权属有争议的；（三）依法收回土地使用权的；（四）司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地产权利的；（五）以出让方式取得土地使用权的，不符合《中华人民共和国城市房地产管理法》规定的条件的；（六）共有房地产，未经其他共有人书面同意的；（七）法律、行政法规规定禁止转让的其他情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_264a0976f5e9_15 : Rule :=
  ⟨"下列房地产不得转让：", .prohibited, ["未依法登记领取权属证书的", "权属有争议的", "依法收回土地使用权的", "司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地产权利的", "以出让方式取得土地使用权的，不符合《中华人民共和国城市房地产管理法》规定的条件的", "共有房地产，未经其他共有人书面同意的", "法律、行政法规规定禁止转让的其他情形"]⟩
theorem rule_264a0976f5e9_15 (e : Evidence) :
    confirmed check_264a0976f5e9_15 e = true ↔ e.sameCase = true ∧ e.common check_264a0976f5e9_15.head = .yes ∧
      (∃ s ∈ check_264a0976f5e9_15.items, matched check_264a0976f5e9_15 e s = true) ∧
      (requiresAll check_264a0976f5e9_15.mode = true → ∀ s ∈ check_264a0976f5e9_15.items, accounted check_264a0976f5e9_15 e s = true) :=
  confirmed_iff check_264a0976f5e9_15 e
set_option maxRecDepth 4096 in
example : tests check_264a0976f5e9_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十三条（节选）　下列房地产不得抵押：（一）用于教育、医疗、市政等公共福利事业的房地产；（二）所有权、使用权不明或者有争议的房地产；（三）依法被查封、扣押、监管或者以其他形式限制的房地产；（四）法律、行政法规规定不得抵押的其他房地产。
连续编号分项核对·列举禁令的行为命中
-/
def check_264a0976f5e9_33 : Rule :=
  ⟨"下列房地产不得抵押：", .prohibited, ["用于教育、医疗、市政等公共福利事业的房地产", "所有权、使用权不明或者有争议的房地产", "依法被查封、扣押、监管或者以其他形式限制的房地产", "法律、行政法规规定不得抵押的其他房地产"]⟩
theorem rule_264a0976f5e9_33 (e : Evidence) :
    confirmed check_264a0976f5e9_33 e = true ↔ e.sameCase = true ∧ e.common check_264a0976f5e9_33.head = .yes ∧
      (∃ s ∈ check_264a0976f5e9_33.items, matched check_264a0976f5e9_33 e s = true) ∧
      (requiresAll check_264a0976f5e9_33.mode = true → ∀ s ∈ check_264a0976f5e9_33.items, accounted check_264a0976f5e9_33 e s = true) :=
  confirmed_iff check_264a0976f5e9_33 e
set_option maxRecDepth 4096 in
example : tests check_264a0976f5e9_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第八条（节选）　房屋安全责任人承担下列房屋安全责任：（一）对房屋负有安全使用、定期检查维护、委托安全鉴定、及时治理安全隐患并保留相关资料的义务；（二）对因房屋使用安全事故造成的人身、财产损害依法承担赔偿责任；（三）配合做好房屋安全调查；（四）采取人员转移、防汛、防灾等应急抢险措施，以及设置危房标志；（五）对危险房屋及时采取处理措施；（六）法律、法规规定的其他责任。
连续编号分项核对·列举事项的分项归属
-/
def check_f9676546c285_8 : Rule :=
  ⟨"房屋安全责任人承担下列房屋安全责任：", .candidate, ["对房屋负有安全使用、定期检查维护、委托安全鉴定、及时治理安全隐患并保留相关资料的义务", "对因房屋使用安全事故造成的人身、财产损害依法承担赔偿责任", "配合做好房屋安全调查", "采取人员转移、防汛、防灾等应急抢险措施，以及设置危房标志", "对危险房屋及时采取处理措施", "法律、法规规定的其他责任"]⟩
theorem rule_f9676546c285_8 (e : Evidence) :
    confirmed check_f9676546c285_8 e = true ↔ e.sameCase = true ∧ e.common check_f9676546c285_8.head = .yes ∧
      (∃ s ∈ check_f9676546c285_8.items, matched check_f9676546c285_8 e s = true) ∧
      (requiresAll check_f9676546c285_8.mode = true → ∀ s ∈ check_f9676546c285_8.items, accounted check_f9676546c285_8 e s = true) :=
  confirmed_iff check_f9676546c285_8 e
set_option maxRecDepth 4096 in
example : tests check_f9676546c285_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十四条（节选）　公安、公交、报刊等服务亭设置，应当达到下列要求：（一）服务亭外观与周边环境相协调；（二）按照设计的用途使用；（三）保持服务亭的整洁、完好，无乱搭设、乱贴乱画；（四）服务亭外无杂物堆放。
连续编号分项核对·逐项要求的履行记录
-/
def check_0b4d06f02c98_24 : Rule :=
  ⟨"公安、公交、报刊等服务亭设置，应当达到下列要求：", .duty, ["服务亭外观与周边环境相协调", "按照设计的用途使用", "保持服务亭的整洁、完好，无乱搭设、乱贴乱画", "服务亭外无杂物堆放"]⟩
theorem rule_0b4d06f02c98_24 (e : Evidence) :
    confirmed check_0b4d06f02c98_24 e = true ↔ e.sameCase = true ∧ e.common check_0b4d06f02c98_24.head = .yes ∧
      (∃ s ∈ check_0b4d06f02c98_24.items, matched check_0b4d06f02c98_24 e s = true) ∧
      (requiresAll check_0b4d06f02c98_24.mode = true → ∀ s ∈ check_0b4d06f02c98_24.items, accounted check_0b4d06f02c98_24 e s = true) :=
  confirmed_iff check_0b4d06f02c98_24 e
set_option maxRecDepth 4096 in
example : tests check_0b4d06f02c98_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第十七条（节选）　生产经营单位的主要负责人除履行法律、法规规定的安全生产职责外，应当落实下列安全生产事项：（一）负责本单位安全生产责任制的监督考核；（二）定期主持召开安全生产例会，听取工作汇报，研究解决安全生产重大问题；（三）定期向职工代表大会、职工大会报告安全生产工作情况;（四）建立健全本单位安全生产风险分级管控和安全生产事故隐患排查治理工作机制；（五）推进本单位安全文化建设，开展安全生产标准化建设工作；（六）配合各级人民政府及其有关部门开展生产安全事故调查，落实事故防范和整改措施；（七）落实安全生产教育和培训计划，加强职工的安全培训教育；（八）法律、法规规定的其他安全生产工作职责。
连续编号分项核对·逐项要求的履行记录
-/
def check_df78ac8642fc_17 : Rule :=
  ⟨"生产经营单位的主要负责人除履行法律、法规规定的安全生产职责外，应当落实下列安全生产事项：", .duty, ["负责本单位安全生产责任制的监督考核", "定期主持召开安全生产例会，听取工作汇报，研究解决安全生产重大问题", "定期向职工代表大会、职工大会报告安全生产工作情况", "建立健全本单位安全生产风险分级管控和安全生产事故隐患排查治理工作机制", "推进本单位安全文化建设，开展安全生产标准化建设工作", "配合各级人民政府及其有关部门开展生产安全事故调查，落实事故防范和整改措施", "落实安全生产教育和培训计划，加强职工的安全培训教育", "法律、法规规定的其他安全生产工作职责"]⟩
theorem rule_df78ac8642fc_17 (e : Evidence) :
    confirmed check_df78ac8642fc_17 e = true ↔ e.sameCase = true ∧ e.common check_df78ac8642fc_17.head = .yes ∧
      (∃ s ∈ check_df78ac8642fc_17.items, matched check_df78ac8642fc_17 e s = true) ∧
      (requiresAll check_df78ac8642fc_17.mode = true → ∀ s ∈ check_df78ac8642fc_17.items, accounted check_df78ac8642fc_17 e s = true) :=
  confirmed_iff check_df78ac8642fc_17 e
set_option maxRecDepth 4096 in
example : tests check_df78ac8642fc_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第五十条（节选）　对有关行业、领域的安全生产工作实施监督管理的部门依法对本行业、本领域生产经营单位执行有关安全生产法律、法规和国家标准、行业标准、地方标准的情况进行监督管理，并履行下列职责：（一）建立安全生产监督管理和行政执法责任制，并指导、监督、检查生产经营单位建立健全和落实安全生产管理制度;（二）对生产经营单位执行国家标准、行业标准、地方标准的情况和落实安全生产管理机构及人员、按规定提取使用安全生产费用的情况进行重点检查;（三）依法对涉及安全生产的事项实施审查批准，对安全生产违法行为依法实施行政处罚、行政强制;（四）制定安全生产年度监督检查计划，并按照年度监督检查计划进行督查、检查，共同建立安全生产联合执法工作机制，按照各自职责和监督检查计划开展联合检查和专项督查；（五）依法查处本行业、本领域的安全生产违法行为，对监督检查中发现的事故隐患，应当责令及时排除;（六）法律、法规和本级人民政府规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_df78ac8642fc_50 : Rule :=
  ⟨"对有关行业、领域的安全生产工作实施监督管理的部门依法对本行业、本领域生产经营单位执行有关安全生产法律、法规和国家标准、行业标准、地方标准的情况进行监督管理，并履行下列职责：", .role, ["建立安全生产监督管理和行政执法责任制，并指导、监督、检查生产经营单位建立健全和落实安全生产管理制度", "对生产经营单位执行国家标准、行业标准、地方标准的情况和落实安全生产管理机构及人员、按规定提取使用安全生产费用的情况进行重点检查", "依法对涉及安全生产的事项实施审查批准，对安全生产违法行为依法实施行政处罚、行政强制", "制定安全生产年度监督检查计划，并按照年度监督检查计划进行督查、检查，共同建立安全生产联合执法工作机制，按照各自职责和监督检查计划开展联合检查和专项督查", "依法查处本行业、本领域的安全生产违法行为，对监督检查中发现的事故隐患，应当责令及时排除", "法律、法规和本级人民政府规定的其他职责"]⟩
theorem rule_df78ac8642fc_50 (e : Evidence) :
    confirmed check_df78ac8642fc_50 e = true ↔ e.sameCase = true ∧ e.common check_df78ac8642fc_50.head = .yes ∧
      (∃ s ∈ check_df78ac8642fc_50.items, matched check_df78ac8642fc_50 e s = true) ∧
      (requiresAll check_df78ac8642fc_50.mode = true → ∀ s ∈ check_df78ac8642fc_50.items, accounted check_df78ac8642fc_50 e s = true) :=
  confirmed_iff check_df78ac8642fc_50 e
set_option maxRecDepth 4096 in
example : tests check_df78ac8642fc_50 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第三十二条（节选）　申请房屋所有权变更登记，除提交申请书、申请人身份证明、房屋所有权证书或者登记证明外，还应当按照下列规定提交证明发生变更事实的材料：（一）房屋面积、层数改变的，提交房屋测绘资料和有关部门出具的批准文件；（二）同一所有权人分割、合并房屋的，提交房屋测绘资料；（三）房屋用途改变的，提交有关部门出具的批准文件。
连续编号分项核对·列举事项的分项归属
-/
def check_d00e61dcbfa1_32 : Rule :=
  ⟨"申请房屋所有权变更登记，除提交申请书、申请人身份证明、房屋所有权证书或者登记证明外，还应当按照下列规定提交证明发生变更事实的材料：", .candidate, ["房屋面积、层数改变的，提交房屋测绘资料和有关部门出具的批准文件", "同一所有权人分割、合并房屋的，提交房屋测绘资料", "房屋用途改变的，提交有关部门出具的批准文件"]⟩
theorem rule_d00e61dcbfa1_32 (e : Evidence) :
    confirmed check_d00e61dcbfa1_32 e = true ↔ e.sameCase = true ∧ e.common check_d00e61dcbfa1_32.head = .yes ∧
      (∃ s ∈ check_d00e61dcbfa1_32.items, matched check_d00e61dcbfa1_32 e s = true) ∧
      (requiresAll check_d00e61dcbfa1_32.mode = true → ∀ s ∈ check_d00e61dcbfa1_32.items, accounted check_d00e61dcbfa1_32 e s = true) :=
  confirmed_iff check_d00e61dcbfa1_32 e
set_option maxRecDepth 4096 in
example : tests check_d00e61dcbfa1_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文节选
第三条（节选）　本市行政区域内的下列文物，依法受到保护：（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺、石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义、史料价值、警示性文化价值的近现代重要史迹、实物、代表性建筑；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等；（五）反映历史上各时代、各民族社会制度、社会生产、社会生活和体现工业历史文化内涵的代表性实物。
连续编号分项核对·列举事项的分项归属
-/
def check_5308d29a92f2_3 : Rule :=
  ⟨"本市行政区域内的下列文物，依法受到保护：", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺、石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义、史料价值、警示性文化价值的近现代重要史迹、实物、代表性建筑", "历史上各时代珍贵的艺术品、工艺美术品", "历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等", "反映历史上各时代、各民族社会制度、社会生产、社会生活和体现工业历史文化内涵的代表性实物"]⟩
theorem rule_5308d29a92f2_3 (e : Evidence) :
    confirmed check_5308d29a92f2_3 e = true ↔ e.sameCase = true ∧ e.common check_5308d29a92f2_3.head = .yes ∧
      (∃ s ∈ check_5308d29a92f2_3.items, matched check_5308d29a92f2_3 e s = true) ∧
      (requiresAll check_5308d29a92f2_3.mode = true → ∀ s ∈ check_5308d29a92f2_3.items, accounted check_5308d29a92f2_3 e s = true) :=
  confirmed_iff check_5308d29a92f2_3 e
set_option maxRecDepth 4096 in
example : tests check_5308d29a92f2_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第十条（节选）　下列林木只能进行抚育和更新性质的采伐：（一）水土保持林、农田防护林、防风固沙林和水源涵养林；（二）松花江、饮马河、拉林河、沐石河、伊通河、新凯河、雾开河、双阳河、卡岔河背水面堤脚以外十五米以内的林木。
连续编号分项核对·列举事项的分项归属
-/
def check_1bdda1a1df97_10 : Rule :=
  ⟨"下列林木只能进行抚育和更新性质的采伐：", .candidate, ["水土保持林、农田防护林、防风固沙林和水源涵养林", "松花江、饮马河、拉林河、沐石河、伊通河、新凯河、雾开河、双阳河、卡岔河背水面堤脚以外十五米以内的林木"]⟩
theorem rule_1bdda1a1df97_10 (e : Evidence) :
    confirmed check_1bdda1a1df97_10 e = true ↔ e.sameCase = true ∧ e.common check_1bdda1a1df97_10.head = .yes ∧
      (∃ s ∈ check_1bdda1a1df97_10.items, matched check_1bdda1a1df97_10 e s = true) ∧
      (requiresAll check_1bdda1a1df97_10.mode = true → ∀ s ∈ check_1bdda1a1df97_10.items, accounted check_1bdda1a1df97_10 e s = true) :=
  confirmed_iff check_1bdda1a1df97_10 e
set_option maxRecDepth 4096 in
example : tests check_1bdda1a1df97_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第四十条（节选）　水行政主管部门依法作出下列行政处罚决定之前，取水人可以依法申请听证：（一）吊销取水许可证；（二）对个人处以一千元以上罚款的；（三）对法人或者其他组织处以五千元以上罚款的。
连续编号分项核对·列举事项的分项归属
-/
def check_16ca5008cc00_40 : Rule :=
  ⟨"水行政主管部门依法作出下列行政处罚决定之前，取水人可以依法申请听证：", .candidate, ["吊销取水许可证", "对个人处以一千元以上罚款的", "对法人或者其他组织处以五千元以上罚款的"]⟩
theorem rule_16ca5008cc00_40 (e : Evidence) :
    confirmed check_16ca5008cc00_40 e = true ↔ e.sameCase = true ∧ e.common check_16ca5008cc00_40.head = .yes ∧
      (∃ s ∈ check_16ca5008cc00_40.items, matched check_16ca5008cc00_40 e s = true) ∧
      (requiresAll check_16ca5008cc00_40.mode = true → ∀ s ∈ check_16ca5008cc00_40.items, accounted check_16ca5008cc00_40 e s = true) :=
  confirmed_iff check_16ca5008cc00_40 e
set_option maxRecDepth 4096 in
example : tests check_16ca5008cc00_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十七条（节选）　乡（镇）人民政府、街道办事处可以招募督导员、志愿者或者委托社区、村民委员会工作者、物业服务人员承担下列职责:（一）生活垃圾分类入户宣传、指导；（二）对生活垃圾分类投放情况进行检查；（三）对违反分类管理规定投放和收集生活垃圾的行为进行劝阻；对不听劝阻的，报告所在地城市管理主管部门。
连续编号分项核对·列举事项的分项归属
-/
def check_37a5d2476fb6_47 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处可以招募督导员、志愿者或者委托社区、村民委员会工作者、物业服务人员承担下列职责:", .candidate, ["生活垃圾分类入户宣传、指导", "对生活垃圾分类投放情况进行检查", "对违反分类管理规定投放和收集生活垃圾的行为进行劝阻；对不听劝阻的，报告所在地城市管理主管部门"]⟩
theorem rule_37a5d2476fb6_47 (e : Evidence) :
    confirmed check_37a5d2476fb6_47 e = true ↔ e.sameCase = true ∧ e.common check_37a5d2476fb6_47.head = .yes ∧
      (∃ s ∈ check_37a5d2476fb6_47.items, matched check_37a5d2476fb6_47 e s = true) ∧
      (requiresAll check_37a5d2476fb6_47.mode = true → ∀ s ∈ check_37a5d2476fb6_47.items, accounted check_37a5d2476fb6_47 e s = true) :=
  confirmed_iff check_37a5d2476fb6_47 e
set_option maxRecDepth 4096 in
example : tests check_37a5d2476fb6_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第五十二条（节选）　本条例所称的“严重事故隐患”电梯，包括：（一）非法生产或者利用废旧零部件拼装的电梯；（二）主要部件、安全保护装置失效或者缺失的电梯；（三）发生事故后未经全面检查的电梯；（四）国家明令淘汰的电梯；（五）因电梯设备本体原因导致检验不合格的电梯。
连续编号分项核对·列举事项的分项归属
-/
def check_e17ad2032e30_52 : Rule :=
  ⟨"本条例所称的“严重事故隐患”电梯，包括：", .candidate, ["非法生产或者利用废旧零部件拼装的电梯", "主要部件、安全保护装置失效或者缺失的电梯", "发生事故后未经全面检查的电梯", "国家明令淘汰的电梯", "因电梯设备本体原因导致检验不合格的电梯"]⟩
theorem rule_e17ad2032e30_52 (e : Evidence) :
    confirmed check_e17ad2032e30_52 e = true ↔ e.sameCase = true ∧ e.common check_e17ad2032e30_52.head = .yes ∧
      (∃ s ∈ check_e17ad2032e30_52.items, matched check_e17ad2032e30_52 e s = true) ∧
      (requiresAll check_e17ad2032e30_52.mode = true → ∀ s ∈ check_e17ad2032e30_52.items, accounted check_e17ad2032e30_52 e s = true) :=
  confirmed_iff check_e17ad2032e30_52 e
set_option maxRecDepth 4096 in
example : tests check_e17ad2032e30_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第十二条（节选）　社会科学优秀成果奖分为下列四类：（一）著作类，包括专著、译著、编著、工具书、教材、古籍整理出版物、通俗读物、研究资料、地方志书；（二）论文类，包括论文、调查报告；（三）咨询成果类，包括论证报告、咨询报告、咨询方案；（四）社会科学方面的音像作品及电子出版物。
连续编号分项核对·列举事项的分项归属
-/
def check_bc76fff56a18_12 : Rule :=
  ⟨"社会科学优秀成果奖分为下列四类：", .candidate, ["著作类，包括专著、译著、编著、工具书、教材、古籍整理出版物、通俗读物、研究资料、地方志书", "论文类，包括论文、调查报告", "咨询成果类，包括论证报告、咨询报告、咨询方案", "社会科学方面的音像作品及电子出版物"]⟩
theorem rule_bc76fff56a18_12 (e : Evidence) :
    confirmed check_bc76fff56a18_12 e = true ↔ e.sameCase = true ∧ e.common check_bc76fff56a18_12.head = .yes ∧
      (∃ s ∈ check_bc76fff56a18_12.items, matched check_bc76fff56a18_12 e s = true) ∧
      (requiresAll check_bc76fff56a18_12.mode = true → ∀ s ∈ check_bc76fff56a18_12.items, accounted check_bc76fff56a18_12 e s = true) :=
  confirmed_iff check_bc76fff56a18_12 e
set_option maxRecDepth 4096 in
example : tests check_bc76fff56a18_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第三十九条（节选）　市、县（市）区人民政府统计机构和有关部门在组织实施统计调查中获得的下列资料，应当保密，不得对外提供、泄露，不得用于统计以外的目的：（一）涉及国家秘密的资料；（二）涉及商业秘密的资料；（三）涉及个人信息的资料；（四）能够识别或者推断单个统计调查对象身份的资料；（五）通过统计调查收集的有关统计调查表。
连续编号分项核对·列举事项的分项归属
-/
def check_b878de13e74a_39 : Rule :=
  ⟨"市、县（市）区人民政府统计机构和有关部门在组织实施统计调查中获得的下列资料，应当保密，不得对外提供、泄露，不得用于统计以外的目的：", .candidate, ["涉及国家秘密的资料", "涉及商业秘密的资料", "涉及个人信息的资料", "能够识别或者推断单个统计调查对象身份的资料", "通过统计调查收集的有关统计调查表"]⟩
theorem rule_b878de13e74a_39 (e : Evidence) :
    confirmed check_b878de13e74a_39 e = true ↔ e.sameCase = true ∧ e.common check_b878de13e74a_39.head = .yes ∧
      (∃ s ∈ check_b878de13e74a_39.items, matched check_b878de13e74a_39 e s = true) ∧
      (requiresAll check_b878de13e74a_39.mode = true → ∀ s ∈ check_b878de13e74a_39.items, accounted check_b878de13e74a_39 e s = true) :=
  confirmed_iff check_b878de13e74a_39 e
set_option maxRecDepth 4096 in
example : tests check_b878de13e74a_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文节选
第三十八条（节选）　老年人享受下列优惠待遇：（一）六十五周岁以上老年人免费乘坐城市公共汽（电）车、轻轨客车、地铁客车等公共交通工具；（二）博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆、影剧院、体育馆（场）、公园、旅游景点等场所，向老年人免费开放或者优惠开放；（三）优先购买车票、飞机票等；（四）优先办理商业、金融、供电、供水、供气、供热、电信、有线电视等业务；（五）在医疗机构优先就诊、化验、检查、交费、取药、住院；（六）农村老年人不承担兴办公益事业的筹劳义务。
连续编号分项核对·列举事项的分项归属
-/
def check_9463d9cc8fa7_38 : Rule :=
  ⟨"老年人享受下列优惠待遇：", .candidate, ["六十五周岁以上老年人免费乘坐城市公共汽（电）车、轻轨客车、地铁客车等公共交通工具", "博物馆、美术馆、科技馆、纪念馆、公共图书馆、文化馆、影剧院、体育馆（场）、公园、旅游景点等场所，向老年人免费开放或者优惠开放", "优先购买车票、飞机票等", "优先办理商业、金融、供电、供水、供气、供热、电信、有线电视等业务", "在医疗机构优先就诊、化验、检查、交费、取药、住院", "农村老年人不承担兴办公益事业的筹劳义务"]⟩
theorem rule_9463d9cc8fa7_38 (e : Evidence) :
    confirmed check_9463d9cc8fa7_38 e = true ↔ e.sameCase = true ∧ e.common check_9463d9cc8fa7_38.head = .yes ∧
      (∃ s ∈ check_9463d9cc8fa7_38.items, matched check_9463d9cc8fa7_38 e s = true) ∧
      (requiresAll check_9463d9cc8fa7_38.mode = true → ∀ s ∈ check_9463d9cc8fa7_38.items, accounted check_9463d9cc8fa7_38 e s = true) :=
  confirmed_iff check_9463d9cc8fa7_38 e
set_option maxRecDepth 4096 in
example : tests check_9463d9cc8fa7_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第二十一条（节选）　市、县（市）、区人民政府应当鼓励、支持下列节能措施：(一)实施工业生产中余热、余压回收利用；(二)改造低效锅炉（窑炉）；(三)发展和推广流化床燃烧、无烟燃烧和气化等洁净煤技术；(四)开发、生产和使用节能型建筑材料和器具，设计、建造节能型建筑；(五)开发利用生物质能源以及太阳能、地热等能源；(六)替代利用能源加工的新技术、新工艺和新产品；(七)采用用能设备经济运行方式；(八)采用高效节电绿色照明产品、照明系统和新型节电光源；(九)采用高效节能风机、电动机、变压器、泵类设备，大功率低频电源冶炼技术，交流电动机调速运行技术；(十)以其他方式开发、推广节能技术和利用可再生能源。
连续编号分项核对·列举事项的分项归属
-/
def check_a3affde58831_21 : Rule :=
  ⟨"市、县（市）、区人民政府应当鼓励、支持下列节能措施：", .candidate, ["实施工业生产中余热、余压回收利用", "改造低效锅炉（窑炉）", "发展和推广流化床燃烧、无烟燃烧和气化等洁净煤技术", "开发、生产和使用节能型建筑材料和器具，设计、建造节能型建筑", "开发利用生物质能源以及太阳能、地热等能源", "替代利用能源加工的新技术、新工艺和新产品", "采用用能设备经济运行方式", "采用高效节电绿色照明产品、照明系统和新型节电光源", "采用高效节能风机、电动机、变压器、泵类设备，大功率低频电源冶炼技术，交流电动机调速运行技术", "以其他方式开发、推广节能技术和利用可再生能源"]⟩
theorem rule_a3affde58831_21 (e : Evidence) :
    confirmed check_a3affde58831_21 e = true ↔ e.sameCase = true ∧ e.common check_a3affde58831_21.head = .yes ∧
      (∃ s ∈ check_a3affde58831_21.items, matched check_a3affde58831_21 e s = true) ∧
      (requiresAll check_a3affde58831_21.mode = true → ∀ s ∈ check_a3affde58831_21.items, accounted check_a3affde58831_21 e s = true) :=
  confirmed_iff check_a3affde58831_21 e
set_option maxRecDepth 4096 in
example : tests check_a3affde58831_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第八条（节选）　街道办事处应当履行下列职责：（一）落实卫生健康、医疗保障、文化教育、科学普及、体育事业、住房保障、社会救助、养老助残、就业创业、退役军人服务、国有企业退休人员社会化管理、民族宗教、公共法律服务等领域的法律、法规和国家政策，为居民提供优质高效的公共服务；（二）负责辖区公共管理，承担辖区内城镇管理、人口管理、社会管理等综合性工作，依法实施行政处罚，对上级职能部门派驻机构进行指挥调度和考核监督；（三）负责辖区平安建设、综合治理、应急管理、安全生产管理、防汛抗旱、森林消防、防减救灾等有关工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f05c7bb461dc_8 : Rule :=
  ⟨"街道办事处应当履行下列职责：", .role, ["落实卫生健康、医疗保障、文化教育、科学普及、体育事业、住房保障、社会救助、养老助残、就业创业、退役军人服务、国有企业退休人员社会化管理、民族宗教、公共法律服务等领域的法律、法规和国家政策，为居民提供优质高效的公共服务", "负责辖区公共管理，承担辖区内城镇管理、人口管理、社会管理等综合性工作，依法实施行政处罚，对上级职能部门派驻机构进行指挥调度和考核监督", "负责辖区平安建设、综合治理、应急管理、安全生产管理、防汛抗旱、森林消防、防减救灾等有关工作"]⟩
theorem rule_f05c7bb461dc_8 (e : Evidence) :
    confirmed check_f05c7bb461dc_8 e = true ↔ e.sameCase = true ∧ e.common check_f05c7bb461dc_8.head = .yes ∧
      (∃ s ∈ check_f05c7bb461dc_8.items, matched check_f05c7bb461dc_8 e s = true) ∧
      (requiresAll check_f05c7bb461dc_8.mode = true → ∀ s ∈ check_f05c7bb461dc_8.items, accounted check_f05c7bb461dc_8 e s = true) :=
  confirmed_iff check_f05c7bb461dc_8 e
set_option maxRecDepth 4096 in
example : tests check_f05c7bb461dc_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第九条（节选）　鼓励在度假区投资建设和经营下列项目：（一）冰雪、温泉、森林、民俗、民宿等旅游资源开发项目；（二）度假村、游乐园及餐饮、住宿、医疗、购物等旅游度假配套项目；（三）康体保健、运动休闲、养老服务等健康产业项目及配套产品项目；（四）影视、动漫、艺术、设计、创意等文化产业项目；（五）信息技术、人工智能、新材料研发等高新科技项目；（六）金融、商贸、物流、会展、教育培训、商务办公等现代服务业项目；（七）休闲农业、田园综合体、园艺花卉、特色农产品等现代农业项目；（八）公共基础设施、旧镇（村）改造、特色小镇等城乡一体化建设项目；（九）符合度假区发展建设规划的其他项目及相关配套项目。
连续编号分项核对·列举事项的分项归属
-/
def check_1be11c7ab170_9 : Rule :=
  ⟨"鼓励在度假区投资建设和经营下列项目：", .candidate, ["冰雪、温泉、森林、民俗、民宿等旅游资源开发项目", "度假村、游乐园及餐饮、住宿、医疗、购物等旅游度假配套项目", "康体保健、运动休闲、养老服务等健康产业项目及配套产品项目", "影视、动漫、艺术、设计、创意等文化产业项目", "信息技术、人工智能、新材料研发等高新科技项目", "金融、商贸、物流、会展、教育培训、商务办公等现代服务业项目", "休闲农业、田园综合体、园艺花卉、特色农产品等现代农业项目", "公共基础设施、旧镇（村）改造、特色小镇等城乡一体化建设项目", "符合度假区发展建设规划的其他项目及相关配套项目"]⟩
theorem rule_1be11c7ab170_9 (e : Evidence) :
    confirmed check_1be11c7ab170_9 e = true ↔ e.sameCase = true ∧ e.common check_1be11c7ab170_9.head = .yes ∧
      (∃ s ∈ check_1be11c7ab170_9.items, matched check_1be11c7ab170_9 e s = true) ∧
      (requiresAll check_1be11c7ab170_9.mode = true → ∀ s ∈ check_1be11c7ab170_9.items, accounted check_1be11c7ab170_9 e s = true) :=
  confirmed_iff check_1be11c7ab170_9 e
set_option maxRecDepth 4096 in
example : tests check_1be11c7ab170_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
