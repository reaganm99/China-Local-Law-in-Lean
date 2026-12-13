import Std

/- 《吕梁市大气污染防治条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-09-30
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市大气污染防治条例»

/- 原文
第十三条　禁煤区内，禁止新建、扩建燃用高污染燃料设施；除燃煤电厂、集中供热站和原料生产使用企业外，禁止销售、储存、运输、燃用煤炭及其制品。
-/

/- 禁煤区两类活动。燃用高污染燃料设施的新建和扩建一律禁止，三类主体的例外只针对煤炭及其制品的销售、储存、运输和燃用 -/
inductive CoalActor where
  | coalPlant | centralHeating | productionUse | other

inductive CoalActivity where
  | newHighPollutionFacility | expandedHighPollutionFacility
  | sellCoal | storeCoal | transportCoal | burnCoal

def coalZoneProhibits (inZone : Bool) (actor : CoalActor) (activity : CoalActivity) : Bool :=
  inZone && (match activity with
  | .newHighPollutionFacility | .expandedHighPollutionFacility => true
  | .sellCoal | .storeCoal | .transportCoal | .burnCoal =>
    match actor with
    | .other => true
    | _ => false)

theorem coalExceptionDoesNotCoverFacility (actor : CoalActor) :
    coalZoneProhibits true actor .newHighPollutionFacility = true ∧
    coalZoneProhibits true actor .expandedHighPollutionFacility = true := by
  exact ⟨rfl, rfl⟩

example : coalZoneProhibits true .other .transportCoal = true := rfl
example : coalZoneProhibits true .centralHeating .transportCoal = false := rfl
example : coalZoneProhibits false .other .newHighPollutionFacility = false := rfl

/- 原文
第十五条　工业企业应当遵守下列规定，防治大气环境污染；
（一）不得新建、改建、扩建列入高污染行业退出目录的工业项目；
（二）不得生产、进口、销售、使用列入淘汰目录的设备和产品；
（三）不得采用列入淘汰目录的工艺；
（四）按照有关规定设置大气污染物排放口及其标志、永久性监测点位、采样监测平台，安装和使用自动监测设备，配合生态环境主管部门的实时监督监测；
（五）重点污染企业采用清洁生产工艺，配套建设除尘、脱
硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施；
（六）在市、县（市、区）人民政府启动重污染天气应急预案后，及时启动重污染天气应急响应操作方案，落实应急减排措施；
（七）在重污染天气集中出现的季节，严格执行市、县（市、区）人民政府组织实施的错峰生产、施工、运输的规定。
-/

/- 第五项重点污染企业排放控制。重点污染企业须采用清洁生产工艺并配套建设相应装置，或者采取技术改造等其他排放控制措施 -/
def meetsKeyEnterpriseControl (cleanProcess supportingDevices alternativeControl : Bool) : Bool :=
  (cleanProcess && supportingDevices) || alternativeControl

theorem cleanProcessAndDevicesRequiredWithoutAlternative (cleanProcess supportingDevices : Bool) :
    meetsKeyEnterpriseControl cleanProcess supportingDevices false = true ↔
      cleanProcess = true ∧ supportingDevices = true := by
  cases cleanProcess <;> cases supportingDevices <;> decide

example : meetsKeyEnterpriseControl true false false = false := rfl
example : meetsKeyEnterpriseControl false false true = true := rfl
example : meetsKeyEnterpriseControl true true false = true := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市大气污染防治条例»
