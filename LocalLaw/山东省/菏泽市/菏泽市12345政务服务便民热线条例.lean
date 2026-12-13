import Std

/- 《菏泽市12345政务服务便民热线条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2024-09-29，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市12345政务服务便民热线条例»

/- 原文
第三条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、公众参与、主动治理的工作原则。
-/

/- 热线工作原则中的公共参与。公众参与和主动治理均列为热线工作的原则。 -/
def a3Rule (participation activeGovernance : Bool) : Bool := participation && activeGovernance

theorem includesPublicParticipationAndActiveGovernance : a3Rule true true = true := by decide
example : a3Rule true true = true := by decide
example : a3Rule false true = false := by decide

/- 原文
第六条　热线工作中涉及的国家秘密、商业秘密、个人信息，有关部门、单位和工作人员应当依法履行保密义务，不得泄露。
-/

/- 商业秘密与个人信息保密。热线工作涉及商业秘密或个人信息时，有关部门、单位和工作人员依法保密，不得泄露。 -/
def a6Rule (commercial personal disclosed : Bool) : Bool := (commercial || personal) && disclosed

theorem personalInformationDisclosureViolatesDuty : a6Rule false true true = true := by decide
example : a6Rule false true true = true := by decide
example : a6Rule false true false = false := by decide

/- 原文
第八条　热线实行一号对外、集中受理、归口办理、分级负责、限时办结、监督问责的工作机制。
热线实行二十四小时（含节假日）人工服务。
-/

/- 人工服务时间。热线提供含节假日在内的二十四小时人工服务。 -/
def a8Rule (allHours holidays : Bool) : Bool := allHours && holidays

theorem roundTheClockServiceIncludesHolidays : a8Rule true false = false := by decide
example : a8Rule true false = false := by decide
example : a8Rule true true = true := by decide

/- 原文
第十五条　承办单位应当按照下列规定办理诉求事项：
（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况；
（二）按照规定时限及时办理，法律、法规另有规定的从其规定；
（三）特别复杂、解决难度大或者受客观条件限制暂时无法解决的，应当向诉求人作出相关解释；
（四）在规定时限内回复诉求人、反馈市热线工作机构；
（五）诉求人拒绝提供相关信息导致诉求事项无法办理的，应当向市热线工作机构提供相关材料并经审核后终止办理；
（六）对不符合法律、法规、规章、政策规定以及违反公序良俗等的诉求，已向诉求人解释说明，但诉求人仍不满意的，应当向市热线工作机构提供相关材料并经审核后终止办理。
-/

/- 拒绝提供信息导致无法办理的终止程序。诉求人拒供相关信息导致无法办理的，承办单位提供材料，经市热线工作机构审核后终止办理。 -/
def a15Rule (refusalPreventsHandling materials reviewed : Bool) : Bool := refusalPreventsHandling && materials && reviewed

theorem terminationRequiresReview : a15Rule true true false = false := by decide
example : a15Rule true true false = false := by decide
example : a15Rule true true true = true := by decide

/- 原文
第三十四条　诉求人有下列行为之一的，由市、县（区）热线工作机构、承办单位进行劝阻、教育和批评，并告知法律后果；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）无正当理由反复使用、长时间占用热线资源，干扰热线正常运行的；
（二）骚扰、侮辱、威胁工作人员的；
（三）捏造事实诽谤、诬告、陷害他人或者其他损害他人合法权益的；
（四）利用热线资源谋取不正当利益的；
（五）其他采取不正当手段扰乱热线工作秩序的。
-/

/- 占用热线干扰正常运行时的处置。无正当理由反复使用或长时间占用热线资源并干扰正常运行，触发劝阻、教育、批评和告知法律后果。 -/
def a34Rule (unjustified repeated prolonged disruption : Bool) : Bool := unjustified && (repeated || prolonged) && disruption

theorem prolongedDisruptionTriggersAdministrativeResponse : a34Rule true false true true = true := by decide
example : a34Rule true false true true = true := by decide
example : a34Rule true false true false = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市12345政务服务便民热线条例»
