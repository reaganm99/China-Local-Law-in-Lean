import Std

/- 《上海市会展业条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-03-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
-/

namespace LocalLaw.«上海市».«上海市会展业条例»

/- 原文
第三十三条　举办单位应当以自己的名义发布招展信息，并与会展活动备案信息相符，不得发布虚假或者引人误解的信息。
会展活动的名称、场所、时间、面积等发生变更的，举办单位应当提前变更备案信息，及时告知参展单位，并向社会公告。
-/

/- 会展活动发生变更后的举办单位义务。提前变更备案信息、及时告知参展单位及向社会公告三项均须满足。 -/
def changeDutiesMet (changed filingUpdatedInAdvance exhibitorsNotifiedPromptly publicNotice : Bool) : Bool :=
  !changed || (filingUpdatedInAdvance && exhibitorsNotifiedPromptly && publicNotice)

theorem changeWithoutPublicNoticeFails (filingUpdatedInAdvance exhibitorsNotifiedPromptly : Bool) :
    changeDutiesMet true filingUpdatedInAdvance exhibitorsNotifiedPromptly false = false := by
  simp [changeDutiesMet]

example : changeDutiesMet true true true true = true := by decide
example : changeDutiesMet true true false true = false := by decide

end LocalLaw.«上海市».«上海市会展业条例»


/- 《上海市会展业条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-03-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
-/

namespace LocalLaw.«上海市».«本级».«上海市会展业条例».Extra7

/- 原文
第七条　本市与会展业相关的行业协会、促进机构等行业组织（以下统称"会展行业组织"）应当加强行业自律和信用建设，开展市场研究、标准制定、业务培训和相关评价评估，促进行业信息交流与合作，引导会员规范经营，推动行业公平竞争和有序发展。
-/

/- 全文。会展行业组织开展自律信用建设，引导依法经营与公平竞争。 -/
def exhibitionOrganizationDuties7 (association selfDiscipline creditBuilding memberCompliance fairCompetition : Bool) : Bool := association && selfDiscipline && creditBuilding && memberCompliance && fairCompetition
theorem exhibitionOrganizationDuties7Positive : exhibitionOrganizationDuties7 true true true true true = true := rfl
example : exhibitionOrganizationDuties7 true true true true true = true := rfl
example : exhibitionOrganizationDuties7 true true false true true = false := rfl

/- 原文
第二十条　本市遵循减量化、再利用和再循环的原则，积极发展绿色会展，制定、完善绿色会展相关标准，推广应用各种节能降耗的器材设备，鼓励举办单位、场馆单位、会展服务单位和参展单位（以下统称"会展活动各方主体"）采用绿色原材料、应用低碳环保技术。
-/

/- 全文。本市依减量再用循环原则制定标准，推广绿色原料设备。 -/
def greenExhibition20 (municipality reduction reuse recycling standards supportsGreenMaterials : Bool) : Bool := municipality && (reduction || reuse || recycling) && standards && supportsGreenMaterials
theorem greenExhibition20Positive : greenExhibition20 true false false true true true = true := rfl
example : greenExhibition20 true false false true true true = true := rfl
example : greenExhibition20 true false false true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市会展业条例».Extra7
