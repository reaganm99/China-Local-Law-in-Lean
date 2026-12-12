import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十二条（节选）　历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落的保护责任人应当履行以下职责：（一）保持传统格局、空间尺度、历史风貌，保护与其相依存的自然景观和环境的完整性；（二）改善基础设施、公共服务设施和居住环境；（三）发掘、展示历史文化和景观价值；（四）采取有效措施做好消防、防盗、防灾、减灾等安全工作；（五）法律法规规定的其他保护责任。
清单义务适用
-/
def check_336cf44b95eb_22 : Rule := ⟨.duty, "历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落的保护责任人应当履行以下职责：", ["保持传统格局、空间尺度、历史风貌，保护与其相依存的自然景观和环境的完整性", "改善基础设施、公共服务设施和居住环境", "发掘、展示历史文化和景观价值", "采取有效措施做好消防、防盗、防灾、减灾等安全工作", "法律法规规定的其他保护责任"]⟩
theorem rule_336cf44b95eb_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_336cf44b95eb_22.items[k]? = some s) (a : eligible e s) :
    review check_336cf44b95eb_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_336cf44b95eb_22 e k s h a
example : tests check_336cf44b95eb_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十三条（节选）　历史建筑的保护责任人应当履行以下职责：（一）开展日常维护和修缮，保持历史建筑的外观、造型和风貌特征；（二）保障结构安全，确保消防、防灾等设施和设备正常使用，及时发现并采取措施排除安全隐患；（三）转让、出租、出借时，应当与受让人、承租人、使用人书面约定双方的保护责任；（四）法律法规规定的其他保护责任。
清单义务适用
-/
def check_336cf44b95eb_23 : Rule := ⟨.duty, "历史建筑的保护责任人应当履行以下职责：", ["开展日常维护和修缮，保持历史建筑的外观、造型和风貌特征", "保障结构安全，确保消防、防灾等设施和设备正常使用，及时发现并采取措施排除安全隐患", "转让、出租、出借时，应当与受让人、承租人、使用人书面约定双方的保护责任", "法律法规规定的其他保护责任"]⟩
theorem rule_336cf44b95eb_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_336cf44b95eb_23.items[k]? = some s) (a : eligible e s) :
    review check_336cf44b95eb_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_336cf44b95eb_23 e k s h a
example : tests check_336cf44b95eb_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第二十四条（节选）　工业遗产的保护责任人应当履行以下职责：（一）开展防护加固、修缮整治、安全防护等日常维护和管理，核心物项有损毁时应当及时修复；（二）设置专门部门或者由专人监测保护状况；（三）法律法规规定的其他保护责任。
清单义务适用
-/
def check_336cf44b95eb_24 : Rule := ⟨.duty, "工业遗产的保护责任人应当履行以下职责：", ["开展防护加固、修缮整治、安全防护等日常维护和管理，核心物项有损毁时应当及时修复", "设置专门部门或者由专人监测保护状况", "法律法规规定的其他保护责任"]⟩
theorem rule_336cf44b95eb_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_336cf44b95eb_24.items[k]? = some s) (a : eligible e s) :
    review check_336cf44b95eb_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_336cf44b95eb_24 e k s h a
example : tests check_336cf44b95eb_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《自贡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7
原文节选
第十四条（节选）　供水、供电、供气、通信等公用企事业单位应当采取下列措施为市场主体提供服务：（一）通过线上线下平台公开服务范围、标准、收费依据、办理流程、完成时限以及投诉渠道等信息，并动态更新；（二）提供报装、维修、缴费等一站式服务；（三）推行公用基础设施接入提前介入，联合报装，简化报装程序，压缩报装时间，降低报装成本；（四）建立停止服务预警机制和故障抢修快速响应机制，公开预估修复时限并接受社会监督。
清单义务适用
-/
def check_998a481e4706_14 : Rule := ⟨.duty, "供水、供电、供气、通信等公用企事业单位应当采取下列措施为市场主体提供服务：", ["通过线上线下平台公开服务范围、标准、收费依据、办理流程、完成时限以及投诉渠道等信息，并动态更新", "提供报装、维修、缴费等一站式服务", "推行公用基础设施接入提前介入，联合报装，简化报装程序，压缩报装时间，降低报装成本", "建立停止服务预警机制和故障抢修快速响应机制，公开预估修复时限并接受社会监督"]⟩
theorem rule_998a481e4706_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_998a481e4706_14.items[k]? = some s) (a : eligible e s) :
    review check_998a481e4706_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_998a481e4706_14 e k s h a
example : tests check_998a481e4706_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《自贡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a
原文节选
第十八条（节选）　监事委员会主要履行以下职责：（一）审核业主委员会的工作计划和报告、业主大会收支情况报告；（二）监督业主委员会财务活动，包括筹集、管理、使用建筑物及其附属设施维修资金情况，物业共用部位、共用设施设备经营所得收益情况，业主大会、业主委员会工作经费的收支情况等；（三）监督业主委员会执行业主大会决定和决议的情况，对业主委员会及其成员侵害全体业主共同利益的行为，要求业主委员会予以纠正；（四）督促业主委员会及时召开业主大会会议；（五）向业主大会会议提出其职权范围内的建议、意见；（六）列席业主委员会会议，并对业主委员会决议的事项提出建议或者质询；（七）向业主大会报告监事委员会行使职权的情况并通告全体业主；（八）业主大会议事规则规定的其他职责。
清单职责适用
-/
def check_7e556fc8ed1b_18 : Rule := ⟨.responsibility, "监事委员会主要履行以下职责：", ["审核业主委员会的工作计划和报告、业主大会收支情况报告", "监督业主委员会财务活动，包括筹集、管理、使用建筑物及其附属设施维修资金情况，物业共用部位、共用设施设备经营所得收益情况，业主大会、业主委员会工作经费的收支情况等", "监督业主委员会执行业主大会决定和决议的情况，对业主委员会及其成员侵害全体业主共同利益的行为，要求业主委员会予以纠正", "督促业主委员会及时召开业主大会会议", "向业主大会会议提出其职权范围内的建议、意见", "列席业主委员会会议，并对业主委员会决议的事项提出建议或者质询", "向业主大会报告监事委员会行使职权的情况并通告全体业主", "业主大会议事规则规定的其他职责"]⟩
theorem rule_7e556fc8ed1b_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_7e556fc8ed1b_18.items[k]? = some s) (a : eligible e s) :
    review check_7e556fc8ed1b_18 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_7e556fc8ed1b_18 e k s h a
example : tests check_7e556fc8ed1b_18 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
