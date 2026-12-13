import Std

/- 《汕头市爱国卫生条例》
汕头市人民代表大会常务委员会 · 索引公布日 2025-08-02，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市爱国卫生条例»

/- 原文
第一条　为了加强新时代爱国卫生工作，改善人居环境，预防控制疾病，提高人民群众健康水平，推进健康汕头建设，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》、《广东省爱国卫生工作条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的人居环境与城市建设。改善人居环境、推进健康汕头建设均属列明的宗旨。 -/
def urbanObjectives (livingEnvironment healthyCity : Bool) : Bool :=
  livingEnvironment && healthyCity

theorem UrbanObjectivesRule (healthyCity : Bool) : urbanObjectives false healthyCity = false := by
  simp [urbanObjectives]

example : urbanObjectives true true = true := by decide
example : urbanObjectives false true = false := by decide

/- 原文
第十七条　病媒生物预防控制工作实行单位责任制。
容易招致或者孳生病媒生物的场所和设施的经营者或者管理者应当指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施。
食品生产、加工、销售、仓储和粮食加工、储存以及餐饮服务等场所的经营者或者管理者应当配备防尘、防蝇、防鼠、防虫等相应设施设备，采取措施消除病媒生物及其孳生条件，将病媒生物密度控制在国家规定的标准范围内。
-/

/- 场所经营者或管理者的人员指定。符合条文场所条件时，经营者或管理者承担指定负责人员的义务。 -/
def designateResponsiblePerson (coveredSite operator manager : Bool) : Bool :=
  coveredSite && (operator || manager)

theorem DesignateResponsiblePersonRule (operator : Bool) : designateResponsiblePerson true operator true = true := by
  simp [designateResponsiblePerson]

example : designateResponsiblePerson true false true = true := by decide
example : designateResponsiblePerson false true true = false := by decide

/- 原文
第二十一条　违反本条例规定，在禁止吸烟场所或者区域吸烟的，由卫生健康部门或者政府指定的部门责令改正；拒不改正的，给予警告，可以并处五十元罚款。
-/

/- 拒不改正时的警告。在禁烟场所或区域吸烟且拒不改正，应给予警告。 -/
def smokingWarning (smoked prohibitedPlace refusedCorrection : Bool) : Bool :=
  smoked && prohibitedPlace && refusedCorrection

theorem SmokingWarningRule (smoked prohibitedPlace : Bool) : smokingWarning smoked prohibitedPlace false = false := by
  simp [smokingWarning]

example : smokingWarning true true true = true := by decide
example : smokingWarning true true false = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市爱国卫生条例»
