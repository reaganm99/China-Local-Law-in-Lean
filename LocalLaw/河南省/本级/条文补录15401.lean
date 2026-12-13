import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十九条（节选）　相关单位和个人在法定职权范围内对改革创新过程中未能实现预期目标或者出现失误，但符合下列条件的，应当免除相关责任：（一）符合国家和本省确定的改革方向；（二）未违反法律、法规禁止性规定；（三）决策程序符合法律、法规规定；（四）勤勉尽责、未牟取私利。
连续编号分项核对·列举事项的分项归属
-/
def check_47349151b751_59 : Rule :=
  ⟨"相关单位和个人在法定职权范围内对改革创新过程中未能实现预期目标或者出现失误，但符合下列条件的，应当免除相关责任：", .candidate, ["符合国家和本省确定的改革方向", "未违反法律、法规禁止性规定", "决策程序符合法律、法规规定", "勤勉尽责、未牟取私利"]⟩
theorem rule_47349151b751_59 (e : Evidence) :
    confirmed check_47349151b751_59 e = true ↔ e.sameCase = true ∧ e.common check_47349151b751_59.head = .yes ∧
      (∃ s ∈ check_47349151b751_59.items, matched check_47349151b751_59 e s = true) ∧
      (requiresAll check_47349151b751_59.mode = true → ∀ s ∈ check_47349151b751_59.items, accounted check_47349151b751_59 e s = true) :=
  confirmed_iff check_47349151b751_59 e
set_option maxRecDepth 4096 in
example : tests check_47349151b751_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第二十九条（节选）　举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：（一）未依照《集会游行示威法》和本办法规定申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
连续编号分项核对·择一事由的触发
-/
def check_8fdd60fcc0de_29 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，人民警察应当予以制止：", .reason, ["未依照《集会游行示威法》和本办法规定申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_8fdd60fcc0de_29 (e : Evidence) :
    confirmed check_8fdd60fcc0de_29 e = true ↔ e.sameCase = true ∧ e.common check_8fdd60fcc0de_29.head = .yes ∧
      (∃ s ∈ check_8fdd60fcc0de_29.items, matched check_8fdd60fcc0de_29 e s = true) ∧
      (requiresAll check_8fdd60fcc0de_29.mode = true → ∀ s ∈ check_8fdd60fcc0de_29.items, accounted check_8fdd60fcc0de_29 e s = true) :=
  confirmed_iff check_8fdd60fcc0de_29 e
set_option maxRecDepth 4096 in
example : tests check_8fdd60fcc0de_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第六条（节选）　下列重大事项，应当向省人大常委会报告，省人大常委会审查或者审议后可以提出审查、审议意见和建议，必要时也可以作出决议、决定：（一）国民经济和社会发展计划执行情况；（二）预算执行情况；（三）预算执行和其他财政收支的审计情况及审计查出问题的整改情况；（四）国民经济和社会发展五年规划纲要实施的中期评估情况；（五）教育、科学、文化、卫生、人口、生态环境保护和自然资源、社会建设、农业农村、民政、民族等方面的重大事项；（六）物价、就业、医保、养老、收入分配、食品安全、社会保障等涉及群众切身利益的重大事项；（七）城乡建设、重点民生工程等重大项目；（八）有国家或者省级财政资金、政府融资等投资的，并对经济和社会发展有重大影响的建设项目的立项及其实施情况；（九）国有资产管理情况；（十）政府债务管理情况；（十一）国土空间规划及其实施情况；（十二）省级以上历史文化名城、文物保护单位、风景名胜区和自然保护区的保护情况；（十三）环境状况和环境保护目标完成情况；（十四）重要河流、湖泊、水库的污染防治规划和生态环境保护规划的执行情况；（十五）重大自然灾害、重大事故灾难、重大公共卫生事件、重大社会安全事件等突发事件和社会反映强烈、影响巨大、损害严重的重大事件及其处理情况；（十六）省人大常委会组织的视察、执法检查、代表评议和受理来信来访中发现的重大违法案件的处理情况；（十七）由省人民代表大会选举和省人大常委会任命的国家机关工作人员重大违法犯罪案件的处理情况；（十八）同外国地方政府建立友好关系；（十九）法律、法规规定应当向省人大常委会报告和省人大常委会认为需要报告的其他重大事项。
连续编号分项核对·列举事项的分项归属
-/
def check_3f32698cdd79_6 : Rule :=
  ⟨"下列重大事项，应当向省人大常委会报告，省人大常委会审查或者审议后可以提出审查、审议意见和建议，必要时也可以作出决议、决定：", .candidate, ["国民经济和社会发展计划执行情况", "预算执行情况", "预算执行和其他财政收支的审计情况及审计查出问题的整改情况", "国民经济和社会发展五年规划纲要实施的中期评估情况", "教育、科学、文化、卫生、人口、生态环境保护和自然资源、社会建设、农业农村、民政、民族等方面的重大事项", "物价、就业、医保、养老、收入分配、食品安全、社会保障等涉及群众切身利益的重大事项", "城乡建设、重点民生工程等重大项目", "有国家或者省级财政资金、政府融资等投资的，并对经济和社会发展有重大影响的建设项目的立项及其实施情况", "国有资产管理情况", "政府债务管理情况", "国土空间规划及其实施情况", "省级以上历史文化名城、文物保护单位、风景名胜区和自然保护区的保护情况", "环境状况和环境保护目标完成情况", "重要河流、湖泊、水库的污染防治规划和生态环境保护规划的执行情况", "重大自然灾害、重大事故灾难、重大公共卫生事件、重大社会安全事件等突发事件和社会反映强烈、影响巨大、损害严重的重大事件及其处理情况", "省人大常委会组织的视察、执法检查、代表评议和受理来信来访中发现的重大违法案件的处理情况", "由省人民代表大会选举和省人大常委会任命的国家机关工作人员重大违法犯罪案件的处理情况", "同外国地方政府建立友好关系", "法律、法规规定应当向省人大常委会报告和省人大常委会认为需要报告的其他重大事项"]⟩
theorem rule_3f32698cdd79_6 (e : Evidence) :
    confirmed check_3f32698cdd79_6 e = true ↔ e.sameCase = true ∧ e.common check_3f32698cdd79_6.head = .yes ∧
      (∃ s ∈ check_3f32698cdd79_6.items, matched check_3f32698cdd79_6 e s = true) ∧
      (requiresAll check_3f32698cdd79_6.mode = true → ∀ s ∈ check_3f32698cdd79_6.items, accounted check_3f32698cdd79_6 e s = true) :=
  confirmed_iff check_3f32698cdd79_6 e
set_option maxRecDepth 4096 in
example : tests check_3f32698cdd79_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十条（节选）　集体企业的职工（代表）大会依法行使下列职权：（一）审议通过企业发展规划、年度计划、基本建设方案、重大技术改造方案、财务预决算报告、集体合同草案、劳动合同方案、企业改制方案、经营责任制方案、职工培训方案、安全生产、劳动保护措施、职业病防治、企业负责人廉洁自律以及经济责任审计结果等情况的报告；（二）选举、罢免参加平等协商的职工代表；评选推荐劳动模范；（三）制定职工奖惩办法和其他重要规章制度；（四）审议决定企业职工工资形式，工资调整、奖金分配方案及其他有关职工生活福利的重大事项；（五）对住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳情况进行监督；（六）法律、法规和企业章程规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_f0fc8ef0cdff_10 : Rule :=
  ⟨"集体企业的职工（代表）大会依法行使下列职权：", .candidate, ["审议通过企业发展规划、年度计划、基本建设方案、重大技术改造方案、财务预决算报告、集体合同草案、劳动合同方案、企业改制方案、经营责任制方案、职工培训方案、安全生产、劳动保护措施、职业病防治、企业负责人廉洁自律以及经济责任审计结果等情况的报告", "选举、罢免参加平等协商的职工代表；评选推荐劳动模范", "制定职工奖惩办法和其他重要规章制度", "审议决定企业职工工资形式，工资调整、奖金分配方案及其他有关职工生活福利的重大事项", "对住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳情况进行监督", "法律、法规和企业章程规定的其他职权"]⟩
theorem rule_f0fc8ef0cdff_10 (e : Evidence) :
    confirmed check_f0fc8ef0cdff_10 e = true ↔ e.sameCase = true ∧ e.common check_f0fc8ef0cdff_10.head = .yes ∧
      (∃ s ∈ check_f0fc8ef0cdff_10.items, matched check_f0fc8ef0cdff_10 e s = true) ∧
      (requiresAll check_f0fc8ef0cdff_10.mode = true → ∀ s ∈ check_f0fc8ef0cdff_10.items, accounted check_f0fc8ef0cdff_10 e s = true) :=
  confirmed_iff check_f0fc8ef0cdff_10 e
set_option maxRecDepth 4096 in
example : tests check_f0fc8ef0cdff_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第十一条（节选）　非公有制企业职工（代表）大会依法行使下列职权：（一）听取企业经营情况报告，提出意见和建议；（二）审议通过集体合同草案，对工资分配、劳动条件、安全卫生、职工培训、工作时间和休息休假制度等涉及职工切身利益的重大事项进行讨论并作出决议，由职工代表与企业进行平等协商，签订集体合同；听取企业集体合同和劳动合同签订履行情况的报告，提出意见和建议；（三）对住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳以及企业安全生产、劳动保护、职业病防治等情况实施监督；（四）选举、罢免职工董事、职工监事和参加平等协商的职工代表，评选推荐劳动模范；（五）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f0fc8ef0cdff_11 : Rule :=
  ⟨"非公有制企业职工（代表）大会依法行使下列职权：", .candidate, ["听取企业经营情况报告，提出意见和建议", "审议通过集体合同草案，对工资分配、劳动条件、安全卫生、职工培训、工作时间和休息休假制度等涉及职工切身利益的重大事项进行讨论并作出决议，由职工代表与企业进行平等协商，签订集体合同；听取企业集体合同和劳动合同签订履行情况的报告，提出意见和建议", "对住房公积金和职工养老、失业、工伤、医疗、生育等社会保险费的缴纳以及企业安全生产、劳动保护、职业病防治等情况实施监督", "选举、罢免职工董事、职工监事和参加平等协商的职工代表，评选推荐劳动模范", "法律、法规规定的其他事项"]⟩
theorem rule_f0fc8ef0cdff_11 (e : Evidence) :
    confirmed check_f0fc8ef0cdff_11 e = true ↔ e.sameCase = true ∧ e.common check_f0fc8ef0cdff_11.head = .yes ∧
      (∃ s ∈ check_f0fc8ef0cdff_11.items, matched check_f0fc8ef0cdff_11 e s = true) ∧
      (requiresAll check_f0fc8ef0cdff_11.mode = true → ∀ s ∈ check_f0fc8ef0cdff_11.items, accounted check_f0fc8ef0cdff_11 e s = true) :=
  confirmed_iff check_f0fc8ef0cdff_11 e
set_option maxRecDepth 4096 in
example : tests check_f0fc8ef0cdff_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第九十七条（节选）　各级人民政府及有关部门、监察委员会、人民法院、人民检察院的工作人员违反本条例规定，对营商环境造成不良影响的，视情节轻重，由相关部门根据职责权限采取下列一种或者几种方式督促整改：（一）责令改正；（二）公开道歉；（三）通报批评；（四）取消或者收回奖励、荣誉；（五）暂扣、收缴执法证件，取消执法资格，调离执法岗位；（六）停职检查。
连续编号分项核对·列举事项的分项归属
-/
def check_691b26ad3739_97 : Rule :=
  ⟨"各级人民政府及有关部门、监察委员会、人民法院、人民检察院的工作人员违反本条例规定，对营商环境造成不良影响的，视情节轻重，由相关部门根据职责权限采取下列一种或者几种方式督促整改：", .candidate, ["责令改正", "公开道歉", "通报批评", "取消或者收回奖励、荣誉", "暂扣、收缴执法证件，取消执法资格，调离执法岗位", "停职检查"]⟩
theorem rule_691b26ad3739_97 (e : Evidence) :
    confirmed check_691b26ad3739_97 e = true ↔ e.sameCase = true ∧ e.common check_691b26ad3739_97.head = .yes ∧
      (∃ s ∈ check_691b26ad3739_97.items, matched check_691b26ad3739_97 e s = true) ∧
      (requiresAll check_691b26ad3739_97.mode = true → ∀ s ∈ check_691b26ad3739_97.items, accounted check_691b26ad3739_97 e s = true) :=
  confirmed_iff check_691b26ad3739_97 e
set_option maxRecDepth 4096 in
example : tests check_691b26ad3739_97 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第十一条（节选）　对下列科技成果转化项目应当通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以支持：（一）能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的新产业的；（二）能够显著提高国家安全能力和公共安全水平的；（三）能够改善民生和提高公共健康水平的；（四）能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的；（五）能够促进现代农业或者农村经济发展的；（六）能够加快民族地区、边远地区、贫困地区社会经济发展的。
连续编号分项核对·列举事项的分项归属
-/
def check_42ea0b1b1720_11 : Rule :=
  ⟨"对下列科技成果转化项目应当通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式予以支持：", .candidate, ["能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的新产业的", "能够显著提高国家安全能力和公共安全水平的", "能够改善民生和提高公共健康水平的", "能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的", "能够促进现代农业或者农村经济发展的", "能够加快民族地区、边远地区、贫困地区社会经济发展的"]⟩
theorem rule_42ea0b1b1720_11 (e : Evidence) :
    confirmed check_42ea0b1b1720_11 e = true ↔ e.sameCase = true ∧ e.common check_42ea0b1b1720_11.head = .yes ∧
      (∃ s ∈ check_42ea0b1b1720_11.items, matched check_42ea0b1b1720_11 e s = true) ∧
      (requiresAll check_42ea0b1b1720_11.mode = true → ∀ s ∈ check_42ea0b1b1720_11.items, accounted check_42ea0b1b1720_11 e s = true) :=
  confirmed_iff check_42ea0b1b1720_11 e
set_option maxRecDepth 4096 in
example : tests check_42ea0b1b1720_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第二条（节选）　本条例适用于本省行政区域内的下列公共场所的治安管理：（一）文化、娱乐、体育场所；（二）饮食及其他服务场所；（三）游览、集贸、劳务场所；（四）车站、码头、机场和车辆集中停放场所；（五）临时举办的大型商贸、文化、娱乐、体育、重大节庆等活动场所；（六）其他依法应当进行治安管理的公共场所。
连续编号分项核对·列举事项的分项归属
-/
def check_3cac3d42e318_2 : Rule :=
  ⟨"本条例适用于本省行政区域内的下列公共场所的治安管理：", .candidate, ["文化、娱乐、体育场所", "饮食及其他服务场所", "游览、集贸、劳务场所", "车站、码头、机场和车辆集中停放场所", "临时举办的大型商贸、文化、娱乐、体育、重大节庆等活动场所", "其他依法应当进行治安管理的公共场所"]⟩
theorem rule_3cac3d42e318_2 (e : Evidence) :
    confirmed check_3cac3d42e318_2 e = true ↔ e.sameCase = true ∧ e.common check_3cac3d42e318_2.head = .yes ∧
      (∃ s ∈ check_3cac3d42e318_2.items, matched check_3cac3d42e318_2 e s = true) ∧
      (requiresAll check_3cac3d42e318_2.mode = true → ∀ s ∈ check_3cac3d42e318_2.items, accounted check_3cac3d42e318_2 e s = true) :=
  confirmed_iff check_3cac3d42e318_2 e
set_option maxRecDepth 4096 in
example : tests check_3cac3d42e318_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十二条（节选）　公路建设资金可采取下列方式筹集：（一）各级人民政府财政拨款；（二）国内外金融机构或外国政府的贷款、赠款；（三）国内外企业或其他组织、个人的投资、捐款；（四）国家和省人民政府批准的其他筹集资金方式。
连续编号分项核对·列举事项的分项归属
-/
def check_23b4da955db5_12 : Rule :=
  ⟨"公路建设资金可采取下列方式筹集：", .candidate, ["各级人民政府财政拨款", "国内外金融机构或外国政府的贷款、赠款", "国内外企业或其他组织、个人的投资、捐款", "国家和省人民政府批准的其他筹集资金方式"]⟩
theorem rule_23b4da955db5_12 (e : Evidence) :
    confirmed check_23b4da955db5_12 e = true ↔ e.sameCase = true ∧ e.common check_23b4da955db5_12.head = .yes ∧
      (∃ s ∈ check_23b4da955db5_12.items, matched check_23b4da955db5_12 e s = true) ∧
      (requiresAll check_23b4da955db5_12.mode = true → ∀ s ∈ check_23b4da955db5_12.items, accounted check_23b4da955db5_12 e s = true) :=
  confirmed_iff check_23b4da955db5_12 e
set_option maxRecDepth 4096 in
example : tests check_23b4da955db5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十八条（节选）　县级人民政府负责组织实施下列居家社区养老服务工作：（一）按照养老服务设施规划，建设居家社区养老服务设施；（二）支持机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务；（三）落实政府购买服务、经费补贴等扶持政策措施；（四）支持设立家庭养老床位，由专业养老服务组织以及其他组织和个人提供上门照护服务；（五）鼓励农村集体经济组织和个人利用有效资源开展养老服务；（六）组织、指导乡镇人民政府、街道办事处以及机关、企业事业单位、社会组织和个人参与居家社区养老服务。
连续编号分项核对·列举事项的分项归属
-/
def check_6c7ad6bbc85f_28 : Rule :=
  ⟨"县级人民政府负责组织实施下列居家社区养老服务工作：", .candidate, ["按照养老服务设施规划，建设居家社区养老服务设施", "支持机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务", "落实政府购买服务、经费补贴等扶持政策措施", "支持设立家庭养老床位，由专业养老服务组织以及其他组织和个人提供上门照护服务", "鼓励农村集体经济组织和个人利用有效资源开展养老服务", "组织、指导乡镇人民政府、街道办事处以及机关、企业事业单位、社会组织和个人参与居家社区养老服务"]⟩
theorem rule_6c7ad6bbc85f_28 (e : Evidence) :
    confirmed check_6c7ad6bbc85f_28 e = true ↔ e.sameCase = true ∧ e.common check_6c7ad6bbc85f_28.head = .yes ∧
      (∃ s ∈ check_6c7ad6bbc85f_28.items, matched check_6c7ad6bbc85f_28 e s = true) ∧
      (requiresAll check_6c7ad6bbc85f_28.mode = true → ∀ s ∈ check_6c7ad6bbc85f_28.items, accounted check_6c7ad6bbc85f_28 e s = true) :=
  confirmed_iff check_6c7ad6bbc85f_28 e
set_option maxRecDepth 4096 in
example : tests check_6c7ad6bbc85f_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第十二条（节选）　各级人民政府和有关部门应当落实军人礼遇仪式制度，举行下列仪式：（一）公民入伍仪式；（二）烈士送迎、安葬和悼念仪式；（三）国家和本省规定的其他军人礼遇仪式。
连续编号分项核对·列举事项的分项归属
-/
def check_8de74ae6bae2_12 : Rule :=
  ⟨"各级人民政府和有关部门应当落实军人礼遇仪式制度，举行下列仪式：", .candidate, ["公民入伍仪式", "烈士送迎、安葬和悼念仪式", "国家和本省规定的其他军人礼遇仪式"]⟩
theorem rule_8de74ae6bae2_12 (e : Evidence) :
    confirmed check_8de74ae6bae2_12 e = true ↔ e.sameCase = true ∧ e.common check_8de74ae6bae2_12.head = .yes ∧
      (∃ s ∈ check_8de74ae6bae2_12.items, matched check_8de74ae6bae2_12 e s = true) ∧
      (requiresAll check_8de74ae6bae2_12.mode = true → ∀ s ∈ check_8de74ae6bae2_12.items, accounted check_8de74ae6bae2_12 e s = true) :=
  confirmed_iff check_8de74ae6bae2_12 e
set_option maxRecDepth 4096 in
example : tests check_8de74ae6bae2_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第九条（节选）　公用企业或者其他依法具有独占地位的经营者，不得采取下列限制竞争的行为：（一）限定用户、消费者只能购买、使用其附带提供的或其指定的经营者生产、经销的商品；限制用户、消费者购买、使用其他经营者符合国家或行业标准的同类商品；（二）强制用户、消费者购买其提供的不必要的商品及配件；（三）以检验商品质量、性能为借口，阻碍用户、消费者购买、使用其他经营者符合国家或行业标准的其他商品；（四）对抵制其限制竞争行为的用户、消费者，拒绝、中断或削减供应相关商品或滥收费用；（五）其他限制竞争行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_3f887d66067d_9 : Rule :=
  ⟨"公用企业或者其他依法具有独占地位的经营者，不得采取下列限制竞争的行为：", .prohibited, ["限定用户、消费者只能购买、使用其附带提供的或其指定的经营者生产、经销的商品；限制用户、消费者购买、使用其他经营者符合国家或行业标准的同类商品", "强制用户、消费者购买其提供的不必要的商品及配件", "以检验商品质量、性能为借口，阻碍用户、消费者购买、使用其他经营者符合国家或行业标准的其他商品", "对抵制其限制竞争行为的用户、消费者，拒绝、中断或削减供应相关商品或滥收费用", "其他限制竞争行为"]⟩
theorem rule_3f887d66067d_9 (e : Evidence) :
    confirmed check_3f887d66067d_9 e = true ↔ e.sameCase = true ∧ e.common check_3f887d66067d_9.head = .yes ∧
      (∃ s ∈ check_3f887d66067d_9.items, matched check_3f887d66067d_9 e s = true) ∧
      (requiresAll check_3f887d66067d_9.mode = true → ∀ s ∈ check_3f887d66067d_9.items, accounted check_3f887d66067d_9 e s = true) :=
  confirmed_iff check_3f887d66067d_9 e
set_option maxRecDepth 4096 in
example : tests check_3f887d66067d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第十七条（节选）　对规范性文件进行审查，应当重点审查是否存在下列情形：（一）与党中央重大决策部署不相符或者与国家重大改革方向不一致；（二）同法律、法规相抵触；（三）超越法定权限，减损公民、法人和其他组织权利或者增加其义务；（四）同上级或者本级人民代表大会及其常务委员会的决议、决定相抵触；（五）违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变；（六）违反法定程序；（七）违背社会主义核心价值观和公序良俗；（八）采取的措施与其目的不符合比例原则；（九）因现实情况发生重大变化不宜继续施行；（十）其他应当重点审查的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_d76a9909748f_17 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查是否存在下列情形：", .candidate, ["与党中央重大决策部署不相符或者与国家重大改革方向不一致", "同法律、法规相抵触", "超越法定权限，减损公民、法人和其他组织权利或者增加其义务", "同上级或者本级人民代表大会及其常务委员会的决议、决定相抵触", "违法设定行政许可、行政处罚、行政强制，或者对法律法规设定的行政许可、行政处罚、行政强制违法作出调整和改变", "违反法定程序", "违背社会主义核心价值观和公序良俗", "采取的措施与其目的不符合比例原则", "因现实情况发生重大变化不宜继续施行", "其他应当重点审查的情形"]⟩
theorem rule_d76a9909748f_17 (e : Evidence) :
    confirmed check_d76a9909748f_17 e = true ↔ e.sameCase = true ∧ e.common check_d76a9909748f_17.head = .yes ∧
      (∃ s ∈ check_d76a9909748f_17.items, matched check_d76a9909748f_17 e s = true) ∧
      (requiresAll check_d76a9909748f_17.mode = true → ∀ s ∈ check_d76a9909748f_17.items, accounted check_d76a9909748f_17 e s = true) :=
  confirmed_iff check_d76a9909748f_17 e
set_option maxRecDepth 4096 in
example : tests check_d76a9909748f_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第七条（节选）　国家安全机关对涉及国家安全事项的建设项目审查后，按照下列规定办理：（一）建设项目符合国家安全要求的，出具批准建设的审批意见书；建设项目不符合国家安全要求的，出具不予批准建设的审批意见书并说明理由；（二）建设项目存在影响国家安全隐患，通过采取技术保卫措施可以消除的，国家安全机关应当提出技术保卫要求。
连续编号分项核对·列举事项的分项归属
-/
def check_5dacc0773899_7 : Rule :=
  ⟨"国家安全机关对涉及国家安全事项的建设项目审查后，按照下列规定办理：", .candidate, ["建设项目符合国家安全要求的，出具批准建设的审批意见书；建设项目不符合国家安全要求的，出具不予批准建设的审批意见书并说明理由", "建设项目存在影响国家安全隐患，通过采取技术保卫措施可以消除的，国家安全机关应当提出技术保卫要求"]⟩
theorem rule_5dacc0773899_7 (e : Evidence) :
    confirmed check_5dacc0773899_7 e = true ↔ e.sameCase = true ∧ e.common check_5dacc0773899_7.head = .yes ∧
      (∃ s ∈ check_5dacc0773899_7.items, matched check_5dacc0773899_7 e s = true) ∧
      (requiresAll check_5dacc0773899_7.mode = true → ∀ s ∈ check_5dacc0773899_7.items, accounted check_5dacc0773899_7 e s = true) :=
  confirmed_iff check_5dacc0773899_7 e
set_option maxRecDepth 4096 in
example : tests check_5dacc0773899_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第十三条（节选）　省土地管理部门管辖下列土地违法案件：（一）省辖市人民政府超越批准权限非法批准占用土地或非法改变基本农田用途的；（二）跨省辖市行政区域的；（三）在全省范围内有重大影响的；（四）上级交办的。
连续编号分项核对·列举事项的分项归属
-/
def check_da4667a964d0_13 : Rule :=
  ⟨"省土地管理部门管辖下列土地违法案件：", .candidate, ["省辖市人民政府超越批准权限非法批准占用土地或非法改变基本农田用途的", "跨省辖市行政区域的", "在全省范围内有重大影响的", "上级交办的"]⟩
theorem rule_da4667a964d0_13 (e : Evidence) :
    confirmed check_da4667a964d0_13 e = true ↔ e.sameCase = true ∧ e.common check_da4667a964d0_13.head = .yes ∧
      (∃ s ∈ check_da4667a964d0_13.items, matched check_da4667a964d0_13 e s = true) ∧
      (requiresAll check_da4667a964d0_13.mode = true → ∀ s ∈ check_da4667a964d0_13.items, accounted check_da4667a964d0_13 e s = true) :=
  confirmed_iff check_da4667a964d0_13 e
set_option maxRecDepth 4096 in
example : tests check_da4667a964d0_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第十四条（节选）　省辖市土地管理部门管辖本行政区域内的下列土地违法案件：（一）县级人民政府超越批准权限非法批准占用土地或非法改变基本农田用途的；（二）跨县（市、区）行政区域的；（三）在本行政区域内有重大影响的；（四）上级交办的。
连续编号分项核对·列举事项的分项归属
-/
def check_da4667a964d0_14 : Rule :=
  ⟨"省辖市土地管理部门管辖本行政区域内的下列土地违法案件：", .candidate, ["县级人民政府超越批准权限非法批准占用土地或非法改变基本农田用途的", "跨县（市、区）行政区域的", "在本行政区域内有重大影响的", "上级交办的"]⟩
theorem rule_da4667a964d0_14 (e : Evidence) :
    confirmed check_da4667a964d0_14 e = true ↔ e.sameCase = true ∧ e.common check_da4667a964d0_14.head = .yes ∧
      (∃ s ∈ check_da4667a964d0_14.items, matched check_da4667a964d0_14 e s = true) ∧
      (requiresAll check_da4667a964d0_14.mode = true → ∀ s ∈ check_da4667a964d0_14.items, accounted check_da4667a964d0_14 e s = true) :=
  confirmed_iff check_da4667a964d0_14 e
set_option maxRecDepth 4096 in
example : tests check_da4667a964d0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十五条（节选）　下列事项除应当由省人民代表大会制定地方性法规的以外，常务委员会可以制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本省实际情况作出具体规定的；（二）属于地方性事务需要作出规定的；（三）除《中华人民共和国立法法》第十一条规定只能制定法律的事项外，国家尚未制定法律、行政法规的；（四）全国人民代表大会及其常务委员会授权地方作出规定的；（五）省人民代表大会授权常务委员会作出规定的；（六）法律规定由常务委员会作出规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8f72b9c1c125_35 : Rule :=
  ⟨"下列事项除应当由省人民代表大会制定地方性法规的以外，常务委员会可以制定地方性法规：", .candidate, ["为执行法律、行政法规的规定，需要根据本省实际情况作出具体规定的", "属于地方性事务需要作出规定的", "除《中华人民共和国立法法》第十一条规定只能制定法律的事项外，国家尚未制定法律、行政法规的", "全国人民代表大会及其常务委员会授权地方作出规定的", "省人民代表大会授权常务委员会作出规定的", "法律规定由常务委员会作出规定的其他事项"]⟩
theorem rule_8f72b9c1c125_35 (e : Evidence) :
    confirmed check_8f72b9c1c125_35 e = true ↔ e.sameCase = true ∧ e.common check_8f72b9c1c125_35.head = .yes ∧
      (∃ s ∈ check_8f72b9c1c125_35.items, matched check_8f72b9c1c125_35 e s = true) ∧
      (requiresAll check_8f72b9c1c125_35.mode = true → ∀ s ∈ check_8f72b9c1c125_35.items, accounted check_8f72b9c1c125_35 e s = true) :=
  confirmed_iff check_8f72b9c1c125_35 e
set_option maxRecDepth 4096 in
example : tests check_8f72b9c1c125_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十一条（节选）　下列地质遗迹应当予以保护：（一）对追溯地质历史具有重大科学研究价值的各类地质剖面和构造形迹；（二）对地球演化或生物进化具有重要科学研究价值的化石及其产地；（三）具有重大科学研究或观赏价值的岩溶、花岗岩奇峰、石英砂岩峰林等奇特地质景观；（四）具有特殊学科研究和观赏价值的岩石、矿物、宝玉石及其典型产地；（五）有独特医疗、保健作用或者科学研究价值的温泉、矿泉以及有特殊地质意义的瀑布、奇泉；（六）具有科学研究意义的典型地裂缝、地面塌陷、崩塌、滑坡、泥石流等地质灾害遗迹；（七）需要保护的其他地质遗迹。
连续编号分项核对·列举事项的分项归属
-/
def check_c9dd69faef50_31 : Rule :=
  ⟨"下列地质遗迹应当予以保护：", .candidate, ["对追溯地质历史具有重大科学研究价值的各类地质剖面和构造形迹", "对地球演化或生物进化具有重要科学研究价值的化石及其产地", "具有重大科学研究或观赏价值的岩溶、花岗岩奇峰、石英砂岩峰林等奇特地质景观", "具有特殊学科研究和观赏价值的岩石、矿物、宝玉石及其典型产地", "有独特医疗、保健作用或者科学研究价值的温泉、矿泉以及有特殊地质意义的瀑布、奇泉", "具有科学研究意义的典型地裂缝、地面塌陷、崩塌、滑坡、泥石流等地质灾害遗迹", "需要保护的其他地质遗迹"]⟩
theorem rule_c9dd69faef50_31 (e : Evidence) :
    confirmed check_c9dd69faef50_31 e = true ↔ e.sameCase = true ∧ e.common check_c9dd69faef50_31.head = .yes ∧
      (∃ s ∈ check_c9dd69faef50_31.items, matched check_c9dd69faef50_31 e s = true) ∧
      (requiresAll check_c9dd69faef50_31.mode = true → ∀ s ∈ check_c9dd69faef50_31.items, accounted check_c9dd69faef50_31 e s = true) :=
  confirmed_iff check_c9dd69faef50_31 e
set_option maxRecDepth 4096 in
example : tests check_c9dd69faef50_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第十五条（节选）　土地使用权出让最高年限按下列用途确定：（一）居住用地七十年；（二）工业、教育、科技、文化、卫生、体育用地五十年；（三）商业、旅游、娱乐用地四十年；（四）综合用地或其他用地五十年。
连续编号分项核对·列举事项的分项归属
-/
def check_169e13b00238_15 : Rule :=
  ⟨"土地使用权出让最高年限按下列用途确定：", .candidate, ["居住用地七十年", "工业、教育、科技、文化、卫生、体育用地五十年", "商业、旅游、娱乐用地四十年", "综合用地或其他用地五十年"]⟩
theorem rule_169e13b00238_15 (e : Evidence) :
    confirmed check_169e13b00238_15 e = true ↔ e.sameCase = true ∧ e.common check_169e13b00238_15.head = .yes ∧
      (∃ s ∈ check_169e13b00238_15.items, matched check_169e13b00238_15 e s = true) ∧
      (requiresAll check_169e13b00238_15.mode = true → ∀ s ∈ check_169e13b00238_15.items, accounted check_169e13b00238_15 e s = true) :=
  confirmed_iff check_169e13b00238_15 e
set_option maxRecDepth 4096 in
example : tests check_169e13b00238_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第五条（节选）　失业保险基金由下列各项构成：（一）用人单位和职工缴纳的失业保险费；（二）失业保险基金的利息；（三）失业保险费的滞纳金；（四）财政补贴；（五）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_7cb307de9bd4_5 : Rule :=
  ⟨"失业保险基金由下列各项构成：", .candidate, ["用人单位和职工缴纳的失业保险费", "失业保险基金的利息", "失业保险费的滞纳金", "财政补贴", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_7cb307de9bd4_5 (e : Evidence) :
    confirmed check_7cb307de9bd4_5 e = true ↔ e.sameCase = true ∧ e.common check_7cb307de9bd4_5.head = .yes ∧
      (∃ s ∈ check_7cb307de9bd4_5.items, matched check_7cb307de9bd4_5 e s = true) ∧
      (requiresAll check_7cb307de9bd4_5.mode = true → ∀ s ∈ check_7cb307de9bd4_5.items, accounted check_7cb307de9bd4_5 e s = true) :=
  confirmed_iff check_7cb307de9bd4_5 e
set_option maxRecDepth 4096 in
example : tests check_7cb307de9bd4_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第九条（节选）　失业保险基金用于下列支出：（一）失业保险金；（二）领取失业保险金期间应当缴纳的职工基本医疗保险（含生育保险）费；（三）领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属的抚恤金；（四）领取失业保险金期间的职业培训、职业介绍补贴；（五）国务院规定或者批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_7cb307de9bd4_9 : Rule :=
  ⟨"失业保险基金用于下列支出：", .candidate, ["失业保险金", "领取失业保险金期间应当缴纳的职工基本医疗保险（含生育保险）费", "领取失业保险金期间死亡的失业人员的丧葬补助金和其供养的配偶、直系亲属的抚恤金", "领取失业保险金期间的职业培训、职业介绍补贴", "国务院规定或者批准的与失业保险有关的其他费用"]⟩
theorem rule_7cb307de9bd4_9 (e : Evidence) :
    confirmed check_7cb307de9bd4_9 e = true ↔ e.sameCase = true ∧ e.common check_7cb307de9bd4_9.head = .yes ∧
      (∃ s ∈ check_7cb307de9bd4_9.items, matched check_7cb307de9bd4_9 e s = true) ∧
      (requiresAll check_7cb307de9bd4_9.mode = true → ∀ s ∈ check_7cb307de9bd4_9.items, accounted check_7cb307de9bd4_9 e s = true) :=
  confirmed_iff check_7cb307de9bd4_9 e
set_option maxRecDepth 4096 in
example : tests check_7cb307de9bd4_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第十六条（节选）　失业人员符合下列条件的，可以领取失业保险金：（一）失业前用人单位和本人已经缴纳失业保险费满一年；（二）非因本人意愿中断就业；（三）已经进行失业登记，并有求职要求。
连续编号分项核对·列举事项的分项归属
-/
def check_7cb307de9bd4_16 : Rule :=
  ⟨"失业人员符合下列条件的，可以领取失业保险金：", .candidate, ["失业前用人单位和本人已经缴纳失业保险费满一年", "非因本人意愿中断就业", "已经进行失业登记，并有求职要求"]⟩
theorem rule_7cb307de9bd4_16 (e : Evidence) :
    confirmed check_7cb307de9bd4_16 e = true ↔ e.sameCase = true ∧ e.common check_7cb307de9bd4_16.head = .yes ∧
      (∃ s ∈ check_7cb307de9bd4_16.items, matched check_7cb307de9bd4_16 e s = true) ∧
      (requiresAll check_7cb307de9bd4_16.mode = true → ∀ s ∈ check_7cb307de9bd4_16.items, accounted check_7cb307de9bd4_16 e s = true) :=
  confirmed_iff check_7cb307de9bd4_16 e
set_option maxRecDepth 4096 in
example : tests check_7cb307de9bd4_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十八条（节选）　生产经营单位的从业人员及被派遣劳动者享有下列权利：（一）依法享受工伤保险待遇；（二）参加安全生产教育培训；（三）了解作业场所、工作岗位存在的危险、危害因素及防范和应急措施，获得工作所需的符合国家标准或者行业标准的劳动防护用品；（四）对本单位安全生产工作有建议权、批评权、检举权和控告权；（五）拒绝违章指挥或者强令冒险作业；（六）发现直接危及人身安全紧急情况时，有权停止作业或者采取可能的应急措施后撤离作业现场；（七）因生产安全事故导致损害后依法提出赔偿要求；（八）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_7112b0c8b543_38 : Rule :=
  ⟨"生产经营单位的从业人员及被派遣劳动者享有下列权利：", .candidate, ["依法享受工伤保险待遇", "参加安全生产教育培训", "了解作业场所、工作岗位存在的危险、危害因素及防范和应急措施，获得工作所需的符合国家标准或者行业标准的劳动防护用品", "对本单位安全生产工作有建议权、批评权、检举权和控告权", "拒绝违章指挥或者强令冒险作业", "发现直接危及人身安全紧急情况时，有权停止作业或者采取可能的应急措施后撤离作业现场", "因生产安全事故导致损害后依法提出赔偿要求", "法律、法规规定的其他权利"]⟩
theorem rule_7112b0c8b543_38 (e : Evidence) :
    confirmed check_7112b0c8b543_38 e = true ↔ e.sameCase = true ∧ e.common check_7112b0c8b543_38.head = .yes ∧
      (∃ s ∈ check_7112b0c8b543_38.items, matched check_7112b0c8b543_38 e s = true) ∧
      (requiresAll check_7112b0c8b543_38.mode = true → ∀ s ∈ check_7112b0c8b543_38.items, accounted check_7112b0c8b543_38 e s = true) :=
  confirmed_iff check_7112b0c8b543_38 e
set_option maxRecDepth 4096 in
example : tests check_7112b0c8b543_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三条（节选）　下列机构或企业按乡镇企业对待：（一）乡镇企业在城市设立的分支机构；（二）农村集体经济组织在城市开办的并承担支援农业义务的企业。
连续编号分项核对·列举事项的分项归属
-/
def check_40d2b33f9872_3 : Rule :=
  ⟨"下列机构或企业按乡镇企业对待：", .candidate, ["乡镇企业在城市设立的分支机构", "农村集体经济组织在城市开办的并承担支援农业义务的企业"]⟩
theorem rule_40d2b33f9872_3 (e : Evidence) :
    confirmed check_40d2b33f9872_3 e = true ↔ e.sameCase = true ∧ e.common check_40d2b33f9872_3.head = .yes ∧
      (∃ s ∈ check_40d2b33f9872_3.items, matched check_40d2b33f9872_3 e s = true) ∧
      (requiresAll check_40d2b33f9872_3.mode = true → ∀ s ∈ check_40d2b33f9872_3.items, accounted check_40d2b33f9872_3 e s = true) :=
  confirmed_iff check_40d2b33f9872_3 e
set_option maxRecDepth 4096 in
example : tests check_40d2b33f9872_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第十六条（节选）　县级以上人民政府应依照国家有关规定建立乡镇企业发展基金，基金由下列资金组成：（一）政府拨付的用于乡镇企业发展的专项资金；（二）乡镇企业每年上缴地方税金增长部分中百分之五的资金；（三）基金运用产生的收益；（四）农村集体经济组织、乡镇企业、农民等自愿提供的资金；（五）法律、法规和省人民政府规定的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_40d2b33f9872_16 : Rule :=
  ⟨"县级以上人民政府应依照国家有关规定建立乡镇企业发展基金，基金由下列资金组成：", .candidate, ["政府拨付的用于乡镇企业发展的专项资金", "乡镇企业每年上缴地方税金增长部分中百分之五的资金", "基金运用产生的收益", "农村集体经济组织、乡镇企业、农民等自愿提供的资金", "法律、法规和省人民政府规定的其他资金"]⟩
theorem rule_40d2b33f9872_16 (e : Evidence) :
    confirmed check_40d2b33f9872_16 e = true ↔ e.sameCase = true ∧ e.common check_40d2b33f9872_16.head = .yes ∧
      (∃ s ∈ check_40d2b33f9872_16.items, matched check_40d2b33f9872_16 e s = true) ∧
      (requiresAll check_40d2b33f9872_16.mode = true → ∀ s ∈ check_40d2b33f9872_16.items, accounted check_40d2b33f9872_16 e s = true) :=
  confirmed_iff check_40d2b33f9872_16 e
set_option maxRecDepth 4096 in
example : tests check_40d2b33f9872_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十七条（节选）　下列乡镇企业，经财政、税务主管部门批准，可按国家和本省有关规定提取科技风险准备金：（一）国务院乡镇企业行政管理部门确认的大中型、科技进步型企业；（二）省人民政府确定的重点乡镇企业；（三）省乡镇企业行政管理部门和省科学技术行政部门共同认定的科技企业或高新技术企业。
连续编号分项核对·列举事项的分项归属
-/
def check_40d2b33f9872_27 : Rule :=
  ⟨"下列乡镇企业，经财政、税务主管部门批准，可按国家和本省有关规定提取科技风险准备金：", .candidate, ["国务院乡镇企业行政管理部门确认的大中型、科技进步型企业", "省人民政府确定的重点乡镇企业", "省乡镇企业行政管理部门和省科学技术行政部门共同认定的科技企业或高新技术企业"]⟩
theorem rule_40d2b33f9872_27 (e : Evidence) :
    confirmed check_40d2b33f9872_27 e = true ↔ e.sameCase = true ∧ e.common check_40d2b33f9872_27.head = .yes ∧
      (∃ s ∈ check_40d2b33f9872_27.items, matched check_40d2b33f9872_27 e s = true) ∧
      (requiresAll check_40d2b33f9872_27.mode = true → ∀ s ∈ check_40d2b33f9872_27.items, accounted check_40d2b33f9872_27 e s = true) :=
  confirmed_iff check_40d2b33f9872_27 e
set_option maxRecDepth 4096 in
example : tests check_40d2b33f9872_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第十七条（节选）　台湾同胞投资者及随行眷属、所聘台湾管理人员凭《台湾同胞投资证书》可享受下列待遇：（一）在本省购买车票及购物、住宿、就医、参观旅游景点、购买或租赁房屋、安装私用电话等，其支付费用与本省居民相同；（二）在台湾地区取得的有效机动车驾驶证照，经本省公安机关确认，可按规定在本省换领机动车驾驶证；（三）子女在所在地入托入学，按当地居民的标准收费；（四）其子女报考普通高校、电大、业大、函大、职大、夜大、中等专业学校和高中的增加十分；报考技工学校、职业学校的增加二十分；（五）委托公证机关、会计、律师事务所或其他中介服务组织办理有关事务，执行本省企业或居民的同等缴费标准；（六）按照有关规定到公安机关申办多次出入境或暂住证件；（七）可获得本省各级人民政府及有关团体颁发、授予的荣誉证书或称号。
连续编号分项核对·列举事项的分项归属
-/
def check_2ff30bc3e53e_17 : Rule :=
  ⟨"台湾同胞投资者及随行眷属、所聘台湾管理人员凭《台湾同胞投资证书》可享受下列待遇：", .candidate, ["在本省购买车票及购物、住宿、就医、参观旅游景点、购买或租赁房屋、安装私用电话等，其支付费用与本省居民相同", "在台湾地区取得的有效机动车驾驶证照，经本省公安机关确认，可按规定在本省换领机动车驾驶证", "子女在所在地入托入学，按当地居民的标准收费", "其子女报考普通高校、电大、业大、函大、职大、夜大、中等专业学校和高中的增加十分；报考技工学校、职业学校的增加二十分", "委托公证机关、会计、律师事务所或其他中介服务组织办理有关事务，执行本省企业或居民的同等缴费标准", "按照有关规定到公安机关申办多次出入境或暂住证件", "可获得本省各级人民政府及有关团体颁发、授予的荣誉证书或称号"]⟩
theorem rule_2ff30bc3e53e_17 (e : Evidence) :
    confirmed check_2ff30bc3e53e_17 e = true ↔ e.sameCase = true ∧ e.common check_2ff30bc3e53e_17.head = .yes ∧
      (∃ s ∈ check_2ff30bc3e53e_17.items, matched check_2ff30bc3e53e_17 e s = true) ∧
      (requiresAll check_2ff30bc3e53e_17.mode = true → ∀ s ∈ check_2ff30bc3e53e_17.items, accounted check_2ff30bc3e53e_17 e s = true) :=
  confirmed_iff check_2ff30bc3e53e_17 e
set_option maxRecDepth 4096 in
example : tests check_2ff30bc3e53e_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十条（节选）　省人民政府授权的自然资源督察机构对下列土地利用和土地管理情况进行督察：（一）国土空间规划编制、审批和实施情况；（二）耕地保护情况；（三）土地开发利用和节约集约利用情况；（四）土地征收情况；（五）有关土地管理重大决策落实情况；（六）土地管理法律、法规执行情况；（七）其他土地利用和土地管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_c587b7d92cc5_60 : Rule :=
  ⟨"省人民政府授权的自然资源督察机构对下列土地利用和土地管理情况进行督察：", .candidate, ["国土空间规划编制、审批和实施情况", "耕地保护情况", "土地开发利用和节约集约利用情况", "土地征收情况", "有关土地管理重大决策落实情况", "土地管理法律、法规执行情况", "其他土地利用和土地管理情况"]⟩
theorem rule_c587b7d92cc5_60 (e : Evidence) :
    confirmed check_c587b7d92cc5_60 e = true ↔ e.sameCase = true ∧ e.common check_c587b7d92cc5_60.head = .yes ∧
      (∃ s ∈ check_c587b7d92cc5_60.items, matched check_c587b7d92cc5_60 e s = true) ∧
      (requiresAll check_c587b7d92cc5_60.mode = true → ∀ s ∈ check_c587b7d92cc5_60.items, accounted check_c587b7d92cc5_60 e s = true) :=
  confirmed_iff check_c587b7d92cc5_60 e
set_option maxRecDepth 4096 in
example : tests check_c587b7d92cc5_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二条（节选）　在本省行政区域内，下列文物受国家保护:（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画；（二）与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、实物、代表性建筑；（三）历史上各时代珍贵的艺术品、工艺美术品；（四）历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等；（五）反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物。
连续编号分项核对·列举事项的分项归属
-/
def check_25ba3f7da0ea_2 : Rule :=
  ⟨"在本省行政区域内，下列文物受国家保护:", .candidate, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石窟寺和石刻、壁画", "与重大历史事件、革命运动或者著名人物有关的以及具有重要纪念意义、教育意义或者史料价值的近代现代重要史迹、实物、代表性建筑", "历史上各时代珍贵的艺术品、工艺美术品", "历史上各时代重要的文献资料以及具有历史、艺术、科学价值的手稿和图书资料等", "反映历史上各时代、各民族社会制度、社会生产、社会生活的代表性实物"]⟩
theorem rule_25ba3f7da0ea_2 (e : Evidence) :
    confirmed check_25ba3f7da0ea_2 e = true ↔ e.sameCase = true ∧ e.common check_25ba3f7da0ea_2.head = .yes ∧
      (∃ s ∈ check_25ba3f7da0ea_2.items, matched check_25ba3f7da0ea_2 e s = true) ∧
      (requiresAll check_25ba3f7da0ea_2.mode = true → ∀ s ∈ check_25ba3f7da0ea_2.items, accounted check_25ba3f7da0ea_2 e s = true) :=
  confirmed_iff check_25ba3f7da0ea_2 e
set_option maxRecDepth 4096 in
example : tests check_25ba3f7da0ea_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第十九条（节选）　在村民委员会选举前，应当对下列人员进行登记，列入参加选举的村民名单：（一）户籍在本村并且在本村居住的村民；（二）户籍在本村，不在本村居住，本人表示参加选举的村民；（三）户籍不在本村，在本村居住或者从事村务工作一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民；已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。
连续编号分项核对·列举事项的分项归属
-/
def check_d0c5150030bb_19 : Rule :=
  ⟨"在村民委员会选举前，应当对下列人员进行登记，列入参加选举的村民名单：", .candidate, ["户籍在本村并且在本村居住的村民", "户籍在本村，不在本村居住，本人表示参加选举的村民", "户籍不在本村，在本村居住或者从事村务工作一年以上，本人申请参加选举，并且经村民会议或者村民代表会议同意参加选举的公民；已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举"]⟩
theorem rule_d0c5150030bb_19 (e : Evidence) :
    confirmed check_d0c5150030bb_19 e = true ↔ e.sameCase = true ∧ e.common check_d0c5150030bb_19.head = .yes ∧
      (∃ s ∈ check_d0c5150030bb_19.items, matched check_d0c5150030bb_19 e s = true) ∧
      (requiresAll check_d0c5150030bb_19.mode = true → ∀ s ∈ check_d0c5150030bb_19.items, accounted check_d0c5150030bb_19 e s = true) :=
  confirmed_iff check_d0c5150030bb_19 e
set_option maxRecDepth 4096 in
example : tests check_d0c5150030bb_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十二条（节选）　禁止在下列范围从事危害水文监测设施安全、干扰水文监测设施运行、影响水文监测结果的活动：（一）水文基本监测断面上下游一千米以内；（二）水文监测过河索道两岸固定建筑物外二十米以内；（三）水文监测场地周围三十米以内；（四）其他监测设施周围二十米以内。
连续编号分项核对·列举禁令的行为命中
-/
def check_4cc19201a494_32 : Rule :=
  ⟨"禁止在下列范围从事危害水文监测设施安全、干扰水文监测设施运行、影响水文监测结果的活动：", .prohibited, ["水文基本监测断面上下游一千米以内", "水文监测过河索道两岸固定建筑物外二十米以内", "水文监测场地周围三十米以内", "其他监测设施周围二十米以内"]⟩
theorem rule_4cc19201a494_32 (e : Evidence) :
    confirmed check_4cc19201a494_32 e = true ↔ e.sameCase = true ∧ e.common check_4cc19201a494_32.head = .yes ∧
      (∃ s ∈ check_4cc19201a494_32.items, matched check_4cc19201a494_32 e s = true) ∧
      (requiresAll check_4cc19201a494_32.mode = true → ∀ s ∈ check_4cc19201a494_32.items, accounted check_4cc19201a494_32 e s = true) :=
  confirmed_iff check_4cc19201a494_32 e
set_option maxRecDepth 4096 in
example : tests check_4cc19201a494_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第二十条（节选）　开采下列矿产资源的，由省地质矿产主管部门审批，并颁发采矿许可证：（一）《矿产资源法》第十六条第一款、第二款规定以外的，其可供开采矿产的储量规模为中型的矿产资源；（二）国务院地质矿产主管部门授权审批登记的矿产资源；（三）矿区范围跨省辖市行政区域的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_82a48a07c49f_20 : Rule :=
  ⟨"开采下列矿产资源的，由省地质矿产主管部门审批，并颁发采矿许可证：", .candidate, ["《矿产资源法》第十六条第一款、第二款规定以外的，其可供开采矿产的储量规模为中型的矿产资源", "国务院地质矿产主管部门授权审批登记的矿产资源", "矿区范围跨省辖市行政区域的矿产资源"]⟩
theorem rule_82a48a07c49f_20 (e : Evidence) :
    confirmed check_82a48a07c49f_20 e = true ↔ e.sameCase = true ∧ e.common check_82a48a07c49f_20.head = .yes ∧
      (∃ s ∈ check_82a48a07c49f_20.items, matched check_82a48a07c49f_20 e s = true) ∧
      (requiresAll check_82a48a07c49f_20.mode = true → ∀ s ∈ check_82a48a07c49f_20.items, accounted check_82a48a07c49f_20 e s = true) :=
  confirmed_iff check_82a48a07c49f_20 e
set_option maxRecDepth 4096 in
example : tests check_82a48a07c49f_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十条（节选）　工伤保险基金由下列各项构成：（一）用人单位缴纳的工伤保险费；（二）工伤保险基金的利息；（三）工伤保险费滞纳金；（四）依法纳入工伤保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_8c347c7af640_10 : Rule :=
  ⟨"工伤保险基金由下列各项构成：", .candidate, ["用人单位缴纳的工伤保险费", "工伤保险基金的利息", "工伤保险费滞纳金", "依法纳入工伤保险基金的其他资金"]⟩
theorem rule_8c347c7af640_10 (e : Evidence) :
    confirmed check_8c347c7af640_10 e = true ↔ e.sameCase = true ∧ e.common check_8c347c7af640_10.head = .yes ∧
      (∃ s ∈ check_8c347c7af640_10.items, matched check_8c347c7af640_10 e s = true) ∧
      (requiresAll check_8c347c7af640_10.mode = true → ∀ s ∈ check_8c347c7af640_10.items, accounted check_8c347c7af640_10 e s = true) :=
  confirmed_iff check_8c347c7af640_10 e
set_option maxRecDepth 4096 in
example : tests check_8c347c7af640_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十六条（节选）　开封城墙保护范围内现有的与城墙保护无关的建筑物、构筑物，按照下列规定处理：（一）未经批准违法建设的，应当依照法律、法规的规定拆除；（二）经批准建设的，不得翻建、改建和扩建；危害开封城墙安全、破坏城墙历史风貌的，由开封市人民政府依照相关法律、法规的规定，确定拆迁并依法给予补偿。
连续编号分项核对·列举事项的分项归属
-/
def check_56719b7be624_16 : Rule :=
  ⟨"开封城墙保护范围内现有的与城墙保护无关的建筑物、构筑物，按照下列规定处理：", .candidate, ["未经批准违法建设的，应当依照法律、法规的规定拆除", "经批准建设的，不得翻建、改建和扩建；危害开封城墙安全、破坏城墙历史风貌的，由开封市人民政府依照相关法律、法规的规定，确定拆迁并依法给予补偿"]⟩
theorem rule_56719b7be624_16 (e : Evidence) :
    confirmed check_56719b7be624_16 e = true ↔ e.sameCase = true ∧ e.common check_56719b7be624_16.head = .yes ∧
      (∃ s ∈ check_56719b7be624_16.items, matched check_56719b7be624_16 e s = true) ∧
      (requiresAll check_56719b7be624_16.mode = true → ∀ s ∈ check_56719b7be624_16.items, accounted check_56719b7be624_16 e s = true) :=
  confirmed_iff check_56719b7be624_16 e
set_option maxRecDepth 4096 in
example : tests check_56719b7be624_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第六条（节选）　兵役机关和有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好下列征兵工作：（一）兵役机关负责会同宣传部门开展征兵宣传，依法做好兵役登记、通知应征等征兵准备和送兵工作，会同有关部门对征兵工作实施监督检查；（二）卫生健康部门负责应征公民体格检查、抽查复查，配合做好身体原因退兵协调处置等工作；（三）医疗保障部门负责做好应征公民既往就医情况筛查，落实退回新兵的医保接续、待遇保障等工作；（四）公安机关负责应征公民政治考核，配合做好政治原因退兵的核查处理，对公民兵役登记信息提供协助等工作；（五）教育部门负责应征公民学历学业核查，指导其主管的各级各类学校开展征兵宣传和普通高等学校兵员预征预储等工作；（六）人力资源社会保障部门负责应征公民专业技能核查，指导技师学院和高级技工学校开展征兵宣传和兵员预征预储等工作；（七）交通运输、铁路、民航等部门负责新兵运输，并协助做好新兵运输途中的安全保障等工作；（八）退役军人事务部门负责优抚安置和义务兵家庭优待工作，协助做好入伍新兵的中转保障，以及退役士兵再次入伍原服役期间信息的核查等工作；（九）财政部门负责保障征兵工作所需经费及指导、监督征兵经费使用等工作；（十）发展改革部门负责公布履行兵役义务严重失信主体的失信行为及惩戒措施、信用修复结果等工作；（十一）行政审批和政务信息管理部门负责征兵工作中政务数据共享的协调督促等工作；（十二）宣传、网信、广播电视等部门负责协调做好征兵宣传和涉及征兵网络舆情管理等工作；（十三）纪检监察机关负责廉洁征兵监督检查，查处征兵工作中的违纪问题等工作；（十四）政府办公机构负责督导有关部门和单位履行征兵工作职责，协调落实表彰奖励等工作；（十五）其他有关部门以及工会、共青团、妇联等群团组织应当依法积极配合做好征兵相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_84b20201eed3_6 : Rule :=
  ⟨"兵役机关和有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好下列征兵工作：", .candidate, ["兵役机关负责会同宣传部门开展征兵宣传，依法做好兵役登记、通知应征等征兵准备和送兵工作，会同有关部门对征兵工作实施监督检查", "卫生健康部门负责应征公民体格检查、抽查复查，配合做好身体原因退兵协调处置等工作", "医疗保障部门负责做好应征公民既往就医情况筛查，落实退回新兵的医保接续、待遇保障等工作", "公安机关负责应征公民政治考核，配合做好政治原因退兵的核查处理，对公民兵役登记信息提供协助等工作", "教育部门负责应征公民学历学业核查，指导其主管的各级各类学校开展征兵宣传和普通高等学校兵员预征预储等工作", "人力资源社会保障部门负责应征公民专业技能核查，指导技师学院和高级技工学校开展征兵宣传和兵员预征预储等工作", "交通运输、铁路、民航等部门负责新兵运输，并协助做好新兵运输途中的安全保障等工作", "退役军人事务部门负责优抚安置和义务兵家庭优待工作，协助做好入伍新兵的中转保障，以及退役士兵再次入伍原服役期间信息的核查等工作", "财政部门负责保障征兵工作所需经费及指导、监督征兵经费使用等工作", "发展改革部门负责公布履行兵役义务严重失信主体的失信行为及惩戒措施、信用修复结果等工作", "行政审批和政务信息管理部门负责征兵工作中政务数据共享的协调督促等工作", "宣传、网信、广播电视等部门负责协调做好征兵宣传和涉及征兵网络舆情管理等工作", "纪检监察机关负责廉洁征兵监督检查，查处征兵工作中的违纪问题等工作", "政府办公机构负责督导有关部门和单位履行征兵工作职责，协调落实表彰奖励等工作", "其他有关部门以及工会、共青团、妇联等群团组织应当依法积极配合做好征兵相关工作"]⟩
theorem rule_84b20201eed3_6 (e : Evidence) :
    confirmed check_84b20201eed3_6 e = true ↔ e.sameCase = true ∧ e.common check_84b20201eed3_6.head = .yes ∧
      (∃ s ∈ check_84b20201eed3_6.items, matched check_84b20201eed3_6 e s = true) ∧
      (requiresAll check_84b20201eed3_6.mode = true → ∀ s ∈ check_84b20201eed3_6.items, accounted check_84b20201eed3_6 e s = true) :=
  confirmed_iff check_84b20201eed3_6 e
set_option maxRecDepth 4096 in
example : tests check_84b20201eed3_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十二条（节选）　公民应当维护公共秩序，自觉遵守下列规定：（一）在公共场所穿着得体，言行举止文明，不大声喧哗、说粗言秽语；（二）不在禁烟场所吸烟；（三）等候服务时依次排队；（四）乘坐电梯、公共交通工具时按秩序上下，礼让老、弱、病、残、孕人员；（五）不从建筑物、车辆内向外抛洒物品；（六）在观看演出、比赛等活动时，有序进出场地，服从现场管理，文明喝彩助威，离开时随身带走垃圾；（七）不损坏路灯、垃圾箱、公交站牌、指示标牌、健身器材等公共设施；（八）开展健身、娱乐、宣传、销售、庆典等活动时，应当符合环境噪声管理有关规定，合理使用场地及设施设备，避免噪声扰民；（九）在医院、图书馆、博物馆、纪念馆、影剧院等公共场所内遵守秩序，不干扰他人；（十）在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范；（十一）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_ac54bbdeaf28_12 : Rule :=
  ⟨"公民应当维护公共秩序，自觉遵守下列规定：", .duty, ["在公共场所穿着得体，言行举止文明，不大声喧哗、说粗言秽语", "不在禁烟场所吸烟", "等候服务时依次排队", "乘坐电梯、公共交通工具时按秩序上下，礼让老、弱、病、残、孕人员", "不从建筑物、车辆内向外抛洒物品", "在观看演出、比赛等活动时，有序进出场地，服从现场管理，文明喝彩助威，离开时随身带走垃圾", "不损坏路灯、垃圾箱、公交站牌、指示标牌、健身器材等公共设施", "开展健身、娱乐、宣传、销售、庆典等活动时，应当符合环境噪声管理有关规定，合理使用场地及设施设备，避免噪声扰民", "在医院、图书馆、博物馆、纪念馆、影剧院等公共场所内遵守秩序，不干扰他人", "在英雄烈士纪念设施、爱国主义教育基地等场所瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范", "法律、法规的其他规定"]⟩
theorem rule_ac54bbdeaf28_12 (e : Evidence) :
    confirmed check_ac54bbdeaf28_12 e = true ↔ e.sameCase = true ∧ e.common check_ac54bbdeaf28_12.head = .yes ∧
      (∃ s ∈ check_ac54bbdeaf28_12.items, matched check_ac54bbdeaf28_12 e s = true) ∧
      (requiresAll check_ac54bbdeaf28_12.mode = true → ∀ s ∈ check_ac54bbdeaf28_12.items, accounted check_ac54bbdeaf28_12 e s = true) :=
  confirmed_iff check_ac54bbdeaf28_12 e
set_option maxRecDepth 4096 in
example : tests check_ac54bbdeaf28_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第十七条（节选）　公民应当参与文明乡村建设，自觉遵守下列规定：（一）文明办理红白喜事，不索要、收受高价彩礼，不大操大办，不铺张浪费；（二）不在公路上打场晒粮；（三）不随意丢弃病死畜禽、农药及其包装物；（四）法律、法规和村规民约的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_ac54bbdeaf28_17 : Rule :=
  ⟨"公民应当参与文明乡村建设，自觉遵守下列规定：", .duty, ["文明办理红白喜事，不索要、收受高价彩礼，不大操大办，不铺张浪费", "不在公路上打场晒粮", "不随意丢弃病死畜禽、农药及其包装物", "法律、法规和村规民约的其他规定"]⟩
theorem rule_ac54bbdeaf28_17 (e : Evidence) :
    confirmed check_ac54bbdeaf28_17 e = true ↔ e.sameCase = true ∧ e.common check_ac54bbdeaf28_17.head = .yes ∧
      (∃ s ∈ check_ac54bbdeaf28_17.items, matched check_ac54bbdeaf28_17 e s = true) ∧
      (requiresAll check_ac54bbdeaf28_17.mode = true → ∀ s ∈ check_ac54bbdeaf28_17.items, accounted check_ac54bbdeaf28_17 e s = true) :=
  confirmed_iff check_ac54bbdeaf28_17 e
set_option maxRecDepth 4096 in
example : tests check_ac54bbdeaf28_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第二十三条（节选）　倡导文明健康绿色环保生活方式：（一）文明就餐，使用公勺、公筷，分餐进食，不酗酒、不浪费；（二）低碳生活，节约水、电、气、暖等资源；（三）绿色出行，优先选择乘坐公共交通工具出行；（四）崇尚科学，自觉抵制封建迷信；（五）倡导全民阅读，建设书香社会；（六）讲究卫生，养成健康生活习惯，科学预防疾病；（七）法律、法规倡导的其他文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_ac54bbdeaf28_23 : Rule :=
  ⟨"倡导文明健康绿色环保生活方式：", .candidate, ["文明就餐，使用公勺、公筷，分餐进食，不酗酒、不浪费", "低碳生活，节约水、电、气、暖等资源", "绿色出行，优先选择乘坐公共交通工具出行", "崇尚科学，自觉抵制封建迷信", "倡导全民阅读，建设书香社会", "讲究卫生，养成健康生活习惯，科学预防疾病", "法律、法规倡导的其他文明行为"]⟩
theorem rule_ac54bbdeaf28_23 (e : Evidence) :
    confirmed check_ac54bbdeaf28_23 e = true ↔ e.sameCase = true ∧ e.common check_ac54bbdeaf28_23.head = .yes ∧
      (∃ s ∈ check_ac54bbdeaf28_23.items, matched check_ac54bbdeaf28_23 e s = true) ∧
      (requiresAll check_ac54bbdeaf28_23.mode = true → ∀ s ∈ check_ac54bbdeaf28_23.items, accounted check_ac54bbdeaf28_23 e s = true) :=
  confirmed_iff check_ac54bbdeaf28_23 e
set_option maxRecDepth 4096 in
example : tests check_ac54bbdeaf28_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第六十五条（节选）　旅游者在旅游活动中享有下列权利：（一）自主选择旅游产品和服务；（二）有权拒绝旅游经营者的强制交易行为；（三）知悉购买的旅游产品和服务的真实情况；（四）要求旅游经营者按照约定提供产品和服务；（五）人格尊严、民族风俗习惯和宗教信仰得到尊重；（六）自主决定接受或者不接受合同约定以外的服务；（七）人身、财产受到侵害的，有权依法获得赔偿；（八）人身、财产安全遇到危险时，有权请求救助和保护；（九）依据法律、法规和旅游合同应当享有的其他合法权利。
连续编号分项核对·列举事项的分项归属
-/
def check_3a12a0ee0679_65 : Rule :=
  ⟨"旅游者在旅游活动中享有下列权利：", .candidate, ["自主选择旅游产品和服务", "有权拒绝旅游经营者的强制交易行为", "知悉购买的旅游产品和服务的真实情况", "要求旅游经营者按照约定提供产品和服务", "人格尊严、民族风俗习惯和宗教信仰得到尊重", "自主决定接受或者不接受合同约定以外的服务", "人身、财产受到侵害的，有权依法获得赔偿", "人身、财产安全遇到危险时，有权请求救助和保护", "依据法律、法规和旅游合同应当享有的其他合法权利"]⟩
theorem rule_3a12a0ee0679_65 (e : Evidence) :
    confirmed check_3a12a0ee0679_65 e = true ↔ e.sameCase = true ∧ e.common check_3a12a0ee0679_65.head = .yes ∧
      (∃ s ∈ check_3a12a0ee0679_65.items, matched check_3a12a0ee0679_65 e s = true) ∧
      (requiresAll check_3a12a0ee0679_65.mode = true → ∀ s ∈ check_3a12a0ee0679_65.items, accounted check_3a12a0ee0679_65 e s = true) :=
  confirmed_iff check_3a12a0ee0679_65 e
set_option maxRecDepth 4096 in
example : tests check_3a12a0ee0679_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第六十七条（节选）　旅游者合法权益受到侵害或者与旅游经营者发生争议，可以通过下列途径解决：（一）与旅游经营者协商；（二）向文化和旅游、市场监管等有关部门或者消费者协会投诉、举报；（三）根据与旅游经营者达成的仲裁协议向仲裁机构申请仲裁；（四）向人民法院提起诉讼。
连续编号分项核对·列举事项的分项归属
-/
def check_3a12a0ee0679_67 : Rule :=
  ⟨"旅游者合法权益受到侵害或者与旅游经营者发生争议，可以通过下列途径解决：", .candidate, ["与旅游经营者协商", "向文化和旅游、市场监管等有关部门或者消费者协会投诉、举报", "根据与旅游经营者达成的仲裁协议向仲裁机构申请仲裁", "向人民法院提起诉讼"]⟩
theorem rule_3a12a0ee0679_67 (e : Evidence) :
    confirmed check_3a12a0ee0679_67 e = true ↔ e.sameCase = true ∧ e.common check_3a12a0ee0679_67.head = .yes ∧
      (∃ s ∈ check_3a12a0ee0679_67.items, matched check_3a12a0ee0679_67 e s = true) ∧
      (requiresAll check_3a12a0ee0679_67.mode = true → ∀ s ∈ check_3a12a0ee0679_67.items, accounted check_3a12a0ee0679_67 e s = true) :=
  confirmed_iff check_3a12a0ee0679_67 e
set_option maxRecDepth 4096 in
example : tests check_3a12a0ee0679_67 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十五条（节选）　县级以上档案主管部门依法对档案馆和机关、团体、企业事业单位和其他组织的下列情况进行监督检查：（一）档案工作责任制和管理制度落实情况；（二）档案库房、设施、设备配置使用情况；（三）档案工作人员管理情况；（四）档案收集、整理、保管、提供利用等情况；（五）档案信息化建设和信息安全保障情况；（六）对所属单位等的档案工作监督和指导情况。
连续编号分项核对·列举事项的分项归属
-/
def check_072672fd3846_55 : Rule :=
  ⟨"县级以上档案主管部门依法对档案馆和机关、团体、企业事业单位和其他组织的下列情况进行监督检查：", .candidate, ["档案工作责任制和管理制度落实情况", "档案库房、设施、设备配置使用情况", "档案工作人员管理情况", "档案收集、整理、保管、提供利用等情况", "档案信息化建设和信息安全保障情况", "对所属单位等的档案工作监督和指导情况"]⟩
theorem rule_072672fd3846_55 (e : Evidence) :
    confirmed check_072672fd3846_55 e = true ↔ e.sameCase = true ∧ e.common check_072672fd3846_55.head = .yes ∧
      (∃ s ∈ check_072672fd3846_55.items, matched check_072672fd3846_55 e s = true) ∧
      (requiresAll check_072672fd3846_55.mode = true → ∀ s ∈ check_072672fd3846_55.items, accounted check_072672fd3846_55 e s = true) :=
  confirmed_iff check_072672fd3846_55 e
set_option maxRecDepth 4096 in
example : tests check_072672fd3846_55 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十六条（节选）　县级以上档案主管部门应当重点监督检查档案馆和机关、团体、企业事业单位以及其他组织的下列档案：（一）具有永久保存价值的；（二）重大战略、重大活动、重大工程、重大会议和应对突发事件过程中形成的；（三）发生机构变动或者撤销、合并等情形的机关、团体、国有企业、事业单位的；（四）其他需要重点监督检查的。
连续编号分项核对·列举事项的分项归属
-/
def check_072672fd3846_56 : Rule :=
  ⟨"县级以上档案主管部门应当重点监督检查档案馆和机关、团体、企业事业单位以及其他组织的下列档案：", .candidate, ["具有永久保存价值的", "重大战略、重大活动、重大工程、重大会议和应对突发事件过程中形成的", "发生机构变动或者撤销、合并等情形的机关、团体、国有企业、事业单位的", "其他需要重点监督检查的"]⟩
theorem rule_072672fd3846_56 (e : Evidence) :
    confirmed check_072672fd3846_56 e = true ↔ e.sameCase = true ∧ e.common check_072672fd3846_56.head = .yes ∧
      (∃ s ∈ check_072672fd3846_56.items, matched check_072672fd3846_56 e s = true) ∧
      (requiresAll check_072672fd3846_56.mode = true → ∀ s ∈ check_072672fd3846_56.items, accounted check_072672fd3846_56 e s = true) :=
  confirmed_iff check_072672fd3846_56 e
set_option maxRecDepth 4096 in
example : tests check_072672fd3846_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十七条（节选）　违反本办法，有下列行为之一的，由民政部门予以制止，责令改正：（一）将应当火化的遗体土葬的；（二）将骨灰装棺土葬的；（三）在本办法第二十六条第一款规定的地区建造坟墓的；（四）在公墓、农村的公益性墓地以外的其他地方建造坟墓的。
连续编号分项核对·择一事由的触发
-/
def check_64bafba1d763_37 : Rule :=
  ⟨"违反本办法，有下列行为之一的，由民政部门予以制止，责令改正：", .reason, ["将应当火化的遗体土葬的", "将骨灰装棺土葬的", "在本办法第二十六条第一款规定的地区建造坟墓的", "在公墓、农村的公益性墓地以外的其他地方建造坟墓的"]⟩
theorem rule_64bafba1d763_37 (e : Evidence) :
    confirmed check_64bafba1d763_37 e = true ↔ e.sameCase = true ∧ e.common check_64bafba1d763_37.head = .yes ∧
      (∃ s ∈ check_64bafba1d763_37.items, matched check_64bafba1d763_37 e s = true) ∧
      (requiresAll check_64bafba1d763_37.mode = true → ∀ s ∈ check_64bafba1d763_37.items, accounted check_64bafba1d763_37 e s = true) :=
  confirmed_iff check_64bafba1d763_37 e
set_option maxRecDepth 4096 in
example : tests check_64bafba1d763_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十条（节选）　县级以上卫生行政部门履行下列监督管理职权：（一）依照母婴保健法及其实施办法和国务院卫生行政部门规定的条件和技术标准，对从事母婴保健工作的机构和人员实施许可，并核发相应的许可证书；（二）对母婴保健法及其实施办法和本条例的执行情况进行监督检查；（三）对违反母婴保健法及其实施办法和本条例的行为，依法给予行政处罚；（四）负责母婴保健工作监督管理的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e2026acef7d8_30 : Rule :=
  ⟨"县级以上卫生行政部门履行下列监督管理职权：", .candidate, ["依照母婴保健法及其实施办法和国务院卫生行政部门规定的条件和技术标准，对从事母婴保健工作的机构和人员实施许可，并核发相应的许可证书", "对母婴保健法及其实施办法和本条例的执行情况进行监督检查", "对违反母婴保健法及其实施办法和本条例的行为，依法给予行政处罚", "负责母婴保健工作监督管理的其他事项"]⟩
theorem rule_e2026acef7d8_30 (e : Evidence) :
    confirmed check_e2026acef7d8_30 e = true ↔ e.sameCase = true ∧ e.common check_e2026acef7d8_30.head = .yes ∧
      (∃ s ∈ check_e2026acef7d8_30.items, matched check_e2026acef7d8_30 e s = true) ∧
      (requiresAll check_e2026acef7d8_30.mode = true → ∀ s ∈ check_e2026acef7d8_30.items, accounted check_e2026acef7d8_30 e s = true) :=
  confirmed_iff check_e2026acef7d8_30 e
set_option maxRecDepth 4096 in
example : tests check_e2026acef7d8_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十三条（节选）　下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿；（二）请求给予社会保险待遇或者社会救助；（三）请求发给抚恤金；（四）请求给付赡养费、抚养费、扶养费；（五）请求确认劳动关系、支付劳动报酬或者因劳动争议请求给付经济补偿、赔偿金；（六）请求认定公民无民事行为能力或者限制民事行为能力；（七）因工伤事故、交通事故、食品药品安全事故、医疗事故、提供劳务、产品质量等造成人身损害或者财产损失，请求赔偿或者补偿；（八）未成年人请求人身损害赔偿或者主张义务教育权利；（九）请求环境污染、生态破坏损害赔偿；（十）因粮食出售、农业生产资料购买使用或者农作物生长受到侵害主张民事权益；（十一）因婚姻、继承及其财产纠纷主张民事权益；（十二）因土地承包或者宅基地纠纷主张合法权益；（十三）法律、法规、规章规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_72ee10df47e5_13 : Rule :=
  ⟨"下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：", .candidate, ["依法请求国家赔偿", "请求给予社会保险待遇或者社会救助", "请求发给抚恤金", "请求给付赡养费、抚养费、扶养费", "请求确认劳动关系、支付劳动报酬或者因劳动争议请求给付经济补偿、赔偿金", "请求认定公民无民事行为能力或者限制民事行为能力", "因工伤事故、交通事故、食品药品安全事故、医疗事故、提供劳务、产品质量等造成人身损害或者财产损失，请求赔偿或者补偿", "未成年人请求人身损害赔偿或者主张义务教育权利", "请求环境污染、生态破坏损害赔偿", "因粮食出售、农业生产资料购买使用或者农作物生长受到侵害主张民事权益", "因婚姻、继承及其财产纠纷主张民事权益", "因土地承包或者宅基地纠纷主张合法权益", "法律、法规、规章规定的其他情形"]⟩
theorem rule_72ee10df47e5_13 (e : Evidence) :
    confirmed check_72ee10df47e5_13 e = true ↔ e.sameCase = true ∧ e.common check_72ee10df47e5_13.head = .yes ∧
      (∃ s ∈ check_72ee10df47e5_13.items, matched check_72ee10df47e5_13 e s = true) ∧
      (requiresAll check_72ee10df47e5_13.mode = true → ∀ s ∈ check_72ee10df47e5_13.items, accounted check_72ee10df47e5_13 e s = true) :=
  confirmed_iff check_72ee10df47e5_13 e
set_option maxRecDepth 4096 in
example : tests check_72ee10df47e5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第十九条（节选）　省人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：（一）建设、维护和更新全省统一且与国家保持一致的平面控制网、高程控制网、重力控制网、卫星导航定位基准服务系统及其设施；（二）测制和更新本省1∶5000、1∶10000国家基本比例尺地图、影像图，二米、五米格网数字高程模型等数字化测绘产品，测制和更新地形级实景三维等新型基础测绘产品；（三）建设、维护和更新省级基础地理信息时空数据库系统和省级地理信息公共服务平台等新型基础设施；（四）组织实施全省基础航空摄影和航空激光扫描数据获取、处理，统筹全省航空航天遥感数据获取、处理；（五）编制省级基础地理底图、公益性地图、政务工作用图和基本地图集（册）；（六）建设永久性测量标志；（七）国务院测绘地理信息主管部门和省人民政府确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_8d56befcd458_19 : Rule :=
  ⟨"省人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：", .candidate, ["建设、维护和更新全省统一且与国家保持一致的平面控制网、高程控制网、重力控制网、卫星导航定位基准服务系统及其设施", "测制和更新本省1∶5000、1∶10000国家基本比例尺地图、影像图，二米、五米格网数字高程模型等数字化测绘产品，测制和更新地形级实景三维等新型基础测绘产品", "建设、维护和更新省级基础地理信息时空数据库系统和省级地理信息公共服务平台等新型基础设施", "组织实施全省基础航空摄影和航空激光扫描数据获取、处理，统筹全省航空航天遥感数据获取、处理", "编制省级基础地理底图、公益性地图、政务工作用图和基本地图集（册）", "建设永久性测量标志", "国务院测绘地理信息主管部门和省人民政府确定的其他基础测绘项目"]⟩
theorem rule_8d56befcd458_19 (e : Evidence) :
    confirmed check_8d56befcd458_19 e = true ↔ e.sameCase = true ∧ e.common check_8d56befcd458_19.head = .yes ∧
      (∃ s ∈ check_8d56befcd458_19.items, matched check_8d56befcd458_19 e s = true) ∧
      (requiresAll check_8d56befcd458_19.mode = true → ∀ s ∈ check_8d56befcd458_19.items, accounted check_8d56befcd458_19 e s = true) :=
  confirmed_iff check_8d56befcd458_19 e
set_option maxRecDepth 4096 in
example : tests check_8d56befcd458_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第二十条（节选）　设区的市、县（市、区）人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：（一）建设、维护和更新本行政区域内平面控制网、高程控制网和卫星导航定位基准站；（二）测制和更新本行政区域1∶500、1∶1000、1∶2000国家基本比例尺地图、影像图，0.5米格网数字高程模型等数字化测绘产品，测制和更新城市级实景三维等新型基础测绘产品；（三）建立、维护和更新本行政区域内基础地理信息时空数据库系统和市级地理信息公共服务平台等新型基础设施；（四）组织实施本行政区域基础航空摄影和航空激光扫描数据获取、处理，统筹航空航天遥感数据获取、处理；（五）编制本行政区域基础地理底图、公益性地图、政务工作用图和基本地图集（册）；（六）组织地下空间和地下管线调查测绘，建立、维护和更新数据库；（七）国务院测绘地理信息主管部门和省、设区的市人民政府确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_8d56befcd458_20 : Rule :=
  ⟨"设区的市、县（市、区）人民政府测绘地理信息主管部门负责组织实施下列基础测绘项目：", .candidate, ["建设、维护和更新本行政区域内平面控制网、高程控制网和卫星导航定位基准站", "测制和更新本行政区域1∶500、1∶1000、1∶2000国家基本比例尺地图、影像图，0.5米格网数字高程模型等数字化测绘产品，测制和更新城市级实景三维等新型基础测绘产品", "建立、维护和更新本行政区域内基础地理信息时空数据库系统和市级地理信息公共服务平台等新型基础设施", "组织实施本行政区域基础航空摄影和航空激光扫描数据获取、处理，统筹航空航天遥感数据获取、处理", "编制本行政区域基础地理底图、公益性地图、政务工作用图和基本地图集（册）", "组织地下空间和地下管线调查测绘，建立、维护和更新数据库", "国务院测绘地理信息主管部门和省、设区的市人民政府确定的其他基础测绘项目"]⟩
theorem rule_8d56befcd458_20 (e : Evidence) :
    confirmed check_8d56befcd458_20 e = true ↔ e.sameCase = true ∧ e.common check_8d56befcd458_20.head = .yes ∧
      (∃ s ∈ check_8d56befcd458_20.items, matched check_8d56befcd458_20 e s = true) ∧
      (requiresAll check_8d56befcd458_20.mode = true → ∀ s ∈ check_8d56befcd458_20.items, accounted check_8d56befcd458_20 e s = true) :=
  confirmed_iff check_8d56befcd458_20 e
set_option maxRecDepth 4096 in
example : tests check_8d56befcd458_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第二十三条（节选）　本省基础测绘成果应当按照下列规定进行更新：（一）全省统一布设的测绘控制网，更新周期不超过五年；（二）1∶5000、1∶10000国家基本比例尺影像图、地图实行年度更新；1∶500、1∶1000、1∶2000国家基本比例尺影像图、地图更新周期不超过三年，日常实时更新；数字高程模型更新周期不超过五年；（三）地形级、城市级实景三维实行年度更新，日常实时更新；（四）基础地理信息时空数据库系统实行年度更新，动态维护；（五）全省基础航空影像的更新周期不超过三年，航天影像应当根据需要及时更新；（六）公益性地图实行年度更新，日常实时更新；基本地图集（册）更新周期不超过五年；政务工作用图按需更新。
连续编号分项核对·列举事项的分项归属
-/
def check_8d56befcd458_23 : Rule :=
  ⟨"本省基础测绘成果应当按照下列规定进行更新：", .candidate, ["全省统一布设的测绘控制网，更新周期不超过五年", "1∶5000、1∶10000国家基本比例尺影像图、地图实行年度更新；1∶500、1∶1000、1∶2000国家基本比例尺影像图、地图更新周期不超过三年，日常实时更新；数字高程模型更新周期不超过五年", "地形级、城市级实景三维实行年度更新，日常实时更新", "基础地理信息时空数据库系统实行年度更新，动态维护", "全省基础航空影像的更新周期不超过三年，航天影像应当根据需要及时更新", "公益性地图实行年度更新，日常实时更新；基本地图集（册）更新周期不超过五年；政务工作用图按需更新"]⟩
theorem rule_8d56befcd458_23 (e : Evidence) :
    confirmed check_8d56befcd458_23 e = true ↔ e.sameCase = true ∧ e.common check_8d56befcd458_23.head = .yes ∧
      (∃ s ∈ check_8d56befcd458_23.items, matched check_8d56befcd458_23 e s = true) ∧
      (requiresAll check_8d56befcd458_23.mode = true → ∀ s ∈ check_8d56befcd458_23.items, accounted check_8d56befcd458_23 e s = true) :=
  confirmed_iff check_8d56befcd458_23 e
set_option maxRecDepth 4096 in
example : tests check_8d56befcd458_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第三十九条（节选）　消费者和经营者发生消费者权益争议（以下简称权益争议）的，可通过下列途径解决：（一）与经营者协商和解；（二）请求消费者协会调解；（三）向有关行政部门申诉；（四）根据与经营者达成的仲裁协议，提请仲裁机构仲裁；（五）向人民法院提起诉讼。
连续编号分项核对·列举事项的分项归属
-/
def check_c45a9b0f604d_39 : Rule :=
  ⟨"消费者和经营者发生消费者权益争议（以下简称权益争议）的，可通过下列途径解决：", .candidate, ["与经营者协商和解", "请求消费者协会调解", "向有关行政部门申诉", "根据与经营者达成的仲裁协议，提请仲裁机构仲裁", "向人民法院提起诉讼"]⟩
theorem rule_c45a9b0f604d_39 (e : Evidence) :
    confirmed check_c45a9b0f604d_39 e = true ↔ e.sameCase = true ∧ e.common check_c45a9b0f604d_39.head = .yes ∧
      (∃ s ∈ check_c45a9b0f604d_39.items, matched check_c45a9b0f604d_39 e s = true) ∧
      (requiresAll check_c45a9b0f604d_39.mode = true → ∀ s ∈ check_c45a9b0f604d_39.items, accounted check_c45a9b0f604d_39 e s = true) :=
  confirmed_iff check_c45a9b0f604d_39 e
set_option maxRecDepth 4096 in
example : tests check_c45a9b0f604d_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第十三条（节选）　下列建设项目应当配套建设电信基础设施：（一）教育科研、医疗卫生、文化体育、应急避难等公共服务场所；（二）机关、企事业单位的办公场所，大型商场、商务楼宇、宾馆饭店、住宅小区；（三）景区、园区；（四）机场、车站、港口；（五）国家和省规定需要配套建设电信基础设施的其他建设项目。
连续编号分项核对·列举事项的分项归属
-/
def check_c2668f00ea28_13 : Rule :=
  ⟨"下列建设项目应当配套建设电信基础设施：", .candidate, ["教育科研、医疗卫生、文化体育、应急避难等公共服务场所", "机关、企事业单位的办公场所，大型商场、商务楼宇、宾馆饭店、住宅小区", "景区、园区", "机场、车站、港口", "国家和省规定需要配套建设电信基础设施的其他建设项目"]⟩
theorem rule_c2668f00ea28_13 (e : Evidence) :
    confirmed check_c2668f00ea28_13 e = true ↔ e.sameCase = true ∧ e.common check_c2668f00ea28_13.head = .yes ∧
      (∃ s ∈ check_c2668f00ea28_13.items, matched check_c2668f00ea28_13 e s = true) ∧
      (requiresAll check_c2668f00ea28_13.mode = true → ∀ s ∈ check_c2668f00ea28_13.items, accounted check_c2668f00ea28_13 e s = true) :=
  confirmed_iff check_c2668f00ea28_13 e
set_option maxRecDepth 4096 in
example : tests check_c2668f00ea28_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第二十条（节选）　信用主体下列信息为失信信息：（一）以不正当手段取得行政许可、行政给付、行政奖励、行政补偿的信息；（二）在法定期限内未提起行政复议、行政诉讼或者经行政复议、行政诉讼最终维持原决定的行政处罚信息；（三）生效判决认定构成犯罪的信息；（四）被依法行政强制执行的信息；（五）拒不执行判决、裁定和调解书等生效法律文书的信息；（六）经依法认定违反法律、法规规定的其他失信信息。
连续编号分项核对·列举事项的分项归属
-/
def check_d26d6050f7b1_20 : Rule :=
  ⟨"信用主体下列信息为失信信息：", .candidate, ["以不正当手段取得行政许可、行政给付、行政奖励、行政补偿的信息", "在法定期限内未提起行政复议、行政诉讼或者经行政复议、行政诉讼最终维持原决定的行政处罚信息", "生效判决认定构成犯罪的信息", "被依法行政强制执行的信息", "拒不执行判决、裁定和调解书等生效法律文书的信息", "经依法认定违反法律、法规规定的其他失信信息"]⟩
theorem rule_d26d6050f7b1_20 (e : Evidence) :
    confirmed check_d26d6050f7b1_20 e = true ↔ e.sameCase = true ∧ e.common check_d26d6050f7b1_20.head = .yes ∧
      (∃ s ∈ check_d26d6050f7b1_20.items, matched check_d26d6050f7b1_20 e s = true) ∧
      (requiresAll check_d26d6050f7b1_20.mode = true → ∀ s ∈ check_d26d6050f7b1_20.items, accounted check_d26d6050f7b1_20 e s = true) :=
  confirmed_iff check_d26d6050f7b1_20 e
set_option maxRecDepth 4096 in
example : tests check_d26d6050f7b1_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第二十四条（节选）　社会信用信息提供单位以及管理和服务机构应当履行以下社会信用信息安全管理职责：（一）建立信息安全管理机制，确定责任人员；（二）建立信息查询制度规范，明确本单位工作人员的查询权限和查询程序；（三）建立信息管理保密审查制度；（四）遵守国家和本省有关信息安全的其他规定。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d26d6050f7b1_24 : Rule :=
  ⟨"社会信用信息提供单位以及管理和服务机构应当履行以下社会信用信息安全管理职责：", .role, ["建立信息安全管理机制，确定责任人员", "建立信息查询制度规范，明确本单位工作人员的查询权限和查询程序", "建立信息管理保密审查制度", "遵守国家和本省有关信息安全的其他规定"]⟩
theorem rule_d26d6050f7b1_24 (e : Evidence) :
    confirmed check_d26d6050f7b1_24 e = true ↔ e.sameCase = true ∧ e.common check_d26d6050f7b1_24.head = .yes ∧
      (∃ s ∈ check_d26d6050f7b1_24.items, matched check_d26d6050f7b1_24 e s = true) ∧
      (requiresAll check_d26d6050f7b1_24.mode = true → ∀ s ∈ check_d26d6050f7b1_24.items, accounted check_d26d6050f7b1_24 e s = true) :=
  confirmed_iff check_d26d6050f7b1_24 e
set_option maxRecDepth 4096 in
example : tests check_d26d6050f7b1_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第三十条（节选）　对列入守信联合激励对象名单的信用主体，国家机关在法定权限范围内采取以下激励措施：（一）在实施行政许可中，应当给予优先办理、简化程序等便利服务措施；（二）在财政性资金和项目支持中，在同等条件下应当优先列为选择对象；（三）在公共资源交易中，给予信用加分、提升信用等级；（四）符合规定条件的，在日常监管中减少检查频次；（五）在教育、就业、创业、社会保障等公共服务方面给予支持和便利；（六）依照国家和本省有关规定授予荣誉称号；（七）优先推荐评优评先；（八）国家和本省规定的其他激励措施。
连续编号分项核对·列举事项的分项归属
-/
def check_d26d6050f7b1_30 : Rule :=
  ⟨"对列入守信联合激励对象名单的信用主体，国家机关在法定权限范围内采取以下激励措施：", .candidate, ["在实施行政许可中，应当给予优先办理、简化程序等便利服务措施", "在财政性资金和项目支持中，在同等条件下应当优先列为选择对象", "在公共资源交易中，给予信用加分、提升信用等级", "符合规定条件的，在日常监管中减少检查频次", "在教育、就业、创业、社会保障等公共服务方面给予支持和便利", "依照国家和本省有关规定授予荣誉称号", "优先推荐评优评先", "国家和本省规定的其他激励措施"]⟩
theorem rule_d26d6050f7b1_30 (e : Evidence) :
    confirmed check_d26d6050f7b1_30 e = true ↔ e.sameCase = true ∧ e.common check_d26d6050f7b1_30.head = .yes ∧
      (∃ s ∈ check_d26d6050f7b1_30.items, matched check_d26d6050f7b1_30 e s = true) ∧
      (requiresAll check_d26d6050f7b1_30.mode = true → ∀ s ∈ check_d26d6050f7b1_30.items, accounted check_d26d6050f7b1_30 e s = true) :=
  confirmed_iff check_d26d6050f7b1_30 e
set_option maxRecDepth 4096 in
example : tests check_d26d6050f7b1_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第八条（节选）　社会科学普及工作采取下列形式:（一）利用报刊、广播、影视、互联网等媒介传播社会科学知识；（二）编写、制作、出版社会科学普及图书、音像制品、电子出版物；（三）利用场馆、常设展厅等公共场所和历史人文资源，建立社会科学普及基地；（四）举办社会科学讲座、论坛、研讨会、座谈会，组织宣讲、咨询、展览、演出以及各类知识竞赛；（五）社会科学普及的其他形式。
连续编号分项核对·列举事项的分项归属
-/
def check_6dc7fcfb8e83_8 : Rule :=
  ⟨"社会科学普及工作采取下列形式:", .candidate, ["利用报刊、广播、影视、互联网等媒介传播社会科学知识", "编写、制作、出版社会科学普及图书、音像制品、电子出版物", "利用场馆、常设展厅等公共场所和历史人文资源，建立社会科学普及基地", "举办社会科学讲座、论坛、研讨会、座谈会，组织宣讲、咨询、展览、演出以及各类知识竞赛", "社会科学普及的其他形式"]⟩
theorem rule_6dc7fcfb8e83_8 (e : Evidence) :
    confirmed check_6dc7fcfb8e83_8 e = true ↔ e.sameCase = true ∧ e.common check_6dc7fcfb8e83_8.head = .yes ∧
      (∃ s ∈ check_6dc7fcfb8e83_8.items, matched check_6dc7fcfb8e83_8 e s = true) ∧
      (requiresAll check_6dc7fcfb8e83_8.mode = true → ∀ s ∈ check_6dc7fcfb8e83_8.items, accounted check_6dc7fcfb8e83_8 e s = true) :=
  confirmed_iff check_6dc7fcfb8e83_8 e
set_option maxRecDepth 4096 in
example : tests check_6dc7fcfb8e83_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第四十四条（节选）　河南省科学院在推进管理创新、科技研发、科技合作、成果转移转化和产业化等活动中，相关人员创新探索，出现失误偏差，未能实现预期目标，符合下列条件的，应当免除相关责任：（一）符合国家和本省战略方向、发展规划；（二）未违反法律、法规规定；（三）决策程序符合规定；（四）勤勉尽责、未牟取非法利益。
连续编号分项核对·列举事项的分项归属
-/
def check_beedab703199_44 : Rule :=
  ⟨"河南省科学院在推进管理创新、科技研发、科技合作、成果转移转化和产业化等活动中，相关人员创新探索，出现失误偏差，未能实现预期目标，符合下列条件的，应当免除相关责任：", .candidate, ["符合国家和本省战略方向、发展规划", "未违反法律、法规规定", "决策程序符合规定", "勤勉尽责、未牟取非法利益"]⟩
theorem rule_beedab703199_44 (e : Evidence) :
    confirmed check_beedab703199_44 e = true ↔ e.sameCase = true ∧ e.common check_beedab703199_44.head = .yes ∧
      (∃ s ∈ check_beedab703199_44.items, matched check_beedab703199_44 e s = true) ∧
      (requiresAll check_beedab703199_44.mode = true → ∀ s ∈ check_beedab703199_44.items, accounted check_beedab703199_44 e s = true) :=
  confirmed_iff check_beedab703199_44 e
set_option maxRecDepth 4096 in
example : tests check_beedab703199_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第二十四条（节选）　承储地方政府粮食储备的企业或者其他组织应当遵守下列规定，确保政府粮食储备安全：（一）严格执行有关储备粮管理的法律、法规、规章和标准、技术规范；（二）建立健全内部管理制度，落实安全生产和消防安全责任；（三）对政府粮食储备实行专仓（罐）储存、专人保管、专账记载，保证政府粮食储备账实相符、账账相符，不得虚报、瞒报政府粮食储备数量、质量、品种；（四）执行政府粮食储备质量安全指标检验监测制度，保证政府粮食储备符合规定的质量安全标准、达到规定的质量等级；（五）执行粮食安全风险事项报告制度，对地方政府粮食储备的储存管理状况进行经常性检查，发现问题应当按照规定及时处理或者报告；（六）执行国家和省粮食流通统计调查制度。
连续编号分项核对·列举事项的分项归属
-/
def check_0ff8642d12ef_24 : Rule :=
  ⟨"承储地方政府粮食储备的企业或者其他组织应当遵守下列规定，确保政府粮食储备安全：", .candidate, ["严格执行有关储备粮管理的法律、法规、规章和标准、技术规范", "建立健全内部管理制度，落实安全生产和消防安全责任", "对政府粮食储备实行专仓（罐）储存、专人保管、专账记载，保证政府粮食储备账实相符、账账相符，不得虚报、瞒报政府粮食储备数量、质量、品种", "执行政府粮食储备质量安全指标检验监测制度，保证政府粮食储备符合规定的质量安全标准、达到规定的质量等级", "执行粮食安全风险事项报告制度，对地方政府粮食储备的储存管理状况进行经常性检查，发现问题应当按照规定及时处理或者报告", "执行国家和省粮食流通统计调查制度"]⟩
theorem rule_0ff8642d12ef_24 (e : Evidence) :
    confirmed check_0ff8642d12ef_24 e = true ↔ e.sameCase = true ∧ e.common check_0ff8642d12ef_24.head = .yes ∧
      (∃ s ∈ check_0ff8642d12ef_24.items, matched check_0ff8642d12ef_24 e s = true) ∧
      (requiresAll check_0ff8642d12ef_24.mode = true → ∀ s ∈ check_0ff8642d12ef_24.items, accounted check_0ff8642d12ef_24 e s = true) :=
  confirmed_iff check_0ff8642d12ef_24 e
set_option maxRecDepth 4096 in
example : tests check_0ff8642d12ef_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第六十二条（节选）　违反本条例规定，承储政府粮食储备的企业或者其他组织有下列行为之一的，依照有关行政法规的规定处罚：（一）拒不执行或者违反政府粮食储备的收购、销售、轮换、动用等规定；（二）未对政府粮食储备的收购、销售、轮换、动用等进行全过程记录；（三）未按照规定保障政府粮食储备数量、质量安全。
连续编号分项核对·择一事由的触发
-/
def check_0ff8642d12ef_62 : Rule :=
  ⟨"违反本条例规定，承储政府粮食储备的企业或者其他组织有下列行为之一的，依照有关行政法规的规定处罚：", .reason, ["拒不执行或者违反政府粮食储备的收购、销售、轮换、动用等规定", "未对政府粮食储备的收购、销售、轮换、动用等进行全过程记录", "未按照规定保障政府粮食储备数量、质量安全"]⟩
theorem rule_0ff8642d12ef_62 (e : Evidence) :
    confirmed check_0ff8642d12ef_62 e = true ↔ e.sameCase = true ∧ e.common check_0ff8642d12ef_62.head = .yes ∧
      (∃ s ∈ check_0ff8642d12ef_62.items, matched check_0ff8642d12ef_62 e s = true) ∧
      (requiresAll check_0ff8642d12ef_62.mode = true → ∀ s ∈ check_0ff8642d12ef_62.items, accounted check_0ff8642d12ef_62 e s = true) :=
  confirmed_iff check_0ff8642d12ef_62 e
set_option maxRecDepth 4096 in
example : tests check_0ff8642d12ef_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十三条（节选）　县级以上人民政府应当重点支持下列工作：（一）绿色建筑发展专项规划的编制；（二）绿色建筑、新型建筑工业化技术、产品研发与推广；（三）绿色建筑、装配式建筑、超低能耗建筑等项目示范；（四）既有建筑的绿色改造；（五）新型建筑工业化、绿色建材等生产基地发展；（六）绿色建筑标准编制、能耗监测平台建设运维等绿色建筑相关工作。
连续编号分项核对·列举事项的分项归属
-/
def check_9e22f5844bb1_33 : Rule :=
  ⟨"县级以上人民政府应当重点支持下列工作：", .candidate, ["绿色建筑发展专项规划的编制", "绿色建筑、新型建筑工业化技术、产品研发与推广", "绿色建筑、装配式建筑、超低能耗建筑等项目示范", "既有建筑的绿色改造", "新型建筑工业化、绿色建材等生产基地发展", "绿色建筑标准编制、能耗监测平台建设运维等绿色建筑相关工作"]⟩
theorem rule_9e22f5844bb1_33 (e : Evidence) :
    confirmed check_9e22f5844bb1_33 e = true ↔ e.sameCase = true ∧ e.common check_9e22f5844bb1_33.head = .yes ∧
      (∃ s ∈ check_9e22f5844bb1_33.items, matched check_9e22f5844bb1_33 e s = true) ∧
      (requiresAll check_9e22f5844bb1_33.mode = true → ∀ s ∈ check_9e22f5844bb1_33.items, accounted check_9e22f5844bb1_33 e s = true) :=
  confirmed_iff check_9e22f5844bb1_33 e
set_option maxRecDepth 4096 in
example : tests check_9e22f5844bb1_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十四条（节选）　对研发绿色建筑新技术，建设、购买、使用绿色建筑或者对既有民用建筑进行绿色改造的，实施下列激励措施：（一）绿色建筑新技术、新工艺、新产品和新设备的研发费用，可以按照国家有关规定享受税收优惠政策；（二）因采用墙体保温技术增加的建筑面积不计入容积率核算；（三）采用装配式建造方式的绿色建筑，其满足装配式建筑要求部分的建筑面积可以按照不超过国家和地方规定的比例不计入容积率核算；（四）对在空间高度、绿化覆土深度、绿化面积比例等方面符合要求的空中花园阳台，县级以上人民政府可以按照有关规定给予奖励和支持；（五）鼓励金融机构按照国家有关规定，通过绿色信贷、绿色保险、绿色债券等多种方式为绿色建筑发展提供绿色金融服务；（六）使用住房公积金贷款购买高于最低等级的绿色建筑自住住房的，贷款额度可以按照规定的比例上浮；（七）对达到二星级以上等级的绿色建筑项目，可以在各类建筑工程奖项的评审中优先推荐。
连续编号分项核对·列举事项的分项归属
-/
def check_9e22f5844bb1_34 : Rule :=
  ⟨"对研发绿色建筑新技术，建设、购买、使用绿色建筑或者对既有民用建筑进行绿色改造的，实施下列激励措施：", .candidate, ["绿色建筑新技术、新工艺、新产品和新设备的研发费用，可以按照国家有关规定享受税收优惠政策", "因采用墙体保温技术增加的建筑面积不计入容积率核算", "采用装配式建造方式的绿色建筑，其满足装配式建筑要求部分的建筑面积可以按照不超过国家和地方规定的比例不计入容积率核算", "对在空间高度、绿化覆土深度、绿化面积比例等方面符合要求的空中花园阳台，县级以上人民政府可以按照有关规定给予奖励和支持", "鼓励金融机构按照国家有关规定，通过绿色信贷、绿色保险、绿色债券等多种方式为绿色建筑发展提供绿色金融服务", "使用住房公积金贷款购买高于最低等级的绿色建筑自住住房的，贷款额度可以按照规定的比例上浮", "对达到二星级以上等级的绿色建筑项目，可以在各类建筑工程奖项的评审中优先推荐"]⟩
theorem rule_9e22f5844bb1_34 (e : Evidence) :
    confirmed check_9e22f5844bb1_34 e = true ↔ e.sameCase = true ∧ e.common check_9e22f5844bb1_34.head = .yes ∧
      (∃ s ∈ check_9e22f5844bb1_34.items, matched check_9e22f5844bb1_34 e s = true) ∧
      (requiresAll check_9e22f5844bb1_34.mode = true → ∀ s ∈ check_9e22f5844bb1_34.items, accounted check_9e22f5844bb1_34 e s = true) :=
  confirmed_iff check_9e22f5844bb1_34 e
set_option maxRecDepth 4096 in
example : tests check_9e22f5844bb1_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十八条（节选）　有害作业单位对患有职业病的职工，应当按照下列规定处理：（一）安排治疗和定期复查，必要时安排疗养；（二）对不宜继续从事有害作业的，应当及时调离有害作业岗位；（三）按照国家规定给予职业病待遇。
连续编号分项核对·列举事项的分项归属
-/
def check_4b98b7353f48_28 : Rule :=
  ⟨"有害作业单位对患有职业病的职工，应当按照下列规定处理：", .candidate, ["安排治疗和定期复查，必要时安排疗养", "对不宜继续从事有害作业的，应当及时调离有害作业岗位", "按照国家规定给予职业病待遇"]⟩
theorem rule_4b98b7353f48_28 (e : Evidence) :
    confirmed check_4b98b7353f48_28 e = true ↔ e.sameCase = true ∧ e.common check_4b98b7353f48_28.head = .yes ∧
      (∃ s ∈ check_4b98b7353f48_28.items, matched check_4b98b7353f48_28 e s = true) ∧
      (requiresAll check_4b98b7353f48_28.mode = true → ∀ s ∈ check_4b98b7353f48_28.items, accounted check_4b98b7353f48_28 e s = true) :=
  confirmed_iff check_4b98b7353f48_28 e
set_option maxRecDepth 4096 in
example : tests check_4b98b7353f48_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十六条（节选）　省级财政设立的用于支持节能的专项资金，省辖市和县（市、区）财政根据实际情况安排的节能专项资金，用于以下节能工作：（一）编制节能规划，制定节能地方标准；（二）重点节能工程和节能改造示范项目建设；（三）节能工艺、技术、产品、设备的推广和应用；（四）节能管理和监察能力建设；（五）购买节能量审核、节能监测、能源审计、节能评审等节能服务；（六）节能宣传培训和表彰奖励；（七）其他节能工作。
连续编号分项核对·列举事项的分项归属
-/
def check_2c3736ee30c7_36 : Rule :=
  ⟨"省级财政设立的用于支持节能的专项资金，省辖市和县（市、区）财政根据实际情况安排的节能专项资金，用于以下节能工作：", .candidate, ["编制节能规划，制定节能地方标准", "重点节能工程和节能改造示范项目建设", "节能工艺、技术、产品、设备的推广和应用", "节能管理和监察能力建设", "购买节能量审核、节能监测、能源审计、节能评审等节能服务", "节能宣传培训和表彰奖励", "其他节能工作"]⟩
theorem rule_2c3736ee30c7_36 (e : Evidence) :
    confirmed check_2c3736ee30c7_36 e = true ↔ e.sameCase = true ∧ e.common check_2c3736ee30c7_36.head = .yes ∧
      (∃ s ∈ check_2c3736ee30c7_36.items, matched check_2c3736ee30c7_36 e s = true) ∧
      (requiresAll check_2c3736ee30c7_36.mode = true → ∀ s ∈ check_2c3736ee30c7_36.items, accounted check_2c3736ee30c7_36 e s = true) :=
  confirmed_iff check_2c3736ee30c7_36 e
set_option maxRecDepth 4096 in
example : tests check_2c3736ee30c7_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第十一条（节选）　举荐、申报确认见义勇为人员的，一般应当自行为发生之日起二年内，向评定委员会提出，并提供下列相应证明材料：（一）知情的见义勇为行为人所在单位或者行为发生地公安机关、民政部门、乡镇人民政府、街道办事处、有关人民团体、村（居）民委员会的证明材料；（二）见义勇为行为受益人、见证人的证明材料；（三）违法犯罪行为人的陈述、供述材料；（四）其他能够证明实施见义勇为行为的材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_2ddc3bb664dd_11 : Rule :=
  ⟨"举荐、申报确认见义勇为人员的，一般应当自行为发生之日起二年内，向评定委员会提出，并提供下列相应证明材料：", .duty, ["知情的见义勇为行为人所在单位或者行为发生地公安机关、民政部门、乡镇人民政府、街道办事处、有关人民团体、村（居）民委员会的证明材料", "见义勇为行为受益人、见证人的证明材料", "违法犯罪行为人的陈述、供述材料", "其他能够证明实施见义勇为行为的材料"]⟩
theorem rule_2ddc3bb664dd_11 (e : Evidence) :
    confirmed check_2ddc3bb664dd_11 e = true ↔ e.sameCase = true ∧ e.common check_2ddc3bb664dd_11.head = .yes ∧
      (∃ s ∈ check_2ddc3bb664dd_11.items, matched check_2ddc3bb664dd_11 e s = true) ∧
      (requiresAll check_2ddc3bb664dd_11.mode = true → ∀ s ∈ check_2ddc3bb664dd_11.items, accounted check_2ddc3bb664dd_11 e s = true) :=
  confirmed_iff check_2ddc3bb664dd_11 e
set_option maxRecDepth 4096 in
example : tests check_2ddc3bb664dd_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第十一条（节选）　招聘辅警时，同等条件下优先聘用以下人员：（一）烈士遗属、因公牺牲军人和警察遗属；（二）退役军人、退出国家综合性消防救援队伍的救援人员；（三）见义勇为英雄、模范和先进个人；（四）警察类或者政法类院校毕业生；（五）具有岗位所需专业资质和专门技能人员；（六）国家和省规定的其他优先聘用情形。
连续编号分项核对·列举事项的分项归属
-/
def check_7a31d4aad759_11 : Rule :=
  ⟨"招聘辅警时，同等条件下优先聘用以下人员：", .candidate, ["烈士遗属、因公牺牲军人和警察遗属", "退役军人、退出国家综合性消防救援队伍的救援人员", "见义勇为英雄、模范和先进个人", "警察类或者政法类院校毕业生", "具有岗位所需专业资质和专门技能人员", "国家和省规定的其他优先聘用情形"]⟩
theorem rule_7a31d4aad759_11 (e : Evidence) :
    confirmed check_7a31d4aad759_11 e = true ↔ e.sameCase = true ∧ e.common check_7a31d4aad759_11.head = .yes ∧
      (∃ s ∈ check_7a31d4aad759_11.items, matched check_7a31d4aad759_11 e s = true) ∧
      (requiresAll check_7a31d4aad759_11.mode = true → ∀ s ∈ check_7a31d4aad759_11.items, accounted check_7a31d4aad759_11 e s = true) :=
  confirmed_iff check_7a31d4aad759_11 e
set_option maxRecDepth 4096 in
example : tests check_7a31d4aad759_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十二条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故，机动车一方有事故责任的，对超出机动车交通事故责任强制保险责任限额的部分，由机动车一方按照下列规定承担赔偿责任：（一）机动车一方在交通事故中负全部责任的，承担百分之百的赔偿责任；（二）机动车一方在交通事故中负主要责任的，承担百分之八十的赔偿责任；（三）机动车一方在交通事故中负同等责任的，承担百分之六十的赔偿责任；（四）机动车一方在交通事故中负次要责任的，承担百分之四十的赔偿责任。
连续编号分项核对·列举事项的分项归属
-/
def check_3964195a0ce9_42 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故，机动车一方有事故责任的，对超出机动车交通事故责任强制保险责任限额的部分，由机动车一方按照下列规定承担赔偿责任：", .candidate, ["机动车一方在交通事故中负全部责任的，承担百分之百的赔偿责任", "机动车一方在交通事故中负主要责任的，承担百分之八十的赔偿责任", "机动车一方在交通事故中负同等责任的，承担百分之六十的赔偿责任", "机动车一方在交通事故中负次要责任的，承担百分之四十的赔偿责任"]⟩
theorem rule_3964195a0ce9_42 (e : Evidence) :
    confirmed check_3964195a0ce9_42 e = true ↔ e.sameCase = true ∧ e.common check_3964195a0ce9_42.head = .yes ∧
      (∃ s ∈ check_3964195a0ce9_42.items, matched check_3964195a0ce9_42 e s = true) ∧
      (requiresAll check_3964195a0ce9_42.mode = true → ∀ s ∈ check_3964195a0ce9_42.items, accounted check_3964195a0ce9_42 e s = true) :=
  confirmed_iff check_3964195a0ce9_42 e
set_option maxRecDepth 4096 in
example : tests check_3964195a0ce9_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十三条（节选）　机动车与非机动车驾驶人、行人发生交通事故，在有证据证明非机动车驾驶人、行人违反道路交通安全法律、法规，机动车驾驶人已经采取必要处置措施的情形下，对超出机动车交通事故责任强制保险责任限额的部分，按照下列规定减轻机动车一方的赔偿责任：（一）在高速公路、高架道路以及其他封闭道路上发生交通事故的，机动车一方按百分之五的赔偿责任给予赔偿，但赔偿金额最高不超过一万元；（二）在其他道路上发生交通事故的，机动车一方按百分之十的赔偿责任给予赔偿，但赔偿金额最高不超过五万元。
连续编号分项核对·列举事项的分项归属
-/
def check_3964195a0ce9_43 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人发生交通事故，在有证据证明非机动车驾驶人、行人违反道路交通安全法律、法规，机动车驾驶人已经采取必要处置措施的情形下，对超出机动车交通事故责任强制保险责任限额的部分，按照下列规定减轻机动车一方的赔偿责任：", .candidate, ["在高速公路、高架道路以及其他封闭道路上发生交通事故的，机动车一方按百分之五的赔偿责任给予赔偿，但赔偿金额最高不超过一万元", "在其他道路上发生交通事故的，机动车一方按百分之十的赔偿责任给予赔偿，但赔偿金额最高不超过五万元"]⟩
theorem rule_3964195a0ce9_43 (e : Evidence) :
    confirmed check_3964195a0ce9_43 e = true ↔ e.sameCase = true ∧ e.common check_3964195a0ce9_43.head = .yes ∧
      (∃ s ∈ check_3964195a0ce9_43.items, matched check_3964195a0ce9_43 e s = true) ∧
      (requiresAll check_3964195a0ce9_43.mode = true → ∀ s ∈ check_3964195a0ce9_43.items, accounted check_3964195a0ce9_43 e s = true) :=
  confirmed_iff check_3964195a0ce9_43 e
set_option maxRecDepth 4096 in
example : tests check_3964195a0ce9_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十条（节选）　从事小作坊生产加工活动，应当向所在地县级人民政府食品药品监督管理部门提交下列材料：（一）营业执照复印件；（二）申请人身份证明复印件及其联系方式；（三）从业人员有效健康证明；（四）生产加工的食品品种或者目录；（五）食品安全承诺书；（六）工艺流程图或者说明。
连续编号分项核对·逐项要求的履行记录
-/
def check_a3d89c95c867_20 : Rule :=
  ⟨"从事小作坊生产加工活动，应当向所在地县级人民政府食品药品监督管理部门提交下列材料：", .duty, ["营业执照复印件", "申请人身份证明复印件及其联系方式", "从业人员有效健康证明", "生产加工的食品品种或者目录", "食品安全承诺书", "工艺流程图或者说明"]⟩
theorem rule_a3d89c95c867_20 (e : Evidence) :
    confirmed check_a3d89c95c867_20 e = true ↔ e.sameCase = true ∧ e.common check_a3d89c95c867_20.head = .yes ∧
      (∃ s ∈ check_a3d89c95c867_20.items, matched check_a3d89c95c867_20 e s = true) ∧
      (requiresAll check_a3d89c95c867_20.mode = true → ∀ s ∈ check_a3d89c95c867_20.items, accounted check_a3d89c95c867_20 e s = true) :=
  confirmed_iff check_a3d89c95c867_20 e
set_option maxRecDepth 4096 in
example : tests check_a3d89c95c867_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十三条（节选）　禁止小作坊生产加工下列食品：（一）乳制品、传统酿制工艺以外的白酒、罐头、果冻类食品；（二）保健食品、特殊医学用途配方食品和婴幼儿配方食品；（三）食品添加剂；（四）国家和省规定禁止生产加工的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_a3d89c95c867_23 : Rule :=
  ⟨"禁止小作坊生产加工下列食品：", .prohibited, ["乳制品、传统酿制工艺以外的白酒、罐头、果冻类食品", "保健食品、特殊医学用途配方食品和婴幼儿配方食品", "食品添加剂", "国家和省规定禁止生产加工的其他食品"]⟩
theorem rule_a3d89c95c867_23 (e : Evidence) :
    confirmed check_a3d89c95c867_23 e = true ↔ e.sameCase = true ∧ e.common check_a3d89c95c867_23.head = .yes ∧
      (∃ s ∈ check_a3d89c95c867_23.items, matched check_a3d89c95c867_23 e s = true) ∧
      (requiresAll check_a3d89c95c867_23.mode = true → ∀ s ∈ check_a3d89c95c867_23.items, accounted check_a3d89c95c867_23 e s = true) :=
  confirmed_iff check_a3d89c95c867_23 e
set_option maxRecDepth 4096 in
example : tests check_a3d89c95c867_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第二十七条（节选）　从事小经营店经营活动，应当向所在地县级人民政府食品药品监督管理部门提交下列材料：（一）营业执照复印件；（二）申请人有效身份证明复印件及其联系方式；（三）接触直接入口食品从业人员有效健康证明；（四）经营的食品项目；（五）食品安全承诺书。
连续编号分项核对·逐项要求的履行记录
-/
def check_a3d89c95c867_27 : Rule :=
  ⟨"从事小经营店经营活动，应当向所在地县级人民政府食品药品监督管理部门提交下列材料：", .duty, ["营业执照复印件", "申请人有效身份证明复印件及其联系方式", "接触直接入口食品从业人员有效健康证明", "经营的食品项目", "食品安全承诺书"]⟩
theorem rule_a3d89c95c867_27 (e : Evidence) :
    confirmed check_a3d89c95c867_27 e = true ↔ e.sameCase = true ∧ e.common check_a3d89c95c867_27.head = .yes ∧
      (∃ s ∈ check_a3d89c95c867_27.items, matched check_a3d89c95c867_27 e s = true) ∧
      (requiresAll check_a3d89c95c867_27.mode = true → ∀ s ∈ check_a3d89c95c867_27.items, accounted check_a3d89c95c867_27 e s = true) :=
  confirmed_iff check_a3d89c95c867_27 e
set_option maxRecDepth 4096 in
example : tests check_a3d89c95c867_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第三十七条（节选）　县级以上人民政府食品药品监督管理、质量监督等部门在履行食品安全监督管理职责时，有权采取下列措施：（一）进入生产经营场所现场检查；（二）对生产经营的食品、食品相关产品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员了解相关情况；（四）查封、扣押有证据证明不符合食品安全标准的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营的工具、设备；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_a3d89c95c867_37 : Rule :=
  ⟨"县级以上人民政府食品药品监督管理、质量监督等部门在履行食品安全监督管理职责时，有权采取下列措施：", .candidate, ["进入生产经营场所现场检查", "对生产经营的食品、食品相关产品进行抽样检验", "查阅、复制有关合同、票据、账簿以及其他有关资料，向有关人员了解相关情况", "查封、扣押有证据证明不符合食品安全标准的食品，违法使用的食品原料、食品添加剂、食品相关产品，以及用于违法生产经营的工具、设备", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_a3d89c95c867_37 (e : Evidence) :
    confirmed check_a3d89c95c867_37 e = true ↔ e.sameCase = true ∧ e.common check_a3d89c95c867_37.head = .yes ∧
      (∃ s ∈ check_a3d89c95c867_37.items, matched check_a3d89c95c867_37 e s = true) ∧
      (requiresAll check_a3d89c95c867_37.mode = true → ∀ s ∈ check_a3d89c95c867_37.items, accounted check_a3d89c95c867_37 e s = true) :=
  confirmed_iff check_a3d89c95c867_37 e
set_option maxRecDepth 4096 in
example : tests check_a3d89c95c867_37 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第二十九条（节选）　禁止在高标准粮田内从事以下活动：（一）建窑、建房、采矿、取土、堆放固体废弃物；（二）盗窃、损毁高标准粮田内的水利、电力、道路、气象等设施；（三）擅自砍伐高标准粮田内的防护林；（四）发展林果业、从事规模化畜禽养殖和挖塘养鱼等活动；（五）排放可能造成污染的废水、废气和废渣。
连续编号分项核对·列举禁令的行为命中
-/
def check_5a858afb2679_29 : Rule :=
  ⟨"禁止在高标准粮田内从事以下活动：", .prohibited, ["建窑、建房、采矿、取土、堆放固体废弃物", "盗窃、损毁高标准粮田内的水利、电力、道路、气象等设施", "擅自砍伐高标准粮田内的防护林", "发展林果业、从事规模化畜禽养殖和挖塘养鱼等活动", "排放可能造成污染的废水、废气和废渣"]⟩
theorem rule_5a858afb2679_29 (e : Evidence) :
    confirmed check_5a858afb2679_29 e = true ↔ e.sameCase = true ∧ e.common check_5a858afb2679_29.head = .yes ∧
      (∃ s ∈ check_5a858afb2679_29.items, matched check_5a858afb2679_29 e s = true) ∧
      (requiresAll check_5a858afb2679_29.mode = true → ∀ s ∈ check_5a858afb2679_29.items, accounted check_5a858afb2679_29 e s = true) :=
  confirmed_iff check_5a858afb2679_29 e
set_option maxRecDepth 4096 in
example : tests check_5a858afb2679_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
