import Std

/- 《山西省城乡垃圾管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
-/

namespace LocalLaw.«山西省».«本级».«山西省城乡垃圾管理条例»

/- 原文
第十九条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）国家机关、企业事业单位、社会团体等单位的办公和生产经营场所，本单位或者其委托的物业服务企业为管理责任人；
（二）道路、公园、广场、机场、客运站以及旅游景区、公共文化服务设施、商场等公共场所，管理单位或者其委托的物业服务企业为管理责任人；
（三）住宅小区，物业服务企业或者其他管理人为管理责任人。
按照前款规定无法确定管理责任人的，由所在地乡（镇）人民政府、街道办事处管理或者由其确定管理责任人。
-/

/- 管理责任人无法确定时的兜底。按场所责任主体规则无法确定管理责任人时，所在地乡镇政府或街道办可直接管理或确定责任人 -/
inductive ManagerResolution where
  | existingManager
  | directLocalManagement
  | designatedByLocalAuthority
  deriving DecidableEq

def resolveManager (identified designated : Bool) : ManagerResolution :=
  if identified then .existingManager
  else if designated then .designatedByLocalAuthority
  else .directLocalManagement

theorem identifiedManagerIsRetained (designated : Bool) :
    resolveManager true designated = .existingManager := rfl

example : resolveManager false false = .directLocalManagement := rfl
example : resolveManager false true = .designatedByLocalAuthority := rfl
example : resolveManager true true ≠ .designatedByLocalAuthority := by decide

/- 原文
第四十一条　县（市、区）人民政府农村垃圾管理部门，应当根据农村生活垃圾产生量与存放点污染防治能力等确定农村生活垃圾运输频次。有条件的乡镇，农村生活垃圾应当每日收集、清运。
-/

/- 有条件乡镇每日收集、清运义务。对有条件的乡镇检查农村生活垃圾是否同时每日收集和每日清运 -/
def meetsDailyDuty (eligible dailyCollection dailyRemoval : Bool) : Bool :=
  !eligible || (dailyCollection && dailyRemoval)

theorem dailyCollectionAloneIsInsufficient :
    meetsDailyDuty true true false = false := rfl

example : meetsDailyDuty true true true = true := rfl
example : meetsDailyDuty true false true = false := rfl
example : meetsDailyDuty false false false = true := rfl

end LocalLaw.«山西省».«本级».«山西省城乡垃圾管理条例»
