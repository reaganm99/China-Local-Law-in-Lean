import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第九条（节选）　禁止任何人进入保护区的核心区。
直接禁止行为
-/
def check_812a4f9f750c_9 : Rule := ⟨.direct, "", "", "任何人进入保护区的核心区"⟩
theorem rule_812a4f9f750c_9 (e : Evidence) :
    review check_812a4f9f750c_9 e = .conflict ↔ conflictFacts check_812a4f9f750c_9 e :=
  conflict_iff check_812a4f9f750c_9 e
example : tests check_812a4f9f750c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十条（节选）　禁止在保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_812a4f9f750c_10 : Rule := ⟨.direct, "", "", "在保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_812a4f9f750c_10 (e : Evidence) :
    review check_812a4f9f750c_10 e = .conflict ↔ conflictFacts check_812a4f9f750c_10 e :=
  conflict_iff check_812a4f9f750c_10 e
example : tests check_812a4f9f750c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十一条（节选）　保护区内及周围的居民、单位，不得建设损害保护区环境质量和破坏自然环境、自然资源的工程项目。
直接禁止行为
-/
def check_812a4f9f750c_11 : Rule := ⟨.direct, "保护区内及周围的居民、单位，", "", "建设损害保护区环境质量和破坏自然环境、自然资源的工程项目"⟩
theorem rule_812a4f9f750c_11 (e : Evidence) :
    review check_812a4f9f750c_11 e = .conflict ↔ conflictFacts check_812a4f9f750c_11 e :=
  conflict_iff check_812a4f9f750c_11 e
example : tests check_812a4f9f750c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第十条（节选）　禁止在保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_a52e78b2d8da_10 : Rule := ⟨.direct, "", "", "在保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_a52e78b2d8da_10 (e : Evidence) :
    review check_a52e78b2d8da_10 e = .conflict ↔ conflictFacts check_a52e78b2d8da_10 e :=
  conflict_iff check_a52e78b2d8da_10 e
example : tests check_a52e78b2d8da_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第四十五条（节选）　二十年内不得申报政府专利资助、奖励。
直接禁止行为
-/
def check_8ba98cc32898_45 : Rule := ⟨.direct, "二十年内", "", "申报政府专利资助、奖励"⟩
theorem rule_8ba98cc32898_45 (e : Evidence) :
    review check_8ba98cc32898_45 e = .conflict ↔ conflictFacts check_8ba98cc32898_45 e :=
  conflict_iff check_8ba98cc32898_45 e
example : tests check_8ba98cc32898_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二十七条（节选）　乡镇人民代表大会主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_337714c0de42_27 : Rule := ⟨.direct, "乡镇人民代表大会主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_337714c0de42_27 (e : Evidence) :
    review check_337714c0de42_27 e = .conflict ↔ conflictFacts check_337714c0de42_27 e :=
  conflict_iff check_337714c0de42_27 e
example : tests check_337714c0de42_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十四条（节选）　无正当理由，有关单位不得拒绝接受移送案件。
直接禁止行为
-/
def check_d04c90d55be5_34 : Rule := ⟨.direct, "无正当理由，有关单位", "", "拒绝接受移送案件"⟩
theorem rule_d04c90d55be5_34 (e : Evidence) :
    review check_d04c90d55be5_34 e = .conflict ↔ conflictFacts check_d04c90d55be5_34 e :=
  conflict_iff check_d04c90d55be5_34 e
example : tests check_d04c90d55be5_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第九条（节选）　专门委员会的组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_3f7a809d3a08_9 : Rule := ⟨.direct, "专门委员会的组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_3f7a809d3a08_9 (e : Evidence) :
    review check_3f7a809d3a08_9 e = .conflict ↔ conflictFacts check_3f7a809d3a08_9 e :=
  conflict_iff check_3f7a809d3a08_9 e
example : tests check_3f7a809d3a08_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第九条（节选）　工会工作人员不得担任企业方的协商代表；
直接禁止行为
-/
def check_044effc70ce4_9 : Rule := ⟨.direct, "工会工作人员", "", "担任企业方的协商代表"⟩
theorem rule_044effc70ce4_9 (e : Evidence) :
    review check_044effc70ce4_9 e = .conflict ↔ conflictFacts check_044effc70ce4_9 e :=
  conflict_iff check_044effc70ce4_9 e
example : tests check_044effc70ce4_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第十五条（节选）　职工方协商代表在任期内，企业无正当理由不得解除与其签订的劳动合同或者降低其工资、福利等待遇标准。
直接禁止行为
-/
def check_044effc70ce4_15 : Rule := ⟨.direct, "职工方协商代表在任期内，企业无正当理由", "", "解除与其签订的劳动合同或者降低其工资、福利等待遇标准"⟩
theorem rule_044effc70ce4_15 (e : Evidence) :
    review check_044effc70ce4_15 e = .conflict ↔ conflictFacts check_044effc70ce4_15 e :=
  conflict_iff check_044effc70ce4_15 e
example : tests check_044effc70ce4_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第十三条（节选）　不得以备案、注册、年检、认定、认证、设立分公司、要求特定行政区域业绩、在本地区缴纳税收社保或者与本地经营主体组成联合体等形式设定或者变相设定准入门槛；
直接禁止行为
-/
def check_f3f86511181f_13 : Rule := ⟨.direct, "", "", "以备案、注册、年检、认定、认证、设立分公司、要求特定行政区域业绩、在本地区缴纳税收社保或者与本地经营主体组成联合体等形式设定或者变相设定准入门槛"⟩
theorem rule_f3f86511181f_13 (e : Evidence) :
    review check_f3f86511181f_13 e = .conflict ↔ conflictFacts check_f3f86511181f_13 e :=
  conflict_iff check_f3f86511181f_13 e
example : tests check_f3f86511181f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三十九条（节选）　在行政许可事项清单之外，不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_f3f86511181f_39 : Rule := ⟨.direct, "在行政许可事项清单之外，", "", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_f3f86511181f_39 (e : Evidence) :
    review check_f3f86511181f_39 e = .conflict ↔ conflictFacts check_f3f86511181f_39 e :=
  conflict_iff check_f3f86511181f_39 e
example : tests check_f3f86511181f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第八十四条（节选）　禁止对行政机关及其工作人员下达或者变相下达罚没指标。
直接禁止行为
-/
def check_f3f86511181f_84 : Rule := ⟨.direct, "", "", "对行政机关及其工作人员下达或者变相下达罚没指标"⟩
theorem rule_f3f86511181f_84 (e : Evidence) :
    review check_f3f86511181f_84 e = .conflict ↔ conflictFacts check_f3f86511181f_84 e :=
  conflict_iff check_f3f86511181f_84 e
example : tests check_f3f86511181f_84 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第二十三条（节选）　公证员、公证机构的其他工作人员不得代理当事人在本公证机构申请办理公证。
直接禁止行为
-/
def check_250f28f7f8c9_23 : Rule := ⟨.direct, "公证员、公证机构的其他工作人员", "", "代理当事人在本公证机构申请办理公证"⟩
theorem rule_250f28f7f8c9_23 (e : Evidence) :
    review check_250f28f7f8c9_23 e = .conflict ↔ conflictFacts check_250f28f7f8c9_23 e :=
  conflict_iff check_250f28f7f8c9_23 e
example : tests check_250f28f7f8c9_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十三条（节选）　基层农业机械技术推广机构、管理机构的资产和用于农业机械技术推广的资金，任何机关、单位和个人不得侵占、调拨或者挪用。
直接禁止行为
-/
def check_5659c0141131_23 : Rule := ⟨.direct, "基层农业机械技术推广机构、管理机构的资产和用于农业机械技术推广的资金，任何机关、单位和个人", "", "侵占、调拨或者挪用"⟩
theorem rule_5659c0141131_23 (e : Evidence) :
    review check_5659c0141131_23 e = .conflict ↔ conflictFacts check_5659c0141131_23 e :=
  conflict_iff check_5659c0141131_23 e
example : tests check_5659c0141131_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第十三条（节选）　在能够满足用水需求的规模化供水工程覆盖区域内，不得新建抽取地下水的经营性供水工程。
直接禁止行为
-/
def check_14a4fb4679e8_13 : Rule := ⟨.direct, "在能够满足用水需求的规模化供水工程覆盖区域内，", "", "新建抽取地下水的经营性供水工程"⟩
theorem rule_14a4fb4679e8_13 (e : Evidence) :
    review check_14a4fb4679e8_13 e = .conflict ↔ conflictFacts check_14a4fb4679e8_13 e :=
  conflict_iff check_14a4fb4679e8_13 e
example : tests check_14a4fb4679e8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第十条（节选）　禁止弃耕、撂荒承包耕地。
直接禁止行为
-/
def check_a225ee1f527c_10 : Rule := ⟨.direct, "", "", "弃耕、撂荒承包耕地"⟩
theorem rule_a225ee1f527c_10 (e : Evidence) :
    review check_a225ee1f527c_10 e = .conflict ↔ conflictFacts check_a225ee1f527c_10 e :=
  conflict_iff check_a225ee1f527c_10 e
example : tests check_a225ee1f527c_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十二条（节选）　机动地发包收入归机动地所有者所有，任何单位和个人不得平调或挪用。
直接禁止行为
-/
def check_a225ee1f527c_22 : Rule := ⟨.direct, "机动地发包收入归机动地所有者所有，任何单位和个人", "", "平调或挪用"⟩
theorem rule_a225ee1f527c_22 (e : Evidence) :
    review check_a225ee1f527c_22 e = .conflict ↔ conflictFacts check_a225ee1f527c_22 e :=
  conflict_iff check_a225ee1f527c_22 e
example : tests check_a225ee1f527c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第二十二条（节选）　任何组织、单位和个人不得非法干预乡农村经济管理机构对积累资金和乡统筹费的管理和使用。
直接禁止行为
-/
def check_4837add5bd72_22 : Rule := ⟨.direct, "任何组织、单位和个人", "", "非法干预乡农村经济管理机构对积累资金和乡统筹费的管理和使用"⟩
theorem rule_4837add5bd72_22 (e : Evidence) :
    review check_4837add5bd72_22 e = .conflict ↔ conflictFacts check_4837add5bd72_22 e :=
  conflict_iff check_4837add5bd72_22 e
example : tests check_4837add5bd72_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第六条（节选）　未经依法登记，不得以农民专业合作社的名义从事生产经营活动。
须事先办理手续
-/
def check_9b3e29d2d188_6 : Rule := ⟨.prior .procedure, "未经依法登记，", "未经依法登记", "以农民专业合作社的名义从事生产经营活动"⟩
theorem rule_9b3e29d2d188_6 (e : Evidence) :
    review check_9b3e29d2d188_6 e = .conflict ↔ conflictFacts check_9b3e29d2d188_6 e :=
  conflict_iff check_9b3e29d2d188_6 e
example : tests check_9b3e29d2d188_6 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第九条（节选）　农民专业合作社不得从事与章程规定无关的活动。
直接禁止行为
-/
def check_9b3e29d2d188_9 : Rule := ⟨.direct, "农民专业合作社", "", "从事与章程规定无关的活动"⟩
theorem rule_9b3e29d2d188_9 (e : Evidence) :
    review check_9b3e29d2d188_9 e = .conflict ↔ conflictFacts check_9b3e29d2d188_9 e :=
  conflict_iff check_9b3e29d2d188_9 e
example : tests check_9b3e29d2d188_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第九条（节选）　用人单位招用劳动者，不得向其收取抵押性钱款、物品或者扣押劳动者的居民身份证和其他证件以及要求提供担保。
直接禁止行为
-/
def check_3d8c3a79e706_9 : Rule := ⟨.direct, "用人单位招用劳动者，", "", "向其收取抵押性钱款、物品或者扣押劳动者的居民身份证和其他证件以及要求提供担保"⟩
theorem rule_3d8c3a79e706_9 (e : Evidence) :
    review check_3d8c3a79e706_9 e = .conflict ↔ conflictFacts check_3d8c3a79e706_9 e :=
  conflict_iff check_3d8c3a79e706_9 e
example : tests check_3d8c3a79e706_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十条（节选）　非全日制用工劳动合同的内容由双方协商确定，但不得约定试用期。
直接禁止行为
-/
def check_3d8c3a79e706_40 : Rule := ⟨.direct, "非全日制用工劳动合同的内容由双方协商确定，但", "", "约定试用期"⟩
theorem rule_3d8c3a79e706_40 (e : Evidence) :
    review check_3d8c3a79e706_40 e = .conflict ↔ conflictFacts check_3d8c3a79e706_40 e :=
  conflict_iff check_3d8c3a79e706_40 e
example : tests check_3d8c3a79e706_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十一条（节选）　禁止国有博物馆将馆藏文物赠与、出租、出售或者抵押、质押给其他单位、个人。
直接禁止行为
-/
def check_c585ace03d55_31 : Rule := ⟨.direct, "", "", "国有博物馆将馆藏文物赠与、出租、出售或者抵押、质押给其他单位、个人"⟩
theorem rule_c585ace03d55_31 (e : Evidence) :
    review check_c585ace03d55_31 e = .conflict ↔ conflictFacts check_c585ace03d55_31 e :=
  conflict_iff check_c585ace03d55_31 e
example : tests check_c585ace03d55_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十二条（节选）　博物馆不得从事文物等藏品的商业经营活动。
直接禁止行为
-/
def check_c585ace03d55_32 : Rule := ⟨.direct, "博物馆", "", "从事文物等藏品的商业经营活动"⟩
theorem rule_c585ace03d55_32 (e : Evidence) :
    review check_c585ace03d55_32 e = .conflict ↔ conflictFacts check_c585ace03d55_32 e :=
  conflict_iff check_c585ace03d55_32 e
example : tests check_c585ace03d55_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十二条（节选）　禁止擅自关闭、闲置、拆除危险废物污染环境防治设施、场所；
擅自行为限制
-/
def check_d09ea93f6dae_12 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置、拆除危险废物污染环境防治设施、场所"⟩
theorem rule_d09ea93f6dae_12 (e : Evidence) :
    review check_d09ea93f6dae_12 e = .conflict ↔ conflictFacts check_d09ea93f6dae_12 e :=
  conflict_iff check_d09ea93f6dae_12 e
example : tests check_d09ea93f6dae_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第十六条（节选）　禁止将危险废物混入非危险废物中收集、贮存、运输和处置。
直接禁止行为
-/
def check_d09ea93f6dae_16 : Rule := ⟨.direct, "", "", "将危险废物混入非危险废物中收集、贮存、运输和处置"⟩
theorem rule_d09ea93f6dae_16 (e : Evidence) :
    review check_d09ea93f6dae_16 e = .conflict ↔ conflictFacts check_d09ea93f6dae_16 e :=
  conflict_iff check_d09ea93f6dae_16 e
example : tests check_d09ea93f6dae_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十一条（节选）　禁止将危险废物与旅客在同一运输工具上载运。
直接禁止行为
-/
def check_d09ea93f6dae_21 : Rule := ⟨.direct, "", "", "将危险废物与旅客在同一运输工具上载运"⟩
theorem rule_d09ea93f6dae_21 (e : Evidence) :
    review check_d09ea93f6dae_21 e = .conflict ↔ conflictFacts check_d09ea93f6dae_21 e :=
  conflict_iff check_d09ea93f6dae_21 e
example : tests check_d09ea93f6dae_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十二条（节选）　禁止将危险废物提供或者委托给无许可证的单位或者其他生产经营者从事收集、贮存、利用、处置活动。
直接禁止行为
-/
def check_d09ea93f6dae_22 : Rule := ⟨.direct, "", "", "将危险废物提供或者委托给无许可证的单位或者其他生产经营者从事收集、贮存、利用、处置活动"⟩
theorem rule_d09ea93f6dae_22 (e : Evidence) :
    review check_d09ea93f6dae_22 e = .conflict ↔ conflictFacts check_d09ea93f6dae_22 e :=
  conflict_iff check_d09ea93f6dae_22 e
example : tests check_d09ea93f6dae_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十八条（节选）　禁止采用国家已经明确淘汰的设备和工艺。
直接禁止行为
-/
def check_d09ea93f6dae_28 : Rule := ⟨.direct, "", "", "采用国家已经明确淘汰的设备和工艺"⟩
theorem rule_d09ea93f6dae_28 (e : Evidence) :
    review check_d09ea93f6dae_28 e = .conflict ↔ conflictFacts check_d09ea93f6dae_28 e :=
  conflict_iff check_d09ea93f6dae_28 e
example : tests check_d09ea93f6dae_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十三条（节选）　代表候选人的近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_b609e7393bec_43 : Rule := ⟨.direct, "代表候选人的近亲属", "", "担任监票人、计票人"⟩
theorem rule_b609e7393bec_43 (e : Evidence) :
    review check_b609e7393bec_43 e = .conflict ↔ conflictFacts check_b609e7393bec_43 e :=
  conflict_iff check_b609e7393bec_43 e
example : tests check_b609e7393bec_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第十九条（节选）　监督检查部门及其工作人员对涉嫌不正当竞争行为调查中获取的商业秘密、个人隐私和个人信息依法负有保密义务，不得泄露或者非法向他人提供。
直接禁止行为
-/
def check_308f8be9c30e_19 : Rule := ⟨.direct, "监督检查部门及其工作人员对涉嫌不正当竞争行为调查中获取的商业秘密、个人隐私和个人信息依法负有保密义务，", "", "泄露或者非法向他人提供"⟩
theorem rule_308f8be9c30e_19 (e : Evidence) :
    review check_308f8be9c30e_19 e = .conflict ↔ conflictFacts check_308f8be9c30e_19 e :=
  conflict_iff check_308f8be9c30e_19 e
example : tests check_308f8be9c30e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第六条（节选）　任何单位和个人不得胁迫、指使、协助他人窃电或者向他人传授窃电方法；
直接禁止行为
-/
def check_43d2f3050348_6 : Rule := ⟨.direct, "任何单位和个人", "", "胁迫、指使、协助他人窃电或者向他人传授窃电方法"⟩
theorem rule_43d2f3050348_6 (e : Evidence) :
    review check_43d2f3050348_6 e = .conflict ↔ conflictFacts check_43d2f3050348_6 e :=
  conflict_iff check_43d2f3050348_6 e
example : tests check_43d2f3050348_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第七条（节选）　土地行政主管部门依法行使土地监察职权，任何单位和个人不得干涉、阻挠。
直接禁止行为
-/
def check_f912aa76fab2_7 : Rule := ⟨.direct, "土地行政主管部门依法行使土地监察职权，任何单位和个人", "", "干涉、阻挠"⟩
theorem rule_f912aa76fab2_7 (e : Evidence) :
    review check_f912aa76fab2_7 e = .conflict ↔ conflictFacts check_f912aa76fab2_7 e :=
  conflict_iff check_f912aa76fab2_7 e
example : tests check_f912aa76fab2_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第二十七条（节选）　未经批准不得占用未利用地。
须事先取得批准
-/
def check_818527fe48c0_27 : Rule := ⟨.prior .approval, "未经批准", "未经批准", "占用未利用地"⟩
theorem rule_818527fe48c0_27 (e : Evidence) :
    review check_818527fe48c0_27 e = .conflict ↔ conflictFacts check_818527fe48c0_27 e :=
  conflict_iff check_818527fe48c0_27 e
example : tests check_818527fe48c0_27 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十八条（节选）　禁止以退出宅基地作为农村村民进城落户的条件。
直接禁止行为
-/
def check_818527fe48c0_48 : Rule := ⟨.direct, "", "", "以退出宅基地作为农村村民进城落户的条件"⟩
theorem rule_818527fe48c0_48 (e : Evidence) :
    review check_818527fe48c0_48 e = .conflict ↔ conflictFacts check_818527fe48c0_48 e :=
  conflict_iff check_818527fe48c0_48 e
example : tests check_818527fe48c0_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第十六条（节选）　经地质灾害危险性评估被确定为地质灾害危险性大的区域，不得规划建设居民住宅、学校、医院、商场、影剧院等人员密集型的建筑。
直接禁止行为
-/
def check_2d8205710ad5_16 : Rule := ⟨.direct, "经地质灾害危险性评估被确定为地质灾害危险性大的区域，", "", "规划建设居民住宅、学校、医院、商场、影剧院等人员密集型的建筑"⟩
theorem rule_2d8205710ad5_16 (e : Evidence) :
    review check_2d8205710ad5_16 e = .conflict ↔ conflictFacts check_2d8205710ad5_16 e :=
  conflict_iff check_2d8205710ad5_16 e
example : tests check_2d8205710ad5_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十七条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立各类开发区和城市新区。
直接禁止行为
-/
def check_65f2c8c814b3_27 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立各类开发区和城市新区"⟩
theorem rule_65f2c8c814b3_27 (e : Evidence) :
    review check_65f2c8c814b3_27 e = .conflict ↔ conflictFacts check_65f2c8c814b3_27 e :=
  conflict_iff check_65f2c8c814b3_27 e
example : tests check_65f2c8c814b3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第三十三条（节选）　对规划区内未编制或者不符合控制性详细规划、乡规划、村庄规划以及不符合有关法律、法规或者标准、规范的建设项目，城乡规划主管部门不得作出规划许可。
直接禁止行为
-/
def check_65f2c8c814b3_33 : Rule := ⟨.direct, "对规划区内未编制或者不符合控制性详细规划、乡规划、村庄规划以及不符合有关法律、法规或者标准、规范的建设项目，城乡规划主管部门", "", "作出规划许可"⟩
theorem rule_65f2c8c814b3_33 (e : Evidence) :
    review check_65f2c8c814b3_33 e = .conflict ↔ conflictFacts check_65f2c8c814b3_33 e :=
  conflict_iff check_65f2c8c814b3_33 e
example : tests check_65f2c8c814b3_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第八条（节选）　城市新区开发、旧城改造、道路建设等不得占用供热发展规划预留的城市供热设施用地。
直接禁止行为
-/
def check_1e8b5130c80e_8 : Rule := ⟨.direct, "城市新区开发、旧城改造、道路建设等", "", "占用供热发展规划预留的城市供热设施用地"⟩
theorem rule_1e8b5130c80e_8 (e : Evidence) :
    review check_1e8b5130c80e_8 e = .conflict ↔ conflictFacts check_1e8b5130c80e_8 e :=
  conflict_iff check_1e8b5130c80e_8 e
example : tests check_1e8b5130c80e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第二十四条（节选）　不得要求对同一项目进行重复检测。
直接禁止行为
-/
def check_4f7b9d5e80c3_24 : Rule := ⟨.direct, "", "", "要求对同一项目进行重复检测"⟩
theorem rule_4f7b9d5e80c3_24 (e : Evidence) :
    review check_4f7b9d5e80c3_24 e = .conflict ↔ conflictFacts check_4f7b9d5e80c3_24 e :=
  conflict_iff check_4f7b9d5e80c3_24 e
example : tests check_4f7b9d5e80c3_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四十条（节选）　出租汽车客运经营者在经营期限内，不得擅自暂停或者终止经营。
擅自行为限制
-/
def check_4f7b9d5e80c3_40 : Rule := ⟨.unilateral, "出租汽车客运经营者在经营期限内，", "擅自", "暂停或者终止经营"⟩
theorem rule_4f7b9d5e80c3_40 (e : Evidence) :
    review check_4f7b9d5e80c3_40 e = .conflict ↔ conflictFacts check_4f7b9d5e80c3_40 e :=
  conflict_iff check_4f7b9d5e80c3_40 e
example : tests check_4f7b9d5e80c3_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第五十一条（节选）　禁止出租汽车从事道路旅客班线运输经营。
直接禁止行为
-/
def check_4f7b9d5e80c3_51 : Rule := ⟨.direct, "", "", "出租汽车从事道路旅客班线运输经营"⟩
theorem rule_4f7b9d5e80c3_51 (e : Evidence) :
    review check_4f7b9d5e80c3_51 e = .conflict ↔ conflictFacts check_4f7b9d5e80c3_51 e :=
  conflict_iff check_4f7b9d5e80c3_51 e
example : tests check_4f7b9d5e80c3_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十条（节选）　禁止在主要街道两侧建筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容的物品。
直接禁止行为
-/
def check_fc175734a1ee_20 : Rule := ⟨.direct, "", "", "在主要街道两侧建筑物的阳台外、窗外、屋顶吊挂或者堆放有碍市容的物品"⟩
theorem rule_fc175734a1ee_20 (e : Evidence) :
    review check_fc175734a1ee_20 e = .conflict ↔ conflictFacts check_fc175734a1ee_20 e :=
  conflict_iff check_fc175734a1ee_20 e
example : tests check_fc175734a1ee_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十八条（节选）　禁止施工车辆带泥上路行驶。
直接禁止行为
-/
def check_fc175734a1ee_28 : Rule := ⟨.direct, "", "", "施工车辆带泥上路行驶"⟩
theorem rule_fc175734a1ee_28 (e : Evidence) :
    review check_fc175734a1ee_28 e = .conflict ↔ conflictFacts check_fc175734a1ee_28 e :=
  conflict_iff check_fc175734a1ee_28 e
example : tests check_fc175734a1ee_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第二十九条（节选）　禁止涂改、倒卖、出租、出借或者以其他形式非法转让涉及城市市容和环境卫生管理的许可文件。
直接禁止行为
-/
def check_fc175734a1ee_29 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租、出借或者以其他形式非法转让涉及城市市容和环境卫生管理的许可文件"⟩
theorem rule_fc175734a1ee_29 (e : Evidence) :
    review check_fc175734a1ee_29 e = .conflict ↔ conflictFacts check_fc175734a1ee_29 e :=
  conflict_iff check_fc175734a1ee_29 e
example : tests check_fc175734a1ee_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十条（节选）　承揽环境卫生作业的单位不得将项目转让。
直接禁止行为
-/
def check_fc175734a1ee_30 : Rule := ⟨.direct, "承揽环境卫生作业的单位", "", "将项目转让"⟩
theorem rule_fc175734a1ee_30 (e : Evidence) :
    review check_fc175734a1ee_30 e = .conflict ↔ conflictFacts check_fc175734a1ee_30 e :=
  conflict_iff check_fc175734a1ee_30 e
example : tests check_fc175734a1ee_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三十八条（节选）　禁止在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。
直接禁止行为
-/
def check_fc175734a1ee_38 : Rule := ⟨.direct, "", "", "在城市建成区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜"⟩
theorem rule_fc175734a1ee_38 (e : Evidence) :
    review check_fc175734a1ee_38 e = .conflict ↔ conflictFacts check_fc175734a1ee_38 e :=
  conflict_iff check_fc175734a1ee_38 e
example : tests check_fc175734a1ee_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十条（节选）　在城镇饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_38d11e89674b_20 : Rule := ⟨.direct, "在城镇饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_38d11e89674b_20 (e : Evidence) :
    review check_38d11e89674b_20 e = .conflict ↔ conflictFacts check_38d11e89674b_20 e :=
  conflict_iff check_38d11e89674b_20 e
example : tests check_38d11e89674b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十一条（节选）　禁止在城镇饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_38d11e89674b_21 : Rule := ⟨.direct, "", "", "在城镇饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_38d11e89674b_21 (e : Evidence) :
    review check_38d11e89674b_21 e = .conflict ↔ conflictFacts check_38d11e89674b_21 e :=
  conflict_iff check_38d11e89674b_21 e
example : tests check_38d11e89674b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十三条（节选）　禁止向城镇饮用水水源保护区内排放有毒、有害物质或者倾倒固体、液体（气体）等废弃物。
直接禁止行为
-/
def check_38d11e89674b_23 : Rule := ⟨.direct, "", "", "向城镇饮用水水源保护区内排放有毒、有害物质或者倾倒固体、液体（气体）等废弃物"⟩
theorem rule_38d11e89674b_23 (e : Evidence) :
    review check_38d11e89674b_23 e = .conflict ↔ conflictFacts check_38d11e89674b_23 e :=
  conflict_iff check_38d11e89674b_23 e
example : tests check_38d11e89674b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十四条（节选）　禁止在城镇饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_38d11e89674b_24 : Rule := ⟨.direct, "", "", "在城镇饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_38d11e89674b_24 (e : Evidence) :
    review check_38d11e89674b_24 e = .conflict ↔ conflictFacts check_38d11e89674b_24 e :=
  conflict_iff check_38d11e89674b_24 e
example : tests check_38d11e89674b_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十八条（节选）　市场主体合法采集、加工或者产生的企业数据受法律保护，任何自然人、法人和其他组织不得侵害其合法权益。
直接禁止行为
-/
def check_d64efb7df639_38 : Rule := ⟨.direct, "市场主体合法采集、加工或者产生的企业数据受法律保护，任何自然人、法人和其他组织", "", "侵害其合法权益"⟩
theorem rule_d64efb7df639_38 (e : Evidence) :
    review check_d64efb7df639_38 e = .conflict ↔ conflictFacts check_d64efb7df639_38 e :=
  conflict_iff check_d64efb7df639_38 e
example : tests check_d64efb7df639_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第四十一条（节选）　自然人的个人数据受法律保护，其他任何自然人、法人和其他组织不得侵害其合法权益。
直接禁止行为
-/
def check_d64efb7df639_41 : Rule := ⟨.direct, "自然人的个人数据受法律保护，其他任何自然人、法人和其他组织", "", "侵害其合法权益"⟩
theorem rule_d64efb7df639_41 (e : Evidence) :
    review check_d64efb7df639_41 e = .conflict ↔ conflictFacts check_d64efb7df639_41 e :=
  conflict_iff check_d64efb7df639_41 e
example : tests check_d64efb7df639_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十条（节选）　禁止进口、销售和燃用未达到质量标准的煤炭、石油焦。
直接禁止行为
-/
def check_0ca52f429a69_10 : Rule := ⟨.direct, "", "", "进口、销售和燃用未达到质量标准的煤炭、石油焦"⟩
theorem rule_0ca52f429a69_10 (e : Evidence) :
    review check_0ca52f429a69_10 e = .conflict ↔ conflictFacts check_0ca52f429a69_10 e :=
  conflict_iff check_0ca52f429a69_10 e
example : tests check_0ca52f429a69_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十一条（节选）　禁止直接排放有毒有害大气污染物。
直接禁止行为
-/
def check_0ca52f429a69_21 : Rule := ⟨.direct, "", "", "直接排放有毒有害大气污染物"⟩
theorem rule_0ca52f429a69_21 (e : Evidence) :
    review check_0ca52f429a69_21 e = .conflict ↔ conflictFacts check_0ca52f429a69_21 e :=
  conflict_iff check_0ca52f429a69_21 e
example : tests check_0ca52f429a69_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第二十四条（节选）　禁止违反有关规定露天焚烧秸秆、落叶等物质。
直接禁止行为
-/
def check_0ca52f429a69_24 : Rule := ⟨.direct, "", "", "违反有关规定露天焚烧秸秆、落叶等物质"⟩
theorem rule_0ca52f429a69_24 (e : Evidence) :
    review check_0ca52f429a69_24 e = .conflict ↔ conflictFacts check_0ca52f429a69_24 e :=
  conflict_iff check_0ca52f429a69_24 e
example : tests check_0ca52f429a69_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十条（节选）　禁止在宗教院校以外的学校、托幼场所及其他各类教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_60fdad97aa85_30 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校、托幼场所及其他各类教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_60fdad97aa85_30 (e : Evidence) :
    review check_60fdad97aa85_30 e = .conflict ↔ conflictFacts check_60fdad97aa85_30 e :=
  conflict_iff check_60fdad97aa85_30 e
example : tests check_60fdad97aa85_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十一条（节选）　与调查的问题有利害关系的常务委员会组成人员和其他人员不得参加调查委员会。
直接禁止行为
-/
def check_8c311be551e7_61 : Rule := ⟨.direct, "与调查的问题有利害关系的常务委员会组成人员和其他人员", "", "参加调查委员会"⟩
theorem rule_8c311be551e7_61 (e : Evidence) :
    review check_8c311be551e7_61 e = .conflict ↔ conflictFacts check_8c311be551e7_61 e :=
  conflict_iff check_8c311be551e7_61 e
example : tests check_8c311be551e7_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十四条（节选）　居民公约的内容不得与宪法、法律、法规和国家的政策相抵触。
直接禁止行为
-/
def check_7c539404dc9a_24 : Rule := ⟨.direct, "居民公约的内容", "", "与宪法、法律、法规和国家的政策相抵触"⟩
theorem rule_7c539404dc9a_24 (e : Evidence) :
    review check_7c539404dc9a_24 e = .conflict ↔ conflictFacts check_7c539404dc9a_24 e :=
  conflict_iff check_7c539404dc9a_24 e
example : tests check_7c539404dc9a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二十条（节选）　各单位不得强迫妇女提前或者延期退休。
直接禁止行为
-/
def check_f642563e0525_20 : Rule := ⟨.direct, "各单位", "", "强迫妇女提前或者延期退休"⟩
theorem rule_f642563e0525_20 (e : Evidence) :
    review check_f642563e0525_20 e = .conflict ↔ conflictFacts check_f642563e0525_20 e :=
  conflict_iff check_f642563e0525_20 e
example : tests check_f642563e0525_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二十九条（节选）　禁止歧视、虐待生育女婴或者不生育、无生育能力的妇女；
直接禁止行为
-/
def check_f642563e0525_29 : Rule := ⟨.direct, "", "", "歧视、虐待生育女婴或者不生育、无生育能力的妇女"⟩
theorem rule_f642563e0525_29 (e : Evidence) :
    review check_f642563e0525_29 e = .conflict ↔ conflictFacts check_f642563e0525_29 e :=
  conflict_iff check_f642563e0525_29 e
example : tests check_f642563e0525_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十条（节选）　禁止拐卖、绑架妇女和收买被拐卖、绑架的妇女。
直接禁止行为
-/
def check_f642563e0525_30 : Rule := ⟨.direct, "", "", "拐卖、绑架妇女和收买被拐卖、绑架的妇女"⟩
theorem rule_f642563e0525_30 (e : Evidence) :
    review check_f642563e0525_30 e = .conflict ↔ conflictFacts check_f642563e0525_30 e :=
  conflict_iff check_f642563e0525_30 e
example : tests check_f642563e0525_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十一条（节选）　禁止非法拘禁和以其他非法手段剥夺或者限制妇女的人身自由；
直接禁止行为
-/
def check_f642563e0525_31 : Rule := ⟨.direct, "", "", "非法拘禁和以其他非法手段剥夺或者限制妇女的人身自由"⟩
theorem rule_f642563e0525_31 (e : Evidence) :
    review check_f642563e0525_31 e = .conflict ↔ conflictFacts check_f642563e0525_31 e :=
  conflict_iff check_f642563e0525_31 e
example : tests check_f642563e0525_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十三条（节选）　子女或者其他亲属不得以任何理由干涉中老年妇女离婚、再婚。
直接禁止行为
-/
def check_f642563e0525_33 : Rule := ⟨.direct, "子女或者其他亲属", "", "以任何理由干涉中老年妇女离婚、再婚"⟩
theorem rule_f642563e0525_33 (e : Evidence) :
    review check_f642563e0525_33 e = .conflict ↔ conflictFacts check_f642563e0525_33 e :=
  conflict_iff check_f642563e0525_33 e
example : tests check_f642563e0525_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十四条（节选）　禁止对妇女实施家庭暴力。
直接禁止行为
-/
def check_f642563e0525_34 : Rule := ⟨.direct, "", "", "对妇女实施家庭暴力"⟩
theorem rule_f642563e0525_34 (e : Evidence) :
    review check_f642563e0525_34 e = .conflict ↔ conflictFacts check_f642563e0525_34 e :=
  conflict_iff check_f642563e0525_34 e
example : tests check_f642563e0525_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十七条（节选）　工会经费、财产和国家及企业、事业单位等拨给工会使用的不动产和拨付资金形成的资产，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_bef7a32f49c4_27 : Rule := ⟨.direct, "工会经费、财产和国家及企业、事业单位等拨给工会使用的不动产和拨付资金形成的资产，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_bef7a32f49c4_27 (e : Evidence) :
    review check_bef7a32f49c4_27 e = .conflict ↔ conflictFacts check_bef7a32f49c4_27 e :=
  conflict_iff check_bef7a32f49c4_27 e
example : tests check_bef7a32f49c4_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文节选
第五条（节选）　尊重和保护少数民族的语言文字、风俗习惯、宗教信仰和传统节日，禁止破坏民族团结和制造民族分裂的行为。
直接禁止行为
-/
def check_a412bed22c86_5 : Rule := ⟨.direct, "尊重和保护少数民族的语言文字、风俗习惯、宗教信仰和传统节日，", "", "破坏民族团结和制造民族分裂的行为"⟩
theorem rule_a412bed22c86_5 (e : Evidence) :
    review check_a412bed22c86_5 e = .conflict ↔ conflictFacts check_a412bed22c86_5 e :=
  conflict_iff check_a412bed22c86_5 e
example : tests check_a412bed22c86_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第十四条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_417957edae3a_14 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_417957edae3a_14 (e : Evidence) :
    review check_417957edae3a_14 e = .conflict ↔ conflictFacts check_417957edae3a_14 e :=
  conflict_iff check_417957edae3a_14 e
example : tests check_417957edae3a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十五条（节选）　不得擅自改变机动车外形和已登记的有关技术数据。
擅自行为限制
-/
def check_cf489207f45e_25 : Rule := ⟨.unilateral, "", "擅自", "改变机动车外形和已登记的有关技术数据"⟩
theorem rule_cf489207f45e_25 (e : Evidence) :
    review check_cf489207f45e_25 e = .conflict ↔ conflictFacts check_cf489207f45e_25 e :=
  conflict_iff check_cf489207f45e_25 e
example : tests check_cf489207f45e_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十六条（节选）　机动车不得安装、使用干扰交通技术监控设备或者妨碍其他车辆、行人通行安全的装置、材料。
直接禁止行为
-/
def check_cf489207f45e_26 : Rule := ⟨.direct, "机动车", "", "安装、使用干扰交通技术监控设备或者妨碍其他车辆、行人通行安全的装置、材料"⟩
theorem rule_cf489207f45e_26 (e : Evidence) :
    review check_cf489207f45e_26 e = .conflict ↔ conflictFacts check_cf489207f45e_26 e :=
  conflict_iff check_cf489207f45e_26 e
example : tests check_cf489207f45e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十七条（节选）　投入使用的停车场不得擅自停止使用或者改作他用。
擅自行为限制
-/
def check_cf489207f45e_37 : Rule := ⟨.unilateral, "投入使用的停车场", "擅自", "停止使用或者改作他用"⟩
theorem rule_cf489207f45e_37 (e : Evidence) :
    review check_cf489207f45e_37 e = .conflict ↔ conflictFacts check_cf489207f45e_37 e :=
  conflict_iff check_cf489207f45e_37 e
example : tests check_cf489207f45e_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第三十九条（节选）　其他单位或者个人不得擅自设置、占用城市道路停车泊位。
擅自行为限制
-/
def check_cf489207f45e_39 : Rule := ⟨.unilateral, "其他单位或者个人", "擅自", "设置、占用城市道路停车泊位"⟩
theorem rule_cf489207f45e_39 (e : Evidence) :
    review check_cf489207f45e_39 e = .conflict ↔ conflictFacts check_cf489207f45e_39 e :=
  conflict_iff check_cf489207f45e_39 e
example : tests check_cf489207f45e_39 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十八条（节选）　公共汽车和长途汽车不得擅自改变行驶路线。
擅自行为限制
-/
def check_cf489207f45e_58 : Rule := ⟨.unilateral, "公共汽车和长途汽车", "擅自", "改变行驶路线"⟩
theorem rule_cf489207f45e_58 (e : Evidence) :
    review check_cf489207f45e_58 e = .conflict ↔ conflictFacts check_cf489207f45e_58 e :=
  conflict_iff check_cf489207f45e_58 e
example : tests check_cf489207f45e_58 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十六条（节选）　乘车人不得在摩托车驾驶人前面乘坐。
直接禁止行为
-/
def check_cf489207f45e_66 : Rule := ⟨.direct, "乘车人", "", "在摩托车驾驶人前面乘坐"⟩
theorem rule_cf489207f45e_66 (e : Evidence) :
    review check_cf489207f45e_66 e = .conflict ↔ conflictFacts check_cf489207f45e_66 e :=
  conflict_iff check_cf489207f45e_66 e
example : tests check_cf489207f45e_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第七十一条（节选）　公安机关交通管理部门处理交通事故，不得收取事故处理费或者事故抵押金。
直接禁止行为
-/
def check_cf489207f45e_71 : Rule := ⟨.direct, "公安机关交通管理部门处理交通事故，", "", "收取事故处理费或者事故抵押金"⟩
theorem rule_cf489207f45e_71 (e : Evidence) :
    review check_cf489207f45e_71 e = .conflict ↔ conflictFacts check_cf489207f45e_71 e :=
  conflict_iff check_cf489207f45e_71 e
example : tests check_cf489207f45e_71 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第十五条（节选）　不得假冒、盗用国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威。
直接禁止行为
-/
def check_2a25dc7ad2b1_15 : Rule := ⟨.direct, "", "", "假冒、盗用国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威"⟩
theorem rule_2a25dc7ad2b1_15 (e : Evidence) :
    review check_2a25dc7ad2b1_15 e = .conflict ↔ conflictFacts check_2a25dc7ad2b1_15 e :=
  conflict_iff check_2a25dc7ad2b1_15 e
example : tests check_2a25dc7ad2b1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第十九条（节选）　任何人不得以暴力、胁迫或者其他手段扰乱、冲击和破坏依法举行的集会、游行、示威。
直接禁止行为
-/
def check_2a25dc7ad2b1_19 : Rule := ⟨.direct, "任何人", "", "以暴力、胁迫或者其他手段扰乱、冲击和破坏依法举行的集会、游行、示威"⟩
theorem rule_2a25dc7ad2b1_19 (e : Evidence) :
    review check_2a25dc7ad2b1_19 e = .conflict ↔ conflictFacts check_2a25dc7ad2b1_19 e :=
  conflict_iff check_2a25dc7ad2b1_19 e
example : tests check_2a25dc7ad2b1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade61b526246
原文节选
第二十九条（节选）　外国人在我省行政区域内未经主管机关批准不得参加中国公民举行的集会、游行、示威。
须事先取得批准
-/
def check_2a25dc7ad2b1_29 : Rule := ⟨.prior .approval, "外国人在我省行政区域内未经主管机关批准", "未经主管机关批准", "参加中国公民举行的集会、游行、示威"⟩
theorem rule_2a25dc7ad2b1_29 (e : Evidence) :
    review check_2a25dc7ad2b1_29 e = .conflict ↔ conflictFacts check_2a25dc7ad2b1_29 e :=
  conflict_iff check_2a25dc7ad2b1_29 e
example : tests check_2a25dc7ad2b1_29 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十一条（节选）　任何单位和个人在广播电视播出、接收、发射及监测等技术区五百米范围内，不得设立噪声和电磁辐射超过国家规定的设施。
直接禁止行为
-/
def check_68763c07e918_11 : Rule := ⟨.direct, "任何单位和个人在广播电视播出、接收、发射及监测等技术区五百米范围内，", "", "设立噪声和电磁辐射超过国家规定的设施"⟩
theorem rule_68763c07e918_11 (e : Evidence) :
    review check_68763c07e918_11 e = .conflict ↔ conflictFacts check_68763c07e918_11 e :=
  conflict_iff check_68763c07e918_11 e
example : tests check_68763c07e918_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十一条（节选）　工程总承包单位不得将工程全部设计业务或者全部施工业务转给其他单位或者个人承包。
直接禁止行为
-/
def check_251b2e9bf458_11 : Rule := ⟨.direct, "工程总承包单位", "", "将工程全部设计业务或者全部施工业务转给其他单位或者个人承包"⟩
theorem rule_251b2e9bf458_11 (e : Evidence) :
    review check_251b2e9bf458_11 e = .conflict ↔ conflictFacts check_251b2e9bf458_11 e :=
  conflict_iff check_251b2e9bf458_11 e
example : tests check_251b2e9bf458_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第三十条（节选）　工程参与各方不得相互串通虚构计价扰乱市场秩序。
直接禁止行为
-/
def check_251b2e9bf458_30 : Rule := ⟨.direct, "工程参与各方", "", "相互串通虚构计价扰乱市场秩序"⟩
theorem rule_251b2e9bf458_30 (e : Evidence) :
    review check_251b2e9bf458_30 e = .conflict ↔ conflictFacts check_251b2e9bf458_30 e :=
  conflict_iff check_251b2e9bf458_30 e
example : tests check_251b2e9bf458_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十条（节选）　勘察设计不得违反工程建设强制性标准。
直接禁止行为
-/
def check_35b941641280_20 : Rule := ⟨.direct, "勘察设计", "", "违反工程建设强制性标准"⟩
theorem rule_35b941641280_20 (e : Evidence) :
    review check_35b941641280_20 e = .conflict ↔ conflictFacts check_35b941641280_20 e :=
  conflict_iff check_35b941641280_20 e
example : tests check_35b941641280_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第二十三条（节选）　禁止生产、经营、使用非标准的性病诊治试剂和药品。
直接禁止行为
-/
def check_6af593f55ae3_23 : Rule := ⟨.direct, "", "", "生产、经营、使用非标准的性病诊治试剂和药品"⟩
theorem rule_6af593f55ae3_23 (e : Evidence) :
    review check_6af593f55ae3_23 e = .conflict ↔ conflictFacts check_6af593f55ae3_23 e :=
  conflict_iff check_6af593f55ae3_23 e
example : tests check_6af593f55ae3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十三条（节选）　专项基金收支纳入慈善组织账户，不得开设独立账户和刻制印章。
直接禁止行为
-/
def check_5fa4f7e55716_23 : Rule := ⟨.direct, "专项基金收支纳入慈善组织账户，", "", "开设独立账户和刻制印章"⟩
theorem rule_5fa4f7e55716_23 (e : Evidence) :
    review check_5fa4f7e55716_23 e = .conflict ↔ conflictFacts check_5fa4f7e55716_23 e :=
  conflict_iff check_5fa4f7e55716_23 e
example : tests check_5fa4f7e55716_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十九条（节选）　同一技术合同在本省行政区域内不得重复登记。
直接禁止行为
-/
def check_aa89eb196cb2_19 : Rule := ⟨.direct, "同一技术合同在本省行政区域内", "", "重复登记"⟩
theorem rule_aa89eb196cb2_19 (e : Evidence) :
    review check_aa89eb196cb2_19 e = .conflict ↔ conflictFacts check_aa89eb196cb2_19 e :=
  conflict_iff check_aa89eb196cb2_19 e
example : tests check_aa89eb196cb2_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第七条（节选）　社会团体和群众组织不得自行向社会收取费用。
直接禁止行为
-/
def check_bc76a49b776c_7 : Rule := ⟨.direct, "社会团体和群众组织", "", "自行向社会收取费用"⟩
theorem rule_bc76a49b776c_7 (e : Evidence) :
    review check_bc76a49b776c_7 e = .conflict ↔ conflictFacts check_bc76a49b776c_7 e :=
  conflict_iff check_bc76a49b776c_7 e
example : tests check_bc76a49b776c_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第七条（节选）　禁止使用、制作带有侮辱、歧视少数民族和损害民族团结内容的语言、文字、图片、广告、广播、电影、电视、美术作品、音像制品、网络信息等。
直接禁止行为
-/
def check_510bd08061f5_7 : Rule := ⟨.direct, "", "", "使用、制作带有侮辱、歧视少数民族和损害民族团结内容的语言、文字、图片、广告、广播、电影、电视、美术作品、音像制品、网络信息等"⟩
theorem rule_510bd08061f5_7 (e : Evidence) :
    review check_510bd08061f5_7 e = .conflict ↔ conflictFacts check_510bd08061f5_7 e :=
  conflict_iff check_510bd08061f5_7 e
example : tests check_510bd08061f5_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第十二条（节选）　在地下文物较为集中的文物保护单位的保护范围内，不得种植可能危害地下文物的植物。
直接禁止行为
-/
def check_79b0a8d5c013_12 : Rule := ⟨.direct, "在地下文物较为集中的文物保护单位的保护范围内，", "", "种植可能危害地下文物的植物"⟩
theorem rule_79b0a8d5c013_12 (e : Evidence) :
    review check_79b0a8d5c013_12 e = .conflict ↔ conflictFacts check_79b0a8d5c013_12 e :=
  conflict_iff check_79b0a8d5c013_12 e
example : tests check_79b0a8d5c013_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第二十五条（节选）　内容涉及我国疆域、外交、民族关系或者天文、水文、地理等科学资料的石刻和未发表的墓志铭，禁止拓印出售或者翻刻出售。
直接禁止行为
-/
def check_79b0a8d5c013_25 : Rule := ⟨.direct, "内容涉及我国疆域、外交、民族关系或者天文、水文、地理等科学资料的石刻和未发表的墓志铭，", "", "拓印出售或者翻刻出售"⟩
theorem rule_79b0a8d5c013_25 (e : Evidence) :
    review check_79b0a8d5c013_25 e = .conflict ↔ conflictFacts check_79b0a8d5c013_25 e :=
  conflict_iff check_79b0a8d5c013_25 e
example : tests check_79b0a8d5c013_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十条（节选）　不得向导游收取不合理费用。
直接禁止行为
-/
def check_919056f00d1e_50 : Rule := ⟨.direct, "", "", "向导游收取不合理费用"⟩
theorem rule_919056f00d1e_50 (e : Evidence) :
    review check_919056f00d1e_50 e = .conflict ↔ conflictFacts check_919056f00d1e_50 e :=
  conflict_iff check_919056f00d1e_50 e
example : tests check_919056f00d1e_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第六十四条（节选）　旅行社不得组织旅游者在境外参与色情、赌博、涉毒等内容的违法活动。
直接禁止行为
-/
def check_919056f00d1e_64 : Rule := ⟨.direct, "旅行社", "", "组织旅游者在境外参与色情、赌博、涉毒等内容的违法活动"⟩
theorem rule_919056f00d1e_64 (e : Evidence) :
    review check_919056f00d1e_64 e = .conflict ↔ conflictFacts check_919056f00d1e_64 e :=
  conflict_iff check_919056f00d1e_64 e
example : tests check_919056f00d1e_64 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第十四条（节选）　禁止出租或者变相出租无线电频率使用权。
直接禁止行为
-/
def check_f7d5f7ad694b_14 : Rule := ⟨.direct, "", "", "出租或者变相出租无线电频率使用权"⟩
theorem rule_f7d5f7ad694b_14 (e : Evidence) :
    review check_f7d5f7ad694b_14 e = .conflict ↔ conflictFacts check_f7d5f7ad694b_14 e :=
  conflict_iff check_f7d5f7ad694b_14 e
example : tests check_f7d5f7ad694b_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十八条（节选）　禁止利用无线电接收设备非法截获、传播或者利用涉及国家安全、公共安全以及单位和个人的信息。
直接禁止行为
-/
def check_f7d5f7ad694b_38 : Rule := ⟨.direct, "", "", "利用无线电接收设备非法截获、传播或者利用涉及国家安全、公共安全以及单位和个人的信息"⟩
theorem rule_f7d5f7ad694b_38 (e : Evidence) :
    review check_f7d5f7ad694b_38 e = .conflict ↔ conflictFacts check_f7d5f7ad694b_38 e :=
  conflict_iff check_f7d5f7ad694b_38 e
example : tests check_f7d5f7ad694b_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十九条（节选）　其他单位或者个人不得以任何形式从事无线电波监测活动。
直接禁止行为
-/
def check_f7d5f7ad694b_39 : Rule := ⟨.direct, "其他单位或者个人", "", "以任何形式从事无线电波监测活动"⟩
theorem rule_f7d5f7ad694b_39 (e : Evidence) :
    review check_f7d5f7ad694b_39 e = .conflict ↔ conflictFacts check_f7d5f7ad694b_39 e :=
  conflict_iff check_f7d5f7ad694b_39 e
example : tests check_f7d5f7ad694b_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十条（节选）　禁止生产、进口、销售不符合标准的机动车、非道路移动机械用燃料。
直接禁止行为
-/
def check_d42be48565b9_10 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车、非道路移动机械用燃料"⟩
theorem rule_d42be48565b9_10 (e : Evidence) :
    review check_d42be48565b9_10 e = .conflict ↔ conflictFacts check_d42be48565b9_10 e :=
  conflict_iff check_d42be48565b9_10 e
example : tests check_d42be48565b9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十一条（节选）　行驶的机动车不得排放黑烟等明显可视污染物。
直接禁止行为
-/
def check_d42be48565b9_11 : Rule := ⟨.direct, "行驶的机动车", "", "排放黑烟等明显可视污染物"⟩
theorem rule_d42be48565b9_11 (e : Evidence) :
    review check_d42be48565b9_11 e = .conflict ↔ conflictFacts check_d42be48565b9_11 e :=
  conflict_iff check_d42be48565b9_11 e
example : tests check_d42be48565b9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十二条（节选）　禁止生产、进口、销售大气污染物排放超过标准的机动车和非道路移动机械。
直接禁止行为
-/
def check_d42be48565b9_12 : Rule := ⟨.direct, "", "", "生产、进口、销售大气污染物排放超过标准的机动车和非道路移动机械"⟩
theorem rule_d42be48565b9_12 (e : Evidence) :
    review check_d42be48565b9_12 e = .conflict ↔ conflictFacts check_d42be48565b9_12 e :=
  conflict_iff check_d42be48565b9_12 e
example : tests check_d42be48565b9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十四条（节选）　禁止擅自拆除、破坏、停用、改装机动车和非道路移动机械污染控制装置。
擅自行为限制
-/
def check_d42be48565b9_14 : Rule := ⟨.unilateral, "", "擅自", "拆除、破坏、停用、改装机动车和非道路移动机械污染控制装置"⟩
theorem rule_d42be48565b9_14 (e : Evidence) :
    review check_d42be48565b9_14 e = .conflict ↔ conflictFacts check_d42be48565b9_14 e :=
  conflict_iff check_d42be48565b9_14 e
example : tests check_d42be48565b9_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十八条（节选）　禁止伪造、变造或者使用转让、转借、伪造、变造的机动车排放检验报告；
直接禁止行为
-/
def check_d42be48565b9_18 : Rule := ⟨.direct, "", "", "伪造、变造或者使用转让、转借、伪造、变造的机动车排放检验报告"⟩
theorem rule_d42be48565b9_18 (e : Evidence) :
    review check_d42be48565b9_18 e = .conflict ↔ conflictFacts check_d42be48565b9_18 e :=
  conflict_iff check_d42be48565b9_18 e
example : tests check_d42be48565b9_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十五条（节选）　生态环境主管部门或者其他负有监督管理职责的部门及其工作人员，不得干涉机动车所有人或者使用人选择排放检验机构和维修单位；
直接禁止行为
-/
def check_d42be48565b9_25 : Rule := ⟨.direct, "生态环境主管部门或者其他负有监督管理职责的部门及其工作人员，", "", "干涉机动车所有人或者使用人选择排放检验机构和维修单位"⟩
theorem rule_d42be48565b9_25 (e : Evidence) :
    review check_d42be48565b9_25 e = .conflict ↔ conflictFacts check_d42be48565b9_25 e :=
  conflict_iff check_d42be48565b9_25 e
example : tests check_d42be48565b9_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第六条（节选）　选举经费不得向村民摊派。
直接禁止行为
-/
def check_7844bf58a150_6 : Rule := ⟨.direct, "选举经费", "", "向村民摊派"⟩
theorem rule_7844bf58a150_6 (e : Evidence) :
    review check_7844bf58a150_6 e = .conflict ↔ conflictFacts check_7844bf58a150_6 e :=
  conflict_iff check_7844bf58a150_6 e
example : tests check_7844bf58a150_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第八条（节选）　村民选举委员会成员之间不得有近亲属关系。
直接禁止行为
-/
def check_7844bf58a150_8 : Rule := ⟨.direct, "村民选举委员会成员之间", "", "有近亲属关系"⟩
theorem rule_7844bf58a150_8 (e : Evidence) :
    review check_7844bf58a150_8 e = .conflict ↔ conflictFacts check_7844bf58a150_8 e :=
  conflict_iff check_7844bf58a150_8 e
example : tests check_7844bf58a150_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十一条（节选）　在村镇规划区内未经规划建设主管部门和有关部门批准，禁止进行采石取土、围填水面等改变地形地貌的活动。
须事先取得批准
-/
def check_19385eb33238_21 : Rule := ⟨.prior .approval, "在村镇规划区内未经规划建设主管部门和有关部门批准，", "未经规划建设主管部门和有关部门批准", "进行采石取土、围填水面等改变地形地貌的活动"⟩
theorem rule_19385eb33238_21 (e : Evidence) :
    review check_19385eb33238_21 e = .conflict ↔ conflictFacts check_19385eb33238_21 e :=
  conflict_iff check_19385eb33238_21 e
example : tests check_19385eb33238_21 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第十四条（节选）　回收处理残油废油不得直接或间接造成三湖水体污染。
直接禁止行为
-/
def check_bed2be018281_14 : Rule := ⟨.direct, "回收处理残油废油", "", "直接或间接造成三湖水体污染"⟩
theorem rule_bed2be018281_14 (e : Evidence) :
    review check_bed2be018281_14 e = .conflict ↔ conflictFacts check_bed2be018281_14 e :=
  conflict_iff check_bed2be018281_14 e
example : tests check_bed2be018281_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十条（节选）　近湖区内禁止堆放工业废渣及有毒有害废弃物。
直接禁止行为
-/
def check_bed2be018281_20 : Rule := ⟨.direct, "近湖区内", "", "堆放工业废渣及有毒有害废弃物"⟩
theorem rule_bed2be018281_20 (e : Evidence) :
    review check_bed2be018281_20 e = .conflict ↔ conflictFacts check_bed2be018281_20 e :=
  conflict_iff check_bed2be018281_20 e
example : tests check_bed2be018281_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十六条（节选）　在禁猎期内，禁止任何单位和个人进入保护区从事狩猎活动。
直接禁止行为
-/
def check_bed2be018281_26 : Rule := ⟨.direct, "在禁猎期内，", "", "任何单位和个人进入保护区从事狩猎活动"⟩
theorem rule_bed2be018281_26 (e : Evidence) :
    review check_bed2be018281_26 e = .conflict ↔ conflictFacts check_bed2be018281_26 e :=
  conflict_iff check_bed2be018281_26 e
example : tests check_bed2be018281_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第二十七条（节选）　远湖区内严禁毁林开垦耕地。
直接禁止行为
-/
def check_bed2be018281_27 : Rule := ⟨.direct, "远湖区内", "", "毁林开垦耕地"⟩
theorem rule_bed2be018281_27 (e : Evidence) :
    review check_bed2be018281_27 e = .conflict ↔ conflictFacts check_bed2be018281_27 e :=
  conflict_iff check_bed2be018281_27 e
example : tests check_bed2be018281_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第三十条（节选）　不得在主要河流两岸和铁路、高速公路、国道、省道两侧以及重要的生态景观周边的林地上从事采石、采砂、取土、种植人参以及非法建筑等活动。
直接禁止行为
-/
def check_ab302f4a14e9_30 : Rule := ⟨.direct, "", "", "在主要河流两岸和铁路、高速公路、国道、省道两侧以及重要的生态景观周边的林地上从事采石、采砂、取土、种植人参以及非法建筑等活动"⟩
theorem rule_ab302f4a14e9_30 (e : Evidence) :
    review check_ab302f4a14e9_30 e = .conflict ↔ conflictFacts check_ab302f4a14e9_30 e :=
  conflict_iff check_ab302f4a14e9_30 e
example : tests check_ab302f4a14e9_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第三十九条（节选）　县级以上人民政府林业和草原主管部门工作人员，不得从事和参与林木种子生产经营活动。
直接禁止行为
-/
def check_5ef15016643f_39 : Rule := ⟨.direct, "县级以上人民政府林业和草原主管部门工作人员，", "", "从事和参与林木种子生产经营活动"⟩
theorem rule_5ef15016643f_39 (e : Evidence) :
    review check_5ef15016643f_39 e = .conflict ↔ conflictFacts check_5ef15016643f_39 e :=
  conflict_iff check_5ef15016643f_39 e
example : tests check_5ef15016643f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十八条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_ba6f621dd53e_28 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_ba6f621dd53e_28 (e : Evidence) :
    review check_ba6f621dd53e_28 e = .conflict ↔ conflictFacts check_ba6f621dd53e_28 e :=
  conflict_iff check_ba6f621dd53e_28 e
example : tests check_ba6f621dd53e_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十一条（节选）　不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_ba6f621dd53e_31 : Rule := ⟨.direct, "不符合强制性标准的产品、服务，", "", "生产、销售、进口或者提供"⟩
theorem rule_ba6f621dd53e_31 (e : Evidence) :
    review check_ba6f621dd53e_31 e = .conflict ↔ conflictFacts check_ba6f621dd53e_31 e :=
  conflict_iff check_ba6f621dd53e_31 e
example : tests check_ba6f621dd53e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十一条（节选）　禁止随意砍伐树木进行木耳生产。
直接禁止行为
-/
def check_686679d1da66_21 : Rule := ⟨.direct, "", "", "随意砍伐树木进行木耳生产"⟩
theorem rule_686679d1da66_21 (e : Evidence) :
    review check_686679d1da66_21 e = .conflict ↔ conflictFacts check_686679d1da66_21 e :=
  conflict_iff check_686679d1da66_21 e
example : tests check_686679d1da66_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十五条（节选）　在森林防火期内，禁止在林区野外用火。
直接禁止行为
-/
def check_686679d1da66_25 : Rule := ⟨.direct, "在森林防火期内，", "", "在林区野外用火"⟩
theorem rule_686679d1da66_25 (e : Evidence) :
    review check_686679d1da66_25 e = .conflict ↔ conflictFacts check_686679d1da66_25 e :=
  conflict_iff check_686679d1da66_25 e
example : tests check_686679d1da66_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第二十九条（节选）　严禁毁林开垦、采石、采砂、取土以及破坏柳条和其他毁林行为。
直接禁止行为
-/
def check_686679d1da66_29 : Rule := ⟨.direct, "", "", "毁林开垦、采石、采砂、取土以及破坏柳条和其他毁林行为"⟩
theorem rule_686679d1da66_29 (e : Evidence) :
    review check_686679d1da66_29 e = .conflict ↔ conflictFacts check_686679d1da66_29 e :=
  conflict_iff check_686679d1da66_29 e
example : tests check_686679d1da66_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第三十一条（节选）　采集挖掘野生植物和果实，不得损坏树木。
直接禁止行为
-/
def check_686679d1da66_31 : Rule := ⟨.direct, "采集挖掘野生植物和果实，", "", "损坏树木"⟩
theorem rule_686679d1da66_31 (e : Evidence) :
    review check_686679d1da66_31 e = .conflict ↔ conflictFacts check_686679d1da66_31 e :=
  conflict_iff check_686679d1da66_31 e
example : tests check_686679d1da66_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第三十一条（节选）　森林防火期内，禁止在森林防火区内野外用火。
直接禁止行为
-/
def check_016e878c4211_31 : Rule := ⟨.direct, "森林防火期内，", "", "在森林防火区内野外用火"⟩
theorem rule_016e878c4211_31 (e : Evidence) :
    review check_016e878c4211_31 e = .conflict ↔ conflictFacts check_016e878c4211_31 e :=
  conflict_iff check_016e878c4211_31 e
example : tests check_016e878c4211_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十二条（节选）　没有健康证明的，托儿所和幼儿园不得接纳其入托或者入园。
直接禁止行为
-/
def check_ef929c25537b_22 : Rule := ⟨.direct, "没有健康证明的，托儿所和幼儿园", "", "接纳其入托或者入园"⟩
theorem rule_ef929c25537b_22 (e : Evidence) :
    review check_ef929c25537b_22 e = .conflict ↔ conflictFacts check_ef929c25537b_22 e :=
  conflict_iff check_ef929c25537b_22 e
example : tests check_ef929c25537b_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十四条（节选）　禁止新建、扩建、改建粘土砖生产项目。
直接禁止行为
-/
def check_c31abd5f85ef_34 : Rule := ⟨.direct, "", "", "新建、扩建、改建粘土砖生产项目"⟩
theorem rule_c31abd5f85ef_34 (e : Evidence) :
    review check_c31abd5f85ef_34 e = .conflict ↔ conflictFacts check_c31abd5f85ef_34 e :=
  conflict_iff check_c31abd5f85ef_34 e
example : tests check_c31abd5f85ef_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第九条（节选）　其他组织和个人不得向社会发布公众气象预报、气象灾害预警信息。
直接禁止行为
-/
def check_948b9a0cbd3d_9 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布公众气象预报、气象灾害预警信息"⟩
theorem rule_948b9a0cbd3d_9 (e : Evidence) :
    review check_948b9a0cbd3d_9 e = .conflict ↔ conflictFacts check_948b9a0cbd3d_9 e :=
  conflict_iff check_948b9a0cbd3d_9 e
example : tests check_948b9a0cbd3d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第十三条（节选）　其他组织和个人不得向社会公开发布气象预报和灾害性天气警报。
直接禁止行为
-/
def check_9f629c603d43_13 : Rule := ⟨.direct, "其他组织和个人", "", "向社会公开发布气象预报和灾害性天气警报"⟩
theorem rule_9f629c603d43_13 (e : Evidence) :
    review check_9f629c603d43_13 e = .conflict ↔ conflictFacts check_9f629c603d43_13 e :=
  conflict_iff check_9f629c603d43_13 e
example : tests check_9f629c603d43_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第三十九条（节选）　其他组织和个人不得向社会发布气象灾害预警信息。
直接禁止行为
-/
def check_fa80754e2ce7_39 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布气象灾害预警信息"⟩
theorem rule_fa80754e2ce7_39 (e : Evidence) :
    review check_fa80754e2ce7_39 e = .conflict ↔ conflictFacts check_fa80754e2ce7_39 e :=
  conflict_iff check_fa80754e2ce7_39 e
example : tests check_fa80754e2ce7_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十二条（节选）　禁止在二十度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_090c60e210c8_22 : Rule := ⟨.direct, "", "", "在二十度以上陡坡地开垦种植农作物"⟩
theorem rule_090c60e210c8_22 (e : Evidence) :
    review check_090c60e210c8_22 e = .conflict ↔ conflictFacts check_090c60e210c8_22 e :=
  conflict_iff check_090c60e210c8_22 e
example : tests check_090c60e210c8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十四条（节选）　禁止毁林、毁草开垦。
直接禁止行为
-/
def check_090c60e210c8_24 : Rule := ⟨.direct, "", "", "毁林、毁草开垦"⟩
theorem rule_090c60e210c8_24 (e : Evidence) :
    review check_090c60e210c8_24 e = .conflict ↔ conflictFacts check_090c60e210c8_24 e :=
  conflict_iff check_090c60e210c8_24 e
example : tests check_090c60e210c8_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十四条（节选）　禁止任何其他单位和个人向社会发布水文情报预报。
直接禁止行为
-/
def check_fdf66984b7a3_14 : Rule := ⟨.direct, "", "", "任何其他单位和个人向社会发布水文情报预报"⟩
theorem rule_fdf66984b7a3_14 (e : Evidence) :
    review check_fdf66984b7a3_14 e = .conflict ↔ conflictFacts check_fdf66984b7a3_14 e :=
  conflict_iff check_fdf66984b7a3_14 e
example : tests check_fdf66984b7a3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第二十九条（节选）　在水网工程管理范围内不得擅自设置与水网工程供水安全和运行调度无关的各类设施。
擅自行为限制
-/
def check_c24229e3dc52_29 : Rule := ⟨.unilateral, "在水网工程管理范围内", "擅自", "设置与水网工程供水安全和运行调度无关的各类设施"⟩
theorem rule_c24229e3dc52_29 (e : Evidence) :
    review check_c24229e3dc52_29 e = .conflict ↔ conflictFacts check_c24229e3dc52_29 e :=
  conflict_iff check_c24229e3dc52_29 e
example : tests check_c24229e3dc52_29 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十条（节选）　不符合水能资源开发利用规划的水能资源开发利用项目，有关部门不得审批或者核准。
直接禁止行为
-/
def check_a85a2dc4d327_10 : Rule := ⟨.direct, "不符合水能资源开发利用规划的水能资源开发利用项目，有关部门", "", "审批或者核准"⟩
theorem rule_a85a2dc4d327_10 (e : Evidence) :
    review check_a85a2dc4d327_10 e = .conflict ↔ conflictFacts check_a85a2dc4d327_10 e :=
  conflict_iff check_a85a2dc4d327_10 e
example : tests check_a85a2dc4d327_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十五条（节选）　禁止在禁采期、禁采区从事河道采砂活动。
直接禁止行为
-/
def check_01dab53e3469_35 : Rule := ⟨.direct, "", "", "在禁采期、禁采区从事河道采砂活动"⟩
theorem rule_01dab53e3469_35 (e : Evidence) :
    review check_01dab53e3469_35 e = .conflict ↔ conflictFacts check_01dab53e3469_35 e :=
  conflict_iff check_01dab53e3469_35 e
example : tests check_01dab53e3469_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十九条（节选）　未经许可，禁止任何单位和个人从事河道采砂活动。
须事先办理手续
-/
def check_01dab53e3469_39 : Rule := ⟨.prior .procedure, "未经许可，", "未经许可", "任何单位和个人从事河道采砂活动"⟩
theorem rule_01dab53e3469_39 (e : Evidence) :
    review check_01dab53e3469_39 e = .conflict ↔ conflictFacts check_01dab53e3469_39 e :=
  conflict_iff check_01dab53e3469_39 e
example : tests check_01dab53e3469_39 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四十二条（节选）　禁止买卖、伪造、涂改、出借、出租或者以其他方式非法转让采砂许可证。
直接禁止行为
-/
def check_01dab53e3469_42 : Rule := ⟨.direct, "", "", "买卖、伪造、涂改、出借、出租或者以其他方式非法转让采砂许可证"⟩
theorem rule_01dab53e3469_42 (e : Evidence) :
    review check_01dab53e3469_42 e = .conflict ↔ conflictFacts check_01dab53e3469_42 e :=
  conflict_iff check_01dab53e3469_42 e
example : tests check_01dab53e3469_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第九条（节选）　法律援助人员实施法律援助受法律保护，任何单位和个人不得侵害法律援助人员的合法权益。
直接禁止行为
-/
def check_b04da6b8ebff_9 : Rule := ⟨.direct, "法律援助人员实施法律援助受法律保护，任何单位和个人", "", "侵害法律援助人员的合法权益"⟩
theorem rule_b04da6b8ebff_9 (e : Evidence) :
    review check_b04da6b8ebff_9 e = .conflict ↔ conflictFacts check_b04da6b8ebff_9 e :=
  conflict_iff check_b04da6b8ebff_9 e
example : tests check_b04da6b8ebff_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十四条（节选）　不得擅自提高商品或者服务价格、增加收费项目。
擅自行为限制
-/
def check_e9cd50e8c94a_34 : Rule := ⟨.unilateral, "", "擅自", "提高商品或者服务价格、增加收费项目"⟩
theorem rule_e9cd50e8c94a_34 (e : Evidence) :
    review check_e9cd50e8c94a_34 e = .conflict ↔ conflictFacts check_e9cd50e8c94a_34 e :=
  conflict_iff check_e9cd50e8c94a_34 e
example : tests check_e9cd50e8c94a_34 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十七条（节选）　不得诱导、欺骗、强迫或者变相强迫消费者购买和接受经营者指定或者变向指定的商品或者服务；
直接禁止行为
-/
def check_e9cd50e8c94a_37 : Rule := ⟨.direct, "", "", "诱导、欺骗、强迫或者变相强迫消费者购买和接受经营者指定或者变向指定的商品或者服务"⟩
theorem rule_e9cd50e8c94a_37 (e : Evidence) :
    review check_e9cd50e8c94a_37 e = .conflict ↔ conflictFacts check_e9cd50e8c94a_37 e :=
  conflict_iff check_e9cd50e8c94a_37 e
example : tests check_e9cd50e8c94a_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十五条（节选）　集贸市场、商场等综合性经营场所经销清真食品的人员不得与经销清真禁忌食品的人员混岗、串岗。
直接禁止行为
-/
def check_218f4dce1bfa_15 : Rule := ⟨.direct, "集贸市场、商场等综合性经营场所经销清真食品的人员", "", "与经销清真禁忌食品的人员混岗、串岗"⟩
theorem rule_218f4dce1bfa_15 (e : Evidence) :
    review check_218f4dce1bfa_15 e = .conflict ↔ conflictFacts check_218f4dce1bfa_15 e :=
  conflict_iff check_218f4dce1bfa_15 e
example : tests check_218f4dce1bfa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第十一条（节选）　禁止使用不符合产品质量标准或者含有毒有害物质的饲料、饲料添加剂、药品。
直接禁止行为
-/
def check_cd30c5ab4628_11 : Rule := ⟨.direct, "", "", "使用不符合产品质量标准或者含有毒有害物质的饲料、饲料添加剂、药品"⟩
theorem rule_cd30c5ab4628_11 (e : Evidence) :
    review check_cd30c5ab4628_11 e = .conflict ↔ conflictFacts check_cd30c5ab4628_11 e :=
  conflict_iff check_cd30c5ab4628_11 e
example : tests check_cd30c5ab4628_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十五条（节选）　禁止使用小于规定最小网目尺寸的渔具进行捕捞。
直接禁止行为
-/
def check_cd30c5ab4628_25 : Rule := ⟨.direct, "", "", "使用小于规定最小网目尺寸的渔具进行捕捞"⟩
theorem rule_cd30c5ab4628_25 (e : Evidence) :
    review check_cd30c5ab4628_25 e = .conflict ↔ conflictFacts check_cd30c5ab4628_25 e :=
  conflict_iff check_cd30c5ab4628_25 e
example : tests check_cd30c5ab4628_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十条（节选）　禁止围湖、围库造田。
直接禁止行为
-/
def check_cd30c5ab4628_30 : Rule := ⟨.direct, "", "", "围湖、围库造田"⟩
theorem rule_cd30c5ab4628_30 (e : Evidence) :
    review check_cd30c5ab4628_30 e = .conflict ↔ conflictFacts check_cd30c5ab4628_30 e :=
  conflict_iff check_cd30c5ab4628_30 e
example : tests check_cd30c5ab4628_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十一条（节选）　国有水域中的鱼、虾、蟹、贝的自然产卵场、索饵场、越冬场及重要的洄游通道等，不得划作养殖场所。
直接禁止行为
-/
def check_cd30c5ab4628_31 : Rule := ⟨.direct, "国有水域中的鱼、虾、蟹、贝的自然产卵场、索饵场、越冬场及重要的洄游通道等，", "", "划作养殖场所"⟩
theorem rule_cd30c5ab4628_31 (e : Evidence) :
    review check_cd30c5ab4628_31 e = .conflict ↔ conflictFacts check_cd30c5ab4628_31 e :=
  conflict_iff check_cd30c5ab4628_31 e
example : tests check_cd30c5ab4628_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第三十五条（节选）　禁止向自然水域和人工增殖水域放生有害的水生动物。
直接禁止行为
-/
def check_cd30c5ab4628_35 : Rule := ⟨.direct, "", "", "向自然水域和人工增殖水域放生有害的水生动物"⟩
theorem rule_cd30c5ab4628_35 (e : Evidence) :
    review check_cd30c5ab4628_35 e = .conflict ↔ conflictFacts check_cd30c5ab4628_35 e :=
  conflict_iff check_cd30c5ab4628_35 e
example : tests check_cd30c5ab4628_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第八条（节选）　城市新区开发、旧城改造、道路建设不得占用燃气发展规划预留的燃气设施建设用地。
直接禁止行为
-/
def check_9211ee88d043_8 : Rule := ⟨.direct, "城市新区开发、旧城改造、道路建设", "", "占用燃气发展规划预留的燃气设施建设用地"⟩
theorem rule_9211ee88d043_8 (e : Evidence) :
    review check_9211ee88d043_8 e = .conflict ↔ conflictFacts check_9211ee88d043_8 e :=
  conflict_iff check_9211ee88d043_8 e
example : tests check_9211ee88d043_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
