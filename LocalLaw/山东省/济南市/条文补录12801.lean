import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第十八条（节选）　历史文化名城保护规划的重点保护内容是：（一）济南历史文化名城一核、五廊、十片的总体格局和山、泉、湖、河、城一体的整体风貌。（二）历史城区内古城及商埠区东西并置，并通过经二路、经四路、普利街、共青团路、泉城路、解放路东西轴线连接的历史格局及轴线两侧相关区域内的街巷、道路、建筑物、构筑物的传统风貌特色。（三）古城护城河环绕、四门不对的城垣形制，古城内传统街巷南北向贯通、东西向联系的格局、名称、走向和尺度，历下亭至清山东巡抚大院旧址的古城南北中轴线及府学文庙、龙神庙、原山东布政使司旧址（包括原贡院）、督城隍庙等重要建筑，以及大明湖的自然和人文景观。（四）商埠区以东西为经、南北为纬的网格状街巷肌理和中山公园居中的整体格局，一园十二坊传统风貌，传统街巷名称、走向、尺度和街巷两侧近现代中外建筑为主的独特商埠风貌。（五）圩子壕保护区拱卫古城的外城城垣格局，适宜于南高北低地势、便于城区分流行洪的南北贯通道路和纵横相连的历史街巷肌理，以传统风貌为主的建筑风格，古城内珍珠泉与古城外趵突泉、黑虎泉、五龙潭四大泉群逾百座古名泉泉池及泉渠组成的密集泉水出露区和庞大泉水水系网络，以及丰富的城市园林人文景观与家家泉水、户户垂杨的泉城特色。（六）历史文化街区的历史风貌和空间格局，以及街巷、院落、建筑物、构筑物、名泉泉池和泉渠水体的外观特征和环境景观。（七）千佛山与古城的互看视廊，大明湖四向视廊，趵突泉和五龙潭公园等重要景观区域视廊，华山、鹊山等观山视廊。（八）法律、法规、规章和市人民政府确定的重点保护内容。
列举事项的分项归属
-/
def check_bf198918c95b_18 : Rule :=
  ⟨"历史文化名城保护规划的重点保护内容是：", .candidate, ["济南历史文化名城一核、五廊、十片的总体格局和山、泉、湖、河、城一体的整体风貌", "历史城区内古城及商埠区东西并置，并通过经二路、经四路、普利街、共青团路、泉城路、解放路东西轴线连接的历史格局及轴线两侧相关区域内的街巷、道路、建筑物、构筑物的传统风貌特色", "古城护城河环绕、四门不对的城垣形制，古城内传统街巷南北向贯通、东西向联系的格局、名称、走向和尺度，历下亭至清山东巡抚大院旧址的古城南北中轴线及府学文庙、龙神庙、原山东布政使司旧址（包括原贡院）、督城隍庙等重要建筑，以及大明湖的自然和人文景观", "商埠区以东西为经、南北为纬的网格状街巷肌理和中山公园居中的整体格局，一园十二坊传统风貌，传统街巷名称、走向、尺度和街巷两侧近现代中外建筑为主的独特商埠风貌", "圩子壕保护区拱卫古城的外城城垣格局，适宜于南高北低地势、便于城区分流行洪的南北贯通道路和纵横相连的历史街巷肌理，以传统风貌为主的建筑风格，古城内珍珠泉与古城外趵突泉、黑虎泉、五龙潭四大泉群逾百座古名泉泉池及泉渠组成的密集泉水出露区和庞大泉水水系网络，以及丰富的城市园林人文景观与家家泉水、户户垂杨的泉城特色", "历史文化街区的历史风貌和空间格局，以及街巷、院落、建筑物、构筑物、名泉泉池和泉渠水体的外观特征和环境景观", "千佛山与古城的互看视廊，大明湖四向视廊，趵突泉和五龙潭公园等重要景观区域视廊，华山、鹊山等观山视廊", "法律、法规、规章和市人民政府确定的重点保护内容"]⟩
theorem rule_bf198918c95b_18 (e : Evidence) :
    confirmed check_bf198918c95b_18 e = true ↔ e.sameCase = true ∧ e.common check_bf198918c95b_18.head = .yes ∧
      (∃ s ∈ check_bf198918c95b_18.items, matched check_bf198918c95b_18 e s = true) ∧
      (requiresAll check_bf198918c95b_18.mode = true → ∀ s ∈ check_bf198918c95b_18.items, accounted check_bf198918c95b_18 e s = true) :=
  confirmed_iff check_bf198918c95b_18 e
set_option maxRecDepth 4096 in
example : tests check_bf198918c95b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十条（节选）　下列范围内的地名不得重名、同音：（一）本市行政区域内的乡（镇）、街道办事处的名称；（二）市区内道路、居民区的名称；（三）同一县（市）内道路、居民区的名称；（四）同一乡（镇）内行政村、自然村的名称；（五）本市行政区域内的自然地理实体的名称。
列举禁令的行为命中
-/
def check_d29f06259dff_10 : Rule :=
  ⟨"下列范围内的地名不得重名、同音：", .prohibited, ["本市行政区域内的乡（镇）、街道办事处的名称", "市区内道路、居民区的名称", "同一县（市）内道路、居民区的名称", "同一乡（镇）内行政村、自然村的名称", "本市行政区域内的自然地理实体的名称"]⟩
theorem rule_d29f06259dff_10 (e : Evidence) :
    confirmed check_d29f06259dff_10 e = true ↔ e.sameCase = true ∧ e.common check_d29f06259dff_10.head = .yes ∧
      (∃ s ∈ check_d29f06259dff_10.items, matched check_d29f06259dff_10 e s = true) ∧
      (requiresAll check_d29f06259dff_10.mode = true → ∀ s ∈ check_d29f06259dff_10.items, accounted check_d29f06259dff_10 e s = true) :=
  confirmed_iff check_d29f06259dff_10 e
set_option maxRecDepth 4096 in
example : tests check_d29f06259dff_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十条（节选）　编制建设工程档案还应当遵守下列规定:（一）在施工过程中按照工程进度同步收集、编制；（二）隐蔽工程档案应当附有重要部位状况的图片或者录像；地下管线工程覆土前，还应当由具有测绘资质的单位进行竣工测量；（三）工程竣工图应当与工程实体相符，并加盖竣工图章；（四）应当完整、准确、系统，并有编制单位技术负责人签章。
逐项要求的履行记录
-/
def check_5c7b1c73ca37_10 : Rule :=
  ⟨"编制建设工程档案还应当遵守下列规定:", .duty, ["在施工过程中按照工程进度同步收集、编制", "隐蔽工程档案应当附有重要部位状况的图片或者录像；地下管线工程覆土前，还应当由具有测绘资质的单位进行竣工测量", "工程竣工图应当与工程实体相符，并加盖竣工图章", "应当完整、准确、系统，并有编制单位技术负责人签章"]⟩
theorem rule_5c7b1c73ca37_10 (e : Evidence) :
    confirmed check_5c7b1c73ca37_10 e = true ↔ e.sameCase = true ∧ e.common check_5c7b1c73ca37_10.head = .yes ∧
      (∃ s ∈ check_5c7b1c73ca37_10.items, matched check_5c7b1c73ca37_10 e s = true) ∧
      (requiresAll check_5c7b1c73ca37_10.mode = true → ∀ s ∈ check_5c7b1c73ca37_10.items, accounted check_5c7b1c73ca37_10 e s = true) :=
  confirmed_iff check_5c7b1c73ca37_10 e
set_option maxRecDepth 4096 in
example : tests check_5c7b1c73ca37_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第十四条（节选）　志愿服务组织的职责：（一）建立健全开展志愿服务活动的各项措施和制度；（二）负责志愿者的招募、培训、指导、管理、监督和表彰；（三）制定志愿服务计划，组织、协调志愿服务活动；（四）接受、使用和管理志愿服务的资金、物资；（五）为志愿者提供必要的帮助，维护志愿者的合法权益；（六）开展志愿服务活动的宣传、合作与交流。
职责清单中适用项目的记录
-/
def check_11dc18d790f9_14 : Rule :=
  ⟨"志愿服务组织的职责：", .role, ["建立健全开展志愿服务活动的各项措施和制度", "负责志愿者的招募、培训、指导、管理、监督和表彰", "制定志愿服务计划，组织、协调志愿服务活动", "接受、使用和管理志愿服务的资金、物资", "为志愿者提供必要的帮助，维护志愿者的合法权益", "开展志愿服务活动的宣传、合作与交流"]⟩
theorem rule_11dc18d790f9_14 (e : Evidence) :
    confirmed check_11dc18d790f9_14 e = true ↔ e.sameCase = true ∧ e.common check_11dc18d790f9_14.head = .yes ∧
      (∃ s ∈ check_11dc18d790f9_14.items, matched check_11dc18d790f9_14 e s = true) ∧
      (requiresAll check_11dc18d790f9_14.mode = true → ∀ s ∈ check_11dc18d790f9_14.items, accounted check_11dc18d790f9_14 e s = true) :=
  confirmed_iff check_11dc18d790f9_14 e
set_option maxRecDepth 4096 in
example : tests check_11dc18d790f9_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f042173005
原文节选
第六条（节选）　市、县（市、区）人民政府教育督导机构的职责：（一）统筹安排、组织实施本辖区的教育督导工作，建立和完善教育督导工作制度；（二）对本级人民政府有关部门、下级人民政府及其有关部门履行教育职责的情况进行指导、监督；（三）对学校和其他教育机构贯彻法律、法规及办学方向、办学水平、办学质量、办学效益等情况进行督导；（四）对教育工作中的重大问题和热点、难点问题进行调查研究，向本级人民政府报告，提出意见和建议；（五）向有关部门反映被督导对象及其主要负责人履行教育工作职责的情况，并可以提出奖惩建议；（六）参与审定教育工作先进集体和先进个人；（七）开展教育督导工作研究，总结推广教育督导工作经验，组织教育督导人员业务培训；（八）受理对教育工作的举报、投诉；（九）承办本级人民政府和上级教育督导机构交办的其他事项。
职责清单中适用项目的记录
-/
def check_193bb6ef1ee3_6 : Rule :=
  ⟨"市、县（市、区）人民政府教育督导机构的职责：", .role, ["统筹安排、组织实施本辖区的教育督导工作，建立和完善教育督导工作制度", "对本级人民政府有关部门、下级人民政府及其有关部门履行教育职责的情况进行指导、监督", "对学校和其他教育机构贯彻法律、法规及办学方向、办学水平、办学质量、办学效益等情况进行督导", "对教育工作中的重大问题和热点、难点问题进行调查研究，向本级人民政府报告，提出意见和建议", "向有关部门反映被督导对象及其主要负责人履行教育工作职责的情况，并可以提出奖惩建议", "参与审定教育工作先进集体和先进个人", "开展教育督导工作研究，总结推广教育督导工作经验，组织教育督导人员业务培训", "受理对教育工作的举报、投诉", "承办本级人民政府和上级教育督导机构交办的其他事项"]⟩
theorem rule_193bb6ef1ee3_6 (e : Evidence) :
    confirmed check_193bb6ef1ee3_6 e = true ↔ e.sameCase = true ∧ e.common check_193bb6ef1ee3_6.head = .yes ∧
      (∃ s ∈ check_193bb6ef1ee3_6.items, matched check_193bb6ef1ee3_6 e s = true) ∧
      (requiresAll check_193bb6ef1ee3_6.mode = true → ∀ s ∈ check_193bb6ef1ee3_6.items, accounted check_193bb6ef1ee3_6 e s = true) :=
  confirmed_iff check_193bb6ef1ee3_6 e
set_option maxRecDepth 4096 in
example : tests check_193bb6ef1ee3_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十六条（节选）　业主在物业管理活动中，享有下列知情权、参与权、表达权、监督权等权利：（一）提议召开业主大会会议；（二）参加业主大会会议，行使投票权；（三）就制定或者修改管理规约、业主大会议事规则，选聘、解聘物业服务人以及其他物业管理事项提出意见和建议；（四）选举业主委员会成员、候补成员，享有被选举权；（五）监督业主委员会的工作；（六）按照物业服务合同的约定，接受物业服务人提供的服务，监督物业服务人履行物业服务合同；（七）知悉选举、表决、公共收入等事项；（八）监督共有部分的管理、使用；（九）监督住宅专项维修资金、业主公共收入的管理、使用；（十）法律、法规规定的其他权利。
列举事项的分项归属
-/
def check_6a0924ef5b6d_16 : Rule :=
  ⟨"业主在物业管理活动中，享有下列知情权、参与权、表达权、监督权等权利：", .candidate, ["提议召开业主大会会议", "参加业主大会会议，行使投票权", "就制定或者修改管理规约、业主大会议事规则，选聘、解聘物业服务人以及其他物业管理事项提出意见和建议", "选举业主委员会成员、候补成员，享有被选举权", "监督业主委员会的工作", "按照物业服务合同的约定，接受物业服务人提供的服务，监督物业服务人履行物业服务合同", "知悉选举、表决、公共收入等事项", "监督共有部分的管理、使用", "监督住宅专项维修资金、业主公共收入的管理、使用", "法律、法规规定的其他权利"]⟩
theorem rule_6a0924ef5b6d_16 (e : Evidence) :
    confirmed check_6a0924ef5b6d_16 e = true ↔ e.sameCase = true ∧ e.common check_6a0924ef5b6d_16.head = .yes ∧
      (∃ s ∈ check_6a0924ef5b6d_16.items, matched check_6a0924ef5b6d_16 e s = true) ∧
      (requiresAll check_6a0924ef5b6d_16.mode = true → ∀ s ∈ check_6a0924ef5b6d_16.items, accounted check_6a0924ef5b6d_16 e s = true) :=
  confirmed_iff check_6a0924ef5b6d_16 e
set_option maxRecDepth 4096 in
example : tests check_6a0924ef5b6d_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第三十二条（节选）　任何单位和个人不得以非法占有电能为目的，实施下列窃电行为：（一）在电力供应企业的供电设施或者他人的电力设施上擅自接线用电;（二）绕越法定的用电计量装置用电；（三）伪造或者开启计量检定机构加封的用电计量装置封印用电;（四）以改变接线等方式故意使用电计量装置计量不准或者失效用电;（五）擅自变更计量用电压互感器和电流互感器变比等计量设备参数，造成电费损失；（六）擅自改变用电类别用电；（七）使用电费卡非法充值后用电;（八）其他窃电行为。
列举禁令的行为命中
-/
def check_65a54c721f6f_32 : Rule :=
  ⟨"任何单位和个人不得以非法占有电能为目的，实施下列窃电行为：", .prohibited, ["在电力供应企业的供电设施或者他人的电力设施上擅自接线用电", "绕越法定的用电计量装置用电", "伪造或者开启计量检定机构加封的用电计量装置封印用电", "以改变接线等方式故意使用电计量装置计量不准或者失效用电", "擅自变更计量用电压互感器和电流互感器变比等计量设备参数，造成电费损失", "擅自改变用电类别用电", "使用电费卡非法充值后用电", "其他窃电行为"]⟩
theorem rule_65a54c721f6f_32 (e : Evidence) :
    confirmed check_65a54c721f6f_32 e = true ↔ e.sameCase = true ∧ e.common check_65a54c721f6f_32.head = .yes ∧
      (∃ s ∈ check_65a54c721f6f_32.items, matched check_65a54c721f6f_32 e s = true) ∧
      (requiresAll check_65a54c721f6f_32.mode = true → ∀ s ∈ check_65a54c721f6f_32.items, accounted check_65a54c721f6f_32 e s = true) :=
  confirmed_iff check_65a54c721f6f_32 e
set_option maxRecDepth 4096 in
example : tests check_65a54c721f6f_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第十二条（节选）　城市建成区内下列区域城市绿线的调整，不得减少城市绿线范围内的绿地面积：（一）综合公园、专类公园等公园绿地；（二）列入重点保护名录的山体；（三）泉水补给区、汇集出露区以及其他对泉水涵养具有重要作用的绿地；（四）饮用水源保护区、湿地以及其他对本市生态环境保护有重要影响的绿地。
列举禁令的行为命中
-/
def check_d875caf8823f_12 : Rule :=
  ⟨"城市建成区内下列区域城市绿线的调整，不得减少城市绿线范围内的绿地面积：", .prohibited, ["综合公园、专类公园等公园绿地", "列入重点保护名录的山体", "泉水补给区、汇集出露区以及其他对泉水涵养具有重要作用的绿地", "饮用水源保护区、湿地以及其他对本市生态环境保护有重要影响的绿地"]⟩
theorem rule_d875caf8823f_12 (e : Evidence) :
    confirmed check_d875caf8823f_12 e = true ↔ e.sameCase = true ∧ e.common check_d875caf8823f_12.head = .yes ∧
      (∃ s ∈ check_d875caf8823f_12.items, matched check_d875caf8823f_12 e s = true) ∧
      (requiresAll check_d875caf8823f_12.mode = true → ∀ s ∈ check_d875caf8823f_12.items, accounted check_d875caf8823f_12 e s = true) :=
  confirmed_iff check_d875caf8823f_12 e
set_option maxRecDepth 4096 in
example : tests check_d875caf8823f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
