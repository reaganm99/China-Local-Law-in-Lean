import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十五条（节选）　风景区内禁止下列行为:（一）在文物、景物上涂写、刻划、张贴；（二）擅自摆摊设点和兜售物品；（三）攀折、刻划林木、采摘花卉和挖掘草药；（四）倾倒垃圾、排放污水；（五）捕猎野生动物；（六）毁林开垦、建坟立碑、砍柴、放牧；（七）动用明火以及燃烧树叶、荒草、垃圾；（八）在禁火区内吸烟；（九）损毁景物、林木植被和公用设施；（十）有关法律、法规禁止的其他行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_df2e58e35d50_15 : Rule :=
  ⟨"风景区内禁止下列行为:", .prohibited, ["在文物、景物上涂写、刻划、张贴", "擅自摆摊设点和兜售物品", "攀折、刻划林木、采摘花卉和挖掘草药", "倾倒垃圾、排放污水", "捕猎野生动物", "毁林开垦、建坟立碑、砍柴、放牧", "动用明火以及燃烧树叶、荒草、垃圾", "在禁火区内吸烟", "损毁景物、林木植被和公用设施", "有关法律、法规禁止的其他行为"]⟩
theorem rule_df2e58e35d50_15 (e : Evidence) :
    confirmed check_df2e58e35d50_15 e = true ↔ e.sameCase = true ∧ e.common check_df2e58e35d50_15.head = .yes ∧
      (∃ s ∈ check_df2e58e35d50_15.items, matched check_df2e58e35d50_15 e s = true) ∧
      (requiresAll check_df2e58e35d50_15.mode = true → ∀ s ∈ check_df2e58e35d50_15.items, accounted check_df2e58e35d50_15 e s = true) :=
  confirmed_iff check_df2e58e35d50_15 e
set_option maxRecDepth 4096 in
example : tests check_df2e58e35d50_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第六条（节选）　财经委员会对计划草案和预算草案进行初步审查前，组织开展以下调查：（一）听取有关部门、单位的情况介绍；（二）对有关问题进行视察；（三）征询有关专家、学者和人大代表的意见；（四）听取审计部门的意见。
连续编号分项核对·列举事项的分项归属
-/
def check_553514854e2c_6 : Rule :=
  ⟨"财经委员会对计划草案和预算草案进行初步审查前，组织开展以下调查：", .candidate, ["听取有关部门、单位的情况介绍", "对有关问题进行视察", "征询有关专家、学者和人大代表的意见", "听取审计部门的意见"]⟩
theorem rule_553514854e2c_6 (e : Evidence) :
    confirmed check_553514854e2c_6 e = true ↔ e.sameCase = true ∧ e.common check_553514854e2c_6.head = .yes ∧
      (∃ s ∈ check_553514854e2c_6.items, matched check_553514854e2c_6 e s = true) ∧
      (requiresAll check_553514854e2c_6.mode = true → ∀ s ∈ check_553514854e2c_6.items, accounted check_553514854e2c_6 e s = true) :=
  confirmed_iff check_553514854e2c_6 e
set_option maxRecDepth 4096 in
example : tests check_553514854e2c_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第四条（节选）　下列重大事项应当向市人大常委会报告，市人大常委会可以提出意见、建议，必要时作出决议、决定：（一）市人民政府上半年工作报告；（二）市级预算执行和其他财政收支的审计工作报告以及查出问题整改情况；（三）本市国民经济和社会发展计划、政府投资计划、预算上半年执行情况；（四）本市国民经济和社会发展规划纲要实施情况的中期评估；（五）市对区财政体制改革方案及其调整情况；（六）在市人民代表大会批准的国民经济和社会发展计划、预算外，市人民政府参与的总投资五亿元以上的科教文卫、民生、党政机关、公检法等项目和重大创新平台建设项目；参与的总投资二十亿元以上的新兴产业、城乡建设重大基础设施项目以及功能性强、环保生态效果显著的重大项目；（七）市人民政府对国有资产的管理情况；（八）本市环境状况和环境保护目标完成情况；（九）事关全市发展重要领域和长远发展的重大改革举措；（十）教育、科学技术、文化、医疗卫生、体育、社会保障、社会救助、养老、物价、就业、收入分配、住房保障、食品安全等涉及全市群众切身利益的重大决策和重大项目的实施，重大基础设施建设，重大财政支出项目；（十一）对本市文物古迹、古都风貌和环境保护有重大影响的建设项目的确定及实施中的重要情况；（十二）本市对重大自然灾害和事故灾难、重大环境事件和公共卫生事件、重大社会安全事件等的应对处置情况；（十三）市人大代表议案和建议、批评、意见的办理情况；（十四）市国土空间总体规划、生态环境保护规划等重要规划的编制、修改和实施情况；（十五）区、镇行政区划调整和行政区域名称变更；（十六）市人民政府工作部门的设立、撤销或者合并的实施方案；（十七）同外国城市缔结友好关系；（十八）大型国际活动的申办和筹备情况；（十九）市、区、镇人大换届选举工作中的有关重大事项；（二十）市人民政府、市监察委员会、市中级人民法院、市人民检察院认为需要报告的其他重大事项；（二十一）其他应当向市人大常委会报告的重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e6828a162da1_4 : Rule :=
  ⟨"下列重大事项应当向市人大常委会报告，市人大常委会可以提出意见、建议，必要时作出决议、决定：", .candidate, ["市人民政府上半年工作报告", "市级预算执行和其他财政收支的审计工作报告以及查出问题整改情况", "本市国民经济和社会发展计划、政府投资计划、预算上半年执行情况", "本市国民经济和社会发展规划纲要实施情况的中期评估", "市对区财政体制改革方案及其调整情况", "在市人民代表大会批准的国民经济和社会发展计划、预算外，市人民政府参与的总投资五亿元以上的科教文卫、民生、党政机关、公检法等项目和重大创新平台建设项目；参与的总投资二十亿元以上的新兴产业、城乡建设重大基础设施项目以及功能性强、环保生态效果显著的重大项目", "市人民政府对国有资产的管理情况", "本市环境状况和环境保护目标完成情况", "事关全市发展重要领域和长远发展的重大改革举措", "教育、科学技术、文化、医疗卫生、体育、社会保障、社会救助、养老、物价、就业、收入分配、住房保障、食品安全等涉及全市群众切身利益的重大决策和重大项目的实施，重大基础设施建设，重大财政支出项目", "对本市文物古迹、古都风貌和环境保护有重大影响的建设项目的确定及实施中的重要情况", "本市对重大自然灾害和事故灾难、重大环境事件和公共卫生事件、重大社会安全事件等的应对处置情况", "市人大代表议案和建议、批评、意见的办理情况", "市国土空间总体规划、生态环境保护规划等重要规划的编制、修改和实施情况", "区、镇行政区划调整和行政区域名称变更", "市人民政府工作部门的设立、撤销或者合并的实施方案", "同外国城市缔结友好关系", "大型国际活动的申办和筹备情况", "市、区、镇人大换届选举工作中的有关重大事项", "市人民政府、市监察委员会、市中级人民法院、市人民检察院认为需要报告的其他重大事项", "其他应当向市人大常委会报告的重大事项"]⟩
theorem rule_e6828a162da1_4 (e : Evidence) :
    confirmed check_e6828a162da1_4 e = true ↔ e.sameCase = true ∧ e.common check_e6828a162da1_4.head = .yes ∧
      (∃ s ∈ check_e6828a162da1_4.items, matched check_e6828a162da1_4 e s = true) ∧
      (requiresAll check_e6828a162da1_4.mode = true → ∀ s ∈ check_e6828a162da1_4.items, accounted check_e6828a162da1_4 e s = true) :=
  confirmed_iff check_e6828a162da1_4 e
set_option maxRecDepth 4096 in
example : tests check_e6828a162da1_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第七十五条（节选）　街道办事处（镇人民政府）应当建立工作协作机制，由街道办事处（镇人民政府）、居（村）民委员会、公安机关、业主委员会、物业服务企业等参加，协调处理辖区内下列物业管理中的有关事项：（一）前期物业管理阶段的突出问题；（二）业主委员会不依法履行职责的问题；（三）业主委员会换届过程中出现的突出问题；（四）物业服务企业在退出和交接过程中出现的问题；（五）需要协调解决的其他突出问题。
连续编号分项核对·列举事项的分项归属
-/
def check_0d36b2fd5de1_75 : Rule :=
  ⟨"街道办事处（镇人民政府）应当建立工作协作机制，由街道办事处（镇人民政府）、居（村）民委员会、公安机关、业主委员会、物业服务企业等参加，协调处理辖区内下列物业管理中的有关事项：", .candidate, ["前期物业管理阶段的突出问题", "业主委员会不依法履行职责的问题", "业主委员会换届过程中出现的突出问题", "物业服务企业在退出和交接过程中出现的问题", "需要协调解决的其他突出问题"]⟩
theorem rule_0d36b2fd5de1_75 (e : Evidence) :
    confirmed check_0d36b2fd5de1_75 e = true ↔ e.sameCase = true ∧ e.common check_0d36b2fd5de1_75.head = .yes ∧
      (∃ s ∈ check_0d36b2fd5de1_75.items, matched check_0d36b2fd5de1_75 e s = true) ∧
      (requiresAll check_0d36b2fd5de1_75.mode = true → ∀ s ∈ check_0d36b2fd5de1_75.items, accounted check_0d36b2fd5de1_75 e s = true) :=
  confirmed_iff check_0d36b2fd5de1_75 e
set_option maxRecDepth 4096 in
example : tests check_0d36b2fd5de1_75 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十一条（节选）　政府举办的中医医疗机构应当采取下列措施，加强中医药服务能力建设：（一）二级以上中医医疗机构建设中医经典病房；（二）二级以上中医医疗机构设置治未病科，社区卫生服务中心、镇卫生院提供治未病服务；（三）二级以上中医医疗机构设置中医老年病科；（四）二级以上中医医疗机构设置中医康复（医学）科，康复医院设置传统康复治疗室；（五）加强老年友善中医医疗机构建设；（六）加强中药鉴别、中药饮片炮制等知识与技能培训；（七）加强医护人员中医药知识与适宜技术技能培训，探索开设中医护理门诊；（八）法律、法规规定的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_afaf7c9fd468_11 : Rule :=
  ⟨"政府举办的中医医疗机构应当采取下列措施，加强中医药服务能力建设：", .duty, ["二级以上中医医疗机构建设中医经典病房", "二级以上中医医疗机构设置治未病科，社区卫生服务中心、镇卫生院提供治未病服务", "二级以上中医医疗机构设置中医老年病科", "二级以上中医医疗机构设置中医康复（医学）科，康复医院设置传统康复治疗室", "加强老年友善中医医疗机构建设", "加强中药鉴别、中药饮片炮制等知识与技能培训", "加强医护人员中医药知识与适宜技术技能培训，探索开设中医护理门诊", "法律、法规规定的其他措施"]⟩
theorem rule_afaf7c9fd468_11 (e : Evidence) :
    confirmed check_afaf7c9fd468_11 e = true ↔ e.sameCase = true ∧ e.common check_afaf7c9fd468_11.head = .yes ∧
      (∃ s ∈ check_afaf7c9fd468_11.items, matched check_afaf7c9fd468_11 e s = true) ∧
      (requiresAll check_afaf7c9fd468_11.mode = true → ∀ s ∈ check_afaf7c9fd468_11.items, accounted check_afaf7c9fd468_11 e s = true) :=
  confirmed_iff check_afaf7c9fd468_11 e
set_option maxRecDepth 4096 in
example : tests check_afaf7c9fd468_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第十四条（节选）　中医药主管部门应当会同发展和改革、人力资源和社会保障、医疗保障等行政主管部门采取下列措施，加强基层中医药服务能力建设：（一）加强基层医疗卫生机构中医馆（阁）等中医药综合服务区建设；（二）将中医药服务融入家庭医生签约服务方案，推进家庭医生团队提供中医药服务；（三）将中医医师纳入基层卫生骨干人才遴选重点范围，社区卫生服务中心、镇卫生院中医类别医师占医师总数的比例符合有关规定；（四）推动各区、江北新区建设中医药适宜技术推广基地、高技能人才实训基地，开展常态化中医药知识与技能培训；（五）法律、法规规定的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_afaf7c9fd468_14 : Rule :=
  ⟨"中医药主管部门应当会同发展和改革、人力资源和社会保障、医疗保障等行政主管部门采取下列措施，加强基层中医药服务能力建设：", .duty, ["加强基层医疗卫生机构中医馆（阁）等中医药综合服务区建设", "将中医药服务融入家庭医生签约服务方案，推进家庭医生团队提供中医药服务", "将中医医师纳入基层卫生骨干人才遴选重点范围，社区卫生服务中心、镇卫生院中医类别医师占医师总数的比例符合有关规定", "推动各区、江北新区建设中医药适宜技术推广基地、高技能人才实训基地，开展常态化中医药知识与技能培训", "法律、法规规定的其他措施"]⟩
theorem rule_afaf7c9fd468_14 (e : Evidence) :
    confirmed check_afaf7c9fd468_14 e = true ↔ e.sameCase = true ∧ e.common check_afaf7c9fd468_14.head = .yes ∧
      (∃ s ∈ check_afaf7c9fd468_14.items, matched check_afaf7c9fd468_14 e s = true) ∧
      (requiresAll check_afaf7c9fd468_14.mode = true → ∀ s ∈ check_afaf7c9fd468_14.items, accounted check_afaf7c9fd468_14 e s = true) :=
  confirmed_iff check_afaf7c9fd468_14 e
set_option maxRecDepth 4096 in
example : tests check_afaf7c9fd468_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市促进中医药传承创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57
原文节选
第三十八条（节选）　中医药主管部门以及教育、人力资源和社会保障等行政主管部门应当按照职责采取下列措施，培养中医健康管理和中药鉴别、中药饮片炮制等中医药技能人才以及基层中医药紧缺人才：（一）推进中医药职业教育发展，对职业学校中医药有关专业按照国家和省有关规定给予扶持；（二）指导高等学校、科研机构建立中医药技术技能服务和培训平台；（三）指导医疗机构建立中医药传统技能传承工作室（站）；（四）支持医疗机构、药品生产经营企业等设置中医药专业技术技能岗位；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_afaf7c9fd468_38 : Rule :=
  ⟨"中医药主管部门以及教育、人力资源和社会保障等行政主管部门应当按照职责采取下列措施，培养中医健康管理和中药鉴别、中药饮片炮制等中医药技能人才以及基层中医药紧缺人才：", .candidate, ["推进中医药职业教育发展，对职业学校中医药有关专业按照国家和省有关规定给予扶持", "指导高等学校、科研机构建立中医药技术技能服务和培训平台", "指导医疗机构建立中医药传统技能传承工作室（站）", "支持医疗机构、药品生产经营企业等设置中医药专业技术技能岗位", "法律、法规规定的其他措施"]⟩
theorem rule_afaf7c9fd468_38 (e : Evidence) :
    confirmed check_afaf7c9fd468_38 e = true ↔ e.sameCase = true ∧ e.common check_afaf7c9fd468_38.head = .yes ∧
      (∃ s ∈ check_afaf7c9fd468_38.items, matched check_afaf7c9fd468_38 e s = true) ∧
      (requiresAll check_afaf7c9fd468_38.mode = true → ∀ s ∈ check_afaf7c9fd468_38.items, accounted check_afaf7c9fd468_38 e s = true) :=
  confirmed_iff check_afaf7c9fd468_38 e
set_option maxRecDepth 4096 in
example : tests check_afaf7c9fd468_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十五条（节选）　下列技术转移活动，市人民政府应当给予财政支持或者奖励：（一）高等院校、科研机构的核心技术成果在本市转化的；（二）以技术成果吸引投资形成产业规模或者带动重点产业发展的；（三）消化、吸收、再创新引进的核心技术、装备和产品，形成自主知识产权或者技术标准的；（四）建立符合本市产业发展方向技术研发、技术产权交易平台的；（五）其他符合本市产业发展方向，技术成果在本市转化取得显著经济效益的。
连续编号分项核对·列举事项的分项归属
-/
def check_69fd8b4c0f87_35 : Rule :=
  ⟨"下列技术转移活动，市人民政府应当给予财政支持或者奖励：", .candidate, ["高等院校、科研机构的核心技术成果在本市转化的", "以技术成果吸引投资形成产业规模或者带动重点产业发展的", "消化、吸收、再创新引进的核心技术、装备和产品，形成自主知识产权或者技术标准的", "建立符合本市产业发展方向技术研发、技术产权交易平台的", "其他符合本市产业发展方向，技术成果在本市转化取得显著经济效益的"]⟩
theorem rule_69fd8b4c0f87_35 (e : Evidence) :
    confirmed check_69fd8b4c0f87_35 e = true ↔ e.sameCase = true ∧ e.common check_69fd8b4c0f87_35.head = .yes ∧
      (∃ s ∈ check_69fd8b4c0f87_35.items, matched check_69fd8b4c0f87_35 e s = true) ∧
      (requiresAll check_69fd8b4c0f87_35.mode = true → ∀ s ∈ check_69fd8b4c0f87_35.items, accounted check_69fd8b4c0f87_35 e s = true) :=
  confirmed_iff check_69fd8b4c0f87_35 e
set_option maxRecDepth 4096 in
example : tests check_69fd8b4c0f87_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第五条（节选）　根据本市历史沿革以及地下文物分布状况，下列区域为地下文物重点保护区：（一）汤山、薛城史前遗址区；（二）石头城遗址区；（三）六朝、南唐、明代宫城及御道遗址区；（四）长干里古居民区及越城遗址区；（五）内秦淮河两岸十朝遗存区；（六）六朝陵墓区；（七）明代开国功臣墓葬区；（八）明代沐英家族墓地区；（九）幕府山、雨花台、铁心桥、西善桥古墓葬群区；（十）其他经市人民政府批准公布的区域。
连续编号分项核对·列举事项的分项归属
-/
def check_e5fb432bb24b_5 : Rule :=
  ⟨"根据本市历史沿革以及地下文物分布状况，下列区域为地下文物重点保护区：", .candidate, ["汤山、薛城史前遗址区", "石头城遗址区", "六朝、南唐、明代宫城及御道遗址区", "长干里古居民区及越城遗址区", "内秦淮河两岸十朝遗存区", "六朝陵墓区", "明代开国功臣墓葬区", "明代沐英家族墓地区", "幕府山、雨花台、铁心桥、西善桥古墓葬群区", "其他经市人民政府批准公布的区域"]⟩
theorem rule_e5fb432bb24b_5 (e : Evidence) :
    confirmed check_e5fb432bb24b_5 e = true ↔ e.sameCase = true ∧ e.common check_e5fb432bb24b_5.head = .yes ∧
      (∃ s ∈ check_e5fb432bb24b_5.items, matched check_e5fb432bb24b_5 e s = true) ∧
      (requiresAll check_e5fb432bb24b_5.mode = true → ∀ s ∈ check_e5fb432bb24b_5.items, accounted check_e5fb432bb24b_5 e s = true) :=
  confirmed_iff check_e5fb432bb24b_5 e
set_option maxRecDepth 4096 in
example : tests check_e5fb432bb24b_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77
原文节选
第十三条（节选）　下列项目不计入家庭收入:（一）优抚对象按照国家规定享受的抚恤金、补助金、护理费和保健金；（二）各级人民政府给予的奖励金、市级以上劳动模范退休后享受的荣誉津贴；（三）独生子女父母奖励金；（四）在校学生的各类助学金、奖学金；（五）因公（工）负伤职工的护理费及死亡职工的丧葬费；（六）由单位统一扣缴的社会保险费用和个人领取的一次性补偿金中用于社会保险的部分；（七）老年人按照政策规定所享受的高龄补贴；（八）因病生活困难得到的人民政府补助和社会捐赠中用于治病支出的部分；（九）因就学困难得到的人民政府补助和社会捐赠中用于学业支出的部分；（十）市人民政府规定的不应当计入家庭收入的其他项目。
连续编号分项核对·列举事项的分项归属
-/
def check_70a9780dd790_13 : Rule :=
  ⟨"下列项目不计入家庭收入:", .candidate, ["优抚对象按照国家规定享受的抚恤金、补助金、护理费和保健金", "各级人民政府给予的奖励金、市级以上劳动模范退休后享受的荣誉津贴", "独生子女父母奖励金", "在校学生的各类助学金、奖学金", "因公（工）负伤职工的护理费及死亡职工的丧葬费", "由单位统一扣缴的社会保险费用和个人领取的一次性补偿金中用于社会保险的部分", "老年人按照政策规定所享受的高龄补贴", "因病生活困难得到的人民政府补助和社会捐赠中用于治病支出的部分", "因就学困难得到的人民政府补助和社会捐赠中用于学业支出的部分", "市人民政府规定的不应当计入家庭收入的其他项目"]⟩
theorem rule_70a9780dd790_13 (e : Evidence) :
    confirmed check_70a9780dd790_13 e = true ↔ e.sameCase = true ∧ e.common check_70a9780dd790_13.head = .yes ∧
      (∃ s ∈ check_70a9780dd790_13.items, matched check_70a9780dd790_13 e s = true) ∧
      (requiresAll check_70a9780dd790_13.mode = true → ∀ s ∈ check_70a9780dd790_13.items, accounted check_70a9780dd790_13 e s = true) :=
  confirmed_iff check_70a9780dd790_13 e
set_option maxRecDepth 4096 in
example : tests check_70a9780dd790_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二十八条（节选）　运输单位从事建筑垃圾运输活动，应当具备下列条件，并取得建筑垃圾处置核准：（一）符合国家对货物运输企业的相关规定，具有健全的运输车辆运营、安全、质量、保养和监测等管理制度；（二）具有固定的办公场所、机械设备、车辆停放场所；（三）具有一定数量的建筑垃圾运输车辆和符合要求的驾驶人员；（四）承运车辆必须按照规定喷印所属承运企业名称、标志及编号，车身颜色相对统一；安装、使用行驶记录仪或者卫星定位系统；具备完整、良好的全密闭运输机械装置，并经公安机关交通管理部门查验合格。
连续编号分项核对·逐项要求的履行记录
-/
def check_d8a6dd6de064_28 : Rule :=
  ⟨"运输单位从事建筑垃圾运输活动，应当具备下列条件，并取得建筑垃圾处置核准：", .duty, ["符合国家对货物运输企业的相关规定，具有健全的运输车辆运营、安全、质量、保养和监测等管理制度", "具有固定的办公场所、机械设备、车辆停放场所", "具有一定数量的建筑垃圾运输车辆和符合要求的驾驶人员", "承运车辆必须按照规定喷印所属承运企业名称、标志及编号，车身颜色相对统一；安装、使用行驶记录仪或者卫星定位系统；具备完整、良好的全密闭运输机械装置，并经公安机关交通管理部门查验合格"]⟩
theorem rule_d8a6dd6de064_28 (e : Evidence) :
    confirmed check_d8a6dd6de064_28 e = true ↔ e.sameCase = true ∧ e.common check_d8a6dd6de064_28.head = .yes ∧
      (∃ s ∈ check_d8a6dd6de064_28.items, matched check_d8a6dd6de064_28 e s = true) ∧
      (requiresAll check_d8a6dd6de064_28.mode = true → ∀ s ∈ check_d8a6dd6de064_28.items, accounted check_d8a6dd6de064_28 e s = true) :=
  confirmed_iff check_d8a6dd6de064_28 e
set_option maxRecDepth 4096 in
example : tests check_d8a6dd6de064_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第三十九条（节选）　见义勇为基金用于下列事项：（一）见义勇为人员的奖励、抚恤、慰问；（二）见义勇为死亡人员遗属和伤残人员的生活困难补助；（三）见义勇为人员的医疗费用补贴；（四）见义勇为人员伤残鉴定；（五）为见义勇为人员办理人身保险；（六）见义勇为人员的事迹宣传；（七）按照规定可以支付的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7f7dfbdd987e_39 : Rule :=
  ⟨"见义勇为基金用于下列事项：", .candidate, ["见义勇为人员的奖励、抚恤、慰问", "见义勇为死亡人员遗属和伤残人员的生活困难补助", "见义勇为人员的医疗费用补贴", "见义勇为人员伤残鉴定", "为见义勇为人员办理人身保险", "见义勇为人员的事迹宣传", "按照规定可以支付的其他事项"]⟩
theorem rule_7f7dfbdd987e_39 (e : Evidence) :
    confirmed check_7f7dfbdd987e_39 e = true ↔ e.sameCase = true ∧ e.common check_7f7dfbdd987e_39.head = .yes ∧
      (∃ s ∈ check_7f7dfbdd987e_39.items, matched check_7f7dfbdd987e_39 e s = true) ∧
      (requiresAll check_7f7dfbdd987e_39.mode = true → ∀ s ∈ check_7f7dfbdd987e_39.items, accounted check_7f7dfbdd987e_39 e s = true) :=
  confirmed_iff check_7f7dfbdd987e_39 e
set_option maxRecDepth 4096 in
example : tests check_7f7dfbdd987e_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第十五条（节选）　本条例第十四条第一款规定以外的其他生产经营单位，应当按照下列规定配备安全生产管理人员：（一）从业人员不足一百人的，至少配备一名兼职或者专职安全生产管理人员；（二）从业人员一百人以上不足三百人的，至少配备一名专职安全生产管理人员；（三）从业人员三百人以上不足一千人的，至少配备两名专职安全生产管理人员；（四）从业人员一千人以上的，至少配备三名专职安全生产管理人员；从业人员每增加一千人，增加一名专职安全生产管理人员。
连续编号分项核对·列举事项的分项归属
-/
def check_6ccc1caf355f_15 : Rule :=
  ⟨"本条例第十四条第一款规定以外的其他生产经营单位，应当按照下列规定配备安全生产管理人员：", .candidate, ["从业人员不足一百人的，至少配备一名兼职或者专职安全生产管理人员", "从业人员一百人以上不足三百人的，至少配备一名专职安全生产管理人员", "从业人员三百人以上不足一千人的，至少配备两名专职安全生产管理人员", "从业人员一千人以上的，至少配备三名专职安全生产管理人员；从业人员每增加一千人，增加一名专职安全生产管理人员"]⟩
theorem rule_6ccc1caf355f_15 (e : Evidence) :
    confirmed check_6ccc1caf355f_15 e = true ↔ e.sameCase = true ∧ e.common check_6ccc1caf355f_15.head = .yes ∧
      (∃ s ∈ check_6ccc1caf355f_15.items, matched check_6ccc1caf355f_15 e s = true) ∧
      (requiresAll check_6ccc1caf355f_15.mode = true → ∀ s ∈ check_6ccc1caf355f_15.items, accounted check_6ccc1caf355f_15 e s = true) :=
  confirmed_iff check_6ccc1caf355f_15 e
set_option maxRecDepth 4096 in
example : tests check_6ccc1caf355f_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第七十二条（节选）　本条例中下列用语的含义：（一）主要承重构件，是指在房屋的结构体系中，其自身失效将导致其他相关构件失效，并危及承重结构体系安全的构件，包括基础、墙、柱、主梁及屋架等；（二）抗震措施，是指除地震作用计算和抗力计算以外的抗震设计内容，包括抗震构造措施；（三）改建，是指改变建筑物立面或者平面，但不扩大原有建筑物基础和不增加建筑檐板上平及屋脊轮廓线高度的建设行为；（四）扩建，是指在原有建筑物水平方向或者垂直方向扩大建筑面（容）积的建设行为；（五）危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证使用安全的房屋；（六）建筑幕墙，是指由玻璃、石材等面板与支承结构体系组成的，相对于主体结构有一定位移能力或者自身有一定变形能力，不承担主体结构所受作用的建筑外围护墙。
连续编号分项核对·列举事项的分项归属
-/
def check_6d2f56e34b06_72 : Rule :=
  ⟨"本条例中下列用语的含义：", .candidate, ["主要承重构件，是指在房屋的结构体系中，其自身失效将导致其他相关构件失效，并危及承重结构体系安全的构件，包括基础、墙、柱、主梁及屋架等", "抗震措施，是指除地震作用计算和抗力计算以外的抗震设计内容，包括抗震构造措施", "改建，是指改变建筑物立面或者平面，但不扩大原有建筑物基础和不增加建筑檐板上平及屋脊轮廓线高度的建设行为", "扩建，是指在原有建筑物水平方向或者垂直方向扩大建筑面（容）积的建设行为", "危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证使用安全的房屋", "建筑幕墙，是指由玻璃、石材等面板与支承结构体系组成的，相对于主体结构有一定位移能力或者自身有一定变形能力，不承担主体结构所受作用的建筑外围护墙"]⟩
theorem rule_6d2f56e34b06_72 (e : Evidence) :
    confirmed check_6d2f56e34b06_72 e = true ↔ e.sameCase = true ∧ e.common check_6d2f56e34b06_72.head = .yes ∧
      (∃ s ∈ check_6d2f56e34b06_72.items, matched check_6d2f56e34b06_72 e s = true) ∧
      (requiresAll check_6d2f56e34b06_72.mode = true → ∀ s ∈ check_6d2f56e34b06_72.items, accounted check_6d2f56e34b06_72 e s = true) :=
  confirmed_iff check_6d2f56e34b06_72 e
set_option maxRecDepth 4096 in
example : tests check_6d2f56e34b06_72 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第十条（节选）　荣誉市民享有下列礼遇：（一）应邀列席市人民代表大会、中国人民政治协商会议南京市委员会的会议；（二）应邀参加本市的重大活动；（三）应邀参加本市相关部门组织的专题调研、视察、座谈、决策咨询等活动；（四）获赠本市经济社会发展的相关资料；（五）进出南京相关客运口岸时，由有关单位向主管部门提出通关便利申请；（六）每年在本市指定医院享受一次免费体检；（七）获赠本市游园年卡；（八）本市给予的其他礼遇。
连续编号分项核对·列举事项的分项归属
-/
def check_09e123a1c40b_10 : Rule :=
  ⟨"荣誉市民享有下列礼遇：", .candidate, ["应邀列席市人民代表大会、中国人民政治协商会议南京市委员会的会议", "应邀参加本市的重大活动", "应邀参加本市相关部门组织的专题调研、视察、座谈、决策咨询等活动", "获赠本市经济社会发展的相关资料", "进出南京相关客运口岸时，由有关单位向主管部门提出通关便利申请", "每年在本市指定医院享受一次免费体检", "获赠本市游园年卡", "本市给予的其他礼遇"]⟩
theorem rule_09e123a1c40b_10 (e : Evidence) :
    confirmed check_09e123a1c40b_10 e = true ↔ e.sameCase = true ∧ e.common check_09e123a1c40b_10.head = .yes ∧
      (∃ s ∈ check_09e123a1c40b_10.items, matched check_09e123a1c40b_10 e s = true) ∧
      (requiresAll check_09e123a1c40b_10.mode = true → ∀ s ∈ check_09e123a1c40b_10.items, accounted check_09e123a1c40b_10 e s = true) :=
  confirmed_iff check_09e123a1c40b_10 e
set_option maxRecDepth 4096 in
example : tests check_09e123a1c40b_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十七条（节选）　教育督导机构对本级人民政府的有关部门、下级人民政府及其有关部门的下列事项实施教育督导：（一）依法治教、教育优先发展地位落实、教育改革发展任务完成情况；（二）教育相关规划的部署与落实情况；（三）义务教育均衡发展和教育城乡统筹建设情况；（四）教育经费投入、管理与使用情况，学校办学条件保障和改善情况；（五）校长队伍建设、师资配备以及待遇情况；（六）处理社会普遍关注的教育热点、难点问题和处置教育突发事件情况；（七）法律、法规和国家、省、市规定的其他教育督导事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b2eec7f81bf0_17 : Rule :=
  ⟨"教育督导机构对本级人民政府的有关部门、下级人民政府及其有关部门的下列事项实施教育督导：", .candidate, ["依法治教、教育优先发展地位落实、教育改革发展任务完成情况", "教育相关规划的部署与落实情况", "义务教育均衡发展和教育城乡统筹建设情况", "教育经费投入、管理与使用情况，学校办学条件保障和改善情况", "校长队伍建设、师资配备以及待遇情况", "处理社会普遍关注的教育热点、难点问题和处置教育突发事件情况", "法律、法规和国家、省、市规定的其他教育督导事项"]⟩
theorem rule_b2eec7f81bf0_17 (e : Evidence) :
    confirmed check_b2eec7f81bf0_17 e = true ↔ e.sameCase = true ∧ e.common check_b2eec7f81bf0_17.head = .yes ∧
      (∃ s ∈ check_b2eec7f81bf0_17.items, matched check_b2eec7f81bf0_17 e s = true) ∧
      (requiresAll check_b2eec7f81bf0_17.mode = true → ∀ s ∈ check_b2eec7f81bf0_17.items, accounted check_b2eec7f81bf0_17 e s = true) :=
  confirmed_iff check_b2eec7f81bf0_17 e
set_option maxRecDepth 4096 in
example : tests check_b2eec7f81bf0_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第十八条（节选）　教育督导机构对学校的下列事项实施教育督导：（一）依法自主办学、民主管理情况；（二）学校实施素质教育、课程建设和教育教学日常管理情况；（三）学校德育工作和师德师风、校风学风建设情况；（四）教师队伍建设与专业发展情况；（五）学校招生、学籍管理、安全、卫生、健康等制度建立和执行情况；（六）教育经费、教学和生活设施设备的管理与使用情况；（七）法律、法规和国家、省、市规定的其他教育督导事项。
连续编号分项核对·列举事项的分项归属
-/
def check_b2eec7f81bf0_18 : Rule :=
  ⟨"教育督导机构对学校的下列事项实施教育督导：", .candidate, ["依法自主办学、民主管理情况", "学校实施素质教育、课程建设和教育教学日常管理情况", "学校德育工作和师德师风、校风学风建设情况", "教师队伍建设与专业发展情况", "学校招生、学籍管理、安全、卫生、健康等制度建立和执行情况", "教育经费、教学和生活设施设备的管理与使用情况", "法律、法规和国家、省、市规定的其他教育督导事项"]⟩
theorem rule_b2eec7f81bf0_18 (e : Evidence) :
    confirmed check_b2eec7f81bf0_18 e = true ↔ e.sameCase = true ∧ e.common check_b2eec7f81bf0_18.head = .yes ∧
      (∃ s ∈ check_b2eec7f81bf0_18.items, matched check_b2eec7f81bf0_18 e s = true) ∧
      (requiresAll check_b2eec7f81bf0_18.mode = true → ∀ s ∈ check_b2eec7f81bf0_18.items, accounted check_b2eec7f81bf0_18 e s = true) :=
  confirmed_iff check_b2eec7f81bf0_18 e
set_option maxRecDepth 4096 in
example : tests check_b2eec7f81bf0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十条（节选）　公民应当文明就医，维护和谐互信诊疗环境，自觉遵守下列行为规范：（一）尊重医疗卫生人员，遵守医疗秩序，听从工作人员指引，不干扰诊疗活动；（二）保持诊疗场所的整洁和安静，不随意丢弃医疗废弃物；（三）通过合法途径处理医疗纠纷，不侮辱、谩骂、威胁、殴打、挟持医疗卫生人员，不聚众闹事。
连续编号分项核对·逐项要求的履行记录
-/
def check_df0d94c62513_20 : Rule :=
  ⟨"公民应当文明就医，维护和谐互信诊疗环境，自觉遵守下列行为规范：", .duty, ["尊重医疗卫生人员，遵守医疗秩序，听从工作人员指引，不干扰诊疗活动", "保持诊疗场所的整洁和安静，不随意丢弃医疗废弃物", "通过合法途径处理医疗纠纷，不侮辱、谩骂、威胁、殴打、挟持医疗卫生人员，不聚众闹事"]⟩
theorem rule_df0d94c62513_20 (e : Evidence) :
    confirmed check_df0d94c62513_20 e = true ↔ e.sameCase = true ∧ e.common check_df0d94c62513_20.head = .yes ∧
      (∃ s ∈ check_df0d94c62513_20.items, matched check_df0d94c62513_20 e s = true) ∧
      (requiresAll check_df0d94c62513_20.mode = true → ∀ s ∈ check_df0d94c62513_20.items, accounted check_df0d94c62513_20 e s = true) :=
  confirmed_iff check_df0d94c62513_20 e
set_option maxRecDepth 4096 in
example : tests check_df0d94c62513_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第五十条（节选）　有关部门履行下列旅游监督管理职责：（一）公安机关负责道路交通和消防安全管理，对旅游市场强迫消费、敲诈勒索以及其他侵害旅游者权益治安违法行为的查处；（二）工商行政主管部门负责对旅游市场虚假广告、虚假或者引人误解的宣传、销售假冒伪劣商品、利用格式条款侵害消费者合法权益、商业贿赂等不正当竞争行为的查处；（三）交通运输行政主管部门负责旅游客运、长江以外内河通航水域水上游览活动水上交通安全的监督管理，以及非通航水域水上水下游览活动备案；（四）价格行政主管部门负责旅游市场价格行为监管，对旅游经营者不执行政府定价和政府指导价、不按照规定明码标价、价格欺诈等违法行为的查处；（五）文化广电新闻出版行政主管部门负责对旅游演出、娱乐场所文化经营、文化遗产保护等活动的投诉处理和违法行为的查处；（六）质量技术监督行政主管部门负责客运索道、大型游乐设施等特种设备安全的监督管理；（七）卫生计生行政主管部门负责旅游公共场所卫生的监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_f4392cc579cb_50 : Rule :=
  ⟨"有关部门履行下列旅游监督管理职责：", .role, ["公安机关负责道路交通和消防安全管理，对旅游市场强迫消费、敲诈勒索以及其他侵害旅游者权益治安违法行为的查处", "工商行政主管部门负责对旅游市场虚假广告、虚假或者引人误解的宣传、销售假冒伪劣商品、利用格式条款侵害消费者合法权益、商业贿赂等不正当竞争行为的查处", "交通运输行政主管部门负责旅游客运、长江以外内河通航水域水上游览活动水上交通安全的监督管理，以及非通航水域水上水下游览活动备案", "价格行政主管部门负责旅游市场价格行为监管，对旅游经营者不执行政府定价和政府指导价、不按照规定明码标价、价格欺诈等违法行为的查处", "文化广电新闻出版行政主管部门负责对旅游演出、娱乐场所文化经营、文化遗产保护等活动的投诉处理和违法行为的查处", "质量技术监督行政主管部门负责客运索道、大型游乐设施等特种设备安全的监督管理", "卫生计生行政主管部门负责旅游公共场所卫生的监督管理"]⟩
theorem rule_f4392cc579cb_50 (e : Evidence) :
    confirmed check_f4392cc579cb_50 e = true ↔ e.sameCase = true ∧ e.common check_f4392cc579cb_50.head = .yes ∧
      (∃ s ∈ check_f4392cc579cb_50.items, matched check_f4392cc579cb_50 e s = true) ∧
      (requiresAll check_f4392cc579cb_50.mode = true → ∀ s ∈ check_f4392cc579cb_50.items, accounted check_f4392cc579cb_50 e s = true) :=
  confirmed_iff check_f4392cc579cb_50 e
set_option maxRecDepth 4096 in
example : tests check_f4392cc579cb_50 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358
原文节选
第二十二条（节选）　发生下列情形之一的森林火灾，由市人民政府或者市森林消防指挥部统一组织和指挥扑救，并在临近火场处成立扑火前线指挥部，确定前线指挥长，实行指挥长负责制：（一）中山陵园、雨花台风景名胜区在高火险天气条件下起火半小时尚未扑灭明火的；（二）栖霞山、珍珠泉、南郊（包括牛首山）、幕燕、老山等风景名胜区，在高火险天气条件下起火一小时尚未扑灭明火的；（三）竹镇、平山、冶山、横山、铜山、汤山、秋湖、晶桥、游山等重点林区，在高火险天气条件下起火三小时尚未扑灭明火的；（四）威胁居民区和重要设施安全的。
连续编号分项核对·择一事由的触发
-/
def check_70f6535ed6b5_22 : Rule :=
  ⟨"发生下列情形之一的森林火灾，由市人民政府或者市森林消防指挥部统一组织和指挥扑救，并在临近火场处成立扑火前线指挥部，确定前线指挥长，实行指挥长负责制：", .reason, ["中山陵园、雨花台风景名胜区在高火险天气条件下起火半小时尚未扑灭明火的", "栖霞山、珍珠泉、南郊（包括牛首山）、幕燕、老山等风景名胜区，在高火险天气条件下起火一小时尚未扑灭明火的", "竹镇、平山、冶山、横山、铜山、汤山、秋湖、晶桥、游山等重点林区，在高火险天气条件下起火三小时尚未扑灭明火的", "威胁居民区和重要设施安全的"]⟩
theorem rule_70f6535ed6b5_22 (e : Evidence) :
    confirmed check_70f6535ed6b5_22 e = true ↔ e.sameCase = true ∧ e.common check_70f6535ed6b5_22.head = .yes ∧
      (∃ s ∈ check_70f6535ed6b5_22.items, matched check_70f6535ed6b5_22 e s = true) ∧
      (requiresAll check_70f6535ed6b5_22.mode = true → ∀ s ∈ check_70f6535ed6b5_22.items, accounted check_70f6535ed6b5_22 e s = true) :=
  confirmed_iff check_70f6535ed6b5_22 e
set_option maxRecDepth 4096 in
example : tests check_70f6535ed6b5_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十条（节选）　市、区人民政府和江北新区管理机构及其有关行政主管部门、残疾人联合会应当按照有关规定对符合下列情形的残疾人给予救助和补贴：（一）对最低生活保障对象中的残疾人实施生活、医疗、教育和住房等救助；（二）对困难残疾人按照有关规定发放相应的生活补贴；（三）对重度残疾人按照有关规定发放护理补贴；（四）对一户多残、依老养残等特殊困难家庭中的残疾人发放生活救助金；（五）对特殊困难重度残疾人和流浪乞讨残疾人实施特别救助；（六）对遗弃的残疾儿童，及时送社会福利机构实施集中供养；（七）对独生子女伤残家庭的老龄父母发放护理补贴或者优先安排机构养老；（八）对独生子女伤残等级达到三级以上的，按照有关规定发放计划生育特别扶助金；（九）国家、省、市规定应当给予救助和补贴的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_b6dd69a2af10_40 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关行政主管部门、残疾人联合会应当按照有关规定对符合下列情形的残疾人给予救助和补贴：", .candidate, ["对最低生活保障对象中的残疾人实施生活、医疗、教育和住房等救助", "对困难残疾人按照有关规定发放相应的生活补贴", "对重度残疾人按照有关规定发放护理补贴", "对一户多残、依老养残等特殊困难家庭中的残疾人发放生活救助金", "对特殊困难重度残疾人和流浪乞讨残疾人实施特别救助", "对遗弃的残疾儿童，及时送社会福利机构实施集中供养", "对独生子女伤残家庭的老龄父母发放护理补贴或者优先安排机构养老", "对独生子女伤残等级达到三级以上的，按照有关规定发放计划生育特别扶助金", "国家、省、市规定应当给予救助和补贴的其他情形"]⟩
theorem rule_b6dd69a2af10_40 (e : Evidence) :
    confirmed check_b6dd69a2af10_40 e = true ↔ e.sameCase = true ∧ e.common check_b6dd69a2af10_40.head = .yes ∧
      (∃ s ∈ check_b6dd69a2af10_40.items, matched check_b6dd69a2af10_40 e s = true) ∧
      (requiresAll check_b6dd69a2af10_40.mode = true → ∀ s ∈ check_b6dd69a2af10_40.items, accounted check_b6dd69a2af10_40 e s = true) :=
  confirmed_iff check_b6dd69a2af10_40 e
set_option maxRecDepth 4096 in
example : tests check_b6dd69a2af10_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十二条（节选）　公安机关应当履行下列消防工作职责：（一）查处职责范围内涉及消防安全的违法犯罪行为；（二）组织指导公安派出所依法开展职责范围内消防监督检查和消防宣传教育活动；（三）协助维护火灾现场秩序，保护现场，参与火灾事故调查处理；（四）法律、法规规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_46663b52e1c9_12 : Rule :=
  ⟨"公安机关应当履行下列消防工作职责：", .role, ["查处职责范围内涉及消防安全的违法犯罪行为", "组织指导公安派出所依法开展职责范围内消防监督检查和消防宣传教育活动", "协助维护火灾现场秩序，保护现场，参与火灾事故调查处理", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_46663b52e1c9_12 (e : Evidence) :
    confirmed check_46663b52e1c9_12 e = true ↔ e.sameCase = true ∧ e.common check_46663b52e1c9_12.head = .yes ∧
      (∃ s ∈ check_46663b52e1c9_12.items, matched check_46663b52e1c9_12 e s = true) ∧
      (requiresAll check_46663b52e1c9_12.mode = true → ∀ s ∈ check_46663b52e1c9_12.items, accounted check_46663b52e1c9_12 e s = true) :=
  confirmed_iff check_46663b52e1c9_12 e
set_option maxRecDepth 4096 in
example : tests check_46663b52e1c9_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第五十三条（节选）　本条例下列用语的含义：（一）装修垃圾，是指装饰装修过程中产生的金属、混凝土、砖瓦、陶瓷、玻璃、木材、塑料、石膏、涂料等废弃物；（二）低价值可回收物，是指具有一定循环利用价值，单纯依靠市场调节难以有效回收处置，需要经过规模化回收、集中处置才能够重新获得循环使用价值的废玻璃类、废木质类、废软包装类、废塑料类等固体废物。
连续编号分项核对·列举事项的分项归属
-/
def check_ed9d801dc2e4_53 : Rule :=
  ⟨"本条例下列用语的含义：", .candidate, ["装修垃圾，是指装饰装修过程中产生的金属、混凝土、砖瓦、陶瓷、玻璃、木材、塑料、石膏、涂料等废弃物", "低价值可回收物，是指具有一定循环利用价值，单纯依靠市场调节难以有效回收处置，需要经过规模化回收、集中处置才能够重新获得循环使用价值的废玻璃类、废木质类、废软包装类、废塑料类等固体废物"]⟩
theorem rule_ed9d801dc2e4_53 (e : Evidence) :
    confirmed check_ed9d801dc2e4_53 e = true ↔ e.sameCase = true ∧ e.common check_ed9d801dc2e4_53.head = .yes ∧
      (∃ s ∈ check_ed9d801dc2e4_53.items, matched check_ed9d801dc2e4_53 e s = true) ∧
      (requiresAll check_ed9d801dc2e4_53.mode = true → ∀ s ∈ check_ed9d801dc2e4_53.items, accounted check_ed9d801dc2e4_53 e s = true) :=
  confirmed_iff check_ed9d801dc2e4_53 e
set_option maxRecDepth 4096 in
example : tests check_ed9d801dc2e4_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第三十六条（节选）　电梯维护保养单位发现使用单位有下列情形，应当及时向电梯所在区市场监管行政主管部门报告：（一）使用未依法办理使用登记的电梯；（二）使用未经检验或者检验不合格的电梯；（三）使用存在严重事故隐患或者报停、报废的电梯；（四）违法进行电梯改造、修理、维护保养；（五）其他危及电梯使用安全的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_f55a0c3ff2b0_36 : Rule :=
  ⟨"电梯维护保养单位发现使用单位有下列情形，应当及时向电梯所在区市场监管行政主管部门报告：", .candidate, ["使用未依法办理使用登记的电梯", "使用未经检验或者检验不合格的电梯", "使用存在严重事故隐患或者报停、报废的电梯", "违法进行电梯改造、修理、维护保养", "其他危及电梯使用安全的情形"]⟩
theorem rule_f55a0c3ff2b0_36 (e : Evidence) :
    confirmed check_f55a0c3ff2b0_36 e = true ↔ e.sameCase = true ∧ e.common check_f55a0c3ff2b0_36.head = .yes ∧
      (∃ s ∈ check_f55a0c3ff2b0_36.items, matched check_f55a0c3ff2b0_36 e s = true) ∧
      (requiresAll check_f55a0c3ff2b0_36.mode = true → ∀ s ∈ check_f55a0c3ff2b0_36.items, accounted check_f55a0c3ff2b0_36 e s = true) :=
  confirmed_iff check_f55a0c3ff2b0_36 e
set_option maxRecDepth 4096 in
example : tests check_f55a0c3ff2b0_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第六十三条（节选）　本条例所称严重事故隐患，包括下列情形：（一）非法生产或者利用废旧零部件拼装电梯；（二）电梯主要部件、安全保护装置失效或者缺失；（三）电梯发生事故后未经全面检查继续使用；（四）使用国家明令淘汰的电梯；（五）电梯因设备本体原因导致检验不合格；（六）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_f55a0c3ff2b0_63 : Rule :=
  ⟨"本条例所称严重事故隐患，包括下列情形：", .candidate, ["非法生产或者利用废旧零部件拼装电梯", "电梯主要部件、安全保护装置失效或者缺失", "电梯发生事故后未经全面检查继续使用", "使用国家明令淘汰的电梯", "电梯因设备本体原因导致检验不合格", "法律、法规规定的其他情形"]⟩
theorem rule_f55a0c3ff2b0_63 (e : Evidence) :
    confirmed check_f55a0c3ff2b0_63 e = true ↔ e.sameCase = true ∧ e.common check_f55a0c3ff2b0_63.head = .yes ∧
      (∃ s ∈ check_f55a0c3ff2b0_63.items, matched check_f55a0c3ff2b0_63 e s = true) ∧
      (requiresAll check_f55a0c3ff2b0_63.mode = true → ∀ s ∈ check_f55a0c3ff2b0_63.items, accounted check_f55a0c3ff2b0_63 e s = true) :=
  confirmed_iff check_f55a0c3ff2b0_63 e
set_option maxRecDepth 4096 in
example : tests check_f55a0c3ff2b0_63 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十五条（节选）　行政机关、法律法规授权具有管理公共事务职能的组织等可以在法定权限范围内，对无失信信息记录的社会信用主体采取下列激励或者便利措施：（一）市场主体创新创业过程中，给予经费支持、孵化培育等；（二）市场主体申请办理证照或者资质等级评定过程中，予以优先办理，适用告知承诺、容缺受理等制度；（三）市场主体运营过程中，在电力获得、施工许可等环节享受流程简化、费用减免等待遇，优先给予财政性资金补助、项目支持等政策扶持；（四）日常监管中，降低抽查比例，减少检查频次，更多适用非现场检查方式；（五）市场主体退出过程中，给予简易注销、流程简化等待遇；（六）依照国家、省、市有关规定授予相关荣誉称号；（七）国家、省、市规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_515e0fb155dc_35 : Rule :=
  ⟨"行政机关、法律法规授权具有管理公共事务职能的组织等可以在法定权限范围内，对无失信信息记录的社会信用主体采取下列激励或者便利措施：", .candidate, ["市场主体创新创业过程中，给予经费支持、孵化培育等", "市场主体申请办理证照或者资质等级评定过程中，予以优先办理，适用告知承诺、容缺受理等制度", "市场主体运营过程中，在电力获得、施工许可等环节享受流程简化、费用减免等待遇，优先给予财政性资金补助、项目支持等政策扶持", "日常监管中，降低抽查比例，减少检查频次，更多适用非现场检查方式", "市场主体退出过程中，给予简易注销、流程简化等待遇", "依照国家、省、市有关规定授予相关荣誉称号", "国家、省、市规定的其他措施"]⟩
theorem rule_515e0fb155dc_35 (e : Evidence) :
    confirmed check_515e0fb155dc_35 e = true ↔ e.sameCase = true ∧ e.common check_515e0fb155dc_35.head = .yes ∧
      (∃ s ∈ check_515e0fb155dc_35.items, matched check_515e0fb155dc_35 e s = true) ∧
      (requiresAll check_515e0fb155dc_35.mode = true → ∀ s ∈ check_515e0fb155dc_35.items, accounted check_515e0fb155dc_35 e s = true) :=
  confirmed_iff check_515e0fb155dc_35 e
set_option maxRecDepth 4096 in
example : tests check_515e0fb155dc_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十一条（节选）　行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等在法定权限范围内，对严重失信主体依照国家有关规定采取下列惩戒措施：（一）限制进入相关市场；（二）限制进入相关行业；（三）限制相关任职资格；（四）限制出境，限制乘坐飞机、乘坐高等级列车和席次，限制购买不动产以及国家相关主管部门规定的高消费；（五）法律、行政法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_515e0fb155dc_41 : Rule :=
  ⟨"行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等在法定权限范围内，对严重失信主体依照国家有关规定采取下列惩戒措施：", .candidate, ["限制进入相关市场", "限制进入相关行业", "限制相关任职资格", "限制出境，限制乘坐飞机、乘坐高等级列车和席次，限制购买不动产以及国家相关主管部门规定的高消费", "法律、行政法规规定的其他措施"]⟩
theorem rule_515e0fb155dc_41 (e : Evidence) :
    confirmed check_515e0fb155dc_41 e = true ↔ e.sameCase = true ∧ e.common check_515e0fb155dc_41.head = .yes ∧
      (∃ s ∈ check_515e0fb155dc_41.items, matched check_515e0fb155dc_41 e s = true) ∧
      (requiresAll check_515e0fb155dc_41.mode = true → ∀ s ∈ check_515e0fb155dc_41.items, accounted check_515e0fb155dc_41 e s = true) :=
  confirmed_iff check_515e0fb155dc_41 e
set_option maxRecDepth 4096 in
example : tests check_515e0fb155dc_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第四十四条（节选）　行政机关、法律法规授权具有管理公共事务职能的组织等应当根据履行职责的需要，在下列工作中查询和使用社会信用信息：（一）安全生产管理、生态环境保护、食品药品监管、国有资产管理；（二）公共资源交易、政策扶持、科研管理；（三）公职人员招录、任用，相关人员的专业技术职称评聘；（四）国家、省、市规定的其他工作事项。
连续编号分项核对·列举事项的分项归属
-/
def check_515e0fb155dc_44 : Rule :=
  ⟨"行政机关、法律法规授权具有管理公共事务职能的组织等应当根据履行职责的需要，在下列工作中查询和使用社会信用信息：", .candidate, ["安全生产管理、生态环境保护、食品药品监管、国有资产管理", "公共资源交易、政策扶持、科研管理", "公职人员招录、任用，相关人员的专业技术职称评聘", "国家、省、市规定的其他工作事项"]⟩
theorem rule_515e0fb155dc_44 (e : Evidence) :
    confirmed check_515e0fb155dc_44 e = true ↔ e.sameCase = true ∧ e.common check_515e0fb155dc_44.head = .yes ∧
      (∃ s ∈ check_515e0fb155dc_44.items, matched check_515e0fb155dc_44 e s = true) ∧
      (requiresAll check_515e0fb155dc_44.mode = true → ∀ s ∈ check_515e0fb155dc_44.items, accounted check_515e0fb155dc_44 e s = true) :=
  confirmed_iff check_515e0fb155dc_44 e
set_option maxRecDepth 4096 in
example : tests check_515e0fb155dc_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第五十二条（节选）　行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等应当履行下列信息安全保障职责：（一）建立信息安全管理和应急处理机制，确定责任人员；（二）建立信息查询制度规范，明确本部门工作人员的查询权限和查询程序，完善查询流量异常管控，建立信息查询日志并长期保存；（三）建立信息管理保密审查制度和责任追究制度；（四）遵守信息安全管理的其他规定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_515e0fb155dc_52 : Rule :=
  ⟨"行政机关、司法机关、法律法规授权具有管理公共事务职能的组织等应当履行下列信息安全保障职责：", .role, ["建立信息安全管理和应急处理机制，确定责任人员", "建立信息查询制度规范，明确本部门工作人员的查询权限和查询程序，完善查询流量异常管控，建立信息查询日志并长期保存", "建立信息管理保密审查制度和责任追究制度", "遵守信息安全管理的其他规定"]⟩
theorem rule_515e0fb155dc_52 (e : Evidence) :
    confirmed check_515e0fb155dc_52 e = true ↔ e.sameCase = true ∧ e.common check_515e0fb155dc_52.head = .yes ∧
      (∃ s ∈ check_515e0fb155dc_52.items, matched check_515e0fb155dc_52 e s = true) ∧
      (requiresAll check_515e0fb155dc_52.mode = true → ∀ s ∈ check_515e0fb155dc_52.items, accounted check_515e0fb155dc_52 e s = true) :=
  confirmed_iff check_515e0fb155dc_52 e
set_option maxRecDepth 4096 in
example : tests check_515e0fb155dc_52 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十一条（节选）　市公安机关交通管理部门可以聘请市民担任道路交通安全监督员，并组织其开展下列活动：（一）对道路交通安全执法活动进行监督；（二）对道路交通安全法律、法规的实施情况进行评议；（三）对改进道路交通安全执法工作提出意见和建议。
连续编号分项核对·列举事项的分项归属
-/
def check_e3b6f3942ad4_61 : Rule :=
  ⟨"市公安机关交通管理部门可以聘请市民担任道路交通安全监督员，并组织其开展下列活动：", .candidate, ["对道路交通安全执法活动进行监督", "对道路交通安全法律、法规的实施情况进行评议", "对改进道路交通安全执法工作提出意见和建议"]⟩
theorem rule_e3b6f3942ad4_61 (e : Evidence) :
    confirmed check_e3b6f3942ad4_61 e = true ↔ e.sameCase = true ∧ e.common check_e3b6f3942ad4_61.head = .yes ∧
      (∃ s ∈ check_e3b6f3942ad4_61.items, matched check_e3b6f3942ad4_61 e s = true) ∧
      (requiresAll check_e3b6f3942ad4_61.mode = true → ∀ s ∈ check_e3b6f3942ad4_61.items, accounted check_e3b6f3942ad4_61 e s = true) :=
  confirmed_iff check_e3b6f3942ad4_61 e
set_option maxRecDepth 4096 in
example : tests check_e3b6f3942ad4_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十三条（节选）　现场教育可以通过下列方式进行：（一）学习道路交通安全法律、法规和有关宣传资料；（二）参与道路交通安全宣传；（三）参与维护道路交通秩序；（四）其他道路交通安全教育方式。
连续编号分项核对·列举事项的分项归属
-/
def check_e3b6f3942ad4_63 : Rule :=
  ⟨"现场教育可以通过下列方式进行：", .candidate, ["学习道路交通安全法律、法规和有关宣传资料", "参与道路交通安全宣传", "参与维护道路交通秩序", "其他道路交通安全教育方式"]⟩
theorem rule_e3b6f3942ad4_63 (e : Evidence) :
    confirmed check_e3b6f3942ad4_63 e = true ↔ e.sameCase = true ∧ e.common check_e3b6f3942ad4_63.head = .yes ∧
      (∃ s ∈ check_e3b6f3942ad4_63.items, matched check_e3b6f3942ad4_63 e s = true) ∧
      (requiresAll check_e3b6f3942ad4_63.mode = true → ∀ s ∈ check_e3b6f3942ad4_63.items, accounted check_e3b6f3942ad4_63 e s = true) :=
  confirmed_iff check_e3b6f3942ad4_63 e
set_option maxRecDepth 4096 in
example : tests check_e3b6f3942ad4_63 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第三十条（节选）　市、沿江各区人民政府和江北新区管理机构应当采取下列措施，防治长江岸线水环境污染：（一）统筹城乡污水集中处理设施及配套管网建设并保障其正常运行；（二）组织对本行政区域的入江排污口开展排查整治；（三）加强对固体废物非法转移和倾倒的联防联控；（四）对地下水重点污染源及周边地下水环境风险隐患开展调查评估并采取风险防范和整治措施；（五）法律、法规规定的其他措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_44474dc3f795_30 : Rule :=
  ⟨"市、沿江各区人民政府和江北新区管理机构应当采取下列措施，防治长江岸线水环境污染：", .duty, ["统筹城乡污水集中处理设施及配套管网建设并保障其正常运行", "组织对本行政区域的入江排污口开展排查整治", "加强对固体废物非法转移和倾倒的联防联控", "对地下水重点污染源及周边地下水环境风险隐患开展调查评估并采取风险防范和整治措施", "法律、法规规定的其他措施"]⟩
theorem rule_44474dc3f795_30 (e : Evidence) :
    confirmed check_44474dc3f795_30 e = true ↔ e.sameCase = true ∧ e.common check_44474dc3f795_30.head = .yes ∧
      (∃ s ∈ check_44474dc3f795_30.items, matched check_44474dc3f795_30 e s = true) ∧
      (requiresAll check_44474dc3f795_30.mode = true → ∀ s ∈ check_44474dc3f795_30.items, accounted check_44474dc3f795_30 e s = true) :=
  confirmed_iff check_44474dc3f795_30 e
set_option maxRecDepth 4096 in
example : tests check_44474dc3f795_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第八条（节选）　指导委员会应当开展下列工作：（一）分析研究职务犯罪发生的原因、规律和趋势，制定预防对策和措施；（二）制定预防职务犯罪工作计划、重大预防工作方案，并监督实施；（三）通报或者公布单位预防职务犯罪工作开展情况；（四）总结推广工作经验，建议对控告、检举有功人员依照有关规定给予奖励，建议对违反本条例规定的单位和个人给予处分和追究责任；（五）帮助与指导非国有公司、非国有控股公司、非国有企业事业单位、社会团体开展预防贿赂、职务侵占及挪用资金等犯罪的工作；（六）研究处理预防职务犯罪工作中的其他有关问题。
连续编号分项核对·列举事项的分项归属
-/
def check_05ec6cf29c2d_8 : Rule :=
  ⟨"指导委员会应当开展下列工作：", .candidate, ["分析研究职务犯罪发生的原因、规律和趋势，制定预防对策和措施", "制定预防职务犯罪工作计划、重大预防工作方案，并监督实施", "通报或者公布单位预防职务犯罪工作开展情况", "总结推广工作经验，建议对控告、检举有功人员依照有关规定给予奖励，建议对违反本条例规定的单位和个人给予处分和追究责任", "帮助与指导非国有公司、非国有控股公司、非国有企业事业单位、社会团体开展预防贿赂、职务侵占及挪用资金等犯罪的工作", "研究处理预防职务犯罪工作中的其他有关问题"]⟩
theorem rule_05ec6cf29c2d_8 (e : Evidence) :
    confirmed check_05ec6cf29c2d_8 e = true ↔ e.sameCase = true ∧ e.common check_05ec6cf29c2d_8.head = .yes ∧
      (∃ s ∈ check_05ec6cf29c2d_8.items, matched check_05ec6cf29c2d_8 e s = true) ∧
      (requiresAll check_05ec6cf29c2d_8.mode = true → ∀ s ∈ check_05ec6cf29c2d_8.items, accounted check_05ec6cf29c2d_8 e s = true) :=
  confirmed_iff check_05ec6cf29c2d_8 e
set_option maxRecDepth 4096 in
example : tests check_05ec6cf29c2d_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
