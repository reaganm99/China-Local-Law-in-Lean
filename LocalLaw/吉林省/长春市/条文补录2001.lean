import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第五条（节选）　本市设立人才工作领导机构，履行下列职能：（一）统筹协调人才发展工作中的重大问题；（二）组织制定并指导落实中长期人才发展规划、重大人才发展政策；（三）部署年度人才发展工作；（四）组织实施重大人才工程，协调推进重点人才工作；（五）督促检查人才发展重点工作；（六）决定有关人才发展工作的其他重要事项。
清单职责适用
-/
def check_fd0676113048_5 : Rule := ⟨.responsibility, "本市设立人才工作领导机构，履行下列职能：", ["统筹协调人才发展工作中的重大问题", "组织制定并指导落实中长期人才发展规划、重大人才发展政策", "部署年度人才发展工作", "组织实施重大人才工程，协调推进重点人才工作", "督促检查人才发展重点工作", "决定有关人才发展工作的其他重要事项"]⟩
theorem rule_fd0676113048_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_fd0676113048_5.items[k]? = some s) (a : eligible e s) :
    review check_fd0676113048_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_fd0676113048_5 e k s h a
example : tests check_fd0676113048_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第九条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，应当进行下列准备工作：（一）提出会议议程草案；（二）对代表资格进行审查，确认新选出代表的代表资格；（三）提出会议主席团和秘书长名单草案；（四）决定列席会议人员名单；（五）组织代表进行视察、调研、培训等活动；（六）会议的其他准备事项。
清单义务适用
-/
def check_ba56b5dabdff_9 : Rule := ⟨.duty, "市人民代表大会常务委员会在市人民代表大会会议举行前，应当进行下列准备工作：", ["提出会议议程草案", "对代表资格进行审查，确认新选出代表的代表资格", "提出会议主席团和秘书长名单草案", "决定列席会议人员名单", "组织代表进行视察、调研、培训等活动", "会议的其他准备事项"]⟩
theorem rule_ba56b5dabdff_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_ba56b5dabdff_9.items[k]? = some s) (a : eligible e s) :
    review check_ba56b5dabdff_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ba56b5dabdff_9 e k s h a
example : tests check_ba56b5dabdff_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第四条（节选）　农业技术推广应当遵循以下原则：（一）有利于农业的发展；（二）尊重农业劳动者的意愿；（三）因地制宜，经过试验、示范；（四）国家、农村集体经济组织扶持；（五）引进和创新相结合；（六）实行农业技术推广机构、科研单位、有关院校和群众性科技组织、科技人员、农业劳动者相结合；（七）经济效益、社会效益和生态效益相结合。
清单义务适用
-/
def check_f2cfa542b52f_4 : Rule := ⟨.duty, "农业技术推广应当遵循以下原则：", ["有利于农业的发展", "尊重农业劳动者的意愿", "因地制宜，经过试验、示范", "国家、农村集体经济组织扶持", "引进和创新相结合", "实行农业技术推广机构、科研单位、有关院校和群众性科技组织、科技人员、农业劳动者相结合", "经济效益、社会效益和生态效益相结合"]⟩
theorem rule_f2cfa542b52f_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_f2cfa542b52f_4.items[k]? = some s) (a : eligible e s) :
    review check_f2cfa542b52f_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f2cfa542b52f_4 e k s h a
example : tests check_f2cfa542b52f_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十五条（节选）　任何单位和个人不得实施下列影响村容村貌的行为：（一）随处便溺、随意抛弃杂物、随意堆放畜禽粪便；（二）随处张贴和喷涂广告；（三）在村屯内违规堆放柴草垛、杂物堆；（四）违规停放车辆、农用机械；（五）违规搭建生产生活用房和畜禽养殖棚圈；（六）侵占、损毁公共绿地、广场、道路及其配套设施；（七）其他影响村容村貌的行为。
清单禁止适用
-/
def check_b66879de6dcf_45 : Rule := ⟨.prohibition, "任何单位和个人不得实施下列影响村容村貌的行为：", ["随处便溺、随意抛弃杂物、随意堆放畜禽粪便", "随处张贴和喷涂广告", "在村屯内违规堆放柴草垛、杂物堆", "违规停放车辆、农用机械", "违规搭建生产生活用房和畜禽养殖棚圈", "侵占、损毁公共绿地、广场、道路及其配套设施", "其他影响村容村貌的行为"]⟩
theorem rule_b66879de6dcf_45 (e : Evidence) (k : Nat) (s : String)
    (h : check_b66879de6dcf_45.items[k]? = some s) (a : eligible e s) :
    review check_b66879de6dcf_45 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_b66879de6dcf_45 e k s h a
example : tests check_b66879de6dcf_45 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十五条（节选）　历史文化名城、历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段的保护责任主体应当履行下列保护责任：（一）保持保护范围内建（构）筑物的传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境；（二）开展日常巡查，发现危害保护对象行为及时制止，依法处理或者告知有关主管部门；（三）协助有关部门确保消防、防灾等公共设施、设备的正常使用；（四）法律、法规规定的其他要求。
清单义务适用
-/
def check_f7ea3c4dc2b8_25 : Rule := ⟨.duty, "历史文化名城、历史文化名镇、历史文化名村、传统村落、历史文化街区、历史地段的保护责任主体应当履行下列保护责任：", ["保持保护范围内建（构）筑物的传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境", "开展日常巡查，发现危害保护对象行为及时制止，依法处理或者告知有关主管部门", "协助有关部门确保消防、防灾等公共设施、设备的正常使用", "法律、法规规定的其他要求"]⟩
theorem rule_f7ea3c4dc2b8_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_f7ea3c4dc2b8_25.items[k]? = some s) (a : eligible e s) :
    review check_f7ea3c4dc2b8_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f7ea3c4dc2b8_25 e k s h a
example : tests check_f7ea3c4dc2b8_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十七条（节选）　书写地名标志，应当遵守下列规范：（一）使用国家确定的规范汉字，不得使用自造字、异体字和繁体字；（二）用汉字译写少数民族语地名和外国地名，应当执行国家规定的译写规则；（三）用汉语拼音字母拼写地名，应当执行《中国地名汉语拼音字母拼写规则》。
清单义务适用
-/
def check_9a81fb0719e0_17 : Rule := ⟨.duty, "书写地名标志，应当遵守下列规范：", ["使用国家确定的规范汉字，不得使用自造字、异体字和繁体字", "用汉字译写少数民族语地名和外国地名，应当执行国家规定的译写规则", "用汉语拼音字母拼写地名，应当执行《中国地名汉语拼音字母拼写规则》"]⟩
theorem rule_9a81fb0719e0_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_9a81fb0719e0_17.items[k]? = some s) (a : eligible e s) :
    review check_9a81fb0719e0_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9a81fb0719e0_17 e k s h a
example : tests check_9a81fb0719e0_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十七条（节选）　民政部门应当做好下列地名服务工作：（一）编纂本行政区域的标准地名出版物；（二）按照有关技术标准和规范建立地名数据库，定期组织地名普查、补查，及时更新数据库信息，保证地名资料准确、完整；（三）会同有关部门组织开发地名公共产品，向社会提供标准地名信息、地名查询等公共服务；（四）与有关部门建立协调机制，实现地名资源共享。
清单义务适用
-/
def check_9a81fb0719e0_27 : Rule := ⟨.duty, "民政部门应当做好下列地名服务工作：", ["编纂本行政区域的标准地名出版物", "按照有关技术标准和规范建立地名数据库，定期组织地名普查、补查，及时更新数据库信息，保证地名资料准确、完整", "会同有关部门组织开发地名公共产品，向社会提供标准地名信息、地名查询等公共服务", "与有关部门建立协调机制，实现地名资源共享"]⟩
theorem rule_9a81fb0719e0_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_9a81fb0719e0_27.items[k]? = some s) (a : eligible e s) :
    review check_9a81fb0719e0_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9a81fb0719e0_27 e k s h a
example : tests check_9a81fb0719e0_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第四条（节选）　社区治理应当坚持以下原则：（一）坚持党的领导，固本强基；（二）坚持以人为本，服务居民；（三）坚持改革创新，依法治理；（四）坚持城乡统筹，协调发展；（五）坚持因地制宜，突出特色。
清单义务适用
-/
def check_913c11d90d70_4 : Rule := ⟨.duty, "社区治理应当坚持以下原则：", ["坚持党的领导，固本强基", "坚持以人为本，服务居民", "坚持改革创新，依法治理", "坚持城乡统筹，协调发展", "坚持因地制宜，突出特色"]⟩
theorem rule_913c11d90d70_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_913c11d90d70_4.items[k]? = some s) (a : eligible e s) :
    review check_913c11d90d70_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_913c11d90d70_4 e k s h a
example : tests check_913c11d90d70_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601692e8517d5
原文节选
第三十五条（节选）　城市社区网格长承担下列工作：（一）依法采集基础信息，准确掌握辖区内人口结构、居民需求、矛盾纠纷、安全隐患、舆情动态等情况；（二）及时收集环境卫生、物业服务、文娱生活等意见，做好居民与社区之间的信息沟通、情况通报；（三）向居民群众宣传党的路线方针政策，引导群众自觉学法、守法、用法；（四）引导建立楼栋、小区文明公约，强化居民自治自律意识；（五）主动、及时调解邻里纠纷；（六）了解辖区居民需求，配合社区做好与居民利益有关的公共卫生、计划生育、优抚救济、调查统计等工作；（七）带头参加社区组织开展的精神文明、志愿者队伍、社区服务等活动，积极组织辖区居民参加社区组织的各项服务活动；（八）协助所在社区查找工作中存在的问题，提出合理意见建议；（九）对业主委员会、物业服务企业履职情况进行跟踪监督，及时发现问题矛盾，上报社区和相关职能部门；（十）社区安排的其他工作。
清单职责适用
-/
def check_913c11d90d70_35 : Rule := ⟨.responsibility, "城市社区网格长承担下列工作：", ["依法采集基础信息，准确掌握辖区内人口结构、居民需求、矛盾纠纷、安全隐患、舆情动态等情况", "及时收集环境卫生、物业服务、文娱生活等意见，做好居民与社区之间的信息沟通、情况通报", "向居民群众宣传党的路线方针政策，引导群众自觉学法、守法、用法", "引导建立楼栋、小区文明公约，强化居民自治自律意识", "主动、及时调解邻里纠纷", "了解辖区居民需求，配合社区做好与居民利益有关的公共卫生、计划生育、优抚救济、调查统计等工作", "带头参加社区组织开展的精神文明、志愿者队伍、社区服务等活动，积极组织辖区居民参加社区组织的各项服务活动", "协助所在社区查找工作中存在的问题，提出合理意见建议", "对业主委员会、物业服务企业履职情况进行跟踪监督，及时发现问题矛盾，上报社区和相关职能部门", "社区安排的其他工作"]⟩
theorem rule_913c11d90d70_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_913c11d90d70_35.items[k]? = some s) (a : eligible e s) :
    review check_913c11d90d70_35 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_913c11d90d70_35 e k s h a
example : tests check_913c11d90d70_35 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第十九条（节选）　新建建筑配套的供热设施的设计应当达到下列要求：（一）与供热面积相适应；（二）符合国家、省和本市制定的建筑节能要求和供热系统节能标准；（三）实行分户控制。
清单义务适用
-/
def check_50454684dd2d_19 : Rule := ⟨.duty, "新建建筑配套的供热设施的设计应当达到下列要求：", ["与供热面积相适应", "符合国家、省和本市制定的建筑节能要求和供热系统节能标准", "实行分户控制"]⟩
theorem rule_50454684dd2d_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_50454684dd2d_19.items[k]? = some s) (a : eligible e s) :
    review check_50454684dd2d_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_50454684dd2d_19 e k s h a
example : tests check_50454684dd2d_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第十五条（节选）　申请客运经营许可应当符合下列条件并提交相应材料：（一）依法登记的企业法人；（二）有符合所在地人民政府要求的运营资金、运营车辆和场站设施；（三）有相应的经营管理人员、驾驶员、调度员和其他从业人员；（四）有健全的客运服务、安全管理等方面的运营管理制度；（五）有合理、可行的经营方案。
清单义务适用
-/
def check_73c706626289_15 : Rule := ⟨.duty, "申请客运经营许可应当符合下列条件并提交相应材料：", ["依法登记的企业法人", "有符合所在地人民政府要求的运营资金、运营车辆和场站设施", "有相应的经营管理人员、驾驶员、调度员和其他从业人员", "有健全的客运服务、安全管理等方面的运营管理制度", "有合理、可行的经营方案"]⟩
theorem rule_73c706626289_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_73c706626289_15.items[k]? = some s) (a : eligible e s) :
    review check_73c706626289_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_73c706626289_15 e k s h a
example : tests check_73c706626289_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第十六条（节选）　转让合同订立后，办理房地产转让手续应当向房地产交易机构提交下列材料：（一）房屋权属证明或者不动产权证书；（二）当事人法定身份证明；（三）转让合同或者其他证明房地产权属发生转移的材料。
清单义务适用
-/
def check_264a0976f5e9_16 : Rule := ⟨.duty, "转让合同订立后，办理房地产转让手续应当向房地产交易机构提交下列材料：", ["房屋权属证明或者不动产权证书", "当事人法定身份证明", "转让合同或者其他证明房地产权属发生转移的材料"]⟩
theorem rule_264a0976f5e9_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_264a0976f5e9_16.items[k]? = some s) (a : eligible e s) :
    review check_264a0976f5e9_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_264a0976f5e9_16 e k s h a
example : tests check_264a0976f5e9_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十四条（节选）　抵押合同订立后，办理房地产抵押手续应当向房地产交易机构提交下列材料：（一）不动产权证书或者经登记备案的商品房买卖合同；（二）当事人法定身份证明；（三）主合同和房地产抵押合同；（四）抵押人有权设定抵押的证明文件与材料。
清单义务适用
-/
def check_264a0976f5e9_34 : Rule := ⟨.duty, "抵押合同订立后，办理房地产抵押手续应当向房地产交易机构提交下列材料：", ["不动产权证书或者经登记备案的商品房买卖合同", "当事人法定身份证明", "主合同和房地产抵押合同", "抵押人有权设定抵押的证明文件与材料"]⟩
theorem rule_264a0976f5e9_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_264a0976f5e9_34.items[k]? = some s) (a : eligible e s) :
    review check_264a0976f5e9_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_264a0976f5e9_34 e k s h a
example : tests check_264a0976f5e9_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十四条（节选）　城市道路、桥梁的管理，应当达到下列要求：（一）路面平坦、完好，出现坑凹、碎裂、隆起、溢水、塌方等情况及时修复；（二）各类管线的检查井、阀门井、下水井等设施缺损的及时补缺或者修复；（三）依附于城市道路和桥梁设置的线杆、护栏、箱柜等设施设备，符合国家标准和城市管理的有关规定；（四）城市道路挖掘施工现场设置围挡、警示标志和照明，竣工后按照要求恢复原状。
清单义务适用
-/
def check_0b4d06f02c98_14 : Rule := ⟨.duty, "城市道路、桥梁的管理，应当达到下列要求：", ["路面平坦、完好，出现坑凹、碎裂、隆起、溢水、塌方等情况及时修复", "各类管线的检查井、阀门井、下水井等设施缺损的及时补缺或者修复", "依附于城市道路和桥梁设置的线杆、护栏、箱柜等设施设备，符合国家标准和城市管理的有关规定", "城市道路挖掘施工现场设置围挡、警示标志和照明，竣工后按照要求恢复原状"]⟩
theorem rule_0b4d06f02c98_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_14.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_14 e k s h a
example : tests check_0b4d06f02c98_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十五条（节选）　城市公共排水管理，应当达到下列要求：（一）排水管道通畅，井盖、沟渠整洁完好；（二）排水泵站设备完好，排放正常；（三）排水管道定期疏通维护，雨后渍水与污泥及时排除；（四）新建城市排水设施实行雨水、污水分流。
清单义务适用
-/
def check_0b4d06f02c98_15 : Rule := ⟨.duty, "城市公共排水管理，应当达到下列要求：", ["排水管道通畅，井盖、沟渠整洁完好", "排水泵站设备完好，排放正常", "排水管道定期疏通维护，雨后渍水与污泥及时排除", "新建城市排水设施实行雨水、污水分流"]⟩
theorem rule_0b4d06f02c98_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_15.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_15 e k s h a
example : tests check_0b4d06f02c98_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十三条（节选）　在临时设摊经营区域内经营，应当达到下列要求：（一）按照规定的地点、范围、时间经营；（二）经营设施和卫生设施齐全，设施整洁完好、摆放有序；（三）及时处理废弃物和污水，保持地面清洁；（四）不使用音响器材招揽生意。
清单义务适用
-/
def check_0b4d06f02c98_23 : Rule := ⟨.duty, "在临时设摊经营区域内经营，应当达到下列要求：", ["按照规定的地点、范围、时间经营", "经营设施和卫生设施齐全，设施整洁完好、摆放有序", "及时处理废弃物和污水，保持地面清洁", "不使用音响器材招揽生意"]⟩
theorem rule_0b4d06f02c98_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_23.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_23 e k s h a
example : tests check_0b4d06f02c98_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十五条（节选）　工地施工现场管理，应当达到下列要求：（一）进出口道路硬化，围挡、防护网、照明等设施设置规范；（二）按照规定设置围挡，并与周边环境相协调，施工结束后及时拆除围挡；（三）定期洒水除尘，裸露泥土按照规定使用防尘网（布）覆盖或者简易植物绿化覆盖；（四）出入口应按规定设置水冲设施，车辆驶出时应进行冲洗保洁，避免甩泥带土；（五）建筑垃圾运输车辆按照规定的时间、路线运输，密闭无遗撒。
清单义务适用
-/
def check_0b4d06f02c98_25 : Rule := ⟨.duty, "工地施工现场管理，应当达到下列要求：", ["进出口道路硬化，围挡、防护网、照明等设施设置规范", "按照规定设置围挡，并与周边环境相协调，施工结束后及时拆除围挡", "定期洒水除尘，裸露泥土按照规定使用防尘网（布）覆盖或者简易植物绿化覆盖", "出入口应按规定设置水冲设施，车辆驶出时应进行冲洗保洁，避免甩泥带土", "建筑垃圾运输车辆按照规定的时间、路线运输，密闭无遗撒"]⟩
theorem rule_0b4d06f02c98_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_25.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_25 e k s h a
example : tests check_0b4d06f02c98_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十六条（节选）　环境卫生管理，应当达到下列要求：（一）公共场所和居民区按照规定配备保洁人员及设备，定时清扫、保洁，达到环境卫生质量标准；（二）果皮箱、公厕、垃圾转运站等环卫设施选址和设置应符合有关规划要求；（三）生活垃圾按照规定分类投放、收集、运输、处置；（四）公厕保持整洁，设施完好，按时开放；（五）建筑垃圾按照规定运输，并倾倒至指定消纳场所；（六）市政公用设施维护、园林绿化养护等作业，时间安排科学、合理，作业现场及时清理。
清单义务适用
-/
def check_0b4d06f02c98_26 : Rule := ⟨.duty, "环境卫生管理，应当达到下列要求：", ["公共场所和居民区按照规定配备保洁人员及设备，定时清扫、保洁，达到环境卫生质量标准", "果皮箱、公厕、垃圾转运站等环卫设施选址和设置应符合有关规划要求", "生活垃圾按照规定分类投放、收集、运输、处置", "公厕保持整洁，设施完好，按时开放", "建筑垃圾按照规定运输，并倾倒至指定消纳场所", "市政公用设施维护、园林绿化养护等作业，时间安排科学、合理，作业现场及时清理"]⟩
theorem rule_0b4d06f02c98_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_26.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_26 e k s h a
example : tests check_0b4d06f02c98_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十条（节选）　车站、机场等城市窗口区域的管理，应当达到下列要求：（一）路面整洁，无占道经营和店外经营；（二）公共交通便捷，公共设施齐全、完好，公共信息标志设置规范、醒目；（三）经营服务秩序良好，无违法营运、争抢客源、强买强卖、拒载乘客等现象。
清单义务适用
-/
def check_0b4d06f02c98_30 : Rule := ⟨.duty, "车站、机场等城市窗口区域的管理，应当达到下列要求：", ["路面整洁，无占道经营和店外经营", "公共交通便捷，公共设施齐全、完好，公共信息标志设置规范、醒目", "经营服务秩序良好，无违法营运、争抢客源、强买强卖、拒载乘客等现象"]⟩
theorem rule_0b4d06f02c98_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_30.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_30 e k s h a
example : tests check_0b4d06f02c98_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十四条（节选）　城市水域管理，应当达到下列要求：（一）水域水系控制线、绿化用地、外围控制范围明确并按照规定形成绿化带；（二）水域水系控制线内，无乱占、乱采、乱堆、乱建行为，保持河湖干净、整洁；（三）水面保持清洁，及时清除垃圾、粪便、油污、动物尸体等漂浮物；（四）岸坡、堤坝保持整洁完好。
清单义务适用
-/
def check_0b4d06f02c98_34 : Rule := ⟨.duty, "城市水域管理，应当达到下列要求：", ["水域水系控制线、绿化用地、外围控制范围明确并按照规定形成绿化带", "水域水系控制线内，无乱占、乱采、乱堆、乱建行为，保持河湖干净、整洁", "水面保持清洁，及时清除垃圾、粪便、油污、动物尸体等漂浮物", "岸坡、堤坝保持整洁完好"]⟩
theorem rule_0b4d06f02c98_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_0b4d06f02c98_34.items[k]? = some s) (a : eligible e s) :
    review check_0b4d06f02c98_34 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0b4d06f02c98_34 e k s h a
example : tests check_0b4d06f02c98_34 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第二十四条（节选）　生产经营单位从业人员应当符合下列安全生产要求：（一）培训合格后上岗作业，特种作业人员应当持证上岗；（二）签订个人岗位安全承诺书并持有岗位安全风险提示卡；（三）正确佩戴和使用个人劳动防护用品；（四）发现事故隐患或者其他不安全因素立即向现场安全生产管理人员或者本单位负责人报告；（五）发生生产安全事故时及时报告，依法采取应急处理措施，紧急撤离时服从现场统一指挥；（六）熟知安全警示标志；（七）法律、法规规定的其他安全生产要求。
清单义务适用
-/
def check_df78ac8642fc_24 : Rule := ⟨.duty, "生产经营单位从业人员应当符合下列安全生产要求：", ["培训合格后上岗作业，特种作业人员应当持证上岗", "签订个人岗位安全承诺书并持有岗位安全风险提示卡", "正确佩戴和使用个人劳动防护用品", "发现事故隐患或者其他不安全因素立即向现场安全生产管理人员或者本单位负责人报告", "发生生产安全事故时及时报告，依法采取应急处理措施，紧急撤离时服从现场统一指挥", "熟知安全警示标志", "法律、法规规定的其他安全生产要求"]⟩
theorem rule_df78ac8642fc_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_df78ac8642fc_24.items[k]? = some s) (a : eligible e s) :
    review check_df78ac8642fc_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_df78ac8642fc_24 e k s h a
example : tests check_df78ac8642fc_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4445c7e1a
原文节选
第十四条（节选）　责任区应当达到下列要求：（一）保持市容整洁，无擅自搭建、加工、经营、堆放、张贴、涂写、刻画、悬挂等行为；（二）保持环境卫生整洁，无垃圾、无粪便、无污水、无污迹，并按照规定清除冰雪；（三）保持市政、公用、园林、环境卫生设施的整洁完好。
清单义务适用
-/
def check_19bd959a2791_14 : Rule := ⟨.duty, "责任区应当达到下列要求：", ["保持市容整洁，无擅自搭建、加工、经营、堆放、张贴、涂写、刻画、悬挂等行为", "保持环境卫生整洁，无垃圾、无粪便、无污水、无污迹，并按照规定清除冰雪", "保持市政、公用、园林、环境卫生设施的整洁完好"]⟩
theorem rule_19bd959a2791_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_19bd959a2791_14.items[k]? = some s) (a : eligible e s) :
    review check_19bd959a2791_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_19bd959a2791_14 e k s h a
example : tests check_19bd959a2791_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第四十条（节选）　申请抵押权变更登记，应当提交下列材料：（一）申请书；（二）申请人身份证明；（三）房屋他项权证书；（四）抵押人与抵押权人变更抵押权的书面协议；（五）其他必要材料。
清单义务适用
-/
def check_d00e61dcbfa1_40 : Rule := ⟨.duty, "申请抵押权变更登记，应当提交下列材料：", ["申请书", "申请人身份证明", "房屋他项权证书", "抵押人与抵押权人变更抵押权的书面协议", "其他必要材料"]⟩
theorem rule_d00e61dcbfa1_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_d00e61dcbfa1_40.items[k]? = some s) (a : eligible e s) :
    review check_d00e61dcbfa1_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d00e61dcbfa1_40 e k s h a
example : tests check_d00e61dcbfa1_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文节选
第四十条（节选）　市、县（市）区城市管理主管部门应当履行下列生活垃圾分类监督管理职责：（一）制定相关生活垃圾分类管理制度；（二）对生活垃圾分类收集、运输、处置单位的作业水平、服务质量、安全生产等情况进行监督检查和考核，并及时向社会公开检查情况；（三）紧急情况下对生活垃圾分类收集、运输、处置单位进行应急管理和调度；（四）按年度对生活垃圾分类收集、运输、处置单位进行绩效考核；（五）法律、法规规定的其他监督管理职责。
清单义务适用
-/
def check_37a5d2476fb6_40 : Rule := ⟨.duty, "市、县（市）区城市管理主管部门应当履行下列生活垃圾分类监督管理职责：", ["制定相关生活垃圾分类管理制度", "对生活垃圾分类收集、运输、处置单位的作业水平、服务质量、安全生产等情况进行监督检查和考核，并及时向社会公开检查情况", "紧急情况下对生活垃圾分类收集、运输、处置单位进行应急管理和调度", "按年度对生活垃圾分类收集、运输、处置单位进行绩效考核", "法律、法规规定的其他监督管理职责"]⟩
theorem rule_37a5d2476fb6_40 (e : Evidence) (k : Nat) (s : String)
    (h : check_37a5d2476fb6_40.items[k]? = some s) (a : eligible e s) :
    review check_37a5d2476fb6_40 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_37a5d2476fb6_40 e k s h a
example : tests check_37a5d2476fb6_40 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十四条（节选）　电梯检验、检测机构及从业人员不得从事下列活动：（一）从事电梯生产、经营；（二）以检验、检测机构名义推荐、监制、监销电梯，或者推荐电梯生产、维护保养单位；（三）利用检验、检测工作故意刁难电梯生产、使用管理单位。
清单禁止适用
-/
def check_e17ad2032e30_34 : Rule := ⟨.prohibition, "电梯检验、检测机构及从业人员不得从事下列活动：", ["从事电梯生产、经营", "以检验、检测机构名义推荐、监制、监销电梯，或者推荐电梯生产、维护保养单位", "利用检验、检测工作故意刁难电梯生产、使用管理单位"]⟩
theorem rule_e17ad2032e30_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_e17ad2032e30_34.items[k]? = some s) (a : eligible e s) :
    review check_e17ad2032e30_34 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_e17ad2032e30_34 e k s h a
example : tests check_e17ad2032e30_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第八条（节选）　能源利用状况报告应当包含下列内容：（一）能源购入与消费情况；（二）单位产值能耗、单位产品能耗；（三）主要设备能耗与能源利用效率；（四）节能效益分析与节能措施；（五）其他用能情况。
清单义务适用
-/
def check_a3affde58831_8 : Rule := ⟨.duty, "能源利用状况报告应当包含下列内容：", ["能源购入与消费情况", "单位产值能耗、单位产品能耗", "主要设备能耗与能源利用效率", "节能效益分析与节能措施", "其他用能情况"]⟩
theorem rule_a3affde58831_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_a3affde58831_8.items[k]? = some s) (a : eligible e s) :
    review check_a3affde58831_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a3affde58831_8 e k s h a
example : tests check_a3affde58831_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第八条（节选）　汽开区管委会行使下列职权：（一）依据国家法律、法规和有关规定，制定汽开区的实施办法；（二）编制并组织实施汽开区经济与社会发展规划和年度计划；（三）依法实施国有土地上房屋征收与补偿工作；（四）依法审批、核准、管理投资项目；（五）负责财政管理，行使一级财政管理权和独立国库管理权；（六）行使建设项目规划实施监督检查权；（七）负责建筑业管理，审批建设工程许可事项，规划、建设和管理基础设施和公共设施；（八）负责生态建设和环境保护工作；（九）按照国家有关规定管理进出口业务、对外经济合作，办理涉外事务；（十）负责科技、教育、文化、体育、卫生和计划生育、社会保障、安全生产、农村经济和社会事务管理等工作；（十一）协调驻汽开区内的派出机构或者分支机构的工作；（十二）国家、省、市人民政府授予的其他职权。
清单职权适用
-/
def check_9a4f77c01dfc_8 : Rule := ⟨.power, "汽开区管委会行使下列职权：", ["依据国家法律、法规和有关规定，制定汽开区的实施办法", "编制并组织实施汽开区经济与社会发展规划和年度计划", "依法实施国有土地上房屋征收与补偿工作", "依法审批、核准、管理投资项目", "负责财政管理，行使一级财政管理权和独立国库管理权", "行使建设项目规划实施监督检查权", "负责建筑业管理，审批建设工程许可事项，规划、建设和管理基础设施和公共设施", "负责生态建设和环境保护工作", "按照国家有关规定管理进出口业务、对外经济合作，办理涉外事务", "负责科技、教育、文化、体育、卫生和计划生育、社会保障、安全生产、农村经济和社会事务管理等工作", "协调驻汽开区内的派出机构或者分支机构的工作", "国家、省、市人民政府授予的其他职权"]⟩
theorem rule_9a4f77c01dfc_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_9a4f77c01dfc_8.items[k]? = some s) (a : eligible e s) :
    review check_9a4f77c01dfc_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_9a4f77c01dfc_8 e k s h a
example : tests check_9a4f77c01dfc_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第五条（节选）　度假区管委会依法行使下列职权：（一）依据法律、法规和有关规定，制定度假区管理的各项实施办法；（二）编制度假区经济、社会发展规划和年度实施计划以及度假区总体规划、土地利用规划、生态环境保护等专项规划，经批准后组织实施；（三）负责度假区内自然资源的保护、开发与管理；（四）依照权限审批、管理度假区内的各类投资项目；（五）受委托组织实施度假区内集体土地的征收、征用和国有土地上房屋征收等工作，行使一级土地整理开发和土地收储职能；（六）负责度假区财政管理，行使一级财政管理权和独立国库管理权；（七）负责度假区内基础设施和公共设施的建设和管理；（八）负责度假区内农业、林业、水利以及教育、科技、文化、体育、卫生和计生、民政等经济社会管理工作；（九）协调有关部门在度假区内的分支机构的工作；（十）国家和省、市人民政府赋予的其他职权。
清单职权适用
-/
def check_1be11c7ab170_5 : Rule := ⟨.power, "度假区管委会依法行使下列职权：", ["依据法律、法规和有关规定，制定度假区管理的各项实施办法", "编制度假区经济、社会发展规划和年度实施计划以及度假区总体规划、土地利用规划、生态环境保护等专项规划，经批准后组织实施", "负责度假区内自然资源的保护、开发与管理", "依照权限审批、管理度假区内的各类投资项目", "受委托组织实施度假区内集体土地的征收、征用和国有土地上房屋征收等工作，行使一级土地整理开发和土地收储职能", "负责度假区财政管理，行使一级财政管理权和独立国库管理权", "负责度假区内基础设施和公共设施的建设和管理", "负责度假区内农业、林业、水利以及教育、科技、文化、体育、卫生和计生、民政等经济社会管理工作", "协调有关部门在度假区内的分支机构的工作", "国家和省、市人民政府赋予的其他职权"]⟩
theorem rule_1be11c7ab170_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_1be11c7ab170_5.items[k]? = some s) (a : eligible e s) :
    review check_1be11c7ab170_5 e (k+1) = resolve .power (e.acted s) :=
  applicable check_1be11c7ab170_5 e k s h a
example : tests check_1be11c7ab170_5 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第九条（节选）　高新区管委会行使下列职权：（一）贯彻实施有关法律、法规和政策；（二）制定并组织实施高新区经济和社会发展中长期规划及年度计划；（三）审核进入高新区的企业或者项目；（四）负责高新区的财政管理，并按市人民政府授权负责国有资产管理；（五）负责高新区内基本建设项目和用地（包括用地位置和面积）的初审；（六）负责高新区招商引资、人才引进，建立高新区服务体系；（七）负责高新区对外经济技术交流工作，组织高新技术的信息发布和交流；（八）协助有关部门管理设在高新区分支机构的工作；（九）负责高新区内社会事业的管理和服务；（十）省、市人民政府授予的其他职权。
清单职权适用
-/
def check_4604e8b75234_9 : Rule := ⟨.power, "高新区管委会行使下列职权：", ["贯彻实施有关法律、法规和政策", "制定并组织实施高新区经济和社会发展中长期规划及年度计划", "审核进入高新区的企业或者项目", "负责高新区的财政管理，并按市人民政府授权负责国有资产管理", "负责高新区内基本建设项目和用地（包括用地位置和面积）的初审", "负责高新区招商引资、人才引进，建立高新区服务体系", "负责高新区对外经济技术交流工作，组织高新技术的信息发布和交流", "协助有关部门管理设在高新区分支机构的工作", "负责高新区内社会事业的管理和服务", "省、市人民政府授予的其他职权"]⟩
theorem rule_4604e8b75234_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_4604e8b75234_9.items[k]? = some s) (a : eligible e s) :
    review check_4604e8b75234_9 e (k+1) = resolve .power (e.acted s) :=
  applicable check_4604e8b75234_9 e k s h a
example : tests check_4604e8b75234_9 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
