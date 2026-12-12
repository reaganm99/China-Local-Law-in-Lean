import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第九条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会应当做好下列准备工作：（一）决定会议召开的日期；（二）提出会议主席团和秘书长名单草案；（三）确认新选出的市人民代表大会代表的资格；（四）决定列席会议人员名单；（五）提出会议议程草案；（六）准备会议审议的议案和有关报告；（七）会议的其他准备事项。
清单义务适用
-/
def check_bbf407120c28_9 : Rule := ⟨.duty, "市人民代表大会会议举行前，市人民代表大会常务委员会应当做好下列准备工作：", ["决定会议召开的日期", "提出会议主席团和秘书长名单草案", "确认新选出的市人民代表大会代表的资格", "决定列席会议人员名单", "提出会议议程草案", "准备会议审议的议案和有关报告", "会议的其他准备事项"]⟩
theorem rule_bbf407120c28_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_bbf407120c28_9.items[k]? = some s) (a : eligible e s) :
    review check_bbf407120c28_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_bbf407120c28_9 e k s h a
example : tests check_bbf407120c28_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十五条（节选）　起草地方性法规可以采取下列形式：（一）规范市人民代表大会及其常务委员会工作的法规，可以由市人民代表大会有关专门委员会或者常务委员会工作机构牵头组织起草；（二）向市人民代表大会或者常务委员会提出的法规案，由提案人组织起草法规草案；（三）综合性、全局性、基础性的重要的法规草案可以由市人民代表大会有关专门委员会组织起草，专业性较强的法规草案，可以组织或者委托有关专家、教学科研单位、社会组织起草。
清单许可适用
-/
def check_50e926db5f3d_15 : Rule := ⟨.option, "起草地方性法规可以采取下列形式：", ["规范市人民代表大会及其常务委员会工作的法规，可以由市人民代表大会有关专门委员会或者常务委员会工作机构牵头组织起草", "向市人民代表大会或者常务委员会提出的法规案，由提案人组织起草法规草案", "综合性、全局性、基础性的重要的法规草案可以由市人民代表大会有关专门委员会组织起草，专业性较强的法规草案，可以组织或者委托有关专家、教学科研单位、社会组织起草"]⟩
theorem rule_50e926db5f3d_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_50e926db5f3d_15.items[k]? = some s) (a : eligible e s) :
    review check_50e926db5f3d_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_50e926db5f3d_15 e k s h a
example : tests check_50e926db5f3d_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十六条（节选）　起草地方性法规应当符合以下要求：（一）不得与宪法、法律、行政法规、自治区地方性法规、自治条例、单行条例相抵触；（二）与本市地方性法规协调；（三）不重复法律、法规规定；（四）行政许可、行政强制、行政处罚等依法设定；（五）规定明确具体、便于实施；（六）符合立法技术规范。
清单义务适用
-/
def check_50e926db5f3d_16 : Rule := ⟨.duty, "起草地方性法规应当符合以下要求：", ["不得与宪法、法律、行政法规、自治区地方性法规、自治条例、单行条例相抵触", "与本市地方性法规协调", "不重复法律、法规规定", "行政许可、行政强制、行政处罚等依法设定", "规定明确具体、便于实施", "符合立法技术规范"]⟩
theorem rule_50e926db5f3d_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_50e926db5f3d_16.items[k]? = some s) (a : eligible e s) :
    review check_50e926db5f3d_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_50e926db5f3d_16 e k s h a
example : tests check_50e926db5f3d_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第五十条（节选）　法规草案的说明应当包括以下内容：（一）法规制定、修改、废止的必要性、可行性；（二）法规案起草或者形成过程；（三）立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况；（四）法规案主要内容，以及对重大分歧意见的协调处理情况；（五）其他需要说明的情况。
清单义务适用
-/
def check_50e926db5f3d_50 : Rule := ⟨.duty, "法规草案的说明应当包括以下内容：", ["法规制定、修改、废止的必要性、可行性", "法规案起草或者形成过程", "立法的主要依据和设定行政处罚、行政许可、行政强制的论证听证情况", "法规案主要内容，以及对重大分歧意见的协调处理情况", "其他需要说明的情况"]⟩
theorem rule_50e926db5f3d_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_50e926db5f3d_50.items[k]? = some s) (a : eligible e s) :
    review check_50e926db5f3d_50 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_50e926db5f3d_50 e k s h a
example : tests check_50e926db5f3d_50 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第六十条（节选）　本市地方性法规清理可以采取以下方式：（一）按照国家或者自治区的统一部署进行集中清理；（二）根据本市经济社会发展和重大改革的需要进行专门清理；（三）根据每年上位法的制定、修改或者废止等情况进行定期审查。
清单许可适用
-/
def check_50e926db5f3d_60 : Rule := ⟨.option, "本市地方性法规清理可以采取以下方式：", ["按照国家或者自治区的统一部署进行集中清理", "根据本市经济社会发展和重大改革的需要进行专门清理", "根据每年上位法的制定、修改或者废止等情况进行定期审查"]⟩
theorem rule_50e926db5f3d_60 (e : Evidence) (k : Nat) (s : String)
    (h : check_50e926db5f3d_60.items[k]? = some s) (a : eligible e s) :
    review check_50e926db5f3d_60 e (k+1) = resolve .option (e.acted s) :=
  applicable check_50e926db5f3d_60 e k s h a
example : tests check_50e926db5f3d_60 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
