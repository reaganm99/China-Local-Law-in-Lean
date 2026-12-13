import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第十八条（节选）　鼓励、支持金融机构在风险可控的前提下，按照国家规定做好下列工作：（一）扩大对中小企业信用贷款规模，发展免担保、免抵押的信用贷款业务；（二）对市场前景好、诚信度高但暂时经营有困难的中小企业，不停贷、压贷、抽贷、断贷；（三）对符合条件的中小企业实行无还本续贷，提高中长期贷款比例，根据中小企业需求合理确定流动资金贷款期限。
列举事项的分项归属
-/
def check_f5d37619ae8b_18 : Rule :=
  ⟨"鼓励、支持金融机构在风险可控的前提下，按照国家规定做好下列工作：", .candidate, ["扩大对中小企业信用贷款规模，发展免担保、免抵押的信用贷款业务", "对市场前景好、诚信度高但暂时经营有困难的中小企业，不停贷、压贷、抽贷、断贷", "对符合条件的中小企业实行无还本续贷，提高中长期贷款比例，根据中小企业需求合理确定流动资金贷款期限"]⟩
theorem rule_f5d37619ae8b_18 (e : Evidence) :
    confirmed check_f5d37619ae8b_18 e = true ↔ e.sameCase = true ∧ e.common check_f5d37619ae8b_18.head = .yes ∧
      (∃ s ∈ check_f5d37619ae8b_18.items, matched check_f5d37619ae8b_18 e s = true) ∧
      (requiresAll check_f5d37619ae8b_18.mode = true → ∀ s ∈ check_f5d37619ae8b_18.items, accounted check_f5d37619ae8b_18 e s = true) :=
  confirmed_iff check_f5d37619ae8b_18 e
set_option maxRecDepth 4096 in
example : tests check_f5d37619ae8b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十二条（节选）　义务植树可以采取下列方式：(一)直接参加义务植树劳动；(二)参加与义务植树相关的活动；(三)认养或者认管林木、林地、绿地；(四)履行植树义务的其他方式。
列举事项的分项归属
-/
def check_8070c128766c_12 : Rule :=
  ⟨"义务植树可以采取下列方式：", .candidate, ["直接参加义务植树劳动", "参加与义务植树相关的活动", "认养或者认管林木、林地、绿地", "履行植树义务的其他方式"]⟩
theorem rule_8070c128766c_12 (e : Evidence) :
    confirmed check_8070c128766c_12 e = true ↔ e.sameCase = true ∧ e.common check_8070c128766c_12.head = .yes ∧
      (∃ s ∈ check_8070c128766c_12.items, matched check_8070c128766c_12 e s = true) ∧
      (requiresAll check_8070c128766c_12.mode = true → ∀ s ∈ check_8070c128766c_12.items, accounted check_8070c128766c_12 e s = true) :=
  confirmed_iff check_8070c128766c_12 e
set_option maxRecDepth 4096 in
example : tests check_8070c128766c_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第六条（节选）　下列事项可以作为代表议案提出：（一）制定、修改和废止地方性法规和自治条例、单行条例等立法工作方面的议案；（二）对有关法律法规实施情况组织执法检查等监督工作方面的议案；（三）应当由自治区人民代表大会及其常务委员会决定或者批准事项的议案。
列举事项的分项归属
-/
def check_6e1a6b7767d7_6 : Rule :=
  ⟨"下列事项可以作为代表议案提出：", .candidate, ["制定、修改和废止地方性法规和自治条例、单行条例等立法工作方面的议案", "对有关法律法规实施情况组织执法检查等监督工作方面的议案", "应当由自治区人民代表大会及其常务委员会决定或者批准事项的议案"]⟩
theorem rule_6e1a6b7767d7_6 (e : Evidence) :
    confirmed check_6e1a6b7767d7_6 e = true ↔ e.sameCase = true ∧ e.common check_6e1a6b7767d7_6.head = .yes ∧
      (∃ s ∈ check_6e1a6b7767d7_6.items, matched check_6e1a6b7767d7_6 e s = true) ∧
      (requiresAll check_6e1a6b7767d7_6.mode = true → ∀ s ∈ check_6e1a6b7767d7_6.items, accounted check_6e1a6b7767d7_6 e s = true) :=
  confirmed_iff check_6e1a6b7767d7_6 e
set_option maxRecDepth 4096 in
example : tests check_6e1a6b7767d7_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第十二条（节选）　常务委员会监督自治区人民政府、监察委员会、高级人民法院、人民检察院的工作：（一）实施国家宪法、法律、行政法规和实施自治区自治条例、单行条例、地方性法规的情况；（二）执行自治区人民代表大会及其常务委员会决议、决定的情况；（三）执行自治区国民经济和社会发展规划、年度计划、财政预算的情况；（四）办理自治区人民代表大会及其常务委员会交办的议案及人大代表的建议和意见的情况。
列举事项的分项归属
-/
def check_3f6593e7d9cb_12 : Rule :=
  ⟨"常务委员会监督自治区人民政府、监察委员会、高级人民法院、人民检察院的工作：", .candidate, ["实施国家宪法、法律、行政法规和实施自治区自治条例、单行条例、地方性法规的情况", "执行自治区人民代表大会及其常务委员会决议、决定的情况", "执行自治区国民经济和社会发展规划、年度计划、财政预算的情况", "办理自治区人民代表大会及其常务委员会交办的议案及人大代表的建议和意见的情况"]⟩
theorem rule_3f6593e7d9cb_12 (e : Evidence) :
    confirmed check_3f6593e7d9cb_12 e = true ↔ e.sameCase = true ∧ e.common check_3f6593e7d9cb_12.head = .yes ∧
      (∃ s ∈ check_3f6593e7d9cb_12.items, matched check_3f6593e7d9cb_12 e s = true) ∧
      (requiresAll check_3f6593e7d9cb_12.mode = true → ∀ s ∈ check_3f6593e7d9cb_12.items, accounted check_3f6593e7d9cb_12 e s = true) :=
  confirmed_iff check_3f6593e7d9cb_12 e
set_option maxRecDepth 4096 in
example : tests check_3f6593e7d9cb_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第三十七条（节选）　主任会议的职责：（一）决定常务委员会会议的会期，拟定会议议程草案；（二）向常务委员会提出议案；（三）对向常务委员会提出的议案，决定提请常务委员会会议审议；（四）对提出的质询案，决定交受质询机关答复；（五）决定提请常务委员会会议审议的地方性法规、决议、决定草案；（六）听取自治区人民政府及其所属工作部门，自治区监察委员会、高级人民法院、人民检察院的专项工作汇报；（七）听取议案和建议、批评、意见办理情况的汇报；（八）决定组织视察或者特定问题调查；（九）决定办公厅和委员会的重要事项；（十）处理常务委员会授权的事项和其他重要日常工作。
职责清单中适用项目的记录
-/
def check_3f6593e7d9cb_37 : Rule :=
  ⟨"主任会议的职责：", .role, ["决定常务委员会会议的会期，拟定会议议程草案", "向常务委员会提出议案", "对向常务委员会提出的议案，决定提请常务委员会会议审议", "对提出的质询案，决定交受质询机关答复", "决定提请常务委员会会议审议的地方性法规、决议、决定草案", "听取自治区人民政府及其所属工作部门，自治区监察委员会、高级人民法院、人民检察院的专项工作汇报", "听取议案和建议、批评、意见办理情况的汇报", "决定组织视察或者特定问题调查", "决定办公厅和委员会的重要事项", "处理常务委员会授权的事项和其他重要日常工作"]⟩
theorem rule_3f6593e7d9cb_37 (e : Evidence) :
    confirmed check_3f6593e7d9cb_37 e = true ↔ e.sameCase = true ∧ e.common check_3f6593e7d9cb_37.head = .yes ∧
      (∃ s ∈ check_3f6593e7d9cb_37.items, matched check_3f6593e7d9cb_37 e s = true) ∧
      (requiresAll check_3f6593e7d9cb_37.mode = true → ∀ s ∈ check_3f6593e7d9cb_37.items, accounted check_3f6593e7d9cb_37 e s = true) :=
  confirmed_iff check_3f6593e7d9cb_37 e
set_option maxRecDepth 4096 in
example : tests check_3f6593e7d9cb_37 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第九条（节选）　自治区人民代表大会预备会议审议决定下列事项：（一）通过自治区人民代表大会会议议程；（二）选举自治区人民代表大会主席团和秘书长；（三）决定自治区人民代表大会议案审查委员会组成人员；（四）决定自治区人民代表大会会议其他准备事项。
列举事项的分项归属
-/
def check_f3c0ede61e6b_9 : Rule :=
  ⟨"自治区人民代表大会预备会议审议决定下列事项：", .candidate, ["通过自治区人民代表大会会议议程", "选举自治区人民代表大会主席团和秘书长", "决定自治区人民代表大会议案审查委员会组成人员", "决定自治区人民代表大会会议其他准备事项"]⟩
theorem rule_f3c0ede61e6b_9 (e : Evidence) :
    confirmed check_f3c0ede61e6b_9 e = true ↔ e.sameCase = true ∧ e.common check_f3c0ede61e6b_9.head = .yes ∧
      (∃ s ∈ check_f3c0ede61e6b_9.items, matched check_f3c0ede61e6b_9 e s = true) ∧
      (requiresAll check_f3c0ede61e6b_9.mode = true → ∀ s ∈ check_f3c0ede61e6b_9.items, accounted check_f3c0ede61e6b_9 e s = true) :=
  confirmed_iff check_f3c0ede61e6b_9 e
set_option maxRecDepth 4096 in
example : tests check_f3c0ede61e6b_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第十八条（节选）　主席团处理下列事项：（一）根据会议议程决定会议日程；（二）决定大会副秘书长人选；（三）决定表决议案方式；（四）决定会议期间代表提出议案的截止时间；（五）听取和审议关于议案、质询案、罢免案处理意见的报告，决定会议期间提出的议案、质询案、罢免案是否列入会议议程；（六）听取和审议大会秘书处和有关专门委员会关于各项议案和报告审议、审查情况的报告，决定是否将议案和决定草案、决议草案提请会议表决；（七）听取关于国家机构组成人员人选名单的说明，提名由会议选举的国家机构组成人员的人选，依照法定程序确定正式候选人名单；（八）提出会议选举的办法草案；（九）组织由会议选举和通过的国家机构组成人员的宪法宣誓；（十）其他应当由主席团处理的事项。
列举事项的分项归属
-/
def check_f3c0ede61e6b_18 : Rule :=
  ⟨"主席团处理下列事项：", .candidate, ["根据会议议程决定会议日程", "决定大会副秘书长人选", "决定表决议案方式", "决定会议期间代表提出议案的截止时间", "听取和审议关于议案、质询案、罢免案处理意见的报告，决定会议期间提出的议案、质询案、罢免案是否列入会议议程", "听取和审议大会秘书处和有关专门委员会关于各项议案和报告审议、审查情况的报告，决定是否将议案和决定草案、决议草案提请会议表决", "听取关于国家机构组成人员人选名单的说明，提名由会议选举的国家机构组成人员的人选，依照法定程序确定正式候选人名单", "提出会议选举的办法草案", "组织由会议选举和通过的国家机构组成人员的宪法宣誓", "其他应当由主席团处理的事项"]⟩
theorem rule_f3c0ede61e6b_18 (e : Evidence) :
    confirmed check_f3c0ede61e6b_18 e = true ↔ e.sameCase = true ∧ e.common check_f3c0ede61e6b_18.head = .yes ∧
      (∃ s ∈ check_f3c0ede61e6b_18.items, matched check_f3c0ede61e6b_18 e s = true) ∧
      (requiresAll check_f3c0ede61e6b_18.mode = true → ∀ s ∈ check_f3c0ede61e6b_18.items, accounted check_f3c0ede61e6b_18 e s = true) :=
  confirmed_iff check_f3c0ede61e6b_18 e
set_option maxRecDepth 4096 in
example : tests check_f3c0ede61e6b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第七条（节选）　价格主管部门进行价格监督检查时，可以行使下列职权：(一)询问当事人或者有关人员，并要求其提供证明材料和与价格违法行为有关的其他资料；(二)查阅、复制与价格违法行为有关的报表、账簿、凭证、票据、文件、计算机储存信息及其他资料，核对与价格违法行为有关的银行资料等，必要时可以采取拍照、录音、录像等方式取证；(三)检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业；(四)在证据可能灭失或者事后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁；(五)法律、法规规定的其他职权。
列举事项的分项归属
-/
def check_b691a735d832_7 : Rule :=
  ⟨"价格主管部门进行价格监督检查时，可以行使下列职权：", .candidate, ["询问当事人或者有关人员，并要求其提供证明材料和与价格违法行为有关的其他资料", "查阅、复制与价格违法行为有关的报表、账簿、凭证、票据、文件、计算机储存信息及其他资料，核对与价格违法行为有关的银行资料等，必要时可以采取拍照、录音、录像等方式取证", "检查与价格违法行为有关的财物，必要时可以责令当事人暂停相关营业", "在证据可能灭失或者事后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移、隐匿或者销毁", "法律、法规规定的其他职权"]⟩
theorem rule_b691a735d832_7 (e : Evidence) :
    confirmed check_b691a735d832_7 e = true ↔ e.sameCase = true ∧ e.common check_b691a735d832_7.head = .yes ∧
      (∃ s ∈ check_b691a735d832_7.items, matched check_b691a735d832_7 e s = true) ∧
      (requiresAll check_b691a735d832_7.mode = true → ∀ s ∈ check_b691a735d832_7.items, accounted check_b691a735d832_7 e s = true) :=
  confirmed_iff check_b691a735d832_7 e
set_option maxRecDepth 4096 in
example : tests check_b691a735d832_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第十九条（节选）　国家出资企业享有以下权利：(一)对其动产、不动产和其他财产依法享有占有、使用、收益和处分的权利；(二)经营自主权；(三)对其所出资的企业依法享有资产收益、参与重大决策和选择管理者等出资人权利；(四)依法应当享有的其他权利。
列举事项的分项归属
-/
def check_f2e590ff8ada_19 : Rule :=
  ⟨"国家出资企业享有以下权利：", .candidate, ["对其动产、不动产和其他财产依法享有占有、使用、收益和处分的权利", "经营自主权", "对其所出资的企业依法享有资产收益、参与重大决策和选择管理者等出资人权利", "依法应当享有的其他权利"]⟩
theorem rule_f2e590ff8ada_19 (e : Evidence) :
    confirmed check_f2e590ff8ada_19 e = true ↔ e.sameCase = true ∧ e.common check_f2e590ff8ada_19.head = .yes ∧
      (∃ s ∈ check_f2e590ff8ada_19.items, matched check_f2e590ff8ada_19 e s = true) ∧
      (requiresAll check_f2e590ff8ada_19.mode = true → ∀ s ∈ check_f2e590ff8ada_19.items, accounted check_f2e590ff8ada_19 e s = true) :=
  confirmed_iff check_f2e590ff8ada_19 e
set_option maxRecDepth 4096 in
example : tests check_f2e590ff8ada_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二十条（节选）　国家出资企业应当履行以下义务：(一)依法经营，接受有关部门、机构的监督管理；(二)建立健全企业内部管理制度；(三)承担社会责任；(四)依法应当承担的其他义务。
逐项要求的履行记录
-/
def check_f2e590ff8ada_20 : Rule :=
  ⟨"国家出资企业应当履行以下义务：", .duty, ["依法经营，接受有关部门、机构的监督管理", "建立健全企业内部管理制度", "承担社会责任", "依法应当承担的其他义务"]⟩
theorem rule_f2e590ff8ada_20 (e : Evidence) :
    confirmed check_f2e590ff8ada_20 e = true ↔ e.sameCase = true ∧ e.common check_f2e590ff8ada_20.head = .yes ∧
      (∃ s ∈ check_f2e590ff8ada_20.items, matched check_f2e590ff8ada_20 e s = true) ∧
      (requiresAll check_f2e590ff8ada_20.mode = true → ∀ s ∈ check_f2e590ff8ada_20.items, accounted check_f2e590ff8ada_20 e s = true) :=
  confirmed_iff check_f2e590ff8ada_20 e
set_option maxRecDepth 4096 in
example : tests check_f2e590ff8ada_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第四十条（节选）　推动社区建立互嵌式社会结构和社区环境，把民族团结进步创建作为基层社会治理体系的重要内容，开展下列工作：（一）构建各族群众共居、共学、共事、共乐、共享的社区环境，积极引导各族群众守望相助，和谐共居；（二）加强各民族流动人口服务工作，推动各民族流动人口更好地融入城市；（三）协助解决社区各族群众在住房、就医、就学等方面存在的困难，加强法治宣传、就业指导、矛盾化解、法律援助等服务；（四）倡导移风易俗，树立文明新风，引导各族群众相互尊重风俗习惯，积极培育邻里团结、家庭和美的良好社会氛围。
列举事项的分项归属
-/
def check_097263a8fa0a_40 : Rule :=
  ⟨"推动社区建立互嵌式社会结构和社区环境，把民族团结进步创建作为基层社会治理体系的重要内容，开展下列工作：", .candidate, ["构建各族群众共居、共学、共事、共乐、共享的社区环境，积极引导各族群众守望相助，和谐共居", "加强各民族流动人口服务工作，推动各民族流动人口更好地融入城市", "协助解决社区各族群众在住房、就医、就学等方面存在的困难，加强法治宣传、就业指导、矛盾化解、法律援助等服务", "倡导移风易俗，树立文明新风，引导各族群众相互尊重风俗习惯，积极培育邻里团结、家庭和美的良好社会氛围"]⟩
theorem rule_097263a8fa0a_40 (e : Evidence) :
    confirmed check_097263a8fa0a_40 e = true ↔ e.sameCase = true ∧ e.common check_097263a8fa0a_40.head = .yes ∧
      (∃ s ∈ check_097263a8fa0a_40.items, matched check_097263a8fa0a_40 e s = true) ∧
      (requiresAll check_097263a8fa0a_40.mode = true → ∀ s ∈ check_097263a8fa0a_40.items, accounted check_097263a8fa0a_40 e s = true) :=
  confirmed_iff check_097263a8fa0a_40 e
set_option maxRecDepth 4096 in
example : tests check_097263a8fa0a_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第四十二条（节选）　驾驶实行登记管理的农牧业机械，应当遵守下列规定:（一）携带行驶证、驾驶证；（二）不得将实行登记管理的农牧业机械转交不具备相应驾驶资格的人员驾驶；（三）不得驾驶与其驾驶证核准准驾机型不符的农牧业机械；（四）不得驾驶安全设备不全或者机件失灵的农牧业机械；（五）不得酒后驾驶农牧业机械；（六）不得违章载人。
逐项要求的履行记录
-/
def check_f030eb92fbd2_42 : Rule :=
  ⟨"驾驶实行登记管理的农牧业机械，应当遵守下列规定:", .duty, ["携带行驶证、驾驶证", "不得将实行登记管理的农牧业机械转交不具备相应驾驶资格的人员驾驶", "不得驾驶与其驾驶证核准准驾机型不符的农牧业机械", "不得驾驶安全设备不全或者机件失灵的农牧业机械", "不得酒后驾驶农牧业机械", "不得违章载人"]⟩
theorem rule_f030eb92fbd2_42 (e : Evidence) :
    confirmed check_f030eb92fbd2_42 e = true ↔ e.sameCase = true ∧ e.common check_f030eb92fbd2_42.head = .yes ∧
      (∃ s ∈ check_f030eb92fbd2_42.items, matched check_f030eb92fbd2_42 e s = true) ∧
      (requiresAll check_f030eb92fbd2_42.mode = true → ∀ s ∈ check_f030eb92fbd2_42.items, accounted check_f030eb92fbd2_42 e s = true) :=
  confirmed_iff check_f030eb92fbd2_42 e
set_option maxRecDepth 4096 in
example : tests check_f030eb92fbd2_42 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第八条（节选）　劳动保障行政部门履行下列监察职责：(一)宣传劳动保障法律、法规和国家其他有关规定，督促用人单位贯彻执行；(二)检查用人单位遵守劳动保障法律、法规和国家其他有关规定的情况；(三)受理对违反劳动保障法律、法规或者国家其他有关规定的行为的举报、投诉；(四)依法查处和纠正违反劳动保障法律、法规或者国家其他有关规定的行为；(五)法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_84d842b52e57_8 : Rule :=
  ⟨"劳动保障行政部门履行下列监察职责：", .role, ["宣传劳动保障法律、法规和国家其他有关规定，督促用人单位贯彻执行", "检查用人单位遵守劳动保障法律、法规和国家其他有关规定的情况", "受理对违反劳动保障法律、法规或者国家其他有关规定的行为的举报、投诉", "依法查处和纠正违反劳动保障法律、法规或者国家其他有关规定的行为", "法律、法规规定的其他职责"]⟩
theorem rule_84d842b52e57_8 (e : Evidence) :
    confirmed check_84d842b52e57_8 e = true ↔ e.sameCase = true ∧ e.common check_84d842b52e57_8.head = .yes ∧
      (∃ s ∈ check_84d842b52e57_8.items, matched check_84d842b52e57_8 e s = true) ∧
      (requiresAll check_84d842b52e57_8.mode = true → ∀ s ∈ check_84d842b52e57_8.items, accounted check_84d842b52e57_8 e s = true) :=
  confirmed_iff check_84d842b52e57_8 e
set_option maxRecDepth 4096 in
example : tests check_84d842b52e57_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第十九条（节选）　劳动保障行政部门在劳动保障监察案件立案后经调查核实，对有下列情形之一的，可以撤销立案，有投诉人的，应当书面告知投诉人并说明理由：(一)违法情节轻微，且已改正的；(二)违法事实不能成立的；(三)被调查的用人单位依法宣告破产、解散、关闭，没有财产可以分配，并且没有相关义务承受人的；(四)不属于立案的劳动保障行政部门管辖的；(五)不属于劳动保障行政部门监察事项的；(六)应当通过劳动争议处理程序解决或者已经申请调解、仲裁或者提起诉讼的；(七)违反劳动保障法律、法规或者国家其他有关规定的行为在两年内未被劳动保障行政部门发现，也未被举报、投诉的；(八)其他法律、法规规定应当撤销立案的情形。
择一事由的触发
-/
def check_84d842b52e57_19 : Rule :=
  ⟨"劳动保障行政部门在劳动保障监察案件立案后经调查核实，对有下列情形之一的，可以撤销立案，有投诉人的，应当书面告知投诉人并说明理由：", .reason, ["违法情节轻微，且已改正的", "违法事实不能成立的", "被调查的用人单位依法宣告破产、解散、关闭，没有财产可以分配，并且没有相关义务承受人的", "不属于立案的劳动保障行政部门管辖的", "不属于劳动保障行政部门监察事项的", "应当通过劳动争议处理程序解决或者已经申请调解、仲裁或者提起诉讼的", "违反劳动保障法律、法规或者国家其他有关规定的行为在两年内未被劳动保障行政部门发现，也未被举报、投诉的", "其他法律、法规规定应当撤销立案的情形"]⟩
theorem rule_84d842b52e57_19 (e : Evidence) :
    confirmed check_84d842b52e57_19 e = true ↔ e.sameCase = true ∧ e.common check_84d842b52e57_19.head = .yes ∧
      (∃ s ∈ check_84d842b52e57_19.items, matched check_84d842b52e57_19 e s = true) ∧
      (requiresAll check_84d842b52e57_19.mode = true → ∀ s ∈ check_84d842b52e57_19.items, accounted check_84d842b52e57_19 e s = true) :=
  confirmed_iff check_84d842b52e57_19 e
set_option maxRecDepth 4096 in
example : tests check_84d842b52e57_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第十条（节选）　宗教团体具有下列职能：（一）协助人民政府贯彻落实法律、法规、规章和政策，维护法律尊严；（二）维护宗教院校、宗教活动场所、宗教教职人员和信教公民的合法权益；（三）指导宗教院校和宗教活动场所加强思想、组织、教风和制度建设，指导规范宗教教务活动，督促规章制度落实，促进自我管理和民主管理，抵制商业化倾向；（四）加强宗教人才队伍建设，开展宗教教职人员教育培训，做好宗教教职人员认定、管理、考核工作；（五）开展宗教思想建设和教风建设，从事宗教文化研究，保持基本信仰、核心教义和礼仪制度，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化、符合民族团结进步要求的阐释；（六）在宗教界开展爱国主义教育、法治教育和宗教教育，坚持正信正行，保持理性平和，提高思想道德境界；（七）法律、法规、规章和宗教团体章程规定的其他职能。
职责清单中适用项目的记录
-/
def check_2e018201071f_10 : Rule :=
  ⟨"宗教团体具有下列职能：", .role, ["协助人民政府贯彻落实法律、法规、规章和政策，维护法律尊严", "维护宗教院校、宗教活动场所、宗教教职人员和信教公民的合法权益", "指导宗教院校和宗教活动场所加强思想、组织、教风和制度建设，指导规范宗教教务活动，督促规章制度落实，促进自我管理和民主管理，抵制商业化倾向", "加强宗教人才队伍建设，开展宗教教职人员教育培训，做好宗教教职人员认定、管理、考核工作", "开展宗教思想建设和教风建设，从事宗教文化研究，保持基本信仰、核心教义和礼仪制度，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化、符合民族团结进步要求的阐释", "在宗教界开展爱国主义教育、法治教育和宗教教育，坚持正信正行，保持理性平和，提高思想道德境界", "法律、法规、规章和宗教团体章程规定的其他职能"]⟩
theorem rule_2e018201071f_10 (e : Evidence) :
    confirmed check_2e018201071f_10 e = true ↔ e.sameCase = true ∧ e.common check_2e018201071f_10.head = .yes ∧
      (∃ s ∈ check_2e018201071f_10.items, matched check_2e018201071f_10 e s = true) ∧
      (requiresAll check_2e018201071f_10.mode = true → ∀ s ∈ check_2e018201071f_10.items, accounted check_2e018201071f_10 e s = true) :=
  confirmed_iff check_2e018201071f_10 e
set_option maxRecDepth 4096 in
example : tests check_2e018201071f_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第十五条（节选）　常务委员会监督本级人民政府、监察委员会、人民法院、人民检察院的工作：（一）实施宪法、法律、行政法规和地方性法规的情况；（二）执行上级人民代表大会及其常务委员会决议、决定的情况；（三）执行本级人民代表大会及其常务委员会决议、决定的情况；（四）执行国民经济和社会发展规划、年度计划、财政预算及其部分变更的情况；（五）本级人民政府颁布的行政措施、决定、命令同宪法、法律、行政法规和地方性法规相抵触的情况；（六）本级监察委员会、人民法院、人民检察院制定的规范性文件同宪法、法律、行政法规和地方性法规相抵触的情况；（七）办理本级人民代表大会及其常务委员会交办的人民群众对本级人民政府、监察委员会、人民法院、人民检察院及其国家工作人员申诉和意见的情况；（八）办理本级人民代表大会及其常务委员会交办的议案、人大代表和常务委员会组成人员的建议、批评和意见的情况；（九）人民群众普遍关心和反映强烈的有关国计民生、公民合法权益的重大问题的处理情况；（十）本级人民法院审判工作和人民检察院检察工作中的重大事项；（十一）常务委员会依法监督的其他工作。
列举事项的分项归属
-/
def check_af4a7468d5b3_15 : Rule :=
  ⟨"常务委员会监督本级人民政府、监察委员会、人民法院、人民检察院的工作：", .candidate, ["实施宪法、法律、行政法规和地方性法规的情况", "执行上级人民代表大会及其常务委员会决议、决定的情况", "执行本级人民代表大会及其常务委员会决议、决定的情况", "执行国民经济和社会发展规划、年度计划、财政预算及其部分变更的情况", "本级人民政府颁布的行政措施、决定、命令同宪法、法律、行政法规和地方性法规相抵触的情况", "本级监察委员会、人民法院、人民检察院制定的规范性文件同宪法、法律、行政法规和地方性法规相抵触的情况", "办理本级人民代表大会及其常务委员会交办的人民群众对本级人民政府、监察委员会、人民法院、人民检察院及其国家工作人员申诉和意见的情况", "办理本级人民代表大会及其常务委员会交办的议案、人大代表和常务委员会组成人员的建议、批评和意见的情况", "人民群众普遍关心和反映强烈的有关国计民生、公民合法权益的重大问题的处理情况", "本级人民法院审判工作和人民检察院检察工作中的重大事项", "常务委员会依法监督的其他工作"]⟩
theorem rule_af4a7468d5b3_15 (e : Evidence) :
    confirmed check_af4a7468d5b3_15 e = true ↔ e.sameCase = true ∧ e.common check_af4a7468d5b3_15.head = .yes ∧
      (∃ s ∈ check_af4a7468d5b3_15.items, matched check_af4a7468d5b3_15 e s = true) ∧
      (requiresAll check_af4a7468d5b3_15.mode = true → ∀ s ∈ check_af4a7468d5b3_15.items, accounted check_af4a7468d5b3_15 e s = true) :=
  confirmed_iff check_af4a7468d5b3_15 e
set_option maxRecDepth 4096 in
example : tests check_af4a7468d5b3_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第四十条（节选）　常务委员会主任会议的职责：（一）讨论常务委员会年度工作计划、工作报告草案；（二）决定常务委员会会议的会期，拟定会议议程草案；（三）向常务委员会提出议案；（四）对本级人民政府、监察委员会、人民法院、人民检察院、人民代表大会专门委员会向常务委员会提出的议案，决定提请常务委员会会议审议；（五）对常务委员会组成人员向常务委员会提出的议案，决定是否提请常务委员会会议审议；（六）决定质询案交受质询机关答复；（七）讨论提请常务委员会会议审议的决议、决定草案；（八）听取本级人民政府及其所属工作部门、监察委员会、人民法院、人民检察院的专项工作汇报；（九）审查提请常务委员会的国家工作人员任免案；（十）听取议案和建议、批评、意见办理情况的汇报；（十一）决定组织视察和专门问题的调查；（十二）讨论决定办公室和委员会的重要事项，并协调它们之间的工作；（十三）处理常务委员会授权的事项；（十四）处理其他重要日常工作。
职责清单中适用项目的记录
-/
def check_af4a7468d5b3_40 : Rule :=
  ⟨"常务委员会主任会议的职责：", .role, ["讨论常务委员会年度工作计划、工作报告草案", "决定常务委员会会议的会期，拟定会议议程草案", "向常务委员会提出议案", "对本级人民政府、监察委员会、人民法院、人民检察院、人民代表大会专门委员会向常务委员会提出的议案，决定提请常务委员会会议审议", "对常务委员会组成人员向常务委员会提出的议案，决定是否提请常务委员会会议审议", "决定质询案交受质询机关答复", "讨论提请常务委员会会议审议的决议、决定草案", "听取本级人民政府及其所属工作部门、监察委员会、人民法院、人民检察院的专项工作汇报", "审查提请常务委员会的国家工作人员任免案", "听取议案和建议、批评、意见办理情况的汇报", "决定组织视察和专门问题的调查", "讨论决定办公室和委员会的重要事项，并协调它们之间的工作", "处理常务委员会授权的事项", "处理其他重要日常工作"]⟩
theorem rule_af4a7468d5b3_40 (e : Evidence) :
    confirmed check_af4a7468d5b3_40 e = true ↔ e.sameCase = true ∧ e.common check_af4a7468d5b3_40.head = .yes ∧
      (∃ s ∈ check_af4a7468d5b3_40.items, matched check_af4a7468d5b3_40 e s = true) ∧
      (requiresAll check_af4a7468d5b3_40.mode = true → ∀ s ∈ check_af4a7468d5b3_40.items, accounted check_af4a7468d5b3_40 e s = true) :=
  confirmed_iff check_af4a7468d5b3_40 e
set_option maxRecDepth 4096 in
example : tests check_af4a7468d5b3_40 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《内蒙古自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
原文节选
第十条（节选）　社会科学普及的主要内容：（一）马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想；（二）社会主义法治理念和法律知识；（三）社会主义核心价值观；（四）党的民族理论和民族政策；（五）中华优秀传统文化、革命文化、社会主义先进文化和地方特色文化；（六）社会科学各门类的基本理论和基本知识；（七）其他有助于提高公众认知能力的社会科学知识。
列举事项的分项归属
-/
def check_2b2d1807d4ea_10 : Rule :=
  ⟨"社会科学普及的主要内容：", .candidate, ["马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "社会主义法治理念和法律知识", "社会主义核心价值观", "党的民族理论和民族政策", "中华优秀传统文化、革命文化、社会主义先进文化和地方特色文化", "社会科学各门类的基本理论和基本知识", "其他有助于提高公众认知能力的社会科学知识"]⟩
theorem rule_2b2d1807d4ea_10 (e : Evidence) :
    confirmed check_2b2d1807d4ea_10 e = true ↔ e.sameCase = true ∧ e.common check_2b2d1807d4ea_10.head = .yes ∧
      (∃ s ∈ check_2b2d1807d4ea_10.items, matched check_2b2d1807d4ea_10 e s = true) ∧
      (requiresAll check_2b2d1807d4ea_10.mode = true → ∀ s ∈ check_2b2d1807d4ea_10.items, accounted check_2b2d1807d4ea_10 e s = true) :=
  confirmed_iff check_2b2d1807d4ea_10 e
set_option maxRecDepth 4096 in
example : tests check_2b2d1807d4ea_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《内蒙古自治区苏木、乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae548df62537
原文节选
第二十条（节选）　苏木、乡、民族乡、镇人民代表大会主席、副主席职责：（一）宣传贯彻宪法、法律、法规以及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定；（二）召集并主持主席团会议；（三）督促检查本级人民政府和有关部门对代表提出的议案和建议、批评、意见的办理情况；（四）负责联系本级人民代表大会代表，组织本级人民代表大会代表开展调查、视察、执法检查、评议等活动；（五）办理人民代表的来信来访，受理人民群众对本级人民政府及其工作人员的申诉和意见；（六）向本级人民政府反映代表和人民群众的建议、批评和意见；（七）做好召开下一次人民代表大会的筹备工作；（八）办理上级人民代表大会常务委员会交办的事项；（九）在本级人民代表大会闭会期间，负责处理主席团的日常工作。
职责清单中适用项目的记录
-/
def check_5f6b287f57d4_20 : Rule :=
  ⟨"苏木、乡、民族乡、镇人民代表大会主席、副主席职责：", .role, ["宣传贯彻宪法、法律、法规以及本级人民代表大会和上级人民代表大会及其常务委员会的决议、决定", "召集并主持主席团会议", "督促检查本级人民政府和有关部门对代表提出的议案和建议、批评、意见的办理情况", "负责联系本级人民代表大会代表，组织本级人民代表大会代表开展调查、视察、执法检查、评议等活动", "办理人民代表的来信来访，受理人民群众对本级人民政府及其工作人员的申诉和意见", "向本级人民政府反映代表和人民群众的建议、批评和意见", "做好召开下一次人民代表大会的筹备工作", "办理上级人民代表大会常务委员会交办的事项", "在本级人民代表大会闭会期间，负责处理主席团的日常工作"]⟩
theorem rule_5f6b287f57d4_20 (e : Evidence) :
    confirmed check_5f6b287f57d4_20 e = true ↔ e.sameCase = true ∧ e.common check_5f6b287f57d4_20.head = .yes ∧
      (∃ s ∈ check_5f6b287f57d4_20.items, matched check_5f6b287f57d4_20 e s = true) ∧
      (requiresAll check_5f6b287f57d4_20.mode = true → ∀ s ∈ check_5f6b287f57d4_20.items, accounted check_5f6b287f57d4_20 e s = true) :=
  confirmed_iff check_5f6b287f57d4_20 e
set_option maxRecDepth 4096 in
example : tests check_5f6b287f57d4_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
