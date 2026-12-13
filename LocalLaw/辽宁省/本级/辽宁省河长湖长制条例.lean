import Std

/- 《辽宁省河长湖长制条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-07-31，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省河长湖长制条例»

/- 原文
第四条　省、市、县（含县级市、区，下同）、乡（含镇，下同）人民政府以及街道办事处是河长湖长制工作的责任主体。
发展改革、住房城乡建设、农业农村、自然资源、交通运输、公安、财政、生态环境、水利、林业和草原等部门，按照各自职责做好河长湖长制相关工作。
-/

/- 仅区分政府和街道的责任主体身份与有关部门的分工，机关身份另核。省市县乡政府以及街道办事处是责任主体，列明部门按照各自职责办理相关工作。 -/
inductive Body where
  | governmentAtListedLevel | subdistrict | relatedDepartment | other
inductive Task where
  | principal | departmental | unspecified
  deriving DecidableEq

def riverTask (actor : Body) (withinRemit : Bool) : Task :=
  match actor with
  | .governmentAtListedLevel | .subdistrict => .principal
  | .relatedDepartment => if withinRemit then .departmental else .unspecified
  | .other => .unspecified

theorem departmentNeedsRemit (r : Bool) : riverTask .relatedDepartment r = .departmental ↔ r = true := by
  cases r <;> decide
example : riverTask .subdistrict false = .principal := rfl
example : riverTask .relatedDepartment false = .unspecified := rfl
example : riverTask .relatedDepartment true = .departmental := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省河长湖长制条例»
