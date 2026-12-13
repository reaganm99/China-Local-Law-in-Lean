import Std

/- 《眉山市物业管理条例》
眉山市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市物业管理条例»

/- 原文
第六条　充分发挥中国共产党基层组织作用，建立由街道办事处（乡、镇人民政府）召集，政府相关职能部门、居民（村民）委员会、物业服务行业协会、业主委员会、业主、物业服务人、建设单位、专业经营单位等各方代表参与的物业管理工作联席会议制度，协调处理物业管理和社区管理之间的相关问题，化解物业服务矛盾纠纷，形成社区治理合力。
-/

/- 物业管理工作联席会议。街道办事处或乡镇政府召集并有相关方面代表参与，会议协调物业与社区管理和化解纠纷 -/
inductive PropertyConvener where
  | subdistrict | township | other

def jointPropertyMeeting (convener : PropertyConvener) (representativesParticipate : Bool) : Bool :=
  match convener with
  | .subdistrict | .township => representativesParticipate
  | .other => false

theorem unauthorizedConvenerFails (participate : Bool) :
    jointPropertyMeeting .other participate = false := by rfl

example : jointPropertyMeeting .township true = true := by decide
example : jointPropertyMeeting .subdistrict false = false := by decide

/- 原文
第二十条　管理规约应当弘扬社会主义核心价值观，不得违反法律、法规或者损害社会公共利益，不得违背公序良俗。
管理规约应当对下列事项作出规定：
（一）建筑物及其附属设施设备的使用、维护、管理；
（二）共有部分及共用设施设备经营收益的使用、分配；
（三）业主和物业使用人在植物种植、动物饲养等环境卫生、秩序维护、安全管理方面的权利与义务；
（四）住宅专项维修资金应急使用的情形；
（五）违反管理规约应当承担的责任。
经业主大会会议表决通过的管理规约对全体业主及物业使用人均具有法律约束力。
-/

/- 管理规约内容及约束对象。建模五项必备内容和业主大会会议表决通过后的适用对象 -/
def covenantTopicsComplete (facilities commonRevenue rightsAndDuties emergencyFunds liability : Bool) :
    Bool := facilities && commonRevenue && rightsAndDuties && emergencyFunds && liability

def covenantBinds (adoptedByOwnersAssembly owner propertyUser : Bool) : Bool :=
  adoptedByOwnersAssembly && (owner || propertyUser)

theorem adoptedCovenantBindsUsers (owner : Bool) :
    covenantBinds true owner true = true := by cases owner <;> decide

example : covenantBinds true true false = true := by decide
example : covenantBinds false true true = false := by decide
example : covenantTopicsComplete true true true true true = true := by decide
example : covenantTopicsComplete true true true false true = false := by decide

/- 原文
第七十三条　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
-/

/- 行政处罚实施主体。相对集中行政处罚权规则指定其他执法主体时依该规则执行 -/
def propertyEnforcer (ordinary : Nat) (concentrated : Option Nat) : Nat :=
  match concentrated with
  | some designated => designated
  | none => ordinary

theorem designatedPropertyEnforcerControls (ordinary designated : Nat) :
    propertyEnforcer ordinary (some designated) = designated := by rfl

example : propertyEnforcer 2 (some 4) = 4 := by decide
example : propertyEnforcer 2 none ≠ 4 := by decide

end LocalLaw.«四川省».«眉山市».«眉山市物业管理条例»
