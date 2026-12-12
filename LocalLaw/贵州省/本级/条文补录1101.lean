import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第三十条（节选）　工业和信息化、教育、科技、市场监管等部门应当推动和支持中小企业与高等学校、科研机构等开展产学研项目交流合作，推进科技成果转移转化。
并列两项任务
-/
def check_65b7053ef4fc_30 : Rule := ⟨"工业和信息化、教育、科技、市场监管等部门", "推动和支持中小企业与高等学校、科研机构等开展产学研项目交流合作", "推进科技成果转移转化", []⟩
theorem rule_65b7053ef4fc_30 (x : Record) :
    review check_65b7053ef4fc_30 x = .missing ↔ gap check_65b7053ef4fc_30 x :=
  missing_iff check_65b7053ef4fc_30 x
example : tests check_65b7053ef4fc_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三十五条（节选）　磷矿开采企业应当建设完善矿井水、矿坑积水、弃渣（土）场以及尾矿库淋溶水、地坪冲洗水收集处理设施，加强矿区、堆料场扬尘管理，落实矿山生态恢复措施。
并列三项任务
-/
def check_560d0390d2af_35 : Rule := ⟨"磷矿开采企业", "建设完善矿井水、矿坑积水、弃渣（土）场以及尾矿库淋溶水、地坪冲洗水收集处理设施", "加强矿区、堆料场扬尘管理", ["落实矿山生态恢复措施"]⟩
theorem rule_560d0390d2af_35 (x : Record) :
    review check_560d0390d2af_35 x = .missing ↔ gap check_560d0390d2af_35 x :=
  missing_iff check_560d0390d2af_35 x
example : tests check_560d0390d2af_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第四十一条（节选）　乌江流域县级以上人民政府应当安排资金，支持城乡生活垃圾分类收集、集中转运和处理设施正常运营。
并列两项任务
-/
def check_560d0390d2af_41 : Rule := ⟨"乌江流域县级以上人民政府", "安排资金", "支持城乡生活垃圾分类收集、集中转运和处理设施正常运营", []⟩
theorem rule_560d0390d2af_41 (x : Record) :
    review check_560d0390d2af_41 x = .missing ↔ gap check_560d0390d2af_41 x :=
  missing_iff check_560d0390d2af_41 x
example : tests check_560d0390d2af_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第五十七条（节选）　乌江流域县级以上人民政府应当推动钢铁、石油、化工、有色金属、建材、船舶等产业升级改造，提升技术装备水平；
并列两项任务
-/
def check_560d0390d2af_57 : Rule := ⟨"乌江流域县级以上人民政府", "推动钢铁、石油、化工、有色金属、建材、船舶等产业升级改造", "提升技术装备水平", []⟩
theorem rule_560d0390d2af_57 (x : Record) :
    review check_560d0390d2af_57 x = .missing ↔ gap check_560d0390d2af_57 x :=
  missing_iff check_560d0390d2af_57 x
example : tests check_560d0390d2af_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第十二条（节选）　省人民政府住房城乡建设主管部门应当指导市州、县级人民政府住房城乡建设主管部门编印农村村民住宅建设通用图集，完善农村房屋建设技术标准和规范，加强对农村住房设计的指导。
并列三项任务
-/
def check_3d4c7a530326_12 : Rule := ⟨"省人民政府住房城乡建设主管部门", "指导市州、县级人民政府住房城乡建设主管部门编印农村村民住宅建设通用图集", "完善农村房屋建设技术标准和规范", ["加强对农村住房设计的指导"]⟩
theorem rule_3d4c7a530326_12 (x : Record) :
    review check_3d4c7a530326_12 x = .missing ↔ gap check_3d4c7a530326_12 x :=
  missing_iff check_3d4c7a530326_12 x
example : tests check_3d4c7a530326_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二十条（节选）　省人民政府市场监管、农业农村等部门应当加强农业标准化、规模化生产，完善农产品质量安全检验检测体系、标准体系、追溯体系、执法体系，健全产地准出市场准入衔接机制，加强农产品质量安全和食品安全全过程监管。
并列四项任务
-/
def check_3d4c7a530326_20 : Rule := ⟨"省人民政府市场监管、农业农村等部门", "加强农业标准化、规模化生产", "完善农产品质量安全检验检测体系、标准体系、追溯体系、执法体系", ["健全产地准出市场准入衔接机制", "加强农产品质量安全和食品安全全过程监管"]⟩
theorem rule_3d4c7a530326_20 (x : Record) :
    review check_3d4c7a530326_20 x = .missing ↔ gap check_3d4c7a530326_20 x :=
  missing_iff check_3d4c7a530326_20 x
example : tests check_3d4c7a530326_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二十三条（节选）　省人民政府农业农村主管部门以及相关单位应当支持适合贵州实际的农机装备研发、生产、推广、应用，加快建设山地农机装备技术创新平台，引进、发展山地适用小型农机装备，发展山地农机装备制造业；
并列四项任务
-/
def check_3d4c7a530326_23 : Rule := ⟨"省人民政府农业农村主管部门以及相关单位", "支持适合贵州实际的农机装备研发、生产、推广、应用", "加快建设山地农机装备技术创新平台", ["引进、发展山地适用小型农机装备", "发展山地农机装备制造业"]⟩
theorem rule_3d4c7a530326_23 (x : Record) :
    review check_3d4c7a530326_23 x = .missing ↔ gap check_3d4c7a530326_23 x :=
  missing_iff check_3d4c7a530326_23 x
example : tests check_3d4c7a530326_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二十五条（节选）　各级人民政府应当保护和开发红色文化、农耕文化、民族文化等乡村文化旅游资源，加强数字化转化和产品化开发，培育乡村特色文化旅游品牌；
并列三项任务
-/
def check_3d4c7a530326_25 : Rule := ⟨"各级人民政府", "保护和开发红色文化、农耕文化、民族文化等乡村文化旅游资源", "加强数字化转化和产品化开发", ["培育乡村特色文化旅游品牌"]⟩
theorem rule_3d4c7a530326_25 (x : Record) :
    review check_3d4c7a530326_25 x = .missing ↔ gap check_3d4c7a530326_25 x :=
  missing_iff check_3d4c7a530326_25 x
example : tests check_3d4c7a530326_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当加强农村医疗卫生队伍建设，加强农村全科医生培养和注册，充实乡镇卫生院医疗卫生人员，推进乡镇卫生院医疗卫生人员县聘乡用、村医乡聘村用；
并列四项任务
-/
def check_3d4c7a530326_35 : Rule := ⟨"县级以上人民政府及其有关部门", "加强农村医疗卫生队伍建设", "加强农村全科医生培养和注册", ["充实乡镇卫生院医疗卫生人员", "推进乡镇卫生院医疗卫生人员县聘乡用、村医乡聘村用"]⟩
theorem rule_3d4c7a530326_35 (x : Record) :
    review check_3d4c7a530326_35 x = .missing ↔ gap check_3d4c7a530326_35 x :=
  missing_iff check_3d4c7a530326_35 x
example : tests check_3d4c7a530326_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第四十二条（节选）　省人民政府应当加强农村生态建设，优化调整生态用地布局，推动实施重大生态保护和修复工程,统筹开展山水林田湖草系统治理和流域综合治理；
并列三项任务
-/
def check_3d4c7a530326_42 : Rule := ⟨"省人民政府", "加强农村生态建设", "优化调整生态用地布局", ["推动实施重大生态保护和修复工程,统筹开展山水林田湖草系统治理和流域综合治理"]⟩
theorem rule_3d4c7a530326_42 (x : Record) :
    review check_3d4c7a530326_42 x = .missing ↔ gap check_3d4c7a530326_42 x :=
  missing_iff check_3d4c7a530326_42 x
example : tests check_3d4c7a530326_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第四十七条（节选）　农村基层群众性自治组织应当健全村级议事协商制度，发挥自治章程、村规民约以及德高望重者在乡村治理中的积极作用，引导村民有序参与村务管理和乡村建设。
并列三项任务
-/
def check_3d4c7a530326_47 : Rule := ⟨"农村基层群众性自治组织", "健全村级议事协商制度", "发挥自治章程、村规民约以及德高望重者在乡村治理中的积极作用", ["引导村民有序参与村务管理和乡村建设"]⟩
theorem rule_3d4c7a530326_47 (x : Record) :
    review check_3d4c7a530326_47 x = .missing ↔ gap check_3d4c7a530326_47 x :=
  missing_iff check_3d4c7a530326_47 x
example : tests check_3d4c7a530326_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第四十九条（节选）　县级以上人民政府应当加强基层群团组织建设，发挥其联系群众、团结群众、组织群众参与民主管理和民主监督的作用；
并列两项任务
-/
def check_3d4c7a530326_49 : Rule := ⟨"县级以上人民政府", "加强基层群团组织建设", "发挥其联系群众、团结群众、组织群众参与民主管理和民主监督的作用", []⟩
theorem rule_3d4c7a530326_49 (x : Record) :
    review check_3d4c7a530326_49 x = .missing ↔ gap check_3d4c7a530326_49 x :=
  missing_iff check_3d4c7a530326_49 x
example : tests check_3d4c7a530326_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第五十七条（节选）　各级人民政府应当加强数字政府建设，推进乡村管理服务数字化；
并列两项任务
-/
def check_3d4c7a530326_57 : Rule := ⟨"各级人民政府", "加强数字政府建设", "推进乡村管理服务数字化", []⟩
theorem rule_3d4c7a530326_57 (x : Record) :
    review check_3d4c7a530326_57 x = .missing ↔ gap check_3d4c7a530326_57 x :=
  missing_iff check_3d4c7a530326_57 x
example : tests check_3d4c7a530326_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第六十三条（节选）　县级以上人民政府应当优化金融扶持措施，实行金融支持乡村振兴考核评估制度，鼓励和支持金融机构为乡村振兴提供金融产品和服务；
并列三项任务
-/
def check_3d4c7a530326_63 : Rule := ⟨"县级以上人民政府", "优化金融扶持措施", "实行金融支持乡村振兴考核评估制度", ["鼓励和支持金融机构为乡村振兴提供金融产品和服务"]⟩
theorem rule_3d4c7a530326_63 (x : Record) :
    review check_3d4c7a530326_63 x = .missing ↔ gap check_3d4c7a530326_63 x :=
  missing_iff check_3d4c7a530326_63 x
example : tests check_3d4c7a530326_63 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十八条（节选）　职工代表大会代表应当遵守法律、法规、政策和企业的规章制度，提高自身素质和参与企业民主管理的能力；
并列两项任务
-/
def check_4217b32fbe9f_18 : Rule := ⟨"职工代表大会代表", "遵守法律、法规、政策和企业的规章制度", "提高自身素质和参与企业民主管理的能力", []⟩
theorem rule_4217b32fbe9f_18 (x : Record) :
    review check_4217b32fbe9f_18 x = .missing ↔ gap check_4217b32fbe9f_18 x :=
  missing_iff check_4217b32fbe9f_18 x
example : tests check_4217b32fbe9f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十九条（节选）　人民法院应当优化破产流程，提高破产案件审判效率，完善执行与破产的信息交流和共享机制，推进执行与破产工作的有效衔接，探索建立重整识别、预重整等破产拯救机制，完善市场主体救治和退出机制。
并列六项任务
-/
def check_dfdc5c01499e_39 : Rule := ⟨"人民法院", "优化破产流程", "提高破产案件审判效率", ["完善执行与破产的信息交流和共享机制", "推进执行与破产工作的有效衔接", "探索建立重整识别、预重整等破产拯救机制", "完善市场主体救治和退出机制"]⟩
theorem rule_dfdc5c01499e_39 (x : Record) :
    review check_dfdc5c01499e_39 x = .missing ↔ gap check_dfdc5c01499e_39 x :=
  missing_iff check_dfdc5c01499e_39 x
example : tests check_dfdc5c01499e_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第五十条（节选）　海关、商务等有关部门应当落实国家精简进出口监管证件和优化办证程序的要求，优化口岸通关流程和作业方式，推广应用进出口申报、检验、税费报缴、保证保险等环节的便利化措施；
并列三项任务
-/
def check_dfdc5c01499e_50 : Rule := ⟨"海关、商务等有关部门", "落实国家精简进出口监管证件和优化办证程序的要求", "优化口岸通关流程和作业方式", ["推广应用进出口申报、检验、税费报缴、保证保险等环节的便利化措施"]⟩
theorem rule_dfdc5c01499e_50 (x : Record) :
    review check_dfdc5c01499e_50 x = .missing ↔ gap check_dfdc5c01499e_50 x :=
  missing_iff check_dfdc5c01499e_50 x
example : tests check_dfdc5c01499e_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第十五条（节选）　体育、教育部门和学校应当组织开展青少年和学校体育活动，普及科学运动常识，构建学校、家庭、社区相结合的青少年和学校体育活动体系，推进校际优质体育课程、师资、场地等资源共享。
并列四项任务
-/
def check_c455b91e5b79_15 : Rule := ⟨"体育、教育部门和学校", "组织开展青少年和学校体育活动", "普及科学运动常识", ["构建学校、家庭、社区相结合的青少年和学校体育活动体系", "推进校际优质体育课程、师资、场地等资源共享"]⟩
theorem rule_c455b91e5b79_15 (x : Record) :
    review check_c455b91e5b79_15 x = .missing ↔ gap check_c455b91e5b79_15 x :=
  missing_iff check_c455b91e5b79_15 x
example : tests check_c455b91e5b79_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第八条（节选）　省人民政府科学技术、经济和信息化等主管部门应当建立国防科技工业成果信息与推广转化平台，推动国防科技成果与民用领域科技成果的双向转化。
并列两项任务
-/
def check_cbe903034ad2_8 : Rule := ⟨"省人民政府科学技术、经济和信息化等主管部门", "建立国防科技工业成果信息与推广转化平台", "推动国防科技成果与民用领域科技成果的双向转化", []⟩
theorem rule_cbe903034ad2_8 (x : Record) :
    review check_cbe903034ad2_8 x = .missing ↔ gap check_cbe903034ad2_8 x :=
  missing_iff check_cbe903034ad2_8 x
example : tests check_cbe903034ad2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第三十条（节选）　省人民政府及其有关部门应当支持数据交易场所的信息基础设施建设，建立健全数据交易管理制度，规范数据交易行为，加强对数据交易服务机构的监督管理；
并列四项任务
-/
def check_ab2b47c563df_30 : Rule := ⟨"省人民政府及其有关部门", "支持数据交易场所的信息基础设施建设", "建立健全数据交易管理制度", ["规范数据交易行为", "加强对数据交易服务机构的监督管理"]⟩
theorem rule_ab2b47c563df_30 (x : Record) :
    review check_ab2b47c563df_30 x = .missing ↔ gap check_ab2b47c563df_30 x :=
  missing_iff check_ab2b47c563df_30 x
example : tests check_ab2b47c563df_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第三十一条（节选）　省人民政府及其有关部门应当加强信息基础设施领域跨省域合作，建立东西部算力互补协作服务、协同创新机制，推进算力服务体系建设；
并列三项任务
-/
def check_ab2b47c563df_31 : Rule := ⟨"省人民政府及其有关部门", "加强信息基础设施领域跨省域合作", "建立东西部算力互补协作服务、协同创新机制", ["推进算力服务体系建设"]⟩
theorem rule_ab2b47c563df_31 (x : Record) :
    review check_ab2b47c563df_31 x = .missing ↔ gap check_ab2b47c563df_31 x :=
  missing_iff check_ab2b47c563df_31 x
example : tests check_ab2b47c563df_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第三十三条（节选）　各级文化和旅游主管部门、教育主管部门应当采取措施，推动优秀传统文化、社会主义先进文化、以长征文化为代表的红色文化、民族文化、生态文化、历史文化和艺术欣赏、科普活动等进校园。
并列两项任务
-/
def check_9e8339ab0789_33 : Rule := ⟨"各级文化和旅游主管部门、教育主管部门", "采取措施", "推动优秀传统文化、社会主义先进文化、以长征文化为代表的红色文化、民族文化、生态文化、历史文化和艺术欣赏、科普活动等进校园", []⟩
theorem rule_9e8339ab0789_33 (x : Record) :
    review check_9e8339ab0789_33 x = .missing ↔ gap check_9e8339ab0789_33 x :=
  missing_iff check_9e8339ab0789_33 x
example : tests check_9e8339ab0789_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第四十三条（节选）　文化和旅游、新闻出版、广播电视、电影、体育等主管部门应当加强公共文化服务机构从业人员岗位培训，提高从业人员的职业素养和服务能力。
并列两项任务
-/
def check_9e8339ab0789_43 : Rule := ⟨"文化和旅游、新闻出版、广播电视、电影、体育等主管部门", "加强公共文化服务机构从业人员岗位培训", "提高从业人员的职业素养和服务能力", []⟩
theorem rule_9e8339ab0789_43 (x : Record) :
    review check_9e8339ab0789_43 x = .missing ↔ gap check_9e8339ab0789_43 x :=
  missing_iff check_9e8339ab0789_43 x
example : tests check_9e8339ab0789_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十六条（节选）　公证机构应当健全财务制度，加强经费管理，建立事业发展基金、赔偿基金和福利基金；
并列三项任务
-/
def check_a9b8c7ab3dbf_36 : Rule := ⟨"公证机构", "健全财务制度", "加强经费管理", ["建立事业发展基金、赔偿基金和福利基金"]⟩
theorem rule_a9b8c7ab3dbf_36 (x : Record) :
    review check_a9b8c7ab3dbf_36 x = .missing ↔ gap check_a9b8c7ab3dbf_36 x :=
  missing_iff check_a9b8c7ab3dbf_36 x
example : tests check_a9b8c7ab3dbf_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第七十八条（节选）　养老服务行业组织应当加强行业自律和诚信建设，制定行业服务规范，提升服务质量。
并列三项任务
-/
def check_452161a4cf5b_78 : Rule := ⟨"养老服务行业组织", "加强行业自律和诚信建设", "制定行业服务规范", ["提升服务质量"]⟩
theorem rule_452161a4cf5b_78 (x : Record) :
    review check_452161a4cf5b_78 x = .missing ↔ gap check_452161a4cf5b_78 x :=
  missing_iff check_452161a4cf5b_78 x
example : tests check_452161a4cf5b_78 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第十四条（节选）　省人民政府及其农业农村、科技、教育等有关部门应当支持科研院所和高等院校重点开展育种的基础性、前沿性和应用技术研究以及生物育种技术研究，支持常规作物育种、无性繁殖材料选育等公益性研究。
并列两项任务
-/
def check_b2202d0dd9e2_14 : Rule := ⟨"省人民政府及其农业农村、科技、教育等有关部门", "支持科研院所和高等院校重点开展育种的基础性、前沿性和应用技术研究以及生物育种技术研究", "支持常规作物育种、无性繁殖材料选育等公益性研究", []⟩
theorem rule_b2202d0dd9e2_14 (x : Record) :
    review check_b2202d0dd9e2_14 x = .missing ↔ gap check_b2202d0dd9e2_14 x :=
  missing_iff check_b2202d0dd9e2_14 x
example : tests check_b2202d0dd9e2_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第六条（节选）　各级人民代表大会常务委员会应当扩大人民代表大会代表对监督工作的参与，充分发挥代表作用。
并列两项任务
-/
def check_dd21c7ed0347_6 : Rule := ⟨"各级人民代表大会常务委员会", "扩大人民代表大会代表对监督工作的参与", "充分发挥代表作用", []⟩
theorem rule_dd21c7ed0347_6 (x : Record) :
    review check_dd21c7ed0347_6 x = .missing ↔ gap check_dd21c7ed0347_6 x :=
  missing_iff check_dd21c7ed0347_6 x
example : tests check_dd21c7ed0347_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第五十九条（节选）　县级人民代表大会常务委员会应当加强对乡镇人民代表大会备案审查工作的指导，推动乡镇人民代表大会和人民政府完善备案审查制度。
并列两项任务
-/
def check_934a29169caa_59 : Rule := ⟨"县级人民代表大会常务委员会", "加强对乡镇人民代表大会备案审查工作的指导", "推动乡镇人民代表大会和人民政府完善备案审查制度", []⟩
theorem rule_934a29169caa_59 (x : Record) :
    review check_934a29169caa_59 x = .missing ↔ gap check_934a29169caa_59 x :=
  missing_iff check_934a29169caa_59 x
example : tests check_934a29169caa_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第六条（节选）　燃气管理部门应当运用信息技术手段，提高燃气行业安全监管能力；
并列两项任务
-/
def check_fd9490a6d090_6 : Rule := ⟨"燃气管理部门", "运用信息技术手段", "提高燃气行业安全监管能力", []⟩
theorem rule_fd9490a6d090_6 (x : Record) :
    review check_fd9490a6d090_6 x = .missing ↔ gap check_fd9490a6d090_6 x :=
  missing_iff check_fd9490a6d090_6 x
example : tests check_fd9490a6d090_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第三十七条（节选）　省人民政府有关行政主管部门应当引进和支持信息技术企业为气瓶质量安全追溯管理提供技术服务，培育多元化信息技术服务市场体系。
并列两项任务
-/
def check_fd9490a6d090_37 : Rule := ⟨"省人民政府有关行政主管部门", "引进和支持信息技术企业为气瓶质量安全追溯管理提供技术服务", "培育多元化信息技术服务市场体系", []⟩
theorem rule_fd9490a6d090_37 (x : Record) :
    review check_fd9490a6d090_37 x = .missing ↔ gap check_fd9490a6d090_37 x :=
  missing_iff check_fd9490a6d090_37 x
example : tests check_fd9490a6d090_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第二十三条（节选）　各级人民政府及有关部门应当加强旅游通道、公共服务设施等旅游基础设施建设，建立健全旅游信息咨询、安全保障等服务体系，改善贫困地区旅游发展环境和发展能力；
并列三项任务
-/
def check_fbfe4831ebdb_23 : Rule := ⟨"各级人民政府及有关部门", "加强旅游通道、公共服务设施等旅游基础设施建设", "建立健全旅游信息咨询、安全保障等服务体系", ["改善贫困地区旅游发展环境和发展能力"]⟩
theorem rule_fbfe4831ebdb_23 (x : Record) :
    review check_fbfe4831ebdb_23 x = .missing ↔ gap check_fbfe4831ebdb_23 x :=
  missing_iff check_fbfe4831ebdb_23 x
example : tests check_fbfe4831ebdb_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十七条（节选）　有关部门和单位应当发挥各自优势，组织资金、项目、技术、市场、培训等资源，帮助贫困地区和贫困人口发展经济社会事业。
并列三项任务
-/
def check_fbfe4831ebdb_37 : Rule := ⟨"有关部门和单位", "发挥各自优势", "组织资金、项目、技术、市场、培训等资源", ["帮助贫困地区和贫困人口发展经济社会事业"]⟩
theorem rule_fbfe4831ebdb_37 (x : Record) :
    review check_fbfe4831ebdb_37 x = .missing ↔ gap check_fbfe4831ebdb_37 x :=
  missing_iff check_fbfe4831ebdb_37 x
example : tests check_fbfe4831ebdb_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第十五条（节选）　省人民政府数据主管部门应当推进人口、法人、宏观经济、电子证照、地理空间信息等基础数据库建设和动态更新，推动基础数据库依法共建共享。
并列两项任务
-/
def check_825fbb2010b8_15 : Rule := ⟨"省人民政府数据主管部门", "推进人口、法人、宏观经济、电子证照、地理空间信息等基础数据库建设和动态更新", "推动基础数据库依法共建共享", []⟩
theorem rule_825fbb2010b8_15 (x : Record) :
    review check_825fbb2010b8_15 x = .missing ↔ gap check_825fbb2010b8_15 x :=
  missing_iff check_825fbb2010b8_15 x
example : tests check_825fbb2010b8_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十九条（节选）　技防系统的设计、施工、验收、维修、建设和使用单位应当妥善保管技防系统的设计图纸和相关资料，制定安全保密制度。
并列两项任务
-/
def check_5f40d56fd4fe_19 : Rule := ⟨"技防系统的设计、施工、验收、维修、建设和使用单位", "妥善保管技防系统的设计图纸和相关资料", "制定安全保密制度", []⟩
theorem rule_5f40d56fd4fe_19 (x : Record) :
    review check_5f40d56fd4fe_19 x = .missing ↔ gap check_5f40d56fd4fe_19 x :=
  missing_iff check_5f40d56fd4fe_19 x
example : tests check_5f40d56fd4fe_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五十二条（节选）　乡、镇人民政府和街道办事处、开发区等功能区管理机构应当制定相应的生产安全事故应急救援预案，协助人民政府及其有关部门依法履行生产安全事故应急工作职责。
并列两项任务
-/
def check_440172a91365_52 : Rule := ⟨"乡、镇人民政府和街道办事处、开发区等功能区管理机构", "制定相应的生产安全事故应急救援预案", "协助人民政府及其有关部门依法履行生产安全事故应急工作职责", []⟩
theorem rule_440172a91365_52 (x : Record) :
    review check_440172a91365_52 x = .missing ↔ gap check_440172a91365_52 x :=
  missing_iff check_440172a91365_52 x
example : tests check_440172a91365_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第十二条（节选）　村民委员会应当协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷、协助做好社区矫正工作和刑满释放人员帮教工作、协助做好突发事件应对工作、协助开展物业管理相关工作。
并列两项任务
-/
def check_9c33de8baf07_12 : Rule := ⟨"村民委员会", "协助组织村民参与群防群治", "协助处理信访事项和协调化解矛盾纠纷、协助做好社区矫正工作和刑满释放人员帮教工作、协助做好突发事件应对工作、协助开展物业管理相关工作", []⟩
theorem rule_9c33de8baf07_12 (x : Record) :
    review check_9c33de8baf07_12 x = .missing ↔ gap check_9c33de8baf07_12 x :=
  missing_iff check_9c33de8baf07_12 x
example : tests check_9c33de8baf07_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第十五条（节选）　上级人民政府及其交通行政部门应当加大投入，加快民族自治地方的交通基础设施建设；
并列两项任务
-/
def check_3c5c2a096c79_15 : Rule := ⟨"上级人民政府及其交通行政部门", "加大投入", "加快民族自治地方的交通基础设施建设", []⟩
theorem rule_3c5c2a096c79_15 (x : Record) :
    review check_3c5c2a096c79_15 x = .missing ↔ gap check_3c5c2a096c79_15 x :=
  missing_iff check_3c5c2a096c79_15 x
example : tests check_3c5c2a096c79_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十一条（节选）　各级人民政府及有关部门、精神文明建设工作指导机构应当指导、支持行业协会、基层自治组织、住宅小区等，依法制定服务规范、自律章程、村规民约、业主公约等自律自治规范，推动相关单位、行业和基层文明行为促进工作。
并列三项任务
-/
def check_0b7bbd2bd614_41 : Rule := ⟨"各级人民政府及有关部门、精神文明建设工作指导机构", "指导、支持行业协会、基层自治组织、住宅小区等", "依法制定服务规范、自律章程、村规民约、业主公约等自律自治规范", ["推动相关单位、行业和基层文明行为促进工作"]⟩
theorem rule_0b7bbd2bd614_41 (x : Record) :
    review check_0b7bbd2bd614_41 x = .missing ↔ gap check_0b7bbd2bd614_41 x :=
  missing_iff check_0b7bbd2bd614_41 x
example : tests check_0b7bbd2bd614_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第四十三条（节选）　商务、旅游、市场监管、公安、住房城乡建设、应急管理、消防救援、卫生健康、生态环境等有关部门应当落实住宿业管理职责，引导旅馆、饭店等传统住宿业和民宿、露营地等新兴住宿业安全和规范经营，提高服务质量。
并列三项任务
-/
def check_c368abf7ef45_43 : Rule := ⟨"商务、旅游、市场监管、公安、住房城乡建设、应急管理、消防救援、卫生健康、生态环境等有关部门", "落实住宿业管理职责", "引导旅馆、饭店等传统住宿业和民宿、露营地等新兴住宿业安全和规范经营", ["提高服务质量"]⟩
theorem rule_c368abf7ef45_43 (x : Record) :
    review check_c368abf7ef45_43 x = .missing ↔ gap check_c368abf7ef45_43 x :=
  missing_iff check_c368abf7ef45_43 x
example : tests check_c368abf7ef45_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十二条（节选）　县级以上档案主管部门应当鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织，开展跨区域联合征集红色档案活动；
并列两项任务
-/
def check_97a7792f7b11_32 : Rule := ⟨"县级以上档案主管部门", "鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织", "开展跨区域联合征集红色档案活动", []⟩
theorem rule_97a7792f7b11_32 (x : Record) :
    review check_97a7792f7b11_32 x = .missing ↔ gap check_97a7792f7b11_32 x :=
  missing_iff check_97a7792f7b11_32 x
example : tests check_97a7792f7b11_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十五条（节选）　森林公园管理组织应当加强对森林公园内濒危、珍稀和具有独特观赏、科研、经济价值的野生动植物的保护，定期组织调查，建立管理档案；
并列三项任务
-/
def check_3449659e2555_25 : Rule := ⟨"森林公园管理组织", "加强对森林公园内濒危、珍稀和具有独特观赏、科研、经济价值的野生动植物的保护", "定期组织调查", ["建立管理档案"]⟩
theorem rule_3449659e2555_25 (x : Record) :
    review check_3449659e2555_25 x = .missing ↔ gap check_3449659e2555_25 x :=
  missing_iff check_3449659e2555_25 x
example : tests check_3449659e2555_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第二十四条（节选）　公安、文化、卫生、交通、城管等有关行政管理部门应当加强对民办学校周边环境的治理，维护教育教学秩序。
并列两项任务
-/
def check_eaf112ff735c_24 : Rule := ⟨"公安、文化、卫生、交通、城管等有关行政管理部门", "加强对民办学校周边环境的治理", "维护教育教学秩序", []⟩
theorem rule_eaf112ff735c_24 (x : Record) :
    review check_eaf112ff735c_24 x = .missing ↔ gap check_eaf112ff735c_24 x :=
  missing_iff check_eaf112ff735c_24 x
example : tests check_eaf112ff735c_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十六条（节选）　县级以上人民政府及有关部门应当建立优质民营企业梯次培育工作机制，引导民营经济组织向专业化、精细化、特色化、创新型发展，强化民营经济组织科技创新主体地位；
并列三项任务
-/
def check_8717252db81a_26 : Rule := ⟨"县级以上人民政府及有关部门", "建立优质民营企业梯次培育工作机制", "引导民营经济组织向专业化、精细化、特色化、创新型发展", ["强化民营经济组织科技创新主体地位"]⟩
theorem rule_8717252db81a_26 (x : Record) :
    review check_8717252db81a_26 x = .missing ↔ gap check_8717252db81a_26 x :=
  missing_iff check_8717252db81a_26 x
example : tests check_8717252db81a_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第二十条（节选）　上一级人民政府应当加强指导，协调应急处置和防御工作。
并列两项任务
-/
def check_4b4f544c5e69_20 : Rule := ⟨"上一级人民政府", "加强指导", "协调应急处置和防御工作", []⟩
theorem rule_4b4f544c5e69_20 (x : Record) :
    review check_4b4f544c5e69_20 x = .missing ↔ gap check_4b4f544c5e69_20 x :=
  missing_iff check_4b4f544c5e69_20 x
example : tests check_4b4f544c5e69_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第三十二条（节选）　县（市、区）、乡（镇）人民政府应当采取措施，加强以封育保护为主的水土保持生态修复工作，明确禁牧、轮牧、休牧的区域和时间，促进植被恢复，改善生态环境。
并列五项任务
-/
def check_3fbbf88a4ed3_32 : Rule := ⟨"县（市、区）、乡（镇）人民政府", "采取措施", "加强以封育保护为主的水土保持生态修复工作", ["明确禁牧、轮牧、休牧的区域和时间", "促进植被恢复", "改善生态环境"]⟩
theorem rule_3fbbf88a4ed3_32 (x : Record) :
    review check_3fbbf88a4ed3_32 x = .missing ↔ gap check_3fbbf88a4ed3_32 x :=
  missing_iff check_3fbbf88a4ed3_32 x
example : tests check_3fbbf88a4ed3_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第十三条（节选）　县级以上人民政府应当采取措施降低用水消耗，推广节水型器具，提高用水效率和综合利用雨水；
并列三项任务
-/
def check_1f2bc661ef49_13 : Rule := ⟨"县级以上人民政府", "采取措施降低用水消耗", "推广节水型器具", ["提高用水效率和综合利用雨水"]⟩
theorem rule_1f2bc661ef49_13 (x : Record) :
    review check_1f2bc661ef49_13 x = .missing ↔ gap check_1f2bc661ef49_13 x :=
  missing_iff check_1f2bc661ef49_13 x
example : tests check_1f2bc661ef49_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第三十七条（节选）　省人民政府林业、农业、环境保护等主管部门应当定期开展区域生物多样性调查，建立生物物种资源数据库和外来入侵物种名录，加强生物多样性保护，完善外来物种风险评估制度，防范外来物种对本省生态环境的危害。
并列五项任务
-/
def check_7dcdcdea39ef_37 : Rule := ⟨"省人民政府林业、农业、环境保护等主管部门", "定期开展区域生物多样性调查", "建立生物物种资源数据库和外来入侵物种名录", ["加强生物多样性保护", "完善外来物种风险评估制度", "防范外来物种对本省生态环境的危害"]⟩
theorem rule_7dcdcdea39ef_37 (x : Record) :
    review check_7dcdcdea39ef_37 x = .missing ↔ gap check_7dcdcdea39ef_37 x :=
  missing_iff check_7dcdcdea39ef_37 x
example : tests check_7dcdcdea39ef_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十八条（节选）　省人民政府应当建立健全自然资源资产产权制度和用途管制制度，编制自然资源资产负债表；
并列两项任务
-/
def check_7dcdcdea39ef_48 : Rule := ⟨"省人民政府", "建立健全自然资源资产产权制度和用途管制制度", "编制自然资源资产负债表", []⟩
theorem rule_7dcdcdea39ef_48 (x : Record) :
    review check_7dcdcdea39ef_48 x = .missing ↔ gap check_7dcdcdea39ef_48 x :=
  missing_iff check_7dcdcdea39ef_48 x
example : tests check_7dcdcdea39ef_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十二条（节选）　县级以上人民政府应当建立生态环境污染公共监测预警机制，制定预警方案；
并列两项任务
-/
def check_7dcdcdea39ef_52 : Rule := ⟨"县级以上人民政府", "建立生态环境污染公共监测预警机制", "制定预警方案", []⟩
theorem rule_7dcdcdea39ef_52 (x : Record) :
    review check_7dcdcdea39ef_52 x = .missing ↔ gap check_7dcdcdea39ef_52 x :=
  missing_iff check_7dcdcdea39ef_52 x
example : tests check_7dcdcdea39ef_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第五十四条（节选）　公安机关、审判机关和检察机关应当加大生态环境保护执法力度，依法查处破坏生态环境的违法犯罪行为。
并列两项任务
-/
def check_7dcdcdea39ef_54 : Rule := ⟨"公安机关、审判机关和检察机关", "加大生态环境保护执法力度", "依法查处破坏生态环境的违法犯罪行为", []⟩
theorem rule_7dcdcdea39ef_54 (x : Record) :
    review check_7dcdcdea39ef_54 x = .missing ↔ gap check_7dcdcdea39ef_54 x :=
  missing_iff check_7dcdcdea39ef_54 x
example : tests check_7dcdcdea39ef_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第十六条（节选）　人民检察院应当建立健全参与矛盾纠纷化解工作机制，加强与人民法院、公安机关、司法行政等的联动配合，加强检调对接、公益诉讼、刑事和解、行政争议实质性化解等工作。
并列三项任务
-/
def check_5c30ecbae853_16 : Rule := ⟨"人民检察院", "建立健全参与矛盾纠纷化解工作机制", "加强与人民法院、公安机关、司法行政等的联动配合", ["加强检调对接、公益诉讼、刑事和解、行政争议实质性化解等工作"]⟩
theorem rule_5c30ecbae853_16 (x : Record) :
    review check_5c30ecbae853_16 x = .missing ↔ gap check_5c30ecbae853_16 x :=
  missing_iff check_5c30ecbae853_16 x
example : tests check_5c30ecbae853_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十一条（节选）　有关国家机关、人民团体和社会组织应当建立和完善矛盾纠纷排查和化解人员的选拔、培训机制，组织业务培训，提高职业道德水平，推动矛盾纠纷化解队伍的专业化建设。
并列四项任务
-/
def check_5c30ecbae853_31 : Rule := ⟨"有关国家机关、人民团体和社会组织", "建立和完善矛盾纠纷排查和化解人员的选拔、培训机制", "组织业务培训", ["提高职业道德水平", "推动矛盾纠纷化解队伍的专业化建设"]⟩
theorem rule_5c30ecbae853_31 (x : Record) :
    review check_5c30ecbae853_31 x = .missing ↔ gap check_5c30ecbae853_31 x :=
  missing_iff check_5c30ecbae853_31 x
example : tests check_5c30ecbae853_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第三十三条（节选）　管道企业应当加强高后果区管道保护技防措施，运用视频监控等技术，提升高后果区管道保护信息化、智能化水平。
并列三项任务
-/
def check_6e85c9b5517a_33 : Rule := ⟨"管道企业", "加强高后果区管道保护技防措施", "运用视频监控等技术", ["提升高后果区管道保护信息化、智能化水平"]⟩
theorem rule_6e85c9b5517a_33 (x : Record) :
    review check_6e85c9b5517a_33 x = .missing ↔ gap check_6e85c9b5517a_33 x :=
  missing_iff check_6e85c9b5517a_33 x
example : tests check_6e85c9b5517a_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第三十九条（节选）　省人民政府发展改革部门及有关部门和单位应当制定信用修复的具体规定，明确修复方式和程序。
并列两项任务
-/
def check_12718b360098_39 : Rule := ⟨"省人民政府发展改革部门及有关部门和单位", "制定信用修复的具体规定", "明确修复方式和程序", []⟩
theorem rule_12718b360098_39 (x : Record) :
    review check_12718b360098_39 x = .missing ↔ gap check_12718b360098_39 x :=
  missing_iff check_12718b360098_39 x
example : tests check_12718b360098_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十八条（节选）　社会科学类学会、协会、研究会和民办社会科学研究机构等社会组织应当发挥自身优势，研究发掘特色文化资源，组织开展社会科学普及活动。
并列三项任务
-/
def check_fe6b11dfd193_18 : Rule := ⟨"社会科学类学会、协会、研究会和民办社会科学研究机构等社会组织", "发挥自身优势", "研究发掘特色文化资源", ["组织开展社会科学普及活动"]⟩
theorem rule_fe6b11dfd193_18 (x : Record) :
    review check_fe6b11dfd193_18 x = .missing ↔ gap check_fe6b11dfd193_18 x :=
  missing_iff check_fe6b11dfd193_18 x
example : tests check_fe6b11dfd193_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十条（节选）　各级人民政府应当推动禁毒社会工作者队伍和志愿者队伍建设，完善禁毒社会工作服务体系、志愿服务体系；
并列两项任务
-/
def check_e776f1680922_10 : Rule := ⟨"各级人民政府", "推动禁毒社会工作者队伍和志愿者队伍建设", "完善禁毒社会工作服务体系、志愿服务体系", []⟩
theorem rule_e776f1680922_10 (x : Record) :
    review check_e776f1680922_10 x = .missing ↔ gap check_e776f1680922_10 x :=
  missing_iff check_e776f1680922_10 x
example : tests check_e776f1680922_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十九条（节选）　县（市、区）人民政府应当保障乡镇人民政府、街道办事处正常开展科学技术普及等工作，加大对乡镇人民政府、街道办事处科学技术普及等工作的财政投入。
并列两项任务
-/
def check_bd5939e331e1_19 : Rule := ⟨"县（市、区）人民政府", "保障乡镇人民政府、街道办事处正常开展科学技术普及等工作", "加大对乡镇人民政府、街道办事处科学技术普及等工作的财政投入", []⟩
theorem rule_bd5939e331e1_19 (x : Record) :
    review check_bd5939e331e1_19 x = .missing ↔ gap check_bd5939e331e1_19 x :=
  missing_iff check_bd5939e331e1_19 x
example : tests check_bd5939e331e1_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十九条（节选）　各级各类农业技术推广机构、农业技术学校应当采取科技咨询、宣传培训、远程教育、试验示范、技术推广等，普及农业科技知识，提高农民科学文化素质。
并列三项任务
-/
def check_6256590e2fc5_19 : Rule := ⟨"各级各类农业技术推广机构、农业技术学校", "采取科技咨询、宣传培训、远程教育、试验示范、技术推广等", "普及农业科技知识", ["提高农民科学文化素质"]⟩
theorem rule_6256590e2fc5_19 (x : Record) :
    review check_6256590e2fc5_19 x = .missing ↔ gap check_6256590e2fc5_19 x :=
  missing_iff check_6256590e2fc5_19 x
example : tests check_6256590e2fc5_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第三十条（节选）　精神障碍患者的监护人应当履行监护职责，支持配合精神障碍患者接受诊断、治疗和康复，维护精神障碍患者的合法权益。
并列三项任务
-/
def check_5022c4c628c6_30 : Rule := ⟨"精神障碍患者的监护人", "履行监护职责", "支持配合精神障碍患者接受诊断、治疗和康复", ["维护精神障碍患者的合法权益"]⟩
theorem rule_5022c4c628c6_30 (x : Record) :
    review check_5022c4c628c6_30 x = .missing ↔ gap check_5022c4c628c6_30 x :=
  missing_iff check_5022c4c628c6_30 x
example : tests check_5022c4c628c6_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第八条（节选）　工会、共青团、妇联等群团组织应当发挥各自优势，组织开展红色资源保护传承利用工作。
并列两项任务
-/
def check_de3c6091d0b1_8 : Rule := ⟨"工会、共青团、妇联等群团组织", "发挥各自优势", "组织开展红色资源保护传承利用工作", []⟩
theorem rule_de3c6091d0b1_8 (x : Record) :
    review check_de3c6091d0b1_8 x = .missing ↔ gap check_de3c6091d0b1_8 x :=
  missing_iff check_de3c6091d0b1_8 x
example : tests check_de3c6091d0b1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二十八条（节选）　接纳单位、职业学校和职业培训机构应当加强对实习实训学生的指导、教育、管理，保障实习实训工作正常开展。
并列两项任务
-/
def check_9955a6bf07c3_28 : Rule := ⟨"接纳单位、职业学校和职业培训机构", "加强对实习实训学生的指导、教育、管理", "保障实习实训工作正常开展", []⟩
theorem rule_9955a6bf07c3_28 (x : Record) :
    review check_9955a6bf07c3_28 x = .missing ↔ gap check_9955a6bf07c3_28 x :=
  missing_iff check_9955a6bf07c3_28 x
example : tests check_9955a6bf07c3_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第九条（节选）　茶行业社会组织应当规范行业行为，加强行业自律和人才培训，引导茶叶经营者依法生产经营，建立健全行业规范和奖惩机制，提供信息、技术、培训、知识产权保护等服务，推动行业自律和诚信建设。
并列六项任务
-/
def check_4d625032bfb3_9 : Rule := ⟨"茶行业社会组织", "规范行业行为", "加强行业自律和人才培训", ["引导茶叶经营者依法生产经营", "建立健全行业规范和奖惩机制", "提供信息、技术、培训、知识产权保护等服务", "推动行业自律和诚信建设"]⟩
theorem rule_4d625032bfb3_9 (x : Record) :
    review check_4d625032bfb3_9 x = .missing ↔ gap check_4d625032bfb3_9 x :=
  missing_iff check_4d625032bfb3_9 x
example : tests check_4d625032bfb3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第五十条（节选）　产茶地区县级以上人民政府农业农村、文化和旅游行政主管部门应当支持茶产业与特色旅游、休闲度假、观光体验、民族风情、历史文化、绿色餐饮、健康养生等产业融合发展，提升茶产业的生态、文化和非农价值。
并列两项任务
-/
def check_4d625032bfb3_50 : Rule := ⟨"产茶地区县级以上人民政府农业农村、文化和旅游行政主管部门", "支持茶产业与特色旅游、休闲度假、观光体验、民族风情、历史文化、绿色餐饮、健康养生等产业融合发展", "提升茶产业的生态、文化和非农价值", []⟩
theorem rule_4d625032bfb3_50 (x : Record) :
    review check_4d625032bfb3_50 x = .missing ↔ gap check_4d625032bfb3_50 x :=
  missing_iff check_4d625032bfb3_50 x
example : tests check_4d625032bfb3_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第十四条（节选）　县级人民代表大会专门委员会、常务委员会办事机构和工作机构应当加强与街道人大工委的联系，推动街道人大工委工作依法有序开展。
并列两项任务
-/
def check_50b3d0a9dc2a_14 : Rule := ⟨"县级人民代表大会专门委员会、常务委员会办事机构和工作机构", "加强与街道人大工委的联系", "推动街道人大工委工作依法有序开展", []⟩
theorem rule_50b3d0a9dc2a_14 (x : Record) :
    review check_50b3d0a9dc2a_14 x = .missing ↔ gap check_50b3d0a9dc2a_14 x :=
  missing_iff check_50b3d0a9dc2a_14 x
example : tests check_50b3d0a9dc2a_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五条（节选）　省人民政府应当建立健全赤水河流域管理协调机制，统筹协调赤水河流域管理中的重大事项，加强与邻省在生态共建、污染共治、应急联动、联合执法等方面的沟通协调。
并列三项任务
-/
def check_346715be7abf_5 : Rule := ⟨"省人民政府", "建立健全赤水河流域管理协调机制", "统筹协调赤水河流域管理中的重大事项", ["加强与邻省在生态共建、污染共治、应急联动、联合执法等方面的沟通协调"]⟩
theorem rule_346715be7abf_5 (x : Record) :
    review check_346715be7abf_5 x = .missing ↔ gap check_346715be7abf_5 x :=
  missing_iff check_346715be7abf_5 x
example : tests check_346715be7abf_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第十二条（节选）　赤水河流域县级以上人民政府应当组织编制本行政区域内国土空间规划，落实长江流域国土空间规划。
并列两项任务
-/
def check_346715be7abf_12 : Rule := ⟨"赤水河流域县级以上人民政府", "组织编制本行政区域内国土空间规划", "落实长江流域国土空间规划", []⟩
theorem rule_346715be7abf_12 (x : Record) :
    review check_346715be7abf_12 x = .missing ↔ gap check_346715be7abf_12 x :=
  missing_iff check_346715be7abf_12 x
example : tests check_346715be7abf_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第二十六条（节选）　赤水河流域县级以上人民政府应当安排资金，加强赤水河干流、支流沿岸村寨污水管网连接、农村厕所改造等人居环境工程建设。
并列两项任务
-/
def check_346715be7abf_26 : Rule := ⟨"赤水河流域县级以上人民政府", "安排资金", "加强赤水河干流、支流沿岸村寨污水管网连接、农村厕所改造等人居环境工程建设", []⟩
theorem rule_346715be7abf_26 (x : Record) :
    review check_346715be7abf_26 x = .missing ↔ gap check_346715be7abf_26 x :=
  missing_iff check_346715be7abf_26 x
example : tests check_346715be7abf_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第二十七条（节选）　赤水河流域县级以上人民政府应当安排资金，扶持和指导赤水河干流、支流沿岸乡镇、村寨、居民集中区按照相关标准设置生活垃圾分类收集、集中转运、无害化处理设施。
并列两项任务
-/
def check_346715be7abf_27 : Rule := ⟨"赤水河流域县级以上人民政府", "安排资金", "扶持和指导赤水河干流、支流沿岸乡镇、村寨、居民集中区按照相关标准设置生活垃圾分类收集、集中转运、无害化处理设施", []⟩
theorem rule_346715be7abf_27 (x : Record) :
    review check_346715be7abf_27 x = .missing ↔ gap check_346715be7abf_27 x :=
  missing_iff check_346715be7abf_27 x
example : tests check_346715be7abf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第二十七条（节选）　省人民政府有关主管部门、赤水河流域县级以上人民政府及有关主管部门应当开展酱香型白酒非物质文化遗产传承人、工匠、技能人才和技术人才等的认定、管理、培养，规范酱香型白酒技术培训，支持酱香型白酒生产技术和文化传承。
并列三项任务
-/
def check_8d2333d41077_27 : Rule := ⟨"省人民政府有关主管部门、赤水河流域县级以上人民政府及有关主管部门", "开展酱香型白酒非物质文化遗产传承人、工匠、技能人才和技术人才等的认定、管理、培养", "规范酱香型白酒技术培训", ["支持酱香型白酒生产技术和文化传承"]⟩
theorem rule_8d2333d41077_27 (x : Record) :
    review check_8d2333d41077_27 x = .missing ↔ gap check_8d2333d41077_27 x :=
  missing_iff check_8d2333d41077_27 x
example : tests check_8d2333d41077_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第三十八条（节选）　赤水河流域县级以上人民政府应当建立酱香型白酒生产环境污染公共监测预警机制，组织制定预警方案，加强安全监管；
并列三项任务
-/
def check_8d2333d41077_38 : Rule := ⟨"赤水河流域县级以上人民政府", "建立酱香型白酒生产环境污染公共监测预警机制", "组织制定预警方案", ["加强安全监管"]⟩
theorem rule_8d2333d41077_38 (x : Record) :
    review check_8d2333d41077_38 x = .missing ↔ gap check_8d2333d41077_38 x :=
  missing_iff check_8d2333d41077_38 x
example : tests check_8d2333d41077_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第九条（节选）　长征国家文化公园主管部门应当采取措施，支持社会资本、公益性基金等有序参与长征国家文化公园的保护和建设等相关工作。
并列两项任务
-/
def check_19b0f537fac5_9 : Rule := ⟨"长征国家文化公园主管部门", "采取措施", "支持社会资本、公益性基金等有序参与长征国家文化公园的保护和建设等相关工作", []⟩
theorem rule_19b0f537fac5_9 (x : Record) :
    review check_19b0f537fac5_9 x = .missing ↔ gap check_19b0f537fac5_9 x :=
  missing_iff check_19b0f537fac5_9 x
example : tests check_19b0f537fac5_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第十九条（节选）　省、市州人民政府教育行政部门及其他有关部门应当加强对专门学校的督导，建立健全专门学校信息公示制度；
并列两项任务
-/
def check_6cdc7d1cd61b_19 : Rule := ⟨"省、市州人民政府教育行政部门及其他有关部门", "加强对专门学校的督导", "建立健全专门学校信息公示制度", []⟩
theorem rule_6cdc7d1cd61b_19 (x : Record) :
    review check_6cdc7d1cd61b_19 x = .missing ↔ gap check_6cdc7d1cd61b_19 x :=
  missing_iff check_6cdc7d1cd61b_19 x
example : tests check_6cdc7d1cd61b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第四十六条（节选）　场地管理者应当制定食品摊贩规范经营的管理制度，记录入场食品摊贩身份信息、住址及联系方式等。
并列两项任务
-/
def check_fe71c29d6ed8_46 : Rule := ⟨"场地管理者", "制定食品摊贩规范经营的管理制度", "记录入场食品摊贩身份信息、住址及联系方式等", []⟩
theorem rule_fe71c29d6ed8_46 (x : Record) :
    review check_fe71c29d6ed8_46 x = .missing ↔ gap check_fe71c29d6ed8_46 x :=
  missing_iff check_fe71c29d6ed8_46 x
example : tests check_fe71c29d6ed8_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五十三条（节选）　县级人民政府市场监督管理、卫生健康和农业农村等部门应当加强对农村集体聚餐的食品安全指导和监督检查，做好对食品安全协管员、信息员和农村集体聚餐承办者的食品安全培训工作。
并列两项任务
-/
def check_fe71c29d6ed8_53 : Rule := ⟨"县级人民政府市场监督管理、卫生健康和农业农村等部门", "加强对农村集体聚餐的食品安全指导和监督检查", "做好对食品安全协管员、信息员和农村集体聚餐承办者的食品安全培训工作", []⟩
theorem rule_fe71c29d6ed8_53 (x : Record) :
    review check_fe71c29d6ed8_53 x = .missing ↔ gap check_fe71c29d6ed8_53 x :=
  missing_iff check_fe71c29d6ed8_53 x
example : tests check_fe71c29d6ed8_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第七十条（节选）　市场监督管理、教育和民政部门应当加强对学校、托育托幼机构、儿童福利机构、养老机构和集中供餐单位食品安全的监督检查，督促其建立食品安全规章制度并落实食品安全主体责任。
并列两项任务
-/
def check_fe71c29d6ed8_70 : Rule := ⟨"市场监督管理、教育和民政部门", "加强对学校、托育托幼机构、儿童福利机构、养老机构和集中供餐单位食品安全的监督检查", "督促其建立食品安全规章制度并落实食品安全主体责任", []⟩
theorem rule_fe71c29d6ed8_70 (x : Record) :
    review check_fe71c29d6ed8_70 x = .missing ↔ gap check_fe71c29d6ed8_70 x :=
  missing_iff check_fe71c29d6ed8_70 x
example : tests check_fe71c29d6ed8_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
