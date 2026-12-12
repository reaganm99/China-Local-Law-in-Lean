import Std

/- 《宁波市菜市场管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市菜市场管理条例»

/- 原文
第十二条　菜市场举办者应当具有法律、法规规定的市场主体资格，在招商前，应当依法向市场监督管理部门申请市场名称登记。
市场监督管理部门核发市场名称登记证所需的相关证明材料，可以通过本市公共数据信息共享或者核实获取的，不得要求申请人提交。
菜市场名称登记证上的营业面积，应当符合建设工程规划核实确认书等法定证明文件载明的相关面积。
-/

/- 市场名称登记证明材料的提交限制。登记证所需材料能够通过本市公共数据信息共享或核实获取时，主管部门不得要求申请人提交 -/
def proofRequestViolates
    (requiredForCertificate availableBySharing availableByVerification requested : Bool) : Bool :=
  requiredForCertificate && (availableBySharing || availableByVerification) && requested

theorem requestViolatesWhenEitherChannelAvailable (sharing verification : Bool) :
    proofRequestViolates true true verification true = true ∧
    proofRequestViolates true sharing true true = true := by
  simp [proofRequestViolates]

example : proofRequestViolates true false true true = true := by decide
example : proofRequestViolates true false false true = false := by decide
example : proofRequestViolates true true false false = false := by decide

/- 原文
第十四条　菜市场经营者的确定，应当遵循公平、公开、公正的要求，申请商位的经营者数量超过市场商位实际数量的，应当采用公平竞争的方式确定，并将结果在市场显著位置和其他适当场所予以公开，接受监督。\
举办者不得对进场交易的经营者实行歧视性待遇，不得通过设置限制性条件等形式，阻碍或者排斥经营者进场交易。
-/

/- 商位申请人数超过商位数时的确定方式与公开。经营者申请人数超过实际商位数时，应公平竞争确定，并在市场显著位置和其他适当场所公开结果 -/
def stallOversubscriptionDutyMet (applicants stalls : Nat)
    (fairCompetition postedAtMarket postedElsewhere : Bool) : Bool :=
  if stalls < applicants then fairCompetition && postedAtMarket && postedElsewhere
  else true

theorem marketOnlyDisclosureInsufficientWhenOversubscribed
    {applicants stalls : Nat} (oversubscribed : stalls < applicants) :
    stallOversubscriptionDutyMet applicants stalls true true false = false := by
  simp [stallOversubscriptionDutyMet, oversubscribed]

example : stallOversubscriptionDutyMet 11 10 true true true = true := by decide
example : stallOversubscriptionDutyMet 11 10 false true true = false := by decide
example : stallOversubscriptionDutyMet 10 10 false false false = true := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市菜市场管理条例»
