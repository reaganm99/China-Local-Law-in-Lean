import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十五条（节选）　在青海湖景区内进行下列活动，应当经景区管理局审核后，依照法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型文化、体育、宣传等活动；（三）占用、围圈、填埋、堵截、遮掩水体和水面等改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_ca7e241896f9_25 : Rule :=
  ⟨"在青海湖景区内进行下列活动，应当经景区管理局审核后，依照法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型文化、体育、宣传等活动", "占用、围圈、填埋、堵截、遮掩水体和水面等改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_ca7e241896f9_25 (i : Nat) (e : Evidence) :
    review check_ca7e241896f9_25 i e = positive check_ca7e241896f9_25.mode ↔
    e.scope check_ca7e241896f9_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca7e241896f9_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca7e241896f9_25 i e
example : tests check_ca7e241896f9_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十六条（节选）　在青海湖景区内进行下列活动，有关部门在审批前，应当征求景区管理局的意见：（一）拍摄电影、电视；（二）进行科学考察、科学研究；（三）其他涉及青海湖景区资源保护和利用的活动。
按项核对办理要求
-/
def check_ca7e241896f9_26 : Rule :=
  ⟨"在青海湖景区内进行下列活动，有关部门在审批前，应当征求景区管理局的意见：", .duty, ["拍摄电影、电视", "进行科学考察、科学研究", "其他涉及青海湖景区资源保护和利用的活动"]⟩
theorem rule_ca7e241896f9_26 (i : Nat) (e : Evidence) :
    review check_ca7e241896f9_26 i e = positive check_ca7e241896f9_26.mode ↔
    e.scope check_ca7e241896f9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca7e241896f9_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca7e241896f9_26 i e
example : tests check_ca7e241896f9_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第四条（节选）　下列重大事项应当经省人大常委会审议，并作出相应的决议、决定：（一）省人民代表大会交付审议决定的事项；（二）省人民代表大会授权常委会决定的事项；（三）实施宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定以及省人民代表大会决议、决定的重大措施；（四）推进依法治省，加强社会主义民主法治建设的重要部署及重大问题；（五）省国民经济和社会发展总体规划、年度计划调整方案；（六）省本级年度预算调整方案和省本级年度决算；（七）教育、科学、文化、卫生、环境与资源保护等方面的发展规划以及民政、民族等工作的重大事项；（八）市（州）、县（市、区）人民代表大会代表名额、常务委员会组成人员名额的确定等；（九）撤销下一级人民代表大会及其常务委员会不适当的决议、决定；（十）撤销省人民政府不适当的决定和命令；（十一）决定授予或者撤销省级荣誉称号；（十二）法律、法规规定由省人大常委会讨论、决定的其他重大事项。
按项核对办理要求
-/
def check_cd7700c51e5c_4 : Rule :=
  ⟨"下列重大事项应当经省人大常委会审议，并作出相应的决议、决定：", .duty, ["省人民代表大会交付审议决定的事项", "省人民代表大会授权常委会决定的事项", "实施宪法、法律、行政法规和全国人民代表大会及其常务委员会决议、决定以及省人民代表大会决议、决定的重大措施", "推进依法治省，加强社会主义民主法治建设的重要部署及重大问题", "省国民经济和社会发展总体规划、年度计划调整方案", "省本级年度预算调整方案和省本级年度决算", "教育、科学、文化、卫生、环境与资源保护等方面的发展规划以及民政、民族等工作的重大事项", "市（州）、县（市、区）人民代表大会代表名额、常务委员会组成人员名额的确定等", "撤销下一级人民代表大会及其常务委员会不适当的决议、决定", "撤销省人民政府不适当的决定和命令", "决定授予或者撤销省级荣誉称号", "法律、法规规定由省人大常委会讨论、决定的其他重大事项"]⟩
theorem rule_cd7700c51e5c_4 (i : Nat) (e : Evidence) :
    review check_cd7700c51e5c_4 i e = positive check_cd7700c51e5c_4.mode ↔
    e.scope check_cd7700c51e5c_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cd7700c51e5c_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cd7700c51e5c_4 i e
example : tests check_cd7700c51e5c_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十四条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于青藏高原生态保护工作情况的报告；（五）省人民政府关于国有资产管理情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（八）关于省人民代表大会会议代表建议、批评和意见办理及督办情况的报告；（九）关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_e2000a668a9f_34 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于青藏高原生态保护工作情况的报告", "省人民政府关于国有资产管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "关于省人民代表大会会议代表建议、批评和意见办理及督办情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_e2000a668a9f_34 (i : Nat) (e : Evidence) :
    review check_e2000a668a9f_34 i e = positive check_e2000a668a9f_34.mode ↔
    e.scope check_e2000a668a9f_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2000a668a9f_34 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2000a668a9f_34 i e
example : tests check_e2000a668a9f_34 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第九条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）审议省人民代表大会常务委员会工作报告稿；（五）会议的其他准备事项。
按项核对列明工作
-/
def check_b84ce2eb02a2_9 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "审议省人民代表大会常务委员会工作报告稿", "会议的其他准备事项"]⟩
theorem rule_b84ce2eb02a2_9 (i : Nat) (e : Evidence) :
    review check_b84ce2eb02a2_9 i e = positive check_b84ce2eb02a2_9.mode ↔
    e.scope check_b84ce2eb02a2_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b84ce2eb02a2_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b84ce2eb02a2_9 i e
example : tests check_b84ce2eb02a2_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十四条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会各次全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_b84ce2eb02a2_14 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会各次全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_b84ce2eb02a2_14 (i : Nat) (e : Evidence) :
    review check_b84ce2eb02a2_14 i e = positive check_b84ce2eb02a2_14.mode ↔
    e.scope check_b84ce2eb02a2_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b84ce2eb02a2_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b84ce2eb02a2_14 i e
example : tests check_b84ce2eb02a2_14 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第十条（节选）　国有企业和国有控股企业职工代表大会除行使本条例第九条规定的职权外，还应当行使下列职权：（一）听取和审议企业的经营方针、发展规划和年度计划，基本建设方案，重大技术改造方案，年度财务预算和决算，职工培训计划，改制改组、兼并破产等生产经营和管理中重大情况的报告，提出意见和建议；（二）审议通过企业改制改组、兼并破产中职工的裁员、安置等方案；（三）审议并决定职工福利费使用方案和有关职工生活福利的重大事项；（四）评议、监督企业的中高级管理人员，提出奖惩和任免建议。
按项核对明列职责
-/
def check_33061315807e_10 : Rule :=
  ⟨"国有企业和国有控股企业职工代表大会除行使本条例第九条规定的职权外，还应当行使下列职权：", .role, ["听取和审议企业的经营方针、发展规划和年度计划，基本建设方案，重大技术改造方案，年度财务预算和决算，职工培训计划，改制改组、兼并破产等生产经营和管理中重大情况的报告，提出意见和建议", "审议通过企业改制改组、兼并破产中职工的裁员、安置等方案", "审议并决定职工福利费使用方案和有关职工生活福利的重大事项", "评议、监督企业的中高级管理人员，提出奖惩和任免建议"]⟩
theorem rule_33061315807e_10 (i : Nat) (e : Evidence) :
    review check_33061315807e_10 i e = positive check_33061315807e_10.mode ↔
    e.scope check_33061315807e_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33061315807e_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33061315807e_10 i e
example : tests check_33061315807e_10 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第三十八条（节选）　科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式、数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：（一）将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；（二）利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；（三）将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之七的比例。
按项核对办理规定
-/
def check_ea0b539ec18d_38 : Rule :=
  ⟨"科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式、数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：", .standard, ["将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例", "利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例", "将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之七的比例"]⟩
theorem rule_ea0b539ec18d_38 (i : Nat) (e : Evidence) :
    review check_ea0b539ec18d_38 i e = positive check_ea0b539ec18d_38.mode ↔
    e.scope check_ea0b539ec18d_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ea0b539ec18d_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ea0b539ec18d_38 i e
example : tests check_ea0b539ec18d_38 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十八条（节选）　对列入严重失信主体名单的信息主体，除采取第二十六条惩戒措施外，应当依照法律、行政法规和国家有关规定采取下列惩戒措施：（一）限制参加政府投资项目招标投标、政府采购、国有土地和矿业权出让、国有产权交易等活动；（二）限制进入相关行业；（三）限制参与基础设施建设和公共事业特许经营活动；（四）限制高消费；（五）限制开展相关金融业务；（六）限制相关任职资格；（七）限制获得相关奖励和荣誉；（八）撤销已获得的相关荣誉称号；（九）其他惩戒措施。
按项核对办理要求
-/
def check_5798ff94b3e4_28 : Rule :=
  ⟨"对列入严重失信主体名单的信息主体，除采取第二十六条惩戒措施外，应当依照法律、行政法规和国家有关规定采取下列惩戒措施：", .duty, ["限制参加政府投资项目招标投标、政府采购、国有土地和矿业权出让、国有产权交易等活动", "限制进入相关行业", "限制参与基础设施建设和公共事业特许经营活动", "限制高消费", "限制开展相关金融业务", "限制相关任职资格", "限制获得相关奖励和荣誉", "撤销已获得的相关荣誉称号", "其他惩戒措施"]⟩
theorem rule_5798ff94b3e4_28 (i : Nat) (e : Evidence) :
    review check_5798ff94b3e4_28 i e = positive check_5798ff94b3e4_28.mode ↔
    e.scope check_5798ff94b3e4_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5798ff94b3e4_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5798ff94b3e4_28 i e
example : tests check_5798ff94b3e4_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十条（节选）　县级以上人民政府应当按照下列标准确定公路用地范围：（一）公路两侧有边沟（坡顶截水沟、坡脚护坡道）的，其用地范围为边沟外缘起不少于一米的区域；（二）公路两侧无边沟的，其用地范围为路堤或者护坡道坡脚向外不少于一米的区域。
按项核对办理要求
-/
def check_15f3f914075c_10 : Rule :=
  ⟨"县级以上人民政府应当按照下列标准确定公路用地范围：", .duty, ["公路两侧有边沟（坡顶截水沟、坡脚护坡道）的，其用地范围为边沟外缘起不少于一米的区域", "公路两侧无边沟的，其用地范围为路堤或者护坡道坡脚向外不少于一米的区域"]⟩
theorem rule_15f3f914075c_10 (i : Nat) (e : Evidence) :
    review check_15f3f914075c_10 i e = positive check_15f3f914075c_10.mode ↔
    e.scope check_15f3f914075c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_15f3f914075c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_15f3f914075c_10 i e
example : tests check_15f3f914075c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第十四条（节选）　下列事项应当依法向交通运输主管部门提出许可申请：（一）因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘公路、公路用地或者使公路改线的；（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施的；（三）在公路用地范围和公路建筑控制区内架设、埋设管道、电缆、光缆等设施的；（四）利用公路桥梁、公路隧道、涵洞铺设电缆等设施的；（五）利用跨越公路设施悬挂非公路标志的；（六）在公路上增设或者改造平面交叉道口的；（七）超限车辆确需在公路上行驶的；（八）更新采伐公路护路林的。
按项核对办理要求
-/
def check_15f3f914075c_14 : Rule :=
  ⟨"下列事项应当依法向交通运输主管部门提出许可申请：", .duty, ["因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘公路、公路用地或者使公路改线的", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施的", "在公路用地范围和公路建筑控制区内架设、埋设管道、电缆、光缆等设施的", "利用公路桥梁、公路隧道、涵洞铺设电缆等设施的", "利用跨越公路设施悬挂非公路标志的", "在公路上增设或者改造平面交叉道口的", "超限车辆确需在公路上行驶的", "更新采伐公路护路林的"]⟩
theorem rule_15f3f914075c_14 (i : Nat) (e : Evidence) :
    review check_15f3f914075c_14 i e = positive check_15f3f914075c_14.mode ↔
    e.scope check_15f3f914075c_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_15f3f914075c_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_15f3f914075c_14 i e
example : tests check_15f3f914075c_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省人民政府，设区的市、州人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的行政规范性文件；（三）县级以上监察委员会制定的监察规范性文件；（四）县级以上人民法院、人民检察院制定的司法规范性文件；（五）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_b29b9a103b77_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省人民政府，设区的市、州人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的行政规范性文件", "县级以上监察委员会制定的监察规范性文件", "县级以上人民法院、人民检察院制定的司法规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_b29b9a103b77_9 (i : Nat) (e : Evidence) :
    review check_b29b9a103b77_9 i e = positive check_b29b9a103b77_9.mode ↔
    e.scope check_b29b9a103b77_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b29b9a103b77_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b29b9a103b77_9 i e
example : tests check_b29b9a103b77_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市、州、县（市、区）人民代表大会及其常务委员会制定的规范性文件；（二）设区的市、州人民政府制定的规章；（三）乡、镇人民代表大会制定的规范性文件；（四）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_b29b9a103b77_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市、州、县（市、区）人民代表大会及其常务委员会制定的规范性文件", "设区的市、州人民政府制定的规章", "乡、镇人民代表大会制定的规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_b29b9a103b77_10 (i : Nat) (e : Evidence) :
    review check_b29b9a103b77_10 i e = positive check_b29b9a103b77_10.mode ↔
    e.scope check_b29b9a103b77_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b29b9a103b77_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b29b9a103b77_10 i e
example : tests check_b29b9a103b77_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十五条（节选）　按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当按照以下权限审批：（一）一次性开发不足五十公顷的，由县级人民政府批准；（二）一次性开发五十公顷以上不足一百公顷的，由市（州）人民政府批准；（三）一次性开发一百公顷以上的，由省人民政府批准。
按项核对办理要求
-/
def check_97e01ac587f5_25 : Rule :=
  ⟨"按照国土空间规划，开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当按照以下权限审批：", .duty, ["一次性开发不足五十公顷的，由县级人民政府批准", "一次性开发五十公顷以上不足一百公顷的，由市（州）人民政府批准", "一次性开发一百公顷以上的，由省人民政府批准"]⟩
theorem rule_97e01ac587f5_25 (i : Nat) (e : Evidence) :
    review check_97e01ac587f5_25 i e = positive check_97e01ac587f5_25.mode ↔
    e.scope check_97e01ac587f5_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_97e01ac587f5_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_97e01ac587f5_25 i e
example : tests check_97e01ac587f5_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第四十条（节选）　建设项目仅占用国土空间规划确定的国有未利用地的，应当按照以下权限审批：（一）占用不足二十公顷的，由市（州）人民政府批准；（二）占用二十公顷以上的，由省人民政府批准。
按项核对办理要求
-/
def check_97e01ac587f5_40 : Rule :=
  ⟨"建设项目仅占用国土空间规划确定的国有未利用地的，应当按照以下权限审批：", .duty, ["占用不足二十公顷的，由市（州）人民政府批准", "占用二十公顷以上的，由省人民政府批准"]⟩
theorem rule_97e01ac587f5_40 (i : Nat) (e : Evidence) :
    review check_97e01ac587f5_40 i e = positive check_97e01ac587f5_40.mode ↔
    e.scope check_97e01ac587f5_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_97e01ac587f5_40 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_97e01ac587f5_40 i e
example : tests check_97e01ac587f5_40 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第十六条（节选）　下列土地应当承包给新增人口或者用于个别调整承包土地：（一）集体经济组织依法预留的机动地；（二）通过依法开垦等方式增加的土地；（三）承包方依法、自愿交回的土地；（四）发包方依法收回的土地。
按项核对办理要求
-/
def check_3f743455ffc4_16 : Rule :=
  ⟨"下列土地应当承包给新增人口或者用于个别调整承包土地：", .duty, ["集体经济组织依法预留的机动地", "通过依法开垦等方式增加的土地", "承包方依法、自愿交回的土地", "发包方依法收回的土地"]⟩
theorem rule_3f743455ffc4_16 (i : Nat) (e : Evidence) :
    review check_3f743455ffc4_16 i e = positive check_3f743455ffc4_16.mode ↔
    e.scope check_3f743455ffc4_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f743455ffc4_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f743455ffc4_16 i e
example : tests check_3f743455ffc4_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十条（节选）　常务委员会对计划执行情况的报告，重点审查下列内容：（一）国民经济和社会发展主要计划目标实现情况；（二）对本行政区域经济社会发展有重大影响的事项或者重大建设项目的执行情况；（三）本级人民代表大会关于批准国民经济和社会发展计划的决议的执行情况。
按项核对审议与决定事项
-/
def check_29cdf146ee94_20 : Rule :=
  ⟨"常务委员会对计划执行情况的报告，重点审查下列内容：", .agenda, ["国民经济和社会发展主要计划目标实现情况", "对本行政区域经济社会发展有重大影响的事项或者重大建设项目的执行情况", "本级人民代表大会关于批准国民经济和社会发展计划的决议的执行情况"]⟩
theorem rule_29cdf146ee94_20 (i : Nat) (e : Evidence) :
    review check_29cdf146ee94_20 i e = positive check_29cdf146ee94_20.mode ↔
    e.scope check_29cdf146ee94_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29cdf146ee94_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29cdf146ee94_20 i e
example : tests check_29cdf146ee94_20 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十一条（节选）　常务委员会对决算草案和预算执行情况的报告，重点审查下列内容：（一）预算收支及平衡情况；（二）重点支出及绩效情况和专项资金使用情况；（三）预算超收收入的安排和使用情况；（四）部门预算制度建立和执行情况；（五）上级财政补助资金的安排和使用情况；（六）向下级财政转移支付情况；（七）执行本级人民代表大会及其常务委员会的决议、决定情况；（八）其他需要重点审查的内容。
按项核对审议与决定事项
-/
def check_29cdf146ee94_21 : Rule :=
  ⟨"常务委员会对决算草案和预算执行情况的报告，重点审查下列内容：", .agenda, ["预算收支及平衡情况", "重点支出及绩效情况和专项资金使用情况", "预算超收收入的安排和使用情况", "部门预算制度建立和执行情况", "上级财政补助资金的安排和使用情况", "向下级财政转移支付情况", "执行本级人民代表大会及其常务委员会的决议、决定情况", "其他需要重点审查的内容"]⟩
theorem rule_29cdf146ee94_21 (i : Nat) (e : Evidence) :
    review check_29cdf146ee94_21 i e = positive check_29cdf146ee94_21.mode ↔
    e.scope check_29cdf146ee94_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29cdf146ee94_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29cdf146ee94_21 i e
example : tests check_29cdf146ee94_21 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第三十六条（节选）　常务委员会在下列情况下，应当对执法检查项目组织跟踪检查：（一）法律、法规实施机关整改工作措施不得力，成效不明显的；（二）法律、法规实施机关虽已采取措施，但实现整改任务和目标需要一个过程的；（三）其他需要进行跟踪检查的情况。
按项核对办理要求
-/
def check_29cdf146ee94_36 : Rule :=
  ⟨"常务委员会在下列情况下，应当对执法检查项目组织跟踪检查：", .duty, ["法律、法规实施机关整改工作措施不得力，成效不明显的", "法律、法规实施机关虽已采取措施，但实现整改任务和目标需要一个过程的", "其他需要进行跟踪检查的情况"]⟩
theorem rule_29cdf146ee94_36 (i : Nat) (e : Evidence) :
    review check_29cdf146ee94_36 i e = positive check_29cdf146ee94_36.mode ↔
    e.scope check_29cdf146ee94_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29cdf146ee94_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29cdf146ee94_36 i e
example : tests check_29cdf146ee94_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第五十六条（节选）　常务委员会应当将本级人民代表大会常务委员会行使监督职权的下列事项，向本级人民代表大会代表通报，并向社会公布：（一）常务委员会听取和审议专项工作报告的年度计划、执法检查的年度计划；（二）常务委员会听取审议的专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告及常务委员会作出的相关决议；（三）常务委员会组成人员对相关报告的审议意见；（四）人民政府、人民法院、人民检察院执行常务委员会决议情况的报告及对常务委员会组成人员审议意见研究处理情况的报告。
按项核对办理要求
-/
def check_29cdf146ee94_56 : Rule :=
  ⟨"常务委员会应当将本级人民代表大会常务委员会行使监督职权的下列事项，向本级人民代表大会代表通报，并向社会公布：", .duty, ["常务委员会听取和审议专项工作报告的年度计划、执法检查的年度计划", "常务委员会听取审议的专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告及常务委员会作出的相关决议", "常务委员会组成人员对相关报告的审议意见", "人民政府、人民法院、人民检察院执行常务委员会决议情况的报告及对常务委员会组成人员审议意见研究处理情况的报告"]⟩
theorem rule_29cdf146ee94_56 (i : Nat) (e : Evidence) :
    review check_29cdf146ee94_56 i e = positive check_29cdf146ee94_56.mode ↔
    e.scope check_29cdf146ee94_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29cdf146ee94_56 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29cdf146ee94_56 i e
example : tests check_29cdf146ee94_56 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四十二条（节选）　城市、县人民政府城乡规划主管部门可以委托符合下列条件的乡、镇人民政府核发乡村建设规划许可证：（一）镇总体规划、乡规划和村庄规划已经批准；（二）设有乡、镇建设规划管理人员岗位。
按项核对可选方式
-/
def check_06da40a84176_42 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门可以委托符合下列条件的乡、镇人民政府核发乡村建设规划许可证：", .option, ["镇总体规划、乡规划和村庄规划已经批准", "设有乡、镇建设规划管理人员岗位"]⟩
theorem rule_06da40a84176_42 (i : Nat) (e : Evidence) :
    review check_06da40a84176_42 i e = positive check_06da40a84176_42.mode ↔
    e.scope check_06da40a84176_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06da40a84176_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06da40a84176_42 i e
example : tests check_06da40a84176_42 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十三条（节选）　县级以上劳动行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决下列劳动关系方面重大问题：（一）劳动就业、劳动报酬、劳动安全卫生、社会保障等涉及职工切身利益的事项和政策措施；（二）劳动关系方面带有全局性、倾向性的重大问题；（三）制定、修改、废止涉及调整劳动关系的地方性法规、规章、规范性文件的建议；（四）集体合同、劳动合同的签订和履行；（五）本地区用人单位对劳动法、劳动合同法、工会法等有关法律法规的遵守及监督检查；（六）调整劳动关系的法律、法规、规章、规范性文件的执行情况、存在问题及其补救措施；（七）其他相关重大问题。
按项核对办理要求
-/
def check_caa763980188_33 : Rule :=
  ⟨"县级以上劳动行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决下列劳动关系方面重大问题：", .duty, ["劳动就业、劳动报酬、劳动安全卫生、社会保障等涉及职工切身利益的事项和政策措施", "劳动关系方面带有全局性、倾向性的重大问题", "制定、修改、废止涉及调整劳动关系的地方性法规、规章、规范性文件的建议", "集体合同、劳动合同的签订和履行", "本地区用人单位对劳动法、劳动合同法、工会法等有关法律法规的遵守及监督检查", "调整劳动关系的法律、法规、规章、规范性文件的执行情况、存在问题及其补救措施", "其他相关重大问题"]⟩
theorem rule_caa763980188_33 (i : Nat) (e : Evidence) :
    review check_caa763980188_33 i e = positive check_caa763980188_33.mode ↔
    e.scope check_caa763980188_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_caa763980188_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_caa763980188_33 i e
example : tests check_caa763980188_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十五条（节选）　在下列区域内进行的建设工程，建设单位在城乡规划主管部门确定项目选址后，应当报请省人民政府文物行政部门组织考古调查、勘探：（一）历史文化名城、名镇、名村的保护规划范围；（二）已核定公布为文物保护单位的古遗址、古墓葬、古建筑、石窟寺及石刻、近现代重要史迹及代表性建筑等历史文化遗迹的保护范围；（三）大型基本建设工程项目范围；（四）省人民政府文物行政部门核定的可能埋藏文物的区域。
按项核对办理要求
-/
def check_b050fcd417b2_25 : Rule :=
  ⟨"在下列区域内进行的建设工程，建设单位在城乡规划主管部门确定项目选址后，应当报请省人民政府文物行政部门组织考古调查、勘探：", .duty, ["历史文化名城、名镇、名村的保护规划范围", "已核定公布为文物保护单位的古遗址、古墓葬、古建筑、石窟寺及石刻、近现代重要史迹及代表性建筑等历史文化遗迹的保护范围", "大型基本建设工程项目范围", "省人民政府文物行政部门核定的可能埋藏文物的区域"]⟩
theorem rule_b050fcd417b2_25 (i : Nat) (e : Evidence) :
    review check_b050fcd417b2_25 i e = positive check_b050fcd417b2_25.mode ↔
    e.scope check_b050fcd417b2_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b050fcd417b2_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b050fcd417b2_25 i e
example : tests check_b050fcd417b2_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第三十九条（节选）　本省行政区域内，下列具有重要历史、艺术、科学价值的民族文物和宗教文物，应当予以重点保护：（一）反映本省各民族古代社会制度、经济发展、祭祀会盟、宗教信仰、节庆活动、生产和生活方式等有代表性的实物或者场所；（二）本省各民族在历史发展中形成和遗存的具有特色的古民居、古庄园、古村落、古遗址、古碉楼、古战场、古墓葬等不可移动文物；（三）与本省各民族的重大历史事件、重要运动及著名历史人物有关的建（构）筑物、场所及纪念物；（四）历史上形成和遗存的具有一定宗教和社会影响的建筑物、器具、崇拜物以及文献资料；（五）经省人民政府文物行政部门认定的其他有保护价值的民族文物和宗教文物。
按项核对办理要求
-/
def check_b050fcd417b2_39 : Rule :=
  ⟨"本省行政区域内，下列具有重要历史、艺术、科学价值的民族文物和宗教文物，应当予以重点保护：", .duty, ["反映本省各民族古代社会制度、经济发展、祭祀会盟、宗教信仰、节庆活动、生产和生活方式等有代表性的实物或者场所", "本省各民族在历史发展中形成和遗存的具有特色的古民居、古庄园、古村落、古遗址、古碉楼、古战场、古墓葬等不可移动文物", "与本省各民族的重大历史事件、重要运动及著名历史人物有关的建（构）筑物、场所及纪念物", "历史上形成和遗存的具有一定宗教和社会影响的建筑物、器具、崇拜物以及文献资料", "经省人民政府文物行政部门认定的其他有保护价值的民族文物和宗教文物"]⟩
theorem rule_b050fcd417b2_39 (i : Nat) (e : Evidence) :
    review check_b050fcd417b2_39 i e = positive check_b050fcd417b2_39.mode ↔
    e.scope check_b050fcd417b2_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b050fcd417b2_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b050fcd417b2_39 i e
example : tests check_b050fcd417b2_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第三十五条（节选）　村务监督委员会应当对下列事项进行监督：（一）村务民主决策的内容以及程序；（二）村民委员会执行村民会议和村民代表会议决议、决定情况；（三）村务公开情况；（四）村集体资源、资产、资金管理使用情况；（五）村民委员会成员遵纪守法、廉洁奉公、履职尽责情况；（六）组织开展对村民委员会成员和由村民或者村集体承担误工补贴的聘用人员的民主评议；（七）法律、法规规定或者村民会议、村民代表会议认为应当监督的其他事项。
按项核对办理要求
-/
def check_655de84c6799_35 : Rule :=
  ⟨"村务监督委员会应当对下列事项进行监督：", .duty, ["村务民主决策的内容以及程序", "村民委员会执行村民会议和村民代表会议决议、决定情况", "村务公开情况", "村集体资源、资产、资金管理使用情况", "村民委员会成员遵纪守法、廉洁奉公、履职尽责情况", "组织开展对村民委员会成员和由村民或者村集体承担误工补贴的聘用人员的民主评议", "法律、法规规定或者村民会议、村民代表会议认为应当监督的其他事项"]⟩
theorem rule_655de84c6799_35 (i : Nat) (e : Evidence) :
    review check_655de84c6799_35 i e = positive check_655de84c6799_35.mode ↔
    e.scope check_655de84c6799_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_655de84c6799_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_655de84c6799_35 i e
example : tests check_655de84c6799_35 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第七条（节选）　建设、城市规划和科学研究确需建立相对独立的平面坐标系统的，按照以下程序报测绘行政主管部门审批：（一）西宁市或者国家重大工程项目建立相对独立的平面坐标系统的，由省测绘行政主管部门提出审核意见，报国务院测绘行政主管部门批准；（二）州（地）、县或者省级重点工程建设项目地区、独立工矿区等建立相对独立的平面坐标系统的，由有关单位向所在地的州（市、地）测绘行政主管部门提出申请，经州（市、地）测绘行政主管部门提出审核意见后，报省测绘行政主管部门批准。
按项核对办理规定
-/
def check_21a7bf31c675_7 : Rule :=
  ⟨"建设、城市规划和科学研究确需建立相对独立的平面坐标系统的，按照以下程序报测绘行政主管部门审批：", .standard, ["西宁市或者国家重大工程项目建立相对独立的平面坐标系统的，由省测绘行政主管部门提出审核意见，报国务院测绘行政主管部门批准", "州（地）、县或者省级重点工程建设项目地区、独立工矿区等建立相对独立的平面坐标系统的，由有关单位向所在地的州（市、地）测绘行政主管部门提出申请，经州（市、地）测绘行政主管部门提出审核意见后，报省测绘行政主管部门批准"]⟩
theorem rule_21a7bf31c675_7 (i : Nat) (e : Evidence) :
    review check_21a7bf31c675_7 i e = positive check_21a7bf31c675_7.mode ↔
    e.scope check_21a7bf31c675_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_21a7bf31c675_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_21a7bf31c675_7 i e
example : tests check_21a7bf31c675_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十三条（节选）　市、县级责任河长湖长履行以下职责：（一）审定并组织实施责任河湖一河一策、一湖一策方案或者细化实施方案；（二）组织开展责任河湖专项治理工作;（三）协调和督促相关部门制定、实施责任河湖管理保护和治理规划，协调解决规划落实中的重大问题；（四）协调和督促相关部门开展河湖管理和保护的联防联控工作;（五）督促下一级河长湖长及本级相关部门处理和解决责任河湖出现的问题、依法查处相关违法行为，对其履职情况和年度任务完成情况进行督导考核；（六）国家和本省规定的其他职责。
按项核对明列职责
-/
def check_64ca5f05315d_13 : Rule :=
  ⟨"市、县级责任河长湖长履行以下职责：", .role, ["审定并组织实施责任河湖一河一策、一湖一策方案或者细化实施方案", "组织开展责任河湖专项治理工作", "协调和督促相关部门制定、实施责任河湖管理保护和治理规划，协调解决规划落实中的重大问题", "协调和督促相关部门开展河湖管理和保护的联防联控工作", "督促下一级河长湖长及本级相关部门处理和解决责任河湖出现的问题、依法查处相关违法行为，对其履职情况和年度任务完成情况进行督导考核", "国家和本省规定的其他职责"]⟩
theorem rule_64ca5f05315d_13 (i : Nat) (e : Evidence) :
    review check_64ca5f05315d_13 i e = positive check_64ca5f05315d_13.mode ↔
    e.scope check_64ca5f05315d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64ca5f05315d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64ca5f05315d_13 i e
example : tests check_64ca5f05315d_13 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第十四条（节选）　乡级责任河长湖长履行以下职责：（一）落实责任河湖管理和保护的具体任务;（二）对责任河湖进行日常巡查，对巡查发现的问题组织整改，不能解决的问题及时向上级河长湖长或者河长制湖长制办公室、相关部门报告;（三）组织开展河湖日常清漂、保洁等活动；（四）协调指导村（社区）责任河长湖长履行职责;（五）国家和本省规定的其他职责。
按项核对明列职责
-/
def check_64ca5f05315d_14 : Rule :=
  ⟨"乡级责任河长湖长履行以下职责：", .role, ["落实责任河湖管理和保护的具体任务", "对责任河湖进行日常巡查，对巡查发现的问题组织整改，不能解决的问题及时向上级河长湖长或者河长制湖长制办公室、相关部门报告", "组织开展河湖日常清漂、保洁等活动", "协调指导村（社区）责任河长湖长履行职责", "国家和本省规定的其他职责"]⟩
theorem rule_64ca5f05315d_14 (i : Nat) (e : Evidence) :
    review check_64ca5f05315d_14 i e = positive check_64ca5f05315d_14.mode ↔
    e.scope check_64ca5f05315d_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64ca5f05315d_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64ca5f05315d_14 i e
example : tests check_64ca5f05315d_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十二条（节选）　村民委员会主任、副主任的当选人中没有妇女的，委员的当选人按照下列原则确定：（一）有妇女获得过半数票的，应当首先确定得票最多的妇女当选，其他当选人按得票多少的顺序确定；（二）没有妇女获得过半数票的，应当在委员的应选名额中确定一个名额另行选举一名妇女为委员，其他当选人按得票多少的顺序确定。
按项核对办理规定
-/
def check_a93a589f7836_32 : Rule :=
  ⟨"村民委员会主任、副主任的当选人中没有妇女的，委员的当选人按照下列原则确定：", .standard, ["有妇女获得过半数票的，应当首先确定得票最多的妇女当选，其他当选人按得票多少的顺序确定", "没有妇女获得过半数票的，应当在委员的应选名额中确定一个名额另行选举一名妇女为委员，其他当选人按得票多少的顺序确定"]⟩
theorem rule_a93a589f7836_32 (i : Nat) (e : Evidence) :
    review check_a93a589f7836_32 i e = positive check_a93a589f7836_32.mode ↔
    e.scope check_a93a589f7836_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a93a589f7836_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a93a589f7836_32 i e
example : tests check_a93a589f7836_32 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十六条（节选）　业主在物业管理活动中，享有下列权利：（一）按照物业服务合同的约定，接受物业服务企业提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员，并享有被选举权；（六）监督业主委员会的工作；（七）监督物业服务企业履行物业服务合同；（八）对物业共有部分及其附属设施设备使用情况享有知情权和监督权；（九）监督专项维修资金的管理和使用；（十）法律、法规规定的其他权利。
按项核对权利行使
-/
def check_e5747f0801cf_16 : Rule :=
  ⟨"业主在物业管理活动中，享有下列权利：", .right, ["按照物业服务合同的约定，接受物业服务企业提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员，并享有被选举权", "监督业主委员会的工作", "监督物业服务企业履行物业服务合同", "对物业共有部分及其附属设施设备使用情况享有知情权和监督权", "监督专项维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_e5747f0801cf_16 (i : Nat) (e : Evidence) :
    review check_e5747f0801cf_16 i e = positive check_e5747f0801cf_16.mode ↔
    e.scope check_e5747f0801cf_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5747f0801cf_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e5747f0801cf_16 i e
example : tests check_e5747f0801cf_16 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十八条（节选）　探矿权人应当根据批准的勘查作业区面积，按照下列规定完成最低勘查投入，并向发证机关报送勘查工作年报：（一）第一个勘查年度，每平方公里二千元；（二）第二个勘查年度，每平方公里五千元；（三）从第三个勘查年度起，每个勘查年度每平方公里一万元。
按项核对办理要求
-/
def check_06a1ef19c08b_18 : Rule :=
  ⟨"探矿权人应当根据批准的勘查作业区面积，按照下列规定完成最低勘查投入，并向发证机关报送勘查工作年报：", .duty, ["第一个勘查年度，每平方公里二千元", "第二个勘查年度，每平方公里五千元", "从第三个勘查年度起，每个勘查年度每平方公里一万元"]⟩
theorem rule_06a1ef19c08b_18 (i : Nat) (e : Evidence) :
    review check_06a1ef19c08b_18 i e = positive check_06a1ef19c08b_18.mode ↔
    e.scope check_06a1ef19c08b_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06a1ef19c08b_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06a1ef19c08b_18 i e
example : tests check_06a1ef19c08b_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第四十七条（节选）　财政性科学技术资金应当主要用于下列事项的投入：（一）科学技术计划确定的科技项目；（二）建设科学技术基础设施、购置科学技术仪器设备以及建立完善科学技术研究开发公共服务平台；（三）公益性技术研究、基础研究和应用基础研究、高新技术研究和重大科学技术攻关项目；（四）农牧业新品种、新技术的研究开发和农牧业科学技术成果的应用和推广；（五）科学技术人员培养；（六）科学技术普及；（七）其他与国家和本省经济社会发展相关的科学技术进步活动。
按项核对办理要求
-/
def check_522700cae99f_47 : Rule :=
  ⟨"财政性科学技术资金应当主要用于下列事项的投入：", .duty, ["科学技术计划确定的科技项目", "建设科学技术基础设施、购置科学技术仪器设备以及建立完善科学技术研究开发公共服务平台", "公益性技术研究、基础研究和应用基础研究、高新技术研究和重大科学技术攻关项目", "农牧业新品种、新技术的研究开发和农牧业科学技术成果的应用和推广", "科学技术人员培养", "科学技术普及", "其他与国家和本省经济社会发展相关的科学技术进步活动"]⟩
theorem rule_522700cae99f_47 (i : Nat) (e : Evidence) :
    review check_522700cae99f_47 i e = positive check_522700cae99f_47.mode ↔
    e.scope check_522700cae99f_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_522700cae99f_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_522700cae99f_47 i e
example : tests check_522700cae99f_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第八条（节选）　行政机构的职能和管理范围按照下列规定确定：（一）职能合理明确，相同或者相近的职能由一个机构承担；（二）避免和减少职能交叉，必须由两个或者两个以上的机构承担的职能，应当明确规定主要管理部门和协助管理部门。
按项核对办理规定
-/
def check_889904a46535_8 : Rule :=
  ⟨"行政机构的职能和管理范围按照下列规定确定：", .standard, ["职能合理明确，相同或者相近的职能由一个机构承担", "避免和减少职能交叉，必须由两个或者两个以上的机构承担的职能，应当明确规定主要管理部门和协助管理部门"]⟩
theorem rule_889904a46535_8 (i : Nat) (e : Evidence) :
    review check_889904a46535_8 i e = positive check_889904a46535_8.mode ↔
    e.scope check_889904a46535_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_889904a46535_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_889904a46535_8 i e
example : tests check_889904a46535_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第二十三条（节选）　行政机构及其内设机构的领导职数，在国家和省规定的职数定额内，按照下列程序确定：（一）省人民政府行政机构的领导职数和自治州、西宁市人民政府、海东地区行政公署的领导职数，由省机构编制工作部门提出方案后报省人民政府批准；（二）省人民政府行政机构的内设机构，自治州、西宁市人民政府、海东地区行政公署的行政机构和县（市）、自治县、市辖区人民政府的正县（处）级领导职数，由省机构编制工作部门提出方案后报省人民政府批准；（三）省人民政府行政机构的内设机构，自治州、西宁市人民政府、海东地区行政公署的行政机构和县（市）、自治县、市辖区人民政府的副县（处）级领导职数，由省机构编制工作部门核定；（四）自治州、西宁市人民政府、海东地区行政公署行政机构的内设机构和县（市）、自治县、市辖区人民政府的行政机构，乡、民族乡、镇、街道办事处的科级职数，由州（市、地）机构编制工作部门核定，报省机构编制工作部门备案。
按项核对办理规定
-/
def check_889904a46535_23 : Rule :=
  ⟨"行政机构及其内设机构的领导职数，在国家和省规定的职数定额内，按照下列程序确定：", .standard, ["省人民政府行政机构的领导职数和自治州、西宁市人民政府、海东地区行政公署的领导职数，由省机构编制工作部门提出方案后报省人民政府批准", "省人民政府行政机构的内设机构，自治州、西宁市人民政府、海东地区行政公署的行政机构和县（市）、自治县、市辖区人民政府的正县（处）级领导职数，由省机构编制工作部门提出方案后报省人民政府批准", "省人民政府行政机构的内设机构，自治州、西宁市人民政府、海东地区行政公署的行政机构和县（市）、自治县、市辖区人民政府的副县（处）级领导职数，由省机构编制工作部门核定", "自治州、西宁市人民政府、海东地区行政公署行政机构的内设机构和县（市）、自治县、市辖区人民政府的行政机构，乡、民族乡、镇、街道办事处的科级职数，由州（市、地）机构编制工作部门核定，报省机构编制工作部门备案"]⟩
theorem rule_889904a46535_23 (i : Nat) (e : Evidence) :
    review check_889904a46535_23 i e = positive check_889904a46535_23.mode ↔
    e.scope check_889904a46535_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_889904a46535_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_889904a46535_23 i e
example : tests check_889904a46535_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第三十二条（节选）　县级以上人民政府文化和旅游主管部门可以采取下列措施，支持代表性项目的代表性传承人开展传承、传播活动:（一）提供必要的传承场所;（二）为其授徒、传艺、资料整理、出版等活动提供必要的经费资助；（三）组织开展交流、培训等活动;（四）支持其参与社会公益性活动;（五）支持其开展传承、传播活动的其他措施。
按项核对可选方式
-/
def check_5c83bb455641_32 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门可以采取下列措施，支持代表性项目的代表性传承人开展传承、传播活动:", .option, ["提供必要的传承场所", "为其授徒、传艺、资料整理、出版等活动提供必要的经费资助", "组织开展交流、培训等活动", "支持其参与社会公益性活动", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_5c83bb455641_32 (i : Nat) (e : Evidence) :
    review check_5c83bb455641_32 i e = positive check_5c83bb455641_32.mode ↔
    e.scope check_5c83bb455641_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c83bb455641_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c83bb455641_32 i e
example : tests check_5c83bb455641_32 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第三十三条（节选）　代表性传承人应当享有下列权利：（一）开展传授、技艺展示和学术研究等活动；（二）按照师承方式自主选择、培养传承人；（三）使用代表性项目的实物、场所和资料等；（四）获取代表性传承人补助经费；（五）向县级以上人民政府文化和旅游主管部门申请传承活动困难扶持；（六）对非物质文化遗产保护、保存工作提出意见、建议。
按项核对权利行使
-/
def check_5c83bb455641_33 : Rule :=
  ⟨"代表性传承人应当享有下列权利：", .right, ["开展传授、技艺展示和学术研究等活动", "按照师承方式自主选择、培养传承人", "使用代表性项目的实物、场所和资料等", "获取代表性传承人补助经费", "向县级以上人民政府文化和旅游主管部门申请传承活动困难扶持", "对非物质文化遗产保护、保存工作提出意见、建议"]⟩
theorem rule_5c83bb455641_33 (i : Nat) (e : Evidence) :
    review check_5c83bb455641_33 i e = positive check_5c83bb455641_33.mode ↔
    e.scope check_5c83bb455641_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c83bb455641_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c83bb455641_33 i e
example : tests check_5c83bb455641_33 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第三十三条（节选）　县级以上人民代表大会常务委员会听取和审议本级人民政府关于预算调整方案的报告，结合本级人民代表大会财政经济委员会的审查结果报告，对预算调整方案进行审查，重点审查下列内容：（一）预算调整是否符合预算法的规定；（二）预算调整的理由和依据是否充分，是否符合经济社会发展实际；（三）新出台的引起收支预算变化的政策是否科学合理、切实可行；（四）预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源，绩效目标是否作相应的调整；（五）预算调整涉及增加举借政府债务的，是否符合政府债务管理的有关规定，是否有切实可行的偿还计划和稳定的偿还资金来源；（六）与预算调整有关的说明是否清晰。
按项核对审议与决定事项
-/
def check_0da8de37db15_33 : Rule :=
  ⟨"县级以上人民代表大会常务委员会听取和审议本级人民政府关于预算调整方案的报告，结合本级人民代表大会财政经济委员会的审查结果报告，对预算调整方案进行审查，重点审查下列内容：", .agenda, ["预算调整是否符合预算法的规定", "预算调整的理由和依据是否充分，是否符合经济社会发展实际", "新出台的引起收支预算变化的政策是否科学合理、切实可行", "预算调整的资金安排是否合理，需要增加的支出是否有财政资金来源，绩效目标是否作相应的调整", "预算调整涉及增加举借政府债务的，是否符合政府债务管理的有关规定，是否有切实可行的偿还计划和稳定的偿还资金来源", "与预算调整有关的说明是否清晰"]⟩
theorem rule_0da8de37db15_33 (i : Nat) (e : Evidence) :
    review check_0da8de37db15_33 i e = positive check_0da8de37db15_33.mode ↔
    e.scope check_0da8de37db15_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0da8de37db15_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0da8de37db15_33 i e
example : tests check_0da8de37db15_33 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第三十条（节选）　县级以上人民政府财政部门应当定期向本级人民政府报告下列绩效结果：（一）对下级人民政府财政运行综合绩效考评结果；（二）部门预算管理综合绩效考评结果；（三）重大政策、项目绩效评价结果；（四）其他需要报告的绩效结果。
按项核对办理要求
-/
def check_90d2ae39de53_30 : Rule :=
  ⟨"县级以上人民政府财政部门应当定期向本级人民政府报告下列绩效结果：", .duty, ["对下级人民政府财政运行综合绩效考评结果", "部门预算管理综合绩效考评结果", "重大政策、项目绩效评价结果", "其他需要报告的绩效结果"]⟩
theorem rule_90d2ae39de53_30 (i : Nat) (e : Evidence) :
    review check_90d2ae39de53_30 i e = positive check_90d2ae39de53_30.mode ↔
    e.scope check_90d2ae39de53_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90d2ae39de53_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_90d2ae39de53_30 i e
example : tests check_90d2ae39de53_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第十八条（节选）　禁止食品小作坊生产加工下列食品:（一）专供婴幼儿、孕产妇和其他特定人群的食品；（二）声称具有特定保健功能的食品；（三）冷冻饮品、速冻食品、罐头制品、果冻食品；（四）采用传统工艺以外的其他方法生产的乳制品、酱油和醋；（五）使用酒精勾兑的酒类；（六）接受委托生产加工或者分装食品；（七）国家和本省规定禁止生产加工的其他食品。
按项核对明列禁止
-/
def check_356f829d330f_18 : Rule :=
  ⟨"禁止食品小作坊生产加工下列食品:", .ban, ["专供婴幼儿、孕产妇和其他特定人群的食品", "声称具有特定保健功能的食品", "冷冻饮品、速冻食品、罐头制品、果冻食品", "采用传统工艺以外的其他方法生产的乳制品、酱油和醋", "使用酒精勾兑的酒类", "接受委托生产加工或者分装食品", "国家和本省规定禁止生产加工的其他食品"]⟩
theorem rule_356f829d330f_18 (i : Nat) (e : Evidence) :
    review check_356f829d330f_18 i e = positive check_356f829d330f_18.mode ↔
    e.scope check_356f829d330f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_356f829d330f_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_356f829d330f_18 i e
example : tests check_356f829d330f_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第二十九条（节选）　县级以上人民政府水行政主管部门，应当按照职责对下列事项进行监督管理：（一）饮用水水源保护实施方案的落实情况；（二）饮用水水量分配方案落实情况；（三）饮用水水源保护区、准保护区内建设项目水资源论证报告书的执行情况；（四）饮用水水源保护区、准保护区水土流失预防和治理情况；（五）其他需要监督管理的事项。
按项核对办理要求
-/
def check_138ffd036f79_29 : Rule :=
  ⟨"县级以上人民政府水行政主管部门，应当按照职责对下列事项进行监督管理：", .duty, ["饮用水水源保护实施方案的落实情况", "饮用水水量分配方案落实情况", "饮用水水源保护区、准保护区内建设项目水资源论证报告书的执行情况", "饮用水水源保护区、准保护区水土流失预防和治理情况", "其他需要监督管理的事项"]⟩
theorem rule_138ffd036f79_29 (i : Nat) (e : Evidence) :
    review check_138ffd036f79_29 i e = positive check_138ffd036f79_29.mode ↔
    e.scope check_138ffd036f79_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_138ffd036f79_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_138ffd036f79_29 i e
example : tests check_138ffd036f79_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
