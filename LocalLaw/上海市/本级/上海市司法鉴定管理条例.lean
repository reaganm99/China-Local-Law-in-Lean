import Std

/- 《上海市司法鉴定管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2019-12-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
-/

namespace LocalLaw.«上海市».«本级».«上海市司法鉴定管理条例»

/- 原文
第八条　本市将司法鉴定服务纳入本市公共法律服务平台，公告司法鉴定机构、司法鉴定人名册，发布其他鉴定机构、其他鉴定人信息，提供查询服务、接受业务咨询和网上办事的预约服务等。
-/

/- 全文。平台公告司法鉴定机构及人员、发布其他信息，提供查询咨询预约。 -/
def publicForensicsServices8 (publicLegalPlatform agencyAndExpertRoster otherExpertsPublished inquiries appointments : Bool) : Bool := publicLegalPlatform && agencyAndExpertRoster && otherExpertsPublished && inquiries && appointments
theorem publicForensicsServices8Positive : publicForensicsServices8 true true true true true = true := rfl
example : publicForensicsServices8 true true true true true = true := rfl
example : publicForensicsServices8 true true true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市司法鉴定管理条例»
