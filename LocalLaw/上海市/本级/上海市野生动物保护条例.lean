import Std

/- 《上海市野生动物保护条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-06-20，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
-/

namespace LocalLaw.«上海市».«本级».«上海市野生动物保护条例»

/- 原文
第三十条　本市推动野生动物保护数字化转型，依托“一网通办”“一网统管”平台，加强野生动物保护主管部门与市场监管、公安、交通、规划资源、生态环境、水务（海洋）、邮政和城管执法等部门共享野生动物及其栖息地基础数据、行政许可、行政处罚等相关信息，促进业务协同，提升野生动物保护管理效能。
-/

/- 全文。野生动物主管部门与相关部门依政务平台共享动物栖息地数据及行政许可、处罚信息。 -/
def wildlifeAgencyDataSharing30 (wildlifeAuthority participatingDepartment designatedPublicPlatform habitatData administrativeLicense administrativePenalty : Bool) : Bool := wildlifeAuthority && participatingDepartment && designatedPublicPlatform && (habitatData || administrativeLicense || administrativePenalty)
theorem wildlifeAgencyDataSharing30Positive : wildlifeAgencyDataSharing30 true true true false true false = true := rfl
example : wildlifeAgencyDataSharing30 true true true false true false = true := rfl
example : wildlifeAgencyDataSharing30 true false true false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市野生动物保护条例»
