import Std

/- 《浙江省曹娥江流域水环境保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省曹娥江流域水环境保护条例»

/- 原文
第十三条　曹娥江流域水环境重点保护区内禁止下列行为：
（一）向水体或者岸坡倾倒、抛撒、堆放、排放、掩埋工业废物、建筑垃圾、生活垃圾、动物尸体、泥浆等废弃物；
（二）新建、扩建排放生产性污染物的工业类建设项目；
（三）新建、扩建畜禽养殖场、养殖小区；
（四）新建、扩建排污口或者私设暗管偷排污染物；
（五）在河道内洗砂、种植农作物、进行投饵式水产养殖;
（六）法律、法规禁止的其他行为。
曹娥江流域水环境重点保护区内已建成的化工、医药（原料药及中间体）、印染、电镀、造纸等工业类重污染企业，由县级以上人民政府责令限期转型改造或者关闭、搬迁；其他排放水污染物的工业企业限期纳管。已建的排污口应当限期整治。已建成的畜禽养殖场、养殖小区应当限期搬迁或者关闭。
曹娥江流域内其他区域新建、扩建畜禽养殖场、养殖小区的，应当配套建设畜禽排泄物和污水处理设施，依法经过环境影响评价、申领《排污许可证》，并达标排放。流域内其他区域的河道设置、扩大排污口应当严格控制。
-/

/- 第三款第一句。流域内重点保护区以外新建、扩建畜禽养殖场或养殖小区，须配套建设处理设施、依法经过环评、申领排污许可证并达标排放 -/
inductive LivestockProject where
  | newFarm | expandedFarm | newCommunity | expandedCommunity | other
  deriving DecidableEq

def otherAreaLivestockCovered (inBasin inKeyZone : Bool) (project : LivestockProject) : Bool :=
  inBasin && !inKeyZone && project != .other

def otherAreaLivestockMeetsRequirements
    (handlingFacilities environmentalAssessment permitApplication compliantDischarge : Bool) : Bool :=
  handlingFacilities && environmentalAssessment && permitApplication && compliantDischarge

theorem otherAreaLivestockRequiresPermit
    (facilities assessment discharge : Bool) :
    otherAreaLivestockMeetsRequirements facilities assessment false discharge = false := by
  simp [otherAreaLivestockMeetsRequirements]

example : otherAreaLivestockCovered true false .expandedCommunity = true := by decide
example : otherAreaLivestockCovered true true .expandedCommunity = false := by decide
example : otherAreaLivestockMeetsRequirements true true true true = true := by decide
example : otherAreaLivestockMeetsRequirements true true false true = false := by decide

/- 原文
第三十一条　建立曹娥江流域水环境保护信息公开制度。
曹娥江流域水质和水量状况、企业超标排放和违法行为查处、重大水污染事故的调查处理、排污权交易及曹娥江流域水环境保护规划实施进展、有关主管部门和地区的水环境保护工作考核结果等信息，由绍兴市曹娥江保护管理机构或者其他有关主管部门，依据各自职责在门户网站或者通过其他公共媒体及时向社会公开，接受社会监督。
-/

/- 第二款公开渠道与时限。相关机构或者主管部门依各自职责及时在门户网站或其他公共媒体公开所列信息 -/
def meetsDisclosureRequirements (portal otherPublicMedia prompt : Bool) : Bool :=
  (portal || otherPublicMedia) && prompt

theorem publicationMustBePrompt (portal otherPublicMedia : Bool) :
    meetsDisclosureRequirements portal otherPublicMedia false = false := by
  simp [meetsDisclosureRequirements]

example : meetsDisclosureRequirements false true true = true := by decide
example : meetsDisclosureRequirements true false false = false := by decide
example : meetsDisclosureRequirements false false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省曹娥江流域水环境保护条例»
