import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第二十五条（节选）　价格主管部门对行政性收费单位收费情况实施监督检查，依法纠正和查处下列行为：（一）对政府明令取消或者停止执行的收费项目继续收费的；（二）不执行收费减免优惠政策的；（三）违反规定以保证金、抵押金等形式变相收费的；（四）擅自将行政性收费转为服务价格并收费的；（五）擅自将职责范围内的收费工作委托其他单位办理的；（六）不按照规定提供服务而收费的；（七）其他违反法律、法规的行为。
列举事项的分项归属
-/
def check_236e3f1c5b66_25 : Rule :=
  ⟨"价格主管部门对行政性收费单位收费情况实施监督检查，依法纠正和查处下列行为：", .candidate, ["对政府明令取消或者停止执行的收费项目继续收费的", "不执行收费减免优惠政策的", "违反规定以保证金、抵押金等形式变相收费的", "擅自将行政性收费转为服务价格并收费的", "擅自将职责范围内的收费工作委托其他单位办理的", "不按照规定提供服务而收费的", "其他违反法律、法规的行为"]⟩
theorem rule_236e3f1c5b66_25 (e : Evidence) :
    confirmed check_236e3f1c5b66_25 e = true ↔ e.sameCase = true ∧ e.common check_236e3f1c5b66_25.head = .yes ∧
      (∃ s ∈ check_236e3f1c5b66_25.items, matched check_236e3f1c5b66_25 e s = true) ∧
      (requiresAll check_236e3f1c5b66_25.mode = true → ∀ s ∈ check_236e3f1c5b66_25.items, accounted check_236e3f1c5b66_25 e s = true) :=
  confirmed_iff check_236e3f1c5b66_25 e
set_option maxRecDepth 4096 in
example : tests check_236e3f1c5b66_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第五条（节选）　农村集体资产包括:(一)集体所有的土地和法律规定属于集体所有的森林、山岭、荒地、滩涂、水面等自然资源;(二)农村集体经济组织投资或投入劳务形成的水利、电力、交通、通讯、房产等基础设施和教育、科技、文化、卫生、体育等福利公益设施;(三)农村集体经济组织所有的农业机械、交通运输等生产设备和工具;(四)农村集体经济组织投资或投入劳务兴办的企业的资产;(五)农村集体经济组织在联营、股份制、股份合作制和中外合资、合作等经济组织中占有的资产;(六)农村集体经济组织接受资助或捐赠等形成的资产;(七)农村集体经济组织所有的货币资产和持有的股票、债券等有价证券;(八)农村集体经济组织所享有的著作权、专利权、商标权等无形资产;(九)依法属于农村集体经济组织所有的其他资产。
列举事项的分项归属
-/
def check_1673aa77b109_5 : Rule :=
  ⟨"农村集体资产包括:", .candidate, ["集体所有的土地和法律规定属于集体所有的森林、山岭、荒地、滩涂、水面等自然资源", "农村集体经济组织投资或投入劳务形成的水利、电力、交通、通讯、房产等基础设施和教育、科技、文化、卫生、体育等福利公益设施", "农村集体经济组织所有的农业机械、交通运输等生产设备和工具", "农村集体经济组织投资或投入劳务兴办的企业的资产", "农村集体经济组织在联营、股份制、股份合作制和中外合资、合作等经济组织中占有的资产", "农村集体经济组织接受资助或捐赠等形成的资产", "农村集体经济组织所有的货币资产和持有的股票、债券等有价证券", "农村集体经济组织所享有的著作权、专利权、商标权等无形资产", "依法属于农村集体经济组织所有的其他资产"]⟩
theorem rule_1673aa77b109_5 (e : Evidence) :
    confirmed check_1673aa77b109_5 e = true ↔ e.sameCase = true ∧ e.common check_1673aa77b109_5.head = .yes ∧
      (∃ s ∈ check_1673aa77b109_5.items, matched check_1673aa77b109_5 e s = true) ∧
      (requiresAll check_1673aa77b109_5.mode = true → ∀ s ∈ check_1673aa77b109_5.items, accounted check_1673aa77b109_5 e s = true) :=
  confirmed_iff check_1673aa77b109_5 e
set_option maxRecDepth 4096 in
example : tests check_1673aa77b109_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十条（节选）　农村集体经济组织的主要职责是:(一)组织实施由本集体经济组织成员大会或成员代表大会讨论通过的关于农村集体资产管理的决定;(二)制定和执行农村集体资产管理的各项规章制度;(三)监督所属经营单位的经营管理工作,保证农村集体资产保值增值;(四)向本集体经济组织成员大会或成员代表大会提出工作报告;(五)执行本集体经济组织成员大会或成员代表大会赋予的其他职责;(六)法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_1673aa77b109_10 : Rule :=
  ⟨"农村集体经济组织的主要职责是:", .role, ["组织实施由本集体经济组织成员大会或成员代表大会讨论通过的关于农村集体资产管理的决定", "制定和执行农村集体资产管理的各项规章制度", "监督所属经营单位的经营管理工作,保证农村集体资产保值增值", "向本集体经济组织成员大会或成员代表大会提出工作报告", "执行本集体经济组织成员大会或成员代表大会赋予的其他职责", "法律、法规规定的其他职责"]⟩
theorem rule_1673aa77b109_10 (e : Evidence) :
    confirmed check_1673aa77b109_10 e = true ↔ e.sameCase = true ∧ e.common check_1673aa77b109_10.head = .yes ∧
      (∃ s ∈ check_1673aa77b109_10.items, matched check_1673aa77b109_10 e s = true) ∧
      (requiresAll check_1673aa77b109_10.mode = true → ∀ s ∈ check_1673aa77b109_10.items, accounted check_1673aa77b109_10 e s = true) :=
  confirmed_iff check_1673aa77b109_10 e
set_option maxRecDepth 4096 in
example : tests check_1673aa77b109_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十六条（节选）　用水单位符合下列条件,可以向节水行政主管部门申请节约用水奖:(一)管理制度健全,计量准确,用水记录完整,统计资料齐全;(二)全年用水量低于用水计划,单位用水量低于定额。
列举事项的分项归属
-/
def check_4d2331ec7b76_26 : Rule :=
  ⟨"用水单位符合下列条件,可以向节水行政主管部门申请节约用水奖:", .candidate, ["管理制度健全,计量准确,用水记录完整,统计资料齐全", "全年用水量低于用水计划,单位用水量低于定额"]⟩
theorem rule_4d2331ec7b76_26 (e : Evidence) :
    confirmed check_4d2331ec7b76_26 e = true ↔ e.sameCase = true ∧ e.common check_4d2331ec7b76_26.head = .yes ∧
      (∃ s ∈ check_4d2331ec7b76_26.items, matched check_4d2331ec7b76_26 e s = true) ∧
      (requiresAll check_4d2331ec7b76_26.mode = true → ∀ s ∈ check_4d2331ec7b76_26.items, accounted check_4d2331ec7b76_26 e s = true) :=
  confirmed_iff check_4d2331ec7b76_26 e
set_option maxRecDepth 4096 in
example : tests check_4d2331ec7b76_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第九条（节选）　执法责任制工作考核的主要内容：(一)建立和实施执法责任制工作制度的情况；(二)执法责任的落实情况；(三)法律、法规的执行情况；(四)其他应当考核的事项。
列举事项的分项归属
-/
def check_10df6be815cc_9 : Rule :=
  ⟨"执法责任制工作考核的主要内容：", .candidate, ["建立和实施执法责任制工作制度的情况", "执法责任的落实情况", "法律、法规的执行情况", "其他应当考核的事项"]⟩
theorem rule_10df6be815cc_9 (e : Evidence) :
    confirmed check_10df6be815cc_9 e = true ↔ e.sameCase = true ∧ e.common check_10df6be815cc_9.head = .yes ∧
      (∃ s ∈ check_10df6be815cc_9.items, matched check_10df6be815cc_9 e s = true) ∧
      (requiresAll check_10df6be815cc_9.mode = true → ∀ s ∈ check_10df6be815cc_9.items, accounted check_10df6be815cc_9 e s = true) :=
  confirmed_iff check_10df6be815cc_9 e
set_option maxRecDepth 4096 in
example : tests check_10df6be815cc_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第七条（节选）　单位档案机构的主要职责:(一)建立健全档案工作的各项规章制度;(二)统一管理本单位的各种档案,维护档案的完整、准确与安全,开展档案利用工作,按规定向有关档案馆移交档案、资料;(三)对文书部门和业务部门文件材料的收集、立卷、归档工作进行指导;(四)对所属单位的档案工作进行监督与指导。
职责清单中适用项目的记录
-/
def check_51c366a4ef51_7 : Rule :=
  ⟨"单位档案机构的主要职责:", .role, ["建立健全档案工作的各项规章制度", "统一管理本单位的各种档案,维护档案的完整、准确与安全,开展档案利用工作,按规定向有关档案馆移交档案、资料", "对文书部门和业务部门文件材料的收集、立卷、归档工作进行指导", "对所属单位的档案工作进行监督与指导"]⟩
theorem rule_51c366a4ef51_7 (e : Evidence) :
    confirmed check_51c366a4ef51_7 e = true ↔ e.sameCase = true ∧ e.common check_51c366a4ef51_7.head = .yes ∧
      (∃ s ∈ check_51c366a4ef51_7.items, matched check_51c366a4ef51_7 e s = true) ∧
      (requiresAll check_51c366a4ef51_7.mode = true → ∀ s ∈ check_51c366a4ef51_7.items, accounted check_51c366a4ef51_7 e s = true) :=
  confirmed_iff check_51c366a4ef51_7 e
set_option maxRecDepth 4096 in
example : tests check_51c366a4ef51_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第八条（节选）　其主要职责:(一)接收和征集规定范围内的档案、资料;(二)对所存档案、资料进行科学的整理和保管;(三)采取各种方式,开发档案信息资源,为社会提供服务。
职责清单中适用项目的记录
-/
def check_51c366a4ef51_8 : Rule :=
  ⟨"其主要职责:", .role, ["接收和征集规定范围内的档案、资料", "对所存档案、资料进行科学的整理和保管", "采取各种方式,开发档案信息资源,为社会提供服务"]⟩
theorem rule_51c366a4ef51_8 (e : Evidence) :
    confirmed check_51c366a4ef51_8 e = true ↔ e.sameCase = true ∧ e.common check_51c366a4ef51_8.head = .yes ∧
      (∃ s ∈ check_51c366a4ef51_8.items, matched check_51c366a4ef51_8 e s = true) ∧
      (requiresAll check_51c366a4ef51_8.mode = true → ∀ s ∈ check_51c366a4ef51_8.items, accounted check_51c366a4ef51_8 e s = true) :=
  confirmed_iff check_51c366a4ef51_8 e
set_option maxRecDepth 4096 in
example : tests check_51c366a4ef51_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十三条（节选）　海岸带范围内，下列区域划为严格保护区域：（一）自然保护区的核心区、缓冲区，海洋特别保护区的重点保护区、预留区，省级及以上湿地公园的保育区；（二）一级保护林地；（三）具有特殊风貌保护价值的优质沙滩、海滨红礁石集中区域；（四）其他自然形态保持完好、生态功能与资源价值显著、生态脆弱敏感、有特殊保护价值的区域。
列举事项的分项归属
-/
def check_c4af96de9cfd_13 : Rule :=
  ⟨"海岸带范围内，下列区域划为严格保护区域：", .candidate, ["自然保护区的核心区、缓冲区，海洋特别保护区的重点保护区、预留区，省级及以上湿地公园的保育区", "一级保护林地", "具有特殊风貌保护价值的优质沙滩、海滨红礁石集中区域", "其他自然形态保持完好、生态功能与资源价值显著、生态脆弱敏感、有特殊保护价值的区域"]⟩
theorem rule_c4af96de9cfd_13 (e : Evidence) :
    confirmed check_c4af96de9cfd_13 e = true ↔ e.sameCase = true ∧ e.common check_c4af96de9cfd_13.head = .yes ∧
      (∃ s ∈ check_c4af96de9cfd_13.items, matched check_c4af96de9cfd_13 e s = true) ∧
      (requiresAll check_c4af96de9cfd_13.mode = true → ∀ s ∈ check_c4af96de9cfd_13.items, accounted check_c4af96de9cfd_13 e s = true) :=
  confirmed_iff check_c4af96de9cfd_13 e
set_option maxRecDepth 4096 in
example : tests check_c4af96de9cfd_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十四条（节选）　海岸带范围内，下列区域划为限制开发区域：（一）未划入严格保护区域的自然保护区、海洋特别保护区、风景名胜区、湿地公园、森林公园、自然岸线保护范围、旅游度假区、水产种质资源保护区、海水养殖区、传统渔场；（二）历史城区、历史文化街区；（三）其他自然形态保持基本完整、生态功能与资源价值较好、开发利用程度较低的区域。
列举事项的分项归属
-/
def check_c4af96de9cfd_14 : Rule :=
  ⟨"海岸带范围内，下列区域划为限制开发区域：", .candidate, ["未划入严格保护区域的自然保护区、海洋特别保护区、风景名胜区、湿地公园、森林公园、自然岸线保护范围、旅游度假区、水产种质资源保护区、海水养殖区、传统渔场", "历史城区、历史文化街区", "其他自然形态保持基本完整、生态功能与资源价值较好、开发利用程度较低的区域"]⟩
theorem rule_c4af96de9cfd_14 (e : Evidence) :
    confirmed check_c4af96de9cfd_14 e = true ↔ e.sameCase = true ∧ e.common check_c4af96de9cfd_14.head = .yes ∧
      (∃ s ∈ check_c4af96de9cfd_14.items, matched check_c4af96de9cfd_14 e s = true) ∧
      (requiresAll check_c4af96de9cfd_14.mode = true → ∀ s ∈ check_c4af96de9cfd_14.items, accounted check_c4af96de9cfd_14 e s = true) :=
  confirmed_iff check_c4af96de9cfd_14 e
set_option maxRecDepth 4096 in
example : tests check_c4af96de9cfd_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第六条（节选）　本市与胶东经济圈其他设区的市协同推进以下海洋牧场管理工作：（一）编制海洋牧场规划时相互衔接；（二）建立海洋牧场管理信息沟通和重大事件通报制度，实现海洋牧场管理信息共享；（三）建立执法联动响应和协作机制；（四）其他协商确定的合作事项。
列举事项的分项归属
-/
def check_639bd327ba7c_6 : Rule :=
  ⟨"本市与胶东经济圈其他设区的市协同推进以下海洋牧场管理工作：", .candidate, ["编制海洋牧场规划时相互衔接", "建立海洋牧场管理信息沟通和重大事件通报制度，实现海洋牧场管理信息共享", "建立执法联动响应和协作机制", "其他协商确定的合作事项"]⟩
theorem rule_639bd327ba7c_6 (e : Evidence) :
    confirmed check_639bd327ba7c_6 e = true ↔ e.sameCase = true ∧ e.common check_639bd327ba7c_6.head = .yes ∧
      (∃ s ∈ check_639bd327ba7c_6.items, matched check_639bd327ba7c_6 e s = true) ∧
      (requiresAll check_639bd327ba7c_6.mode = true → ∀ s ∈ check_639bd327ba7c_6.items, accounted check_639bd327ba7c_6 e s = true) :=
  confirmed_iff check_639bd327ba7c_6 e
set_option maxRecDepth 4096 in
example : tests check_639bd327ba7c_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第二十九条（节选）　下列事项由业主大会作出决定：（一）制定和修改管理规约、业主大会议事规则；（二）选举业主委员会或者增补、更换业主委员会成员；（三）选聘、续聘、解聘物业服务人；（四）管理和使用房屋专项维修资金；（五）筹集房屋专项维修资金；（六）申请改建、重建建筑物及其附属设施；（七）改变共有部分的用途或者利用共有部分从事经营活动；（八）确定业主委员会成员津贴或者补助的来源、支付标准，确定需要由全体业主公摊费用的收取标准；（九）确定或者变更物业服务事项、服务标准和收费方案；（十）制定共有部分经营收益等共有资金使用与管理办法；（十一）改变或者撤销业主委员会作出的与业主大会决定相抵触的决定；（十二）有关共有和共同管理权利的其他重大物业管理事项。
列举事项的分项归属
-/
def check_8eaa158c8689_29 : Rule :=
  ⟨"下列事项由业主大会作出决定：", .candidate, ["制定和修改管理规约、业主大会议事规则", "选举业主委员会或者增补、更换业主委员会成员", "选聘、续聘、解聘物业服务人", "管理和使用房屋专项维修资金", "筹集房屋专项维修资金", "申请改建、重建建筑物及其附属设施", "改变共有部分的用途或者利用共有部分从事经营活动", "确定业主委员会成员津贴或者补助的来源、支付标准，确定需要由全体业主公摊费用的收取标准", "确定或者变更物业服务事项、服务标准和收费方案", "制定共有部分经营收益等共有资金使用与管理办法", "改变或者撤销业主委员会作出的与业主大会决定相抵触的决定", "有关共有和共同管理权利的其他重大物业管理事项"]⟩
theorem rule_8eaa158c8689_29 (e : Evidence) :
    confirmed check_8eaa158c8689_29 e = true ↔ e.sameCase = true ∧ e.common check_8eaa158c8689_29.head = .yes ∧
      (∃ s ∈ check_8eaa158c8689_29.items, matched check_8eaa158c8689_29 e s = true) ∧
      (requiresAll check_8eaa158c8689_29.mode = true → ∀ s ∈ check_8eaa158c8689_29.items, accounted check_8eaa158c8689_29 e s = true) :=
  confirmed_iff check_8eaa158c8689_29 e
set_option maxRecDepth 4096 in
example : tests check_8eaa158c8689_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
