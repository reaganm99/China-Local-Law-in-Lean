import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第三十五条（节选）　交通运输主管部门及其交通建设工程监督机构根据职责开展监督检查时，有权采取下列措施：（一）进入施工现场进行检查；（二）询问被检查单位工作人员，要求其说明有关情况；（三）要求被检查单位提供有关工程质量和安全生产的资料；（四）对工程材料、构配件、工程实体质量等进行抽样检测；（五）对发现的工程质量和安全生产问题或者违法行为，依法责令改正、立即排除事故隐患，依法采取强制措施等；（六）约谈被检查单位相关负责人；（七）法律、法规规定的其他措施。
逐项权利核对
-/
def check_9b3bd28c1598_35 : Rule := ⟨.right, "交通运输主管部门及其交通建设工程监督机构根据职责开展监督检查时，有权采取下列措施：", ["进入施工现场进行检查", "询问被检查单位工作人员，要求其说明有关情况", "要求被检查单位提供有关工程质量和安全生产的资料", "对工程材料、构配件、工程实体质量等进行抽样检测", "对发现的工程质量和安全生产问题或者违法行为，依法责令改正、立即排除事故隐患，依法采取强制措施等", "约谈被检查单位相关负责人", "法律、法规规定的其他措施"]⟩
theorem rule_9b3bd28c1598_35 (e : Evidence) (k : Nat) (s : String) (h : check_9b3bd28c1598_35.items[k]? = some s) :
    (review check_9b3bd28c1598_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9b3bd28c1598_35 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_9b3bd28c1598_35 e k s h, applicable check_9b3bd28c1598_35 e k s h⟩
example : probes check_9b3bd28c1598_35 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第二十六条（节选）　当事人在调解活动中享有下列权利：（一）选择、接受人民调解员；（二）接受、拒绝或者终止调解；（三）要求公开或者不公开调解；（四）自主表达意愿和自愿达成调解协议；（五）委托代理人参与调解。
逐项权利核对
-/
def check_1ea037ef26d3_26 : Rule := ⟨.right, "当事人在调解活动中享有下列权利：", ["选择、接受人民调解员", "接受、拒绝或者终止调解", "要求公开或者不公开调解", "自主表达意愿和自愿达成调解协议", "委托代理人参与调解"]⟩
theorem rule_1ea037ef26d3_26 (e : Evidence) (k : Nat) (s : String) (h : check_1ea037ef26d3_26.items[k]? = some s) :
    (review check_1ea037ef26d3_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ea037ef26d3_26 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1ea037ef26d3_26 e k s h, applicable check_1ea037ef26d3_26 e k s h⟩
example : probes check_1ea037ef26d3_26 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第六条（节选）　职工代表大会行使下列职权：（一）审议通过集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（二）选举、罢免参加平等协商的职工方协商代表和职工董事、职工监事，听取其履行职责情况报告；（三）选举参加债权人会议和进入债权人委员会中的职工代表；（四）讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见；（五）对企业经营管理和劳动管理提出意见和建议；（六）围绕企业经营管理和职工生活福利等事项，征集职工代表大会代表提案和合理化建议；（七）监督企业执行劳动法律法规、实行企业事务公开、履行集体合同和劳动合同、执行职工代表大会决议和办理职工代表大会提案的情况；（八）法律法规规定的其他权利。
逐项职权核对
-/
def check_ae37a3ab3520_6 : Rule := ⟨.power, "职工代表大会行使下列职权：", ["审议通过集体合同草案和劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "选举、罢免参加平等协商的职工方协商代表和职工董事、职工监事，听取其履行职责情况报告", "选举参加债权人会议和进入债权人委员会中的职工代表", "讨论企业有关劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利、职工培训、劳动纪律以及劳动定额管理等直接涉及职工切身利益的规章制度草案或者重大事项方案，提出意见", "对企业经营管理和劳动管理提出意见和建议", "围绕企业经营管理和职工生活福利等事项，征集职工代表大会代表提案和合理化建议", "监督企业执行劳动法律法规、实行企业事务公开、履行集体合同和劳动合同、执行职工代表大会决议和办理职工代表大会提案的情况", "法律法规规定的其他权利"]⟩
theorem rule_ae37a3ab3520_6 (e : Evidence) (k : Nat) (s : String) (h : check_ae37a3ab3520_6.items[k]? = some s) :
    (review check_ae37a3ab3520_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ae37a3ab3520_6 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_ae37a3ab3520_6 e k s h, applicable check_ae37a3ab3520_6 e k s h⟩
example : probes check_ae37a3ab3520_6 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《江苏省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141
原文节选
第十六条（节选）　区域、行业职工代表大会行使下列职权：（一）听取和讨论本区域、行业内有关经济发展、劳动用工、企业管理、社会保障等情况的报告，提出意见和建议；（二）审议通过区域、行业集体合同及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案；（三）监督区域、行业内有关企业执行劳动法律法规、实行企业事务公开、履行集体合同与劳动合同、执行职工代表大会决议等情况。
逐项职权核对
-/
def check_ae37a3ab3520_16 : Rule := ⟨.power, "区域、行业职工代表大会行使下列职权：", ["听取和讨论本区域、行业内有关经济发展、劳动用工、企业管理、社会保障等情况的报告，提出意见和建议", "审议通过区域、行业集体合同及劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同草案", "监督区域、行业内有关企业执行劳动法律法规、实行企业事务公开、履行集体合同与劳动合同、执行职工代表大会决议等情况"]⟩
theorem rule_ae37a3ab3520_16 (e : Evidence) (k : Nat) (s : String) (h : check_ae37a3ab3520_16.items[k]? = some s) :
    (review check_ae37a3ab3520_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ae37a3ab3520_16 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_ae37a3ab3520_16 e k s h, applicable check_ae37a3ab3520_16 e k s h⟩
example : probes check_ae37a3ab3520_16 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十三条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）向他人转让该科技成果；（三）许可他人使用该科技成果；（四）以该科技成果作为合作条件，与他人共同实施转化；（五）以该科技成果作价投资，折算股份或者出资比例；（六）其他协商确定的方式。
逐项权限核对
-/
def check_dffa907e08c8_13 : Rule := ⟨.option, "科技成果持有者可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_dffa907e08c8_13 (e : Evidence) (k : Nat) (s : String) (h : check_dffa907e08c8_13.items[k]? = some s) :
    (review check_dffa907e08c8_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dffa907e08c8_13 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_dffa907e08c8_13 e k s h, applicable check_dffa907e08c8_13 e k s h⟩
example : probes check_dffa907e08c8_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十六条（节选）　研究开发机构、高等学校等单位将职务科技成果的长期使用权赋予科技成果完成人的，可以采取下列途径进行科技成果转化：（一）单位一次性收取使用费，由成果完成人自主实施转化；（二）单位在一定期限内不收取使用费，成果完成人自主实施转化，期满后单位再按照约定收取使用费；（三）成果完成人以科技成果使用权作价入股，企业产生收益后，单位和成果完成人按照约定比例获得转化收益；（四）其他协商确定的方式。
逐项权限核对
-/
def check_dffa907e08c8_16 : Rule := ⟨.option, "研究开发机构、高等学校等单位将职务科技成果的长期使用权赋予科技成果完成人的，可以采取下列途径进行科技成果转化：", ["单位一次性收取使用费，由成果完成人自主实施转化", "单位在一定期限内不收取使用费，成果完成人自主实施转化，期满后单位再按照约定收取使用费", "成果完成人以科技成果使用权作价入股，企业产生收益后，单位和成果完成人按照约定比例获得转化收益", "其他协商确定的方式"]⟩
theorem rule_dffa907e08c8_16 (e : Evidence) (k : Nat) (s : String) (h : check_dffa907e08c8_16.items[k]? = some s) :
    (review check_dffa907e08c8_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dffa907e08c8_16 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_dffa907e08c8_16 e k s h, applicable check_dffa907e08c8_16 e k s h⟩
example : probes check_dffa907e08c8_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第二十二条（节选）　研究开发机构、高等学校等单位将科技成果作价投资可以采取下列形式：（一）以本单位名义将科技成果作价投资；（二）通过资产划拨等方式将科技成果转移至本单位独资设立的负责资产管理的法人，并以该法人名义将科技成果作价投资；（三）与完成、转化职务科技成果做出重要贡献的人员对科技成果作价投资所形成股份或者出资比例的分配作出明确约定，以本单位和相关人员名义将该科技成果作价投资。
逐项权限核对
-/
def check_dffa907e08c8_22 : Rule := ⟨.option, "研究开发机构、高等学校等单位将科技成果作价投资可以采取下列形式：", ["以本单位名义将科技成果作价投资", "通过资产划拨等方式将科技成果转移至本单位独资设立的负责资产管理的法人，并以该法人名义将科技成果作价投资", "与完成、转化职务科技成果做出重要贡献的人员对科技成果作价投资所形成股份或者出资比例的分配作出明确约定，以本单位和相关人员名义将该科技成果作价投资"]⟩
theorem rule_dffa907e08c8_22 (e : Evidence) (k : Nat) (s : String) (h : check_dffa907e08c8_22.items[k]? = some s) :
    (review check_dffa907e08c8_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dffa907e08c8_22 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_dffa907e08c8_22 e k s h, applicable check_dffa907e08c8_22 e k s h⟩
example : probes check_dffa907e08c8_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第十条（节选）　台湾同胞投资者可以依法进行下列投资：（一）合作勘探、开采、提炼或者开发自然资源；（二）开展补偿贸易、加工装配、合作生产；（三）购买股票、债券，或者以企业的股份、出资额投资及其他形式的参股；（四）知识产权的开发和利用；（五）购买、租赁或者承包企业；（六）购置房产；（七）取得土地使用权，开发经营；（八）国家允许的其他投资。
逐项权限核对
-/
def check_0ceedc21338d_10 : Rule := ⟨.option, "台湾同胞投资者可以依法进行下列投资：", ["合作勘探、开采、提炼或者开发自然资源", "开展补偿贸易、加工装配、合作生产", "购买股票、债券，或者以企业的股份、出资额投资及其他形式的参股", "知识产权的开发和利用", "购买、租赁或者承包企业", "购置房产", "取得土地使用权，开发经营", "国家允许的其他投资"]⟩
theorem rule_0ceedc21338d_10 (e : Evidence) (k : Nat) (s : String) (h : check_0ceedc21338d_10.items[k]? = some s) :
    (review check_0ceedc21338d_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0ceedc21338d_10 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_0ceedc21338d_10 e k s h, applicable check_0ceedc21338d_10 e k s h⟩
example : probes check_0ceedc21338d_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第四条（节选）　信访工作应当坚持中国共产党领导、坚持以人民为中心，遵循下列原则：（一）属地管理、分级负责，谁主管、谁负责；（二）依法及时就地解决问题；（三）诉访分离，分类处理；（四）源头预防与矛盾化解并重；（五）处理实际问题与疏导教育相结合。
逐项履行核对
-/
def check_b6b5b679d27a_4 : Rule := ⟨.duty, "信访工作应当坚持中国共产党领导、坚持以人民为中心，遵循下列原则：", ["属地管理、分级负责，谁主管、谁负责", "依法及时就地解决问题", "诉访分离，分类处理", "源头预防与矛盾化解并重", "处理实际问题与疏导教育相结合"]⟩
theorem rule_b6b5b679d27a_4 (e : Evidence) (k : Nat) (s : String) (h : check_b6b5b679d27a_4.items[k]? = some s) :
    (review check_b6b5b679d27a_4 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6b5b679d27a_4 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6b5b679d27a_4 e k s h, applicable check_b6b5b679d27a_4 e k s h⟩
example : probes check_b6b5b679d27a_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第二十一条（节选）　国家机关应当向社会公开下列事项：（一）本机关信访工作机构的网址、通信地址、投诉电话、接待地址以及接待时间；（二）受理信访事项的范围；（三）办理信访事项的程序；（四）查询信访事项办理进展、结果的方式；（五）与信访工作有关的法律、法规、规章、工作制度；（六）其他应当公开的事项。
逐项履行核对
-/
def check_b6b5b679d27a_21 : Rule := ⟨.duty, "国家机关应当向社会公开下列事项：", ["本机关信访工作机构的网址、通信地址、投诉电话、接待地址以及接待时间", "受理信访事项的范围", "办理信访事项的程序", "查询信访事项办理进展、结果的方式", "与信访工作有关的法律、法规、规章、工作制度", "其他应当公开的事项"]⟩
theorem rule_b6b5b679d27a_21 (e : Evidence) (k : Nat) (s : String) (h : check_b6b5b679d27a_21.items[k]? = some s) :
    (review check_b6b5b679d27a_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6b5b679d27a_21 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b6b5b679d27a_21 e k s h, applicable check_b6b5b679d27a_21 e k s h⟩
example : probes check_b6b5b679d27a_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第七十八条（节选）　民政部门以及其他有关部门依法对养老服务组织实施监督检查，可以采取下列措施：（一）向养老服务组织和个人了解情况；（二）进入养老服务组织进行现场检查；（三）查阅或者复制有关合同、票据、账簿以及其他有关资料。
逐项权限核对
-/
def check_56e31841522b_78 : Rule := ⟨.option, "民政部门以及其他有关部门依法对养老服务组织实施监督检查，可以采取下列措施：", ["向养老服务组织和个人了解情况", "进入养老服务组织进行现场检查", "查阅或者复制有关合同、票据、账簿以及其他有关资料"]⟩
theorem rule_56e31841522b_78 (e : Evidence) (k : Nat) (s : String) (h : check_56e31841522b_78.items[k]? = some s) :
    (review check_56e31841522b_78 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_56e31841522b_78 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_56e31841522b_78 e k s h, applicable check_56e31841522b_78 e k s h⟩
example : probes check_56e31841522b_78 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三十五条（节选）　县级以上农村土地承包主管部门依法监督检查土地承包与土地经营权流转及合同管理时，有权采取下列措施：（一）要求被检查的单位、组织和个人提供有关土地承包或者土地经营权流转的资料；（二）要求被检查的单位、组织和个人就有关土地承包或者土地经营权流转等问题作出如实说明。
逐项权利核对
-/
def check_39d80c234802_35 : Rule := ⟨.right, "县级以上农村土地承包主管部门依法监督检查土地承包与土地经营权流转及合同管理时，有权采取下列措施：", ["要求被检查的单位、组织和个人提供有关土地承包或者土地经营权流转的资料", "要求被检查的单位、组织和个人就有关土地承包或者土地经营权流转等问题作出如实说明"]⟩
theorem rule_39d80c234802_35 (e : Evidence) (k : Nat) (s : String) (h : check_39d80c234802_35.items[k]? = some s) :
    (review check_39d80c234802_35 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_39d80c234802_35 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_39d80c234802_35 e k s h, applicable check_39d80c234802_35 e k s h⟩
example : probes check_39d80c234802_35 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第七十七条（节选）　长三角区域协同立法可以采取下列方式：（一）各方就法规草案文本的全部内容协商一致，在相同或者相近的时间分别审议通过，同一时间施行；（二）各方就法规草案文本的部分内容协商一致，在一定时间内分别审议通过和施行。
逐项权限核对
-/
def check_b6c8d2f959a6_77 : Rule := ⟨.option, "长三角区域协同立法可以采取下列方式：", ["各方就法规草案文本的全部内容协商一致，在相同或者相近的时间分别审议通过，同一时间施行", "各方就法规草案文本的部分内容协商一致，在一定时间内分别审议通过和施行"]⟩
theorem rule_b6c8d2f959a6_77 (e : Evidence) (k : Nat) (s : String) (h : check_b6c8d2f959a6_77.items[k]? = some s) :
    (review check_b6c8d2f959a6_77 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b6c8d2f959a6_77 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_b6c8d2f959a6_77 e k s h, applicable check_b6c8d2f959a6_77 e k s h⟩
example : probes check_b6c8d2f959a6_77 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十四条（节选）　鉴定人在执业活动中享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料；（二）经委托人同意，可以询问与鉴定事项有关的当事人、证人、勘验人等相关人员；（三）进行鉴定所必需的检验、检查和模拟实验；（四）鉴定意见不一致时，保留不同意见；（五）获得合法报酬；（六）拒绝接受不合法、不具备鉴定条件或者超出其登记的执业类别的鉴定委托；（七）拒绝解决、回答与鉴定事项无关的问题；（八）法律、法规规定的其他权利。
逐项权利核对
-/
def check_8fa0cd95c18d_24 : Rule := ⟨.right, "鉴定人在执业活动中享有下列权利：", ["了解、查阅与鉴定事项有关的情况和资料", "经委托人同意，可以询问与鉴定事项有关的当事人、证人、勘验人等相关人员", "进行鉴定所必需的检验、检查和模拟实验", "鉴定意见不一致时，保留不同意见", "获得合法报酬", "拒绝接受不合法、不具备鉴定条件或者超出其登记的执业类别的鉴定委托", "拒绝解决、回答与鉴定事项无关的问题", "法律、法规规定的其他权利"]⟩
theorem rule_8fa0cd95c18d_24 (e : Evidence) (k : Nat) (s : String) (h : check_8fa0cd95c18d_24.items[k]? = some s) :
    (review check_8fa0cd95c18d_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8fa0cd95c18d_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_8fa0cd95c18d_24 e k s h, applicable check_8fa0cd95c18d_24 e k s h⟩
example : probes check_8fa0cd95c18d_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第二十五条（节选）　鉴定人在执业活动中履行下列义务：（一）在规定或者约定的时限内完成鉴定，并对鉴定意见负责；（二）依法回避；（三）保守在执业活动中知悉的国家秘密、商业秘密和个人隐私；（四）遵守司法鉴定程序规则以及相关鉴定技术规范；（五）妥善保管鉴定材料；（六）采用笔记、录音、录像、拍照等方式对鉴定过程进行实时记录；（七）依法出庭作证，回答与鉴定有关的问题；（八）法律、法规规定的其他义务。
逐项分工核对
-/
def check_8fa0cd95c18d_25 : Rule := ⟨.responsibility, "鉴定人在执业活动中履行下列义务：", ["在规定或者约定的时限内完成鉴定，并对鉴定意见负责", "依法回避", "保守在执业活动中知悉的国家秘密、商业秘密和个人隐私", "遵守司法鉴定程序规则以及相关鉴定技术规范", "妥善保管鉴定材料", "采用笔记、录音、录像、拍照等方式对鉴定过程进行实时记录", "依法出庭作证，回答与鉴定有关的问题", "法律、法规规定的其他义务"]⟩
theorem rule_8fa0cd95c18d_25 (e : Evidence) (k : Nat) (s : String) (h : check_8fa0cd95c18d_25.items[k]? = some s) :
    (review check_8fa0cd95c18d_25 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8fa0cd95c18d_25 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_8fa0cd95c18d_25 e k s h, applicable check_8fa0cd95c18d_25 e k s h⟩
example : probes check_8fa0cd95c18d_25 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十七条（节选）　在投票选举县、乡两级人民代表大会代表前，选举机构应当做好下列准备工作：（一）公布投票选举的具体时间、地点、方法，准备票箱和流动票箱、选票，布置投票站或者选举大会会场；（二）核实参选人数，落实外出选民的委托投票人；（三）培训工作人员。
逐项履行核对
-/
def check_85a0262c198f_47 : Rule := ⟨.duty, "在投票选举县、乡两级人民代表大会代表前，选举机构应当做好下列准备工作：", ["公布投票选举的具体时间、地点、方法，准备票箱和流动票箱、选票，布置投票站或者选举大会会场", "核实参选人数，落实外出选民的委托投票人", "培训工作人员"]⟩
theorem rule_85a0262c198f_47 (e : Evidence) (k : Nat) (s : String) (h : check_85a0262c198f_47.items[k]? = some s) :
    (review check_85a0262c198f_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_85a0262c198f_47 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_85a0262c198f_47 e k s h, applicable check_85a0262c198f_47 e k s h⟩
example : probes check_85a0262c198f_47 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第二十条（节选）　地方金融组织不得从事下列活动：（一）吸收存款或者变相吸收存款；（二）非法开展受托出借资金、受托投资、自营贷款等业务；（三）涂改、倒卖、出租、出借或者以其他形式非法转让金融业务许可证件或者经营资格批准文件；（四）挪用、侵占客户资金；（五）进行欺诈、虚假宣传；（六）明知或者应知其他组织、个人从事非法活动，而为其提供便利；（七）以暴力、威胁或者其他非法手段催收债务；（八）法律、法规和国家规定不得从事的其他活动。
逐项禁令核对
-/
def check_76758f2bcbd7_20 : Rule := ⟨.prohibition, "地方金融组织不得从事下列活动：", ["吸收存款或者变相吸收存款", "非法开展受托出借资金、受托投资、自营贷款等业务", "涂改、倒卖、出租、出借或者以其他形式非法转让金融业务许可证件或者经营资格批准文件", "挪用、侵占客户资金", "进行欺诈、虚假宣传", "明知或者应知其他组织、个人从事非法活动，而为其提供便利", "以暴力、威胁或者其他非法手段催收债务", "法律、法规和国家规定不得从事的其他活动"]⟩
theorem rule_76758f2bcbd7_20 (e : Evidence) (k : Nat) (s : String) (h : check_76758f2bcbd7_20.items[k]? = some s) :
    (review check_76758f2bcbd7_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_76758f2bcbd7_20 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_76758f2bcbd7_20 e k s h, applicable check_76758f2bcbd7_20 e k s h⟩
example : probes check_76758f2bcbd7_20 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第四十五条（节选）　对涉嫌非法金融活动的，国务院金融管理部门驻苏机构、地方金融监督管理部门应当按照各自职责依法采取调查取证措施，县级以上地方人民政府根据需要组织、协调有关部门同时采取下列监督检查措施：（一）登记主管机关加强对相关组织名称、经营范围和股东等登记事项的监督检查；（二）广告监督管理、网信等部门加强对相关组织和个人广告宣传、金融信息服务等事项的监督检查；（三）通信管理部门加强对相关组织和个人网站、移动应用程序等事项的监督检查；（四）税务部门加强对相关组织和个人纳税事项的监督检查；（五）有关行业主管部门、监督管理部门加强对相关组织和个人从业行为的监督检查。
逐项履行核对
-/
def check_76758f2bcbd7_45 : Rule := ⟨.duty, "对涉嫌非法金融活动的，国务院金融管理部门驻苏机构、地方金融监督管理部门应当按照各自职责依法采取调查取证措施，县级以上地方人民政府根据需要组织、协调有关部门同时采取下列监督检查措施：", ["登记主管机关加强对相关组织名称、经营范围和股东等登记事项的监督检查", "广告监督管理、网信等部门加强对相关组织和个人广告宣传、金融信息服务等事项的监督检查", "通信管理部门加强对相关组织和个人网站、移动应用程序等事项的监督检查", "税务部门加强对相关组织和个人纳税事项的监督检查", "有关行业主管部门、监督管理部门加强对相关组织和个人从业行为的监督检查"]⟩
theorem rule_76758f2bcbd7_45 (e : Evidence) (k : Nat) (s : String) (h : check_76758f2bcbd7_45.items[k]? = some s) :
    (review check_76758f2bcbd7_45 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_76758f2bcbd7_45 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_76758f2bcbd7_45 e k s h, applicable check_76758f2bcbd7_45 e k s h⟩
example : probes check_76758f2bcbd7_45 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十二条（节选）　用人单位应当采取下列措施预防和制止对妇女的性骚扰：（一）制定禁止性骚扰的规章制度，将其纳入员工手册和员工、实习人员培训；（二）明确负责机构、人员；（三）将预防和制止性骚扰等内容纳入集体合同或者女职工权益保护专项集体合同、劳动安全卫生专项集体合同等；（四）设置投诉电话、信箱、加密电子邮箱等，畅通投诉渠道；（五）建立和完善调查处置程序，及时调查处理，并保护当事人隐私和个人信息；（六）支持、协助受侵害妇女依法维权，必要时为受侵害妇女提供心理疏导；（七）其他合理的预防和制止性骚扰措施。
逐项履行核对
-/
def check_d09616cdb5f5_22 : Rule := ⟨.duty, "用人单位应当采取下列措施预防和制止对妇女的性骚扰：", ["制定禁止性骚扰的规章制度，将其纳入员工手册和员工、实习人员培训", "明确负责机构、人员", "将预防和制止性骚扰等内容纳入集体合同或者女职工权益保护专项集体合同、劳动安全卫生专项集体合同等", "设置投诉电话、信箱、加密电子邮箱等，畅通投诉渠道", "建立和完善调查处置程序，及时调查处理，并保护当事人隐私和个人信息", "支持、协助受侵害妇女依法维权，必要时为受侵害妇女提供心理疏导", "其他合理的预防和制止性骚扰措施"]⟩
theorem rule_d09616cdb5f5_22 (e : Evidence) (k : Nat) (s : String) (h : check_d09616cdb5f5_22.items[k]? = some s) :
    (review check_d09616cdb5f5_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d09616cdb5f5_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d09616cdb5f5_22 e k s h, applicable check_d09616cdb5f5_22 e k s h⟩
example : probes check_d09616cdb5f5_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第四十二条（节选）　安全生产委员会办公室履行下列安全生产工作职责：（一）组织落实本级人民政府有关安全生产工作的决策部署，定期开展安全生产形势分析研判，提出安全生产重大政策和工作措施建议；（二）指导协调、监督检查本级人民政府有关部门和下级人民政府的安全生产工作，组织开展安全生产联合检查和专项整治、专项督查等；（三）组织实施对本级人民政府有关部门和下级人民政府履行安全生产工作职责情况进行巡查和考核；（四）法律、法规、规章和本级人民政府、安全生产委员会赋予的其他职责。
逐项分工核对
-/
def check_003a0d56f5bc_42 : Rule := ⟨.responsibility, "安全生产委员会办公室履行下列安全生产工作职责：", ["组织落实本级人民政府有关安全生产工作的决策部署，定期开展安全生产形势分析研判，提出安全生产重大政策和工作措施建议", "指导协调、监督检查本级人民政府有关部门和下级人民政府的安全生产工作，组织开展安全生产联合检查和专项整治、专项督查等", "组织实施对本级人民政府有关部门和下级人民政府履行安全生产工作职责情况进行巡查和考核", "法律、法规、规章和本级人民政府、安全生产委员会赋予的其他职责"]⟩
theorem rule_003a0d56f5bc_42 (e : Evidence) (k : Nat) (s : String) (h : check_003a0d56f5bc_42.items[k]? = some s) :
    (review check_003a0d56f5bc_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_003a0d56f5bc_42 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_003a0d56f5bc_42 e k s h, applicable check_003a0d56f5bc_42 e k s h⟩
example : probes check_003a0d56f5bc_42 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江苏省对台经济文化交流合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a
原文节选
第四十二条（节选）　县级以上地方人民政府及其有关部门应当为持有居住证的台湾同胞提供下列基本公共服务：（一）学前教育、义务教育；（二）基本公共就业服务；（三）基本公共卫生服务；（四）基本社会保障服务；（五）公共文化体育服务；（六）法律援助等基本公共法律服务；（七）国家及居住地规定的其他基本公共服务。
逐项履行核对
-/
def check_d012392b9e7c_42 : Rule := ⟨.duty, "县级以上地方人民政府及其有关部门应当为持有居住证的台湾同胞提供下列基本公共服务：", ["学前教育、义务教育", "基本公共就业服务", "基本公共卫生服务", "基本社会保障服务", "公共文化体育服务", "法律援助等基本公共法律服务", "国家及居住地规定的其他基本公共服务"]⟩
theorem rule_d012392b9e7c_42 (e : Evidence) (k : Nat) (s : String) (h : check_d012392b9e7c_42.items[k]? = some s) :
    (review check_d012392b9e7c_42 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d012392b9e7c_42 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d012392b9e7c_42 e k s h, applicable check_d012392b9e7c_42 e k s h⟩
example : probes check_d012392b9e7c_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第八条（节选）　工资支付制度应当明确下列内容：（一）工资支付项目、标准、形式；（二）工资支付周期和日期；（三）加班加点工资计算标准；（四）假期工资支付标准；（五）依法代扣工资的情形及标准。
逐项履行核对
-/
def check_3a48a7636af6_8 : Rule := ⟨.duty, "工资支付制度应当明确下列内容：", ["工资支付项目、标准、形式", "工资支付周期和日期", "加班加点工资计算标准", "假期工资支付标准", "依法代扣工资的情形及标准"]⟩
theorem rule_3a48a7636af6_8 (e : Evidence) (k : Nat) (s : String) (h : check_3a48a7636af6_8.items[k]? = some s) :
    (review check_3a48a7636af6_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3a48a7636af6_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_3a48a7636af6_8 e k s h, applicable check_3a48a7636af6_8 e k s h⟩
example : probes check_3a48a7636af6_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十九条（节选）　用于工程建设的材料设备，必须符合设计要求并具备下列条件：（一）有产品名称、生产厂厂名、厂址和产地；（二）有产品质量检验合格证明；（三）产品包装和商标式样符合有关规定和标准要求；（四）设备应当有详细的使用说明书；（五）实施生产许可、准用管理或者实行质量认证的产品，应当具有相应的许可证、准用证或者认证证书；（六）合同约定的其他条件。
逐项履行核对
-/
def check_1c8035c2d78a_19 : Rule := ⟨.duty, "用于工程建设的材料设备，必须符合设计要求并具备下列条件：", ["有产品名称、生产厂厂名、厂址和产地", "有产品质量检验合格证明", "产品包装和商标式样符合有关规定和标准要求", "设备应当有详细的使用说明书", "实施生产许可、准用管理或者实行质量认证的产品，应当具有相应的许可证、准用证或者认证证书", "合同约定的其他条件"]⟩
theorem rule_1c8035c2d78a_19 (e : Evidence) (k : Nat) (s : String) (h : check_1c8035c2d78a_19.items[k]? = some s) :
    (review check_1c8035c2d78a_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1c8035c2d78a_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1c8035c2d78a_19 e k s h, applicable check_1c8035c2d78a_19 e k s h⟩
example : probes check_1c8035c2d78a_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第二十四条（节选）　开发区管理机构依法履行下列主要职责：（一）负责组织实施省、设区的市开发区总体发展规划和政策措施，编制开发区产业发展等相关规划；（二）根据国家和省有关产业政策，编制产业发展目录，统筹产业布局，按照有关规定负责审批或者审核开发区内的投资建设项目；（三）健全招商引资制度，整合招商引资资源，搭建招商引资平台；（四）健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系；（五）协调落实区域内基础设施和公共服务设施的建设和管理；（六）发布公共信息，为企业和相关机构提供指导、咨询和服务；（七）所在地县级以上地方人民政府赋予的其他与经济管理和投资服务相关的职能。
逐项分工核对
-/
def check_4b9c0512a750_24 : Rule := ⟨.responsibility, "开发区管理机构依法履行下列主要职责：", ["负责组织实施省、设区的市开发区总体发展规划和政策措施，编制开发区产业发展等相关规划", "根据国家和省有关产业政策，编制产业发展目录，统筹产业布局，按照有关规定负责审批或者审核开发区内的投资建设项目", "健全招商引资制度，整合招商引资资源，搭建招商引资平台", "健全创新创业制度，搭建招才引智平台，加强创新资源集聚，构建创新创业服务体系", "协调落实区域内基础设施和公共服务设施的建设和管理", "发布公共信息，为企业和相关机构提供指导、咨询和服务", "所在地县级以上地方人民政府赋予的其他与经济管理和投资服务相关的职能"]⟩
theorem rule_4b9c0512a750_24 (e : Evidence) (k : Nat) (s : String) (h : check_4b9c0512a750_24.items[k]? = some s) :
    (review check_4b9c0512a750_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4b9c0512a750_24 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_4b9c0512a750_24 e k s h, applicable check_4b9c0512a750_24 e k s h⟩
example : probes check_4b9c0512a750_24 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第十二条（节选）　志愿者享有下列权利：（一）自愿加入或者退出志愿服务组织；（二）自主选择参加志愿服务活动；（三）拒绝提供超出约定范围的志愿服务；（四）获得所参加志愿服务活动的相关信息以及必要的物质、安全保障；（五）参加与志愿服务有关的知识、技能培训和安全教育；（六）获得志愿服务记录证明；（七）自身有志愿服务需求时优先获得志愿服务；（八）对志愿服务工作提出建议、批评和意见；（九）法律、法规和志愿服务组织章程规定的其他权利。
逐项权利核对
-/
def check_1baaeea07f40_12 : Rule := ⟨.right, "志愿者享有下列权利：", ["自愿加入或者退出志愿服务组织", "自主选择参加志愿服务活动", "拒绝提供超出约定范围的志愿服务", "获得所参加志愿服务活动的相关信息以及必要的物质、安全保障", "参加与志愿服务有关的知识、技能培训和安全教育", "获得志愿服务记录证明", "自身有志愿服务需求时优先获得志愿服务", "对志愿服务工作提出建议、批评和意见", "法律、法规和志愿服务组织章程规定的其他权利"]⟩
theorem rule_1baaeea07f40_12 (e : Evidence) (k : Nat) (s : String) (h : check_1baaeea07f40_12.items[k]? = some s) :
    (review check_1baaeea07f40_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1baaeea07f40_12 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1baaeea07f40_12 e k s h, applicable check_1baaeea07f40_12 e k s h⟩
example : probes check_1baaeea07f40_12 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十八条（节选）　投标人享有下列权利：（一）按照招标文件的要求和条件自主编制投标文件；（二）对招标文件中含义不明确的内容，可以向招标人询问；（三）在招标文件要求提交投标文件截止时间前，可以补充、修改或者撤回已提交的投标文件；（四）依法向招标人提出异议、向有关招标投标行政监督部门投诉；（五）依法享有的其他权利。
逐项权利核对
-/
def check_1f012bf1d8d5_38 : Rule := ⟨.right, "投标人享有下列权利：", ["按照招标文件的要求和条件自主编制投标文件", "对招标文件中含义不明确的内容，可以向招标人询问", "在招标文件要求提交投标文件截止时间前，可以补充、修改或者撤回已提交的投标文件", "依法向招标人提出异议、向有关招标投标行政监督部门投诉", "依法享有的其他权利"]⟩
theorem rule_1f012bf1d8d5_38 (e : Evidence) (k : Nat) (s : String) (h : check_1f012bf1d8d5_38.items[k]? = some s) :
    (review check_1f012bf1d8d5_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1f012bf1d8d5_38 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1f012bf1d8d5_38 e k s h, applicable check_1f012bf1d8d5_38 e k s h⟩
example : probes check_1f012bf1d8d5_38 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第二十条（节选）　教育督导机构实施教育督导时，可以行使下列职权：（一）查阅、复制与督导事项有关的资料；（二）要求被督导单位就督导事项有关问题作出说明；（三）就督导事项有关问题开展调查；（四）对被督导单位的整改情况进行监督、检查；（五）提出对被督导单位或者相关负责人奖惩的建议；（六）指导学校开展自我督导活动，优化学校内部治理；（七）法律、法规规定的其他职权。
逐项职权核对
-/
def check_762e8b9b192b_20 : Rule := ⟨.power, "教育督导机构实施教育督导时，可以行使下列职权：", ["查阅、复制与督导事项有关的资料", "要求被督导单位就督导事项有关问题作出说明", "就督导事项有关问题开展调查", "对被督导单位的整改情况进行监督、检查", "提出对被督导单位或者相关负责人奖惩的建议", "指导学校开展自我督导活动，优化学校内部治理", "法律、法规规定的其他职权"]⟩
theorem rule_762e8b9b192b_20 (e : Evidence) (k : Nat) (s : String) (h : check_762e8b9b192b_20.items[k]? = some s) :
    (review check_762e8b9b192b_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_762e8b9b192b_20 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_762e8b9b192b_20 e k s h, applicable check_762e8b9b192b_20 e k s h⟩
example : probes check_762e8b9b192b_20 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第二十六条（节选）　乡（镇）人民政府和街道办事处应当组织本辖区内的社会团体、群众组织和有关单位开展下列工作：（一）了解和掌握本地区未成年人的就学、生活等情况；（二）组织开展有益于未成年人身心健康的活动；（三）协助学校和监护人防止未成年学生辍学；（四）帮助缺乏教育能力的家庭教育其未成年子女；（五）制止对未成年人的家庭暴力以及虐待、遗弃等违法犯罪行为，并对受害的未成年人提供救助；（六）协助司法机关、学校和未成年人的监护人，对有不良行为、严重不良行为或者轻微犯罪行为的未成年人进行教育和矫正；（七）其他涉及未成年人保护工作的事项。
逐项履行核对
-/
def check_46d6ebc11c89_26 : Rule := ⟨.duty, "乡（镇）人民政府和街道办事处应当组织本辖区内的社会团体、群众组织和有关单位开展下列工作：", ["了解和掌握本地区未成年人的就学、生活等情况", "组织开展有益于未成年人身心健康的活动", "协助学校和监护人防止未成年学生辍学", "帮助缺乏教育能力的家庭教育其未成年子女", "制止对未成年人的家庭暴力以及虐待、遗弃等违法犯罪行为，并对受害的未成年人提供救助", "协助司法机关、学校和未成年人的监护人，对有不良行为、严重不良行为或者轻微犯罪行为的未成年人进行教育和矫正", "其他涉及未成年人保护工作的事项"]⟩
theorem rule_46d6ebc11c89_26 (e : Evidence) (k : Nat) (s : String) (h : check_46d6ebc11c89_26.items[k]? = some s) :
    (review check_46d6ebc11c89_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_46d6ebc11c89_26 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_46d6ebc11c89_26 e k s h, applicable check_46d6ebc11c89_26 e k s h⟩
example : probes check_46d6ebc11c89_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第二十四条（节选）　交通运输主管部门依法对机动车维修经营活动实施执法检查时，可以行使下列职权：（一）询问当事人或者有关人员，并可以要求其提供证明材料和与维修行为有关的其他资料；（二）查询、复制与维修行为有关的台账、单据、凭证、文件及其他资料，核对与维修行为有关的技术资料；（三）在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移或者销毁证据。
逐项职权核对
-/
def check_dfc0bd9a91ff_24 : Rule := ⟨.power, "交通运输主管部门依法对机动车维修经营活动实施执法检查时，可以行使下列职权：", ["询问当事人或者有关人员，并可以要求其提供证明材料和与维修行为有关的其他资料", "查询、复制与维修行为有关的台账、单据、凭证、文件及其他资料，核对与维修行为有关的技术资料", "在证据可能灭失或者以后难以取得的情况下，可以依法先行登记保存，当事人或者有关人员不得转移或者销毁证据"]⟩
theorem rule_dfc0bd9a91ff_24 (e : Evidence) (k : Nat) (s : String) (h : check_dfc0bd9a91ff_24.items[k]? = some s) :
    (review check_dfc0bd9a91ff_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dfc0bd9a91ff_24 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_dfc0bd9a91ff_24 e k s h, applicable check_dfc0bd9a91ff_24 e k s h⟩
example : probes check_dfc0bd9a91ff_24 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第二十一条（节选）　候选人及其他有关人员不得有下列拉票贿选行为：（一）使用金钱、有价证券、实物或者提供各种消费活动拉票；（二）指使他人贿赂村民或者选举工作人员；（三）许诺当选后为特定投票人谋取利益；（四）可能影响选举结果的其他拉票贿选行为。
逐项禁令核对
-/
def check_64d5cea611c1_21 : Rule := ⟨.prohibition, "候选人及其他有关人员不得有下列拉票贿选行为：", ["使用金钱、有价证券、实物或者提供各种消费活动拉票", "指使他人贿赂村民或者选举工作人员", "许诺当选后为特定投票人谋取利益", "可能影响选举结果的其他拉票贿选行为"]⟩
theorem rule_64d5cea611c1_21 (e : Evidence) (k : Nat) (s : String) (h : check_64d5cea611c1_21.items[k]? = some s) :
    (review check_64d5cea611c1_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64d5cea611c1_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_64d5cea611c1_21 e k s h, applicable check_64d5cea611c1_21 e k s h⟩
example : probes check_64d5cea611c1_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第二十三条（节选）　村民选举委员会应当按照村具体选举办法的规定，在选举日前做好下列准备工作：（一）核实登记参加选举的村民人数，办理委托投票，公布委托人和受委托人名单；（二）公布确定的选举日、投票方式、投票时间和投票地点；（三）准备投票箱和选票，布置选举大会会场和投票站；（四）提请村民会议或者村民代表会议决定监票人、发票人、计票人、唱票人、公共代写人等选举工作人员名单，并予以公布；（五）向村民公布或者说明投票方法和其他选举注意事项；（六）完成其他有关投票准备工作。
逐项履行核对
-/
def check_64d5cea611c1_23 : Rule := ⟨.duty, "村民选举委员会应当按照村具体选举办法的规定，在选举日前做好下列准备工作：", ["核实登记参加选举的村民人数，办理委托投票，公布委托人和受委托人名单", "公布确定的选举日、投票方式、投票时间和投票地点", "准备投票箱和选票，布置选举大会会场和投票站", "提请村民会议或者村民代表会议决定监票人、发票人、计票人、唱票人、公共代写人等选举工作人员名单，并予以公布", "向村民公布或者说明投票方法和其他选举注意事项", "完成其他有关投票准备工作"]⟩
theorem rule_64d5cea611c1_23 (e : Evidence) (k : Nat) (s : String) (h : check_64d5cea611c1_23.items[k]? = some s) :
    (review check_64d5cea611c1_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_64d5cea611c1_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_64d5cea611c1_23 e k s h, applicable check_64d5cea611c1_23 e k s h⟩
example : probes check_64d5cea611c1_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十二条（节选）　禁止实施下列行为侵犯民营经济组织及其经营者财产权利：（一）违法征收、征用财产，违法违规收取费用；（二）违法实施没收财物、罚款；（三）摊派财物；（四）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_4db926376db4_62 : Rule := ⟨.prohibition, "禁止实施下列行为侵犯民营经济组织及其经营者财产权利：", ["违法征收、征用财产，违法违规收取费用", "违法实施没收财物、罚款", "摊派财物", "法律、法规禁止的其他行为"]⟩
theorem rule_4db926376db4_62 (e : Evidence) (k : Nat) (s : String) (h : check_4db926376db4_62.items[k]? = some s) :
    (review check_4db926376db4_62 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4db926376db4_62 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4db926376db4_62 e k s h, applicable check_4db926376db4_62 e k s h⟩
example : probes check_4db926376db4_62 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十三条（节选）　禁止实施下列行为侵犯民营经济组织经营自主权：（一）违法要求调整生产规模、产业布局、经营方式、经营范围；（二）违法要求停工停产停业，或者采取停水停电停气等措施干扰正常生产经营活动；（三）干涉自主用工和人事任免；（四）违法要求购买指定产品，或者接受指定机构提供的服务；（五）没有法律、行政法规依据，强制要求参加商业保险；（六）强制要求参加行业协会商会、学会、研究会等社会组织；（七）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_4db926376db4_63 : Rule := ⟨.prohibition, "禁止实施下列行为侵犯民营经济组织经营自主权：", ["违法要求调整生产规模、产业布局、经营方式、经营范围", "违法要求停工停产停业，或者采取停水停电停气等措施干扰正常生产经营活动", "干涉自主用工和人事任免", "违法要求购买指定产品，或者接受指定机构提供的服务", "没有法律、行政法规依据，强制要求参加商业保险", "强制要求参加行业协会商会、学会、研究会等社会组织", "法律、法规禁止的其他行为"]⟩
theorem rule_4db926376db4_63 (e : Evidence) (k : Nat) (s : String) (h : check_4db926376db4_63.items[k]? = some s) :
    (review check_4db926376db4_63 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4db926376db4_63 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_4db926376db4_63 e k s h, applicable check_4db926376db4_63 e k s h⟩
example : probes check_4db926376db4_63 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十七条（节选）　法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：（一）法律咨询；（二）代拟法律文书；（三）刑事辩护与代理；（四）民事案件、行政案件、国家赔偿案件的诉讼代理以及非诉讼代理；（五）值班律师法律帮助；（六）劳动争议调解与仲裁代理；（七）行政复议案件代理；（八）法律、法规、规章规定的其他形式。
逐项权限核对
-/
def check_32614bfcebe5_17 : Rule := ⟨.option, "法律援助机构可以组织法律援助人员依法提供下列形式的法律援助服务：", ["法律咨询", "代拟法律文书", "刑事辩护与代理", "民事案件、行政案件、国家赔偿案件的诉讼代理以及非诉讼代理", "值班律师法律帮助", "劳动争议调解与仲裁代理", "行政复议案件代理", "法律、法规、规章规定的其他形式"]⟩
theorem rule_32614bfcebe5_17 (e : Evidence) (k : Nat) (s : String) (h : check_32614bfcebe5_17.items[k]? = some s) :
    (review check_32614bfcebe5_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_32614bfcebe5_17 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_32614bfcebe5_17 e k s h, applicable check_32614bfcebe5_17 e k s h⟩
example : probes check_32614bfcebe5_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十三条（节选）　县级以上地方人民政府住房和城乡建设主管部门应当履行下列消防工作职责：（一）对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查；（二）参与建设工程火灾事故调查处理；（三）监督、指导消防审验技术服务活动；（四）依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为；（五）法律、法规、规章规定的其他消防工作职责。
逐项履行核对
-/
def check_01a9c73ee46d_13 : Rule := ⟨.duty, "县级以上地方人民政府住房和城乡建设主管部门应当履行下列消防工作职责：", ["对特殊建设工程进行消防设计审查和消防验收，对其他建设工程进行消防验收备案和抽查", "参与建设工程火灾事故调查处理", "监督、指导消防审验技术服务活动", "依法处理违反建设工程消防设计审查、消防验收、备案管理和违法从事消防审验技术服务的行为", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_01a9c73ee46d_13 (e : Evidence) (k : Nat) (s : String) (h : check_01a9c73ee46d_13.items[k]? = some s) :
    (review check_01a9c73ee46d_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_01a9c73ee46d_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_01a9c73ee46d_13 e k s h, applicable check_01a9c73ee46d_13 e k s h⟩
example : probes check_01a9c73ee46d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第十四条（节选）　物业管理区域内已交付的专有部分面积超过建筑物总面积百分之五十时，建设单位应当按照物业所在地的街道办事处（乡镇人民政府）的要求，报送下列筹备首次业主大会会议所需的文件资料：（一）物业管理区域证明；（二）房屋及建筑物面积清册；（三）业主名册；（四）建筑规划总平面图；（五）交付使用共用设施设备的证明；（六）物业服务用房配置证明；（七）其他有关的文件资料。
逐项履行核对
-/
def check_4ba1afce5484_14 : Rule := ⟨.duty, "物业管理区域内已交付的专有部分面积超过建筑物总面积百分之五十时，建设单位应当按照物业所在地的街道办事处（乡镇人民政府）的要求，报送下列筹备首次业主大会会议所需的文件资料：", ["物业管理区域证明", "房屋及建筑物面积清册", "业主名册", "建筑规划总平面图", "交付使用共用设施设备的证明", "物业服务用房配置证明", "其他有关的文件资料"]⟩
theorem rule_4ba1afce5484_14 (e : Evidence) (k : Nat) (s : String) (h : check_4ba1afce5484_14.items[k]? = some s) :
    (review check_4ba1afce5484_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4ba1afce5484_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4ba1afce5484_14 e k s h, applicable check_4ba1afce5484_14 e k s h⟩
example : probes check_4ba1afce5484_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第五十九条（节选）　社会信用综合管理部门和其他相关监督管理部门，可以对信用服务机构采取下列监督管理措施：（一）进入被调查单位的有关场所进行检查；（二）询问被调查的单位、个人或者其他利害关系人；（三）要求被调查的单位、个人提供证明材料、数据和技术支持或者与被调查行为有关的其他资料；（四）查询、复制与被调查行为有关的会计凭证、账簿、对账单、协议、电子数据、视听资料等；（五）法律、法规规定的其他措施。
逐项权限核对
-/
def check_1e7b9c7ee0a1_59 : Rule := ⟨.option, "社会信用综合管理部门和其他相关监督管理部门，可以对信用服务机构采取下列监督管理措施：", ["进入被调查单位的有关场所进行检查", "询问被调查的单位、个人或者其他利害关系人", "要求被调查的单位、个人提供证明材料、数据和技术支持或者与被调查行为有关的其他资料", "查询、复制与被调查行为有关的会计凭证、账簿、对账单、协议、电子数据、视听资料等", "法律、法规规定的其他措施"]⟩
theorem rule_1e7b9c7ee0a1_59 (e : Evidence) (k : Nat) (s : String) (h : check_1e7b9c7ee0a1_59.items[k]? = some s) :
    (review check_1e7b9c7ee0a1_59 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1e7b9c7ee0a1_59 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_1e7b9c7ee0a1_59 e k s h, applicable check_1e7b9c7ee0a1_59 e k s h⟩
example : probes check_1e7b9c7ee0a1_59 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第五十三条（节选）　粮食、市场监管等部门对粮食经营活动进行监督检查，依法可以采取下列措施：（一）进入粮食经营场所；（二）检查粮食仓储设施、设备是否符合国家有关标准；（三）查阅、复制有关资料、凭证；（四）对粮食进行扦样检验；（五）向有关单位和人员调查了解相关情况；（六）查封、扣押非法收购或者不符合国家粮食质量安全标准的粮食，用于违法经营或者被污染的工具、设备以及有关账簿资料；（七）查封违法从事粮食经营活动的场所。
逐项权限核对
-/
def check_41ab8e815aa6_53 : Rule := ⟨.option, "粮食、市场监管等部门对粮食经营活动进行监督检查，依法可以采取下列措施：", ["进入粮食经营场所", "检查粮食仓储设施、设备是否符合国家有关标准", "查阅、复制有关资料、凭证", "对粮食进行扦样检验", "向有关单位和人员调查了解相关情况", "查封、扣押非法收购或者不符合国家粮食质量安全标准的粮食，用于违法经营或者被污染的工具、设备以及有关账簿资料", "查封违法从事粮食经营活动的场所"]⟩
theorem rule_41ab8e815aa6_53 (e : Evidence) (k : Nat) (s : String) (h : check_41ab8e815aa6_53.items[k]? = some s) :
    (review check_41ab8e815aa6_53 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_41ab8e815aa6_53 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_41ab8e815aa6_53 e k s h, applicable check_41ab8e815aa6_53 e k s h⟩
example : probes check_41ab8e815aa6_53 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第二十八条（节选）　非物质文化遗产代表性项目的保护单位享有下列权利：（一）开展知识和技艺传授、生产、展示、讲学、学术研究等；（二）依法向他人提供产品和服务；（三）参加非公益性活动并获取相应的报酬；（四）开展保护工作有经济困难的，可以向县级以上地方人民政府及其文化主管部门申请资助；（五）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_3790a84de09f_28 : Rule := ⟨.right, "非物质文化遗产代表性项目的保护单位享有下列权利：", ["开展知识和技艺传授、生产、展示、讲学、学术研究等", "依法向他人提供产品和服务", "参加非公益性活动并获取相应的报酬", "开展保护工作有经济困难的，可以向县级以上地方人民政府及其文化主管部门申请资助", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_3790a84de09f_28 (e : Evidence) (k : Nat) (s : String) (h : check_3790a84de09f_28.items[k]? = some s) :
    (review check_3790a84de09f_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3790a84de09f_28 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3790a84de09f_28 e k s h, applicable check_3790a84de09f_28 e k s h⟩
example : probes check_3790a84de09f_28 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三十条（节选）　非物质文化遗产代表性项目的代表性传承人享有下列权利：（一）开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动；（二）依法向他人提供其掌握的知识和技艺以及有关的原始资料、实物、建（构）筑物、场所等；（三）依法向他人提供产品和服务；（四）取得传承、传播工作或者其他活动相应的报酬；（五）开展传承有经济困难的，可以向县级以上地方人民政府及其文化主管部门申请资助；（六）其他与非物质文化遗产保护相关的权利。
逐项权利核对
-/
def check_3790a84de09f_30 : Rule := ⟨.right, "非物质文化遗产代表性项目的代表性传承人享有下列权利：", ["开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动", "依法向他人提供其掌握的知识和技艺以及有关的原始资料、实物、建（构）筑物、场所等", "依法向他人提供产品和服务", "取得传承、传播工作或者其他活动相应的报酬", "开展传承有经济困难的，可以向县级以上地方人民政府及其文化主管部门申请资助", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_3790a84de09f_30 (e : Evidence) (k : Nat) (s : String) (h : check_3790a84de09f_30.items[k]? = some s) :
    (review check_3790a84de09f_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3790a84de09f_30 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_3790a84de09f_30 e k s h, applicable check_3790a84de09f_30 e k s h⟩
example : probes check_3790a84de09f_30 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
