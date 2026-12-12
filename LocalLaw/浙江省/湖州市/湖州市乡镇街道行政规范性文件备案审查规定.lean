import Std

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
湖州市人民代表大会常务委员会 · 索引公布日 2025-06-11，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市乡镇街道行政规范性文件备案审查规定»

/- 原文
第七条　对乡镇街道行政规范性文件进行审查，还应当注意发现是否存在以下不规范情形：
（一）引用的法律、法规、规章或者其他规范性文件已经修改或者废止的；
（二）文件名称使用不适当、体例格式不正确的；
（三）条文序号、个别文字错误的；
（四）规定的事项不周全、不明确的；
（五）可能造成理解歧义、执行不当等问题的；
（六）可能影响行政规范性文件适用的其他情形的。
-/

/- 列举的不规范情形。使用六个布尔量表示六类问题是否出现 -/
def article7NeedsAttention (outdatedCitation badFormat numberingOrTextError
    unclearProvision ambiguousExecution otherApplicabilityIssue : Bool) : Bool :=
  outdatedCitation || badFormat || numberingOrTextError || unclearProvision ||
    ambiguousExecution || otherApplicabilityIssue

theorem outdatedCitationAloneFlagged :
    article7NeedsAttention true false false false false false = true := by decide

example : article7NeedsAttention false false false false true false = true := by decide
example : article7NeedsAttention false false false false false false = false := by decide

/- 原文
第十四条　乡镇人民代表大会主席团、人大街道工委应当依托浙江省人大备案审查系统，按照规定做好线上接收、登记、审查、处理等工作，提升备案审查数字化、智能化水平。
-/

/- 线上备案审查流程。分别记录接收、登记、审查、处理是否在线完成 -/
def article14OnlineWorkflow (received registered reviewed handled : Bool) : Bool :=
  received && registered && reviewed && handled

theorem onlineRegistrationRequired :
    article14OnlineWorkflow true false true true = false := by decide

example : article14OnlineWorkflow true true true true = true := by decide
example : article14OnlineWorkflow true true true false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市乡镇街道行政规范性文件备案审查规定»
