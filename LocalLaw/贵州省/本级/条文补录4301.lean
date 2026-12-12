import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第十五条（节选）　人力资源服务机构可以开展下列业务：（一）人力资源供求信息收集、整理、储存、发布和咨询；（二）职业介绍，职业指导；（三）受用人单位委托，代办人员招聘；（四）人员求职及能力提升培训、人才测评和人才价值评估；（五）举办招聘洽谈会；（六）受用人单位委托，提供人力资源管理服务；（七）人力资源信息网络服务；（八）人事代理；（九）法律、法规规定的其他业务。
逐项权限核对
-/
def check_2b19ec6605ac_15 : Rule := ⟨.option, "人力资源服务机构可以开展下列业务：", ["人力资源供求信息收集、整理、储存、发布和咨询", "职业介绍，职业指导", "受用人单位委托，代办人员招聘", "人员求职及能力提升培训、人才测评和人才价值评估", "举办招聘洽谈会", "受用人单位委托，提供人力资源管理服务", "人力资源信息网络服务", "人事代理", "法律、法规规定的其他业务"]⟩
theorem rule_2b19ec6605ac_15 (e : Evidence) (k : Nat) (s : String) (h : check_2b19ec6605ac_15.items[k]? = some s) :
    (review check_2b19ec6605ac_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b19ec6605ac_15 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_2b19ec6605ac_15 e k s h, applicable check_2b19ec6605ac_15 e k s h⟩
example : probes check_2b19ec6605ac_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十九条（节选）　县级以上人民政府人力资源社会保障行政部门在监督检查中，有权采取下列措施：（一）进入人力资源服务机构的服务场所进行检查；（二）就检查事项询问有关人员；（三）要求人力资源服务机构提供与检查事项相关的文件资料，并作出解释和说明；（四）采取记录、录音、录像、照相或者复制等方式收集有关情况和资料；（五）法律、法规规定的其他检查措施。
逐项权利核对
-/
def check_2b19ec6605ac_29 : Rule := ⟨.right, "县级以上人民政府人力资源社会保障行政部门在监督检查中，有权采取下列措施：", ["进入人力资源服务机构的服务场所进行检查", "就检查事项询问有关人员", "要求人力资源服务机构提供与检查事项相关的文件资料，并作出解释和说明", "采取记录、录音、录像、照相或者复制等方式收集有关情况和资料", "法律、法规规定的其他检查措施"]⟩
theorem rule_2b19ec6605ac_29 (e : Evidence) (k : Nat) (s : String) (h : check_2b19ec6605ac_29.items[k]? = some s) :
    (review check_2b19ec6605ac_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b19ec6605ac_29 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_2b19ec6605ac_29 e k s h, applicable check_2b19ec6605ac_29 e k s h⟩
example : probes check_2b19ec6605ac_29 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十一条（节选）　人民调解员应当由具备下列条件的成年公民担任：（一）遵守宪法、法律和法规；（二）公道正派，群众认可，热心人民调解工作；（三）具有一定文化水平、政策水平和法律知识。
逐项履行核对
-/
def check_b073536c1d8f_21 : Rule := ⟨.duty, "人民调解员应当由具备下列条件的成年公民担任：", ["遵守宪法、法律和法规", "公道正派，群众认可，热心人民调解工作", "具有一定文化水平、政策水平和法律知识"]⟩
theorem rule_b073536c1d8f_21 (e : Evidence) (k : Nat) (s : String) (h : check_b073536c1d8f_21.items[k]? = some s) :
    (review check_b073536c1d8f_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b073536c1d8f_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b073536c1d8f_21 e k s h, applicable check_b073536c1d8f_21 e k s h⟩
example : probes check_b073536c1d8f_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十四条（节选）　人民调解员从事人民调解工作，享有下列权利：（一）根据调解工作需要，调查核实纠纷情况和证据材料；（二）批评、劝阻扰乱调解秩序的行为；（三）向有关单位提出调解工作意见和建议；（四）法律、法规规定的其他权利。
逐项权利核对
-/
def check_b073536c1d8f_24 : Rule := ⟨.right, "人民调解员从事人民调解工作，享有下列权利：", ["根据调解工作需要，调查核实纠纷情况和证据材料", "批评、劝阻扰乱调解秩序的行为", "向有关单位提出调解工作意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_b073536c1d8f_24 (e : Evidence) (k : Nat) (s : String) (h : check_b073536c1d8f_24.items[k]? = some s) :
    (review check_b073536c1d8f_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b073536c1d8f_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b073536c1d8f_24 e k s h, applicable check_b073536c1d8f_24 e k s h⟩
example : probes check_b073536c1d8f_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十九条（节选）　当事人在人民调解活动中享有下列权利：（一）选择或者接受人民调解员；（二）接受调解、拒绝调解或者要求终止调解；（三）要求调解公开进行或者不公开进行；（四）自主表达意愿、自愿达成调解协议。
逐项权利核对
-/
def check_b073536c1d8f_39 : Rule := ⟨.right, "当事人在人民调解活动中享有下列权利：", ["选择或者接受人民调解员", "接受调解、拒绝调解或者要求终止调解", "要求调解公开进行或者不公开进行", "自主表达意愿、自愿达成调解协议"]⟩
theorem rule_b073536c1d8f_39 (e : Evidence) (k : Nat) (s : String) (h : check_b073536c1d8f_39.items[k]? = some s) :
    (review check_b073536c1d8f_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b073536c1d8f_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_b073536c1d8f_39 e k s h, applicable check_b073536c1d8f_39 e k s h⟩
example : probes check_b073536c1d8f_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第十七条（节选）　经营者进行价格活动，享有下列权利：（一）自主制定属于市场调节价的商品价格和服务收费；（二）在政府指导价规定的幅度内制定价格；（三）除特定产品外，对属于政府指导价、政府定价产品范围内的新产品，可以制定试销价格；（四）拒绝缴纳《收费许可证》未标明的收费和没有法律、法规规定的保证金、抵押金，以及其他变相收费；（五）对政府价格工作提出建议；（六）检举、控告侵犯其依法自主定价权利的行为。
逐项权利核对
-/
def check_8eee5ecba6a4_17 : Rule := ⟨.right, "经营者进行价格活动，享有下列权利：", ["自主制定属于市场调节价的商品价格和服务收费", "在政府指导价规定的幅度内制定价格", "除特定产品外，对属于政府指导价、政府定价产品范围内的新产品，可以制定试销价格", "拒绝缴纳《收费许可证》未标明的收费和没有法律、法规规定的保证金、抵押金，以及其他变相收费", "对政府价格工作提出建议", "检举、控告侵犯其依法自主定价权利的行为"]⟩
theorem rule_8eee5ecba6a4_17 (e : Evidence) (k : Nat) (s : String) (h : check_8eee5ecba6a4_17.items[k]? = some s) :
    (review check_8eee5ecba6a4_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8eee5ecba6a4_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8eee5ecba6a4_17 e k s h, applicable check_8eee5ecba6a4_17 e k s h⟩
example : probes check_8eee5ecba6a4_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十六条（节选）　国有企业、集体企业及其控股企业以外的企业应当公开下列内容：（一）企业的经营管理情况和规章制度；（二）职工与企业签订劳动合同、集体合同以及社会保险费用的缴纳和工会经费的拨缴情况；（三）劳动安全卫生情况和女职工、未成年工特殊权益保护措施；（四）选举、变更职工董事、职工监事、职工协商代表的情况；（五）评选劳动模范和先进生产（工作）者的条件、名额和结果；（六）辞退、处分职工的情况和理由；（七）职工（代表）大会依法要求公开的其他重要事项。
逐项履行核对
-/
def check_4217b32fbe9f_26 : Rule := ⟨.duty, "国有企业、集体企业及其控股企业以外的企业应当公开下列内容：", ["企业的经营管理情况和规章制度", "职工与企业签订劳动合同、集体合同以及社会保险费用的缴纳和工会经费的拨缴情况", "劳动安全卫生情况和女职工、未成年工特殊权益保护措施", "选举、变更职工董事、职工监事、职工协商代表的情况", "评选劳动模范和先进生产（工作）者的条件、名额和结果", "辞退、处分职工的情况和理由", "职工（代表）大会依法要求公开的其他重要事项"]⟩
theorem rule_4217b32fbe9f_26 (e : Evidence) (k : Nat) (s : String) (h : check_4217b32fbe9f_26.items[k]? = some s) :
    (review check_4217b32fbe9f_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4217b32fbe9f_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4217b32fbe9f_26 e k s h, applicable check_4217b32fbe9f_26 e k s h⟩
example : probes check_4217b32fbe9f_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三十八条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）向他人转让该科技成果；（三）许可他人使用该科技成果；（四）以该科技成果作为合作条件，与他人共同实施转化；（五）以该科技成果作价投资，折算股份或者出资比例；（六）其他协商确定的合法方式。
逐项权限核对
-/
def check_cbe903034ad2_38 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的合法方式"]⟩
theorem rule_cbe903034ad2_38 (e : Evidence) (k : Nat) (s : String) (h : check_cbe903034ad2_38.items[k]? = some s) :
    (review check_cbe903034ad2_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cbe903034ad2_38 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_cbe903034ad2_38 e k s h, applicable check_cbe903034ad2_38 e k s h⟩
example : probes check_cbe903034ad2_38 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十九条（节选）　读者在公共图书馆内享有下列权利：（一）平等获取信息和知识；（二）免费、平等获得公共图书馆服务；（三）向公共图书馆或者文化主管部门提出建议和意见，并及时获得回复；（四）依照有关规定获得公共图书馆提供的其他服务。
逐项权利核对
-/
def check_3b1abaed1961_39 : Rule := ⟨.right, "读者在公共图书馆内享有下列权利：", ["平等获取信息和知识", "免费、平等获得公共图书馆服务", "向公共图书馆或者文化主管部门提出建议和意见，并及时获得回复", "依照有关规定获得公共图书馆提供的其他服务"]⟩
theorem rule_3b1abaed1961_39 (e : Evidence) (k : Nat) (s : String) (h : check_3b1abaed1961_39.items[k]? = some s) :
    (review check_3b1abaed1961_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3b1abaed1961_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3b1abaed1961_39 e k s h, applicable check_3b1abaed1961_39 e k s h⟩
example : probes check_3b1abaed1961_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第三十条（节选）　县级以上人民政府农业行政主管部门在农产品质量安全监督检查中，依法行使下列职权：（一）对生产、经营场所进行检查；（二）查阅、登记、复制与农产品生产、经营活动有关的资料；（三）调查了解与农产品生产、经营活动有关的情况；（四）查封、扣押经检测不符合农产品质量安全标准的农产品；（五）查处违反农产品质量安全法律、法规的行为。
逐项职权核对
-/
def check_3e277fbdb6ae_30 : Rule := ⟨.power, "县级以上人民政府农业行政主管部门在农产品质量安全监督检查中，依法行使下列职权：", ["对生产、经营场所进行检查", "查阅、登记、复制与农产品生产、经营活动有关的资料", "调查了解与农产品生产、经营活动有关的情况", "查封、扣押经检测不符合农产品质量安全标准的农产品", "查处违反农产品质量安全法律、法规的行为"]⟩
theorem rule_3e277fbdb6ae_30 (e : Evidence) (k : Nat) (s : String) (h : check_3e277fbdb6ae_30.items[k]? = some s) :
    (review check_3e277fbdb6ae_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3e277fbdb6ae_30 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_3e277fbdb6ae_30 e k s h, applicable check_3e277fbdb6ae_30 e k s h⟩
example : probes check_3e277fbdb6ae_30 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第十九条（节选）　司法鉴定人执业享有下列权利：（一）了解、查阅与司法鉴定事项有关的情况和资料，询问与司法鉴定事项有关的当事人、证人等；（二）要求委托人无偿提供和补充司法鉴定所需鉴定材料；（三）进行司法鉴定所必需的检验、检查和模拟实验；（四）拒绝接受不合法、不具备司法鉴定条件或者超出核定业务范围的鉴定委托；（五）拒绝解决、回答与鉴定无关的问题；（六）与其他司法鉴定人意见不一致时，可以保留不同意见；（七）参加司法鉴定教育培训；（八）获得合法报酬和出庭费用等保障；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_7c4598d5db53_19 : Rule := ⟨.right, "司法鉴定人执业享有下列权利：", ["了解、查阅与司法鉴定事项有关的情况和资料，询问与司法鉴定事项有关的当事人、证人等", "要求委托人无偿提供和补充司法鉴定所需鉴定材料", "进行司法鉴定所必需的检验、检查和模拟实验", "拒绝接受不合法、不具备司法鉴定条件或者超出核定业务范围的鉴定委托", "拒绝解决、回答与鉴定无关的问题", "与其他司法鉴定人意见不一致时，可以保留不同意见", "参加司法鉴定教育培训", "获得合法报酬和出庭费用等保障", "法律、法规规定的其他权利"]⟩
theorem rule_7c4598d5db53_19 (e : Evidence) (k : Nat) (s : String) (h : check_7c4598d5db53_19.items[k]? = some s) :
    (review check_7c4598d5db53_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7c4598d5db53_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_7c4598d5db53_19 e k s h, applicable check_7c4598d5db53_19 e k s h⟩
example : probes check_7c4598d5db53_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第十九条（节选）　采矿权人在采矿过程中、停办或者关闭矿山前，应当根据矿山地质环境保护与治理方案，履行下列矿山地质环境治理和恢复义务：（一）整修被损坏的道路、建筑、地面设施，使之达到安全、可利用状态；（二）整治被破坏的土地，使之达到种植、养殖或者其他可供利用的状态；（三）整修露天采矿场的边坡、断面并恢复植被，消除安全隐患，使之与周围环境相协调；（四）采取有效技术措施，使地下井巷、采空区达到安全状态；（五）按规定处理矿山开采废弃物；（六）采取措施解决因采矿导致的地下水水位下降所造成的群众饮水困难；（七）法律、法规规定的矿山地质环境保护的其他义务。
逐项履行核对
-/
def check_fcf593e694bf_19 : Rule := ⟨.duty, "采矿权人在采矿过程中、停办或者关闭矿山前，应当根据矿山地质环境保护与治理方案，履行下列矿山地质环境治理和恢复义务：", ["整修被损坏的道路、建筑、地面设施，使之达到安全、可利用状态", "整治被破坏的土地，使之达到种植、养殖或者其他可供利用的状态", "整修露天采矿场的边坡、断面并恢复植被，消除安全隐患，使之与周围环境相协调", "采取有效技术措施，使地下井巷、采空区达到安全状态", "按规定处理矿山开采废弃物", "采取措施解决因采矿导致的地下水水位下降所造成的群众饮水困难", "法律、法规规定的矿山地质环境保护的其他义务"]⟩
theorem rule_fcf593e694bf_19 (e : Evidence) (k : Nat) (s : String) (h : check_fcf593e694bf_19.items[k]? = some s) :
    (review check_fcf593e694bf_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fcf593e694bf_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fcf593e694bf_19 e k s h, applicable check_fcf593e694bf_19 e k s h⟩
example : probes check_fcf593e694bf_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四十八条（节选）　房地产经纪机构及其分支机构应当在其经营场所公示下列内容：（一）营业执照；（二）备案证明；（三）房地产经纪人员情况；（四）服务项目、内容、标准；（五）收费项目、依据、标准、对象；（六）交易结算资金专用存款账户；（七）投诉方式和途径；（八）法律、法规、规章规定的其他事项。
逐项履行核对
-/
def check_ccc6e08697fc_48 : Rule := ⟨.duty, "房地产经纪机构及其分支机构应当在其经营场所公示下列内容：", ["营业执照", "备案证明", "房地产经纪人员情况", "服务项目、内容、标准", "收费项目、依据、标准、对象", "交易结算资金专用存款账户", "投诉方式和途径", "法律、法规、规章规定的其他事项"]⟩
theorem rule_ccc6e08697fc_48 (e : Evidence) (k : Nat) (s : String) (h : check_ccc6e08697fc_48.items[k]? = some s) :
    (review check_ccc6e08697fc_48 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ccc6e08697fc_48 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_ccc6e08697fc_48 e k s h, applicable check_ccc6e08697fc_48 e k s h⟩
example : probes check_ccc6e08697fc_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第八条（节选）　代表享有下列权利：（一）出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见；（二）依法联名提出议案、质询案、罢免案等；（三）提出对各方面工作的建议、批评和意见；（四）参加本级人民代表大会的各项选举；（五）参加本级人民代表大会的各项表决；（六）参加本级人民代表大会闭会期间统一组织的履职活动；（七）获得依法履职所需的信息资料和各项保障；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_e614d2d8eabb_8 : Rule := ⟨.right, "代表享有下列权利：", ["出席本级人民代表大会会议，参加审议各项议案、报告和其他议题，发表意见", "依法联名提出议案、质询案、罢免案等", "提出对各方面工作的建议、批评和意见", "参加本级人民代表大会的各项选举", "参加本级人民代表大会的各项表决", "参加本级人民代表大会闭会期间统一组织的履职活动", "获得依法履职所需的信息资料和各项保障", "法律、法规规定的其他权利"]⟩
theorem rule_e614d2d8eabb_8 (e : Evidence) (k : Nat) (s : String) (h : check_e614d2d8eabb_8.items[k]? = some s) :
    (review check_e614d2d8eabb_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e614d2d8eabb_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e614d2d8eabb_8 e k s h, applicable check_e614d2d8eabb_8 e k s h⟩
example : probes check_e614d2d8eabb_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二十二条（节选）　特许经营者具有下列权利：（一）依照法律、法规、规章的规定和特许经营协议的约定自主经营；（二）依照法律、法规、规章的规定和特许经营协议的约定收取费用、获取合法收益；（三）依法请求制止和排除侵害特许经营权的行为；（四）申请对发展规划和价格等进行调整；（五）享受有关的优惠政策和财政补贴；（六）拒绝各种乱收费、乱摊派等非法增加企业负担的行为；（七）法律、法规、规章规定的和特许经营协议约定的其他权利。
逐项权利核对
-/
def check_68dfe638cb55_22 : Rule := ⟨.right, "特许经营者具有下列权利：", ["依照法律、法规、规章的规定和特许经营协议的约定自主经营", "依照法律、法规、规章的规定和特许经营协议的约定收取费用、获取合法收益", "依法请求制止和排除侵害特许经营权的行为", "申请对发展规划和价格等进行调整", "享受有关的优惠政策和财政补贴", "拒绝各种乱收费、乱摊派等非法增加企业负担的行为", "法律、法规、规章规定的和特许经营协议约定的其他权利"]⟩
theorem rule_68dfe638cb55_22 (e : Evidence) (k : Nat) (s : String) (h : check_68dfe638cb55_22.items[k]? = some s) :
    (review check_68dfe638cb55_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_68dfe638cb55_22 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_68dfe638cb55_22 e k s h, applicable check_68dfe638cb55_22 e k s h⟩
example : probes check_68dfe638cb55_22 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十一条（节选）　县级以上人民政府林业行政部门和有关主管部门应当对森林、林木采伐实施下列检查监督：（一）查验林木采伐许可证；（二）勘查采伐现场；（三）核实采伐情况；（四）进行伐后检查。
逐项履行核对
-/
def check_b2061f3dfb25_21 : Rule := ⟨.duty, "县级以上人民政府林业行政部门和有关主管部门应当对森林、林木采伐实施下列检查监督：", ["查验林木采伐许可证", "勘查采伐现场", "核实采伐情况", "进行伐后检查"]⟩
theorem rule_b2061f3dfb25_21 (e : Evidence) (k : Nat) (s : String) (h : check_b2061f3dfb25_21.items[k]? = some s) :
    (review check_b2061f3dfb25_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b2061f3dfb25_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b2061f3dfb25_21 e k s h, applicable check_b2061f3dfb25_21 e k s h⟩
example : probes check_b2061f3dfb25_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862f239b6b30ad
原文节选
第十八条（节选）　申请法律援助，应当如实提交下列申请材料：（一）申请表；（二）身份证或者其他有效的身份证明，申请代理人还应当提交有代理权的证明；（三）经济困难状况说明表或者其他证件、材料；（四）与所申请法律援助事项有关的其他材料。
逐项履行核对
-/
def check_be512f61fbd4_18 : Rule := ⟨.duty, "申请法律援助，应当如实提交下列申请材料：", ["申请表", "身份证或者其他有效的身份证明，申请代理人还应当提交有代理权的证明", "经济困难状况说明表或者其他证件、材料", "与所申请法律援助事项有关的其他材料"]⟩
theorem rule_be512f61fbd4_18 (e : Evidence) (k : Nat) (s : String) (h : check_be512f61fbd4_18.items[k]? = some s) :
    (review check_be512f61fbd4_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_be512f61fbd4_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_be512f61fbd4_18 e k s h, applicable check_be512f61fbd4_18 e k s h⟩
example : probes check_be512f61fbd4_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第八条（节选）　消费者购买商品、使用商品或者接受服务，依法享有下列权利：（一）人身、财产安全不受损害的权利；（二）知悉其购买、使用的商品或者接受服务的真实情况的权利；（三）自主选择商品或者服务的权利；（四）公平交易的权利；（五）受到人身、财产损害时，依法获得赔偿的权利；（六）获得有关消费和消费者权益保护方面的知识的权利；（七）人格尊严、民族风俗习惯得到尊重的权利；（八）个人信息依法得到保护的权利；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_e89378e5bdcf_8 : Rule := ⟨.right, "消费者购买商品、使用商品或者接受服务，依法享有下列权利：", ["人身、财产安全不受损害的权利", "知悉其购买、使用的商品或者接受服务的真实情况的权利", "自主选择商品或者服务的权利", "公平交易的权利", "受到人身、财产损害时，依法获得赔偿的权利", "获得有关消费和消费者权益保护方面的知识的权利", "人格尊严、民族风俗习惯得到尊重的权利", "个人信息依法得到保护的权利", "法律、法规规定的其他权利"]⟩
theorem rule_e89378e5bdcf_8 (e : Evidence) (k : Nat) (s : String) (h : check_e89378e5bdcf_8.items[k]? = some s) :
    (review check_e89378e5bdcf_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e89378e5bdcf_8 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e89378e5bdcf_8 e k s h, applicable check_e89378e5bdcf_8 e k s h⟩
example : probes check_e89378e5bdcf_8 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十四条（节选）　县级以上人民政府消防救援机构履行下列消防工作职责：（一）负责所属国家综合性消防救援队伍建设、管理和指挥调度；（二）按照规定负责政府专职消防队伍人员管理、力量调度、现场指挥和执勤训练，对专职消防队和志愿消防队等消防组织进行业务指导；（三）组织开展城乡综合性消防救援，按照规定组织指导和参与森林、草原、内河火灾扑救和抢险救援、特种灾害事故救援；（四）依法行使消防安全综合监管职能，组织开展火灾预防、消防监督执法以及火灾事故调查处理有关工作，组织开展消防宣传教育工作；（五）法律、法规规定的其他消防工作职责。
逐项分工核对
-/
def check_662daf1c56b6_14 : Rule := ⟨.responsibility, "县级以上人民政府消防救援机构履行下列消防工作职责：", ["负责所属国家综合性消防救援队伍建设、管理和指挥调度", "按照规定负责政府专职消防队伍人员管理、力量调度、现场指挥和执勤训练，对专职消防队和志愿消防队等消防组织进行业务指导", "组织开展城乡综合性消防救援，按照规定组织指导和参与森林、草原、内河火灾扑救和抢险救援、特种灾害事故救援", "依法行使消防安全综合监管职能，组织开展火灾预防、消防监督执法以及火灾事故调查处理有关工作，组织开展消防宣传教育工作", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_662daf1c56b6_14 (e : Evidence) (k : Nat) (s : String) (h : check_662daf1c56b6_14.items[k]? = some s) :
    (review check_662daf1c56b6_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_662daf1c56b6_14 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_662daf1c56b6_14 e k s h, applicable check_662daf1c56b6_14 e k s h⟩
example : probes check_662daf1c56b6_14 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十五条（节选）　县级以上人民政府住房和城乡建设主管部门履行下列消防工作职责：（一）承担建筑业、物业服务等管理中的行业消防安全；（二）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；（三）依法查处职责范围内的消防违法行为；（四）按照相关规定参与火灾事故调查处理；（五）法律、法规规定的其他消防工作职责。
逐项分工核对
-/
def check_662daf1c56b6_15 : Rule := ⟨.responsibility, "县级以上人民政府住房和城乡建设主管部门履行下列消防工作职责：", ["承担建筑业、物业服务等管理中的行业消防安全", "对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查", "依法查处职责范围内的消防违法行为", "按照相关规定参与火灾事故调查处理", "法律、法规规定的其他消防工作职责"]⟩
theorem rule_662daf1c56b6_15 (e : Evidence) (k : Nat) (s : String) (h : check_662daf1c56b6_15.items[k]? = some s) :
    (review check_662daf1c56b6_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_662daf1c56b6_15 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_662daf1c56b6_15 e k s h, applicable check_662daf1c56b6_15 e k s h⟩
example : probes check_662daf1c56b6_15 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第十六条（节选）　业主在物业管理活动中，依法享有下列权利：（一）按照物业服务合同的约定，接受物业服务人提供的服务；（二）提议召开业主大会会议，并就物业管理有关事项提出建议；（三）提出制定和修改管理规约、业主大会议事规则的建议；（四）参加业主大会会议，行使投票权；（五）选举业主委员会成员和候补成员，并享有被选举权；（六）监督业主委员会或者物业管理委员会的工作；（七）监督物业服务人履行物业服务合同；（八）对共有部分的使用、经营等情况享有知情权、监督权；（九）监督维修资金的管理和使用；（十）法律、法规规定的其他权利。
逐项权利核对
-/
def check_6294190bf7d2_16 : Rule := ⟨.right, "业主在物业管理活动中，依法享有下列权利：", ["按照物业服务合同的约定，接受物业服务人提供的服务", "提议召开业主大会会议，并就物业管理有关事项提出建议", "提出制定和修改管理规约、业主大会议事规则的建议", "参加业主大会会议，行使投票权", "选举业主委员会成员和候补成员，并享有被选举权", "监督业主委员会或者物业管理委员会的工作", "监督物业服务人履行物业服务合同", "对共有部分的使用、经营等情况享有知情权、监督权", "监督维修资金的管理和使用", "法律、法规规定的其他权利"]⟩
theorem rule_6294190bf7d2_16 (e : Evidence) (k : Nat) (s : String) (h : check_6294190bf7d2_16.items[k]? = some s) :
    (review check_6294190bf7d2_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6294190bf7d2_16 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_6294190bf7d2_16 e k s h, applicable check_6294190bf7d2_16 e k s h⟩
example : probes check_6294190bf7d2_16 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第二十八条（节选）　县级以上人民政府管道保护主管部门及其他有关部门依法对管道保护进行监督检查时，可以行使下列职权：（一）进入现场进行检查，查阅、复制管道保护有关的记录和其他资料，向有关单位和人员了解情况；（二）对检查中发现的不符合管道保护要求的违法行为，当场予以纠正或者要求限期改正；（三）法律、法规规定的其他职权。
逐项职权核对
-/
def check_6e85c9b5517a_28 : Rule := ⟨.power, "县级以上人民政府管道保护主管部门及其他有关部门依法对管道保护进行监督检查时，可以行使下列职权：", ["进入现场进行检查，查阅、复制管道保护有关的记录和其他资料，向有关单位和人员了解情况", "对检查中发现的不符合管道保护要求的违法行为，当场予以纠正或者要求限期改正", "法律、法规规定的其他职权"]⟩
theorem rule_6e85c9b5517a_28 (e : Evidence) (k : Nat) (s : String) (h : check_6e85c9b5517a_28.items[k]? = some s) :
    (review check_6e85c9b5517a_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6e85c9b5517a_28 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_6e85c9b5517a_28 e k s h, applicable check_6e85c9b5517a_28 e k s h⟩
example : probes check_6e85c9b5517a_28 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十四条（节选）　科协应当促进科技创新与经济社会发展深度融合，为创新驱动发展提供下列服务：（一）开展学术交流，优化学术环境，促进学科发展；（二）组织科技工作者开展科技创新，着力攻克关键核心技术，推动科学技术成果转化应用；（三）组织学会依法有序承接政府相关职能转移事项或者委托事项；（四）组织学会、科技工作者加强与企业的协作，推动建立产学研融合创新联合体和协同创新共同体；（五）开展民间国际科学技术交流活动，促进国际科学技术合作和友好交往，为国际科学技术组织和海外科学技术人才交流合作、创新创业提供服务；（六）组织开展其他科技创新活动。
逐项履行核对
-/
def check_bd5939e331e1_14 : Rule := ⟨.duty, "科协应当促进科技创新与经济社会发展深度融合，为创新驱动发展提供下列服务：", ["开展学术交流，优化学术环境，促进学科发展", "组织科技工作者开展科技创新，着力攻克关键核心技术，推动科学技术成果转化应用", "组织学会依法有序承接政府相关职能转移事项或者委托事项", "组织学会、科技工作者加强与企业的协作，推动建立产学研融合创新联合体和协同创新共同体", "开展民间国际科学技术交流活动，促进国际科学技术合作和友好交往，为国际科学技术组织和海外科学技术人才交流合作、创新创业提供服务", "组织开展其他科技创新活动"]⟩
theorem rule_bd5939e331e1_14 (e : Evidence) (k : Nat) (s : String) (h : check_bd5939e331e1_14.items[k]? = some s) :
    (review check_bd5939e331e1_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bd5939e331e1_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_bd5939e331e1_14 e k s h, applicable check_bd5939e331e1_14 e k s h⟩
example : probes check_bd5939e331e1_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第十六条（节选）　科协应当推动科技智库建设，为党和政府科学决策提供下列服务：（一）遴选具有科学精神、战略思维、系统思维、创新能力的专家，建立决策咨询专家团队；（二）组织学会开展学术交流、成果评价、成果转化、标准研制等活动，提出决策咨询建议；（三）组织科技工作者参与经济社会发展和科技发展规划、计划及重大建设项目的决策咨询工作；（四）其他有关决策咨询服务活动。
逐项履行核对
-/
def check_bd5939e331e1_16 : Rule := ⟨.duty, "科协应当推动科技智库建设，为党和政府科学决策提供下列服务：", ["遴选具有科学精神、战略思维、系统思维、创新能力的专家，建立决策咨询专家团队", "组织学会开展学术交流、成果评价、成果转化、标准研制等活动，提出决策咨询建议", "组织科技工作者参与经济社会发展和科技发展规划、计划及重大建设项目的决策咨询工作", "其他有关决策咨询服务活动"]⟩
theorem rule_bd5939e331e1_16 (e : Evidence) (k : Nat) (s : String) (h : check_bd5939e331e1_16.items[k]? = some s) :
    (review check_bd5939e331e1_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_bd5939e331e1_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_bd5939e331e1_16 e k s h, applicable check_bd5939e331e1_16 e k s h⟩
example : probes check_bd5939e331e1_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四十三条（节选）　发布三级、四级警报，宣布进入预警期后，县级以上人民政府应当根据即将发生的自然灾害的特点和可能造成的危害，采取下列措施：（一）启动应急预案；（二）加强应急值守，涉灾部门和有关灾情主管单位及时收集、报送灾情信息；（三）组织有关部门、单位加强对报警设施和应急救援设备设施检测和维护，使其处于良好状态，确保正常使用；（四）加强自然灾害发生、发展的监测、预报和预警工作；（五）组织有关部门、单位和专家对灾害风险随时进行会商评估，预测发生自然灾害可能性的大小、影响范围和强度及可能发生的自然灾害级别，及时调整相关预警措施；（六）派出工作组赶赴预警地区指导自然灾害风险防范应对工作；（七）通过广播、电视、报刊、互联网、手机短信、户外电子屏、宣传车或者组织人员逐户通知等方式向社会发布规避自然灾害风险的警告，宣传避险常识和技能，提示公众做好自救互救准备，对老、幼、病、残等特殊人群和学校等特殊场所以及警报盲区，应当采取有针对性的公告方式。
逐项履行核对
-/
def check_46c6e8b741f1_43 : Rule := ⟨.duty, "发布三级、四级警报，宣布进入预警期后，县级以上人民政府应当根据即将发生的自然灾害的特点和可能造成的危害，采取下列措施：", ["启动应急预案", "加强应急值守，涉灾部门和有关灾情主管单位及时收集、报送灾情信息", "组织有关部门、单位加强对报警设施和应急救援设备设施检测和维护，使其处于良好状态，确保正常使用", "加强自然灾害发生、发展的监测、预报和预警工作", "组织有关部门、单位和专家对灾害风险随时进行会商评估，预测发生自然灾害可能性的大小、影响范围和强度及可能发生的自然灾害级别，及时调整相关预警措施", "派出工作组赶赴预警地区指导自然灾害风险防范应对工作", "通过广播、电视、报刊、互联网、手机短信、户外电子屏、宣传车或者组织人员逐户通知等方式向社会发布规避自然灾害风险的警告，宣传避险常识和技能，提示公众做好自救互救准备，对老、幼、病、残等特殊人群和学校等特殊场所以及警报盲区，应当采取有针对性的公告方式"]⟩
theorem rule_46c6e8b741f1_43 (e : Evidence) (k : Nat) (s : String) (h : check_46c6e8b741f1_43.items[k]? = some s) :
    (review check_46c6e8b741f1_43 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_46c6e8b741f1_43 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_46c6e8b741f1_43 e k s h, applicable check_46c6e8b741f1_43 e k s h⟩
example : probes check_46c6e8b741f1_43 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第二十五条（节选）　茶树种植企业、茶叶加工企业、农民专业合作经济组织和家庭农场等生产经营主体，应当建立茶树鲜叶质量安全自检制度，定期对茶叶加工生产状况进行检查评价，建立茶叶加工生产记录档案，如实记载下列事项：（一）茶树鲜叶的品种、等级、数量、进场（厂）时间，以及供货者名称、地址、联系方式等内容，并保存相关凭证；（二）生产的茶种类、等级、数量、入库时间、出库时间、贮存条件等。
逐项履行核对
-/
def check_4d625032bfb3_25 : Rule := ⟨.duty, "茶树种植企业、茶叶加工企业、农民专业合作经济组织和家庭农场等生产经营主体，应当建立茶树鲜叶质量安全自检制度，定期对茶叶加工生产状况进行检查评价，建立茶叶加工生产记录档案，如实记载下列事项：", ["茶树鲜叶的品种、等级、数量、进场（厂）时间，以及供货者名称、地址、联系方式等内容，并保存相关凭证", "生产的茶种类、等级、数量、入库时间、出库时间、贮存条件等"]⟩
theorem rule_4d625032bfb3_25 (e : Evidence) (k : Nat) (s : String) (h : check_4d625032bfb3_25.items[k]? = some s) :
    (review check_4d625032bfb3_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4d625032bfb3_25 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4d625032bfb3_25 e k s h, applicable check_4d625032bfb3_25 e k s h⟩
example : probes check_4d625032bfb3_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十七条（节选）　邮政管理部门进行监督检查时，可以采取下列措施：（一）进入邮政企业、快递企业或者涉嫌发生违反本条例活动的其他场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关文件、资料凭证；（四）经邮政管理部门负责人批准，查封与违反本条例活动有关的场所，扣押用于违反本条例活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查；（五）法律、法规赋予的其他职权。
逐项权限核对
-/
def check_9f258ebe6e1e_47 : Rule := ⟨.option, "邮政管理部门进行监督检查时，可以采取下列措施：", ["进入邮政企业、快递企业或者涉嫌发生违反本条例活动的其他场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关文件、资料凭证", "经邮政管理部门负责人批准，查封与违反本条例活动有关的场所，扣押用于违反本条例活动的运输工具以及相关物品，对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查", "法律、法规赋予的其他职权"]⟩
theorem rule_9f258ebe6e1e_47 (e : Evidence) (k : Nat) (s : String) (h : check_9f258ebe6e1e_47.items[k]? = some s) :
    (review check_9f258ebe6e1e_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9f258ebe6e1e_47 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_9f258ebe6e1e_47 e k s h, applicable check_9f258ebe6e1e_47 e k s h⟩
example : probes check_9f258ebe6e1e_47 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
