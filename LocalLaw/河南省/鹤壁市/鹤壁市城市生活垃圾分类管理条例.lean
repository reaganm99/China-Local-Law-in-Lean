import Std

/- 《鹤壁市城市生活垃圾分类管理条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市城市生活垃圾分类管理条例»

/- 原文
第三条　城市生活垃圾分类坚持政府推动、全民参与、因地制宜、系统推进的原则。
-/

/- 分类原则。建模分类工作中的政府推动与全民参与。 -/
def article3 (governmentPromotion publicParticipation : Bool) : Bool :=
  governmentPromotion && publicParticipation

theorem article3Rule : article3 true true = true := by decide

example : article3 true true = true := by decide
example : article3 true false = false := by decide

/- 原文
第十条　城市生活垃圾按照以下标准进行分类：
（一）可回收物，主要包括纸类、塑料、金属、玻璃、织物等适宜回收的生活垃圾；
（二）有害垃圾，主要包括灯管、家用化学品、电池等对人体健康或者自然环境造成直接或者潜在危害的生活垃圾；
（三）厨余垃圾，主要包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等易腐烂的、含有机质的生活垃圾；
（四）其他垃圾，是指可回收物、有害垃圾、厨余垃圾之外的其他生活垃圾。
-/

/- 其他垃圾。城市生活垃圾在三种具名类别之外时归为其他垃圾。 -/
def article10 (recyclable hazardous kitchenWaste : Bool) : Bool :=
  !(recyclable || hazardous || kitchenWaste)

theorem article10Rule : article10 false false false = true := by decide

example : article10 false false false = true := by decide
example : article10 false true false = false := by decide

/- 原文
第十二条　城市生活垃圾分类投放实行管理责任人制度，管理责任人按照下列规定确定：
（一）实行物业管理的居住区，物业服务人为管理责任人；未实行物业管理的，所在地的村（居）民委员会为管理责任人；
（二）机关、社会团体、部队、企业事业单位及其他组织的办公管理区域，本单位为管理责任人；
（三）集贸市场、商场、展览展销、餐饮服务、沿街商铺等经营场所，经营管理单位为管理责任人；
（四）火车站、长途客运站、公交场站，管理单位为管理责任人；
（五）建设工程的施工现场，建设单位为管理责任人；
（六）河湖、公园、风景名胜区、旅游景点，管理单位为管理责任人；
（七）城市道路、公路及其人行过街桥、人行地下过街通道等附属设施，清扫保洁单位为管理责任人。
按照前款规定不能确定管理责任人的，由所在地乡镇人民政府或者街道办事处确定。
-/

/- 管理责任人。依场所和物业管理情况确定管理责任人。不能确定时由所在地乡镇政府或街道办确定。 -/
inductive DepositLocation where
  | residence (managed : Bool)
  | office | business | transport | construction | publicLandscape | road | undetermined

inductive DepositManager where
  | propertyService | localCommittee | occupyingOrganization | operator
  | managingUnit | developer | cleaningUnit | townshipOrSubdistrictDesignation
  deriving DecidableEq

def depositManager : DepositLocation → DepositManager
  | .residence true => .propertyService
  | .residence false => .localCommittee
  | .office => .occupyingOrganization
  | .business => .operator
  | .transport => .managingUnit
  | .construction => .developer
  | .publicLandscape => .managingUnit
  | .road => .cleaningUnit
  | .undetermined => .townshipOrSubdistrictDesignation

theorem unmanagedResidenceCommittee : depositManager (.residence false) = .localCommittee := rfl

example : depositManager .undetermined = .townshipOrSubdistrictDesignation := by decide
example : depositManager (.residence true) ≠ .localCommittee := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市城市生活垃圾分类管理条例»
