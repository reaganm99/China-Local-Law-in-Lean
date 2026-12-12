import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）获得依法执行代表职务所需的信息和各项保障；（七）法律规定的其他权利。
逐项权利核对
-/
def check_2b47bed82cb9_3 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "获得依法执行代表职务所需的信息和各项保障", "法律规定的其他权利"]⟩
theorem rule_2b47bed82cb9_3 (e : Evidence) (k : Nat) (s : String) (h : check_2b47bed82cb9_3.items[k]? = some s) :
    (review check_2b47bed82cb9_3 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b47bed82cb9_3 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2b47bed82cb9_3 e k s h, applicable check_2b47bed82cb9_3 e k s h⟩
example : probes check_2b47bed82cb9_3 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十八条（节选）　农民专业合作社应当为每个成员设立成员账户，主要记载下列内容：（一）该成员的出资额；（二）量化为该成员的公积金份额；（三）该成员与本社的交易量（额）；（四）接受财政直接补助和他人捐赠形成的财产量化份额；（五）从农民专业合作社得到的盈余返还和剩余盈余分配金额。
逐项履行核对
-/
def check_9c84d3cee64d_18 : Rule := ⟨.duty, "农民专业合作社应当为每个成员设立成员账户，主要记载下列内容：", ["该成员的出资额", "量化为该成员的公积金份额", "该成员与本社的交易量（额）", "接受财政直接补助和他人捐赠形成的财产量化份额", "从农民专业合作社得到的盈余返还和剩余盈余分配金额"]⟩
theorem rule_9c84d3cee64d_18 (e : Evidence) (k : Nat) (s : String) (h : check_9c84d3cee64d_18.items[k]? = some s) :
    (review check_9c84d3cee64d_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9c84d3cee64d_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9c84d3cee64d_18 e k s h, applicable check_9c84d3cee64d_18 e k s h⟩
example : probes check_9c84d3cee64d_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第八条（节选）　教师享有下列权利：（一）进行教育教学活动，开展教育教学改革和实验；（二）从事科学研究、学术交流，参加专业的学术团体，在学术活动中充分发表意见；（三）指导学生的学习和发展，评定学生的品行和学业成绩；（四）按时获取工资报酬，享受国家规定的福利待遇以及寒暑假的带薪休假；（五）对学校教育教学、管理工作和教育行政部门的工作提出意见和建议，通过教职工代表大会或者其他形式，参与学校的民主管理；（六）参加进修或者其他方式的培训。
逐项权利核对
-/
def check_76e25cb8a3bc_8 : Rule := ⟨.right, "教师享有下列权利：", ["进行教育教学活动，开展教育教学改革和实验", "从事科学研究、学术交流，参加专业的学术团体，在学术活动中充分发表意见", "指导学生的学习和发展，评定学生的品行和学业成绩", "按时获取工资报酬，享受国家规定的福利待遇以及寒暑假的带薪休假", "对学校教育教学、管理工作和教育行政部门的工作提出意见和建议，通过教职工代表大会或者其他形式，参与学校的民主管理", "参加进修或者其他方式的培训"]⟩
theorem rule_76e25cb8a3bc_8 (e : Evidence) (k : Nat) (s : String) (h : check_76e25cb8a3bc_8.items[k]? = some s) :
    (review check_76e25cb8a3bc_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_76e25cb8a3bc_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_76e25cb8a3bc_8 e k s h, applicable check_76e25cb8a3bc_8 e k s h⟩
example : probes check_76e25cb8a3bc_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三十三条（节选）　请求管理专利工作的部门调解、处理专利纠纷，必须符合下列条件:（一）请求人与专利纠纷有直接利害关系;（二）有明确的被请求人和具体的请求事项、事实根据;（三）当事人无仲裁协议并且一方当事人未向人民法院提起诉讼;（四）属于管理专利工作的部门案件管辖范围。
逐项履行核对
-/
def check_f1f6318e690d_33 : Rule := ⟨.duty, "请求管理专利工作的部门调解、处理专利纠纷，必须符合下列条件:", ["请求人与专利纠纷有直接利害关系", "有明确的被请求人和具体的请求事项、事实根据", "当事人无仲裁协议并且一方当事人未向人民法院提起诉讼", "属于管理专利工作的部门案件管辖范围"]⟩
theorem rule_f1f6318e690d_33 (e : Evidence) (k : Nat) (s : String) (h : check_f1f6318e690d_33.items[k]? = some s) :
    (review check_f1f6318e690d_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f1f6318e690d_33 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f1f6318e690d_33 e k s h, applicable check_f1f6318e690d_33 e k s h⟩
example : probes check_f1f6318e690d_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十六条（节选）　当事人在人民调解活动中享有下列权利：（一）自主决定接受、不接受或者退出调解；（二）委托代理人参加调解；（三）表达真实意愿，提出要求；（四）自愿达成调解协议。
逐项权利核对
-/
def check_93e482a949c5_16 : Rule := ⟨.right, "当事人在人民调解活动中享有下列权利：", ["自主决定接受、不接受或者退出调解", "委托代理人参加调解", "表达真实意愿，提出要求", "自愿达成调解协议"]⟩
theorem rule_93e482a949c5_16 (e : Evidence) (k : Nat) (s : String) (h : check_93e482a949c5_16.items[k]? = some s) :
    (review check_93e482a949c5_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_93e482a949c5_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_93e482a949c5_16 e k s h, applicable check_93e482a949c5_16 e k s h⟩
example : probes check_93e482a949c5_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十一条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）向他人转让该科技成果；（三）许可他人使用该科技成果；（四）以该科技成果作为合作条件，与他人共同实施转化；（五）以该科技成果作价投资，折算股份或者出资比例；（六）其他协商确定的方式。
逐项权限核对
-/
def check_f0cd6d75015f_21 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_f0cd6d75015f_21 (e : Evidence) (k : Nat) (s : String) (h : check_f0cd6d75015f_21.items[k]? = some s) :
    (review check_f0cd6d75015f_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f0cd6d75015f_21 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_f0cd6d75015f_21 e k s h, applicable check_f0cd6d75015f_21 e k s h⟩
example : probes check_f0cd6d75015f_21 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第五十条（节选）　读者在公共图书馆内享有下列权利：（一）平等获取信息和知识；（二）免费、平等获得公共图书馆基本服务；（三）向公共图书馆或者文化主管部门提出建议和意见；（四）依照有关规定获得公共图书馆提供的其他服务。
逐项权利核对
-/
def check_34b61cae5968_50 : Rule := ⟨.right, "读者在公共图书馆内享有下列权利：", ["平等获取信息和知识", "免费、平等获得公共图书馆基本服务", "向公共图书馆或者文化主管部门提出建议和意见", "依照有关规定获得公共图书馆提供的其他服务"]⟩
theorem rule_34b61cae5968_50 (e : Evidence) (k : Nat) (s : String) (h : check_34b61cae5968_50.items[k]? = some s) :
    (review check_34b61cae5968_50 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_34b61cae5968_50 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_34b61cae5968_50 e k s h, applicable check_34b61cae5968_50 e k s h⟩
example : probes check_34b61cae5968_50 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第十九条（节选）　严禁任何单位和个人实施下列行为：（一）在城市道路和县、乡公路及村主要道路上堆放土石、柴草、树木、稻谷等，造成道路阻塞，妨碍消防车通行;（二）占用、堵塞或者封闭消防车通道，妨碍消防车通行；（三）在消防车通道设置固定隔离桩、栏杆等障碍设施或者在其净空四米以下设置广告牌、管线等障碍物;（四）占用消防车登高操作场地或者在消防车登高操作场地设置妨碍消防车操作的障碍物；（五）其他妨碍消防车通行或者操作的行为。
逐项禁令核对
-/
def check_bb0f49ef4a59_19 : Rule := ⟨.prohibition, "严禁任何单位和个人实施下列行为：", ["在城市道路和县、乡公路及村主要道路上堆放土石、柴草、树木、稻谷等，造成道路阻塞，妨碍消防车通行", "占用、堵塞或者封闭消防车通道，妨碍消防车通行", "在消防车通道设置固定隔离桩、栏杆等障碍设施或者在其净空四米以下设置广告牌、管线等障碍物", "占用消防车登高操作场地或者在消防车登高操作场地设置妨碍消防车操作的障碍物", "其他妨碍消防车通行或者操作的行为"]⟩
theorem rule_bb0f49ef4a59_19 (e : Evidence) (k : Nat) (s : String) (h : check_bb0f49ef4a59_19.items[k]? = some s) :
    (review check_bb0f49ef4a59_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bb0f49ef4a59_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_bb0f49ef4a59_19 e k s h, applicable check_bb0f49ef4a59_19 e k s h⟩
example : probes check_bb0f49ef4a59_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十四条（节选）　禁止在农村公路及其用地范围内从事下列活动：（一）非法设卡、收费；（二）挖砂、采石、取土、挖沟引水、采空作业；（三）摆摊设点、堆放物品、倾倒垃圾、设置障碍或者利用公路边沟排放污物；（四）打场晒粮、种植作物、焚烧物品；（五）法律、法规规定的其他损坏、污染农村公路和影响农村公路畅通的活动。
逐项禁令核对
-/
def check_a98e25c936a4_34 : Rule := ⟨.prohibition, "禁止在农村公路及其用地范围内从事下列活动：", ["非法设卡、收费", "挖砂、采石、取土、挖沟引水、采空作业", "摆摊设点、堆放物品、倾倒垃圾、设置障碍或者利用公路边沟排放污物", "打场晒粮、种植作物、焚烧物品", "法律、法规规定的其他损坏、污染农村公路和影响农村公路畅通的活动"]⟩
theorem rule_a98e25c936a4_34 (e : Evidence) (k : Nat) (s : String) (h : check_a98e25c936a4_34.items[k]? = some s) :
    (review check_a98e25c936a4_34 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a98e25c936a4_34 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a98e25c936a4_34 e k s h, applicable check_a98e25c936a4_34 e k s h⟩
example : probes check_a98e25c936a4_34 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第十一条（节选）　农村集体经济组织成员享有下列权利：（一）具有完全民事行为能力的成员享有选举权和被选举权；（二）按照法律、法规和组织章程规定行使表决权；（三）本集体经济组织集体资产收益分配权；（四）监督本集体经济组织集体资产经营管理活动、提出意见和建议；（五）查阅、复制本集体经济组织相关资料；（六）参与本集体经济组织的生产经营和管理活动，优先在本集体经济组织就业以及参加社会保障的权利；（七）接受本集体经济组织提供的公共服务、集体福利；（八）法律、法规和组织章程规定的其他权利。
逐项权利核对
-/
def check_54a20cbc41e7_11 : Rule := ⟨.right, "农村集体经济组织成员享有下列权利：", ["具有完全民事行为能力的成员享有选举权和被选举权", "按照法律、法规和组织章程规定行使表决权", "本集体经济组织集体资产收益分配权", "监督本集体经济组织集体资产经营管理活动、提出意见和建议", "查阅、复制本集体经济组织相关资料", "参与本集体经济组织的生产经营和管理活动，优先在本集体经济组织就业以及参加社会保障的权利", "接受本集体经济组织提供的公共服务、集体福利", "法律、法规和组织章程规定的其他权利"]⟩
theorem rule_54a20cbc41e7_11 (e : Evidence) (k : Nat) (s : String) (h : check_54a20cbc41e7_11.items[k]? = some s) :
    (review check_54a20cbc41e7_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_54a20cbc41e7_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_54a20cbc41e7_11 e k s h, applicable check_54a20cbc41e7_11 e k s h⟩
example : probes check_54a20cbc41e7_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十五条（节选）　农村集体经济组织应当制定组织章程，载明下列事项：（一）组织名称、住所、资产情况；（二）成员身份取得、丧失的条件和程序以及成员权利义务；（三）组织机构及其产生办法、职权、议事规则；（四）成员代表大会的成立及其职责，成员代表的产生、数量、构成、任期以及成员代表大会的议事规则；（五）资产经营、财务管理和收益分配等制度和弥补亏损方案；（六）章程修改及组织变更、注销处理程序；（七）公开制度；（八）其他需要规定的事项。
逐项履行核对
-/
def check_54a20cbc41e7_25 : Rule := ⟨.duty, "农村集体经济组织应当制定组织章程，载明下列事项：", ["组织名称、住所、资产情况", "成员身份取得、丧失的条件和程序以及成员权利义务", "组织机构及其产生办法、职权、议事规则", "成员代表大会的成立及其职责，成员代表的产生、数量、构成、任期以及成员代表大会的议事规则", "资产经营、财务管理和收益分配等制度和弥补亏损方案", "章程修改及组织变更、注销处理程序", "公开制度", "其他需要规定的事项"]⟩
theorem rule_54a20cbc41e7_25 (e : Evidence) (k : Nat) (s : String) (h : check_54a20cbc41e7_25.items[k]? = some s) :
    (review check_54a20cbc41e7_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_54a20cbc41e7_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_54a20cbc41e7_25 e k s h, applicable check_54a20cbc41e7_25 e k s h⟩
example : probes check_54a20cbc41e7_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二十二条（节选）　司法鉴定人依法开展司法鉴定活动，享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等；（二）要求鉴定委托人提供鉴定所需要的鉴定材料；（三）进行鉴定所必需的勘查、检验、检查、检测和模拟实验等；（四）拒绝接受不合法、不具备鉴定条件或者超出登记执业类别的鉴定业务；（五）拒绝解决、回答与鉴定无关的问题；（六）鉴定意见不一致时，保留不同意见；（七）接受教育培训；（八）获得合法报酬和出庭保障费用等；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_7268988f6dfc_22 : Rule := ⟨.right, "司法鉴定人依法开展司法鉴定活动，享有下列权利：", ["了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等", "要求鉴定委托人提供鉴定所需要的鉴定材料", "进行鉴定所必需的勘查、检验、检查、检测和模拟实验等", "拒绝接受不合法、不具备鉴定条件或者超出登记执业类别的鉴定业务", "拒绝解决、回答与鉴定无关的问题", "鉴定意见不一致时，保留不同意见", "接受教育培训", "获得合法报酬和出庭保障费用等", "法律、法规规定的其他权利"]⟩
theorem rule_7268988f6dfc_22 (e : Evidence) (k : Nat) (s : String) (h : check_7268988f6dfc_22.items[k]? = some s) :
    (review check_7268988f6dfc_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7268988f6dfc_22 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7268988f6dfc_22 e k s h, applicable check_7268988f6dfc_22 e k s h⟩
example : probes check_7268988f6dfc_22 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十一条（节选）　执法部门在执法过程中，可以依法定程序采取下列措施：（一）进入现场进行检查，可以要求被检查单位和个人说明情况，提供有关资料；（二）查阅、调阅、复制、拍摄有关证据材料和物品；（三）依法拆除违反城市规划建设、不符合城市容貌标准、环境卫生标准的建筑物、构筑物或者设施；（四）法律、法规、规章规定的其他措施。
逐项权限核对
-/
def check_4e3d0b87b23a_21 : Rule := ⟨.option, "执法部门在执法过程中，可以依法定程序采取下列措施：", ["进入现场进行检查，可以要求被检查单位和个人说明情况，提供有关资料", "查阅、调阅、复制、拍摄有关证据材料和物品", "依法拆除违反城市规划建设、不符合城市容貌标准、环境卫生标准的建筑物、构筑物或者设施", "法律、法规、规章规定的其他措施"]⟩
theorem rule_4e3d0b87b23a_21 (e : Evidence) (k : Nat) (s : String) (h : check_4e3d0b87b23a_21.items[k]? = some s) :
    (review check_4e3d0b87b23a_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4e3d0b87b23a_21 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_4e3d0b87b23a_21 e k s h, applicable check_4e3d0b87b23a_21 e k s h⟩
example : probes check_4e3d0b87b23a_21 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十一条（节选）　基层法律服务所可以从事下列业务：（一）担任法律顾问；（二）代理参加民事、行政诉讼活动；（三）代理非诉讼法律事务；（四）接受委托，参加调解、仲裁活动；（五）解答法律咨询；（六）代写法律事务文书。
逐项权限核对
-/
def check_fa60f12b1b44_11 : Rule := ⟨.option, "基层法律服务所可以从事下列业务：", ["担任法律顾问", "代理参加民事、行政诉讼活动", "代理非诉讼法律事务", "接受委托，参加调解、仲裁活动", "解答法律咨询", "代写法律事务文书"]⟩
theorem rule_fa60f12b1b44_11 (e : Evidence) (k : Nat) (s : String) (h : check_fa60f12b1b44_11.items[k]? = some s) :
    (review check_fa60f12b1b44_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fa60f12b1b44_11 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_fa60f12b1b44_11 e k s h, applicable check_fa60f12b1b44_11 e k s h⟩
example : probes check_fa60f12b1b44_11 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十七条（节选）　申请基层法律服务工作者执业，应当具备下列条件：（一）遵守宪法、法律和法规；（二）品行道德良好，办事公道，作风正派；（三）具有完全民事行为能力，身体健康；（四）高等学校法学类专业专科及以上学历，或者非法学类专业本科及以上学历;（五）参加省人民政府司法行政部门组织的考试合格；（六）在基层法律服务所实习满一年并且考核合格，或者具有两年以上其他法律职业经历。
逐项履行核对
-/
def check_fa60f12b1b44_17 : Rule := ⟨.duty, "申请基层法律服务工作者执业，应当具备下列条件：", ["遵守宪法、法律和法规", "品行道德良好，办事公道，作风正派", "具有完全民事行为能力，身体健康", "高等学校法学类专业专科及以上学历，或者非法学类专业本科及以上学历", "参加省人民政府司法行政部门组织的考试合格", "在基层法律服务所实习满一年并且考核合格，或者具有两年以上其他法律职业经历"]⟩
theorem rule_fa60f12b1b44_17 (e : Evidence) (k : Nat) (s : String) (h : check_fa60f12b1b44_17.items[k]? = some s) :
    (review check_fa60f12b1b44_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fa60f12b1b44_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fa60f12b1b44_17 e k s h, applicable check_fa60f12b1b44_17 e k s h⟩
example : probes check_fa60f12b1b44_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第二十四条（节选）　基层法律服务工作者在执业活动中享有下列权利：（一）依法查阅、复制与承办案件有关的材料，掌握相关材料的办案机关应当按照有关规定提供方便；（二）因办案需要，可以依法向有关单位或者个人调查、收集与承办法律事务有关的证据材料；（三）对坚持非法要求、故意隐瞒重大事实、提供虚假证据或者严重违反委托合同义务的当事人，可以拒绝为其代理或者解除委托关系；（四）基层法律服务工作者因履行代理职责，需到办案机关或者审判场所的，相关部门应当提供便利。
逐项权利核对
-/
def check_fa60f12b1b44_24 : Rule := ⟨.right, "基层法律服务工作者在执业活动中享有下列权利：", ["依法查阅、复制与承办案件有关的材料，掌握相关材料的办案机关应当按照有关规定提供方便", "因办案需要，可以依法向有关单位或者个人调查、收集与承办法律事务有关的证据材料", "对坚持非法要求、故意隐瞒重大事实、提供虚假证据或者严重违反委托合同义务的当事人，可以拒绝为其代理或者解除委托关系", "基层法律服务工作者因履行代理职责，需到办案机关或者审判场所的，相关部门应当提供便利"]⟩
theorem rule_fa60f12b1b44_24 (e : Evidence) (k : Nat) (s : String) (h : check_fa60f12b1b44_24.items[k]? = some s) :
    (review check_fa60f12b1b44_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fa60f12b1b44_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_fa60f12b1b44_24 e k s h, applicable check_fa60f12b1b44_24 e k s h⟩
example : probes check_fa60f12b1b44_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第十七条（节选）　县级以上地方人民政府及其有关部门应当为科技创新中心建设提供下列要素保障：（一）健全多元科技创新投入体系，加大财政科技创新投入力度，确保财政用于科学技术经费稳定增长，引导全社会持续提高科技创新投入的总体水平；（二）统筹科技创新和产业发展的用地需求，推进土地混合开发、空间复合利用，推行长期租赁、先租后让、弹性年期出让等土地供应方式；（三）鼓励老旧商业设施、闲置楼宇、存量工业房产等按照有关规定升级改造为创新创业载体，为个人和团队提供免费或者优惠的研发场地、设施；（四）推动数据基础设施建设，统筹建设高能级算力集群，推动数字化应用向各领域延伸，依法有序推进数据共享开发利用；（五）培育、发展算力服务，构建多元算力供给体系，完善算力普惠政策；（六）其他推动科技创新中心建设的要素保障。
逐项履行核对
-/
def check_9d06f69eb09e_17 : Rule := ⟨.duty, "县级以上地方人民政府及其有关部门应当为科技创新中心建设提供下列要素保障：", ["健全多元科技创新投入体系，加大财政科技创新投入力度，确保财政用于科学技术经费稳定增长，引导全社会持续提高科技创新投入的总体水平", "统筹科技创新和产业发展的用地需求，推进土地混合开发、空间复合利用，推行长期租赁、先租后让、弹性年期出让等土地供应方式", "鼓励老旧商业设施、闲置楼宇、存量工业房产等按照有关规定升级改造为创新创业载体，为个人和团队提供免费或者优惠的研发场地、设施", "推动数据基础设施建设，统筹建设高能级算力集群，推动数字化应用向各领域延伸，依法有序推进数据共享开发利用", "培育、发展算力服务，构建多元算力供给体系，完善算力普惠政策", "其他推动科技创新中心建设的要素保障"]⟩
theorem rule_9d06f69eb09e_17 (e : Evidence) (k : Nat) (s : String) (h : check_9d06f69eb09e_17.items[k]? = some s) :
    (review check_9d06f69eb09e_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9d06f69eb09e_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_9d06f69eb09e_17 e k s h, applicable check_9d06f69eb09e_17 e k s h⟩
example : probes check_9d06f69eb09e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二十九条（节选）　教育督导机构实施教育督导，可以行使下列职权：（一）依法查阅、复制与教育督导事项有关的财务账目、文件和资料；（二）要求被督导单位就督导事项有关问题作出说明；（三）就督导事项有关问题开展调查；（四）向本级人民政府或者主管部门提出对被督导单位或者其相关负责人给予奖惩的建议。
逐项职权核对
-/
def check_caffaa55116a_29 : Rule := ⟨.power, "教育督导机构实施教育督导，可以行使下列职权：", ["依法查阅、复制与教育督导事项有关的财务账目、文件和资料", "要求被督导单位就督导事项有关问题作出说明", "就督导事项有关问题开展调查", "向本级人民政府或者主管部门提出对被督导单位或者其相关负责人给予奖惩的建议"]⟩
theorem rule_caffaa55116a_29 (e : Evidence) (k : Nat) (s : String) (h : check_caffaa55116a_29.items[k]? = some s) :
    (review check_caffaa55116a_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_caffaa55116a_29 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_caffaa55116a_29 e k s h, applicable check_caffaa55116a_29 e k s h⟩
example : probes check_caffaa55116a_29 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第六条（节选）　报请机关报请批准自治条例和单行条例，应当在省人民代表大会常务委员会会议举行三十日前提交下列材料：（一）报请批准的书面报告；（二）经自治州、自治县人民代表大会通过的自治条例和单行条例文本及其说明；（三）其他必要的材料。
逐项履行核对
-/
def check_b079fe003397_6 : Rule := ⟨.duty, "报请机关报请批准自治条例和单行条例，应当在省人民代表大会常务委员会会议举行三十日前提交下列材料：", ["报请批准的书面报告", "经自治州、自治县人民代表大会通过的自治条例和单行条例文本及其说明", "其他必要的材料"]⟩
theorem rule_b079fe003397_6 (e : Evidence) (k : Nat) (s : String) (h : check_b079fe003397_6.items[k]? = some s) :
    (review check_b079fe003397_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b079fe003397_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b079fe003397_6 e k s h, applicable check_b079fe003397_6 e k s h⟩
example : probes check_b079fe003397_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十五条（节选）　在全省重要河湖设立省级河湖长，履行下列主要职责：（一）组织领导责任河湖管理保护工作，安排部署责任河湖管理保护年度重点任务；（二）审定并组织实施责任河湖一河（湖）一策管理保护方案，组织开展责任河湖突出问题专项整治，协调解决责任河湖管理和保护中的重大问题；（三）明确责任河湖上下游、左右岸、干支流地区管理和保护目标任务，推动建立流域统筹、区域协同、部门联动的河湖联防联控机制；（四）组织对省级河湖长制责任单位和下一级河湖长履职情况进行督导，对目标任务完成情况进行考核；（五）完成省级总河长交办的任务；（六）法律、法规，国家和省规定的其他职责。
逐项分工核对
-/
def check_f73a5d331b4b_15 : Rule := ⟨.responsibility, "在全省重要河湖设立省级河湖长，履行下列主要职责：", ["组织领导责任河湖管理保护工作，安排部署责任河湖管理保护年度重点任务", "审定并组织实施责任河湖一河（湖）一策管理保护方案，组织开展责任河湖突出问题专项整治，协调解决责任河湖管理和保护中的重大问题", "明确责任河湖上下游、左右岸、干支流地区管理和保护目标任务，推动建立流域统筹、区域协同、部门联动的河湖联防联控机制", "组织对省级河湖长制责任单位和下一级河湖长履职情况进行督导，对目标任务完成情况进行考核", "完成省级总河长交办的任务", "法律、法规，国家和省规定的其他职责"]⟩
theorem rule_f73a5d331b4b_15 (e : Evidence) (k : Nat) (s : String) (h : check_f73a5d331b4b_15.items[k]? = some s) :
    (review check_f73a5d331b4b_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f73a5d331b4b_15 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f73a5d331b4b_15 e k s h, applicable check_f73a5d331b4b_15 e k s h⟩
example : probes check_f73a5d331b4b_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十六条（节选）　市、县级河湖长履行下列主要职责：（一）组织领导责任河湖管理保护具体工作，研究确定责任河湖管理保护年度目标任务；（二）开展河湖巡查，审定并组织实施责任河湖一河（湖）一策管理保护方案，组织开展责任河湖突出问题专项治理和专项整治行动；（三）协调和督促相关部门制定、实施责任河湖管理保护和治理规划，协调解决规划落实中的重大问题；（四）组织开展责任河湖问题整治，督促下一级河湖长及本级河湖长制责任单位处理和解决河湖出现的问题，督促本级河湖长制责任单位依法查处涉及河湖管理保护的违法行为；（五）组织对本级河湖长制责任单位和下一级河湖长履职情况进行督导，对年度任务完成情况进行考核；（六）组织研究解决河湖管理保护中的具体问题；（七）完成上级河湖长及本级总河长交办的任务；（八）法律、法规，国家和省规定的其他职责。
逐项分工核对
-/
def check_f73a5d331b4b_16 : Rule := ⟨.responsibility, "市、县级河湖长履行下列主要职责：", ["组织领导责任河湖管理保护具体工作，研究确定责任河湖管理保护年度目标任务", "开展河湖巡查，审定并组织实施责任河湖一河（湖）一策管理保护方案，组织开展责任河湖突出问题专项治理和专项整治行动", "协调和督促相关部门制定、实施责任河湖管理保护和治理规划，协调解决规划落实中的重大问题", "组织开展责任河湖问题整治，督促下一级河湖长及本级河湖长制责任单位处理和解决河湖出现的问题，督促本级河湖长制责任单位依法查处涉及河湖管理保护的违法行为", "组织对本级河湖长制责任单位和下一级河湖长履职情况进行督导，对年度任务完成情况进行考核", "组织研究解决河湖管理保护中的具体问题", "完成上级河湖长及本级总河长交办的任务", "法律、法规，国家和省规定的其他职责"]⟩
theorem rule_f73a5d331b4b_16 (e : Evidence) (k : Nat) (s : String) (h : check_f73a5d331b4b_16.items[k]? = some s) :
    (review check_f73a5d331b4b_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f73a5d331b4b_16 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f73a5d331b4b_16 e k s h, applicable check_f73a5d331b4b_16 e k s h⟩
example : probes check_f73a5d331b4b_16 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十七条（节选）　乡级河湖长履行下列主要职责：（一）负责责任河湖管理保护的具体工作，指导、协调和督促村级河湖长履行职责；（二）开展河湖经常性巡查，组织整改巡查发现的问题，不能解决的问题及时向上级河湖长、河长制办公室或者相关部门报告；（三）组织开展河湖清漂、保洁等，配合上级河湖长、相关部门开展河湖问题整治或者执法行动；（四）完成上级河湖长和本级总河长交办的任务；（五）法律、法规，国家和省规定的其他职责。
逐项分工核对
-/
def check_f73a5d331b4b_17 : Rule := ⟨.responsibility, "乡级河湖长履行下列主要职责：", ["负责责任河湖管理保护的具体工作，指导、协调和督促村级河湖长履行职责", "开展河湖经常性巡查，组织整改巡查发现的问题，不能解决的问题及时向上级河湖长、河长制办公室或者相关部门报告", "组织开展河湖清漂、保洁等，配合上级河湖长、相关部门开展河湖问题整治或者执法行动", "完成上级河湖长和本级总河长交办的任务", "法律、法规，国家和省规定的其他职责"]⟩
theorem rule_f73a5d331b4b_17 (e : Evidence) (k : Nat) (s : String) (h : check_f73a5d331b4b_17.items[k]? = some s) :
    (review check_f73a5d331b4b_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f73a5d331b4b_17 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f73a5d331b4b_17 e k s h, applicable check_f73a5d331b4b_17 e k s h⟩
example : probes check_f73a5d331b4b_17 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第十九条（节选）　总河长办公室在总河长领导下开展河湖长制相关工作，履行下列主要职责：（一）统筹本行政区域河湖长制工作的组织、协调、督查、考核和表彰激励等，审议河湖长制工作相关制度及文件；（二）领导本级河长制办公室工作，组织、协调、督促下级总河长、河湖长及本级河湖长制责任单位完成职责范围内的工作；（三）按照有关规定承担本行政区域内相关流域协调机制职责，统一指导、统筹协调流域保护工作，督促检查流域保护重要工作的落实；（四）法律、法规，国家和省规定的其他职责。
逐项分工核对
-/
def check_f73a5d331b4b_19 : Rule := ⟨.responsibility, "总河长办公室在总河长领导下开展河湖长制相关工作，履行下列主要职责：", ["统筹本行政区域河湖长制工作的组织、协调、督查、考核和表彰激励等，审议河湖长制工作相关制度及文件", "领导本级河长制办公室工作，组织、协调、督促下级总河长、河湖长及本级河湖长制责任单位完成职责范围内的工作", "按照有关规定承担本行政区域内相关流域协调机制职责，统一指导、统筹协调流域保护工作，督促检查流域保护重要工作的落实", "法律、法规，国家和省规定的其他职责"]⟩
theorem rule_f73a5d331b4b_19 (e : Evidence) (k : Nat) (s : String) (h : check_f73a5d331b4b_19.items[k]? = some s) :
    (review check_f73a5d331b4b_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f73a5d331b4b_19 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f73a5d331b4b_19 e k s h, applicable check_f73a5d331b4b_19 e k s h⟩
example : probes check_f73a5d331b4b_19 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十一条（节选）　河湖长联络员单位履行下列主要职责：（一）落实河湖长交办的工作，指导本级河湖长制责任单位、下级河湖长责任河湖管理保护工作并向河湖长报告；（二）会同河长制办公室组织编制责任河湖一河（湖）一策管理保护方案；（三）协助河湖长督促本级河湖长制责任单位、下级河湖长及河长制办公室落实工作任务，对下一级河湖长考核；（四）法律、法规，国家和省规定的其他职责。
逐项分工核对
-/
def check_f73a5d331b4b_21 : Rule := ⟨.responsibility, "河湖长联络员单位履行下列主要职责：", ["落实河湖长交办的工作，指导本级河湖长制责任单位、下级河湖长责任河湖管理保护工作并向河湖长报告", "会同河长制办公室组织编制责任河湖一河（湖）一策管理保护方案", "协助河湖长督促本级河湖长制责任单位、下级河湖长及河长制办公室落实工作任务，对下一级河湖长考核", "法律、法规，国家和省规定的其他职责"]⟩
theorem rule_f73a5d331b4b_21 (e : Evidence) (k : Nat) (s : String) (h : check_f73a5d331b4b_21.items[k]? = some s) :
    (review check_f73a5d331b4b_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f73a5d331b4b_21 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_f73a5d331b4b_21 e k s h, applicable check_f73a5d331b4b_21 e k s h⟩
example : probes check_f73a5d331b4b_21 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十五条（节选）　物业服务人应当建立、保存下列档案和资料：（一）物业竣工验收、承接查验资料；（二）共有部分经营管理档案；（三）共有部分管理、运行、维修、养护记录；（四）供水二次加压调节水箱清洗记录及水箱水质检测报告；（五）业主名册；（六）对业主装饰装修的管理资料；（七）供水、供电、垃圾清运等书面协议；（八）物业收费财务凭证；（九）安全风险隐患排查以及处置记录、应急预案以及演练档案；（十）物业服务活动相关的其他资料。
逐项履行核对
-/
def check_c3961b007c34_65 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["物业竣工验收、承接查验资料", "共有部分经营管理档案", "共有部分管理、运行、维修、养护记录", "供水二次加压调节水箱清洗记录及水箱水质检测报告", "业主名册", "对业主装饰装修的管理资料", "供水、供电、垃圾清运等书面协议", "物业收费财务凭证", "安全风险隐患排查以及处置记录、应急预案以及演练档案", "物业服务活动相关的其他资料"]⟩
theorem rule_c3961b007c34_65 (e : Evidence) (k : Nat) (s : String) (h : check_c3961b007c34_65.items[k]? = some s) :
    (review check_c3961b007c34_65 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c3961b007c34_65 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c3961b007c34_65 e k s h, applicable check_c3961b007c34_65 e k s h⟩
example : probes check_c3961b007c34_65 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第四条（节选）　纠纷多元化解工作，应当遵循下列原则：（一）遵守法律法规，尊重公序良俗；（二）尊重当事人依法选择纠纷化解途径的意愿；（三）便民利民，快捷高效；（四）源头治理，标本兼治;（五）预防与化解相结合。
逐项履行核对
-/
def check_626c251a338b_4 : Rule := ⟨.duty, "纠纷多元化解工作，应当遵循下列原则：", ["遵守法律法规，尊重公序良俗", "尊重当事人依法选择纠纷化解途径的意愿", "便民利民，快捷高效", "源头治理，标本兼治", "预防与化解相结合"]⟩
theorem rule_626c251a338b_4 (e : Evidence) (k : Nat) (s : String) (h : check_626c251a338b_4.items[k]? = some s) :
    (review check_626c251a338b_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_626c251a338b_4 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_626c251a338b_4 e k s h, applicable check_626c251a338b_4 e k s h⟩
example : probes check_626c251a338b_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第六条（节选）　行业协会应当积极推动开展下列质量促进活动:（一）提供质量管理、标准化、品牌建设、检验检测、计量校准、认证认可、知识产权、人才培养、信用评价等方面的服务；（二）协助受理行业内质量投诉、调解质量纠纷、调查质量事故等活动；（三）协助推动行业诚信建设，开展质量提升服务，提高行业质量意识和自律能力；（四）依法开展其他质量促进活动。
逐项履行核对
-/
def check_c52b15759124_6 : Rule := ⟨.duty, "行业协会应当积极推动开展下列质量促进活动:", ["提供质量管理、标准化、品牌建设、检验检测、计量校准、认证认可、知识产权、人才培养、信用评价等方面的服务", "协助受理行业内质量投诉、调解质量纠纷、调查质量事故等活动", "协助推动行业诚信建设，开展质量提升服务，提高行业质量意识和自律能力", "依法开展其他质量促进活动"]⟩
theorem rule_c52b15759124_6 (e : Evidence) (k : Nat) (s : String) (h : check_c52b15759124_6.items[k]? = some s) :
    (review check_c52b15759124_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c52b15759124_6 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c52b15759124_6 e k s h, applicable check_c52b15759124_6 e k s h⟩
example : probes check_c52b15759124_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第三十一条（节选）　保护单位和传承人享有下列权利：（一）开展传授、展示技艺、文艺创作、学术研究等活动；（二）依法向他人提供其掌握的知识、技艺以及有关原始资料文献、实物、场所等，并获得相应报酬；（三）申请获得项目保护经费或者传承人补助；（四）提出非物质文化遗产保护工作的意见及建议。
逐项权利核对
-/
def check_250e377c926c_31 : Rule := ⟨.right, "保护单位和传承人享有下列权利：", ["开展传授、展示技艺、文艺创作、学术研究等活动", "依法向他人提供其掌握的知识、技艺以及有关原始资料文献、实物、场所等，并获得相应报酬", "申请获得项目保护经费或者传承人补助", "提出非物质文化遗产保护工作的意见及建议"]⟩
theorem rule_250e377c926c_31 (e : Evidence) (k : Nat) (s : String) (h : check_250e377c926c_31.items[k]? = some s) :
    (review check_250e377c926c_31 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_250e377c926c_31 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_250e377c926c_31 e k s h, applicable check_250e377c926c_31 e k s h⟩
example : probes check_250e377c926c_31 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十四条（节选）　县级以上地方人民代表大会常务委员会对预算执行应当重点监督下列内容：（一）执行本级人民代表大会及其常务委员会决议、决定情况；（二）预算收支与财政政策执行情况；（三）财政专项资金、重点支出、重大投资项目资金的预算下达与执行情况；（四）政府债务的举借及其规模、结构、用途以及当年偿还债务情况；（五）上级转移支付资金的安排和使用情况、对下级转移支付情况；（六）预算资金安排及使用绩效情况；（七）应当重点监督的其他事项。
逐项履行核对
-/
def check_d224da2c6165_24 : Rule := ⟨.duty, "县级以上地方人民代表大会常务委员会对预算执行应当重点监督下列内容：", ["执行本级人民代表大会及其常务委员会决议、决定情况", "预算收支与财政政策执行情况", "财政专项资金、重点支出、重大投资项目资金的预算下达与执行情况", "政府债务的举借及其规模、结构、用途以及当年偿还债务情况", "上级转移支付资金的安排和使用情况、对下级转移支付情况", "预算资金安排及使用绩效情况", "应当重点监督的其他事项"]⟩
theorem rule_d224da2c6165_24 (e : Evidence) (k : Nat) (s : String) (h : check_d224da2c6165_24.items[k]? = some s) :
    (review check_d224da2c6165_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d224da2c6165_24 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d224da2c6165_24 e k s h, applicable check_d224da2c6165_24 e k s h⟩
example : probes check_d224da2c6165_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第四十三条（节选）　申请食品小作坊生产许可证的，应当在从事生产经营活动前向生产所在地县级人民政府市场监督管理部门提交下列材料：（一）申请书；（二）申请人的身份证复印件及联系方式；（三）营业执照复印件；（四）从事接触直接入口食品工作的人员的健康证明；（五）生产的主要食品类别和业态；（六）生产经营场所平面图以及生产工艺、流程说明。
逐项履行核对
-/
def check_d040942681ff_43 : Rule := ⟨.duty, "申请食品小作坊生产许可证的，应当在从事生产经营活动前向生产所在地县级人民政府市场监督管理部门提交下列材料：", ["申请书", "申请人的身份证复印件及联系方式", "营业执照复印件", "从事接触直接入口食品工作的人员的健康证明", "生产的主要食品类别和业态", "生产经营场所平面图以及生产工艺、流程说明"]⟩
theorem rule_d040942681ff_43 (e : Evidence) (k : Nat) (s : String) (h : check_d040942681ff_43.items[k]? = some s) :
    (review check_d040942681ff_43 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d040942681ff_43 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d040942681ff_43 e k s h, applicable check_d040942681ff_43 e k s h⟩
example : probes check_d040942681ff_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
