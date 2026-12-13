import Std

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2007-12-20，施行日 2008-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
-/

namespace LocalLaw.«山西省».«本级».«山西省汾河中上游流域水资源管理和水环境保护条例»

/- 原文
第二条　本条例所称汾河中上游流域是指宁武县汾河源头雷鸣寺泉至灵石县王家庄断面汾河干流及其支流流经的相关区域。
本条例适用于汾河中上游流域的地表水、地下水和万家寨引黄工程引入汾河的黄河水（以下简称引黄水）水资源管理和水环境保护。
-/

/- 适用的水资源管理和水环境保护范围。须处于汾河中上游流域并属于条文列举的水体 -/
inductive FenWaterKind where
  | surface | groundwater | wanjiazhaiDiversion | other

def fenWaterWithinScope (inBasin : Bool) (water : FenWaterKind) : Bool :=
  inBasin && match water with
  | .surface | .groundwater | .wanjiazhaiDiversion => true
  | .other => false

theorem divertedWaterOutsideBasin :
    fenWaterWithinScope false .wanjiazhaiDiversion = false := rfl

example : fenWaterWithinScope true .wanjiazhaiDiversion = true := rfl
example : fenWaterWithinScope true .other = false := rfl

/- 原文
第四条　山西省汾河中上游流域水资源管理和水环境保护委员会（以下简称委员会），由省人民政府、省发展和改革、财政、国土资源、建设、农业、林业、水利、环境保护、价格、引黄工程管理机构等单位负责人和流域内设区的市人民政府负责人组成。委员会主任由省人民政府副省长担任。委员会按照省人民政府确定的职责实行定期议事制度，及时协调解决流域水资源管理和水环境保护的重大问题。
委员会下设执行办公室，负责委员会的日常工作。
-/

/- 委员会组成条款中的设区市代表及主任。市级席位面向流域内设区市人民政府负责人，主任由副省长担任 -/
def fenCommitteeAppointments
    (cityInBasin cityHasDistricts isCityGovernmentLeader chairIsViceGovernor : Bool) : Bool :=
  cityInBasin && cityHasDistricts && isCityGovernmentLeader && chairIsViceGovernor

theorem qualifiedLocalRepresentativeAndChair (inBasin hasDistricts governmentLeader viceGovernor : Bool)
    (hb : inBasin = true) (hd : hasDistricts = true)
    (hl : governmentLeader = true) (hv : viceGovernor = true) :
    fenCommitteeAppointments inBasin hasDistricts governmentLeader viceGovernor = true := by
  simp [fenCommitteeAppointments, hb, hd, hl, hv]

example : fenCommitteeAppointments true true true true = true := rfl
example : fenCommitteeAppointments true false true true = false := rfl
example : fenCommitteeAppointments true true true false = false := rfl

end LocalLaw.«山西省».«本级».«山西省汾河中上游流域水资源管理和水环境保护条例»
