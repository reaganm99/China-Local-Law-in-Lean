import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第十二条（节选）　申请人申请不动产登记时应当按照规定提交下列材料，并对申请材料的真实性负责：(一)登记申请书；(二)申请人、代理人身份证明材料、授权委托书；(三)相关的不动产权属来源证明材料、登记原因证明文件、不动产权属证书；(四)不动产界址、空间界限、面积等材料；(五)与他人利害关系的说明材料；(六)具体登记事项所需其他材料。
按项核对办理要求
-/
def check_33d26e8efb13_12 : Rule :=
  ⟨"申请人申请不动产登记时应当按照规定提交下列材料，并对申请材料的真实性负责：", .duty, ["登记申请书", "申请人、代理人身份证明材料、授权委托书", "相关的不动产权属来源证明材料、登记原因证明文件、不动产权属证书", "不动产界址、空间界限、面积等材料", "与他人利害关系的说明材料", "具体登记事项所需其他材料"]⟩
theorem rule_33d26e8efb13_12 (i : Nat) (e : Evidence) :
    review check_33d26e8efb13_12 i e = positive check_33d26e8efb13_12.mode ↔
    e.scope check_33d26e8efb13_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33d26e8efb13_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33d26e8efb13_12 i e
example : tests check_33d26e8efb13_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第二十七条（节选）　有下列情形之一的，不动产权利人可以申请变更登记：(一)权利人的姓名、名称、身份证明类型或者身份证明号码发生变化的；(二)不动产的坐落、界址、用途、面积等状况发生变化的;(三)不动产权利期限、来源等状况发生变化的；(四)同一权利人分割或者合并不动产的；(五)不动产抵押担保的范围、主债权数额、债务履行期限、抵押权顺位发生变化的；(六)最高额抵押担保的债权范围、最高债权额、债权确定期间等发生变化的；(七)地役权的利用目的、方式等发生变化的；(八)共同共有转为按份共有或者按份共有转为共同共有的；(九)配偶之间不动产登记权利人变更的；(十)法律、法规规定的其他变更情形。
按项核对择一事由
-/
def check_33d26e8efb13_27 : Rule :=
  ⟨"有下列情形之一的，不动产权利人可以申请变更登记：", .trigger, ["权利人的姓名、名称、身份证明类型或者身份证明号码发生变化的", "不动产的坐落、界址、用途、面积等状况发生变化的", "不动产权利期限、来源等状况发生变化的", "同一权利人分割或者合并不动产的", "不动产抵押担保的范围、主债权数额、债务履行期限、抵押权顺位发生变化的", "最高额抵押担保的债权范围、最高债权额、债权确定期间等发生变化的", "地役权的利用目的、方式等发生变化的", "共同共有转为按份共有或者按份共有转为共同共有的", "配偶之间不动产登记权利人变更的", "法律、法规规定的其他变更情形"]⟩
theorem rule_33d26e8efb13_27 (i : Nat) (e : Evidence) :
    review check_33d26e8efb13_27 i e = positive check_33d26e8efb13_27.mode ↔
    e.scope check_33d26e8efb13_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33d26e8efb13_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33d26e8efb13_27 i e
example : tests check_33d26e8efb13_27 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第三条（节选）　市人大常委会依照下列规定任免本级国家权力机关的人员：（一）在市人民代表大会闭会期间，由市人大常委会主任会议（以下简称主任会议）在市人民代表大会代表中提名，任免市人民代表大会专门委员会的个别副主任委员和部分委员；（二）由主任会议在市人大常委会组成人员中提名，任免本届市人大常委会代表资格审查委员会的主任委员、副主任委员和委员；（三）根据市人大常委会组织特定问题调查委员会的决定，由主任会议在市人大常委会组成人员和市人民代表大会其他代表中提名，任免特定问题调查委员会主任委员、副主任委员和委员；（四）由主任会议提名，任免市人大常委会副秘书长和市人大常委会工作机构的主任、副主任、委员。
按项核对办理规定
-/
def check_989fe93b7488_3 : Rule :=
  ⟨"市人大常委会依照下列规定任免本级国家权力机关的人员：", .standard, ["在市人民代表大会闭会期间，由市人大常委会主任会议（以下简称主任会议）在市人民代表大会代表中提名，任免市人民代表大会专门委员会的个别副主任委员和部分委员", "由主任会议在市人大常委会组成人员中提名，任免本届市人大常委会代表资格审查委员会的主任委员、副主任委员和委员", "根据市人大常委会组织特定问题调查委员会的决定，由主任会议在市人大常委会组成人员和市人民代表大会其他代表中提名，任免特定问题调查委员会主任委员、副主任委员和委员", "由主任会议提名，任免市人大常委会副秘书长和市人大常委会工作机构的主任、副主任、委员"]⟩
theorem rule_989fe93b7488_3 (i : Nat) (e : Evidence) :
    review check_989fe93b7488_3 i e = positive check_989fe93b7488_3.mode ↔
    e.scope check_989fe93b7488_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_989fe93b7488_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_989fe93b7488_3 i e
example : tests check_989fe93b7488_3 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第四条（节选）　市人大常委会依照下列规定任免本级国家行政机关的人员：（一）在市人民代表大会闭会期间，根据市长的提名，决定副市长的个别任免；（二）根据市长的提名，决定市人民政府的秘书长、局长、主任等组成人员的任免。
按项核对办理规定
-/
def check_989fe93b7488_4 : Rule :=
  ⟨"市人大常委会依照下列规定任免本级国家行政机关的人员：", .standard, ["在市人民代表大会闭会期间，根据市长的提名，决定副市长的个别任免", "根据市长的提名，决定市人民政府的秘书长、局长、主任等组成人员的任免"]⟩
theorem rule_989fe93b7488_4 (i : Nat) (e : Evidence) :
    review check_989fe93b7488_4 i e = positive check_989fe93b7488_4.mode ↔
    e.scope check_989fe93b7488_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_989fe93b7488_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_989fe93b7488_4 i e
example : tests check_989fe93b7488_4 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第六条（节选）　市人大常委会依照下列规定任免国家审判机关的人员：（一）根据主任会议的提名，决定市中级人民法院院长的任免；（二）根据市人大常委会主任的提名，任免天津海事法院院长；（三）由市高级人民法院院长提名，任免市高级人民法院和中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，任免天津铁路运输法院院长、副院长、庭长、副庭长、审判委员会委员、审判员；（四）由天津海事法院院长提名，任免天津海事法院副院长、庭长、副庭长、审判委员会委员、审判员。
按项核对办理规定
-/
def check_989fe93b7488_6 : Rule :=
  ⟨"市人大常委会依照下列规定任免国家审判机关的人员：", .standard, ["根据主任会议的提名，决定市中级人民法院院长的任免", "根据市人大常委会主任的提名，任免天津海事法院院长", "由市高级人民法院院长提名，任免市高级人民法院和中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员，任免天津铁路运输法院院长、副院长、庭长、副庭长、审判委员会委员、审判员", "由天津海事法院院长提名，任免天津海事法院副院长、庭长、副庭长、审判委员会委员、审判员"]⟩
theorem rule_989fe93b7488_6 (i : Nat) (e : Evidence) :
    review check_989fe93b7488_6 i e = positive check_989fe93b7488_6.mode ↔
    e.scope check_989fe93b7488_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_989fe93b7488_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_989fe93b7488_6 i e
example : tests check_989fe93b7488_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第七条（节选）　市人大常委会依照下列规定任免国家检察机关的人员：（一）由市人民检察院检察长提名，决定市人民检察院分院检察长的任免，任免市人民检察院及其分院的副检察长、检察委员会委员、检察员，任免天津铁路运输检察院检察长、副检察长、检察委员会委员、检察员；（二）根据区人民代表大会选举结果，由市人民检察院检察长提请，批准任免区人民检察院检察长。
按项核对办理规定
-/
def check_989fe93b7488_7 : Rule :=
  ⟨"市人大常委会依照下列规定任免国家检察机关的人员：", .standard, ["由市人民检察院检察长提名，决定市人民检察院分院检察长的任免，任免市人民检察院及其分院的副检察长、检察委员会委员、检察员，任免天津铁路运输检察院检察长、副检察长、检察委员会委员、检察员", "根据区人民代表大会选举结果，由市人民检察院检察长提请，批准任免区人民检察院检察长"]⟩
theorem rule_989fe93b7488_7 (i : Nat) (e : Evidence) :
    review check_989fe93b7488_7 i e = positive check_989fe93b7488_7.mode ↔
    e.scope check_989fe93b7488_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_989fe93b7488_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_989fe93b7488_7 i e
example : tests check_989fe93b7488_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第九条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_afc2181346ad_9 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_afc2181346ad_9 (i : Nat) (e : Evidence) :
    review check_afc2181346ad_9 i e = positive check_afc2181346ad_9.mode ↔
    e.scope check_afc2181346ad_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_afc2181346ad_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_afc2181346ad_9 i e
example : tests check_afc2181346ad_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十五条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_afc2181346ad_15 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_afc2181346ad_15 (i : Nat) (e : Evidence) :
    review check_afc2181346ad_15 i e = positive check_afc2181346ad_15.mode ↔
    e.scope check_afc2181346ad_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_afc2181346ad_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_afc2181346ad_15 i e
example : tests check_afc2181346ad_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十二条（节选）　鼓励中小企业通过以下途径转型升级：(一)加大技术改造投资力度，采用新技术、新工艺、新材料对现有生产设备、装备进行改造；(二)引进、吸收、集成应用国内外先进适用技术、知识产权、管理方法；(三)由传统制造企业向现代服务企业转型；(四)开展设计创新，加快产品升级换代和品牌建设；(五)开展人员培训和管理创新，强化智力支持和人才保障。
按项核对政策支持
-/
def check_fd08311c2ccb_32 : Rule :=
  ⟨"鼓励中小企业通过以下途径转型升级：", .support, ["加大技术改造投资力度，采用新技术、新工艺、新材料对现有生产设备、装备进行改造", "引进、吸收、集成应用国内外先进适用技术、知识产权、管理方法", "由传统制造企业向现代服务企业转型", "开展设计创新，加快产品升级换代和品牌建设", "开展人员培训和管理创新，强化智力支持和人才保障"]⟩
theorem rule_fd08311c2ccb_32 (i : Nat) (e : Evidence) :
    review check_fd08311c2ccb_32 i e = positive check_fd08311c2ccb_32.mode ↔
    e.scope check_fd08311c2ccb_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd08311c2ccb_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd08311c2ccb_32 i e
example : tests check_fd08311c2ccb_32 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十九条（节选）　本市统筹使用智能制造相关财政专项资金，以智能制造产业链、创新链的重大需求和关键环节为导向，重点支持下列项目：（一）制造业创新载体、智能制造企业技术中心研发能力提升；（二）首台（套）重大技术装备集成应用、首版次工业软件示范应用；（三）工业母机、机器人等智能制造装备发展；（四）智能制造系统解决方案供应商培育；（五）智能车间、智能工厂等新模式应用与试点示范；（六）制造业企业智能化改造；（七）领航企业、制造业单项冠军和专精特新企业培育；（八）工业互联网、新一代移动通信网络、工业数据中心等新型智能基础设施建设应用；（九）本市支持的智能制造领域其他项目。
按项核对政策支持
-/
def check_e318fffd971c_29 : Rule :=
  ⟨"本市统筹使用智能制造相关财政专项资金，以智能制造产业链、创新链的重大需求和关键环节为导向，重点支持下列项目：", .support, ["制造业创新载体、智能制造企业技术中心研发能力提升", "首台（套）重大技术装备集成应用、首版次工业软件示范应用", "工业母机、机器人等智能制造装备发展", "智能制造系统解决方案供应商培育", "智能车间、智能工厂等新模式应用与试点示范", "制造业企业智能化改造", "领航企业、制造业单项冠军和专精特新企业培育", "工业互联网、新一代移动通信网络、工业数据中心等新型智能基础设施建设应用", "本市支持的智能制造领域其他项目"]⟩
theorem rule_e318fffd971c_29 (i : Nat) (e : Evidence) :
    review check_e318fffd971c_29 i e = positive check_e318fffd971c_29.mode ↔
    e.scope check_e318fffd971c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e318fffd971c_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e318fffd971c_29 i e
example : tests check_e318fffd971c_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十一条（节选）　市和区人民政府应当通过政府采购、研究开发资助、发布产业技术指导目录、示范推广、后补助等方式，优先安排和重点扶持下列科技成果转化项目：（一）对经济发展和行业技术进步有显著促进作用的；（二）技术含量高、市场容量大，对形成高新技术产业有明显效果的；（三）能够改造和替代落后技术、工艺和装备的；（四）能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的；（五）能够改善民生和提高公共健康水平的；（六）能够促进现代农业或者农村经济发展的；（七）专利技术及其他重大科技成果在本市首次实施转化的；（八）其他具有显著社会效益的。
按项核对办理要求
-/
def check_6fa23c517bf7_11 : Rule :=
  ⟨"市和区人民政府应当通过政府采购、研究开发资助、发布产业技术指导目录、示范推广、后补助等方式，优先安排和重点扶持下列科技成果转化项目：", .duty, ["对经济发展和行业技术进步有显著促进作用的", "技术含量高、市场容量大，对形成高新技术产业有明显效果的", "能够改造和替代落后技术、工艺和装备的", "能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的", "能够改善民生和提高公共健康水平的", "能够促进现代农业或者农村经济发展的", "专利技术及其他重大科技成果在本市首次实施转化的", "其他具有显著社会效益的"]⟩
theorem rule_6fa23c517bf7_11 (i : Nat) (e : Evidence) :
    review check_6fa23c517bf7_11 i e = positive check_6fa23c517bf7_11.mode ↔
    e.scope check_6fa23c517bf7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6fa23c517bf7_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6fa23c517bf7_11 i e
example : tests check_6fa23c517bf7_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第二十三条（节选）　单位未规定、也未与科技人员约定的，按照下列标准执行：（一）将该项职务科技成果转让、许可给他人实施的，从转让、许可收入扣除相关税费、科技成果维护费、交易过程中的评估费、鉴定费等直接费用后的净收入中，提取不低于百分之五十的比例；（二）以该项职务科技成果作价投资的，从作价投资取得的股份或者出资比例中，提取不低于百分之五十的比例；（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中，提取不低于百分之五的比例。
按项核对办理规定
-/
def check_6fa23c517bf7_23 : Rule :=
  ⟨"单位未规定、也未与科技人员约定的，按照下列标准执行：", .standard, ["将该项职务科技成果转让、许可给他人实施的，从转让、许可收入扣除相关税费、科技成果维护费、交易过程中的评估费、鉴定费等直接费用后的净收入中，提取不低于百分之五十的比例", "以该项职务科技成果作价投资的，从作价投资取得的股份或者出资比例中，提取不低于百分之五十的比例", "将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中，提取不低于百分之五的比例"]⟩
theorem rule_6fa23c517bf7_23 (i : Nat) (e : Evidence) :
    review check_6fa23c517bf7_23 i e = positive check_6fa23c517bf7_23.mode ↔
    e.scope check_6fa23c517bf7_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6fa23c517bf7_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6fa23c517bf7_23 i e
example : tests check_6fa23c517bf7_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十一条（节选）　鼓励下列单位和个人作为发起人，依法领办创办农民专业合作社：（一）农业科学研究单位和农业技术服务组织；（二）村集体经济组织；（三）基层供销合作社；（四）农业产业化龙头企业、家庭农场；（五）农业科技人员；（六）致力于农业发展的其他组织和人员。
按项核对政策支持
-/
def check_d0155772349b_11 : Rule :=
  ⟨"鼓励下列单位和个人作为发起人，依法领办创办农民专业合作社：", .support, ["农业科学研究单位和农业技术服务组织", "村集体经济组织", "基层供销合作社", "农业产业化龙头企业、家庭农场", "农业科技人员", "致力于农业发展的其他组织和人员"]⟩
theorem rule_d0155772349b_11 (i : Nat) (e : Evidence) :
    review check_d0155772349b_11 i e = positive check_d0155772349b_11.mode ↔
    e.scope check_d0155772349b_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0155772349b_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d0155772349b_11 i e
example : tests check_d0155772349b_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十五条（节选）　各级人民政府有关部门可以委托具备以下条件的机构承担农民教育培训任务：(一)依法取得法人资格；(二)有与承担的教育培训任务相适应的教师和管理人员；(三)有与承担的教育培训任务相适应的场所、设施设备以及实践、实训基地。
按项核对可选方式
-/
def check_4cf63227d35b_15 : Rule :=
  ⟨"各级人民政府有关部门可以委托具备以下条件的机构承担农民教育培训任务：", .option, ["依法取得法人资格", "有与承担的教育培训任务相适应的教师和管理人员", "有与承担的教育培训任务相适应的场所、设施设备以及实践、实训基地"]⟩
theorem rule_4cf63227d35b_15 (i : Nat) (e : Evidence) :
    review check_4cf63227d35b_15 i e = positive check_4cf63227d35b_15.mode ↔
    e.scope check_4cf63227d35b_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4cf63227d35b_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4cf63227d35b_15 i e
example : tests check_4cf63227d35b_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第七条（节选）　听证会公告包括下列内容：(一)听证机构和听证事项；(二)听证会的时间和地点；(三)报名参加陈述或者旁听的名额、条件和时间、地点、方式；(四)需要公众周知的其他事项。
按项核对列明范围
-/
def check_e57897d929e7_7 : Rule :=
  ⟨"听证会公告包括下列内容：", .includeItem, ["听证机构和听证事项", "听证会的时间和地点", "报名参加陈述或者旁听的名额、条件和时间、地点、方式", "需要公众周知的其他事项"]⟩
theorem rule_e57897d929e7_7 (i : Nat) (e : Evidence) :
    review check_e57897d929e7_7 i e = positive check_e57897d929e7_7.mode ↔
    e.scope check_e57897d929e7_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e57897d929e7_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e57897d929e7_7 i e
example : tests check_e57897d929e7_7 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十一条（节选）　1998年１月１日后参加工作的职工，其退休后的基本养老金由基础养老金和基本养老保险个人账户养老金组成，按照以下规定的月标准计发：（一）基础养老金，以职工退休时本市上年度在岗职工月平均工资和本人指数化月平均缴费工资的平均值为基数，按缴费年限计算，缴费每满一年发给百分之一。（二）基本养老保险个人账户养老金，按照基本养老保险个人账户储存额除以计发月数计算。
按项核对办理规定
-/
def check_8f06f2d45a09_21 : Rule :=
  ⟨"1998年１月１日后参加工作的职工，其退休后的基本养老金由基础养老金和基本养老保险个人账户养老金组成，按照以下规定的月标准计发：", .standard, ["基础养老金，以职工退休时本市上年度在岗职工月平均工资和本人指数化月平均缴费工资的平均值为基数，按缴费年限计算，缴费每满一年发给百分之一", "基本养老保险个人账户养老金，按照基本养老保险个人账户储存额除以计发月数计算"]⟩
theorem rule_8f06f2d45a09_21 (i : Nat) (e : Evidence) :
    review check_8f06f2d45a09_21 i e = positive check_8f06f2d45a09_21.mode ↔
    e.scope check_8f06f2d45a09_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8f06f2d45a09_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8f06f2d45a09_21 i e
example : tests check_8f06f2d45a09_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十五条（节选）　城镇排水设施按照下列规定确定维护运营单位：（一）城镇公共排水设施由城镇排水主管部门依法确定的城镇排水设施维护运营单位管理；（二）城镇自用排水设施及其连接公共排水设施的接驳管，由产权人或者设施管理单位负责管理；（三）产权人无法确定的排水设施由属地政府纳入统一管理。
按项核对办理规定
-/
def check_4973dc53ebc4_45 : Rule :=
  ⟨"城镇排水设施按照下列规定确定维护运营单位：", .standard, ["城镇公共排水设施由城镇排水主管部门依法确定的城镇排水设施维护运营单位管理", "城镇自用排水设施及其连接公共排水设施的接驳管，由产权人或者设施管理单位负责管理", "产权人无法确定的排水设施由属地政府纳入统一管理"]⟩
theorem rule_4973dc53ebc4_45 (i : Nat) (e : Evidence) :
    review check_4973dc53ebc4_45 i e = positive check_4973dc53ebc4_45.mode ↔
    e.scope check_4973dc53ebc4_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4973dc53ebc4_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4973dc53ebc4_45 i e
example : tests check_4973dc53ebc4_45 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第二条（节选）　本市行政区域内的下列用人单位及其职工应当按照本条例的规定参加失业保险，缴纳失业保险费:(一)各类企业及其职工；(二)事业单位及其职工；(三)社会团体、民办非企业单位及其专职工作人员；(四)法律、法规规定的其他单位和人员。
按项核对办理要求
-/
def check_e62550966361_2 : Rule :=
  ⟨"本市行政区域内的下列用人单位及其职工应当按照本条例的规定参加失业保险，缴纳失业保险费:", .duty, ["各类企业及其职工", "事业单位及其职工", "社会团体、民办非企业单位及其专职工作人员", "法律、法规规定的其他单位和人员"]⟩
theorem rule_e62550966361_2 (i : Nat) (e : Evidence) :
    review check_e62550966361_2 i e = positive check_e62550966361_2.mode ↔
    e.scope check_e62550966361_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e62550966361_2 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e62550966361_2 i e
example : tests check_e62550966361_2 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第十四条（节选）　非因本人意愿中断就业包括下列情形：(一)依照《中华人民共和国劳动合同法》第四十四条第一项、第四项、第五项规定终止劳动合同的；(二)由用人单位依照《中华人民共和国劳动合同法》第三十九条、第四十条、第四十一条规定解除劳动合同的；(三)用人单位依照《中华人民共和国劳动合同法》第三十六条规定向劳动者提出解除劳动合同并与劳动者协商一致解除劳动合同的；(四)由用人单位提出解除聘用合同或者被用人单位辞退、除名、开除的；(五)劳动者本人依照《中华人民共和国劳动合同法》第三十八条规定解除劳动合同的；(六)法律、法规、规章规定的其他情形。
按项核对列明范围
-/
def check_e62550966361_14 : Rule :=
  ⟨"非因本人意愿中断就业包括下列情形：", .includeItem, ["依照《中华人民共和国劳动合同法》第四十四条第一项、第四项、第五项规定终止劳动合同的", "由用人单位依照《中华人民共和国劳动合同法》第三十九条、第四十条、第四十一条规定解除劳动合同的", "用人单位依照《中华人民共和国劳动合同法》第三十六条规定向劳动者提出解除劳动合同并与劳动者协商一致解除劳动合同的", "由用人单位提出解除聘用合同或者被用人单位辞退、除名、开除的", "劳动者本人依照《中华人民共和国劳动合同法》第三十八条规定解除劳动合同的", "法律、法规、规章规定的其他情形"]⟩
theorem rule_e62550966361_14 (i : Nat) (e : Evidence) :
    review check_e62550966361_14 i e = positive check_e62550966361_14.mode ↔
    e.scope check_e62550966361_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e62550966361_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e62550966361_14 i e
example : tests check_e62550966361_14 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十二条（节选）　幼儿园的保育教育费和住宿费按照下列方式确定，并按月收取，主要用于保育、教育工作和改善办园条件：（一）公办幼儿园实行政府指导价；（二）民办幼儿园由其在保育和教育成本基础上合理确定，并报所在区教育行政部门、发展改革部门备案；（三）享受政府财政补助的普惠性民办幼儿园，不得超过该类幼儿园的最高收费标准。
按项核对办理规定
-/
def check_14e681cbdce0_32 : Rule :=
  ⟨"幼儿园的保育教育费和住宿费按照下列方式确定，并按月收取，主要用于保育、教育工作和改善办园条件：", .standard, ["公办幼儿园实行政府指导价", "民办幼儿园由其在保育和教育成本基础上合理确定，并报所在区教育行政部门、发展改革部门备案", "享受政府财政补助的普惠性民办幼儿园，不得超过该类幼儿园的最高收费标准"]⟩
theorem rule_14e681cbdce0_32 (i : Nat) (e : Evidence) :
    review check_14e681cbdce0_32 i e = positive check_14e681cbdce0_32.mode ↔
    e.scope check_14e681cbdce0_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14e681cbdce0_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_14e681cbdce0_32 i e
example : tests check_14e681cbdce0_32 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十一条（节选）　禁止学校以下行为：（一）违反规定增减课程门类、课时或者提高课程难度；（二）按照考试成绩对学生排名；（三）利用假期、公休日、课余时间组织学生参加补习班、提高班；（四）将各种等级考试和竞赛成绩作为升学的依据。
按项核对明列禁止
-/
def check_a5d0d9d206bc_41 : Rule :=
  ⟨"禁止学校以下行为：", .ban, ["违反规定增减课程门类、课时或者提高课程难度", "按照考试成绩对学生排名", "利用假期、公休日、课余时间组织学生参加补习班、提高班", "将各种等级考试和竞赛成绩作为升学的依据"]⟩
theorem rule_a5d0d9d206bc_41 (i : Nat) (e : Evidence) :
    review check_a5d0d9d206bc_41 i e = positive check_a5d0d9d206bc_41.mode ↔
    e.scope check_a5d0d9d206bc_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5d0d9d206bc_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a5d0d9d206bc_41 i e
example : tests check_a5d0d9d206bc_41 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第七条（节选）　经营者不得有下列假冒他人注册商标，损害其他竞争对手的行为：（一）未经注册商标所有人许可，在同一种商品或者类似商品上使用与他人注册商标相同或者近似的商标；（二）销售明知或者应知是假冒他人注册商标的商品；（三）法律、法规规定其他假冒他人注册商标的行为。
按项核对明列禁止
-/
def check_c0eb69eaf61a_7 : Rule :=
  ⟨"经营者不得有下列假冒他人注册商标，损害其他竞争对手的行为：", .ban, ["未经注册商标所有人许可，在同一种商品或者类似商品上使用与他人注册商标相同或者近似的商标", "销售明知或者应知是假冒他人注册商标的商品", "法律、法规规定其他假冒他人注册商标的行为"]⟩
theorem rule_c0eb69eaf61a_7 (i : Nat) (e : Evidence) :
    review check_c0eb69eaf61a_7 i e = positive check_c0eb69eaf61a_7.mode ↔
    e.scope check_c0eb69eaf61a_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0eb69eaf61a_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0eb69eaf61a_7 i e
example : tests check_c0eb69eaf61a_7 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十四条（节选）　经营者不得采取下列方法，对商品的质量、制作成份、性能、用途、生产者、有效期限、产地等作引人误解的虚假宣传：（一）利用广告作虚假的宣传；（二）雇用他人进行欺骗性销售诱导；（三）利用鉴定会、新闻发布会和现场演示等作虚假的宣传和说明；（四）利用大众传播媒介作虚假的宣传报道；（五）张贴、散发、邮寄虚假的商品说明、图片和其他资料。
按项核对明列禁止
-/
def check_c0eb69eaf61a_14 : Rule :=
  ⟨"经营者不得采取下列方法，对商品的质量、制作成份、性能、用途、生产者、有效期限、产地等作引人误解的虚假宣传：", .ban, ["利用广告作虚假的宣传", "雇用他人进行欺骗性销售诱导", "利用鉴定会、新闻发布会和现场演示等作虚假的宣传和说明", "利用大众传播媒介作虚假的宣传报道", "张贴、散发、邮寄虚假的商品说明、图片和其他资料"]⟩
theorem rule_c0eb69eaf61a_14 (i : Nat) (e : Evidence) :
    review check_c0eb69eaf61a_14 i e = positive check_c0eb69eaf61a_14.mode ↔
    e.scope check_c0eb69eaf61a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0eb69eaf61a_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0eb69eaf61a_14 i e
example : tests check_c0eb69eaf61a_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十六条（节选）　经营者不得采取下列手段侵犯商业秘密：（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密；（二）披露、使用或者允许他人使用以前项手段获取的权利人的商业秘密；（三）违反约定或者违反权利人保守商业秘密的要求，披露、使用或者允许他人使用其所掌握的权利人的商业秘密。
按项核对明列禁止
-/
def check_c0eb69eaf61a_16 : Rule :=
  ⟨"经营者不得采取下列手段侵犯商业秘密：", .ban, ["以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密", "披露、使用或者允许他人使用以前项手段获取的权利人的商业秘密", "违反约定或者违反权利人保守商业秘密的要求，披露、使用或者允许他人使用其所掌握的权利人的商业秘密"]⟩
theorem rule_c0eb69eaf61a_16 (i : Nat) (e : Evidence) :
    review check_c0eb69eaf61a_16 i e = positive check_c0eb69eaf61a_16.mode ↔
    e.scope check_c0eb69eaf61a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0eb69eaf61a_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0eb69eaf61a_16 i e
example : tests check_c0eb69eaf61a_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十九条（节选）　经营者不得采取下列手段进行有奖销售：（一）谎称有奖销售或者对所设奖的种类，中奖概率，最高奖金额，总金额，奖品种类、数量、质量、提供方法等作虚假不实的表示；（二）采取不正当的手段故意让内定人员中奖；（三）故意将设有中奖标志的商品、奖券不投放市场或者不与商品同时投放市场；（四）利用有奖销售手段推销质次价高的商品；（五）抽奖式的有奖销售，最高奖的金额超过五千元；（六）其他欺骗性有奖销售行为。
按项核对明列禁止
-/
def check_c0eb69eaf61a_19 : Rule :=
  ⟨"经营者不得采取下列手段进行有奖销售：", .ban, ["谎称有奖销售或者对所设奖的种类，中奖概率，最高奖金额，总金额，奖品种类、数量、质量、提供方法等作虚假不实的表示", "采取不正当的手段故意让内定人员中奖", "故意将设有中奖标志的商品、奖券不投放市场或者不与商品同时投放市场", "利用有奖销售手段推销质次价高的商品", "抽奖式的有奖销售，最高奖的金额超过五千元", "其他欺骗性有奖销售行为"]⟩
theorem rule_c0eb69eaf61a_19 (i : Nat) (e : Evidence) :
    review check_c0eb69eaf61a_19 i e = positive check_c0eb69eaf61a_19.mode ↔
    e.scope check_c0eb69eaf61a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0eb69eaf61a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0eb69eaf61a_19 i e
example : tests check_c0eb69eaf61a_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第二十条（节选）　投标者和招标者不得采取下列手段，排挤竞争对手：（一）投标者之间相互串通，抬高或者压低标价，轮流以高价位或者低价位中标；（二）投标者和招标者相互勾结，擅自开启标书或者泄露招标底价；（三）其他串通投标行为。
按项核对明列禁止
-/
def check_c0eb69eaf61a_20 : Rule :=
  ⟨"投标者和招标者不得采取下列手段，排挤竞争对手：", .ban, ["投标者之间相互串通，抬高或者压低标价，轮流以高价位或者低价位中标", "投标者和招标者相互勾结，擅自开启标书或者泄露招标底价", "其他串通投标行为"]⟩
theorem rule_c0eb69eaf61a_20 (i : Nat) (e : Evidence) :
    review check_c0eb69eaf61a_20 i e = positive check_c0eb69eaf61a_20.mode ↔
    e.scope check_c0eb69eaf61a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c0eb69eaf61a_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c0eb69eaf61a_20 i e
example : tests check_c0eb69eaf61a_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十三条（节选）　市农业、林业主管部门应当根据各自职责，对以下种质资源确定保护范围，设立保护设施或者标志，加强保护管理：（一）良种采穗圃、种子园、母树林、市级采种基地；（二）优树、优良林分、优良种源；（三）珍稀、濒危植物物种的种质资源；（四）市农业、林业主管部门确定的其他具有特殊价值的种质资源。
按项核对办理要求
-/
def check_cde4d7109e23_13 : Rule :=
  ⟨"市农业、林业主管部门应当根据各自职责，对以下种质资源确定保护范围，设立保护设施或者标志，加强保护管理：", .duty, ["良种采穗圃、种子园、母树林、市级采种基地", "优树、优良林分、优良种源", "珍稀、濒危植物物种的种质资源", "市农业、林业主管部门确定的其他具有特殊价值的种质资源"]⟩
theorem rule_cde4d7109e23_13 (i : Nat) (e : Evidence) :
    review check_cde4d7109e23_13 i e = positive check_cde4d7109e23_13.mode ↔
    e.scope check_cde4d7109e23_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cde4d7109e23_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cde4d7109e23_13 i e
example : tests check_cde4d7109e23_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十五条（节选）　市容和环境卫生责任人应当按照下列标准做好责任区内的市容和环境卫生工作：（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，按照规定扫雪铲冰；（三）保持环境卫生设施的整洁、完好。
按项核对办理要求
-/
def check_d33e5e249ba3_65 : Rule :=
  ⟨"市容和环境卫生责任人应当按照下列标准做好责任区内的市容和环境卫生工作：", .duty, ["保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，按照规定扫雪铲冰", "保持环境卫生设施的整洁、完好"]⟩
theorem rule_d33e5e249ba3_65 (i : Nat) (e : Evidence) :
    review check_d33e5e249ba3_65 i e = positive check_d33e5e249ba3_65.mode ↔
    e.scope check_d33e5e249ba3_65.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d33e5e249ba3_65 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d33e5e249ba3_65 i e
example : tests check_d33e5e249ba3_65 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第十三条（节选）　下列民用建筑应当进行能源利用效率测评，并将测评结果在明显位置进行标识：（一）新建、改建、扩建以及实施节能改造的国家机关办公建筑和大型公共建筑；（二）申请国家和本市工程质量奖项的建筑；（三）申请绿色建筑评价标识的建筑；（四）申请国家和本市示范工程的建筑。
按项核对办理要求
-/
def check_733c1a1fa6bb_13 : Rule :=
  ⟨"下列民用建筑应当进行能源利用效率测评，并将测评结果在明显位置进行标识：", .duty, ["新建、改建、扩建以及实施节能改造的国家机关办公建筑和大型公共建筑", "申请国家和本市工程质量奖项的建筑", "申请绿色建筑评价标识的建筑", "申请国家和本市示范工程的建筑"]⟩
theorem rule_733c1a1fa6bb_13 (i : Nat) (e : Evidence) :
    review check_733c1a1fa6bb_13 i e = positive check_733c1a1fa6bb_13.mode ↔
    e.scope check_733c1a1fa6bb_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_733c1a1fa6bb_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_733c1a1fa6bb_13 i e
example : tests check_733c1a1fa6bb_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第九条（节选）　房地产权利人可以通过以下方式进行房地产转让：(一)买卖；(二)拍卖；(三)抵偿债务；(四)法人或者其他组织因设立、分立、合并等情形，发生房地产权属转移；(五)赠与；(六)以其他合法方式转让。
按项核对可选方式
-/
def check_fd2c5a07b0f7_9 : Rule :=
  ⟨"房地产权利人可以通过以下方式进行房地产转让：", .option, ["买卖", "拍卖", "抵偿债务", "法人或者其他组织因设立、分立、合并等情形，发生房地产权属转移", "赠与", "以其他合法方式转让"]⟩
theorem rule_fd2c5a07b0f7_9 (i : Nat) (e : Evidence) :
    review check_fd2c5a07b0f7_9 i e = positive check_fd2c5a07b0f7_9.mode ↔
    e.scope check_fd2c5a07b0f7_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd2c5a07b0f7_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd2c5a07b0f7_9 i e
example : tests check_fd2c5a07b0f7_9 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第十八条（节选）　房地产开发企业不得有下列销售行为：(一)未取得新建商品房销售许可证，销售或者变相销售收取款项的；(二)返本销售或者变相返本销售的；(三)发布新建商品房虚假已售、待售信息的。
按项核对明列禁止
-/
def check_fd2c5a07b0f7_18 : Rule :=
  ⟨"房地产开发企业不得有下列销售行为：", .ban, ["未取得新建商品房销售许可证，销售或者变相销售收取款项的", "返本销售或者变相返本销售的", "发布新建商品房虚假已售、待售信息的"]⟩
theorem rule_fd2c5a07b0f7_18 (i : Nat) (e : Evidence) :
    review check_fd2c5a07b0f7_18 i e = positive check_fd2c5a07b0f7_18.mode ↔
    e.scope check_fd2c5a07b0f7_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd2c5a07b0f7_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd2c5a07b0f7_18 i e
example : tests check_fd2c5a07b0f7_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第二十七条（节选）　房地产中介服务机构及其分支机构应当在经营场所公示下列事项：(一)营业执照；(二)资质证书、备案证明；(三)服务内容、范围、合同示范文本和收费标准；(四)执业人员情况；(五)监督投诉机构的电话和地址等。
按项核对办理要求
-/
def check_fd2c5a07b0f7_27 : Rule :=
  ⟨"房地产中介服务机构及其分支机构应当在经营场所公示下列事项：", .duty, ["营业执照", "资质证书、备案证明", "服务内容、范围、合同示范文本和收费标准", "执业人员情况", "监督投诉机构的电话和地址等"]⟩
theorem rule_fd2c5a07b0f7_27 (i : Nat) (e : Evidence) :
    review check_fd2c5a07b0f7_27 i e = positive check_fd2c5a07b0f7_27.mode ↔
    e.scope check_fd2c5a07b0f7_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd2c5a07b0f7_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd2c5a07b0f7_27 i e
example : tests check_fd2c5a07b0f7_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十七条（节选）　禁止投标人有下列相互串通投标或者与招标人串通投标行为：（一）投标人之间相互约定哄抬或者压低投标报价；（二）投标人之间内定中标者，并以此为报价策略参加投标；（三）与招标人在投标前商定投标报价；（四）与招标人商定在投标文件上加注标记；（五）其他串通投标行为。
按项核对明列禁止
-/
def check_ace1addfd1ec_27 : Rule :=
  ⟨"禁止投标人有下列相互串通投标或者与招标人串通投标行为：", .ban, ["投标人之间相互约定哄抬或者压低投标报价", "投标人之间内定中标者，并以此为报价策略参加投标", "与招标人在投标前商定投标报价", "与招标人商定在投标文件上加注标记", "其他串通投标行为"]⟩
theorem rule_ace1addfd1ec_27 (i : Nat) (e : Evidence) :
    review check_ace1addfd1ec_27 i e = positive check_ace1addfd1ec_27.mode ↔
    e.scope check_ace1addfd1ec_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ace1addfd1ec_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ace1addfd1ec_27 i e
example : tests check_ace1addfd1ec_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十五条（节选）　水库以外其他河道管理范围的护堤地，按照下列规定划定：（一）海河、永定新河、独流减河、子牙新河、潮白新河为河堤外坡脚以外各三十米；（二）州河、泃河（含引泃入潮）、还乡河（含故道和分洪道）、蓟运河、青龙湾减河（含引青入潮）、永定河、北运河、金钟河、子牙河、南运河（独流减河以上）、大清河、中亭河（左堤）为河堤外坡脚以外各二十五米；（三）北京排污河、马厂减河（独流减河以上）、新开河为河堤外坡脚以外各二十米；（四）市管河道以外的河道为河堤外坡脚以外各十米。
按项核对办理规定
-/
def check_f3f9cd133403_15 : Rule :=
  ⟨"水库以外其他河道管理范围的护堤地，按照下列规定划定：", .standard, ["海河、永定新河、独流减河、子牙新河、潮白新河为河堤外坡脚以外各三十米", "州河、泃河（含引泃入潮）、还乡河（含故道和分洪道）、蓟运河、青龙湾减河（含引青入潮）、永定河、北运河、金钟河、子牙河、南运河（独流减河以上）、大清河、中亭河（左堤）为河堤外坡脚以外各二十五米", "北京排污河、马厂减河（独流减河以上）、新开河为河堤外坡脚以外各二十米", "市管河道以外的河道为河堤外坡脚以外各十米"]⟩
theorem rule_f3f9cd133403_15 (i : Nat) (e : Evidence) :
    review check_f3f9cd133403_15 i e = positive check_f3f9cd133403_15.mode ↔
    e.scope check_f3f9cd133403_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3f9cd133403_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3f9cd133403_15 i e
example : tests check_f3f9cd133403_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十九条（节选）　水库以外其他河道的保护范围按照下列规定划定：（一）本条例第十五条第一款第一项规定的河道，为护堤地以外三十米；（二）本条例第十五条第一款第二项规定的河道，为护堤地以外二十米；（三）本条例第十五条第一款第三项规定的河道，为护堤地以外十五米。
按项核对办理规定
-/
def check_f3f9cd133403_19 : Rule :=
  ⟨"水库以外其他河道的保护范围按照下列规定划定：", .standard, ["本条例第十五条第一款第一项规定的河道，为护堤地以外三十米", "本条例第十五条第一款第二项规定的河道，为护堤地以外二十米", "本条例第十五条第一款第三项规定的河道，为护堤地以外十五米"]⟩
theorem rule_f3f9cd133403_19 (i : Nat) (e : Evidence) :
    review check_f3f9cd133403_19 i e = positive check_f3f9cd133403_19.mode ↔
    e.scope check_f3f9cd133403_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3f9cd133403_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3f9cd133403_19 i e
example : tests check_f3f9cd133403_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第十九条（节选）　首次业主大会会议应当讨论决定下列事项：（一）业主大会议事规则；（二）管理规约；（三）选举业主委员会；（四）物业管理服务内容和服务标准；（五）涉及业主共有和共同管理权利的其他重大事项。
按项核对审议与决定事项
-/
def check_d020bc3e5b24_19 : Rule :=
  ⟨"首次业主大会会议应当讨论决定下列事项：", .agenda, ["业主大会议事规则", "管理规约", "选举业主委员会", "物业管理服务内容和服务标准", "涉及业主共有和共同管理权利的其他重大事项"]⟩
theorem rule_d020bc3e5b24_19 (i : Nat) (e : Evidence) :
    review check_d020bc3e5b24_19 i e = positive check_d020bc3e5b24_19.mode ↔
    e.scope check_d020bc3e5b24_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d020bc3e5b24_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d020bc3e5b24_19 i e
example : tests check_d020bc3e5b24_19 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十三条（节选）　特种设备使用单位按照下列规定确定:（一）自行管理的，所有权人为使用单位；（二）委托物业服务企业或者其他管理人管理的，受委托方为使用单位；（三）出租配有特种设备的场所的，可以约定使用单位，未作约定的，出租方为使用单位。
按项核对办理规定
-/
def check_d171608ee244_23 : Rule :=
  ⟨"特种设备使用单位按照下列规定确定:", .standard, ["自行管理的，所有权人为使用单位", "委托物业服务企业或者其他管理人管理的，受委托方为使用单位", "出租配有特种设备的场所的，可以约定使用单位，未作约定的，出租方为使用单位"]⟩
theorem rule_d171608ee244_23 (i : Nat) (e : Evidence) :
    review check_d171608ee244_23 i e = positive check_d171608ee244_23.mode ↔
    e.scope check_d171608ee244_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d171608ee244_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d171608ee244_23 i e
example : tests check_d171608ee244_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第十七条（节选）　任何单位和个人在电力线路保护区内进行下列作业或者活动的，应当经电力主管部门批准，并采取安全措施后，方可进行：(一)在架空电力线路保护区内进行工程施工、打桩、钻探、开挖等作业；(二)起重机械的任何部位进入架空电力线路保护区进行施工；(三)高度超过四米的车辆或者机械通过架空电力线路；(四)小于导线距穿越物体之间的安全距离，通过架空电力线路保护区；(五)在电力电缆线路保护区内进行作业；(六)其他可能危害电力线路保护区的作业或者活动。
按项核对办理要求
-/
def check_42d4e63e4bc2_17 : Rule :=
  ⟨"任何单位和个人在电力线路保护区内进行下列作业或者活动的，应当经电力主管部门批准，并采取安全措施后，方可进行：", .duty, ["在架空电力线路保护区内进行工程施工、打桩、钻探、开挖等作业", "起重机械的任何部位进入架空电力线路保护区进行施工", "高度超过四米的车辆或者机械通过架空电力线路", "小于导线距穿越物体之间的安全距离，通过架空电力线路保护区", "在电力电缆线路保护区内进行作业", "其他可能危害电力线路保护区的作业或者活动"]⟩
theorem rule_42d4e63e4bc2_17 (i : Nat) (e : Evidence) :
    review check_42d4e63e4bc2_17 i e = positive check_42d4e63e4bc2_17.mode ↔
    e.scope check_42d4e63e4bc2_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_42d4e63e4bc2_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_42d4e63e4bc2_17 i e
example : tests check_42d4e63e4bc2_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十五条（节选）　禁止在下列区域内建设养殖场、养殖小区：（一）生活饮用水的水源保护区，风景名胜区，以及自然保护区的核心区和缓冲区；（二）城镇居民区、文化教育科学研究区等人口集中区域；（三）法律、法规规定的其他禁养区域。
按项核对明列禁止
-/
def check_51f6bbf57ecc_15 : Rule :=
  ⟨"禁止在下列区域内建设养殖场、养殖小区：", .ban, ["生活饮用水的水源保护区，风景名胜区，以及自然保护区的核心区和缓冲区", "城镇居民区、文化教育科学研究区等人口集中区域", "法律、法规规定的其他禁养区域"]⟩
theorem rule_51f6bbf57ecc_15 (i : Nat) (e : Evidence) :
    review check_51f6bbf57ecc_15 i e = positive check_51f6bbf57ecc_15.mode ↔
    e.scope check_51f6bbf57ecc_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51f6bbf57ecc_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51f6bbf57ecc_15 i e
example : tests check_51f6bbf57ecc_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十条（节选）　引导当事人选择纠纷解决途径，按照下列次序进行：（一）在不违反法律法规的前提下，引导当事人优先通过协商自行达成和解；（二）当事人不愿和解或者和解不成的，引导调解；（三）当事人不愿调解或者调解不成，或者纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径。
按项核对政策支持
-/
def check_2aa8d306f41a_30 : Rule :=
  ⟨"引导当事人选择纠纷解决途径，按照下列次序进行：", .support, ["在不违反法律法规的前提下，引导当事人优先通过协商自行达成和解", "当事人不愿和解或者和解不成的，引导调解", "当事人不愿调解或者调解不成，或者纠纷不适宜调解的，引导当事人选择其他非诉讼或者诉讼途径"]⟩
theorem rule_2aa8d306f41a_30 (i : Nat) (e : Evidence) :
    review check_2aa8d306f41a_30 i e = positive check_2aa8d306f41a_30.mode ↔
    e.scope check_2aa8d306f41a_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2aa8d306f41a_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2aa8d306f41a_30 i e
example : tests check_2aa8d306f41a_30 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十一条（节选）　探矿权人提出的下列矿产资源勘查报告，应当经评审机构评审，向市地质矿产主管部门备案：（一）金属、非金属矿床的勘查报告；（二）水源地建设使用的各类地下水勘查报告；（三）地热田、矿泉水田以及勘探区内的地热单井、矿泉水单井勘查报告；（四）矿种、矿产工业指标、探明储量发生重大变化，重新编制的勘查报告；（五）开采过程中储量升级，重新编制的勘查报告。
按项核对办理要求
-/
def check_f9fb3963a707_11 : Rule :=
  ⟨"探矿权人提出的下列矿产资源勘查报告，应当经评审机构评审，向市地质矿产主管部门备案：", .duty, ["金属、非金属矿床的勘查报告", "水源地建设使用的各类地下水勘查报告", "地热田、矿泉水田以及勘探区内的地热单井、矿泉水单井勘查报告", "矿种、矿产工业指标、探明储量发生重大变化，重新编制的勘查报告", "开采过程中储量升级，重新编制的勘查报告"]⟩
theorem rule_f9fb3963a707_11 (i : Nat) (e : Evidence) :
    review check_f9fb3963a707_11 i e = positive check_f9fb3963a707_11.mode ↔
    e.scope check_f9fb3963a707_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9fb3963a707_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9fb3963a707_11 i e
example : tests check_f9fb3963a707_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十六条（节选）　行政机关、法律法规授权的具有管理公共事务职能的组织在法定权限范围内，就相关联的事项可以对失信主体依法采取以下惩戒措施：（一）在办理行政许可过程中，根据实际情况减少对其采取承诺制审批等便利化措施的范围；（二）在公共资源交易中，给予信用减分、降低信用等级；（三）在日常监管中，列为重点监管对象，增加监管频次，加强现场检查；（四）对失信主体进行约谈，约谈情况应当记入信用记录；（五）法律、法规和国家有关规定明确的其他惩戒措施。
按项核对可选方式
-/
def check_3f085cebdfae_26 : Rule :=
  ⟨"行政机关、法律法规授权的具有管理公共事务职能的组织在法定权限范围内，就相关联的事项可以对失信主体依法采取以下惩戒措施：", .option, ["在办理行政许可过程中，根据实际情况减少对其采取承诺制审批等便利化措施的范围", "在公共资源交易中，给予信用减分、降低信用等级", "在日常监管中，列为重点监管对象，增加监管频次，加强现场检查", "对失信主体进行约谈，约谈情况应当记入信用记录", "法律、法规和国家有关规定明确的其他惩戒措施"]⟩
theorem rule_3f085cebdfae_26 (i : Nat) (e : Evidence) :
    review check_3f085cebdfae_26 i e = positive check_3f085cebdfae_26.mode ↔
    e.scope check_3f085cebdfae_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f085cebdfae_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f085cebdfae_26 i e
example : tests check_3f085cebdfae_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第五十九条（节选）　市和区财政性科学技术资金应当按照国家和本市规定投入，主要用于下列事项：（一）基础研究、前沿技术研究、社会公益性技术研究和重大共性关键技术研究；（二）重大新产品、新工艺的研究开发和重大科学技术成果的转化；（三）应用基础研究和社会公益性技术研究的科学技术研究开发机构的运行；（四）科学技术基础条件与设施建设；（五）科学技术全域普及、交流与合作；（六）科学技术奖励；（七）资助知识产权工作；（八）关系生态环境和人民生命健康的科学技术研究开发和成果的应用、推广；（九）农业新品种、新技术的研究开发和农业科技成果的应用、推广；（十）科学技术人员的培养、吸引和使用；（十一）其他与科学技术进步相关的活动。
按项核对办理要求
-/
def check_31d3ab42cd18_59 : Rule :=
  ⟨"市和区财政性科学技术资金应当按照国家和本市规定投入，主要用于下列事项：", .duty, ["基础研究、前沿技术研究、社会公益性技术研究和重大共性关键技术研究", "重大新产品、新工艺的研究开发和重大科学技术成果的转化", "应用基础研究和社会公益性技术研究的科学技术研究开发机构的运行", "科学技术基础条件与设施建设", "科学技术全域普及、交流与合作", "科学技术奖励", "资助知识产权工作", "关系生态环境和人民生命健康的科学技术研究开发和成果的应用、推广", "农业新品种、新技术的研究开发和农业科技成果的应用、推广", "科学技术人员的培养、吸引和使用", "其他与科学技术进步相关的活动"]⟩
theorem rule_31d3ab42cd18_59 (i : Nat) (e : Evidence) :
    review check_31d3ab42cd18_59 i e = positive check_31d3ab42cd18_59.mode ↔
    e.scope check_31d3ab42cd18_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_31d3ab42cd18_59 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_31d3ab42cd18_59 i e
example : tests check_31d3ab42cd18_59 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第十七条（节选）　绿化建设责任按照下列规定确定：（一）公园绿地的绿化由市和区城市管理主管部门组织建设；（二）城市道路、公路等用地范围内绿地的绿化由有关建设单位组织建设；（三）建设工程项目附属绿地的绿化由建设工程项目的建设单位组织建设；（四）铁路、河道、湖泊、水库等管理范围内绿地的绿化由有关建设单位组织建设；（五）绿道由市城市管理主管部门、市林业行政主管部门和区人民政府组织建设；（六）造林绿化由林业行政主管部门组织建设；（七）郊野公园由市林业行政主管部门和区人民政府组织建设；（八）村庄绿化由村民委员会组织建设。
按项核对办理规定
-/
def check_99faa2112e8c_17 : Rule :=
  ⟨"绿化建设责任按照下列规定确定：", .standard, ["公园绿地的绿化由市和区城市管理主管部门组织建设", "城市道路、公路等用地范围内绿地的绿化由有关建设单位组织建设", "建设工程项目附属绿地的绿化由建设工程项目的建设单位组织建设", "铁路、河道、湖泊、水库等管理范围内绿地的绿化由有关建设单位组织建设", "绿道由市城市管理主管部门、市林业行政主管部门和区人民政府组织建设", "造林绿化由林业行政主管部门组织建设", "郊野公园由市林业行政主管部门和区人民政府组织建设", "村庄绿化由村民委员会组织建设"]⟩
theorem rule_99faa2112e8c_17 (i : Nat) (e : Evidence) :
    review check_99faa2112e8c_17 i e = positive check_99faa2112e8c_17.mode ↔
    e.scope check_99faa2112e8c_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99faa2112e8c_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99faa2112e8c_17 i e
example : tests check_99faa2112e8c_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第四十二条（节选）　砍伐城市树木审批按照下列规定分级管理：（一）每处需要砍伐树木十株以下的，由区城市管理主管部门审批；（二）每处需要砍伐树木十一株以上不足五十株或者单株胸径二十厘米以上的，由区城市管理主管部门审核，报市城市管理主管部门审批；（三）每处需要砍伐树木五十株以上或者单株胸径四十厘米以上的，由区城市管理主管部门提出初审意见，经市城市管理主管部门审核后，报市人民政府批准。
按项核对办理规定
-/
def check_99faa2112e8c_42 : Rule :=
  ⟨"砍伐城市树木审批按照下列规定分级管理：", .standard, ["每处需要砍伐树木十株以下的，由区城市管理主管部门审批", "每处需要砍伐树木十一株以上不足五十株或者单株胸径二十厘米以上的，由区城市管理主管部门审核，报市城市管理主管部门审批", "每处需要砍伐树木五十株以上或者单株胸径四十厘米以上的，由区城市管理主管部门提出初审意见，经市城市管理主管部门审核后，报市人民政府批准"]⟩
theorem rule_99faa2112e8c_42 (i : Nat) (e : Evidence) :
    review check_99faa2112e8c_42 i e = positive check_99faa2112e8c_42.mode ↔
    e.scope check_99faa2112e8c_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99faa2112e8c_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99faa2112e8c_42 i e
example : tests check_99faa2112e8c_42 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第九条（节选）　依法举办的老年人学校享有下列权利：(一)按照批准的办学章程自主管理；(二)根据老年人的需要，自主设置专业、课程，制定教学计划，组织实施教育教学活动；(三)对学员进行学籍管理，实施奖励，颁发相应的证书；(四)聘任教师及其他职工，实施奖励或者处分；(五)进行老年教育科学研究；(六)开展教育交流与合作；(七)接受社会捐赠和境外资助；(八)拒绝任何组织和个人对教育、教学活动的非法干涉。
按项核对权利行使
-/
def check_6c21e014ad3a_9 : Rule :=
  ⟨"依法举办的老年人学校享有下列权利：", .right, ["按照批准的办学章程自主管理", "根据老年人的需要，自主设置专业、课程，制定教学计划，组织实施教育教学活动", "对学员进行学籍管理，实施奖励，颁发相应的证书", "聘任教师及其他职工，实施奖励或者处分", "进行老年教育科学研究", "开展教育交流与合作", "接受社会捐赠和境外资助", "拒绝任何组织和个人对教育、教学活动的非法干涉"]⟩
theorem rule_6c21e014ad3a_9 (i : Nat) (e : Evidence) :
    review check_6c21e014ad3a_9 i e = positive check_6c21e014ad3a_9.mode ↔
    e.scope check_6c21e014ad3a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c21e014ad3a_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6c21e014ad3a_9 i e
example : tests check_6c21e014ad3a_9 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十二条（节选）　任何单位和个人不得销售下列计量器具：（一）无计量检定合格印、证的；（二）用不合格零配件装配的；（三）未标明型号、规格、量限和准确度等级的；（四）新产品未经定型鉴定、样机试验的；（五）违反国家规定使用非法定计量单位的；（六）国家和本市明令淘汰和禁止进口的。
按项核对明列禁止
-/
def check_7a93d9ae69e7_22 : Rule :=
  ⟨"任何单位和个人不得销售下列计量器具：", .ban, ["无计量检定合格印、证的", "用不合格零配件装配的", "未标明型号、规格、量限和准确度等级的", "新产品未经定型鉴定、样机试验的", "违反国家规定使用非法定计量单位的", "国家和本市明令淘汰和禁止进口的"]⟩
theorem rule_7a93d9ae69e7_22 (i : Nat) (e : Evidence) :
    review check_7a93d9ae69e7_22 i e = positive check_7a93d9ae69e7_22.mode ↔
    e.scope check_7a93d9ae69e7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a93d9ae69e7_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7a93d9ae69e7_22 i e
example : tests check_7a93d9ae69e7_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十六条（节选）　轨道交通应当按照下列标准划定安全保护区：（一）地下车站与隧道结构外边线外侧五十米内；（二）地面车站、高架车站以及线路轨道结构外边线外侧三十米内；（三）出入口、通风亭、变电站等附属建筑物、构筑物结构外边线外侧十米内；（四）过河隧道结构外边线一百米内。
按项核对办理要求
-/
def check_c1d7edb43805_16 : Rule :=
  ⟨"轨道交通应当按照下列标准划定安全保护区：", .duty, ["地下车站与隧道结构外边线外侧五十米内", "地面车站、高架车站以及线路轨道结构外边线外侧三十米内", "出入口、通风亭、变电站等附属建筑物、构筑物结构外边线外侧十米内", "过河隧道结构外边线一百米内"]⟩
theorem rule_c1d7edb43805_16 (i : Nat) (e : Evidence) :
    review check_c1d7edb43805_16 i e = positive check_c1d7edb43805_16.mode ↔
    e.scope check_c1d7edb43805_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1d7edb43805_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c1d7edb43805_16 i e
example : tests check_c1d7edb43805_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十五条（节选）　市、区人大财经委员会对预算草案初步方案及上一年预算执行情况的初步审查，重点审查下列内容：（一）上一年预算执行情况是否符合本级人民代表大会的预算决议的要求；（二）预算安排是否符合法律、法规的规定和国家的财政经济政策，是否符合本行政区域经济社会发展的实际情况；（三）收入预算编制是否与经济社会发展水平相适应，是否与财政政策相衔接，是否根据经济政策调整等因素进行科学预测；（四）支出预算安排是否贯彻落实中央重大方针政策要求和本行政区域年度经济社会发展目标，是否符合国民经济和社会发展相关规划和中期财政规划，是否满足政府公共支出的合理需要；（五）重点支出和重大投资项目安排是否符合本行政区域重点工作需要，预算安排是否科学、规范、适当，绩效目标是否明确、可行；（六）部门预算是否涵盖部门的全部收支，人员经费和公用经费是否符合有关政策规定，项目支出安排是否与支出政策衔接匹配，绩效评价机制是否健全；（七）财政转移支付安排是否与财政事权和支出责任相匹配，是否科学规范、公平公正，结构是否合理、适当，是否有效推进地区间基本公共服务均等化；（八）政府债务是否合法、合理，债务规模是否严格限定在国家批准的额度范围内，资金使用是否符合国家规定和我市实际需要，是否有偿还计划和稳定的偿还资金来源；（九）与预算有关重要事项的说明是否清晰，实现预算的保证措施是否积极可行。
按项核对审议与决定事项
-/
def check_83d7a4b95db2_15 : Rule :=
  ⟨"市、区人大财经委员会对预算草案初步方案及上一年预算执行情况的初步审查，重点审查下列内容：", .agenda, ["上一年预算执行情况是否符合本级人民代表大会的预算决议的要求", "预算安排是否符合法律、法规的规定和国家的财政经济政策，是否符合本行政区域经济社会发展的实际情况", "收入预算编制是否与经济社会发展水平相适应，是否与财政政策相衔接，是否根据经济政策调整等因素进行科学预测", "支出预算安排是否贯彻落实中央重大方针政策要求和本行政区域年度经济社会发展目标，是否符合国民经济和社会发展相关规划和中期财政规划，是否满足政府公共支出的合理需要", "重点支出和重大投资项目安排是否符合本行政区域重点工作需要，预算安排是否科学、规范、适当，绩效目标是否明确、可行", "部门预算是否涵盖部门的全部收支，人员经费和公用经费是否符合有关政策规定，项目支出安排是否与支出政策衔接匹配，绩效评价机制是否健全", "财政转移支付安排是否与财政事权和支出责任相匹配，是否科学规范、公平公正，结构是否合理、适当，是否有效推进地区间基本公共服务均等化", "政府债务是否合法、合理，债务规模是否严格限定在国家批准的额度范围内，资金使用是否符合国家规定和我市实际需要，是否有偿还计划和稳定的偿还资金来源", "与预算有关重要事项的说明是否清晰，实现预算的保证措施是否积极可行"]⟩
theorem rule_83d7a4b95db2_15 (i : Nat) (e : Evidence) :
    review check_83d7a4b95db2_15 i e = positive check_83d7a4b95db2_15.mode ↔
    e.scope check_83d7a4b95db2_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83d7a4b95db2_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83d7a4b95db2_15 i e
example : tests check_83d7a4b95db2_15 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十九条（节选）　市、区人大常委会和乡镇人民代表大会对预算执行情况重点监督下列内容：（一）执行本级人民代表大会关于预算决议的情况；（二）预算批复情况；（三）实现预算的保证措施的落实情况；（四）依法征收各项税费和其他财政收入情况；（五）支出预算的总量与结构情况；（六）重点支出和重大投资项目的预算执行及绩效目标完成情况；（七）部门预算执行情况；（八）财政转移支付资金的安排和使用情况；（九）政府债务规模、结构、使用和偿还情况；（十）国有资本经营预算执行情况；（十一）社会保险基金收支管理情况；（十二）结转结余资金管理使用情况；（十三）预算执行中发生的其他重要事项。
按项核对审议与决定事项
-/
def check_83d7a4b95db2_19 : Rule :=
  ⟨"市、区人大常委会和乡镇人民代表大会对预算执行情况重点监督下列内容：", .agenda, ["执行本级人民代表大会关于预算决议的情况", "预算批复情况", "实现预算的保证措施的落实情况", "依法征收各项税费和其他财政收入情况", "支出预算的总量与结构情况", "重点支出和重大投资项目的预算执行及绩效目标完成情况", "部门预算执行情况", "财政转移支付资金的安排和使用情况", "政府债务规模、结构、使用和偿还情况", "国有资本经营预算执行情况", "社会保险基金收支管理情况", "结转结余资金管理使用情况", "预算执行中发生的其他重要事项"]⟩
theorem rule_83d7a4b95db2_19 (i : Nat) (e : Evidence) :
    review check_83d7a4b95db2_19 i e = positive check_83d7a4b95db2_19.mode ↔
    e.scope check_83d7a4b95db2_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83d7a4b95db2_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83d7a4b95db2_19 i e
example : tests check_83d7a4b95db2_19 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十九条（节选）　市、区人大财经委员会对预算调整初步方案主要审查以下内容：（一）调整的依据；（二）调整的项目和数额及其必要性与可行性；（三）收支结构调整的合规性和合理性；（四）与预算调整有关的其他重要事项。
按项核对审议与决定事项
-/
def check_83d7a4b95db2_29 : Rule :=
  ⟨"市、区人大财经委员会对预算调整初步方案主要审查以下内容：", .agenda, ["调整的依据", "调整的项目和数额及其必要性与可行性", "收支结构调整的合规性和合理性", "与预算调整有关的其他重要事项"]⟩
theorem rule_83d7a4b95db2_29 (i : Nat) (e : Evidence) :
    review check_83d7a4b95db2_29 i e = positive check_83d7a4b95db2_29.mode ↔
    e.scope check_83d7a4b95db2_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83d7a4b95db2_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_83d7a4b95db2_29 i e
example : tests check_83d7a4b95db2_29 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
