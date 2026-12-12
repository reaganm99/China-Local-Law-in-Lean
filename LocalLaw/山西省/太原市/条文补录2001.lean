import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第三十三条（节选）　职工和市住房公积金管理中心有权督促单位按时履行下列义务：（一）住房公积金的缴存登记或者变更、注销登记；（二）住房公积金账户的设立、转移或者封存；（三）足额缴存住房公积金。
清单义务适用
-/
def check_9910a0d76cfa_33 : Rule := ⟨.duty, "职工和市住房公积金管理中心有权督促单位按时履行下列义务：", ["住房公积金的缴存登记或者变更、注销登记", "住房公积金账户的设立、转移或者封存", "足额缴存住房公积金"]⟩
theorem rule_9910a0d76cfa_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_9910a0d76cfa_33.items[k]? = some s) (a : eligible e s) :
    review check_9910a0d76cfa_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9910a0d76cfa_33 e k s h a
example : tests check_9910a0d76cfa_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十四条（节选）　市农业主管部门负责下列工作：（一）制定指导和扶持农民专业合作社发展的具体政策；（二）提供有关政策咨询，收集发布相关信息；（三）引导帮助农民专业合作社开展农业标准化、农产品质量安全、认证申报、品牌培育、产品营销、开拓市场等工作；（四）其他促进农民专业合作社发展的工作。
清单职责适用
-/
def check_e843eefbe43f_24 : Rule := ⟨.responsibility, "市农业主管部门负责下列工作：", ["制定指导和扶持农民专业合作社发展的具体政策", "提供有关政策咨询，收集发布相关信息", "引导帮助农民专业合作社开展农业标准化、农产品质量安全、认证申报、品牌培育、产品营销、开拓市场等工作", "其他促进农民专业合作社发展的工作"]⟩
theorem rule_e843eefbe43f_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_e843eefbe43f_24.items[k]? = some s) (a : eligible e s) :
    review check_e843eefbe43f_24 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_e843eefbe43f_24 e k s h a
example : tests check_e843eefbe43f_24 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十五条（节选）　急救网络医院应当履行下列医疗急救职责：（一）接受市急救中心的统一指挥调度和业务管理，实行每天二十四小时应诊；（二）实施医疗急救；（三）承担市急救中心指派的重大社会活动医疗急救保障和突发事件紧急医疗救援任务；（四）登记、管理和报告医疗急救信息；（五）支持社会急救公益性服务；（六）法律法规规定的其他职责。
清单义务适用
-/
def check_02613bc8e383_15 : Rule := ⟨.duty, "急救网络医院应当履行下列医疗急救职责：", ["接受市急救中心的统一指挥调度和业务管理，实行每天二十四小时应诊", "实施医疗急救", "承担市急救中心指派的重大社会活动医疗急救保障和突发事件紧急医疗救援任务", "登记、管理和报告医疗急救信息", "支持社会急救公益性服务", "法律法规规定的其他职责"]⟩
theorem rule_02613bc8e383_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_02613bc8e383_15.items[k]? = some s) (a : eligible e s) :
    review check_02613bc8e383_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_02613bc8e383_15 e k s h a
example : tests check_02613bc8e383_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第十条（节选）　在天然林保护范围内，不得进行下列损害和破坏天然林生长环境的活动：（一）排放有害气体；（二）排放烟尘、粉尘；（三）排放污水；（四）倾倒污染物、废弃物；（五）放牧、狩猎、采种、建墓地。
清单禁止适用
-/
def check_66330a78c297_10 : Rule := ⟨.prohibition, "在天然林保护范围内，不得进行下列损害和破坏天然林生长环境的活动：", ["排放有害气体", "排放烟尘、粉尘", "排放污水", "倾倒污染物、废弃物", "放牧、狩猎、采种、建墓地"]⟩
theorem rule_66330a78c297_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_66330a78c297_10.items[k]? = some s) (a : eligible e s) :
    review check_66330a78c297_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_66330a78c297_10 e k s h a
example : tests check_66330a78c297_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第十一条（节选）　公民应当遵守公共环境文明行为规范，不得实施下列不文明行为：（一）随地吐痰、便溺，随意倾倒、丢弃垃圾杂物；（二）擅自占用公共设施、设备；（三）在禁止吸烟的公共场所吸烟；（四）露天焚烧秸秆、落叶等产生烟尘污染的物质；（五）露天烧烤经营或者室内烧烤经营未安装高效油烟净化装置；（六）其他损害公共环境的行为。
清单禁止适用
-/
def check_d817394c7037_11 : Rule := ⟨.prohibition, "公民应当遵守公共环境文明行为规范，不得实施下列不文明行为：", ["随地吐痰、便溺，随意倾倒、丢弃垃圾杂物", "擅自占用公共设施、设备", "在禁止吸烟的公共场所吸烟", "露天焚烧秸秆、落叶等产生烟尘污染的物质", "露天烧烤经营或者室内烧烤经营未安装高效油烟净化装置", "其他损害公共环境的行为"]⟩
theorem rule_d817394c7037_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_d817394c7037_11.items[k]? = some s) (a : eligible e s) :
    review check_d817394c7037_11 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d817394c7037_11 e k s h a
example : tests check_d817394c7037_11 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第十六条（节选）　公民申请法律援助应当提交下列材料：（一）法律援助申请表；（二）居民身份证或者其他有效身份证明。
清单义务适用
-/
def check_7b021c09fea8_16 : Rule := ⟨.duty, "公民申请法律援助应当提交下列材料：", ["法律援助申请表", "居民身份证或者其他有效身份证明"]⟩
theorem rule_7b021c09fea8_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_7b021c09fea8_16.items[k]? = some s) (a : eligible e s) :
    review check_7b021c09fea8_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7b021c09fea8_16 e k s h a
example : tests check_7b021c09fea8_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十二条（节选）　街道办事处或者乡（镇）人民政府应当做好以下工作：（一）建立物业管理矛盾投诉调解机制；（二）指导和监督辖区内业主大会筹备、业主委员会选举、物业服务企业选聘等活动；（三）指导、协助和监督辖区内物业管理项目的移交和接管工作；（四）法律、法规、规章规定的其他职责。
清单义务适用
-/
def check_a9475638fdb3_52 : Rule := ⟨.duty, "街道办事处或者乡（镇）人民政府应当做好以下工作：", ["建立物业管理矛盾投诉调解机制", "指导和监督辖区内业主大会筹备、业主委员会选举、物业服务企业选聘等活动", "指导、协助和监督辖区内物业管理项目的移交和接管工作", "法律、法规、规章规定的其他职责"]⟩
theorem rule_a9475638fdb3_52 (e : Evidence) (k : Nat) (s : String)
    (h : check_a9475638fdb3_52.items[k]? = some s) (a : eligible e s) :
    review check_a9475638fdb3_52 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a9475638fdb3_52 e k s h a
example : tests check_a9475638fdb3_52 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十二条（节选）　申请专项资金支持的科技型创业企业应当具备以下条件：（一）具有企业法人资格，有良好的信誉；（二）在本市工商行政管理部门注册登记；（三）具有从事高新技术产品研究、开发、生产和服务的能力；（四）每年用于技术研究和开发试验的经费占本年度销售收入的3%以上。
清单义务适用
-/
def check_4bca7d91571b_22 : Rule := ⟨.duty, "申请专项资金支持的科技型创业企业应当具备以下条件：", ["具有企业法人资格，有良好的信誉", "在本市工商行政管理部门注册登记", "具有从事高新技术产品研究、开发、生产和服务的能力", "每年用于技术研究和开发试验的经费占本年度销售收入的3%以上"]⟩
theorem rule_4bca7d91571b_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bca7d91571b_22.items[k]? = some s) (a : eligible e s) :
    review check_4bca7d91571b_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4bca7d91571b_22 e k s h a
example : tests check_4bca7d91571b_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第三十条（节选）　各类中介服务机构参与科技风险投资活动，可以提供以下服务：（一）提供咨询、推荐项目和进行项目评估；（二）提供投资策划；（三）提供会计、法律等服务；（四）接受科技风险投资机构的委托管理科技风险投资项目；（五）法律、法规许可的其他业务。
清单许可适用
-/
def check_4bca7d91571b_30 : Rule := ⟨.option, "各类中介服务机构参与科技风险投资活动，可以提供以下服务：", ["提供咨询、推荐项目和进行项目评估", "提供投资策划", "提供会计、法律等服务", "接受科技风险投资机构的委托管理科技风险投资项目", "法律、法规许可的其他业务"]⟩
theorem rule_4bca7d91571b_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_4bca7d91571b_30.items[k]? = some s) (a : eligible e s) :
    review check_4bca7d91571b_30 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4bca7d91571b_30 e k s h a
example : tests check_4bca7d91571b_30 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
