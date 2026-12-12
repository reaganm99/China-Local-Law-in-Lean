import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十九条（节选）　当事人在人民调解活动中享有下列权利：（一）选择或者接受人民调解员；（二）接受调解、拒绝调解或者要求终止调解；（三）要求调解公开或者不公开进行；（四）自主表达意愿、自愿达成调解协议；（五）委托代理人参与调解；（六）要求有关调解人员回避。
逐项权利核对
-/
def check_396b79cd5006_39 : Rule := ⟨.right, "当事人在人民调解活动中享有下列权利：", ["选择或者接受人民调解员", "接受调解、拒绝调解或者要求终止调解", "要求调解公开或者不公开进行", "自主表达意愿、自愿达成调解协议", "委托代理人参与调解", "要求有关调解人员回避"]⟩
theorem rule_396b79cd5006_39 (e : Evidence) (k : Nat) (s : String) (h : check_396b79cd5006_39.items[k]? = some s) :
    (review check_396b79cd5006_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_396b79cd5006_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_396b79cd5006_39 e k s h, applicable check_396b79cd5006_39 e k s h⟩
example : probes check_396b79cd5006_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十七条（节选）　辅警享有下列权利：（一）获得履行职责应当具有的工作条件；（二）依法获得劳动报酬，享受福利及社会保险待遇；（三）参加业务技能培训；（四）对所在单位工作提出意见和建议；（五）依法对侵害自身合法权益的行为提出申诉、控告；（六）依法提出解除劳动合同；（七）法律法规规定和劳动合同约定的其他权利。
逐项权利核对
-/
def check_07d966e92372_17 : Rule := ⟨.right, "辅警享有下列权利：", ["获得履行职责应当具有的工作条件", "依法获得劳动报酬，享受福利及社会保险待遇", "参加业务技能培训", "对所在单位工作提出意见和建议", "依法对侵害自身合法权益的行为提出申诉、控告", "依法提出解除劳动合同", "法律法规规定和劳动合同约定的其他权利"]⟩
theorem rule_07d966e92372_17 (e : Evidence) (k : Nat) (s : String) (h : check_07d966e92372_17.items[k]? = some s) :
    (review check_07d966e92372_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_07d966e92372_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_07d966e92372_17 e k s h, applicable check_07d966e92372_17 e k s h⟩
example : probes check_07d966e92372_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第十七条（节选）　司法鉴定人执业享有下列权利：（一）了解、查阅与司法鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等；（二）要求委托人无偿提供和补充司法鉴定所需的鉴定材料；（三）拒绝接受不合法、不具备鉴定条件或者超出登记业务范围的鉴定委托；（四）进行鉴定所必需的检验、检查，参与委托人依法组织的勘查和模拟实验；（五）拒绝解决、回答与司法鉴定无关的问题；（六）司法鉴定意见不一致时，保留不同意见；（七）接受岗前培训和继续教育；（八）获得合法报酬；（九）法律、法规规定的其他权利。
逐项权利核对
-/
def check_81acc089d611_17 : Rule := ⟨.right, "司法鉴定人执业享有下列权利：", ["了解、查阅与司法鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等", "要求委托人无偿提供和补充司法鉴定所需的鉴定材料", "拒绝接受不合法、不具备鉴定条件或者超出登记业务范围的鉴定委托", "进行鉴定所必需的检验、检查，参与委托人依法组织的勘查和模拟实验", "拒绝解决、回答与司法鉴定无关的问题", "司法鉴定意见不一致时，保留不同意见", "接受岗前培训和继续教育", "获得合法报酬", "法律、法规规定的其他权利"]⟩
theorem rule_81acc089d611_17 (e : Evidence) (k : Nat) (s : String) (h : check_81acc089d611_17.items[k]? = some s) :
    (review check_81acc089d611_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_81acc089d611_17 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_81acc089d611_17 e k s h, applicable check_81acc089d611_17 e k s h⟩
example : probes check_81acc089d611_17 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十条（节选）　宗教教职人员依法享有下列权利：（一）主持宗教活动、举行宗教仪式；（二）从事宗教典籍整理，进行宗教教义教规和宗教文化研究；（三）从事、接受宗教教育培训，考取学衔；（四）参与所在宗教团体、宗教院校、宗教活动场所的管理，按照程序担任相应的职务；（五）开展公益慈善活动；（六）参加社会保障并享有相关权利；（七）法律、法规和规章规定的其他权利。
逐项权利核对
-/
def check_72b689561d53_30 : Rule := ⟨.right, "宗教教职人员依法享有下列权利：", ["主持宗教活动、举行宗教仪式", "从事宗教典籍整理，进行宗教教义教规和宗教文化研究", "从事、接受宗教教育培训，考取学衔", "参与所在宗教团体、宗教院校、宗教活动场所的管理，按照程序担任相应的职务", "开展公益慈善活动", "参加社会保障并享有相关权利", "法律、法规和规章规定的其他权利"]⟩
theorem rule_72b689561d53_30 (e : Evidence) (k : Nat) (s : String) (h : check_72b689561d53_30.items[k]? = some s) :
    (review check_72b689561d53_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_72b689561d53_30 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_72b689561d53_30 e k s h, applicable check_72b689561d53_30 e k s h⟩
example : probes check_72b689561d53_30 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十二条（节选）　农牧民专业合作社应当为每个成员设立成员账户，主要记载下列内容：（一）该成员的出资额；（二）量化为该成员的公积金份额；（三）该成员与本社的交易量（额）；（四）接受财政直接补助和他人捐赠形成的财产平均量化到该成员的份额；（五）该成员从本社取得的盈余返还和剩余盈余分配。
逐项履行核对
-/
def check_d65b11640eb8_12 : Rule := ⟨.duty, "农牧民专业合作社应当为每个成员设立成员账户，主要记载下列内容：", ["该成员的出资额", "量化为该成员的公积金份额", "该成员与本社的交易量（额）", "接受财政直接补助和他人捐赠形成的财产平均量化到该成员的份额", "该成员从本社取得的盈余返还和剩余盈余分配"]⟩
theorem rule_d65b11640eb8_12 (e : Evidence) (k : Nat) (s : String) (h : check_d65b11640eb8_12.items[k]? = some s) :
    (review check_d65b11640eb8_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d65b11640eb8_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d65b11640eb8_12 e k s h, applicable check_d65b11640eb8_12 e k s h⟩
example : probes check_d65b11640eb8_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第二十一条（节选）　县级以上人民政府及其农业农村等部门，应当对农牧民专业合作社的建设和发展提供下列指导和服务：（一）开展相关法律法规宣传教育，组织经营管理人员进行专业知识和技术培训；（二）提供政策咨询和市场、技术等相关信息；（三）指导建立健全内部运行、财务会计和生产经营等管理制度；（四）引导开展标准化生产和规模经营，推行绿色生产方式，发展循环农牧业，落实农畜产品质量安全监管和追溯制度；（五）指导申报有关扶持项目，协调解决生产经营过程中的困难和问题。
逐项履行核对
-/
def check_d65b11640eb8_21 : Rule := ⟨.duty, "县级以上人民政府及其农业农村等部门，应当对农牧民专业合作社的建设和发展提供下列指导和服务：", ["开展相关法律法规宣传教育，组织经营管理人员进行专业知识和技术培训", "提供政策咨询和市场、技术等相关信息", "指导建立健全内部运行、财务会计和生产经营等管理制度", "引导开展标准化生产和规模经营，推行绿色生产方式，发展循环农牧业，落实农畜产品质量安全监管和追溯制度", "指导申报有关扶持项目，协调解决生产经营过程中的困难和问题"]⟩
theorem rule_d65b11640eb8_21 (e : Evidence) (k : Nat) (s : String) (h : check_d65b11640eb8_21.items[k]? = some s) :
    (review check_d65b11640eb8_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d65b11640eb8_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d65b11640eb8_21 e k s h, applicable check_d65b11640eb8_21 e k s h⟩
example : probes check_d65b11640eb8_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五十三条（节选）　消费者协会依法履行下列各项公益性职责:（一）向消费者提供消费信息和咨询服务，提高消费者维护自身合法权益的能力，引导文明、健康、节约资源和保护环境的消费方式；（二）参与制定有关消费者权益的地方性法规、规章和强制性标准；（三）参与有关行政部门对商品和服务的监督、检查；（四）就有关消费者合法权益的问题，向有关部门反映、查询，提出建议；（五）受理消费者的投诉，并对投诉事项进行调查、调解；（六）投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当告知鉴定意见；（七）就损害消费者合法权益的行为，支持受损害的消费者依照有关法律、法规及本办法提起诉讼；（八）对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评；（九）参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会；（十）推动跨区域、跨境消费争议解决及信息互通共享；（十一）法律法规规定的其他职责。
逐项分工核对
-/
def check_eb986fca3ed3_53 : Rule := ⟨.responsibility, "消费者协会依法履行下列各项公益性职责:", ["向消费者提供消费信息和咨询服务，提高消费者维护自身合法权益的能力，引导文明、健康、节约资源和保护环境的消费方式", "参与制定有关消费者权益的地方性法规、规章和强制性标准", "参与有关行政部门对商品和服务的监督、检查", "就有关消费者合法权益的问题，向有关部门反映、查询，提出建议", "受理消费者的投诉，并对投诉事项进行调查、调解", "投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人鉴定，鉴定人应当告知鉴定意见", "就损害消费者合法权益的行为，支持受损害的消费者依照有关法律、法规及本办法提起诉讼", "对损害消费者合法权益的行为，通过大众传播媒介予以揭露、批评", "参与关系消费者切身利益的公用事业、公益性服务、自然垄断经营的商品价格听证会", "推动跨区域、跨境消费争议解决及信息互通共享", "法律法规规定的其他职责"]⟩
theorem rule_eb986fca3ed3_53 (e : Evidence) (k : Nat) (s : String) (h : check_eb986fca3ed3_53.items[k]? = some s) :
    (review check_eb986fca3ed3_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_eb986fca3ed3_53 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_eb986fca3ed3_53 e k s h, applicable check_eb986fca3ed3_53 e k s h⟩
example : probes check_eb986fca3ed3_53 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第三十九条（节选）　县级以上人民政府农业农村、林业和草原主管部门在种子行政执法过程中有权采取下列措施：（一）对生产、经营、加工、储运种子的场所实施现场检查；（二）对种子进行取样测试、试验或者检验；（三）查阅、复制、摘录有关合同、票据、账簿、生产经营档案及其他相关资料；（四）对有依据确定种子不符合保障人体健康标准或者有其他严重质量问题的，责令当事人予以封存或者依法采取其他措施；（五）依法查封从事种子违法生产经营的场所，扣押有证据证明违法生产经营的种子以及用于违法生产经营的工具、设备及运输工具。
逐项权利核对
-/
def check_ff32757226c4_39 : Rule := ⟨.right, "县级以上人民政府农业农村、林业和草原主管部门在种子行政执法过程中有权采取下列措施：", ["对生产、经营、加工、储运种子的场所实施现场检查", "对种子进行取样测试、试验或者检验", "查阅、复制、摘录有关合同、票据、账簿、生产经营档案及其他相关资料", "对有依据确定种子不符合保障人体健康标准或者有其他严重质量问题的，责令当事人予以封存或者依法采取其他措施", "依法查封从事种子违法生产经营的场所，扣押有证据证明违法生产经营的种子以及用于违法生产经营的工具、设备及运输工具"]⟩
theorem rule_ff32757226c4_39 (e : Evidence) (k : Nat) (s : String) (h : check_ff32757226c4_39.items[k]? = some s) :
    (review check_ff32757226c4_39 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ff32757226c4_39 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ff32757226c4_39 e k s h, applicable check_ff32757226c4_39 e k s h⟩
example : probes check_ff32757226c4_39 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第二十七条（节选）　科普工作者享有下列权利：（一）依法创办或者参加科普组织，自主开展科普活动；（二）申请科普项目经费，获得资助；（三）从科普有偿服务活动中获得合法报酬；（四）取得名誉、荣誉、奖励和有关知识产权；（五）接受继续教育和专业技术培训、参加科技学术交流；（六）对科普工作提出意见和建议；（七）法律、法规规定的其他权利。
逐项权利核对
-/
def check_e2d48b415f45_27 : Rule := ⟨.right, "科普工作者享有下列权利：", ["依法创办或者参加科普组织，自主开展科普活动", "申请科普项目经费，获得资助", "从科普有偿服务活动中获得合法报酬", "取得名誉、荣誉、奖励和有关知识产权", "接受继续教育和专业技术培训、参加科技学术交流", "对科普工作提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_e2d48b415f45_27 (e : Evidence) (k : Nat) (s : String) (h : check_e2d48b415f45_27.items[k]? = some s) :
    (review check_e2d48b415f45_27 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e2d48b415f45_27 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_e2d48b415f45_27 e k s h, applicable check_e2d48b415f45_27 e k s h⟩
example : probes check_e2d48b415f45_27 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十条（节选）　志愿者享有下列权利：（一）获得志愿服务活动所需要的知识和技能培训；（二）获得从事志愿服务活动的真实、准确、完整的信息和所必要的物质、安全保障；（三）对志愿服务组织的工作进行监督，提出意见、建议；（四）自身遇到困难时有获得志愿者组织帮助的优先权；（五）加入、退出志愿者组织的自由；（六）法律法规和志愿者组织章程所赋予的其他权利。
逐项权利核对
-/
def check_4981980315b6_10 : Rule := ⟨.right, "志愿者享有下列权利：", ["获得志愿服务活动所需要的知识和技能培训", "获得从事志愿服务活动的真实、准确、完整的信息和所必要的物质、安全保障", "对志愿服务组织的工作进行监督，提出意见、建议", "自身遇到困难时有获得志愿者组织帮助的优先权", "加入、退出志愿者组织的自由", "法律法规和志愿者组织章程所赋予的其他权利"]⟩
theorem rule_4981980315b6_10 (e : Evidence) (k : Nat) (s : String) (h : check_4981980315b6_10.items[k]? = some s) :
    (review check_4981980315b6_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4981980315b6_10 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_4981980315b6_10 e k s h, applicable check_4981980315b6_10 e k s h⟩
example : probes check_4981980315b6_10 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第十八条（节选）　教育督导机构实施教育督导，可以采取下列方式：（一）听取被督导单位的情况报告；（二）查阅、复制财务账目和与督导事项有关的其他文件资料；（三）参加教育教学活动或者进行其他现场调查；（四）参加有关工作会议或者组织召开座谈会；（五）开展问卷调查、测评、个别访谈；（六）依法可以采取的其他方式。
逐项权限核对
-/
def check_23ef6a56e9fa_18 : Rule := ⟨.option, "教育督导机构实施教育督导，可以采取下列方式：", ["听取被督导单位的情况报告", "查阅、复制财务账目和与督导事项有关的其他文件资料", "参加教育教学活动或者进行其他现场调查", "参加有关工作会议或者组织召开座谈会", "开展问卷调查、测评、个别访谈", "依法可以采取的其他方式"]⟩
theorem rule_23ef6a56e9fa_18 (e : Evidence) (k : Nat) (s : String) (h : check_23ef6a56e9fa_18.items[k]? = some s) :
    (review check_23ef6a56e9fa_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_23ef6a56e9fa_18 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_23ef6a56e9fa_18 e k s h, applicable check_23ef6a56e9fa_18 e k s h⟩
example : probes check_23ef6a56e9fa_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第五十五条（节选）　邮政管理机构进行监督检查时，可以采取下列措施：（一）进入邮政企业、快递企业或者涉嫌发生违反邮政法律、法规活动的其他场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关业务文件、单据凭证和其他资料；（四）经邮政管理机构负责人批准，依法查封违反邮政法律、法规活动有关的场所，扣押用于违反邮政法律、法规活动的运输工具以及相关物品,对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查。
逐项权限核对
-/
def check_0d2d1d5d9e34_55 : Rule := ⟨.option, "邮政管理机构进行监督检查时，可以采取下列措施：", ["进入邮政企业、快递企业或者涉嫌发生违反邮政法律、法规活动的其他场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关业务文件、单据凭证和其他资料", "经邮政管理机构负责人批准，依法查封违反邮政法律、法规活动有关的场所，扣押用于违反邮政法律、法规活动的运输工具以及相关物品,对信件以外的涉嫌夹带禁止寄递或者限制寄递物品的邮件、快件开拆检查"]⟩
theorem rule_0d2d1d5d9e34_55 (e : Evidence) (k : Nat) (s : String) (h : check_0d2d1d5d9e34_55.items[k]? = some s) :
    (review check_0d2d1d5d9e34_55 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d2d1d5d9e34_55 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_0d2d1d5d9e34_55 e k s h, applicable check_0d2d1d5d9e34_55 e k s h⟩
example : probes check_0d2d1d5d9e34_55 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
