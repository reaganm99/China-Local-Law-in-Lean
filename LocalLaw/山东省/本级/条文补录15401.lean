import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第六十八条（节选）　学校违反本条例，有下列情形之一的，由县级以上人民政府教育行政部门给予通报批评，责令限期改正：（一）通过任何考试、擅自附加条件选拔新生入学或者将其作为编班依据的；（二）拒绝接收具有接受普通教育能力的残疾适龄儿童、少年随班就读的；（三）未采取有效措施防止、控制学生辍学和动员辍学学生复学的；（四）开除学生或者责令学生转学、退学的；（五）公办学校举办或者参与举办民办学校的；（六）划分重点班和非重点班或者擅自设立实验班的；（七）违反课程设置规定或者选用未审定的教科书的。
连续编号分项核对·择一事由的触发
-/
def check_98ff8c4e68c3_68 : Rule :=
  ⟨"学校违反本条例，有下列情形之一的，由县级以上人民政府教育行政部门给予通报批评，责令限期改正：", .reason, ["通过任何考试、擅自附加条件选拔新生入学或者将其作为编班依据的", "拒绝接收具有接受普通教育能力的残疾适龄儿童、少年随班就读的", "未采取有效措施防止、控制学生辍学和动员辍学学生复学的", "开除学生或者责令学生转学、退学的", "公办学校举办或者参与举办民办学校的", "划分重点班和非重点班或者擅自设立实验班的", "违反课程设置规定或者选用未审定的教科书的"]⟩
theorem rule_98ff8c4e68c3_68 (e : Evidence) :
    confirmed check_98ff8c4e68c3_68 e = true ↔ e.sameCase = true ∧ e.common check_98ff8c4e68c3_68.head = .yes ∧
      (∃ s ∈ check_98ff8c4e68c3_68.items, matched check_98ff8c4e68c3_68 e s = true) ∧
      (requiresAll check_98ff8c4e68c3_68.mode = true → ∀ s ∈ check_98ff8c4e68c3_68.items, accounted check_98ff8c4e68c3_68 e s = true) :=
  confirmed_iff check_98ff8c4e68c3_68 e
set_option maxRecDepth 4096 in
example : tests check_98ff8c4e68c3_68 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第十九条（节选）　县级以上人民政府应当采取措施，吸引、集聚、支持青年人才，加快青年人才的培养、开发，并按照规定职责重点做好下列工作：（一）在专家遴选、科技表彰、自然科学基金使用中向青年创新人才倾斜，并合理提高青年创新人才的占比；（二）在政府财政支持的人才工程中适当安排一定比例的青年人才名额；（三）定期选派一定数量的中青年教师、科研人员、医务工作者、法治工作者以及经营管理人员等到国（境）外进修；（四）资助青年博士生等优秀青年人才进行国际学术交流；（五）支持高等学校、科研机构围绕重大战略、重大工程、重大项目、重点任务，选派优秀青年人才到基层人民政府或者企业挂职。
连续编号分项核对·列举事项的分项归属
-/
def check_1322f8e03c76_19 : Rule :=
  ⟨"县级以上人民政府应当采取措施，吸引、集聚、支持青年人才，加快青年人才的培养、开发，并按照规定职责重点做好下列工作：", .candidate, ["在专家遴选、科技表彰、自然科学基金使用中向青年创新人才倾斜，并合理提高青年创新人才的占比", "在政府财政支持的人才工程中适当安排一定比例的青年人才名额", "定期选派一定数量的中青年教师、科研人员、医务工作者、法治工作者以及经营管理人员等到国（境）外进修", "资助青年博士生等优秀青年人才进行国际学术交流", "支持高等学校、科研机构围绕重大战略、重大工程、重大项目、重点任务，选派优秀青年人才到基层人民政府或者企业挂职"]⟩
theorem rule_1322f8e03c76_19 (e : Evidence) :
    confirmed check_1322f8e03c76_19 e = true ↔ e.sameCase = true ∧ e.common check_1322f8e03c76_19.head = .yes ∧
      (∃ s ∈ check_1322f8e03c76_19.items, matched check_1322f8e03c76_19 e s = true) ∧
      (requiresAll check_1322f8e03c76_19.mode = true → ∀ s ∈ check_1322f8e03c76_19.items, accounted check_1322f8e03c76_19 e s = true) :=
  confirmed_iff check_1322f8e03c76_19 e
set_option maxRecDepth 4096 in
example : tests check_1322f8e03c76_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第十一条（节选）　招录警务辅助人员，应当符合国家和省规定的年龄、文化程度、身体素质、工作能力等条件，在同等条件下可以优先录用下列人员：（一）烈士的配偶、子女，因公牺牲的军人、人民警察、警务辅助人员的配偶、子女；（二）退役军人、退出国家综合性消防救援队伍的救援人员；（三）见义勇为英雄或者见义勇为模范；（四）人民警察类高等学校毕业生；（五）具有岗位所需专业资质或者专门技能的人员；（六）符合国家和省规定优先录用情形的其他人员。
连续编号分项核对·列举事项的分项归属
-/
def check_0ee12b4ac75d_11 : Rule :=
  ⟨"招录警务辅助人员，应当符合国家和省规定的年龄、文化程度、身体素质、工作能力等条件，在同等条件下可以优先录用下列人员：", .candidate, ["烈士的配偶、子女，因公牺牲的军人、人民警察、警务辅助人员的配偶、子女", "退役军人、退出国家综合性消防救援队伍的救援人员", "见义勇为英雄或者见义勇为模范", "人民警察类高等学校毕业生", "具有岗位所需专业资质或者专门技能的人员", "符合国家和省规定优先录用情形的其他人员"]⟩
theorem rule_0ee12b4ac75d_11 (e : Evidence) :
    confirmed check_0ee12b4ac75d_11 e = true ↔ e.sameCase = true ∧ e.common check_0ee12b4ac75d_11.head = .yes ∧
      (∃ s ∈ check_0ee12b4ac75d_11.items, matched check_0ee12b4ac75d_11 e s = true) ∧
      (requiresAll check_0ee12b4ac75d_11.mode = true → ∀ s ∈ check_0ee12b4ac75d_11.items, accounted check_0ee12b4ac75d_11 e s = true) :=
  confirmed_iff check_0ee12b4ac75d_11 e
set_option maxRecDepth 4096 in
example : tests check_0ee12b4ac75d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省农村集体经济审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9d3b30a9e
原文节选
第七条（节选）　县级经营管理部门对下列事项进行审计：（一）乡（镇）合作基金会的资金筹集、投放与收益分配情况；（二）乡（镇）统筹费的预算、决算、提取、使用情况；（三）社会捐赠、国有直接拨付给乡（镇）、村集体经济组织的款项、物资使用情况；（四）接受委托的其他审计事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7333a7e5c99c_7 : Rule :=
  ⟨"县级经营管理部门对下列事项进行审计：", .candidate, ["乡（镇）合作基金会的资金筹集、投放与收益分配情况", "乡（镇）统筹费的预算、决算、提取、使用情况", "社会捐赠、国有直接拨付给乡（镇）、村集体经济组织的款项、物资使用情况", "接受委托的其他审计事项"]⟩
theorem rule_7333a7e5c99c_7 (e : Evidence) :
    confirmed check_7333a7e5c99c_7 e = true ↔ e.sameCase = true ∧ e.common check_7333a7e5c99c_7.head = .yes ∧
      (∃ s ∈ check_7333a7e5c99c_7.items, matched check_7333a7e5c99c_7 e s = true) ∧
      (requiresAll check_7333a7e5c99c_7.mode = true → ∀ s ∈ check_7333a7e5c99c_7.items, accounted check_7333a7e5c99c_7 e s = true) :=
  confirmed_iff check_7333a7e5c99c_7 e
set_option maxRecDepth 4096 in
example : tests check_7333a7e5c99c_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第八条（节选）　农产品的生产经营者或者农业生产经营服务的提供者、利用者从事下列活动，自愿联合的，可以申请设立农民专业合作社：（一）种植业、林果业、畜禽养殖业和水产养殖、捕捞业生产；（二）农产品生产、销售、加工、贮藏和运输及其他相关服务；（三）农村公共供水服务；（四）农业机械作业及维修服务；（五）农业科技推广服务；（六）农村家庭手工业、农村民间工艺及制品；（七）农业休闲观光和乡村民俗旅游；（八）沼气等农村可再生能源利用；（九）农业生产资料的购买、使用；（十）与农业生产经营有关的技术、信息、设施建设运营等服务；（十一）其他农业生产经营服务活动。
连续编号分项核对·列举事项的分项归属
-/
def check_902dd3cdc014_8 : Rule :=
  ⟨"农产品的生产经营者或者农业生产经营服务的提供者、利用者从事下列活动，自愿联合的，可以申请设立农民专业合作社：", .candidate, ["种植业、林果业、畜禽养殖业和水产养殖、捕捞业生产", "农产品生产、销售、加工、贮藏和运输及其他相关服务", "农村公共供水服务", "农业机械作业及维修服务", "农业科技推广服务", "农村家庭手工业、农村民间工艺及制品", "农业休闲观光和乡村民俗旅游", "沼气等农村可再生能源利用", "农业生产资料的购买、使用", "与农业生产经营有关的技术、信息、设施建设运营等服务", "其他农业生产经营服务活动"]⟩
theorem rule_902dd3cdc014_8 (e : Evidence) :
    confirmed check_902dd3cdc014_8 e = true ↔ e.sameCase = true ∧ e.common check_902dd3cdc014_8.head = .yes ∧
      (∃ s ∈ check_902dd3cdc014_8.items, matched check_902dd3cdc014_8 e s = true) ∧
      (requiresAll check_902dd3cdc014_8.mode = true → ∀ s ∈ check_902dd3cdc014_8.items, accounted check_902dd3cdc014_8 e s = true) :=
  confirmed_iff check_902dd3cdc014_8 e
set_option maxRecDepth 4096 in
example : tests check_902dd3cdc014_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第二条（节选）　本省行政区域内用人单位和劳动者发生的下列劳动人事争议的调解仲裁，适用本条例：（一）企业、个体经济组织、民办非企业单位等组织和劳动者之间，机关、事业单位、社会团体和与其建立劳动关系的劳动者之间，因确认劳动关系，订立、履行、变更、解除和终止劳动合同，工作时间、休息休假、社会保险、福利、培训以及劳动保护，劳动报酬、工伤医疗费、经济补偿或者赔偿金等发生的劳动争议；（二）事业单位、社会团体和与其建立人事关系的工作人员之间因终止人事关系以及履行聘用合同发生的人事争议。
连续编号分项核对·列举事项的分项归属
-/
def check_ad20becafe1b_2 : Rule :=
  ⟨"本省行政区域内用人单位和劳动者发生的下列劳动人事争议的调解仲裁，适用本条例：", .candidate, ["企业、个体经济组织、民办非企业单位等组织和劳动者之间，机关、事业单位、社会团体和与其建立劳动关系的劳动者之间，因确认劳动关系，订立、履行、变更、解除和终止劳动合同，工作时间、休息休假、社会保险、福利、培训以及劳动保护，劳动报酬、工伤医疗费、经济补偿或者赔偿金等发生的劳动争议", "事业单位、社会团体和与其建立人事关系的工作人员之间因终止人事关系以及履行聘用合同发生的人事争议"]⟩
theorem rule_ad20becafe1b_2 (e : Evidence) :
    confirmed check_ad20becafe1b_2 e = true ↔ e.sameCase = true ∧ e.common check_ad20becafe1b_2.head = .yes ∧
      (∃ s ∈ check_ad20becafe1b_2.items, matched check_ad20becafe1b_2 e s = true) ∧
      (requiresAll check_ad20becafe1b_2.mode = true → ∀ s ∈ check_ad20becafe1b_2.items, accounted check_ad20becafe1b_2 e s = true) :=
  confirmed_iff check_ad20becafe1b_2 e
set_option maxRecDepth 4096 in
example : tests check_ad20becafe1b_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十二条（节选）　人力资源社会保障行政部门对下列事项实施劳动和社会保障监察：（一）用人单位制定内部劳动和社会保障规章制度的情况；（二）用人单位与劳动者订立劳动合同的情况；（三）用人单位遵守禁止使用童工规定的情况；（四）用人单位遵守女职工和未成年工特殊劳动保护规定的情况；（五）用人单位遵守工作时间和休息休假规定的情况；（六）用人单位支付劳动者工资和执行最低工资标准的情况；（七）用人单位参加各项社会保险和缴纳社会保险费的情况；（八）职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定的规定的情况；（九）法律、法规规定的其他劳动和社会保障监察事项。
连续编号分项核对·列举事项的分项归属
-/
def check_87fc29f19990_12 : Rule :=
  ⟨"人力资源社会保障行政部门对下列事项实施劳动和社会保障监察：", .candidate, ["用人单位制定内部劳动和社会保障规章制度的情况", "用人单位与劳动者订立劳动合同的情况", "用人单位遵守禁止使用童工规定的情况", "用人单位遵守女职工和未成年工特殊劳动保护规定的情况", "用人单位遵守工作时间和休息休假规定的情况", "用人单位支付劳动者工资和执行最低工资标准的情况", "用人单位参加各项社会保险和缴纳社会保险费的情况", "职业介绍机构、职业技能培训机构和职业技能考核鉴定机构遵守国家有关职业介绍、职业技能培训和职业技能考核鉴定的规定的情况", "法律、法规规定的其他劳动和社会保障监察事项"]⟩
theorem rule_87fc29f19990_12 (e : Evidence) :
    confirmed check_87fc29f19990_12 e = true ↔ e.sameCase = true ∧ e.common check_87fc29f19990_12.head = .yes ∧
      (∃ s ∈ check_87fc29f19990_12.items, matched check_87fc29f19990_12 e s = true) ∧
      (requiresAll check_87fc29f19990_12.mode = true → ∀ s ∈ check_87fc29f19990_12.items, accounted check_87fc29f19990_12 e s = true) :=
  confirmed_iff check_87fc29f19990_12 e
set_option maxRecDepth 4096 in
example : tests check_87fc29f19990_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第十五条（节选）　人力资源社会保障行政部门根据监督检查结果，依照下列规定分别作出处理：（一）用人单位的违法行为轻微，在一定期限内能够改正，依法可以不给予行政处罚的，应当责令改正；（二）用人单位的违法行为依法应当给予行政处理或者行政处罚的，应当立案，并依照有关法律、法规的规定和本条例规定的程序给予行政处理或者行政处罚。
连续编号分项核对·列举事项的分项归属
-/
def check_87fc29f19990_15 : Rule :=
  ⟨"人力资源社会保障行政部门根据监督检查结果，依照下列规定分别作出处理：", .candidate, ["用人单位的违法行为轻微，在一定期限内能够改正，依法可以不给予行政处罚的，应当责令改正", "用人单位的违法行为依法应当给予行政处理或者行政处罚的，应当立案，并依照有关法律、法规的规定和本条例规定的程序给予行政处理或者行政处罚"]⟩
theorem rule_87fc29f19990_15 (e : Evidence) :
    confirmed check_87fc29f19990_15 e = true ↔ e.sameCase = true ∧ e.common check_87fc29f19990_15.head = .yes ∧
      (∃ s ∈ check_87fc29f19990_15.items, matched check_87fc29f19990_15 e s = true) ∧
      (requiresAll check_87fc29f19990_15.mode = true → ∀ s ∈ check_87fc29f19990_15.items, accounted check_87fc29f19990_15 e s = true) :=
  confirmed_iff check_87fc29f19990_15 e
set_option maxRecDepth 4096 in
example : tests check_87fc29f19990_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b835f2ba3cd8
原文节选
第二十一条（节选）　劳动和社会保障监察人员违反本条例，有下列行为之一的，由所在单位给予批评教育或者依法给予行政处分：（一）违反本条例规定的程序收集证据的；（二）应当提出回避而未提出的；（三）向外界披露被检查单位的商业秘密和技术秘密的；（四）泄露举报人员的；（五）索取、收受被检查单位贿赂的；（六）其他违反本条例的行为。
连续编号分项核对·择一事由的触发
-/
def check_87fc29f19990_21 : Rule :=
  ⟨"劳动和社会保障监察人员违反本条例，有下列行为之一的，由所在单位给予批评教育或者依法给予行政处分：", .reason, ["违反本条例规定的程序收集证据的", "应当提出回避而未提出的", "向外界披露被检查单位的商业秘密和技术秘密的", "泄露举报人员的", "索取、收受被检查单位贿赂的", "其他违反本条例的行为"]⟩
theorem rule_87fc29f19990_21 (e : Evidence) :
    confirmed check_87fc29f19990_21 e = true ↔ e.sameCase = true ∧ e.common check_87fc29f19990_21.head = .yes ∧
      (∃ s ∈ check_87fc29f19990_21.items, matched check_87fc29f19990_21 e s = true) ∧
      (requiresAll check_87fc29f19990_21.mode = true → ∀ s ∈ check_87fc29f19990_21.items, accounted check_87fc29f19990_21 e s = true) :=
  confirmed_iff check_87fc29f19990_21 e
set_option maxRecDepth 4096 in
example : tests check_87fc29f19990_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第九条（节选）　开放口岸的上报文件应当附下列资料：（一）口岸开放的可行性研究报告；（二）检查检验机关等机构设置和人员编制方案；（三）口岸检查检验配套设施建设情况。
连续编号分项核对·列举事项的分项归属
-/
def check_f9bad2dc8c42_9 : Rule :=
  ⟨"开放口岸的上报文件应当附下列资料：", .candidate, ["口岸开放的可行性研究报告", "检查检验机关等机构设置和人员编制方案", "口岸检查检验配套设施建设情况"]⟩
theorem rule_f9bad2dc8c42_9 (e : Evidence) :
    confirmed check_f9bad2dc8c42_9 e = true ↔ e.sameCase = true ∧ e.common check_f9bad2dc8c42_9.head = .yes ∧
      (∃ s ∈ check_f9bad2dc8c42_9.items, matched check_f9bad2dc8c42_9 e s = true) ∧
      (requiresAll check_f9bad2dc8c42_9.mode = true → ∀ s ∈ check_f9bad2dc8c42_9.items, accounted check_f9bad2dc8c42_9 e s = true) :=
  confirmed_iff check_f9bad2dc8c42_9 e
set_option maxRecDepth 4096 in
example : tests check_f9bad2dc8c42_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第六条（节选）　台儿庄古城保护管理机构是枣庄市人民政府的派出机构，具体负责台儿庄古城保护管理工作，主要履行下列职责：（一）宣传、执行有关法律、法规、规章；（二）具体实施台儿庄古城的各项规划和保护措施；（三）组织研究、整理台儿庄古城抗战文化、运河文化、鲁南文化；（四）依法行使相对集中行政处罚权；（五）与台儿庄古城保护管理有关的其他工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_8da92f8a6530_6 : Rule :=
  ⟨"台儿庄古城保护管理机构是枣庄市人民政府的派出机构，具体负责台儿庄古城保护管理工作，主要履行下列职责：", .role, ["宣传、执行有关法律、法规、规章", "具体实施台儿庄古城的各项规划和保护措施", "组织研究、整理台儿庄古城抗战文化、运河文化、鲁南文化", "依法行使相对集中行政处罚权", "与台儿庄古城保护管理有关的其他工作"]⟩
theorem rule_8da92f8a6530_6 (e : Evidence) :
    confirmed check_8da92f8a6530_6 e = true ↔ e.sameCase = true ∧ e.common check_8da92f8a6530_6.head = .yes ∧
      (∃ s ∈ check_8da92f8a6530_6.items, matched check_8da92f8a6530_6 e s = true) ∧
      (requiresAll check_8da92f8a6530_6.mode = true → ∀ s ∈ check_8da92f8a6530_6.items, accounted check_8da92f8a6530_6 e s = true) :=
  confirmed_iff check_8da92f8a6530_6 e
set_option maxRecDepth 4096 in
example : tests check_8da92f8a6530_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第十六条（节选）　台儿庄古城保护管理机构以及其他有关单位和个人，应当遵守下列文物保护规定：（一）对台儿庄古城内的各级文物保护单位，依法划定保护范围和建设控制地带，尚未核定公布为文物保护单位的不可移动文物，参照县级文物保护单位进行保护；（二）对台儿庄古城内的古码头、古驳岸、古水涵和台儿庄抗战遗址等进行加固、修缮等文物保护工程，依法报经文物行政部门批准；（三）在台儿庄古城内进行其他工程建设，遵循先行文物调查和勘探的原则，尽可能避开不可移动文物。
连续编号分项核对·逐项要求的履行记录
-/
def check_8da92f8a6530_16 : Rule :=
  ⟨"台儿庄古城保护管理机构以及其他有关单位和个人，应当遵守下列文物保护规定：", .duty, ["对台儿庄古城内的各级文物保护单位，依法划定保护范围和建设控制地带，尚未核定公布为文物保护单位的不可移动文物，参照县级文物保护单位进行保护", "对台儿庄古城内的古码头、古驳岸、古水涵和台儿庄抗战遗址等进行加固、修缮等文物保护工程，依法报经文物行政部门批准", "在台儿庄古城内进行其他工程建设，遵循先行文物调查和勘探的原则，尽可能避开不可移动文物"]⟩
theorem rule_8da92f8a6530_16 (e : Evidence) :
    confirmed check_8da92f8a6530_16 e = true ↔ e.sameCase = true ∧ e.common check_8da92f8a6530_16.head = .yes ∧
      (∃ s ∈ check_8da92f8a6530_16.items, matched check_8da92f8a6530_16 e s = true) ∧
      (requiresAll check_8da92f8a6530_16.mode = true → ∀ s ∈ check_8da92f8a6530_16.items, accounted check_8da92f8a6530_16 e s = true) :=
  confirmed_iff check_8da92f8a6530_16 e
set_option maxRecDepth 4096 in
example : tests check_8da92f8a6530_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十四条（节选）　任何单位和个人不得占用、拆除、损毁下列设施：(一)地震监测仪器、设施；(二)地震监测建(构)筑物、观测井(泉)、避雷装置；(三)地震观测线路、测量标志、保护标志；(四)地震监测供电、供水、通信设施及无线通讯频段和信道；(五)地震监测专用道路；(六)地震监测其他设施及附属设施。
连续编号分项核对·列举禁令的行为命中
-/
def check_ea48909bb21a_14 : Rule :=
  ⟨"任何单位和个人不得占用、拆除、损毁下列设施：", .prohibited, ["地震监测仪器、设施", "地震监测建(构)筑物、观测井(泉)、避雷装置", "地震观测线路、测量标志、保护标志", "地震监测供电、供水、通信设施及无线通讯频段和信道", "地震监测专用道路", "地震监测其他设施及附属设施"]⟩
theorem rule_ea48909bb21a_14 (e : Evidence) :
    confirmed check_ea48909bb21a_14 e = true ↔ e.sameCase = true ∧ e.common check_ea48909bb21a_14.head = .yes ∧
      (∃ s ∈ check_ea48909bb21a_14.items, matched check_ea48909bb21a_14 e s = true) ∧
      (requiresAll check_ea48909bb21a_14.mode = true → ∀ s ∈ check_ea48909bb21a_14.items, accounted check_ea48909bb21a_14 e s = true) :=
  confirmed_iff check_ea48909bb21a_14 e
set_option maxRecDepth 4096 in
example : tests check_ea48909bb21a_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十二条（节选）　有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对控制性详细规划进行修改：（一）因城市、县城、镇总体规划修改导致规划无法实施的；（二）因实施重大基础设施和公共服务设施、防灾减灾等工程项目需要进行修改的；（三）城市建设用地的限制条件发生改变的；（四）经评估确需修改规划的；（五）法律、法规规定的其他情形。
连续编号分项核对·择一事由的触发
-/
def check_7633544400d9_22 : Rule :=
  ⟨"有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对控制性详细规划进行修改：", .reason, ["因城市、县城、镇总体规划修改导致规划无法实施的", "因实施重大基础设施和公共服务设施、防灾减灾等工程项目需要进行修改的", "城市建设用地的限制条件发生改变的", "经评估确需修改规划的", "法律、法规规定的其他情形"]⟩
theorem rule_7633544400d9_22 (e : Evidence) :
    confirmed check_7633544400d9_22 e = true ↔ e.sameCase = true ∧ e.common check_7633544400d9_22.head = .yes ∧
      (∃ s ∈ check_7633544400d9_22.items, matched check_7633544400d9_22 e s = true) ∧
      (requiresAll check_7633544400d9_22.mode = true → ∀ s ∈ check_7633544400d9_22.items, accounted check_7633544400d9_22 e s = true) :=
  confirmed_iff check_7633544400d9_22 e
set_option maxRecDepth 4096 in
example : tests check_7633544400d9_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第八条（节选）　原户口在本村的下列人员，经本集体经济组织依法确认，享有农村土地承包经营权：（一）解放军、武警部队的现役义务兵和符合国家有关规定的士官；（二）高等学校、中等职业学校的在校学生；（三）服刑以及刑满释放的人员。
连续编号分项核对·列举事项的分项归属
-/
def check_8d42223c7d3d_8 : Rule :=
  ⟨"原户口在本村的下列人员，经本集体经济组织依法确认，享有农村土地承包经营权：", .candidate, ["解放军、武警部队的现役义务兵和符合国家有关规定的士官", "高等学校、中等职业学校的在校学生", "服刑以及刑满释放的人员"]⟩
theorem rule_8d42223c7d3d_8 (e : Evidence) :
    confirmed check_8d42223c7d3d_8 e = true ↔ e.sameCase = true ∧ e.common check_8d42223c7d3d_8.head = .yes ∧
      (∃ s ∈ check_8d42223c7d3d_8.items, matched check_8d42223c7d3d_8 e s = true) ∧
      (requiresAll check_8d42223c7d3d_8.mode = true → ∀ s ∈ check_8d42223c7d3d_8.items, accounted check_8d42223c7d3d_8 e s = true) :=
  confirmed_iff check_8d42223c7d3d_8 e
set_option maxRecDepth 4096 in
example : tests check_8d42223c7d3d_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十七条（节选）　被征用土地上的附着物和青苗补偿费按下列标准执行：（一）青苗补偿费按一季作物的产值计算；（二）被征用土地上的树木，凡有条件移栽的，应当组织移栽，付给移栽人工费和树苗损失费；不能移栽的，可给予作价补偿；（三）被征用土地上的建筑物、构筑物等附着物，可按有关规定给予折价补偿，或者给予新建同等数量和质量的附着物。
连续编号分项核对·列举事项的分项归属
-/
def check_feb9c044a4c4_27 : Rule :=
  ⟨"被征用土地上的附着物和青苗补偿费按下列标准执行：", .candidate, ["青苗补偿费按一季作物的产值计算", "被征用土地上的树木，凡有条件移栽的，应当组织移栽，付给移栽人工费和树苗损失费；不能移栽的，可给予作价补偿", "被征用土地上的建筑物、构筑物等附着物，可按有关规定给予折价补偿，或者给予新建同等数量和质量的附着物"]⟩
theorem rule_feb9c044a4c4_27 (e : Evidence) :
    confirmed check_feb9c044a4c4_27 e = true ↔ e.sameCase = true ∧ e.common check_feb9c044a4c4_27.head = .yes ∧
      (∃ s ∈ check_feb9c044a4c4_27.items, matched check_feb9c044a4c4_27 e s = true) ∧
      (requiresAll check_feb9c044a4c4_27.mode = true → ∀ s ∈ check_feb9c044a4c4_27.items, accounted check_feb9c044a4c4_27 e s = true) :=
  confirmed_iff check_feb9c044a4c4_27 e
set_option maxRecDepth 4096 in
example : tests check_feb9c044a4c4_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十四条（节选）　农村村民符合下列条件的可以申请使用宅基地：（一）因结婚等原因，确需建新房分户的；（二）原住宅影响村镇规划需要搬迁的；（三）经县级以上人民政府批准回原藉落户，农村确无住房的；（四）县级以上人民政府规定的其他条件。
连续编号分项核对·列举事项的分项归属
-/
def check_feb9c044a4c4_44 : Rule :=
  ⟨"农村村民符合下列条件的可以申请使用宅基地：", .candidate, ["因结婚等原因，确需建新房分户的", "原住宅影响村镇规划需要搬迁的", "经县级以上人民政府批准回原藉落户，农村确无住房的", "县级以上人民政府规定的其他条件"]⟩
theorem rule_feb9c044a4c4_44 (e : Evidence) :
    confirmed check_feb9c044a4c4_44 e = true ↔ e.sameCase = true ∧ e.common check_feb9c044a4c4_44.head = .yes ∧
      (∃ s ∈ check_feb9c044a4c4_44.items, matched check_feb9c044a4c4_44 e s = true) ∧
      (requiresAll check_feb9c044a4c4_44.mode = true → ∀ s ∈ check_feb9c044a4c4_44.items, accounted check_feb9c044a4c4_44 e s = true) :=
  confirmed_iff check_feb9c044a4c4_44 e
set_option maxRecDepth 4096 in
example : tests check_feb9c044a4c4_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第九条（节选）　审计机关依法对下列事项的真实性、合法性、效益性进行审计监督：（一）预算执行情况和决算以及其他财政收支；（二）使用财政资金的事业组织的财务收支；（三）国有和国有资本占控股地位或者主导地位的企业、金融机构的财务收支；（四）政府投资或者以政府投资为主的建设项目的预算执行情况和决算；（五）政府部门管理的和其他单位受政府委托管理的社会保障基金、社会捐赠资金以及其他有关基金、资金的财务收支；（六）国际组织和外国政府援助项目、贷款项目的财务收支；（七）属于审计监督对象的单位主要负责人应负经济责任的履行情况；（八）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_a35c85e95ada_9 : Rule :=
  ⟨"审计机关依法对下列事项的真实性、合法性、效益性进行审计监督：", .candidate, ["预算执行情况和决算以及其他财政收支", "使用财政资金的事业组织的财务收支", "国有和国有资本占控股地位或者主导地位的企业、金融机构的财务收支", "政府投资或者以政府投资为主的建设项目的预算执行情况和决算", "政府部门管理的和其他单位受政府委托管理的社会保障基金、社会捐赠资金以及其他有关基金、资金的财务收支", "国际组织和外国政府援助项目、贷款项目的财务收支", "属于审计监督对象的单位主要负责人应负经济责任的履行情况", "法律、法规规定的其他事项"]⟩
theorem rule_a35c85e95ada_9 (e : Evidence) :
    confirmed check_a35c85e95ada_9 e = true ↔ e.sameCase = true ∧ e.common check_a35c85e95ada_9.head = .yes ∧
      (∃ s ∈ check_a35c85e95ada_9.items, matched check_a35c85e95ada_9 e s = true) ∧
      (requiresAll check_a35c85e95ada_9.mode = true → ∀ s ∈ check_a35c85e95ada_9.items, accounted check_a35c85e95ada_9 e s = true) :=
  confirmed_iff check_a35c85e95ada_9 e
set_option maxRecDepth 4096 in
example : tests check_a35c85e95ada_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第二十四条（节选）　下列建设工程初步设计文件编制完成后，建设单位应当对初步设计文件进行抗震设计专项论证：（一）重大基础设施工程；（二）可能发生严重次生灾害的建设工程；（三）采用没有国家技术标准的新技术、新材料、新结构体系，可能影响抗震安全的建设工程；（四）国家和省规定需要进行抗震设计专项论证的其他建设工程。
连续编号分项核对·列举事项的分项归属
-/
def check_6d8e39b17234_24 : Rule :=
  ⟨"下列建设工程初步设计文件编制完成后，建设单位应当对初步设计文件进行抗震设计专项论证：", .candidate, ["重大基础设施工程", "可能发生严重次生灾害的建设工程", "采用没有国家技术标准的新技术、新材料、新结构体系，可能影响抗震安全的建设工程", "国家和省规定需要进行抗震设计专项论证的其他建设工程"]⟩
theorem rule_6d8e39b17234_24 (e : Evidence) :
    confirmed check_6d8e39b17234_24 e = true ↔ e.sameCase = true ∧ e.common check_6d8e39b17234_24.head = .yes ∧
      (∃ s ∈ check_6d8e39b17234_24.items, matched check_6d8e39b17234_24 e s = true) ∧
      (requiresAll check_6d8e39b17234_24.mode = true → ∀ s ∈ check_6d8e39b17234_24.items, accounted check_6d8e39b17234_24 e s = true) :=
  confirmed_iff check_6d8e39b17234_24 e
set_option maxRecDepth 4096 in
example : tests check_6d8e39b17234_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第十三条（节选）　依法应当履行兵役义务的公民，拒绝、逃避兵役登记、体检、征集或者在体检中弄虚作假，经教育不改的，给予下列处罚：（一）属国家机关公务员和社会团体、企业事业单位职工的，视情节给予降职、降级、开除留用直至开除公职处分或者解除劳动合同；（二）从事个体工商业经营的，吊销营业执照，3年内不予重新办理；（三）属城镇待业青年和农村青年的，3年内取消高考资格、不录用为合同制工人、不录用为公务员、不出具务工经商证明、不办理营业执照、不划分宅基地；（四）要求出境的，3年内不予办理出境手续。
连续编号分项核对·列举事项的分项归属
-/
def check_75da99fbd1ba_13 : Rule :=
  ⟨"依法应当履行兵役义务的公民，拒绝、逃避兵役登记、体检、征集或者在体检中弄虚作假，经教育不改的，给予下列处罚：", .candidate, ["属国家机关公务员和社会团体、企业事业单位职工的，视情节给予降职、降级、开除留用直至开除公职处分或者解除劳动合同", "从事个体工商业经营的，吊销营业执照，3年内不予重新办理", "属城镇待业青年和农村青年的，3年内取消高考资格、不录用为合同制工人、不录用为公务员、不出具务工经商证明、不办理营业执照、不划分宅基地", "要求出境的，3年内不予办理出境手续"]⟩
theorem rule_75da99fbd1ba_13 (e : Evidence) :
    confirmed check_75da99fbd1ba_13 e = true ↔ e.sameCase = true ∧ e.common check_75da99fbd1ba_13.head = .yes ∧
      (∃ s ∈ check_75da99fbd1ba_13.items, matched check_75da99fbd1ba_13 e s = true) ∧
      (requiresAll check_75da99fbd1ba_13.mode = true → ∀ s ∈ check_75da99fbd1ba_13.items, accounted check_75da99fbd1ba_13 e s = true) :=
  confirmed_iff check_75da99fbd1ba_13 e
set_option maxRecDepth 4096 in
example : tests check_75da99fbd1ba_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十一条（节选）　鼓励有关组织和个人优化服务措施，为未成年人提供下列优待和便利：（一）公共场馆开设未成年人专场，为未成年人提供有针对性的服务；（二）国家机关、企业事业单位、部队等开发自身教育资源，设立未成年人开放日，为未成年人提供主题教育、社会实践、职业体验等支持；（三）科研机构和科技类社会组织为未成年人开展科学普及活动；（四）大型公共场所、公共交通工具、旅游景区景点等设置符合标准的母婴室、婴儿护理台、第三卫生间以及方便幼儿使用的坐便器、洗手台等卫生设施；（五）其他优待和便利。
连续编号分项核对·列举事项的分项归属
-/
def check_bb709dcc5de3_31 : Rule :=
  ⟨"鼓励有关组织和个人优化服务措施，为未成年人提供下列优待和便利：", .candidate, ["公共场馆开设未成年人专场，为未成年人提供有针对性的服务", "国家机关、企业事业单位、部队等开发自身教育资源，设立未成年人开放日，为未成年人提供主题教育、社会实践、职业体验等支持", "科研机构和科技类社会组织为未成年人开展科学普及活动", "大型公共场所、公共交通工具、旅游景区景点等设置符合标准的母婴室、婴儿护理台、第三卫生间以及方便幼儿使用的坐便器、洗手台等卫生设施", "其他优待和便利"]⟩
theorem rule_bb709dcc5de3_31 (e : Evidence) :
    confirmed check_bb709dcc5de3_31 e = true ↔ e.sameCase = true ∧ e.common check_bb709dcc5de3_31.head = .yes ∧
      (∃ s ∈ check_bb709dcc5de3_31.items, matched check_bb709dcc5de3_31 e s = true) ∧
      (requiresAll check_bb709dcc5de3_31.mode = true → ∀ s ∈ check_bb709dcc5de3_31.items, accounted check_bb709dcc5de3_31 e s = true) :=
  confirmed_iff check_bb709dcc5de3_31 e
set_option maxRecDepth 4096 in
example : tests check_bb709dcc5de3_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第四十七条（节选）　各级人民政府及其有关部门应当保障校园安全，按照各自职责做好以下工作：（一）教育部门应当加强校园安全风险防控体系建设，会同公安、应急管理等部门指导和监督学校、幼儿园落实校园安全管理责任；（二）公安机关和其他有关部门应当依法维护学校、幼儿园周边的治安和交通秩序，根据需要开展联合执法、安全隐患排查、社会治安及交通综合治理等行动，预防和制止侵害未成年人的违法犯罪行为；（三）市场监督管理、卫生健康、药品监督管理、应急管理、住房城乡建设等部门，应当按照各自职责加强学校、幼儿园周边生产、经营、服务、建筑施工等行为的监督管理，优化学校、幼儿园周边环境，维护学校、幼儿园正常的教育教学秩序；（四）市场监督管理部门应当加强对学校、幼儿园的食堂、集中用餐配送企业以及校园周边食品经营者的食品安全监督管理，会同有关部门对学校食品安全事故依法开展调查处理；（五）其他与保障校园安全有关的工作。
连续编号分项核对·列举事项的分项归属
-/
def check_bb709dcc5de3_47 : Rule :=
  ⟨"各级人民政府及其有关部门应当保障校园安全，按照各自职责做好以下工作：", .candidate, ["教育部门应当加强校园安全风险防控体系建设，会同公安、应急管理等部门指导和监督学校、幼儿园落实校园安全管理责任", "公安机关和其他有关部门应当依法维护学校、幼儿园周边的治安和交通秩序，根据需要开展联合执法、安全隐患排查、社会治安及交通综合治理等行动，预防和制止侵害未成年人的违法犯罪行为", "市场监督管理、卫生健康、药品监督管理、应急管理、住房城乡建设等部门，应当按照各自职责加强学校、幼儿园周边生产、经营、服务、建筑施工等行为的监督管理，优化学校、幼儿园周边环境，维护学校、幼儿园正常的教育教学秩序", "市场监督管理部门应当加强对学校、幼儿园的食堂、集中用餐配送企业以及校园周边食品经营者的食品安全监督管理，会同有关部门对学校食品安全事故依法开展调查处理", "其他与保障校园安全有关的工作"]⟩
theorem rule_bb709dcc5de3_47 (e : Evidence) :
    confirmed check_bb709dcc5de3_47 e = true ↔ e.sameCase = true ∧ e.common check_bb709dcc5de3_47.head = .yes ∧
      (∃ s ∈ check_bb709dcc5de3_47.items, matched check_bb709dcc5de3_47 e s = true) ∧
      (requiresAll check_bb709dcc5de3_47.mode = true → ∀ s ∈ check_bb709dcc5de3_47.items, accounted check_bb709dcc5de3_47 e s = true) :=
  confirmed_iff check_bb709dcc5de3_47 e
set_option maxRecDepth 4096 in
example : tests check_bb709dcc5de3_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第四十二条（节选）　各级人民政府应当鼓励和支持在山区、丘陵区、风沙区以及容易发生水土流失的其他区域，采取下列有利于水土保持的措施：（一）免耕、等高耕作、轮耕轮作、间作套种、节水灌溉、秸秆还田、种植绿肥；（二）封禁抚育、轮封轮牧、舍饲圈养；（三）发展沼气，利用太阳能、风能等可再生能源，替代薪柴；（四）其他有利于水土保持的措施。
连续编号分项核对·列举事项的分项归属
-/
def check_30cb59a90895_42 : Rule :=
  ⟨"各级人民政府应当鼓励和支持在山区、丘陵区、风沙区以及容易发生水土流失的其他区域，采取下列有利于水土保持的措施：", .candidate, ["免耕、等高耕作、轮耕轮作、间作套种、节水灌溉、秸秆还田、种植绿肥", "封禁抚育、轮封轮牧、舍饲圈养", "发展沼气，利用太阳能、风能等可再生能源，替代薪柴", "其他有利于水土保持的措施"]⟩
theorem rule_30cb59a90895_42 (e : Evidence) :
    confirmed check_30cb59a90895_42 e = true ↔ e.sameCase = true ∧ e.common check_30cb59a90895_42.head = .yes ∧
      (∃ s ∈ check_30cb59a90895_42.items, matched check_30cb59a90895_42 e s = true) ∧
      (requiresAll check_30cb59a90895_42.mode = true → ∀ s ∈ check_30cb59a90895_42.items, accounted check_30cb59a90895_42 e s = true) :=
  confirmed_iff check_30cb59a90895_42 e
set_option maxRecDepth 4096 in
example : tests check_30cb59a90895_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第二十九条（节选）　公安边防机关的处罚权限：（一）公安边防派出所可以作出警告、五百元以下罚款的处罚；（二）公安边防大队、海警大队可以作出警告、二万元以下罚款的处罚；（三）公安边防支队、海警支队可以作出警告、罚款、没收违法所得、没收船舶、吊销出海边防证件的处罚。
连续编号分项核对·列举事项的分项归属
-/
def check_a3551adf0959_29 : Rule :=
  ⟨"公安边防机关的处罚权限：", .candidate, ["公安边防派出所可以作出警告、五百元以下罚款的处罚", "公安边防大队、海警大队可以作出警告、二万元以下罚款的处罚", "公安边防支队、海警支队可以作出警告、罚款、没收违法所得、没收船舶、吊销出海边防证件的处罚"]⟩
theorem rule_a3551adf0959_29 (e : Evidence) :
    confirmed check_a3551adf0959_29 e = true ↔ e.sameCase = true ∧ e.common check_a3551adf0959_29.head = .yes ∧
      (∃ s ∈ check_a3551adf0959_29.items, matched check_a3551adf0959_29 e s = true) ∧
      (requiresAll check_a3551adf0959_29.mode = true → ∀ s ∈ check_a3551adf0959_29.items, accounted check_a3551adf0959_29 e s = true) :=
  confirmed_iff check_a3551adf0959_29 e
set_option maxRecDepth 4096 in
example : tests check_a3551adf0959_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十四条（节选）　法律援助机构对申请人提出的法律援助申请，应当根据下列情况分别作出处理：（一）申请人按照规定提交申请材料，并且请求事项属于法律援助范围的，法律援助机构应当接受申请材料，并向申请人出具接收清单；（二）申请材料存在错误，可以当场更正的，应当允许申请人当场更正。
连续编号分项核对·列举事项的分项归属
-/
def check_5df19917c446_14 : Rule :=
  ⟨"法律援助机构对申请人提出的法律援助申请，应当根据下列情况分别作出处理：", .candidate, ["申请人按照规定提交申请材料，并且请求事项属于法律援助范围的，法律援助机构应当接受申请材料，并向申请人出具接收清单", "申请材料存在错误，可以当场更正的，应当允许申请人当场更正"]⟩
theorem rule_5df19917c446_14 (e : Evidence) :
    confirmed check_5df19917c446_14 e = true ↔ e.sameCase = true ∧ e.common check_5df19917c446_14.head = .yes ∧
      (∃ s ∈ check_5df19917c446_14.items, matched check_5df19917c446_14 e s = true) ∧
      (requiresAll check_5df19917c446_14.mode = true → ∀ s ∈ check_5df19917c446_14.items, accounted check_5df19917c446_14 e s = true) :=
  confirmed_iff check_5df19917c446_14 e
set_option maxRecDepth 4096 in
example : tests check_5df19917c446_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第十四条（节选）　省自然资源主管部门负责下列基础测绘项目：（一）全省统一的平面控制网、高程控制网和空间定位网的建设与维护；（二）全省陆域（含水域水下）以及近海（含滩涂及岛礁）1∶10000至1∶5000基本比例尺地图、影像图、数字化产品的测绘、制作与更新；（三）全省时空信息数据库、地理信息公共服务平台的建设、维护与更新；（四）地理国情监测、地面沉降监测及其数据库更新维护；（五）卫星导航定位基准站、测量标志等省级测绘基础设施建设、管理与运行维护；（六）全省航天航空遥感数据统筹获取和处理分发,实景三维模型建设与更新；（七）省级基础地理底图与地图集（册）、标准地图等公益性地图的编制；（八）国家和省确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_c01ec17fe3ce_14 : Rule :=
  ⟨"省自然资源主管部门负责下列基础测绘项目：", .candidate, ["全省统一的平面控制网、高程控制网和空间定位网的建设与维护", "全省陆域（含水域水下）以及近海（含滩涂及岛礁）1∶10000至1∶5000基本比例尺地图、影像图、数字化产品的测绘、制作与更新", "全省时空信息数据库、地理信息公共服务平台的建设、维护与更新", "地理国情监测、地面沉降监测及其数据库更新维护", "卫星导航定位基准站、测量标志等省级测绘基础设施建设、管理与运行维护", "全省航天航空遥感数据统筹获取和处理分发,实景三维模型建设与更新", "省级基础地理底图与地图集（册）、标准地图等公益性地图的编制", "国家和省确定的其他基础测绘项目"]⟩
theorem rule_c01ec17fe3ce_14 (e : Evidence) :
    confirmed check_c01ec17fe3ce_14 e = true ↔ e.sameCase = true ∧ e.common check_c01ec17fe3ce_14.head = .yes ∧
      (∃ s ∈ check_c01ec17fe3ce_14.items, matched check_c01ec17fe3ce_14 e s = true) ∧
      (requiresAll check_c01ec17fe3ce_14.mode = true → ∀ s ∈ check_c01ec17fe3ce_14.items, accounted check_c01ec17fe3ce_14 e s = true) :=
  confirmed_iff check_c01ec17fe3ce_14 e
set_option maxRecDepth 4096 in
example : tests check_c01ec17fe3ce_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第十五条（节选）　设区的市、县（市）人民政府自然资源主管部门负责本行政区域内的下列基础测绘项目：（一）平面控制网、高程控制网和空间定位网的建设与维护；（二）1∶2000至1∶500基本比例尺地图、影像图、数字化产品的测绘、制作与更新；（三）时空信息数据库、地理信息公共服务平台的建设、维护与更新；（四）测量标志等测绘基础设施建设、管理与运行维护；（五）地理国情监测及其数据库更新维护；（六）地下空间和地下管线调查测绘及其数据库建立、维护与更新；（七）航天航空遥感数据统筹获取和处理分发,实景三维模型建设与更新；（八）基础地理底图与地图集（册）、标准地图等公益性地图的编制；（九）省和设区的市确定的其他基础测绘项目。
连续编号分项核对·列举事项的分项归属
-/
def check_c01ec17fe3ce_15 : Rule :=
  ⟨"设区的市、县（市）人民政府自然资源主管部门负责本行政区域内的下列基础测绘项目：", .candidate, ["平面控制网、高程控制网和空间定位网的建设与维护", "1∶2000至1∶500基本比例尺地图、影像图、数字化产品的测绘、制作与更新", "时空信息数据库、地理信息公共服务平台的建设、维护与更新", "测量标志等测绘基础设施建设、管理与运行维护", "地理国情监测及其数据库更新维护", "地下空间和地下管线调查测绘及其数据库建立、维护与更新", "航天航空遥感数据统筹获取和处理分发,实景三维模型建设与更新", "基础地理底图与地图集（册）、标准地图等公益性地图的编制", "省和设区的市确定的其他基础测绘项目"]⟩
theorem rule_c01ec17fe3ce_15 (e : Evidence) :
    confirmed check_c01ec17fe3ce_15 e = true ↔ e.sameCase = true ∧ e.common check_c01ec17fe3ce_15.head = .yes ∧
      (∃ s ∈ check_c01ec17fe3ce_15.items, matched check_c01ec17fe3ce_15 e s = true) ∧
      (requiresAll check_c01ec17fe3ce_15.mode = true → ∀ s ∈ check_c01ec17fe3ce_15.items, accounted check_c01ec17fe3ce_15 e s = true) :=
  confirmed_iff check_c01ec17fe3ce_15 e
set_option maxRecDepth 4096 in
example : tests check_c01ec17fe3ce_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第四十八条（节选）　参加搜寻救助行动的人员受伤、致残或者死亡的，按照下列规定办理：（一）有用人单位的，按照国家和省有关工伤保险规定执行；（二）无用人单位的，由险情发生地的设区的市人民政府按照工伤保险的项目以及标准支付费用；难以界定险情发生地的，由省人民政府按照工伤保险的项目以及标准支付费用；（三）符合国家和省见义勇为规定的，依法给予奖励并授予荣誉称号；（四）符合烈士评定条件的，依法评定为烈士。
连续编号分项核对·列举事项的分项归属
-/
def check_b778c354ebb3_48 : Rule :=
  ⟨"参加搜寻救助行动的人员受伤、致残或者死亡的，按照下列规定办理：", .candidate, ["有用人单位的，按照国家和省有关工伤保险规定执行", "无用人单位的，由险情发生地的设区的市人民政府按照工伤保险的项目以及标准支付费用；难以界定险情发生地的，由省人民政府按照工伤保险的项目以及标准支付费用", "符合国家和省见义勇为规定的，依法给予奖励并授予荣誉称号", "符合烈士评定条件的，依法评定为烈士"]⟩
theorem rule_b778c354ebb3_48 (e : Evidence) :
    confirmed check_b778c354ebb3_48 e = true ↔ e.sameCase = true ∧ e.common check_b778c354ebb3_48.head = .yes ∧
      (∃ s ∈ check_b778c354ebb3_48.items, matched check_b778c354ebb3_48 e s = true) ∧
      (requiresAll check_b778c354ebb3_48.mode = true → ∀ s ∈ check_b778c354ebb3_48.items, accounted check_b778c354ebb3_48 e s = true) :=
  confirmed_iff check_b778c354ebb3_48 e
set_option maxRecDepth 4096 in
example : tests check_b778c354ebb3_48 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十四条（节选）　下列项目用海，由省人民政府审批：（一）围海造地、码头、堤坝、围堰、储灰场等填海型项目用海不满五十公顷的；（二）盐田、渔池、半封闭式港池等围海型项目以及海上人工构造物用海六十公顷以上不满一百公顷的。
连续编号分项核对·列举事项的分项归属
-/
def check_26f07fd0c6c7_14 : Rule :=
  ⟨"下列项目用海，由省人民政府审批：", .candidate, ["围海造地、码头、堤坝、围堰、储灰场等填海型项目用海不满五十公顷的", "盐田、渔池、半封闭式港池等围海型项目以及海上人工构造物用海六十公顷以上不满一百公顷的"]⟩
theorem rule_26f07fd0c6c7_14 (e : Evidence) :
    confirmed check_26f07fd0c6c7_14 e = true ↔ e.sameCase = true ∧ e.common check_26f07fd0c6c7_14.head = .yes ∧
      (∃ s ∈ check_26f07fd0c6c7_14.items, matched check_26f07fd0c6c7_14 e s = true) ∧
      (requiresAll check_26f07fd0c6c7_14.mode = true → ∀ s ∈ check_26f07fd0c6c7_14.items, accounted check_26f07fd0c6c7_14 e s = true) :=
  confirmed_iff check_26f07fd0c6c7_14 e
set_option maxRecDepth 4096 in
example : tests check_26f07fd0c6c7_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十五条（节选）　下列项目用海，由设区的市人民政府审批：（一）盐田、渔池、半封闭式港池等围海型项目以及海上人工构造物用海十公顷以上不满六十公顷的；（二）增殖、养殖、浴场、码头前水域、航道、锚地、旅游、体育活动等开放型项目用海二百公顷以上不满七百公顷的。
连续编号分项核对·列举事项的分项归属
-/
def check_26f07fd0c6c7_15 : Rule :=
  ⟨"下列项目用海，由设区的市人民政府审批：", .candidate, ["盐田、渔池、半封闭式港池等围海型项目以及海上人工构造物用海十公顷以上不满六十公顷的", "增殖、养殖、浴场、码头前水域、航道、锚地、旅游、体育活动等开放型项目用海二百公顷以上不满七百公顷的"]⟩
theorem rule_26f07fd0c6c7_15 (e : Evidence) :
    confirmed check_26f07fd0c6c7_15 e = true ↔ e.sameCase = true ∧ e.common check_26f07fd0c6c7_15.head = .yes ∧
      (∃ s ∈ check_26f07fd0c6c7_15.items, matched check_26f07fd0c6c7_15 e s = true) ∧
      (requiresAll check_26f07fd0c6c7_15.mode = true → ∀ s ∈ check_26f07fd0c6c7_15.items, accounted check_26f07fd0c6c7_15 e s = true) :=
  confirmed_iff check_26f07fd0c6c7_15 e
set_option maxRecDepth 4096 in
example : tests check_26f07fd0c6c7_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第十六条（节选）　下列项目用海，由县（市）人民政府审批：（一）盐田、渔池、半封闭式港池等围海型项目以及海上人工构造物用海不满十公顷的；（二）增殖、养殖、浴场、码头前水域、航道、锚地、旅游、体育活动等开放型项目用海不满二百公顷的。
连续编号分项核对·列举事项的分项归属
-/
def check_26f07fd0c6c7_16 : Rule :=
  ⟨"下列项目用海，由县（市）人民政府审批：", .candidate, ["盐田、渔池、半封闭式港池等围海型项目以及海上人工构造物用海不满十公顷的", "增殖、养殖、浴场、码头前水域、航道、锚地、旅游、体育活动等开放型项目用海不满二百公顷的"]⟩
theorem rule_26f07fd0c6c7_16 (e : Evidence) :
    confirmed check_26f07fd0c6c7_16 e = true ↔ e.sameCase = true ∧ e.common check_26f07fd0c6c7_16.head = .yes ∧
      (∃ s ∈ check_26f07fd0c6c7_16.items, matched check_26f07fd0c6c7_16 e s = true) ∧
      (requiresAll check_26f07fd0c6c7_16.mode = true → ∀ s ∈ check_26f07fd0c6c7_16.items, accounted check_26f07fd0c6c7_16 e s = true) :=
  confirmed_iff check_26f07fd0c6c7_16 e
set_option maxRecDepth 4096 in
example : tests check_26f07fd0c6c7_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第十条（节选）　爱国卫生监督员应当具备下列条件：（一）热爱爱国卫生工作；（二）熟悉有关爱国卫生工作的法律和卫生知识；（三）遵纪守法，办事公道；（四）从事爱国卫生工作一年以上。
连续编号分项核对·逐项要求的履行记录
-/
def check_ed99be269c28_10 : Rule :=
  ⟨"爱国卫生监督员应当具备下列条件：", .duty, ["热爱爱国卫生工作", "熟悉有关爱国卫生工作的法律和卫生知识", "遵纪守法，办事公道", "从事爱国卫生工作一年以上"]⟩
theorem rule_ed99be269c28_10 (e : Evidence) :
    confirmed check_ed99be269c28_10 e = true ↔ e.sameCase = true ∧ e.common check_ed99be269c28_10.head = .yes ∧
      (∃ s ∈ check_ed99be269c28_10.items, matched check_ed99be269c28_10 e s = true) ∧
      (requiresAll check_ed99be269c28_10.mode = true → ∀ s ∈ check_ed99be269c28_10.items, accounted check_ed99be269c28_10 e s = true) :=
  confirmed_iff check_ed99be269c28_10 e
set_option maxRecDepth 4096 in
example : tests check_ed99be269c28_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第七十四条（节选）　联席会议主要协调下列事项：（一）业主委员会和有关部门不依法履行职责的情况；（二）物业服务人在履行退出程序以及交接工作中出现的问题；（三）物业服务区域内发生的突发事件；（四）物业管理与社区管理的衔接和配合；（五）需要协调的其他物业管理事项。
连续编号分项核对·列举事项的分项归属
-/
def check_4a45af942e52_74 : Rule :=
  ⟨"联席会议主要协调下列事项：", .candidate, ["业主委员会和有关部门不依法履行职责的情况", "物业服务人在履行退出程序以及交接工作中出现的问题", "物业服务区域内发生的突发事件", "物业管理与社区管理的衔接和配合", "需要协调的其他物业管理事项"]⟩
theorem rule_4a45af942e52_74 (e : Evidence) :
    confirmed check_4a45af942e52_74 e = true ↔ e.sameCase = true ∧ e.common check_4a45af942e52_74.head = .yes ∧
      (∃ s ∈ check_4a45af942e52_74.items, matched check_4a45af942e52_74 e s = true) ∧
      (requiresAll check_4a45af942e52_74.mode = true → ∀ s ∈ check_4a45af942e52_74.items, accounted check_4a45af942e52_74 e s = true) :=
  confirmed_iff check_4a45af942e52_74 e
set_option maxRecDepth 4096 in
example : tests check_4a45af942e52_74 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十七条（节选）　生活垃圾应当按照下列规定分类处理与资源化利用：（一）可回收物由资源化利用企业回收利用；（二）有害垃圾按照国家和省有关规定进行无害化处理；属于危险废物的，按照危险废物处理；（三）厨余垃圾采用制沼、堆肥、生物养殖或者高压脱水后焚烧等方式进行资源化利用或者无害化处理；（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_199caf521fb5_27 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类处理与资源化利用：", .candidate, ["可回收物由资源化利用企业回收利用", "有害垃圾按照国家和省有关规定进行无害化处理；属于危险废物的，按照危险废物处理", "厨余垃圾采用制沼、堆肥、生物养殖或者高压脱水后焚烧等方式进行资源化利用或者无害化处理", "其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理"]⟩
theorem rule_199caf521fb5_27 (e : Evidence) :
    confirmed check_199caf521fb5_27 e = true ↔ e.sameCase = true ∧ e.common check_199caf521fb5_27.head = .yes ∧
      (∃ s ∈ check_199caf521fb5_27.items, matched check_199caf521fb5_27 e s = true) ∧
      (requiresAll check_199caf521fb5_27.mode = true → ∀ s ∈ check_199caf521fb5_27.items, accounted check_199caf521fb5_27 e s = true) :=
  confirmed_iff check_199caf521fb5_27 e
set_option maxRecDepth 4096 in
example : tests check_199caf521fb5_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第四十一条（节选）　县级以上人民政府管道保护主管部门以及其他有关部门对管道保护进行监督检查时，可以行使下列职权：（一）进入现场进行检查，查阅、复制管道保护有关的记录和其他资料，向有关单位和人员了解情况；（二）对检查中发现的不符合管道保护要求的违法行为，当场予以纠正或者要求限期改正；（三）对检查中发现的事故隐患，确定能够立即排除的，责令立即排除；因条件限制无法立即排除的，责令限期排除。
连续编号分项核对·列举事项的分项归属
-/
def check_f8adb0b432aa_41 : Rule :=
  ⟨"县级以上人民政府管道保护主管部门以及其他有关部门对管道保护进行监督检查时，可以行使下列职权：", .candidate, ["进入现场进行检查，查阅、复制管道保护有关的记录和其他资料，向有关单位和人员了解情况", "对检查中发现的不符合管道保护要求的违法行为，当场予以纠正或者要求限期改正", "对检查中发现的事故隐患，确定能够立即排除的，责令立即排除；因条件限制无法立即排除的，责令限期排除"]⟩
theorem rule_f8adb0b432aa_41 (e : Evidence) :
    confirmed check_f8adb0b432aa_41 e = true ↔ e.sameCase = true ∧ e.common check_f8adb0b432aa_41.head = .yes ∧
      (∃ s ∈ check_f8adb0b432aa_41.items, matched check_f8adb0b432aa_41 e s = true) ∧
      (requiresAll check_f8adb0b432aa_41.mode = true → ∀ s ∈ check_f8adb0b432aa_41.items, accounted check_f8adb0b432aa_41 e s = true) :=
  confirmed_iff check_f8adb0b432aa_41 e
set_option maxRecDepth 4096 in
example : tests check_f8adb0b432aa_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第十三条（节选）　下列信息应当作为失信信息纳入信用主体的信用记录：（一）拒不缴纳依法应当缴纳的税款、社会保险费、行政事业性收费、政府性基金的；（二）违反法律、行政法规，提供虚假材料、隐瞒真实情况，损害社会管理秩序和公共利益的；（三）人民法院发布的失信被执行人信息；（四）能够反映信用主体信用状况的行政处罚、行政强制执行信息；（五）法律、行政法规和国家规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_f9a29fdd18d4_13 : Rule :=
  ⟨"下列信息应当作为失信信息纳入信用主体的信用记录：", .candidate, ["拒不缴纳依法应当缴纳的税款、社会保险费、行政事业性收费、政府性基金的", "违反法律、行政法规，提供虚假材料、隐瞒真实情况，损害社会管理秩序和公共利益的", "人民法院发布的失信被执行人信息", "能够反映信用主体信用状况的行政处罚、行政强制执行信息", "法律、行政法规和国家规定的其他事项"]⟩
theorem rule_f9a29fdd18d4_13 (e : Evidence) :
    confirmed check_f9a29fdd18d4_13 e = true ↔ e.sameCase = true ∧ e.common check_f9a29fdd18d4_13.head = .yes ∧
      (∃ s ∈ check_f9a29fdd18d4_13.items, matched check_f9a29fdd18d4_13 e s = true) ∧
      (requiresAll check_f9a29fdd18d4_13.mode = true → ∀ s ∈ check_f9a29fdd18d4_13.items, accounted check_f9a29fdd18d4_13 e s = true) :=
  confirmed_iff check_f9a29fdd18d4_13 e
set_option maxRecDepth 4096 in
example : tests check_f9a29fdd18d4_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第二十二条（节选）　县级以上人民政府有关部门可以根据履行职责的需要，在下列工作中通过公共信用信息平台查询、使用社会信用信息：（一）实施行政许可、行政处罚、行政强制、行政给付等；（二）政府采购、招标投标、资金和项目支持、国有土地使用权出让、资质认证、科研管理等；（三）国家工作人员招录、职务职级任命和晋升、岗位聘用；（四）表彰、奖励；（五）其他管理工作。
连续编号分项核对·列举事项的分项归属
-/
def check_f9a29fdd18d4_22 : Rule :=
  ⟨"县级以上人民政府有关部门可以根据履行职责的需要，在下列工作中通过公共信用信息平台查询、使用社会信用信息：", .candidate, ["实施行政许可、行政处罚、行政强制、行政给付等", "政府采购、招标投标、资金和项目支持、国有土地使用权出让、资质认证、科研管理等", "国家工作人员招录、职务职级任命和晋升、岗位聘用", "表彰、奖励", "其他管理工作"]⟩
theorem rule_f9a29fdd18d4_22 (e : Evidence) :
    confirmed check_f9a29fdd18d4_22 e = true ↔ e.sameCase = true ∧ e.common check_f9a29fdd18d4_22.head = .yes ∧
      (∃ s ∈ check_f9a29fdd18d4_22.items, matched check_f9a29fdd18d4_22 e s = true) ∧
      (requiresAll check_f9a29fdd18d4_22.mode = true → ∀ s ∈ check_f9a29fdd18d4_22.items, accounted check_f9a29fdd18d4_22 e s = true) :=
  confirmed_iff check_f9a29fdd18d4_22 e
set_option maxRecDepth 4096 in
example : tests check_f9a29fdd18d4_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第七条（节选）　劳动者享有下列职业卫生权利：（一）接受职业卫生知识培训；（二）获得职业病预防和治疗；（三）对违反本条例的行为进行检举和控告；（四）在作业场所职业危害因素浓度或者强度超过国家卫生标准而未采取治理措施又无必要的个体防护措施的时候，有权拒绝操作；（五）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_35c975c35eb8_7 : Rule :=
  ⟨"劳动者享有下列职业卫生权利：", .candidate, ["接受职业卫生知识培训", "获得职业病预防和治疗", "对违反本条例的行为进行检举和控告", "在作业场所职业危害因素浓度或者强度超过国家卫生标准而未采取治理措施又无必要的个体防护措施的时候，有权拒绝操作", "法律、法规规定的其他权利"]⟩
theorem rule_35c975c35eb8_7 (e : Evidence) :
    confirmed check_35c975c35eb8_7 e = true ↔ e.sameCase = true ∧ e.common check_35c975c35eb8_7.head = .yes ∧
      (∃ s ∈ check_35c975c35eb8_7.items, matched check_35c975c35eb8_7 e s = true) ∧
      (requiresAll check_35c975c35eb8_7.mode = true → ∀ s ∈ check_35c975c35eb8_7.items, accounted check_35c975c35eb8_7 e s = true) :=
  confirmed_iff check_35c975c35eb8_7 e
set_option maxRecDepth 4096 in
example : tests check_35c975c35eb8_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第九条（节选）　胶东调水工程的管理范围包括：（一）调水工程依法征收、征用的土地；（二）输水隧洞（含支洞）、地下输水管、暗渠；（三）使用现有河道作为输水渠道的，其管理范围为使用河道的管理范围。
连续编号分项核对·列举事项的分项归属
-/
def check_9575b7730ced_9 : Rule :=
  ⟨"胶东调水工程的管理范围包括：", .candidate, ["调水工程依法征收、征用的土地", "输水隧洞（含支洞）、地下输水管、暗渠", "使用现有河道作为输水渠道的，其管理范围为使用河道的管理范围"]⟩
theorem rule_9575b7730ced_9 (e : Evidence) :
    confirmed check_9575b7730ced_9 e = true ↔ e.sameCase = true ∧ e.common check_9575b7730ced_9.head = .yes ∧
      (∃ s ∈ check_9575b7730ced_9.items, matched check_9575b7730ced_9 e s = true) ∧
      (requiresAll check_9575b7730ced_9.mode = true → ∀ s ∈ check_9575b7730ced_9.items, accounted check_9575b7730ced_9 e s = true) :=
  confirmed_iff check_9575b7730ced_9 e
set_option maxRecDepth 4096 in
example : tests check_9575b7730ced_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第三十五条（节选）　省人民政府按照有关规定，通过财政补贴、价格调控、落实税收优惠政策等方式，鼓励和支持下列节能活动：（一）推广、使用节能照明器具等节能产品和新能源车辆；（二）生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺；（三）采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术；（四）开发利用生物质能、风能、太阳能、水能、地热能和海洋能等可再生能源；（五）在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、节能技术和产品；（六）对生产、生活中产生的废弃物进行综合利用；（七）节能服务机构按照市场机制参与节能技术改造和用能管理；（八）国家和省确定的其他节能活动。
连续编号分项核对·列举事项的分项归属
-/
def check_62624f09fc8b_35 : Rule :=
  ⟨"省人民政府按照有关规定，通过财政补贴、价格调控、落实税收优惠政策等方式，鼓励和支持下列节能活动：", .candidate, ["推广、使用节能照明器具等节能产品和新能源车辆", "生产、使用高效节能的电动机、锅炉、窑炉、风机、泵类等用能设备和生产工艺", "采用热电联产、余热余压利用、洁净煤以及先进的用能监测和控制等技术", "开发利用生物质能、风能、太阳能、水能、地热能和海洋能等可再生能源", "在新建、改建、扩建建筑工程和既有建筑节能改造中，使用节能建筑材料、节能技术和产品", "对生产、生活中产生的废弃物进行综合利用", "节能服务机构按照市场机制参与节能技术改造和用能管理", "国家和省确定的其他节能活动"]⟩
theorem rule_62624f09fc8b_35 (e : Evidence) :
    confirmed check_62624f09fc8b_35 e = true ↔ e.sameCase = true ∧ e.common check_62624f09fc8b_35.head = .yes ∧
      (∃ s ∈ check_62624f09fc8b_35.items, matched check_62624f09fc8b_35 e s = true) ∧
      (requiresAll check_62624f09fc8b_35.mode = true → ∀ s ∈ check_62624f09fc8b_35.items, accounted check_62624f09fc8b_35 e s = true) :=
  confirmed_iff check_62624f09fc8b_35 e
set_option maxRecDepth 4096 in
example : tests check_62624f09fc8b_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第八条（节选）　行政执法监督机关对下列行政执法行为实施监督：（一）行政处罚；（二）行政强制；（三）行政许可；（四）行政确认、行政登记；（五）行政征收、行政征用、行政收费；（六）行政给付；（七）行政裁决；（八）法律、法规、规章规定的其他行政执法行为。
连续编号分项核对·列举事项的分项归属
-/
def check_127d0f78f220_8 : Rule :=
  ⟨"行政执法监督机关对下列行政执法行为实施监督：", .candidate, ["行政处罚", "行政强制", "行政许可", "行政确认、行政登记", "行政征收、行政征用、行政收费", "行政给付", "行政裁决", "法律、法规、规章规定的其他行政执法行为"]⟩
theorem rule_127d0f78f220_8 (e : Evidence) :
    confirmed check_127d0f78f220_8 e = true ↔ e.sameCase = true ∧ e.common check_127d0f78f220_8.head = .yes ∧
      (∃ s ∈ check_127d0f78f220_8.items, matched check_127d0f78f220_8 e s = true) ∧
      (requiresAll check_127d0f78f220_8.mode = true → ∀ s ∈ check_127d0f78f220_8.items, accounted check_127d0f78f220_8 e s = true) :=
  confirmed_iff check_127d0f78f220_8 e
set_option maxRecDepth 4096 in
example : tests check_127d0f78f220_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第二十六条（节选）　符合规划的生态环境影响评价要求的具体建设项目，在编写生态环境影响报告书、生态环境影响报告表时，应当将规划的生态环境影响评价结论作为重要依据，并可以通过直接引用、减少生态环境影响评价章节等方式对下列内容进行简化：（一）区域环境质量现状、气象资料、水文地质资料和环保基础设施现状；（二）主要资源环境制约因素、现有环境问题以及解决方案；（三）政策符合性分析、选址环境可行性分析、资源承载力分析和跨区域环境影响。
连续编号分项核对·列举事项的分项归属
-/
def check_93c4d81f64b3_26 : Rule :=
  ⟨"符合规划的生态环境影响评价要求的具体建设项目，在编写生态环境影响报告书、生态环境影响报告表时，应当将规划的生态环境影响评价结论作为重要依据，并可以通过直接引用、减少生态环境影响评价章节等方式对下列内容进行简化：", .candidate, ["区域环境质量现状、气象资料、水文地质资料和环保基础设施现状", "主要资源环境制约因素、现有环境问题以及解决方案", "政策符合性分析、选址环境可行性分析、资源承载力分析和跨区域环境影响"]⟩
theorem rule_93c4d81f64b3_26 (e : Evidence) :
    confirmed check_93c4d81f64b3_26 e = true ↔ e.sameCase = true ∧ e.common check_93c4d81f64b3_26.head = .yes ∧
      (∃ s ∈ check_93c4d81f64b3_26.items, matched check_93c4d81f64b3_26 e s = true) ∧
      (requiresAll check_93c4d81f64b3_26.mode = true → ∀ s ∈ check_93c4d81f64b3_26.items, accounted check_93c4d81f64b3_26 e s = true) :=
  confirmed_iff check_93c4d81f64b3_26 e
set_option maxRecDepth 4096 in
example : tests check_93c4d81f64b3_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第七条（节选）　从事下列活动的，应当使用国家法定计量单位：（一）制发公文、公报、统计报表，发表学术论文和报告；（二）编播广播电视节目，出版发行图书、报刊、音像制品，制作发布广告、电子信息；（三）标注商品标识、价签，编制产品使用说明书；（四）印制票据、票证、帐册、证书；（五）制定标准、检定规程、技术规范以及其他技术文件；（六）出具检定、校准、检验、测试等计量、检测数据；（七）制造、修理、使用计量器具；（八）国家规定应当使用国家法定计量单位的其他活动。
连续编号分项核对·列举事项的分项归属
-/
def check_aa7b921a7565_7 : Rule :=
  ⟨"从事下列活动的，应当使用国家法定计量单位：", .candidate, ["制发公文、公报、统计报表，发表学术论文和报告", "编播广播电视节目，出版发行图书、报刊、音像制品，制作发布广告、电子信息", "标注商品标识、价签，编制产品使用说明书", "印制票据、票证、帐册、证书", "制定标准、检定规程、技术规范以及其他技术文件", "出具检定、校准、检验、测试等计量、检测数据", "制造、修理、使用计量器具", "国家规定应当使用国家法定计量单位的其他活动"]⟩
theorem rule_aa7b921a7565_7 (e : Evidence) :
    confirmed check_aa7b921a7565_7 e = true ↔ e.sameCase = true ∧ e.common check_aa7b921a7565_7.head = .yes ∧
      (∃ s ∈ check_aa7b921a7565_7.items, matched check_aa7b921a7565_7 e s = true) ∧
      (requiresAll check_aa7b921a7565_7.mode = true → ∀ s ∈ check_aa7b921a7565_7.items, accounted check_aa7b921a7565_7 e s = true) :=
  confirmed_iff check_aa7b921a7565_7 e
set_option maxRecDepth 4096 in
example : tests check_aa7b921a7565_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十七条（节选）　从事下列活动，应当征得铁路运输企业同意，签订安全保护协议，并由铁路运输企业对施工现场进行安全监督：（一）在铁路线路安全保护区内，新建、改建、扩建建筑物、构筑物等设施；（二）在铁路线路安全保护区内，取土、挖砂、挖沟、采空作业或者临时堆放、悬挂物品；（三）在铁路线路安全保护区内，架设或者埋置电力、通信线路电缆、管道设施、穿凿通过铁路路基的地下坑道。
连续编号分项核对·列举事项的分项归属
-/
def check_643007594580_27 : Rule :=
  ⟨"从事下列活动，应当征得铁路运输企业同意，签订安全保护协议，并由铁路运输企业对施工现场进行安全监督：", .candidate, ["在铁路线路安全保护区内，新建、改建、扩建建筑物、构筑物等设施", "在铁路线路安全保护区内，取土、挖砂、挖沟、采空作业或者临时堆放、悬挂物品", "在铁路线路安全保护区内，架设或者埋置电力、通信线路电缆、管道设施、穿凿通过铁路路基的地下坑道"]⟩
theorem rule_643007594580_27 (e : Evidence) :
    confirmed check_643007594580_27 e = true ↔ e.sameCase = true ∧ e.common check_643007594580_27.head = .yes ∧
      (∃ s ∈ check_643007594580_27.items, matched check_643007594580_27 e s = true) ∧
      (requiresAll check_643007594580_27.mode = true → ∀ s ∈ check_643007594580_27.items, accounted check_643007594580_27 e s = true) :=
  confirmed_iff check_643007594580_27 e
set_option maxRecDepth 4096 in
example : tests check_643007594580_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第六条（节选）　西海岸新区管理委员会是青岛市人民政府的派出机构，负责西海岸新区的管理工作，并依法履行下列职责：（一）制定并实施西海岸新区各项管理制度;（二）行使省人民政府、青岛市人民政府授权或者委托的省级、市级行政管理权限，履行相关行政许可、监督检查、行政处罚等监督管理职责；（三）组织编制西海岸新区相关规划，按程序报经批准后实施；（四）按照管理权限审查批准西海岸新区内各经济功能区的发展规划和产业规划；（五）组织建设、管理西海岸新区基础设施和公共设施；（六）筹集、管理和使用西海岸新区建设发展资金；（七）省和青岛市人民政府赋予的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_6408202c07ad_6 : Rule :=
  ⟨"西海岸新区管理委员会是青岛市人民政府的派出机构，负责西海岸新区的管理工作，并依法履行下列职责：", .role, ["制定并实施西海岸新区各项管理制度", "行使省人民政府、青岛市人民政府授权或者委托的省级、市级行政管理权限，履行相关行政许可、监督检查、行政处罚等监督管理职责", "组织编制西海岸新区相关规划，按程序报经批准后实施", "按照管理权限审查批准西海岸新区内各经济功能区的发展规划和产业规划", "组织建设、管理西海岸新区基础设施和公共设施", "筹集、管理和使用西海岸新区建设发展资金", "省和青岛市人民政府赋予的其他职责"]⟩
theorem rule_6408202c07ad_6 (e : Evidence) :
    confirmed check_6408202c07ad_6 e = true ↔ e.sameCase = true ∧ e.common check_6408202c07ad_6.head = .yes ∧
      (∃ s ∈ check_6408202c07ad_6.items, matched check_6408202c07ad_6 e s = true) ∧
      (requiresAll check_6408202c07ad_6.mode = true → ∀ s ∈ check_6408202c07ad_6.items, accounted check_6408202c07ad_6 e s = true) :=
  confirmed_iff check_6408202c07ad_6 e
set_option maxRecDepth 4096 in
example : tests check_6408202c07ad_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第十九条（节选）　食品小作坊不得生产加工下列产品：（一）乳制品、罐头制品、果冻、冷冻饮品、酒类、饮料（含瓶、桶装饮用水）、酱油、食醋、预包装肉制品；（二）保健食品、婴幼儿配方食品、特殊医学用途配方食品和其他专供特定人群的主辅食品；（三）食品添加剂；（四）国家和省、设区的市禁止生产加工的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_9ca261700e48_19 : Rule :=
  ⟨"食品小作坊不得生产加工下列产品：", .prohibited, ["乳制品、罐头制品、果冻、冷冻饮品、酒类、饮料（含瓶、桶装饮用水）、酱油、食醋、预包装肉制品", "保健食品、婴幼儿配方食品、特殊医学用途配方食品和其他专供特定人群的主辅食品", "食品添加剂", "国家和省、设区的市禁止生产加工的其他食品"]⟩
theorem rule_9ca261700e48_19 (e : Evidence) :
    confirmed check_9ca261700e48_19 e = true ↔ e.sameCase = true ∧ e.common check_9ca261700e48_19.head = .yes ∧
      (∃ s ∈ check_9ca261700e48_19.items, matched check_9ca261700e48_19 e s = true) ∧
      (requiresAll check_9ca261700e48_19.mode = true → ∀ s ∈ check_9ca261700e48_19.items, accounted check_9ca261700e48_19 e s = true) :=
  confirmed_iff check_9ca261700e48_19 e
set_option maxRecDepth 4096 in
example : tests check_9ca261700e48_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十条（节选）　食品摊点不得经营下列食品：（一）保健食品、婴幼儿配方食品、特殊医学用途配方食品和其他专供特定人群的主辅食品；（二）裱花蛋糕、生食水产品、散装酒、现制乳制品、散装食醋、散装酱油、散装食用油；（三）国家和省、设区的市规定禁止经营的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_9ca261700e48_30 : Rule :=
  ⟨"食品摊点不得经营下列食品：", .prohibited, ["保健食品、婴幼儿配方食品、特殊医学用途配方食品和其他专供特定人群的主辅食品", "裱花蛋糕、生食水产品、散装酒、现制乳制品、散装食醋、散装酱油、散装食用油", "国家和省、设区的市规定禁止经营的其他食品"]⟩
theorem rule_9ca261700e48_30 (e : Evidence) :
    confirmed check_9ca261700e48_30 e = true ↔ e.sameCase = true ∧ e.common check_9ca261700e48_30.head = .yes ∧
      (∃ s ∈ check_9ca261700e48_30.items, matched check_9ca261700e48_30 e s = true) ∧
      (requiresAll check_9ca261700e48_30.mode = true → ∀ s ∈ check_9ca261700e48_30.items, accounted check_9ca261700e48_30 e s = true) :=
  confirmed_iff check_9ca261700e48_30 e
set_option maxRecDepth 4096 in
example : tests check_9ca261700e48_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十五条（节选）　县（市、区）人民政府食品药品监督管理部门在履行职责时，有权依法采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品、使用的食品添加剂进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料；（四）查封、扣押有证据证明不符合食品安全标准或者存在安全隐患的食品，以及用于违法生产经营的食品、食品添加剂、食品相关产品；（五）查封违法从事食品生产经营活动的场所。
连续编号分项核对·列举事项的分项归属
-/
def check_9ca261700e48_35 : Rule :=
  ⟨"县（市、区）人民政府食品药品监督管理部门在履行职责时，有权依法采取下列措施：", .candidate, ["进入生产经营场所实施现场检查", "对生产经营的食品、使用的食品添加剂进行抽样检验", "查阅、复制有关合同、票据、账簿以及其他有关资料", "查封、扣押有证据证明不符合食品安全标准或者存在安全隐患的食品，以及用于违法生产经营的食品、食品添加剂、食品相关产品", "查封违法从事食品生产经营活动的场所"]⟩
theorem rule_9ca261700e48_35 (e : Evidence) :
    confirmed check_9ca261700e48_35 e = true ↔ e.sameCase = true ∧ e.common check_9ca261700e48_35.head = .yes ∧
      (∃ s ∈ check_9ca261700e48_35.items, matched check_9ca261700e48_35 e s = true) ∧
      (requiresAll check_9ca261700e48_35.mode = true → ∀ s ∈ check_9ca261700e48_35.items, accounted check_9ca261700e48_35 e s = true) :=
  confirmed_iff check_9ca261700e48_35 e
set_option maxRecDepth 4096 in
example : tests check_9ca261700e48_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第三十一条（节选）　黄河河道各类工程的管理范围，由当地县级以上人民政府按照下列规定划定：（一）堤防护堤地、控导（护滩）工程护坝地的宽度，按照国家和省人民政府有关规定划定；其宽度超过有关规定的，按现有宽度划定；（二）险工、滚河防护工程护坝地的宽度，上下游两侧均为十米；（三）各类涵闸的管理范围为上游防冲槽至下游防冲槽后一百米，渠道坡脚两侧各二十五米。
连续编号分项核对·列举事项的分项归属
-/
def check_538932b88f87_31 : Rule :=
  ⟨"黄河河道各类工程的管理范围，由当地县级以上人民政府按照下列规定划定：", .candidate, ["堤防护堤地、控导（护滩）工程护坝地的宽度，按照国家和省人民政府有关规定划定；其宽度超过有关规定的，按现有宽度划定", "险工、滚河防护工程护坝地的宽度，上下游两侧均为十米", "各类涵闸的管理范围为上游防冲槽至下游防冲槽后一百米，渠道坡脚两侧各二十五米"]⟩
theorem rule_538932b88f87_31 (e : Evidence) :
    confirmed check_538932b88f87_31 e = true ↔ e.sameCase = true ∧ e.common check_538932b88f87_31.head = .yes ∧
      (∃ s ∈ check_538932b88f87_31.items, matched check_538932b88f87_31 e s = true) ∧
      (requiresAll check_538932b88f87_31.mode = true → ∀ s ∈ check_538932b88f87_31.items, accounted check_538932b88f87_31 e s = true) :=
  confirmed_iff check_538932b88f87_31 e
set_option maxRecDepth 4096 in
example : tests check_538932b88f87_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
