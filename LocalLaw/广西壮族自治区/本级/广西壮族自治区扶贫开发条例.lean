import Std

/- 《广西壮族自治区扶贫开发条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区扶贫开发条例»

/- 原文
第四十九条　县级人民政府应当根据本行政区域发展情况、扶贫开发规划和年度脱贫任务，规划、设计、储备扶贫开发项目，建立完善扶贫开发项目库。
扶贫开发项目的提出应当听取项目所在地群众意见，由扶贫开发项目主管部门组织论证和公示后，列入扶贫开发项目库。
-/

/- 扶贫开发项目入库的程序条件。列入项目库前，应当听取项目所在地群众意见，并由项目主管部门组织论证和公示。 -/
def projectEntryProcedure (localsConsulted departmentReview departmentNotice : Bool) : Bool :=
  localsConsulted && departmentReview && departmentNotice

theorem projectEntryNeedsPublicNotice (localsConsulted departmentReview : Bool) :
    projectEntryProcedure localsConsulted departmentReview false = false := by
  simp [projectEntryProcedure]

example : projectEntryProcedure true true true = true := by decide
example : projectEntryProcedure true true false = false := by decide

/- 原文
第五十条　严格落实项目管理制度，推进扶贫开发项目实施。鼓励符合规定的扶贫开发项目采取民办公助、村民自建等方式实施。
县级人民政府和乡镇人民政府、街道办事处应当严格落实扶贫开发项目公示、公告制度，按照有关规定将扶贫开发项目名称、资金来源、数量、项目实施单位等向社会公开。
-/

/- 扶贫开发项目的信息公开。县、乡镇人民政府和街道办事处应按规定向社会公开项目名称、资金来源、数量和项目实施单位等信息。 -/
def projectDisclosesListedFields (name fundingSource quantity implementer : Bool) : Bool :=
  name && fundingSource && quantity && implementer

theorem projectDisclosureNeedsImplementer (name fundingSource quantity : Bool) :
    projectDisclosesListedFields name fundingSource quantity false = false := by
  simp [projectDisclosesListedFields]

example : projectDisclosesListedFields true true true true = true := by decide
example : projectDisclosesListedFields true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区扶贫开发条例»
