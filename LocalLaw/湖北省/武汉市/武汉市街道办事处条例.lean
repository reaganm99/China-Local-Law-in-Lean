import Std

/- 《武汉市街道办事处条例》
武汉市人民代表大会常务委员会 · 索引公布日 2018-05-11，施行日 2018-06-15
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市街道办事处条例»

/- 原文
第二条　街道办事处是区人民政府的派出机关，在中国共产党街道工作委员会的领导下实行主任负责制，依法在辖区内履行政府服务和管理职能。
-/

/- 机关归属、领导与辖区职能。区政府派出机关受街道党工委领导并实行主任负责制，依法提供辖区服务和管理 -/
def organization2 (districtDispatch committeeLeadership directorResponsibility : Bool) : Bool :=
  districtDispatch && committeeLeadership && directorResponsibility
def localFunction2 (withinArea lawful serviceOrManagement : Bool) : Bool :=
  withinArea && lawful && serviceOrManagement
theorem committeeLeadershipRequired (district director : Bool) :
    organization2 district false director = false := by
  cases district <;> cases director <;> rfl
example : organization2 true true true = true := rfl
example : localFunction2 false true true = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市街道办事处条例»
