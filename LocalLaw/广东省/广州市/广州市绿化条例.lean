import Std

/- 《广州市绿化条例》
广州市人民代表大会常务委员会 · 索引公布日 2022-08-13，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
-/

namespace LocalLaw.«广东省».«广州市».«广州市绿化条例»

/- 原文
第七十二条　军事禁区和军事管理区的绿化建设与管理，依照《中国人民解放军绿化条例》和国家有关规定执行。
-/

/- 法定范围和转引。军事禁区和管理区的绿化依据相关法规及国家规定。 -/
def specialAreaGreeningReferral72 (militaryRestricted militaryManagement greeningConstruction greeningManagement nationalRules : Bool) : Bool := (militaryRestricted || militaryManagement) && (greeningConstruction || greeningManagement) && nationalRules
theorem specialAreaGreeningReferral72Positive : specialAreaGreeningReferral72 false true false true true = true := rfl
example : specialAreaGreeningReferral72 false true false true true = true := rfl
example : specialAreaGreeningReferral72 false false false true true = false := rfl

end LocalLaw.«广东省».«广州市».«广州市绿化条例»
