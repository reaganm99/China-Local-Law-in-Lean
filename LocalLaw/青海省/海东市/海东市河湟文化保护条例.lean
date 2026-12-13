import Std

/- 《海东市河湟文化保护条例》
海东市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
-/

namespace LocalLaw.«青海省».«海东市».«海东市河湟文化保护条例»

/- 原文
第三条　河湟文化是以黄河上游河谷地带和湟水河、大通河流域三河间为中心区域的各民族共同拥有的多元一体的文化形态。
河湟文化是黄河文化的重要组成部分，海东地区是河湟文化的主要发祥地、核心区和承载区。
-/

/- 定义要素。把三河间中心区域、各民族共同拥有、多元一体作为定义中的组合要素。 -/
def hewangDefinition (centeredInThreeRiverArea jointlyHeld diverseAndIntegrated : Bool) : Bool :=
  centeredInThreeRiverArea && jointlyHeld && diverseAndIntegrated

theorem definition_requires_joint_holding (centered integrated : Bool) : hewangDefinition centered false integrated = false := by
  cases centered <;> rfl

example : hewangDefinition true true true = true := by decide
example : hewangDefinition true false true = false := by decide

/- 原文
第二十二条　个人、集体所有的河湟文化资料、实物等受法律保护；鼓励所有权人向文化旅游主管部门指定的单位、研究机构捐赠，也可以委托相关专业机构保管。
-/

/- 资料和实物的委托保管。对个人或集体所有的河湟文化资料、实物，抽取所有权人委托相关专业机构的保管路径。 -/
def entrustedCustodyEligible (privatelyOrCollectivelyOwned culturalMaterial ownerInitiates relevantProfessionalBody : Bool) : Bool :=
  privatelyOrCollectivelyOwned && culturalMaterial && ownerInitiates && relevantProfessionalBody

theorem custody_requires_professional_body (owned material owner : Bool) : entrustedCustodyEligible owned material owner false = false := by
  cases owned <;> cases material <;> cases owner <;> rfl

example : entrustedCustodyEligible true true true true = true := by decide
example : entrustedCustodyEligible true true true false = false := by decide

/- 原文
第五十七条　市、县（区）人民政府及有关部门，违反本条例规定，有下列行为之一的，由有管理权限的机关责令限期改正，对直接负责人和其他责任人依照有关规定处理；构成犯罪的，依法追究刑事责任：
（一）侵占、挪用河湟文化保护、保存经费和服务资金的；
（二）违法占有、损毁河湟文化实物、场所、资料或擅自拆除、侵占、挪用公共文化设施的；
（三）在河湟文化事项项目申报、荣誉评审等活动中弄虚作假的；
（四）进行河湟文化事项的调查研究、宣传展示时不尊重调查对象的风俗习惯，损害其合法权益，造成严重后果的；
（五）对在河湟文化生态保护区内擅自进行爆破、挖掘等行为未依法采取措施制止的；
（六）对应当保存的河湟文化实物、馆藏文物及其他有形文化实物，未合理保存致使实物、文物遗失或者损毁的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 限期改正程序。适格市、县区政府及有关部门实施本条列举违规行为之一，由有管理权限的机关责令限期改正。 -/
def timedCorrectionOrder (coveredPublicBody listedViolation competentAuthority : Bool) : Bool :=
  coveredPublicBody && listedViolation && competentAuthority

theorem order_requires_competent_authority (body violation : Bool) : timedCorrectionOrder body violation false = false := by
  cases body <;> cases violation <;> rfl

example : timedCorrectionOrder true true true = true := by decide
example : timedCorrectionOrder true true false = false := by decide

end LocalLaw.«青海省».«海东市».«海东市河湟文化保护条例»
