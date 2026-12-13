import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十二条（节选）　自贸试验区应当采取下列措施，提高贸易便利化水平：（一）设立综合保税区等海关特殊监管区域；（二）在海关特殊监管区域深入实施货物状态分类监管；（三）探索建立以企业为单元的税收担保制度；（四）探索展会展品监管新模式；（五）建设国际海运快件监管中心；（六）开展平行进口汽车试点；（七）开展贸易调整援助试点；（八）其他贸易便利措施。
按项核对办理要求
-/
def check_655c23a0381a_22 : Rule :=
  ⟨"自贸试验区应当采取下列措施，提高贸易便利化水平：", .duty, ["设立综合保税区等海关特殊监管区域", "在海关特殊监管区域深入实施货物状态分类监管", "探索建立以企业为单元的税收担保制度", "探索展会展品监管新模式", "建设国际海运快件监管中心", "开展平行进口汽车试点", "开展贸易调整援助试点", "其他贸易便利措施"]⟩
theorem rule_655c23a0381a_22 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_22 i e = positive check_655c23a0381a_22.mode ↔
    e.scope check_655c23a0381a_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_22 i e
example : tests check_655c23a0381a_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十三条（节选）　自贸试验区应当积极推进发展下列贸易业态：（一）建立大宗商品现货交易市场；（二）建立大宗商品期货保税交割仓库、跨境交易平台；（三）发展国际能源储配贸易，开展成品油和保税燃料油交割仓储、保税油品混兑调和；（四）完善口岸贸易功能，建立特殊商品进出口指定监管场地；（五）发展跨境电子商务；（六）发展国际服务贸易；（七）其他贸易新业态。
按项核对办理要求
-/
def check_655c23a0381a_23 : Rule :=
  ⟨"自贸试验区应当积极推进发展下列贸易业态：", .duty, ["建立大宗商品现货交易市场", "建立大宗商品期货保税交割仓库、跨境交易平台", "发展国际能源储配贸易，开展成品油和保税燃料油交割仓储、保税油品混兑调和", "完善口岸贸易功能，建立特殊商品进出口指定监管场地", "发展跨境电子商务", "发展国际服务贸易", "其他贸易新业态"]⟩
theorem rule_655c23a0381a_23 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_23 i e = positive check_655c23a0381a_23.mode ↔
    e.scope check_655c23a0381a_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_23 i e
example : tests check_655c23a0381a_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十四条（节选）　自贸试验区应当采取下列措施，推动国际商贸物流重要枢纽建设：（一）培育发展航运企业，支持设立航运保险机构；（二）争取包括第五航权在内的国际航权，推进设立A类低空飞行服务站；（三）支持设立多式联运中心；（四）其他推动国际商贸物流重要枢纽建设的措施。
按项核对办理要求
-/
def check_655c23a0381a_24 : Rule :=
  ⟨"自贸试验区应当采取下列措施，推动国际商贸物流重要枢纽建设：", .duty, ["培育发展航运企业，支持设立航运保险机构", "争取包括第五航权在内的国际航权，推进设立A类低空飞行服务站", "支持设立多式联运中心", "其他推动国际商贸物流重要枢纽建设的措施"]⟩
theorem rule_655c23a0381a_24 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_24 i e = positive check_655c23a0381a_24.mode ↔
    e.scope check_655c23a0381a_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_24 i e
example : tests check_655c23a0381a_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十五条（节选）　自贸试验区应当采取下列措施，增强金融服务功能：（一）支持设立直销银行、征信机构等；（二）支持试点设立外资专业保险机构；（三）支持符合条件的商业银行注册设立金融资产投资子公司；（四）探索开展合格境外有限合伙人（QFLP）和合格境内投资企业（QDIE）业务试点；（五）其他增强金融服务功能的措施。
按项核对办理要求
-/
def check_655c23a0381a_25 : Rule :=
  ⟨"自贸试验区应当采取下列措施，增强金融服务功能：", .duty, ["支持设立直销银行、征信机构等", "支持试点设立外资专业保险机构", "支持符合条件的商业银行注册设立金融资产投资子公司", "探索开展合格境外有限合伙人（QFLP）和合格境内投资企业（QDIE）业务试点", "其他增强金融服务功能的措施"]⟩
theorem rule_655c23a0381a_25 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_25 i e = positive check_655c23a0381a_25.mode ↔
    e.scope check_655c23a0381a_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_25 i e
example : tests check_655c23a0381a_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十六条（节选）　自贸试验区应当采取下列措施，深化外汇管理体制改革：（一）放宽跨国公司跨境资金集中运营管理准入条件；（二）支持融资租赁公司和商业保理公司进入银行间外汇市场；（三）优化经常项目外汇收支审核；（四）放宽货物贸易电子单证审核条件；（五）其他深化外汇管理体制改革的措施。
按项核对办理要求
-/
def check_655c23a0381a_26 : Rule :=
  ⟨"自贸试验区应当采取下列措施，深化外汇管理体制改革：", .duty, ["放宽跨国公司跨境资金集中运营管理准入条件", "支持融资租赁公司和商业保理公司进入银行间外汇市场", "优化经常项目外汇收支审核", "放宽货物贸易电子单证审核条件", "其他深化外汇管理体制改革的措施"]⟩
theorem rule_655c23a0381a_26 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_26 i e = positive check_655c23a0381a_26.mode ↔
    e.scope check_655c23a0381a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_26 i e
example : tests check_655c23a0381a_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第二十七条（节选）　自贸试验区应当采取下列措施，推动跨境人民币业务创新：（一）支持区内银行按照规定发放境外人民币贷款；（二）探索开展境内人民币贸易融资资产跨境转让业务并纳入全口径跨境融资宏观审慎管理；（三）支持区内企业的境外母公司按照有关规定在境内发行人民币债券；（四）其他推动跨境人民币业务创新的措施。
按项核对办理要求
-/
def check_655c23a0381a_27 : Rule :=
  ⟨"自贸试验区应当采取下列措施，推动跨境人民币业务创新：", .duty, ["支持区内银行按照规定发放境外人民币贷款", "探索开展境内人民币贸易融资资产跨境转让业务并纳入全口径跨境融资宏观审慎管理", "支持区内企业的境外母公司按照有关规定在境内发行人民币债券", "其他推动跨境人民币业务创新的措施"]⟩
theorem rule_655c23a0381a_27 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_27 i e = positive check_655c23a0381a_27.mode ↔
    e.scope check_655c23a0381a_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_27 i e
example : tests check_655c23a0381a_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第三十五条（节选）　雄安片区应当采取下列具体措施，推动建设金融创新先行区：（一）创新本外币账户管理模式，探索开展跨国企业集团本外币合一跨境资金池业务试点；（二）推动投融资汇兑便利化，稳步推进人民币资本项目可兑换；（三）探索金融创新监管沙盒机制；（四）推进绿色金融第三方认证计划，探索开展环境信息强制披露试点，建立绿色金融国际标准；（五）建设专业化科技成果转化服务平台；（六）加快培育知识产权和排污权、用能权、水权等环境权益交易市场，依托现有交易场所开展知识产权和碳排放权、水权、新能源现货交易；（七）支持股权众筹试点在雄安股权交易所先行先试；（八）在区域性股权市场开展股权投资和创业投资份额转让试点；（九）支持商业银行设立离岸业务管理总部；（十）支持设立国际金融资产交易中心；（十一）其他金融创新措施。
按项核对办理要求
-/
def check_655c23a0381a_35 : Rule :=
  ⟨"雄安片区应当采取下列具体措施，推动建设金融创新先行区：", .duty, ["创新本外币账户管理模式，探索开展跨国企业集团本外币合一跨境资金池业务试点", "推动投融资汇兑便利化，稳步推进人民币资本项目可兑换", "探索金融创新监管沙盒机制", "推进绿色金融第三方认证计划，探索开展环境信息强制披露试点，建立绿色金融国际标准", "建设专业化科技成果转化服务平台", "加快培育知识产权和排污权、用能权、水权等环境权益交易市场，依托现有交易场所开展知识产权和碳排放权、水权、新能源现货交易", "支持股权众筹试点在雄安股权交易所先行先试", "在区域性股权市场开展股权投资和创业投资份额转让试点", "支持商业银行设立离岸业务管理总部", "支持设立国际金融资产交易中心", "其他金融创新措施"]⟩
theorem rule_655c23a0381a_35 (i : Nat) (e : Evidence) :
    review check_655c23a0381a_35 i e = positive check_655c23a0381a_35.mode ↔
    e.scope check_655c23a0381a_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655c23a0381a_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655c23a0381a_35 i e
example : tests check_655c23a0381a_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第二十四条（节选）　公共人力资源服务机构应当免费提供下列服务：（一）人力资源供求、市场工资指导价位、职业培训等信息发布；（二）职业介绍、职业指导和创业开业指导；（三）就业创业和人才政策法规咨询；（四）就业服务专项活动；（五）对就业困难人员实施就业援助；（六）办理就业登记、失业登记等事务；（七）办理高等学校、中等职业学校、技工学校毕业生接收手续；（八）流动人员人事档案管理；（九）县级以上人民政府确定的其他服务。
按项核对办理要求
-/
def check_5e84e09d7002_24 : Rule :=
  ⟨"公共人力资源服务机构应当免费提供下列服务：", .duty, ["人力资源供求、市场工资指导价位、职业培训等信息发布", "职业介绍、职业指导和创业开业指导", "就业创业和人才政策法规咨询", "就业服务专项活动", "对就业困难人员实施就业援助", "办理就业登记、失业登记等事务", "办理高等学校、中等职业学校、技工学校毕业生接收手续", "流动人员人事档案管理", "县级以上人民政府确定的其他服务"]⟩
theorem rule_5e84e09d7002_24 (i : Nat) (e : Evidence) :
    review check_5e84e09d7002_24 i e = positive check_5e84e09d7002_24.mode ↔
    e.scope check_5e84e09d7002_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5e84e09d7002_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5e84e09d7002_24 i e
example : tests check_5e84e09d7002_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第四条（节选）　下列重大事项，应当由省人民代表大会常务委员会讨论，作出决议、决定：（一）为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会的决议、决定在本省得到遵守和执行而采取的重大措施；（二）中共河北省委提出由省人民代表大会常务委员会讨论、决定的重大事项；（三）为保证省人民代表大会决议、决定得到遵守和执行而采取的重大措施；（四）加强民主法治建设的重大措施以及城镇建设、重大改革举措、重大民生工程、重大建设项目等重大事项；（五）省人民政府对国民经济和社会发展规划、年度国民经济和社会发展计划的调整方案；（六）省人民政府本级预算调整方案及年度财政决算；（七）撤销下一级人民代表大会及其常务委员会的不适当的决议、决定；（八）撤销省人民政府的不适当的规章、决定和命令；（九）省人民代表大会换届选举工作中的有关重大事项；（十）省人民代表大会授权常务委员会讨论、决定的重大事项；（十一）依法应当由省人民代表大会常务委员会讨论、决定的其他重大事项。
按项核对办理要求
-/
def check_f9c78d68042c_4 : Rule :=
  ⟨"下列重大事项，应当由省人民代表大会常务委员会讨论，作出决议、决定：", .duty, ["为保证宪法、法律、行政法规和全国人民代表大会及其常务委员会的决议、决定在本省得到遵守和执行而采取的重大措施", "中共河北省委提出由省人民代表大会常务委员会讨论、决定的重大事项", "为保证省人民代表大会决议、决定得到遵守和执行而采取的重大措施", "加强民主法治建设的重大措施以及城镇建设、重大改革举措、重大民生工程、重大建设项目等重大事项", "省人民政府对国民经济和社会发展规划、年度国民经济和社会发展计划的调整方案", "省人民政府本级预算调整方案及年度财政决算", "撤销下一级人民代表大会及其常务委员会的不适当的决议、决定", "撤销省人民政府的不适当的规章、决定和命令", "省人民代表大会换届选举工作中的有关重大事项", "省人民代表大会授权常务委员会讨论、决定的重大事项", "依法应当由省人民代表大会常务委员会讨论、决定的其他重大事项"]⟩
theorem rule_f9c78d68042c_4 (i : Nat) (e : Evidence) :
    review check_f9c78d68042c_4 i e = positive check_f9c78d68042c_4.mode ↔
    e.scope check_f9c78d68042c_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9c78d68042c_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9c78d68042c_4 i e
example : tests check_f9c78d68042c_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十一条（节选）　有关重大事项的议案，按照下列规定提请省人民代表大会常务委员会会议审议：（一）省人民代表大会常务委员会主任会议提出的，直接提请省人民代表大会常务委员会会议审议；（二）省人民政府或者省人民代表大会专门委员会提出的，经省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议，或者先交有关专门委员会审议审查，提出报告，再由省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议；（三）省人民代表大会常务委员会组成人员依法联名提出的，由省人民代表大会常务委员会主任会议决定是否提请省人民代表大会常务委员会会议审议，或者先交有关专门委员会审议审查，提出报告，再由省人民代表大会常务委员会主任会议决定是否提请省人民代表大会常务委员会会议审议。
按项核对办理规定
-/
def check_f9c78d68042c_11 : Rule :=
  ⟨"有关重大事项的议案，按照下列规定提请省人民代表大会常务委员会会议审议：", .standard, ["省人民代表大会常务委员会主任会议提出的，直接提请省人民代表大会常务委员会会议审议", "省人民政府或者省人民代表大会专门委员会提出的，经省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议，或者先交有关专门委员会审议审查，提出报告，再由省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议", "省人民代表大会常务委员会组成人员依法联名提出的，由省人民代表大会常务委员会主任会议决定是否提请省人民代表大会常务委员会会议审议，或者先交有关专门委员会审议审查，提出报告，再由省人民代表大会常务委员会主任会议决定是否提请省人民代表大会常务委员会会议审议"]⟩
theorem rule_f9c78d68042c_11 (i : Nat) (e : Evidence) :
    review check_f9c78d68042c_11 i e = positive check_f9c78d68042c_11.mode ↔
    e.scope check_f9c78d68042c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9c78d68042c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9c78d68042c_11 i e
example : tests check_f9c78d68042c_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十二条（节选）　有关重大事项的报告，按照下列规定提请省人民代表大会常务委员会会议审议：（一）省人民代表大会常务委员会主任会议提出的，直接提请省人民代表大会常务委员会会议审议；（二）省人民政府、省监察委员会、省高级人民法院、省人民检察院提出的，经省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议，或者先交有关专门委员会审议审查、有关工作机构研究，提出意见报告，再由省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议；（三）省人民代表大会专门委员会提出的，经省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议。
按项核对办理规定
-/
def check_f9c78d68042c_12 : Rule :=
  ⟨"有关重大事项的报告，按照下列规定提请省人民代表大会常务委员会会议审议：", .standard, ["省人民代表大会常务委员会主任会议提出的，直接提请省人民代表大会常务委员会会议审议", "省人民政府、省监察委员会、省高级人民法院、省人民检察院提出的，经省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议，或者先交有关专门委员会审议审查、有关工作机构研究，提出意见报告，再由省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议", "省人民代表大会专门委员会提出的，经省人民代表大会常务委员会主任会议决定提请省人民代表大会常务委员会会议审议"]⟩
theorem rule_f9c78d68042c_12 (i : Nat) (e : Evidence) :
    review check_f9c78d68042c_12 i e = positive check_f9c78d68042c_12.mode ↔
    e.scope check_f9c78d68042c_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9c78d68042c_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9c78d68042c_12 i e
example : tests check_f9c78d68042c_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第八条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）可以提出议案审查委员会、计划预算审查委员会的成员名单草案；（五）审议省人民代表大会常务委员会工作报告稿；（六）审议通过代表资格审查报告；（七）会议的其他准备事项。
按项核对列明工作
-/
def check_e331197abdc3_8 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "可以提出议案审查委员会、计划预算审查委员会的成员名单草案", "审议省人民代表大会常务委员会工作报告稿", "审议通过代表资格审查报告", "会议的其他准备事项"]⟩
theorem rule_e331197abdc3_8 (i : Nat) (e : Evidence) :
    review check_e331197abdc3_8 i e = positive check_e331197abdc3_8.mode ↔
    e.scope check_e331197abdc3_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e331197abdc3_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e331197abdc3_8 i e
example : tests check_e331197abdc3_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十六条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_e331197abdc3_16 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_e331197abdc3_16 (i : Nat) (e : Evidence) :
    review check_e331197abdc3_16 i e = positive check_e331197abdc3_16.mode ↔
    e.scope check_e331197abdc3_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e331197abdc3_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e331197abdc3_16 i e
example : tests check_e331197abdc3_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十条（节选）　企业应当将下列事项提交职工代表大会审议，听取建议：（一）企业发展规划、年度经营管理情况和重要决策；（二）财务预决算、改革或者改制方案等重要事项；（三）企业停产、歇业、关闭、破产、解散等重要事项；（四）企业与工会协商确定应当向职工代表大会报告的其他事项。
按项核对办理要求
-/
def check_0137303619b7_10 : Rule :=
  ⟨"企业应当将下列事项提交职工代表大会审议，听取建议：", .duty, ["企业发展规划、年度经营管理情况和重要决策", "财务预决算、改革或者改制方案等重要事项", "企业停产、歇业、关闭、破产、解散等重要事项", "企业与工会协商确定应当向职工代表大会报告的其他事项"]⟩
theorem rule_0137303619b7_10 (i : Nat) (e : Evidence) :
    review check_0137303619b7_10 i e = positive check_0137303619b7_10.mode ↔
    e.scope check_0137303619b7_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0137303619b7_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0137303619b7_10 i e
example : tests check_0137303619b7_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十一条（节选）　企业应当向职工代表大会报告下列事项，由职工代表大会审议通过：（一）制定、修改、决定直接涉及职工切身利益的规章制度或者重大事项；（二）集体合同草案及工资调整机制、女职工权益保护、劳动安全卫生等专项集体合同草案；（三）企业与工会协商确定应当提交职工代表大会审议通过的其他事项。
按项核对办理要求
-/
def check_0137303619b7_11 : Rule :=
  ⟨"企业应当向职工代表大会报告下列事项，由职工代表大会审议通过：", .duty, ["制定、修改、决定直接涉及职工切身利益的规章制度或者重大事项", "集体合同草案及工资调整机制、女职工权益保护、劳动安全卫生等专项集体合同草案", "企业与工会协商确定应当提交职工代表大会审议通过的其他事项"]⟩
theorem rule_0137303619b7_11 (i : Nat) (e : Evidence) :
    review check_0137303619b7_11 i e = positive check_0137303619b7_11.mode ↔
    e.scope check_0137303619b7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0137303619b7_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0137303619b7_11 i e
example : tests check_0137303619b7_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第十二条（节选）　企业应当向职工代表大会报告下列事项，并接受审查监督：（一）职工代表大会提案办理情况；（二）职工代表大会审议通过的重要事项落实情况；（三）集体合同和专项集体合同履行情况；（四）劳动安全卫生标准执行、社会保险费和住房公积金缴纳、职工教育培训经费提取使用等情况；（五）企业与工会协商确定应当向职工代表大会报告并接受审查监督的其他事项。
按项核对办理要求
-/
def check_0137303619b7_12 : Rule :=
  ⟨"企业应当向职工代表大会报告下列事项，并接受审查监督：", .duty, ["职工代表大会提案办理情况", "职工代表大会审议通过的重要事项落实情况", "集体合同和专项集体合同履行情况", "劳动安全卫生标准执行、社会保险费和住房公积金缴纳、职工教育培训经费提取使用等情况", "企业与工会协商确定应当向职工代表大会报告并接受审查监督的其他事项"]⟩
theorem rule_0137303619b7_12 (i : Nat) (e : Evidence) :
    review check_0137303619b7_12 i e = positive check_0137303619b7_12.mode ↔
    e.scope check_0137303619b7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0137303619b7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0137303619b7_12 i e
example : tests check_0137303619b7_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十六条（节选）　职工方与企业可以依法就下列多项或者某项内容进行集体协商，签订集体合同或者专项集体合同：（一）劳动报酬；（二）工作时间；（三）休息休假；（四）劳动安全卫生；（五）保险福利；（六）女职工和未成年工的特殊保护；（七）劳务派遣人员权益保护；（八）职业技能培训；（九）劳动合同管理；（十）劳动纪律和职工奖惩、考核制度；（十一）裁减人员的条件、程序和补偿标准；（十二）集体合同期限；（十三）变更、解除、终止集体合同的条件和程序；（十四）履行集体合同发生争议时的协商处理办法；（十五）违反集体合同的责任；（十六）双方认为应当协商的其他内容。
按项核对可选方式
-/
def check_2e375e61cdda_16 : Rule :=
  ⟨"职工方与企业可以依法就下列多项或者某项内容进行集体协商，签订集体合同或者专项集体合同：", .option, ["劳动报酬", "工作时间", "休息休假", "劳动安全卫生", "保险福利", "女职工和未成年工的特殊保护", "劳务派遣人员权益保护", "职业技能培训", "劳动合同管理", "劳动纪律和职工奖惩、考核制度", "裁减人员的条件、程序和补偿标准", "集体合同期限", "变更、解除、终止集体合同的条件和程序", "履行集体合同发生争议时的协商处理办法", "违反集体合同的责任", "双方认为应当协商的其他内容"]⟩
theorem rule_2e375e61cdda_16 (i : Nat) (e : Evidence) :
    review check_2e375e61cdda_16 i e = positive check_2e375e61cdda_16.mode ↔
    e.scope check_2e375e61cdda_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e375e61cdda_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e375e61cdda_16 i e
example : tests check_2e375e61cdda_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第二十条（节选）　工资集体协商应当综合参考下列因素：（一）企业劳动生产率和经济效益；（二）企业上年度职工工资总额和职工平均工资水平；（三）地区、行业、企业的人工成本水平；（四）全省及行业的职工平均工资水平；（五）企业工资指导线和劳动力市场工资指导价位；（六）城镇居民消费价格指数；（七）最低工资标准；（八）与工资集体协商有关的其他因素。
按项核对办理要求
-/
def check_2e375e61cdda_20 : Rule :=
  ⟨"工资集体协商应当综合参考下列因素：", .duty, ["企业劳动生产率和经济效益", "企业上年度职工工资总额和职工平均工资水平", "地区、行业、企业的人工成本水平", "全省及行业的职工平均工资水平", "企业工资指导线和劳动力市场工资指导价位", "城镇居民消费价格指数", "最低工资标准", "与工资集体协商有关的其他因素"]⟩
theorem rule_2e375e61cdda_20 (i : Nat) (e : Evidence) :
    review check_2e375e61cdda_20 i e = positive check_2e375e61cdda_20.mode ↔
    e.scope check_2e375e61cdda_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e375e61cdda_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e375e61cdda_20 i e
example : tests check_2e375e61cdda_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第二十二条（节选）　职工方和企业应当就下列事项进行集体协商，签订女职工权益保护专项集体合同：（一）女职工禁忌从事的劳动；（二）女职工的教育和培训；（三）女职工的经期、孕期、产期、哺乳期的工资、福利待遇和劳动保护；（四）女职工定期健康检查和妇科病普查；（五）女职工享受计划生育方面的待遇；（六）双方需要协商的其他事项。
按项核对办理要求
-/
def check_2e375e61cdda_22 : Rule :=
  ⟨"职工方和企业应当就下列事项进行集体协商，签订女职工权益保护专项集体合同：", .duty, ["女职工禁忌从事的劳动", "女职工的教育和培训", "女职工的经期、孕期、产期、哺乳期的工资、福利待遇和劳动保护", "女职工定期健康检查和妇科病普查", "女职工享受计划生育方面的待遇", "双方需要协商的其他事项"]⟩
theorem rule_2e375e61cdda_22 (i : Nat) (e : Evidence) :
    review check_2e375e61cdda_22 i e = positive check_2e375e61cdda_22.mode ↔
    e.scope check_2e375e61cdda_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e375e61cdda_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2e375e61cdda_22 i e
example : tests check_2e375e61cdda_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第五十五条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织，对信用状况良好的主体，可以在权限范围内采取下列激励措施：（一）在行政管理和公共服务中，根据情况实施“绿色通道”等便利服务；（二）在实施政府优惠政策中，同等条件下优先作为适用对象；（三）在公共资源交易活动中，依法依约给予信用加分、提升信用等次；（四）在日常监督管理中，优化检查方式、降低抽查比例和频次；（五）在教育、就业、创业、社会保障、旅游等领域，给予重点支持和优先便利；（六）在信用网站或者相关媒体上进行宣传推介；（七）实施国家和本省规定的其他激励措施。
按项核对可选方式
-/
def check_3fa898fd068d_55 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织，对信用状况良好的主体，可以在权限范围内采取下列激励措施：", .option, ["在行政管理和公共服务中，根据情况实施“绿色通道”等便利服务", "在实施政府优惠政策中，同等条件下优先作为适用对象", "在公共资源交易活动中，依法依约给予信用加分、提升信用等次", "在日常监督管理中，优化检查方式、降低抽查比例和频次", "在教育、就业、创业、社会保障、旅游等领域，给予重点支持和优先便利", "在信用网站或者相关媒体上进行宣传推介", "实施国家和本省规定的其他激励措施"]⟩
theorem rule_3fa898fd068d_55 (i : Nat) (e : Evidence) :
    review check_3fa898fd068d_55 i e = positive check_3fa898fd068d_55.mode ↔
    e.scope check_3fa898fd068d_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3fa898fd068d_55 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3fa898fd068d_55 i e
example : tests check_3fa898fd068d_55 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三十一条（节选）　鼓励新建民用建筑采用下列绿色建筑技术：（一）高强钢筋和高性能混凝土、再生骨料混凝土技术；（二）高性能外墙保温技术、高性能门窗技术；（三）雨水、再生水利用技术；（四）装配式建筑技术；（五）建筑信息模型应用技术；（六）绿色施工技术；（七）其他绿色建筑新技术。
按项核对政策支持
-/
def check_a3771ea957b4_31 : Rule :=
  ⟨"鼓励新建民用建筑采用下列绿色建筑技术：", .support, ["高强钢筋和高性能混凝土、再生骨料混凝土技术", "高性能外墙保温技术、高性能门窗技术", "雨水、再生水利用技术", "装配式建筑技术", "建筑信息模型应用技术", "绿色施工技术", "其他绿色建筑新技术"]⟩
theorem rule_a3771ea957b4_31 (i : Nat) (e : Evidence) :
    review check_a3771ea957b4_31 i e = positive check_a3771ea957b4_31.mode ↔
    e.scope check_a3771ea957b4_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3771ea957b4_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3771ea957b4_31 i e
example : tests check_a3771ea957b4_31 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第三十三条（节选）　对研发绿色建筑技术、产品材料和建设、购买绿色建筑的，按照下列规定予以扶持：（一）绿色建筑新技术、新工艺、新材料和新设备研发费用，可以按照国家有关规定享受税前加计扣除等优惠政策；（二）主动提升绿色建筑等级标准的、主动采用装配式或者商品房全装修方式建设的、达到绿色建筑运营标准要求的，应当作为建设单位以及相关单位评优评先的加分项，并计入企业信用信息；（三）符合超低能耗建筑标准建设的居住建筑，因墙体保温技术增加的建筑面积，不计入容积率核算；（四）使用住房公积金贷款购买高于最低等级绿色建筑标准的新建绿色建筑自住住房或者新建全装修自住住房的，贷款额度上浮百分之五至百分之二十，具体上浮比例由设区的市住房公积金管理部门确定。
按项核对办理规定
-/
def check_a3771ea957b4_33 : Rule :=
  ⟨"对研发绿色建筑技术、产品材料和建设、购买绿色建筑的，按照下列规定予以扶持：", .standard, ["绿色建筑新技术、新工艺、新材料和新设备研发费用，可以按照国家有关规定享受税前加计扣除等优惠政策", "主动提升绿色建筑等级标准的、主动采用装配式或者商品房全装修方式建设的、达到绿色建筑运营标准要求的，应当作为建设单位以及相关单位评优评先的加分项，并计入企业信用信息", "符合超低能耗建筑标准建设的居住建筑，因墙体保温技术增加的建筑面积，不计入容积率核算", "使用住房公积金贷款购买高于最低等级绿色建筑标准的新建绿色建筑自住住房或者新建全装修自住住房的，贷款额度上浮百分之五至百分之二十，具体上浮比例由设区的市住房公积金管理部门确定"]⟩
theorem rule_a3771ea957b4_33 (i : Nat) (e : Evidence) :
    review check_a3771ea957b4_33 i e = positive check_a3771ea957b4_33.mode ↔
    e.scope check_a3771ea957b4_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3771ea957b4_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a3771ea957b4_33 i e
example : tests check_a3771ea957b4_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第二十六条（节选）　农村集体经济组织的下列事项必须经其成员会议或者其代表会议讨论通过：（一）年度财务预算和决算；（二）集体资产经营方式的确定和变更；（三）较大投资项目和重要资产的购置、处置；（四）年度收益分配方案；（五）其他重要事项。
按项核对办理要求
-/
def check_42084d06dd79_26 : Rule :=
  ⟨"农村集体经济组织的下列事项必须经其成员会议或者其代表会议讨论通过：", .duty, ["年度财务预算和决算", "集体资产经营方式的确定和变更", "较大投资项目和重要资产的购置、处置", "年度收益分配方案", "其他重要事项"]⟩
theorem rule_42084d06dd79_26 (i : Nat) (e : Evidence) :
    review check_42084d06dd79_26 i e = positive check_42084d06dd79_26.mode ↔
    e.scope check_42084d06dd79_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_42084d06dd79_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_42084d06dd79_26 i e
example : tests check_42084d06dd79_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十三条（节选）　经营者不得采取下列手段、方式就商品的质量、性能、价格、交易条件、服务质量、企业形象、企业经营状况等捏造并散布虚假事实，损害竞争对手的商业信誉、商品声誉：（一）刊登或者发布声明性广告；（二）出版文学作品、影视作品或者文艺演出；（三）以客户、消费者名义或者指使他人以客户、消费者名义，向国家机关、大众传播媒介、行业组织和消费者组织进行投诉；（四）散发传单或者其他宣传品；（五）其他不正当手段和方式。
按项核对明列禁止
-/
def check_6cd6b81ec9d7_23 : Rule :=
  ⟨"经营者不得采取下列手段、方式就商品的质量、性能、价格、交易条件、服务质量、企业形象、企业经营状况等捏造并散布虚假事实，损害竞争对手的商业信誉、商品声誉：", .ban, ["刊登或者发布声明性广告", "出版文学作品、影视作品或者文艺演出", "以客户、消费者名义或者指使他人以客户、消费者名义，向国家机关、大众传播媒介、行业组织和消费者组织进行投诉", "散发传单或者其他宣传品", "其他不正当手段和方式"]⟩
theorem rule_6cd6b81ec9d7_23 (i : Nat) (e : Evidence) :
    review check_6cd6b81ec9d7_23 i e = positive check_6cd6b81ec9d7_23.mode ↔
    e.scope check_6cd6b81ec9d7_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6cd6b81ec9d7_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6cd6b81ec9d7_23 i e
example : tests check_6cd6b81ec9d7_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十四条（节选）　投标者不得采取下列手段串通投标：（一）投标者之间相互约定，一致抬高或者压低投标报价；（二）投标者之间相互约定，在招标项目中轮流以高价位或者低价位中标；（三）投标者之间先进行内部竞价，内定中标人，然后再参加投标；（四）投标者之间其他串通投标行为。
按项核对明列禁止
-/
def check_6cd6b81ec9d7_24 : Rule :=
  ⟨"投标者不得采取下列手段串通投标：", .ban, ["投标者之间相互约定，一致抬高或者压低投标报价", "投标者之间相互约定，在招标项目中轮流以高价位或者低价位中标", "投标者之间先进行内部竞价，内定中标人，然后再参加投标", "投标者之间其他串通投标行为"]⟩
theorem rule_6cd6b81ec9d7_24 (i : Nat) (e : Evidence) :
    review check_6cd6b81ec9d7_24 i e = positive check_6cd6b81ec9d7_24.mode ↔
    e.scope check_6cd6b81ec9d7_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6cd6b81ec9d7_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6cd6b81ec9d7_24 i e
example : tests check_6cd6b81ec9d7_24 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第八条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、设区的市人民政府制定的规章；（二）人民政府及其办公厅（室）制定的行政规范性文件；（三）监察委员会制定或者由其会同有关国家机关制定的监察规范性文件；（四）人民法院、人民检察院制定或者由其会同有关国家机关制定的司法规范性文件；（五）依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_947ea75fd192_8 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、设区的市人民政府制定的规章", "人民政府及其办公厅（室）制定的行政规范性文件", "监察委员会制定或者由其会同有关国家机关制定的监察规范性文件", "人民法院、人民检察院制定或者由其会同有关国家机关制定的司法规范性文件", "依法应当向本级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_947ea75fd192_8 (i : Nat) (e : Evidence) :
    review check_947ea75fd192_8 i e = positive check_947ea75fd192_8.mode ↔
    e.scope check_947ea75fd192_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_947ea75fd192_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_947ea75fd192_8 i e
example : tests check_947ea75fd192_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第九条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市人民政府制定的规章；（二）设区的市、县级人民代表大会及其常务委员会作出的决议、决定等规范性文件；（三）乡镇人民代表大会作出的决议、决定等规范性文件。
按项核对办理要求
-/
def check_947ea75fd192_9 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市人民政府制定的规章", "设区的市、县级人民代表大会及其常务委员会作出的决议、决定等规范性文件", "乡镇人民代表大会作出的决议、决定等规范性文件"]⟩
theorem rule_947ea75fd192_9 (i : Nat) (e : Evidence) :
    review check_947ea75fd192_9 i e = positive check_947ea75fd192_9.mode ↔
    e.scope check_947ea75fd192_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_947ea75fd192_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_947ea75fd192_9 i e
example : tests check_947ea75fd192_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十条（节选）　设区的市、县（市）人民政府自然资源主管部门可以将下列土地纳入政府储备土地：（一）依法收回的国有土地；（二）收购的土地；（三）行使优先购买权取得的土地；（四）已办理农用地转用、征收批准手续并完成征地的土地；（五）政府依法取得的其他土地。
按项核对可选方式
-/
def check_ee9f3207d4c1_40 : Rule :=
  ⟨"设区的市、县（市）人民政府自然资源主管部门可以将下列土地纳入政府储备土地：", .option, ["依法收回的国有土地", "收购的土地", "行使优先购买权取得的土地", "已办理农用地转用、征收批准手续并完成征地的土地", "政府依法取得的其他土地"]⟩
theorem rule_ee9f3207d4c1_40 (i : Nat) (e : Evidence) :
    review check_ee9f3207d4c1_40 i e = positive check_ee9f3207d4c1_40.mode ↔
    e.scope check_ee9f3207d4c1_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee9f3207d4c1_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee9f3207d4c1_40 i e
example : tests check_ee9f3207d4c1_40 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六条（节选）　省人民代表大会及其常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）《中华人民共和国立法法》第十一条所列只能制定法律的事项以外，国家尚未制定法律或者行政法规的；（四）法律规定由地方性法规作出规定的。
按项核对地方立法事项
-/
def check_acb76ce5812d_6 : Rule :=
  ⟨"省人民代表大会及其常务委员会可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的", "属于地方性事务需要制定地方性法规的", "《中华人民共和国立法法》第十一条所列只能制定法律的事项以外，国家尚未制定法律或者行政法规的", "法律规定由地方性法规作出规定的"]⟩
theorem rule_acb76ce5812d_6 (i : Nat) (e : Evidence) :
    review check_acb76ce5812d_6 i e = positive check_acb76ce5812d_6.mode ↔
    e.scope check_acb76ce5812d_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_acb76ce5812d_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_acb76ce5812d_6 i e
example : tests check_acb76ce5812d_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第二十六条（节选）　各级人民政府应当采取以下措施，加强农村燃煤污染治理：（一）推广使用民用清洁燃烧炉具，加快淘汰低效直燃式高污染炉具，严禁生产、销售、使用不符合环保要求的炉具；（二）加强洁净型煤、优质煤炭的推广使用，实现农村地区洁净型煤配送网点建设全覆盖，严禁使用高硫分和劣质煤炭；（三）推广太阳能、电能、燃气、沼气、地热等使用，加强农作物秸秆能源化，推进农村清洁能源的替代和开发利用。
按项核对办理要求
-/
def check_72943cdb3206_26 : Rule :=
  ⟨"各级人民政府应当采取以下措施，加强农村燃煤污染治理：", .duty, ["推广使用民用清洁燃烧炉具，加快淘汰低效直燃式高污染炉具，严禁生产、销售、使用不符合环保要求的炉具", "加强洁净型煤、优质煤炭的推广使用，实现农村地区洁净型煤配送网点建设全覆盖，严禁使用高硫分和劣质煤炭", "推广太阳能、电能、燃气、沼气、地热等使用，加强农作物秸秆能源化，推进农村清洁能源的替代和开发利用"]⟩
theorem rule_72943cdb3206_26 (i : Nat) (e : Evidence) :
    review check_72943cdb3206_26 i e = positive check_72943cdb3206_26.mode ↔
    e.scope check_72943cdb3206_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72943cdb3206_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72943cdb3206_26 i e
example : tests check_72943cdb3206_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十九条（节选）　对决算草案重点审查下列内容：（一）决算的真实性、完整性和合法性；（二）人民代表大会批准的预算的完成情况；（三）决算收支平衡情况；（四）上级财政转移支付资金的安排和使用情况；（五）向下级财政转移支付情况；（六）预留配套资金、超收资金及预备费的安排和使用情况；（七）当年结余及历年滚存结余资金情况；（八）其他需要重点审查的内容。
按项核对审议与决定事项
-/
def check_8d5e0ad5b425_19 : Rule :=
  ⟨"对决算草案重点审查下列内容：", .agenda, ["决算的真实性、完整性和合法性", "人民代表大会批准的预算的完成情况", "决算收支平衡情况", "上级财政转移支付资金的安排和使用情况", "向下级财政转移支付情况", "预留配套资金、超收资金及预备费的安排和使用情况", "当年结余及历年滚存结余资金情况", "其他需要重点审查的内容"]⟩
theorem rule_8d5e0ad5b425_19 (i : Nat) (e : Evidence) :
    review check_8d5e0ad5b425_19 i e = positive check_8d5e0ad5b425_19.mode ↔
    e.scope check_8d5e0ad5b425_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8d5e0ad5b425_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8d5e0ad5b425_19 i e
example : tests check_8d5e0ad5b425_19 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十四条（节选）　开标过程应当对下列事项进行记录，并存档备查：（一）招标项目的名称、规模和数量；（二）开标的时间和地点；（三）参加开标的单位和人员；（四）投标人的名称及其投标报价；（五）应当记录的其他事项。
按项核对办理要求
-/
def check_8362e02d1fea_24 : Rule :=
  ⟨"开标过程应当对下列事项进行记录，并存档备查：", .duty, ["招标项目的名称、规模和数量", "开标的时间和地点", "参加开标的单位和人员", "投标人的名称及其投标报价", "应当记录的其他事项"]⟩
theorem rule_8362e02d1fea_24 (i : Nat) (e : Evidence) :
    review check_8362e02d1fea_24 i e = positive check_8362e02d1fea_24.mode ↔
    e.scope check_8362e02d1fea_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8362e02d1fea_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8362e02d1fea_24 i e
example : tests check_8362e02d1fea_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十二条（节选）　防御洪水方案应当依照下列规定制定：（一）永定河、大清河、漳卫南运河、北运河、潮白河、蓟运河等跨省、直辖市河流的防御洪水方案，由有关设区市人民政府会同河系管理机构依照国务院和国家防汛指挥机构下达的洪水调度方案制定，经省防汛指挥机构批准，报国家防汛指挥机构备案；（二）滦河、子牙河等跨设区市河流和省管理的大型水库的防御洪水方案，由河系管理机构会同有关设区市防汛指挥机构依照省防汛指挥机构下达的汛期调度运用计划制定，经本级人民政府批准，向省防汛指挥机构备案；（三）跨县（市、区）河流和设区市、县（市、区）管理的大、中型水库的防御洪水方案，由有关设区市、县（市、区）防汛指挥机构依照省防汛指挥机构下达的调度运用计划制定，报本级人民政府批准，向上一级防汛指挥机构备案；（四）城市的防御洪水方案，由城市防汛指挥机构制定，报本级人民政府批准，向上一级防汛指挥机构备案。
按项核对办理要求
-/
def check_b1dc87ef592f_32 : Rule :=
  ⟨"防御洪水方案应当依照下列规定制定：", .duty, ["永定河、大清河、漳卫南运河、北运河、潮白河、蓟运河等跨省、直辖市河流的防御洪水方案，由有关设区市人民政府会同河系管理机构依照国务院和国家防汛指挥机构下达的洪水调度方案制定，经省防汛指挥机构批准，报国家防汛指挥机构备案", "滦河、子牙河等跨设区市河流和省管理的大型水库的防御洪水方案，由河系管理机构会同有关设区市防汛指挥机构依照省防汛指挥机构下达的汛期调度运用计划制定，经本级人民政府批准，向省防汛指挥机构备案", "跨县（市、区）河流和设区市、县（市、区）管理的大、中型水库的防御洪水方案，由有关设区市、县（市、区）防汛指挥机构依照省防汛指挥机构下达的调度运用计划制定，报本级人民政府批准，向上一级防汛指挥机构备案", "城市的防御洪水方案，由城市防汛指挥机构制定，报本级人民政府批准，向上一级防汛指挥机构备案"]⟩
theorem rule_b1dc87ef592f_32 (i : Nat) (e : Evidence) :
    review check_b1dc87ef592f_32 i e = positive check_b1dc87ef592f_32.mode ↔
    e.scope check_b1dc87ef592f_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1dc87ef592f_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1dc87ef592f_32 i e
example : tests check_b1dc87ef592f_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二十六条（节选）　下列建筑工程必须实行监理：（一）国家、省和设区市确定的重点工程；（二）使用国有资金投资或者国家融资以及使用外国政府或者国际组织贷款、援助资金的工程；（三）项目总投资额在一千万元人民币以上的基础设施和公用事业工程；（四）商品住宅、经济适用住房、建筑面积在二万平方米以上的非商品住宅小区、七层以上非商品住宅和地基结构复杂的多层住宅工程；（五）文化、教育、卫生和体育等公共建筑工程；（六）法律、法规和国家规定必须实行监理的其他工程。
按项核对办理要求
-/
def check_71241f330ea1_26 : Rule :=
  ⟨"下列建筑工程必须实行监理：", .duty, ["国家、省和设区市确定的重点工程", "使用国有资金投资或者国家融资以及使用外国政府或者国际组织贷款、援助资金的工程", "项目总投资额在一千万元人民币以上的基础设施和公用事业工程", "商品住宅、经济适用住房、建筑面积在二万平方米以上的非商品住宅小区、七层以上非商品住宅和地基结构复杂的多层住宅工程", "文化、教育、卫生和体育等公共建筑工程", "法律、法规和国家规定必须实行监理的其他工程"]⟩
theorem rule_71241f330ea1_26 (i : Nat) (e : Evidence) :
    review check_71241f330ea1_26 i e = positive check_71241f330ea1_26.mode ↔
    e.scope check_71241f330ea1_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_71241f330ea1_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_71241f330ea1_26 i e
example : tests check_71241f330ea1_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十七条（节选）　各行业从业者应当遵守职业道德，自觉遵守下列规定：（一）国家工作人员应当履职尽责、勤政务实、廉洁奉公，行政执法人员应当严格规范公正文明执法；（二）企事业单位及其他社会组织职工应当勤勉敬业、恪尽职守，遵守工作制度和操作规范；（三）商品经营者、服务提供者应当依法经营、诚实守信、公平竞争、文明服务，自觉履行法定和约定义务；（四）法律、法规的其他规定。
按项核对办理要求
-/
def check_011995cd4a72_17 : Rule :=
  ⟨"各行业从业者应当遵守职业道德，自觉遵守下列规定：", .duty, ["国家工作人员应当履职尽责、勤政务实、廉洁奉公，行政执法人员应当严格规范公正文明执法", "企事业单位及其他社会组织职工应当勤勉敬业、恪尽职守，遵守工作制度和操作规范", "商品经营者、服务提供者应当依法经营、诚实守信、公平竞争、文明服务，自觉履行法定和约定义务", "法律、法规的其他规定"]⟩
theorem rule_011995cd4a72_17 (i : Nat) (e : Evidence) :
    review check_011995cd4a72_17 i e = positive check_011995cd4a72_17.mode ↔
    e.scope check_011995cd4a72_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_011995cd4a72_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_011995cd4a72_17 i e
example : tests check_011995cd4a72_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十九条（节选）　倡导下列文明健康生活方式：（一）文明就餐，合理消费，不酗酒，不铺张浪费；（二）低碳生活，节约水、电、气等资源，分类投放生活垃圾；（三）绿色出行，优先选择乘坐、使用公共交通工具，乘坐公共交通工具主动为老、幼、病、残、孕乘客让座；（四）移风易俗，文明节俭操办婚丧喜庆事宜；（五）热爱学习，崇尚科学，情趣健康，抵制愚昧迷信及其他低俗活动；（六）法律、法规的其他规定。
按项核对政策支持
-/
def check_011995cd4a72_19 : Rule :=
  ⟨"倡导下列文明健康生活方式：", .support, ["文明就餐，合理消费，不酗酒，不铺张浪费", "低碳生活，节约水、电、气等资源，分类投放生活垃圾", "绿色出行，优先选择乘坐、使用公共交通工具，乘坐公共交通工具主动为老、幼、病、残、孕乘客让座", "移风易俗，文明节俭操办婚丧喜庆事宜", "热爱学习，崇尚科学，情趣健康，抵制愚昧迷信及其他低俗活动", "法律、法规的其他规定"]⟩
theorem rule_011995cd4a72_19 (i : Nat) (e : Evidence) :
    review check_011995cd4a72_19 i e = positive check_011995cd4a72_19.mode ↔
    e.scope check_011995cd4a72_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_011995cd4a72_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_011995cd4a72_19 i e
example : tests check_011995cd4a72_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第十四条（节选）　对项目用海依照下列规定实行分级审批：（一）填海面积五十公顷以上的项目用海，围海面积一百公顷以上的项目用海，不改变海域自然属性的用海面积七百公顷以上的项目用海，国家重大建设项目用海以及国务院规定的其他项目用海，报国务院审批；（二）填海面积不足五十公顷的项目用海，围海面积六十公顷以上、不足一百公顷的项目用海，省重点建设项目用海，报省人民政府审批；（三）围海面积二十公顷以上、不足六十公顷的项目用海，不改变海域自然属性的用海面积四百公顷以上、不足七百公顷的项目用海，沿海设区的市所辖各区的行政区毗邻海域内围海面积不足二十公顷的项目用海和不改变海域自然属性的用海面积不足四百公顷的项目用海，报沿海设区的市人民政府审批；（四）围海面积不足二十公顷的项目用海，不改变海域自然属性的用海面积不足四百公顷的项目用海，报沿海县（市）人民政府审批。
按项核对办理规定
-/
def check_67c069c82dd8_14 : Rule :=
  ⟨"对项目用海依照下列规定实行分级审批：", .standard, ["填海面积五十公顷以上的项目用海，围海面积一百公顷以上的项目用海，不改变海域自然属性的用海面积七百公顷以上的项目用海，国家重大建设项目用海以及国务院规定的其他项目用海，报国务院审批", "填海面积不足五十公顷的项目用海，围海面积六十公顷以上、不足一百公顷的项目用海，省重点建设项目用海，报省人民政府审批", "围海面积二十公顷以上、不足六十公顷的项目用海，不改变海域自然属性的用海面积四百公顷以上、不足七百公顷的项目用海，沿海设区的市所辖各区的行政区毗邻海域内围海面积不足二十公顷的项目用海和不改变海域自然属性的用海面积不足四百公顷的项目用海，报沿海设区的市人民政府审批", "围海面积不足二十公顷的项目用海，不改变海域自然属性的用海面积不足四百公顷的项目用海，报沿海县（市）人民政府审批"]⟩
theorem rule_67c069c82dd8_14 (i : Nat) (e : Evidence) :
    review check_67c069c82dd8_14 i e = positive check_67c069c82dd8_14.mode ↔
    e.scope check_67c069c82dd8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67c069c82dd8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_67c069c82dd8_14 i e
example : tests check_67c069c82dd8_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十一条（节选）　消费者享有下列监督权利：（一）对经营者的侵权行为，向有关行政部门投诉、举报或者向大众传播媒介反映；（二）对行业协会制定或者经营者约定的规则中不利于消费者合法权益保护的内容，提出修改意见和建议；（三）对消费者权益保护委员会的工作提出意见和建议；（四）对国家机关及其工作人员保护消费者合法权益工作提出批评和建议，对其违法、失职行为进行检举、控告；（五）法律、法规规定的其他监督权利。
按项核对权利行使
-/
def check_e832468b6ebf_11 : Rule :=
  ⟨"消费者享有下列监督权利：", .right, ["对经营者的侵权行为，向有关行政部门投诉、举报或者向大众传播媒介反映", "对行业协会制定或者经营者约定的规则中不利于消费者合法权益保护的内容，提出修改意见和建议", "对消费者权益保护委员会的工作提出意见和建议", "对国家机关及其工作人员保护消费者合法权益工作提出批评和建议，对其违法、失职行为进行检举、控告", "法律、法规规定的其他监督权利"]⟩
theorem rule_e832468b6ebf_11 (i : Nat) (e : Evidence) :
    review check_e832468b6ebf_11 i e = positive check_e832468b6ebf_11.mode ↔
    e.scope check_e832468b6ebf_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e832468b6ebf_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e832468b6ebf_11 i e
example : tests check_e832468b6ebf_11 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第三十六条（节选）　从事下列港口经营，应当取得港口经营许可，并依法办理经营主体登记：（一）为船舶提供码头、过驳锚地、浮筒等设施；（二）为旅客提供候船和上下船舶设施和服务；（三）从事货物装卸（含过驳）、仓储、港区内驳运；（四）为船舶进出港、靠离码头、移泊提供顶推、拖带等拖轮经营服务。
按项核对办理要求
-/
def check_eec7fa385f1c_36 : Rule :=
  ⟨"从事下列港口经营，应当取得港口经营许可，并依法办理经营主体登记：", .duty, ["为船舶提供码头、过驳锚地、浮筒等设施", "为旅客提供候船和上下船舶设施和服务", "从事货物装卸（含过驳）、仓储、港区内驳运", "为船舶进出港、靠离码头、移泊提供顶推、拖带等拖轮经营服务"]⟩
theorem rule_eec7fa385f1c_36 (i : Nat) (e : Evidence) :
    review check_eec7fa385f1c_36 i e = positive check_eec7fa385f1c_36.mode ↔
    e.scope check_eec7fa385f1c_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eec7fa385f1c_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eec7fa385f1c_36 i e
example : tests check_eec7fa385f1c_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第二十一条（节选）　在码头堆放、装卸和运输易产生扬尘污染物料的，应当符合下列防尘要求：（一）主干道及辅助道路应当铺装或者硬化，采用湿式机械化清扫方式及时清除散落物料，并采取洒水等防尘措施；（二）露天堆场应当设置高于堆存物料的围挡、防风网等设施，并采取遮盖、喷淋等防尘措施；（三）堆料、取料和卸船（车）、装船（车）作业应当降低落料高度，根据货物种类采取相应防尘措施；（四）物料传送皮带应当采取封闭等防尘措施；（五）翻车机房、卸车坑道、码头面、转运站应当设置水力冲洗设备或者真空清扫设施，保持地面整洁；（六）码头堆场出口应当设置运输车辆清洗设施并保障正常运行，车辆清洗干净后方可驶出；（七）法律法规规定的其他防尘要求。
按项核对办理要求
-/
def check_abfd3a490c9c_21 : Rule :=
  ⟨"在码头堆放、装卸和运输易产生扬尘污染物料的，应当符合下列防尘要求：", .duty, ["主干道及辅助道路应当铺装或者硬化，采用湿式机械化清扫方式及时清除散落物料，并采取洒水等防尘措施", "露天堆场应当设置高于堆存物料的围挡、防风网等设施，并采取遮盖、喷淋等防尘措施", "堆料、取料和卸船（车）、装船（车）作业应当降低落料高度，根据货物种类采取相应防尘措施", "物料传送皮带应当采取封闭等防尘措施", "翻车机房、卸车坑道、码头面、转运站应当设置水力冲洗设备或者真空清扫设施，保持地面整洁", "码头堆场出口应当设置运输车辆清洗设施并保障正常运行，车辆清洗干净后方可驶出", "法律法规规定的其他防尘要求"]⟩
theorem rule_abfd3a490c9c_21 (i : Nat) (e : Evidence) :
    review check_abfd3a490c9c_21 i e = positive check_abfd3a490c9c_21.mode ↔
    e.scope check_abfd3a490c9c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abfd3a490c9c_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_abfd3a490c9c_21 i e
example : tests check_abfd3a490c9c_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十三条（节选）　禁止销售下列计量器具：（一）以假充真、以旧充新、以残次零配件组装和改装的；（二）国家和本省明令禁止使用的。
按项核对明列禁止
-/
def check_e319d6a5d829_13 : Rule :=
  ⟨"禁止销售下列计量器具：", .ban, ["以假充真、以旧充新、以残次零配件组装和改装的", "国家和本省明令禁止使用的"]⟩
theorem rule_e319d6a5d829_13 (i : Nat) (e : Evidence) :
    review check_e319d6a5d829_13 i e = positive check_e319d6a5d829_13.mode ↔
    e.scope check_e319d6a5d829_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e319d6a5d829_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e319d6a5d829_13 i e
example : tests check_e319d6a5d829_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第二十九条（节选）　审查预算调整方案的重点包括下列内容：（一）预算调整的范围和内容是否符合预算法等法律、行政法规的规定；（二）预算调整的理由和依据是否充分；（三）预算调整后收支是否平衡，是否对重大政策实施、基层“三保”等重点支出产生较大影响；（四）涉及政府举借债务的政府债务限额及余额、新增债务规模情况和债务偿还计划，一般债务项目的合规性、专项债务项目的科学性；（五）与预算调整有关的其他重要情况。
按项核对列明范围
-/
def check_7de628630cf4_29 : Rule :=
  ⟨"审查预算调整方案的重点包括下列内容：", .includeItem, ["预算调整的范围和内容是否符合预算法等法律、行政法规的规定", "预算调整的理由和依据是否充分", "预算调整后收支是否平衡，是否对重大政策实施、基层“三保”等重点支出产生较大影响", "涉及政府举借债务的政府债务限额及余额、新增债务规模情况和债务偿还计划，一般债务项目的合规性、专项债务项目的科学性", "与预算调整有关的其他重要情况"]⟩
theorem rule_7de628630cf4_29 (i : Nat) (e : Evidence) :
    review check_7de628630cf4_29 i e = positive check_7de628630cf4_29.mode ↔
    e.scope check_7de628630cf4_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7de628630cf4_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7de628630cf4_29 i e
example : tests check_7de628630cf4_29 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四十四条（节选）　审计工作报告应当重点报告下列内容：（一）本级预算执行情况、决算草案以及其他财政收支审计的基本情况；（二）纳入年度审计计划的政府债务、国有资产管理等重点事项审计情况；（三）审计查出的主要问题、原因分析及建议；（四）本级人大常委会要求开展的专项审计的情况；（五）需要报告的其他重要情况。
按项核对办理要求
-/
def check_7de628630cf4_44 : Rule :=
  ⟨"审计工作报告应当重点报告下列内容：", .duty, ["本级预算执行情况、决算草案以及其他财政收支审计的基本情况", "纳入年度审计计划的政府债务、国有资产管理等重点事项审计情况", "审计查出的主要问题、原因分析及建议", "本级人大常委会要求开展的专项审计的情况", "需要报告的其他重要情况"]⟩
theorem rule_7de628630cf4_44 (i : Nat) (e : Evidence) :
    review check_7de628630cf4_44 i e = positive check_7de628630cf4_44.mode ↔
    e.scope check_7de628630cf4_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7de628630cf4_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7de628630cf4_44 i e
example : tests check_7de628630cf4_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四十五条（节选）　审计查出问题整改情况报告应当与审计工作报告揭示的问题和提出的建议相对应，重点报告下列内容：（一）审计整改工作开展部署情况；（二）本级人民代表大会常务委员会有关决议以及审议意见落实情况；（三）审计查出问题整改措施及落实情况；（四）审计移送的重大问题线索以及处理结果；（五）尚未完成整改的主要问题与原因及整改时限；（六）结合整改工作建立长效机制的情况，进一步落实整改的措施以及建议；（七）需要报告的其他重要事项。
按项核对办理要求
-/
def check_7de628630cf4_45 : Rule :=
  ⟨"审计查出问题整改情况报告应当与审计工作报告揭示的问题和提出的建议相对应，重点报告下列内容：", .duty, ["审计整改工作开展部署情况", "本级人民代表大会常务委员会有关决议以及审议意见落实情况", "审计查出问题整改措施及落实情况", "审计移送的重大问题线索以及处理结果", "尚未完成整改的主要问题与原因及整改时限", "结合整改工作建立长效机制的情况，进一步落实整改的措施以及建议", "需要报告的其他重要事项"]⟩
theorem rule_7de628630cf4_45 (i : Nat) (e : Evidence) :
    review check_7de628630cf4_45 i e = positive check_7de628630cf4_45.mode ↔
    e.scope check_7de628630cf4_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7de628630cf4_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7de628630cf4_45 i e
example : tests check_7de628630cf4_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
