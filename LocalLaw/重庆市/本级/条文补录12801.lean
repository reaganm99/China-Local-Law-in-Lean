import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第二十一条（节选）　公共人力资源服务机构提供下列服务，不得收费：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和人才政策法规咨询；（四）对就业困难人员实施就业援助；（五）办理就业登记、失业登记等事务；（六）办理高等学校、中等职业学校、技工学校毕业生接收手续；（七）人才引进和服务；（八）流动人员人事档案管理；（九）市、区县（自治县）人民政府确定的其他公益性服务。
列举禁令的行为命中
-/
def check_36aa6ed1d30c_21 : Rule :=
  ⟨"公共人力资源服务机构提供下列服务，不得收费：", .prohibited, ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和人才政策法规咨询", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续", "人才引进和服务", "流动人员人事档案管理", "市、区县（自治县）人民政府确定的其他公益性服务"]⟩
theorem rule_36aa6ed1d30c_21 (e : Evidence) :
    confirmed check_36aa6ed1d30c_21 e = true ↔ e.sameCase = true ∧ e.common check_36aa6ed1d30c_21.head = .yes ∧
      (∃ s ∈ check_36aa6ed1d30c_21.items, matched check_36aa6ed1d30c_21 e s = true) ∧
      (requiresAll check_36aa6ed1d30c_21.mode = true → ∀ s ∈ check_36aa6ed1d30c_21.items, accounted check_36aa6ed1d30c_21 e s = true) :=
  confirmed_iff check_36aa6ed1d30c_21 e
set_option maxRecDepth 4096 in
example : tests check_36aa6ed1d30c_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第五条（节选）　下列事项可以作为代表议案提出：（一）保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定在本市实施中的重大问题；（二）制定、修改、废止和解释本市地方性法规；（三）对本级人民政府、监察委员会、人民法院和人民检察院的工作实施监督的事项；（四）应当由市人民代表大会作出决议、决定的重大事项；（五）属于市人民代表大会职权范围内的其他事项。
列举事项的分项归属
-/
def check_60e5784da9e6_5 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["保证宪法、法律、行政法规、地方性法规和上级人民代表大会及其常务委员会决议、决定在本市实施中的重大问题", "制定、修改、废止和解释本市地方性法规", "对本级人民政府、监察委员会、人民法院和人民检察院的工作实施监督的事项", "应当由市人民代表大会作出决议、决定的重大事项", "属于市人民代表大会职权范围内的其他事项"]⟩
theorem rule_60e5784da9e6_5 (e : Evidence) :
    confirmed check_60e5784da9e6_5 e = true ↔ e.sameCase = true ∧ e.common check_60e5784da9e6_5.head = .yes ∧
      (∃ s ∈ check_60e5784da9e6_5.items, matched check_60e5784da9e6_5 e s = true) ∧
      (requiresAll check_60e5784da9e6_5.mode = true → ∀ s ∈ check_60e5784da9e6_5.items, accounted check_60e5784da9e6_5 e s = true) :=
  confirmed_iff check_60e5784da9e6_5 e
set_option maxRecDepth 4096 in
example : tests check_60e5784da9e6_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第六条（节选）　下列国家机关（机构）和人员可以依法提出市人大常委会讨论决定重大事项的议案：（一）市人大常委会主任会议；（二）市人民政府、市监察委员会、市高级人民法院、市人民检察院；（三）市人民代表大会专门委员会；（四）市人大常委会组成人员五人以上联名；（五）市人民代表大会闭会期间，人大代表十人以上联名。
列举事项的分项归属
-/
def check_2fd623423ffc_6 : Rule :=
  ⟨"下列国家机关（机构）和人员可以依法提出市人大常委会讨论决定重大事项的议案：", .candidate, ["市人大常委会主任会议", "市人民政府、市监察委员会、市高级人民法院、市人民检察院", "市人民代表大会专门委员会", "市人大常委会组成人员五人以上联名", "市人民代表大会闭会期间，人大代表十人以上联名"]⟩
theorem rule_2fd623423ffc_6 (e : Evidence) :
    confirmed check_2fd623423ffc_6 e = true ↔ e.sameCase = true ∧ e.common check_2fd623423ffc_6.head = .yes ∧
      (∃ s ∈ check_2fd623423ffc_6.items, matched check_2fd623423ffc_6 e s = true) ∧
      (requiresAll check_2fd623423ffc_6.mode = true → ∀ s ∈ check_2fd623423ffc_6.items, accounted check_2fd623423ffc_6 e s = true) :=
  confirmed_iff check_2fd623423ffc_6 e
set_option maxRecDepth 4096 in
example : tests check_2fd623423ffc_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十条（节选）　属于常委会职权范围的下列事项，可以作为议案提请常委会会议审议：（一）《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》规定的有关事项；（二）《重庆市人民代表大会常务委员会讨论决定重大事项的规定》确定的有关事项；（三）法律、法规规定的其他事项，市人民代表大会授权审议、决定的事项和常委会认为需要审议、决定的其他重大事项。
列举事项的分项归属
-/
def check_e4757f3902c2_20 : Rule :=
  ⟨"属于常委会职权范围的下列事项，可以作为议案提请常委会会议审议：", .candidate, ["《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》规定的有关事项", "《重庆市人民代表大会常务委员会讨论决定重大事项的规定》确定的有关事项", "法律、法规规定的其他事项，市人民代表大会授权审议、决定的事项和常委会认为需要审议、决定的其他重大事项"]⟩
theorem rule_e4757f3902c2_20 (e : Evidence) :
    confirmed check_e4757f3902c2_20 e = true ↔ e.sameCase = true ∧ e.common check_e4757f3902c2_20.head = .yes ∧
      (∃ s ∈ check_e4757f3902c2_20.items, matched check_e4757f3902c2_20 e s = true) ∧
      (requiresAll check_e4757f3902c2_20.mode = true → ∀ s ∈ check_e4757f3902c2_20.items, accounted check_e4757f3902c2_20 e s = true) :=
  confirmed_iff check_e4757f3902c2_20 e
set_option maxRecDepth 4096 in
example : tests check_e4757f3902c2_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第二十三条（节选）　取得线路经营权应当符合下列条件：（一）依法取得道路运输经营许可证的企业法人。（二）从事主城区线路经营的企业应当有五百辆以上自有产权的十座以上客运车辆，五千万元以上的固定资产；从事主城区以外各区县（自治县）线路经营的企业应当有三十辆以上自有产权的十座以上的客运车辆，三百万元以上的固定资产。（三）有符合规定条件的客运管理人员、驾驶员等从业人员。（四）有可行的线路经营方案和安全管理措施。（五）安全服务质量考核合格。（六）法律、法规规定的其他条件。
逐项要求的履行记录
-/
def check_e8bbcef12b25_23 : Rule :=
  ⟨"取得线路经营权应当符合下列条件：", .duty, ["依法取得道路运输经营许可证的企业法人", "从事主城区线路经营的企业应当有五百辆以上自有产权的十座以上客运车辆，五千万元以上的固定资产；从事主城区以外各区县（自治县）线路经营的企业应当有三十辆以上自有产权的十座以上的客运车辆，三百万元以上的固定资产", "有符合规定条件的客运管理人员、驾驶员等从业人员", "有可行的线路经营方案和安全管理措施", "安全服务质量考核合格", "法律、法规规定的其他条件"]⟩
theorem rule_e8bbcef12b25_23 (e : Evidence) :
    confirmed check_e8bbcef12b25_23 e = true ↔ e.sameCase = true ∧ e.common check_e8bbcef12b25_23.head = .yes ∧
      (∃ s ∈ check_e8bbcef12b25_23.items, matched check_e8bbcef12b25_23 e s = true) ∧
      (requiresAll check_e8bbcef12b25_23.mode = true → ∀ s ∈ check_e8bbcef12b25_23.items, accounted check_e8bbcef12b25_23 e s = true) :=
  confirmed_iff check_e8bbcef12b25_23 e
set_option maxRecDepth 4096 in
example : tests check_e8bbcef12b25_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第七十三条（节选）　进入规划审批程序的下列违法建设由城乡规划主管部门负责查处:（一）取得选址意见书、附有规划条件的国有建设用地使用权、建设用地规划许可证或者建设工程设计方案通过审查，但未取得建设工程规划许可证进行建设的；（二）擅自改变建设工程规划许可证及附件、附图的许可内容进行建设的；（三）擅自改变城乡规划主管部门核发的乡村建设规划许可证及附件、附图的许可内容进行建设的；（四）擅自改变临时建设工程规划批准文件的内容进行建设，经批准建设的临时建（构）筑物逾期未拆除或者使用期限未满因实施城乡规划需要拆除而逾期未拆除的。
列举事项的分项归属
-/
def check_be7bfb6ca5d0_73 : Rule :=
  ⟨"进入规划审批程序的下列违法建设由城乡规划主管部门负责查处:", .candidate, ["取得选址意见书、附有规划条件的国有建设用地使用权、建设用地规划许可证或者建设工程设计方案通过审查，但未取得建设工程规划许可证进行建设的", "擅自改变建设工程规划许可证及附件、附图的许可内容进行建设的", "擅自改变城乡规划主管部门核发的乡村建设规划许可证及附件、附图的许可内容进行建设的", "擅自改变临时建设工程规划批准文件的内容进行建设，经批准建设的临时建（构）筑物逾期未拆除或者使用期限未满因实施城乡规划需要拆除而逾期未拆除的"]⟩
theorem rule_be7bfb6ca5d0_73 (e : Evidence) :
    confirmed check_be7bfb6ca5d0_73 e = true ↔ e.sameCase = true ∧ e.common check_be7bfb6ca5d0_73.head = .yes ∧
      (∃ s ∈ check_be7bfb6ca5d0_73.items, matched check_be7bfb6ca5d0_73 e s = true) ∧
      (requiresAll check_be7bfb6ca5d0_73.mode = true → ∀ s ∈ check_be7bfb6ca5d0_73.items, accounted check_be7bfb6ca5d0_73 e s = true) :=
  confirmed_iff check_be7bfb6ca5d0_73 e
set_option maxRecDepth 4096 in
example : tests check_be7bfb6ca5d0_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第七条（节选）　下列新增农村居民，有资格承包由本集体经济组织发包的农村土地：（一）本集体经济组织成员新生子女；（二）因婚姻关系、依法收养将户口迁入本集体经济组织的人员；（三）因国家建设等需要，依法安置并将户口迁入本集体经济组织的移民；（四）其他依法将户口迁入本集体经济组织，且经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意；（五）法律、法规规定的其他情形。
列举事项的分项归属
-/
def check_209bd84f4ce5_7 : Rule :=
  ⟨"下列新增农村居民，有资格承包由本集体经济组织发包的农村土地：", .candidate, ["本集体经济组织成员新生子女", "因婚姻关系、依法收养将户口迁入本集体经济组织的人员", "因国家建设等需要，依法安置并将户口迁入本集体经济组织的移民", "其他依法将户口迁入本集体经济组织，且经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意", "法律、法规规定的其他情形"]⟩
theorem rule_209bd84f4ce5_7 (e : Evidence) :
    confirmed check_209bd84f4ce5_7 e = true ↔ e.sameCase = true ∧ e.common check_209bd84f4ce5_7.head = .yes ∧
      (∃ s ∈ check_209bd84f4ce5_7.items, matched check_209bd84f4ce5_7 e s = true) ∧
      (requiresAll check_209bd84f4ce5_7.mode = true → ∀ s ∈ check_209bd84f4ce5_7.items, accounted check_209bd84f4ce5_7 e s = true) :=
  confirmed_iff check_209bd84f4ce5_7 e
set_option maxRecDepth 4096 in
example : tests check_209bd84f4ce5_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十八条（节选）　人大常委会对本级人民代表大会选举或者人大常委会任命的国家机关工作人员就下列内容进行监督：（一）遵守和执行法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况；（二）履行法定职责情况；（三）履行任前表态发言的情况；（四）廉洁自律情况。
列举事项的分项归属
-/
def check_5da8a2c44507_78 : Rule :=
  ⟨"人大常委会对本级人民代表大会选举或者人大常委会任命的国家机关工作人员就下列内容进行监督：", .candidate, ["遵守和执行法律、法规以及上级和本级人民代表大会及其常务委员会决议、决定的情况", "履行法定职责情况", "履行任前表态发言的情况", "廉洁自律情况"]⟩
theorem rule_5da8a2c44507_78 (e : Evidence) :
    confirmed check_5da8a2c44507_78 e = true ↔ e.sameCase = true ∧ e.common check_5da8a2c44507_78.head = .yes ∧
      (∃ s ∈ check_5da8a2c44507_78.items, matched check_5da8a2c44507_78 e s = true) ∧
      (requiresAll check_5da8a2c44507_78.mode = true → ∀ s ∈ check_5da8a2c44507_78.items, accounted check_5da8a2c44507_78 e s = true) :=
  confirmed_iff check_5da8a2c44507_78 e
set_option maxRecDepth 4096 in
example : tests check_5da8a2c44507_78 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十四条（节选）　遇有下列特殊情况的，经本机关负责人批准，审计机关可以直接持审计通知书实施审计：（一）办理紧急事项的；（二）被审计单位涉嫌转移、隐匿、篡改、毁弃有关财政收支、财务收支资料，转移、隐匿有关资产或者串通提供伪证等严重违法违规行为的；（三）有其他特殊情况的。
列举事项的分项归属
-/
def check_81c1be8200d1_24 : Rule :=
  ⟨"遇有下列特殊情况的，经本机关负责人批准，审计机关可以直接持审计通知书实施审计：", .candidate, ["办理紧急事项的", "被审计单位涉嫌转移、隐匿、篡改、毁弃有关财政收支、财务收支资料，转移、隐匿有关资产或者串通提供伪证等严重违法违规行为的", "有其他特殊情况的"]⟩
theorem rule_81c1be8200d1_24 (e : Evidence) :
    confirmed check_81c1be8200d1_24 e = true ↔ e.sameCase = true ∧ e.common check_81c1be8200d1_24.head = .yes ∧
      (∃ s ∈ check_81c1be8200d1_24.items, matched check_81c1be8200d1_24 e s = true) ∧
      (requiresAll check_81c1be8200d1_24.mode = true → ∀ s ∈ check_81c1be8200d1_24.items, accounted check_81c1be8200d1_24 e s = true) :=
  confirmed_iff check_81c1be8200d1_24 e
set_option maxRecDepth 4096 in
example : tests check_81c1be8200d1_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第四条（节选）　工会依照《中华人民共和国宪法》、《中华人民共和国工会法》和《中国工会章程》独立自主地开展工作，其基本职责是代表和维护职工的合法权益，并通过以下途径履行其基本职责:（一）通过参与国家及地方法规政策制定工作，代表和反映职工的意见和要求；（二）通过平等协商和集体合同制度，协调劳动关系，维护职工劳动权益；（三）通过职工代表大会、厂务公开或者其他形式，组织职工参与本单位的民主决策、民主管理和民主监督，保障职工民主权利；（四）通过劳动法律监督制度和劳动争议处理制度，监督单位执行劳动法律、法规，参与劳动争议处理；（五）通过多种形式和途径，协助政府帮扶困难职工，促进就业，完善社会保障制度；（六）通过提供法律服务，维护职工、工会工作者和工会组织的合法权益。
职责清单中适用项目的记录
-/
def check_bbaa37f8d789_4 : Rule :=
  ⟨"工会依照《中华人民共和国宪法》、《中华人民共和国工会法》和《中国工会章程》独立自主地开展工作，其基本职责是代表和维护职工的合法权益，并通过以下途径履行其基本职责:", .role, ["通过参与国家及地方法规政策制定工作，代表和反映职工的意见和要求", "通过平等协商和集体合同制度，协调劳动关系，维护职工劳动权益", "通过职工代表大会、厂务公开或者其他形式，组织职工参与本单位的民主决策、民主管理和民主监督，保障职工民主权利", "通过劳动法律监督制度和劳动争议处理制度，监督单位执行劳动法律、法规，参与劳动争议处理", "通过多种形式和途径，协助政府帮扶困难职工，促进就业，完善社会保障制度", "通过提供法律服务，维护职工、工会工作者和工会组织的合法权益"]⟩
theorem rule_bbaa37f8d789_4 (e : Evidence) :
    confirmed check_bbaa37f8d789_4 e = true ↔ e.sameCase = true ∧ e.common check_bbaa37f8d789_4.head = .yes ∧
      (∃ s ∈ check_bbaa37f8d789_4.items, matched check_bbaa37f8d789_4 e s = true) ∧
      (requiresAll check_bbaa37f8d789_4.mode = true → ∀ s ∈ check_bbaa37f8d789_4.items, accounted check_bbaa37f8d789_4 e s = true) :=
  confirmed_iff check_bbaa37f8d789_4 e
set_option maxRecDepth 4096 in
example : tests check_bbaa37f8d789_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第三十一条（节选）　申请建设工程初步设计审批的单位，应向住房城乡建设主管部门或交通、水利等主管部门提交下列材料：（一）初步设计审批申报表；（二）方案设计或可行性研究报告的审查意见及附图；（三）工程勘察报告及其质量审查合格意见；（四）初步设计文件；（五）勘察、设计合同；（六）法律、法规规定的其他材料。
逐项要求的履行记录
-/
def check_5bd4a108cdc1_31 : Rule :=
  ⟨"申请建设工程初步设计审批的单位，应向住房城乡建设主管部门或交通、水利等主管部门提交下列材料：", .duty, ["初步设计审批申报表", "方案设计或可行性研究报告的审查意见及附图", "工程勘察报告及其质量审查合格意见", "初步设计文件", "勘察、设计合同", "法律、法规规定的其他材料"]⟩
theorem rule_5bd4a108cdc1_31 (e : Evidence) :
    confirmed check_5bd4a108cdc1_31 e = true ↔ e.sameCase = true ∧ e.common check_5bd4a108cdc1_31.head = .yes ∧
      (∃ s ∈ check_5bd4a108cdc1_31.items, matched check_5bd4a108cdc1_31 e s = true) ∧
      (requiresAll check_5bd4a108cdc1_31.mode = true → ∀ s ∈ check_5bd4a108cdc1_31.items, accounted check_5bd4a108cdc1_31 e s = true) :=
  confirmed_iff check_5bd4a108cdc1_31 e
set_option maxRecDepth 4096 in
example : tests check_5bd4a108cdc1_31 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第五条（节选）　行政执法监督的主要方式：（一）建立备案审查制度；（二）开展行政执法检查；（三）听取行政执法工作报告；（四）认定行政执法机构和人员资格，统一管理行政执法证件；（五）调阅有关行政执法案卷和文件资料；（六）对有关重点问题组织调查或者督促有关机关处理；（七）法律、法规规定的其他监督方式。
列举事项的分项归属
-/
def check_aef139b56dc8_5 : Rule :=
  ⟨"行政执法监督的主要方式：", .candidate, ["建立备案审查制度", "开展行政执法检查", "听取行政执法工作报告", "认定行政执法机构和人员资格，统一管理行政执法证件", "调阅有关行政执法案卷和文件资料", "对有关重点问题组织调查或者督促有关机关处理", "法律、法规规定的其他监督方式"]⟩
theorem rule_aef139b56dc8_5 (e : Evidence) :
    confirmed check_aef139b56dc8_5 e = true ↔ e.sameCase = true ∧ e.common check_aef139b56dc8_5.head = .yes ∧
      (∃ s ∈ check_aef139b56dc8_5.items, matched check_aef139b56dc8_5 e s = true) ∧
      (requiresAll check_aef139b56dc8_5.mode = true → ∀ s ∈ check_aef139b56dc8_5.items, accounted check_aef139b56dc8_5 e s = true) :=
  confirmed_iff check_aef139b56dc8_5 e
set_option maxRecDepth 4096 in
example : tests check_aef139b56dc8_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
