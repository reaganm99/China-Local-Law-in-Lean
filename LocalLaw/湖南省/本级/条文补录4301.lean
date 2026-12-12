import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第十九条（节选）　经营者不得有下列价格垄断行为：（一）经营者之间以排除、限制竞争的协议、决定或者其他协同行为，统一确定、维持、变更价格，在招标投标或者拍卖活动中操纵价格，通过限制产量、供应量操纵价格；（二）直接或者间接强迫交易相对人接受不公平的交易价格，或者向经销商强制限定其转售价格；（三）在提供相同商品和服务时，对条件相同的交易对象实行价格差别待遇；（四）强制或者变相强制消费者购买指定商品或者接受指定服务，并收取费用；（五）其他价格垄断行为。
逐项禁令核对
-/
def check_44b241a4025d_19 : Rule := ⟨.prohibition, "经营者不得有下列价格垄断行为：", ["经营者之间以排除、限制竞争的协议、决定或者其他协同行为，统一确定、维持、变更价格，在招标投标或者拍卖活动中操纵价格，通过限制产量、供应量操纵价格", "直接或者间接强迫交易相对人接受不公平的交易价格，或者向经销商强制限定其转售价格", "在提供相同商品和服务时，对条件相同的交易对象实行价格差别待遇", "强制或者变相强制消费者购买指定商品或者接受指定服务，并收取费用", "其他价格垄断行为"]⟩
theorem rule_44b241a4025d_19 (e : Evidence) (k : Nat) (s : String) (h : check_44b241a4025d_19.items[k]? = some s) :
    (review check_44b241a4025d_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44b241a4025d_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_44b241a4025d_19 e k s h, applicable check_44b241a4025d_19 e k s h⟩
example : probes check_44b241a4025d_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十条（节选）　经营者不得有下列价格欺诈行为：（一）标示的商品品名、产地、规格、等级、质地、计价单位、价格或者服务项目、收费标准等有关内容与实际不符的；（二）对同一商品或者服务，在同一交易场所同时使用两种标价签或者价目表，以低价招徕顾客并以高价进行结算的；（三）使用欺骗性或者误导性的语言、文字、图片、计量单位等标价，标示虚假的市场最低价、出厂价、批发价、特价、极品价等价格，诱导他人与其交易的；（四）发布虚假折扣信息，虚构原价，虚构降价原因的；（五）销售处理商品时，不标示处理品和处理品价格的；（六）采取价外馈赠方式，不如实标示馈赠物品的；（七）商品和服务带有价格附加条件时，不标示或者含糊标示附加条件的；（八）不履行或者不完全履行收购、销售商品和提供服务前的价格承诺，或者将免费服务转为有偿服务的；（九）商品和服务的数量、质量与价格不符的；（十）谎称收购、销售价格高于或者低于其他经营者的收购、销售价格，诱骗消费者或者经营者与其进行交易的；（十一）其他价格欺诈行为。
逐项禁令核对
-/
def check_44b241a4025d_20 : Rule := ⟨.prohibition, "经营者不得有下列价格欺诈行为：", ["标示的商品品名、产地、规格、等级、质地、计价单位、价格或者服务项目、收费标准等有关内容与实际不符的", "对同一商品或者服务，在同一交易场所同时使用两种标价签或者价目表，以低价招徕顾客并以高价进行结算的", "使用欺骗性或者误导性的语言、文字、图片、计量单位等标价，标示虚假的市场最低价、出厂价、批发价、特价、极品价等价格，诱导他人与其交易的", "发布虚假折扣信息，虚构原价，虚构降价原因的", "销售处理商品时，不标示处理品和处理品价格的", "采取价外馈赠方式，不如实标示馈赠物品的", "商品和服务带有价格附加条件时，不标示或者含糊标示附加条件的", "不履行或者不完全履行收购、销售商品和提供服务前的价格承诺，或者将免费服务转为有偿服务的", "商品和服务的数量、质量与价格不符的", "谎称收购、销售价格高于或者低于其他经营者的收购、销售价格，诱骗消费者或者经营者与其进行交易的", "其他价格欺诈行为"]⟩
theorem rule_44b241a4025d_20 (e : Evidence) (k : Nat) (s : String) (h : check_44b241a4025d_20.items[k]? = some s) :
    (review check_44b241a4025d_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44b241a4025d_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_44b241a4025d_20 e k s h, applicable check_44b241a4025d_20 e k s h⟩
example : probes check_44b241a4025d_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十二条（节选）　经营者不得有下列哄抬价格的行为：（一）捏造、散布涨价信息；（二）恶意囤积；（三）其他哄抬价格的行为。
逐项禁令核对
-/
def check_44b241a4025d_22 : Rule := ⟨.prohibition, "经营者不得有下列哄抬价格的行为：", ["捏造、散布涨价信息", "恶意囤积", "其他哄抬价格的行为"]⟩
theorem rule_44b241a4025d_22 (e : Evidence) (k : Nat) (s : String) (h : check_44b241a4025d_22.items[k]? = some s) :
    (review check_44b241a4025d_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_44b241a4025d_22 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_44b241a4025d_22 e k s h, applicable check_44b241a4025d_22 e k s h⟩
example : probes check_44b241a4025d_22 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第二十二条（节选）　人力资源和社会保障部门实施劳动保障监察，可以采取下列调查、检查措施：（一）进入被检查单位的生产、经营、工作场所进行检查；（二）就调查、检查事项询问有关人员；（三）要求被检查单位提供与调查、检查事项相关的文件资料，并作出解释和说明，必要时可以发出调查询问书；（四）采取记录、录音、录像、照相和复制等方式依法收集与劳动保障监察有关的情况和资料；（五）委托会计师事务所对被检查单位工资支付、缴纳社会保险费的情况进行审计；（六）法律、法规规定可以采取的其他调查、检查措施。
逐项权限核对
-/
def check_869b89dc5a13_22 : Rule := ⟨.option, "人力资源和社会保障部门实施劳动保障监察，可以采取下列调查、检查措施：", ["进入被检查单位的生产、经营、工作场所进行检查", "就调查、检查事项询问有关人员", "要求被检查单位提供与调查、检查事项相关的文件资料，并作出解释和说明，必要时可以发出调查询问书", "采取记录、录音、录像、照相和复制等方式依法收集与劳动保障监察有关的情况和资料", "委托会计师事务所对被检查单位工资支付、缴纳社会保险费的情况进行审计", "法律、法规规定可以采取的其他调查、检查措施"]⟩
theorem rule_869b89dc5a13_22 (e : Evidence) (k : Nat) (s : String) (h : check_869b89dc5a13_22.items[k]? = some s) :
    (review check_869b89dc5a13_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_869b89dc5a13_22 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_869b89dc5a13_22 e k s h, applicable check_869b89dc5a13_22 e k s h⟩
example : probes check_869b89dc5a13_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第十六条（节选）　禁止在南岳衡山风景名胜区核心景区和其他景区的景观单元内从事下列活动：（一）自由放牧；（二）新建或者扩建除保护性、游览性基础设施以外的宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建设项目。
逐项禁令核对
-/
def check_2190882a59d1_16 : Rule := ⟨.prohibition, "禁止在南岳衡山风景名胜区核心景区和其他景区的景观单元内从事下列活动：", ["自由放牧", "新建或者扩建除保护性、游览性基础设施以外的宾馆、招待所、培训中心、疗养院以及与风景名胜资源保护无关的其他建设项目"]⟩
theorem rule_2190882a59d1_16 (e : Evidence) (k : Nat) (s : String) (h : check_2190882a59d1_16.items[k]? = some s) :
    (review check_2190882a59d1_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2190882a59d1_16 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_2190882a59d1_16 e k s h, applicable check_2190882a59d1_16 e k s h⟩
example : probes check_2190882a59d1_16 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19d8e983ea8
原文节选
第二十五条（节选）　机场地区禁止下列违反绿化管理规定的行为：（一）非法侵占绿地、林地；（二）擅自变更绿地、林地用途；（三）临时使用绿地、林地不按照规定的时间归还；（四）损坏园林绿化设施；（五）非法移植、采伐树木；（六）其他违反法律、法规和规章有关绿化管理的行为。
逐项禁令核对
-/
def check_98fe292538e0_25 : Rule := ⟨.prohibition, "机场地区禁止下列违反绿化管理规定的行为：", ["非法侵占绿地、林地", "擅自变更绿地、林地用途", "临时使用绿地、林地不按照规定的时间归还", "损坏园林绿化设施", "非法移植、采伐树木", "其他违反法律、法规和规章有关绿化管理的行为"]⟩
theorem rule_98fe292538e0_25 (e : Evidence) (k : Nat) (s : String) (h : check_98fe292538e0_25.items[k]? = some s) :
    (review check_98fe292538e0_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_98fe292538e0_25 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_98fe292538e0_25 e k s h, applicable check_98fe292538e0_25 e k s h⟩
example : probes check_98fe292538e0_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十三条（节选）　消费者权益保护委员会履行下列公益性职责：（一）宣传保护消费者合法权益的法律、法规、规章，开展消费教育；（二）对商品和服务的质量、价格、售后服务等进行调查、比较和分析，为消费者提供消费信息和咨询服务；（三）向经营者提出完善保护消费者合法权益措施的意见，向消费者发出消费警示；（四）免费受理、处理消费者的投诉，就消费争议进行调解，调解不成的，支持消费者依法申请仲裁或者提起诉讼；（五）推动跨区域消费争议解决，促进消费信息互通共享；（六）《中华人民共和国消费者权益保护法》规定的其他职责。
逐项分工核对
-/
def check_9719d3949c56_53 : Rule := ⟨.responsibility, "消费者权益保护委员会履行下列公益性职责：", ["宣传保护消费者合法权益的法律、法规、规章，开展消费教育", "对商品和服务的质量、价格、售后服务等进行调查、比较和分析，为消费者提供消费信息和咨询服务", "向经营者提出完善保护消费者合法权益措施的意见，向消费者发出消费警示", "免费受理、处理消费者的投诉，就消费争议进行调解，调解不成的，支持消费者依法申请仲裁或者提起诉讼", "推动跨区域消费争议解决，促进消费信息互通共享", "《中华人民共和国消费者权益保护法》规定的其他职责"]⟩
theorem rule_9719d3949c56_53 (e : Evidence) (k : Nat) (s : String) (h : check_9719d3949c56_53.items[k]? = some s) :
    (review check_9719d3949c56_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9719d3949c56_53 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_9719d3949c56_53 e k s h, applicable check_9719d3949c56_53 e k s h⟩
example : probes check_9719d3949c56_53 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十五条（节选）　物业服务企业在物业服务活动中享有下列权利：（一）根据法律、法规规定和物业服务合同约定，对物业及物业管理区域内的环境、秩序进行管理；（二）依照国家、省有关规定和物业服务合同约定收取物业服务费；（三）劝阻、制止损害物业、妨碍物业管理区域秩序和其他损害业主利益的行为；（四）法律、法规规定和物业服务合同约定以及业主大会授予的其他权利。
逐项权利核对
-/
def check_f6cb45b649f8_35 : Rule := ⟨.right, "物业服务企业在物业服务活动中享有下列权利：", ["根据法律、法规规定和物业服务合同约定，对物业及物业管理区域内的环境、秩序进行管理", "依照国家、省有关规定和物业服务合同约定收取物业服务费", "劝阻、制止损害物业、妨碍物业管理区域秩序和其他损害业主利益的行为", "法律、法规规定和物业服务合同约定以及业主大会授予的其他权利"]⟩
theorem rule_f6cb45b649f8_35 (e : Evidence) (k : Nat) (s : String) (h : check_f6cb45b649f8_35.items[k]? = some s) :
    (review check_f6cb45b649f8_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f6cb45b649f8_35 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_f6cb45b649f8_35 e k s h, applicable check_f6cb45b649f8_35 e k s h⟩
example : probes check_f6cb45b649f8_35 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第二十一条（节选）　任何单位和个人不得在已建架空电力线路的保护区内实施下列行为：（一）增加被架空电力线路跨越的建、构筑物高度，危及电力设施安全；（二）在架空电力线路下堆砌物体，危及电力设施安全；（三）实施影响导线对地安全距离的填埋、铺垫，危及电力设施安全。
逐项禁令核对
-/
def check_bde946273f03_21 : Rule := ⟨.prohibition, "任何单位和个人不得在已建架空电力线路的保护区内实施下列行为：", ["增加被架空电力线路跨越的建、构筑物高度，危及电力设施安全", "在架空电力线路下堆砌物体，危及电力设施安全", "实施影响导线对地安全距离的填埋、铺垫，危及电力设施安全"]⟩
theorem rule_bde946273f03_21 (e : Evidence) (k : Nat) (s : String) (h : check_bde946273f03_21.items[k]? = some s) :
    (review check_bde946273f03_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bde946273f03_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bde946273f03_21 e k s h, applicable check_bde946273f03_21 e k s h⟩
example : probes check_bde946273f03_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第十八条（节选）　在社会信用信息征集、提供、披露、应用过程中，任何单位和个人不得实施下列行为：（一）虚构、篡改、违规删除社会信用信息;（二）泄露涉及国家秘密、商业秘密、个人隐私的社会信用信息;（三）非法获取、出售社会信用信息;（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_891491d45673_18 : Rule := ⟨.prohibition, "在社会信用信息征集、提供、披露、应用过程中，任何单位和个人不得实施下列行为：", ["虚构、篡改、违规删除社会信用信息", "泄露涉及国家秘密、商业秘密、个人隐私的社会信用信息", "非法获取、出售社会信用信息", "法律、法规禁止的其他行为"]⟩
theorem rule_891491d45673_18 (e : Evidence) (k : Nat) (s : String) (h : check_891491d45673_18.items[k]? = some s) :
    (review check_891491d45673_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_891491d45673_18 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_891491d45673_18 e k s h, applicable check_891491d45673_18 e k s h⟩
example : probes check_891491d45673_18 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十四条（节选）　预算草案初步方案应当主要包括下列内容：（一）贯彻落实国家以及本地区国民经济和社会发展重大方针政策、决策部署的主要情况；（二）一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算安排情况；（三）部门预算草案；（四）重点支出和重大投资项目预算安排的政策依据、标准；（五）转移支付资金安排情况；（六）专项资金绩效目标情况；（七）地方政府债务情况；（八）基本支出保障情况；（九）其他与预算有关的重要情况。
逐项履行核对
-/
def check_7f6c61f49d03_14 : Rule := ⟨.duty, "预算草案初步方案应当主要包括下列内容：", ["贯彻落实国家以及本地区国民经济和社会发展重大方针政策、决策部署的主要情况", "一般公共预算、政府性基金预算、国有资本经营预算、社会保险基金预算安排情况", "部门预算草案", "重点支出和重大投资项目预算安排的政策依据、标准", "转移支付资金安排情况", "专项资金绩效目标情况", "地方政府债务情况", "基本支出保障情况", "其他与预算有关的重要情况"]⟩
theorem rule_7f6c61f49d03_14 (e : Evidence) (k : Nat) (s : String) (h : check_7f6c61f49d03_14.items[k]? = some s) :
    (review check_7f6c61f49d03_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7f6c61f49d03_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_7f6c61f49d03_14 e k s h, applicable check_7f6c61f49d03_14 e k s h⟩
example : probes check_7f6c61f49d03_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
