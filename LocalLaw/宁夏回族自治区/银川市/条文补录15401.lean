import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第五十一条（节选）　本条例下列用语的含义是：（一）停车场，是指供机动车停放的各种室内或者室外场所、设施，包括公共停车场、专用停车场、道路临时停车泊位；（二）公共停车场，是指向社会开放，为社会公众提供机动车停放服务的场所、设施，根据是否提供有偿停放服务，分为经营性停车场和非经营性停车场；（三）专用停车场，是指为特定对象提供机动车停放服务的场所、设施，包括住宅区、机关、企业和事业单位停车场等；（四）道路临时停车泊位，是指在城市道路上依法设置，供社会公众机动车临时停放的场所；（五）非机动车停放区（点），是指在公共场所依法设置，供社会公众非机动车停放的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_ed070bb04c60_51 : Rule :=
  ⟨"本条例下列用语的含义是：", .candidate, ["停车场，是指供机动车停放的各种室内或者室外场所、设施，包括公共停车场、专用停车场、道路临时停车泊位", "公共停车场，是指向社会开放，为社会公众提供机动车停放服务的场所、设施，根据是否提供有偿停放服务，分为经营性停车场和非经营性停车场", "专用停车场，是指为特定对象提供机动车停放服务的场所、设施，包括住宅区、机关、企业和事业单位停车场等", "道路临时停车泊位，是指在城市道路上依法设置，供社会公众机动车临时停放的场所", "非机动车停放区（点），是指在公共场所依法设置，供社会公众非机动车停放的场所"]⟩
theorem rule_ed070bb04c60_51 (e : Evidence) :
    confirmed check_ed070bb04c60_51 e = true ↔ e.sameCase = true ∧ e.common check_ed070bb04c60_51.head = .yes ∧
      (∃ s ∈ check_ed070bb04c60_51.items, matched check_ed070bb04c60_51 e s = true) ∧
      (requiresAll check_ed070bb04c60_51.mode = true → ∀ s ∈ check_ed070bb04c60_51.items, accounted check_ed070bb04c60_51 e s = true) :=
  confirmed_iff check_ed070bb04c60_51 e
set_option maxRecDepth 4096 in
example : tests check_ed070bb04c60_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十九条（节选）　在下列噪声敏感建筑物集中区域内，禁止新建排放噪声的工业企业：（一）住宅区和其他人口密集区；（二）医院、学校、图书馆、机关、疗养院、幼儿园、老年公寓、科研单位所在的区域；（三）风景名胜区、自然保护区；（四）市、县（市）人民政府确定的其他重点保护区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_7ce56fcc2d7c_19 : Rule :=
  ⟨"在下列噪声敏感建筑物集中区域内，禁止新建排放噪声的工业企业：", .prohibited, ["住宅区和其他人口密集区", "医院、学校、图书馆、机关、疗养院、幼儿园、老年公寓、科研单位所在的区域", "风景名胜区、自然保护区", "市、县（市）人民政府确定的其他重点保护区域"]⟩
theorem rule_7ce56fcc2d7c_19 (e : Evidence) :
    confirmed check_7ce56fcc2d7c_19 e = true ↔ e.sameCase = true ∧ e.common check_7ce56fcc2d7c_19.head = .yes ∧
      (∃ s ∈ check_7ce56fcc2d7c_19.items, matched check_7ce56fcc2d7c_19 e s = true) ∧
      (requiresAll check_7ce56fcc2d7c_19.mode = true → ∀ s ∈ check_7ce56fcc2d7c_19.items, accounted check_7ce56fcc2d7c_19 e s = true) :=
  confirmed_iff check_7ce56fcc2d7c_19 e
set_option maxRecDepth 4096 in
example : tests check_7ce56fcc2d7c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第五十四条（节选）　本条例下列用语的含义：（一）噪声，是指在工业生产、建筑施工、交通运输和社会生活中产生的干扰周围生活环境的声音；（二）噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象；（三）物业服务人，是指民法典规定的物业服务企业或者其他管理人；（四）商业经营活动和营业性文化娱乐活动，是指商事主体以营利为目的开展的经营活动和文化娱乐活动；（五）噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物；（六）噪声敏感建筑物集中区域，是指居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域，由市、县（市）人民政府根据生态环境部相关要求划定。
连续编号分项核对·列举事项的分项归属
-/
def check_7ce56fcc2d7c_54 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["噪声，是指在工业生产、建筑施工、交通运输和社会生活中产生的干扰周围生活环境的声音", "噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象", "物业服务人，是指民法典规定的物业服务企业或者其他管理人", "商业经营活动和营业性文化娱乐活动，是指商事主体以营利为目的开展的经营活动和文化娱乐活动", "噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物", "噪声敏感建筑物集中区域，是指居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域，由市、县（市）人民政府根据生态环境部相关要求划定"]⟩
theorem rule_7ce56fcc2d7c_54 (e : Evidence) :
    confirmed check_7ce56fcc2d7c_54 e = true ↔ e.sameCase = true ∧ e.common check_7ce56fcc2d7c_54.head = .yes ∧
      (∃ s ∈ check_7ce56fcc2d7c_54.items, matched check_7ce56fcc2d7c_54 e s = true) ∧
      (requiresAll check_7ce56fcc2d7c_54.mode = true → ∀ s ∈ check_7ce56fcc2d7c_54.items, accounted check_7ce56fcc2d7c_54 e s = true) :=
  confirmed_iff check_7ce56fcc2d7c_54 e
set_option maxRecDepth 4096 in
example : tests check_7ce56fcc2d7c_54 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文节选
第九条（节选）　城市绿化管理工作实行行业管理、部门管理与单位、群众管理相结合的原则，并按照下列规定负责管理：（一）城市的公共绿地、生产绿地、防护绿地、风景林地、行道树及干道绿化带的绿化，由城市绿化行政主管部门管理；（二）各单位附属绿地和生活区的绿化以及单位自建的公园、苗圃等由本单位管理；（三）住宅区内依法属于业主共同所有的绿化由业主共同管理，实行物业管理的，可以依法委托物业服务人管理；住宅区专有部分内的绿化，由该专有部分的业主管理；（四）公路、铁路、河道、沟渠两侧的绿化，分别由其主管部门管理。
连续编号分项核对·列举事项的分项归属
-/
def check_9a474c6cf8a8_9 : Rule :=
  ⟨"城市绿化管理工作实行行业管理、部门管理与单位、群众管理相结合的原则，并按照下列规定负责管理：", .candidate, ["城市的公共绿地、生产绿地、防护绿地、风景林地、行道树及干道绿化带的绿化，由城市绿化行政主管部门管理", "各单位附属绿地和生活区的绿化以及单位自建的公园、苗圃等由本单位管理", "住宅区内依法属于业主共同所有的绿化由业主共同管理，实行物业管理的，可以依法委托物业服务人管理；住宅区专有部分内的绿化，由该专有部分的业主管理", "公路、铁路、河道、沟渠两侧的绿化，分别由其主管部门管理"]⟩
theorem rule_9a474c6cf8a8_9 (e : Evidence) :
    confirmed check_9a474c6cf8a8_9 e = true ↔ e.sameCase = true ∧ e.common check_9a474c6cf8a8_9.head = .yes ∧
      (∃ s ∈ check_9a474c6cf8a8_9.items, matched check_9a474c6cf8a8_9 e s = true) ∧
      (requiresAll check_9a474c6cf8a8_9.mode = true → ∀ s ∈ check_9a474c6cf8a8_9.items, accounted check_9a474c6cf8a8_9 e s = true) :=
  confirmed_iff check_9a474c6cf8a8_9 e
set_option maxRecDepth 4096 in
example : tests check_9a474c6cf8a8_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第三十一条（节选）　本条例所称海绵城市设施，包括渗透、转输、调蓄、集蓄利用、截污净化等下列设施：（一）透水铺装、下凹式绿地、生物滞留设施、渗透塘、渗井等渗透设施；（二）植草沟、渗管、渗渠、道路径流行泄通道等转输设施；（三）调节塘、调蓄池、雨水罐等调蓄设施；（四）湿塘、雨水湿地、蓄水池等集蓄利用设施；（五）初期雨水弃流设施、植被缓冲带、人工土壤渗滤等截污净化设施；（六）土工布（膜）、排水盲管、溢流井、检查口、监测井、导流设施、屋面雨水断接、植物等附属设施；（七）其他对于雨水具有“渗、滞、蓄、净、用、排”等一项或者多项的类似于海绵效应的工程建设设施。
连续编号分项核对·列举事项的分项归属
-/
def check_3d73bede9706_31 : Rule :=
  ⟨"本条例所称海绵城市设施，包括渗透、转输、调蓄、集蓄利用、截污净化等下列设施：", .candidate, ["透水铺装、下凹式绿地、生物滞留设施、渗透塘、渗井等渗透设施", "植草沟、渗管、渗渠、道路径流行泄通道等转输设施", "调节塘、调蓄池、雨水罐等调蓄设施", "湿塘、雨水湿地、蓄水池等集蓄利用设施", "初期雨水弃流设施、植被缓冲带、人工土壤渗滤等截污净化设施", "土工布（膜）、排水盲管、溢流井、检查口、监测井、导流设施、屋面雨水断接、植物等附属设施", "其他对于雨水具有“渗、滞、蓄、净、用、排”等一项或者多项的类似于海绵效应的工程建设设施"]⟩
theorem rule_3d73bede9706_31 (e : Evidence) :
    confirmed check_3d73bede9706_31 e = true ↔ e.sameCase = true ∧ e.common check_3d73bede9706_31.head = .yes ∧
      (∃ s ∈ check_3d73bede9706_31.items, matched check_3d73bede9706_31 e s = true) ∧
      (requiresAll check_3d73bede9706_31.mode = true → ∀ s ∈ check_3d73bede9706_31.items, accounted check_3d73bede9706_31 e s = true) :=
  confirmed_iff check_3d73bede9706_31 e
set_option maxRecDepth 4096 in
example : tests check_3d73bede9706_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第九条（节选）　电梯使用单位依据以下原则确定：（一）新安装未移交业主的电梯，项目建设单位是使用单位；（二）委托物业服务单位管理的电梯，物业服务单位是使用单位；（三）产权单位自行管理的电梯，产权单位是使用单位；（四）电梯属于共有产权，且未委托他人管理的，共有人应当书面约定使用单位。
连续编号分项核对·列举事项的分项归属
-/
def check_5d1210f9f77a_9 : Rule :=
  ⟨"电梯使用单位依据以下原则确定：", .candidate, ["新安装未移交业主的电梯，项目建设单位是使用单位", "委托物业服务单位管理的电梯，物业服务单位是使用单位", "产权单位自行管理的电梯，产权单位是使用单位", "电梯属于共有产权，且未委托他人管理的，共有人应当书面约定使用单位"]⟩
theorem rule_5d1210f9f77a_9 (e : Evidence) :
    confirmed check_5d1210f9f77a_9 e = true ↔ e.sameCase = true ∧ e.common check_5d1210f9f77a_9.head = .yes ∧
      (∃ s ∈ check_5d1210f9f77a_9.items, matched check_5d1210f9f77a_9 e s = true) ∧
      (requiresAll check_5d1210f9f77a_9.mode = true → ∀ s ∈ check_5d1210f9f77a_9.items, accounted check_5d1210f9f77a_9 e s = true) :=
  confirmed_iff check_5d1210f9f77a_9 e
set_option maxRecDepth 4096 in
example : tests check_5d1210f9f77a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第十八条（节选）　青年志愿者组织和青年志愿者可以在下列范围内开展志愿服务活动：(一)扶贫济困；(二)助老扶残；(三)环境保护；(四)社区服务；(五)社会公益活动；(六)国际组织资助的工作项目；(七)教育科技、医疗卫生、法律援助、文化、体育、经贸活动；(八)其他需要志愿服务的社会生产、生活领域。
连续编号分项核对·列举事项的分项归属
-/
def check_c05034812ede_18 : Rule :=
  ⟨"青年志愿者组织和青年志愿者可以在下列范围内开展志愿服务活动：", .candidate, ["扶贫济困", "助老扶残", "环境保护", "社区服务", "社会公益活动", "国际组织资助的工作项目", "教育科技、医疗卫生、法律援助、文化、体育、经贸活动", "其他需要志愿服务的社会生产、生活领域"]⟩
theorem rule_c05034812ede_18 (e : Evidence) :
    confirmed check_c05034812ede_18 e = true ↔ e.sameCase = true ∧ e.common check_c05034812ede_18.head = .yes ∧
      (∃ s ∈ check_c05034812ede_18.items, matched check_c05034812ede_18 e s = true) ∧
      (requiresAll check_c05034812ede_18.mode = true → ∀ s ∈ check_c05034812ede_18.items, accounted check_c05034812ede_18 e s = true) :=
  confirmed_iff check_c05034812ede_18 e
set_option maxRecDepth 4096 in
example : tests check_c05034812ede_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
