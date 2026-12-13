import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e9533c1a24
原文节选
第四十四条（节选）　独生子女保健费按照下列规定列支或者开支：（一）企业单位从管理费中开支；（二）行政、事业单位在职工福利费中列支；（三）城镇无业居民、失业人员、个体经营者或者农村居民，其独生子女保健费由自治区、设区的市、县（市、区）财政按比例分担，分担比例由自治区人民政府规定，乡（镇）人民政府或者街道办事处负责发放。
按项核对办理规定
-/
def check_d5e54530b5b8_44 : Rule :=
  ⟨"独生子女保健费按照下列规定列支或者开支：", .standard, ["企业单位从管理费中开支", "行政、事业单位在职工福利费中列支", "城镇无业居民、失业人员、个体经营者或者农村居民，其独生子女保健费由自治区、设区的市、县（市、区）财政按比例分担，分担比例由自治区人民政府规定，乡（镇）人民政府或者街道办事处负责发放"]⟩
theorem rule_d5e54530b5b8_44 (i : Nat) (e : Evidence) :
    review check_d5e54530b5b8_44 i e = positive check_d5e54530b5b8_44.mode ↔
    e.scope check_d5e54530b5b8_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5e54530b5b8_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5e54530b5b8_44 i e
example : tests check_d5e54530b5b8_44 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十三条（节选）　人才中介服务机构可以开展下列人才中介服务：（一）人才供求信息的收集、整理、储存、发布和咨询；（二）人才推荐、招聘、培训、测评；（三）人才信息网络服务；（四）举办人才交流会；（五）其他有关业务。
按项核对可选方式
-/
def check_16809ba9a83b_13 : Rule :=
  ⟨"人才中介服务机构可以开展下列人才中介服务：", .option, ["人才供求信息的收集、整理、储存、发布和咨询", "人才推荐、招聘、培训、测评", "人才信息网络服务", "举办人才交流会", "其他有关业务"]⟩
theorem rule_16809ba9a83b_13 (i : Nat) (e : Evidence) :
    review check_16809ba9a83b_13 i e = positive check_16809ba9a83b_13.mode ↔
    e.scope check_16809ba9a83b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16809ba9a83b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16809ba9a83b_13 i e
example : tests check_16809ba9a83b_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
原文节选
第三十一条（节选）　司法行政部门应当履行下列人民调解工作职责：（一）制定人民调解工作发展规划和政策措施；（二）研究解决人民调解工作中遇到的问题和困难，做好民间纠纷的预测、预防、排查工作；（三）对人民调解委员会实施分类指导、对调解员进行培训；（四）指导人民调解委员会建立和完善人民调解工作制度；（五）会同有关部门加强人民调解信息化建设；（六）加强对人民调解工作的宣传，推广人民调解工作经验；（七）及时纠正违反人民调解法律、法规、规章的行为；（八）依法履行的其他人民调解工作职责。
按项核对办理要求
-/
def check_ccf5c4647fde_31 : Rule :=
  ⟨"司法行政部门应当履行下列人民调解工作职责：", .duty, ["制定人民调解工作发展规划和政策措施", "研究解决人民调解工作中遇到的问题和困难，做好民间纠纷的预测、预防、排查工作", "对人民调解委员会实施分类指导、对调解员进行培训", "指导人民调解委员会建立和完善人民调解工作制度", "会同有关部门加强人民调解信息化建设", "加强对人民调解工作的宣传，推广人民调解工作经验", "及时纠正违反人民调解法律、法规、规章的行为", "依法履行的其他人民调解工作职责"]⟩
theorem rule_ccf5c4647fde_31 (i : Nat) (e : Evidence) :
    review check_ccf5c4647fde_31 i e = positive check_ccf5c4647fde_31.mode ↔
    e.scope check_ccf5c4647fde_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ccf5c4647fde_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ccf5c4647fde_31 i e
example : tests check_ccf5c4647fde_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第三十条（节选）　热用户有下列行为之一，导致室温不达标的，热用户自行承担责任：（一）改变房屋结构、用途影响供热的；（二）室内装修不符合相关标准或者其他设施严重遮挡散热器影响供热效果的；（三）未采取正常保温措施的；（四）调低室内温度或关闭、关小热水阀门的。
按项核对择一事由
-/
def check_99fc5d1f9424_30 : Rule :=
  ⟨"热用户有下列行为之一，导致室温不达标的，热用户自行承担责任：", .trigger, ["改变房屋结构、用途影响供热的", "室内装修不符合相关标准或者其他设施严重遮挡散热器影响供热效果的", "未采取正常保温措施的", "调低室内温度或关闭、关小热水阀门的"]⟩
theorem rule_99fc5d1f9424_30 (i : Nat) (e : Evidence) :
    review check_99fc5d1f9424_30 i e = positive check_99fc5d1f9424_30.mode ↔
    e.scope check_99fc5d1f9424_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99fc5d1f9424_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99fc5d1f9424_30 i e
example : tests check_99fc5d1f9424_30 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第九条（节选）　对下列科技成果转化项目，县级以上人民政府通过政府采购、研究开发资助、发布产业技术指导目录、示范推广、政府投资基金等方式予以支持：（一）对经济高质量发展和行业技术进步有显著促进作用的；（二）技术含量高、市场前景好，对形成高新技术产业有明显效果的；（三）能够改造和替代落后技术、工艺和装备的；（四）能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态的；（五）能够改善民生和提高公共健康水平的；（六）能够促进现代农业和农村经济发展的；（七）专利技术及其他重大科技成果在本自治区首次实施转化的；（八）其他符合国家产业政策并具有显著经济和社会效益的。
按项核对政策支持
-/
def check_5b27dbb86639_9 : Rule :=
  ⟨"对下列科技成果转化项目，县级以上人民政府通过政府采购、研究开发资助、发布产业技术指导目录、示范推广、政府投资基金等方式予以支持：", .support, ["对经济高质量发展和行业技术进步有显著促进作用的", "技术含量高、市场前景好，对形成高新技术产业有明显效果的", "能够改造和替代落后技术、工艺和装备的", "能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态的", "能够改善民生和提高公共健康水平的", "能够促进现代农业和农村经济发展的", "专利技术及其他重大科技成果在本自治区首次实施转化的", "其他符合国家产业政策并具有显著经济和社会效益的"]⟩
theorem rule_5b27dbb86639_9 (i : Nat) (e : Evidence) :
    review check_5b27dbb86639_9 i e = positive check_5b27dbb86639_9.mode ↔
    e.scope check_5b27dbb86639_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b27dbb86639_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b27dbb86639_9 i e
example : tests check_5b27dbb86639_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第十一条（节选）　根据当事人的申请，公证机构可以办理下列事务：（一）法律、行政法规规定由公证机构登记的事务；（二）提存；（三）保管遗嘱、遗产或者其他与公证事项有关的财产、物品、文书；（四）代写与公证事项有关的法律事务文书；（五）提供公证法律咨询。
按项核对可选方式
-/
def check_84a55c1379d8_11 : Rule :=
  ⟨"根据当事人的申请，公证机构可以办理下列事务：", .option, ["法律、行政法规规定由公证机构登记的事务", "提存", "保管遗嘱、遗产或者其他与公证事项有关的财产、物品、文书", "代写与公证事项有关的法律事务文书", "提供公证法律咨询"]⟩
theorem rule_84a55c1379d8_11 (i : Nat) (e : Evidence) :
    review check_84a55c1379d8_11 i e = positive check_84a55c1379d8_11.mode ↔
    e.scope check_84a55c1379d8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84a55c1379d8_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84a55c1379d8_11 i e
example : tests check_84a55c1379d8_11 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三十四条（节选）　公路两侧建筑控制区内已有的建筑物、地面构筑物或工程设施，按下列规定处理：（一）未经审批修建的，应当在当地人民政府规定的期限内自行拆除；（二）因历史原因存在于公路建筑控制区内的，当地人民政府和有关部门应当根据经济发展、公路建设以及交通安全畅通的需要，制定计划，分批迁出。
按项核对办理规定
-/
def check_1db3dfbe6d54_34 : Rule :=
  ⟨"公路两侧建筑控制区内已有的建筑物、地面构筑物或工程设施，按下列规定处理：", .standard, ["未经审批修建的，应当在当地人民政府规定的期限内自行拆除", "因历史原因存在于公路建筑控制区内的，当地人民政府和有关部门应当根据经济发展、公路建设以及交通安全畅通的需要，制定计划，分批迁出"]⟩
theorem rule_1db3dfbe6d54_34 (i : Nat) (e : Evidence) :
    review check_1db3dfbe6d54_34 i e = positive check_1db3dfbe6d54_34.mode ↔
    e.scope check_1db3dfbe6d54_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1db3dfbe6d54_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1db3dfbe6d54_34 i e
example : tests check_1db3dfbe6d54_34 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第十一条（节选）　承包合同应当具备以下主要内容：（一）承包项目的名称、规模或者数量、地点、座落、承包方式和承包期限；（二）承包方应完成投入、科技、管理维修等指标，支付承包费，承担依法确定的筹资筹劳以及履行办法；（三）由于不可抗力造成停产或者严重减产、减收后调整收益的办法；（四）发包方提供服务的项目、方式、收费办法和标准；（五）承包合同终止后的财产移交和清算办法；（六）违约责任；（七）合同的变更与解除；（八）争议解决方式；（九）双方商定的其他事项。
按项核对办理要求
-/
def check_5a3e4f3f5065_11 : Rule :=
  ⟨"承包合同应当具备以下主要内容：", .duty, ["承包项目的名称、规模或者数量、地点、座落、承包方式和承包期限", "承包方应完成投入、科技、管理维修等指标，支付承包费，承担依法确定的筹资筹劳以及履行办法", "由于不可抗力造成停产或者严重减产、减收后调整收益的办法", "发包方提供服务的项目、方式、收费办法和标准", "承包合同终止后的财产移交和清算办法", "违约责任", "合同的变更与解除", "争议解决方式", "双方商定的其他事项"]⟩
theorem rule_5a3e4f3f5065_11 (i : Nat) (e : Evidence) :
    review check_5a3e4f3f5065_11 i e = positive check_5a3e4f3f5065_11.mode ↔
    e.scope check_5a3e4f3f5065_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a3e4f3f5065_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5a3e4f3f5065_11 i e
example : tests check_5a3e4f3f5065_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第三十八条（节选）　制定机关未按照书面审查意见或者处理计划对规范性文件予以修改、废止的，备案审查工作机构、有关专门委员会、工作委员会可以依法提出下列建议、议案，由主任会议决定提请人大常委会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；（三）依法予以撤销。
按项核对可选方式
-/
def check_3643bcdc3a72_38 : Rule :=
  ⟨"制定机关未按照书面审查意见或者处理计划对规范性文件予以修改、废止的，备案审查工作机构、有关专门委员会、工作委员会可以依法提出下列建议、议案，由主任会议决定提请人大常委会会议审议：", .option, ["确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理", "依法予以撤销"]⟩
theorem rule_3643bcdc3a72_38 (i : Nat) (e : Evidence) :
    review check_3643bcdc3a72_38 i e = positive check_3643bcdc3a72_38.mode ↔
    e.scope check_3643bcdc3a72_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3643bcdc3a72_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3643bcdc3a72_38 i e
example : tests check_3643bcdc3a72_38 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十一条（节选）　房地产开发企业资质等级按照下列规定核定：（一）一级资质，由自治区人民政府住房城乡建设主管部门初审后，按照有关规定报国务院住房城乡建设主管部门办理审批；（二）二级资质，由自治区人民政府住房城乡建设主管部门或者其确定的设区的市级人民政府房地产开发主管部门审批。
按项核对办理规定
-/
def check_e556c6cd0450_11 : Rule :=
  ⟨"房地产开发企业资质等级按照下列规定核定：", .standard, ["一级资质，由自治区人民政府住房城乡建设主管部门初审后，按照有关规定报国务院住房城乡建设主管部门办理审批", "二级资质，由自治区人民政府住房城乡建设主管部门或者其确定的设区的市级人民政府房地产开发主管部门审批"]⟩
theorem rule_e556c6cd0450_11 (i : Nat) (e : Evidence) :
    review check_e556c6cd0450_11 i e = positive check_e556c6cd0450_11.mode ↔
    e.scope check_e556c6cd0450_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e556c6cd0450_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e556c6cd0450_11 i e
example : tests check_e556c6cd0450_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十二条（节选）　因建设确需砍伐的，按下列规定办理审批手续：（一）一处一次砍伐乔木五十株或者灌木二十丛以下的，由城市绿化行政主管部门审批；（二）一处一次砍伐乔木五十株或者灌木二十丛以上的，由城市绿化行政主管部门审核，报城市人民政府审批。
按项核对办理规定
-/
def check_b31bf001f97b_22 : Rule :=
  ⟨"因建设确需砍伐的，按下列规定办理审批手续：", .standard, ["一处一次砍伐乔木五十株或者灌木二十丛以下的，由城市绿化行政主管部门审批", "一处一次砍伐乔木五十株或者灌木二十丛以上的，由城市绿化行政主管部门审核，报城市人民政府审批"]⟩
theorem rule_b31bf001f97b_22 (i : Nat) (e : Evidence) :
    review check_b31bf001f97b_22 i e = positive check_b31bf001f97b_22.mode ↔
    e.scope check_b31bf001f97b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b31bf001f97b_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b31bf001f97b_22 i e
example : tests check_b31bf001f97b_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十六条（节选）　地下管线工程建设单位应当承担下列责任：（一）向地下管线工程勘察、设计、施工单位提供完整的地下管线现状资料；（二）地下管线与道路同步施工的，服从道路工程建设单位安排的工期；（三）事先告知相关地下管线权属单位，协调做好管线设施的保护工作；（四）在地下管线工程覆土前完成测量工作；（五）负责本单位实施的地下管线工程资料的收集和归档工作；（六）按规定向城乡规划主管部门、地下管线综合管理部门和城建档案管理机构报送竣工相关资料，报送的竣工相关资料应当真实、准确、完整。
按项核对办理要求
-/
def check_fbf0b50c0bdb_16 : Rule :=
  ⟨"地下管线工程建设单位应当承担下列责任：", .duty, ["向地下管线工程勘察、设计、施工单位提供完整的地下管线现状资料", "地下管线与道路同步施工的，服从道路工程建设单位安排的工期", "事先告知相关地下管线权属单位，协调做好管线设施的保护工作", "在地下管线工程覆土前完成测量工作", "负责本单位实施的地下管线工程资料的收集和归档工作", "按规定向城乡规划主管部门、地下管线综合管理部门和城建档案管理机构报送竣工相关资料，报送的竣工相关资料应当真实、准确、完整"]⟩
theorem rule_fbf0b50c0bdb_16 (i : Nat) (e : Evidence) :
    review check_fbf0b50c0bdb_16 i e = positive check_fbf0b50c0bdb_16.mode ↔
    e.scope check_fbf0b50c0bdb_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbf0b50c0bdb_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fbf0b50c0bdb_16 i e
example : tests check_fbf0b50c0bdb_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第七条（节选）　各级妇女联合会依照法律、法规和中华全国妇女联合会章程，代表和维护妇女权益，履行下列职责：（一）及时反映妇女意见，提出保障妇女权益的意见和建议；（二）协助监督妇女权益保障的法律、法规和政策的贯彻实施；（三）受理侵害妇女合法权益的投诉、检举和控告，为受害妇女提供帮助；（四）教育、引导妇女自尊、自信、自立、自强，促进妇女全面发展；（五）法律、法规规定的其他妇女权益保障的职责。
按项核对明列职责
-/
def check_16696bd43dac_7 : Rule :=
  ⟨"各级妇女联合会依照法律、法规和中华全国妇女联合会章程，代表和维护妇女权益，履行下列职责：", .role, ["及时反映妇女意见，提出保障妇女权益的意见和建议", "协助监督妇女权益保障的法律、法规和政策的贯彻实施", "受理侵害妇女合法权益的投诉、检举和控告，为受害妇女提供帮助", "教育、引导妇女自尊、自信、自立、自强，促进妇女全面发展", "法律、法规规定的其他妇女权益保障的职责"]⟩
theorem rule_16696bd43dac_7 (i : Nat) (e : Evidence) :
    review check_16696bd43dac_7 i e = positive check_16696bd43dac_7.mode ↔
    e.scope check_16696bd43dac_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16696bd43dac_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_16696bd43dac_7 i e
example : tests check_16696bd43dac_7 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十三条（节选）　宗教团体的下列事项，应当报同级宗教事务部门审核同意：（一）法律、法规规定应当经宗教事务部门审批的事项；（二）调整本团体相关负责人，聘请名誉会长（主任）；（三）举办重大会议、活动，开展政策法规培训以及对外交流活动；（四）开展拟冠以人民政府宗教事务部门作为支持单位、主办单位的活动；（五）法律、法规、规章规定的其他应当审核的事项。
按项核对办理要求
-/
def check_cb084507879e_13 : Rule :=
  ⟨"宗教团体的下列事项，应当报同级宗教事务部门审核同意：", .duty, ["法律、法规规定应当经宗教事务部门审批的事项", "调整本团体相关负责人，聘请名誉会长（主任）", "举办重大会议、活动，开展政策法规培训以及对外交流活动", "开展拟冠以人民政府宗教事务部门作为支持单位、主办单位的活动", "法律、法规、规章规定的其他应当审核的事项"]⟩
theorem rule_cb084507879e_13 (i : Nat) (e : Evidence) :
    review check_cb084507879e_13 i e = positive check_cb084507879e_13.mode ↔
    e.scope check_cb084507879e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cb084507879e_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cb084507879e_13 i e
example : tests check_cb084507879e_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第五十四条（节选）　常务委员会可以通过下列途径向社会公布有关行使监督职权的情况：（一）常务委员会公报；（二）代表之家、代表联络站、基层联系点；（三）广播、电视、报刊、网站等媒体；（四）新闻发布会；（五）其他途径。
按项核对可选方式
-/
def check_b4591d5a5cb1_54 : Rule :=
  ⟨"常务委员会可以通过下列途径向社会公布有关行使监督职权的情况：", .option, ["常务委员会公报", "代表之家、代表联络站、基层联系点", "广播、电视、报刊、网站等媒体", "新闻发布会", "其他途径"]⟩
theorem rule_b4591d5a5cb1_54 (i : Nat) (e : Evidence) :
    review check_b4591d5a5cb1_54 i e = positive check_b4591d5a5cb1_54.mode ↔
    e.scope check_b4591d5a5cb1_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4591d5a5cb1_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4591d5a5cb1_54 i e
example : tests check_b4591d5a5cb1_54 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十二条（节选）　自治区鼓励担保机构、金融机构对下列项目，优先给予担保或者授信支持：（一）获得国家或者自治区财税等政策性支持的节能技术研发、节能产品生产以及节能技术改造项目；（二）得到国家或者自治区相关部门表彰或者推荐，并且节能效果显著的项目。
按项核对政策支持
-/
def check_cc38368cd389_42 : Rule :=
  ⟨"自治区鼓励担保机构、金融机构对下列项目，优先给予担保或者授信支持：", .support, ["获得国家或者自治区财税等政策性支持的节能技术研发、节能产品生产以及节能技术改造项目", "得到国家或者自治区相关部门表彰或者推荐，并且节能效果显著的项目"]⟩
theorem rule_cc38368cd389_42 (i : Nat) (e : Evidence) :
    review check_cc38368cd389_42 i e = positive check_cc38368cd389_42.mode ↔
    e.scope check_cc38368cd389_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cc38368cd389_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cc38368cd389_42 i e
example : tests check_cc38368cd389_42 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第四十条（节选）　对本级各部门（含直属单位）和下级人民政府违反预算的行为或者其他违反国家规定的财政收支行为，审计机关、人民政府或者有关主管机关、单位应当在法定职权范围内，区别情况按照下列规定处理：（一）责令限期缴纳应当上缴的款项；（二）责令限期退还被侵占的国有资产；（三）责令限期退还违法所得；（四）责令归还被挤占、挪用的资金；（五）责令按照国家统一的财务、会计制度的有关规定进行处理；（六）依法采取其他处理措施。
按项核对办理要求
-/
def check_4fb2fbdb2a09_40 : Rule :=
  ⟨"对本级各部门（含直属单位）和下级人民政府违反预算的行为或者其他违反国家规定的财政收支行为，审计机关、人民政府或者有关主管机关、单位应当在法定职权范围内，区别情况按照下列规定处理：", .duty, ["责令限期缴纳应当上缴的款项", "责令限期退还被侵占的国有资产", "责令限期退还违法所得", "责令归还被挤占、挪用的资金", "责令按照国家统一的财务、会计制度的有关规定进行处理", "依法采取其他处理措施"]⟩
theorem rule_4fb2fbdb2a09_40 (i : Nat) (e : Evidence) :
    review check_4fb2fbdb2a09_40 i e = positive check_4fb2fbdb2a09_40.mode ↔
    e.scope check_4fb2fbdb2a09_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4fb2fbdb2a09_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4fb2fbdb2a09_40 i e
example : tests check_4fb2fbdb2a09_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第三十九条（节选）　国家工作人员在征兵工作中，有下列行为之一的，依法给予处分：（一）贪污贿赂的；（二）滥用职权或者玩忽职守的；（三）徇私舞弊，将不符合征兵条件的公民征集入伍的；（四）其他违反征兵工作规定的行为。
按项核对择一事由
-/
def check_2e6d9f9fe35d_39 : Rule :=
  ⟨"国家工作人员在征兵工作中，有下列行为之一的，依法给予处分：", .trigger, ["贪污贿赂的", "滥用职权或者玩忽职守的", "徇私舞弊，将不符合征兵条件的公民征集入伍的", "其他违反征兵工作规定的行为"]⟩
theorem rule_2e6d9f9fe35d_39 (i : Nat) (e : Evidence) :
    review check_2e6d9f9fe35d_39 i e = positive check_2e6d9f9fe35d_39.mode ↔
    e.scope check_2e6d9f9fe35d_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e6d9f9fe35d_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e6d9f9fe35d_39 i e
example : tests check_2e6d9f9fe35d_39 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第二十四条（节选）　对被审计单位违反社会保障资金管理规定的财政收支行为，审计机关应当按照下列规定处理：（一）责令限期缴纳应当上缴的社会保障资金；（二）责令限期退还被侵占、挪用的社会保障资金；（三）责令限期退还违法所得；（四）责令按照会计制度的有关规定进行处理；（五）依法采取其他处理措施。
按项核对办理要求
-/
def check_4cfc2a16b61d_24 : Rule :=
  ⟨"对被审计单位违反社会保障资金管理规定的财政收支行为，审计机关应当按照下列规定处理：", .duty, ["责令限期缴纳应当上缴的社会保障资金", "责令限期退还被侵占、挪用的社会保障资金", "责令限期退还违法所得", "责令按照会计制度的有关规定进行处理", "依法采取其他处理措施"]⟩
theorem rule_4cfc2a16b61d_24 (i : Nat) (e : Evidence) :
    review check_4cfc2a16b61d_24 i e = positive check_4cfc2a16b61d_24.mode ↔
    e.scope check_4cfc2a16b61d_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4cfc2a16b61d_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4cfc2a16b61d_24 i e
example : tests check_4cfc2a16b61d_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第十六条（节选）　销售符合绿色建筑相关强制性标准商品房的，应当在商品房买卖合同和质量保证书中载明下列内容：（一）建筑能源资源消耗指标；（二）绿色建筑措施和保护要求；（三）保温工程、防水工程、可再生能源利用系统保修期等；（四）其他依法应当载明的事项。
按项核对办理要求
-/
def check_91cf92da8b5d_16 : Rule :=
  ⟨"销售符合绿色建筑相关强制性标准商品房的，应当在商品房买卖合同和质量保证书中载明下列内容：", .duty, ["建筑能源资源消耗指标", "绿色建筑措施和保护要求", "保温工程、防水工程、可再生能源利用系统保修期等", "其他依法应当载明的事项"]⟩
theorem rule_91cf92da8b5d_16 (i : Nat) (e : Evidence) :
    review check_91cf92da8b5d_16 i e = positive check_91cf92da8b5d_16.mode ↔
    e.scope check_91cf92da8b5d_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91cf92da8b5d_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91cf92da8b5d_16 i e
example : tests check_91cf92da8b5d_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第三十三条（节选）　县级以上人民政府应当安排绿色建筑专项资金，重点用于下列事项：（一）绿色建筑技术、产品的研发和推广应用；（二）绿色建筑示范工程和建筑产业化基地建设；（三）既有建筑的绿色改造；（四）绿色建筑相关标准制定。
按项核对办理要求
-/
def check_91cf92da8b5d_33 : Rule :=
  ⟨"县级以上人民政府应当安排绿色建筑专项资金，重点用于下列事项：", .duty, ["绿色建筑技术、产品的研发和推广应用", "绿色建筑示范工程和建筑产业化基地建设", "既有建筑的绿色改造", "绿色建筑相关标准制定"]⟩
theorem rule_91cf92da8b5d_33 (i : Nat) (e : Evidence) :
    review check_91cf92da8b5d_33 i e = positive check_91cf92da8b5d_33.mode ↔
    e.scope check_91cf92da8b5d_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91cf92da8b5d_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91cf92da8b5d_33 i e
example : tests check_91cf92da8b5d_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十四条（节选）　县级以上人民政府对见义勇为人员应当给予下列表彰奖励：（一）通报嘉奖；（二）授予荣誉称号，颁发荣誉证书；（三）发放奖金；（四）其他表彰奖励。
按项核对办理要求
-/
def check_d13b2347e786_14 : Rule :=
  ⟨"县级以上人民政府对见义勇为人员应当给予下列表彰奖励：", .duty, ["通报嘉奖", "授予荣誉称号，颁发荣誉证书", "发放奖金", "其他表彰奖励"]⟩
theorem rule_d13b2347e786_14 (i : Nat) (e : Evidence) :
    review check_d13b2347e786_14 i e = positive check_d13b2347e786_14.mode ↔
    e.scope check_d13b2347e786_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d13b2347e786_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d13b2347e786_14 i e
example : tests check_d13b2347e786_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc20c30c6e
原文节选
第五条（节选）　计算机信息系统安全等级保护坚持自主定级、自主保护原则，由运营、使用单位按照下列标准自主定级：（一）计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益造成损害，但不损害国家安全、社会秩序和公共利益的，为第一级；（二）计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益产生严重损害，或者对社会秩序和公共利益造成损害，但不损害国家安全的，为第二级；（三）计算机信息系统受到破坏后，可能对社会秩序和公共利益造成严重损害，或者对国家安全造成损害的，为第三级；（四）计算机信息系统受到破坏后，可能对社会秩序和公共利益造成特别严重损害，或者对国家安全造成严重损害的，为第四级；（五）计算机信息系统受到破坏后，可能对国家安全造成特别严重损害的，为第五级。
按项核对办理规定
-/
def check_9eda0f7342eb_5 : Rule :=
  ⟨"计算机信息系统安全等级保护坚持自主定级、自主保护原则，由运营、使用单位按照下列标准自主定级：", .standard, ["计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益造成损害，但不损害国家安全、社会秩序和公共利益的，为第一级", "计算机信息系统受到破坏后，可能对公民、法人和其他组织的合法权益产生严重损害，或者对社会秩序和公共利益造成损害，但不损害国家安全的，为第二级", "计算机信息系统受到破坏后，可能对社会秩序和公共利益造成严重损害，或者对国家安全造成损害的，为第三级", "计算机信息系统受到破坏后，可能对社会秩序和公共利益造成特别严重损害，或者对国家安全造成严重损害的，为第四级", "计算机信息系统受到破坏后，可能对国家安全造成特别严重损害的，为第五级"]⟩
theorem rule_9eda0f7342eb_5 (i : Nat) (e : Evidence) :
    review check_9eda0f7342eb_5 i e = positive check_9eda0f7342eb_5.mode ↔
    e.scope check_9eda0f7342eb_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9eda0f7342eb_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9eda0f7342eb_5 i e
example : tests check_9eda0f7342eb_5 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十二条（节选）　地震工作主管部门，以及其他依照防震减灾法律法规规定行使监督管理权的部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）越权发布地震预报的；（二）未依法作出行政许可决定或者办理批准文件的；（三）未依法提供、确定抗震设防要求的；（四）滥用职权、玩忽职守、徇私舞弊行为的。
按项核对择一事由
-/
def check_32d46db29ecb_42 : Rule :=
  ⟨"地震工作主管部门，以及其他依照防震减灾法律法规规定行使监督管理权的部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：", .trigger, ["越权发布地震预报的", "未依法作出行政许可决定或者办理批准文件的", "未依法提供、确定抗震设防要求的", "滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_32d46db29ecb_42 (i : Nat) (e : Evidence) :
    review check_32d46db29ecb_42 i e = positive check_32d46db29ecb_42.mode ↔
    e.scope check_32d46db29ecb_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32d46db29ecb_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32d46db29ecb_42 i e
example : tests check_32d46db29ecb_42 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39b471ad0323
原文节选
第二十八条（节选）　代表性项目保护单位应当履行下列责任：（一）制定并组织实施代表性项目保护计划；（二）收集、整理代表性项目的资料、实物并建档；（三）保护代表性项目的资料、实物、建筑物、场所、遗迹及其附属物等；（四）开展代表性项目的研究、宣传、展示、交流等活动；（五）为代表性项目的传承及相关活动提供必要条件；（六）其他应当履行的责任。
按项核对办理要求
-/
def check_a37e4e8b3cfc_28 : Rule :=
  ⟨"代表性项目保护单位应当履行下列责任：", .duty, ["制定并组织实施代表性项目保护计划", "收集、整理代表性项目的资料、实物并建档", "保护代表性项目的资料、实物、建筑物、场所、遗迹及其附属物等", "开展代表性项目的研究、宣传、展示、交流等活动", "为代表性项目的传承及相关活动提供必要条件", "其他应当履行的责任"]⟩
theorem rule_a37e4e8b3cfc_28 (i : Nat) (e : Evidence) :
    review check_a37e4e8b3cfc_28 i e = positive check_a37e4e8b3cfc_28.mode ↔
    e.scope check_a37e4e8b3cfc_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a37e4e8b3cfc_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a37e4e8b3cfc_28 i e
example : tests check_a37e4e8b3cfc_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第二十八条（节选）　因增加举借债务进行的预算调整，自治区人民政府应当在预算调整方案中说明下列事项：（一）债券计划发行的规模、类型及结构等情况；（二）债券计划发行的方式、途径、预计成本等情况；（三）债务安排的具体项目、数额及预期绩效目标等情况；（四）债务的还款来源；（五）其他需要说明的情况。
按项核对办理要求
-/
def check_8df3b1e7bbc7_28 : Rule :=
  ⟨"因增加举借债务进行的预算调整，自治区人民政府应当在预算调整方案中说明下列事项：", .duty, ["债券计划发行的规模、类型及结构等情况", "债券计划发行的方式、途径、预计成本等情况", "债务安排的具体项目、数额及预期绩效目标等情况", "债务的还款来源", "其他需要说明的情况"]⟩
theorem rule_8df3b1e7bbc7_28 (i : Nat) (e : Evidence) :
    review check_8df3b1e7bbc7_28 i e = positive check_8df3b1e7bbc7_28.mode ↔
    e.scope check_8df3b1e7bbc7_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8df3b1e7bbc7_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8df3b1e7bbc7_28 i e
example : tests check_8df3b1e7bbc7_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
