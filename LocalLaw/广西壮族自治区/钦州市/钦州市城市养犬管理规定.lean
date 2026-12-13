import Std

/- 《钦州市城市养犬管理规定》
钦州市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市城市养犬管理规定»

/- 原文
第七条　机关和医疗卫生、文化教育等事业单位的办公、生产、教学、服务等公共区域，以及市、县（区）人民政府确定并公布的其他不得养犬的区域禁止饲养犬只。
-/

/- 政府划定区域的禁养条件。对条文所述其他区域，市、县（区）政府确定并公布后适用禁养规定。 -/
def publishedDogKeepingBan (designated published : Bool) : Bool :=
  designated && published

theorem designationNeedsPublication (published : Bool) :
    publishedDogKeepingBan true published = published := by rfl

example : publishedDogKeepingBan true true = true := by decide
example : publishedDogKeepingBan true false = false := by decide

/- 原文
第十七条　下列区域、场所禁止携带犬只进入：
（一）禁止养犬区域；
（二）福利院以及少年儿童活动场所；
（三）图书馆、博物馆、历史名人故居、美术馆、展览馆、体育馆、影剧院等公共文化体育场所；
（四）公共汽车、客船等公共交通工具和候车（机、船）室，但是经营者、管理者同意，并且乘客按照要求采取安全措施的除外；
（五）法律、法规规定的其他区域。
宾馆、餐饮场所、商场、公园、广场、景区景点等公共场所或者区域的经营者、管理者，可以划定禁止携犬进入的区域，但是应当设置明显的禁入标志。
残疾人携带导盲犬、导听犬、辅助犬等服务犬的，不受本条规定限制，但是应当使用犬绳（链）牵领。
-/

/- 公共场所经营者或管理者划定区域的标志要求。第二款所列公共场所的经营者或管理者划定禁止携犬进入区域的，应设置明显禁入标志。 -/
def signRequirementMet (designated obviousSign : Bool) : Bool :=
  !designated || obviousSign

theorem designatedZoneNeedsSign :
    signRequirementMet true false = false := by decide

example : signRequirementMet true true = true := by decide
example : signRequirementMet true false = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市城市养犬管理规定»
