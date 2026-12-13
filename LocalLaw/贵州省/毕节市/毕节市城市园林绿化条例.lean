import Std

/- 《毕节市城市园林绿化条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市城市园林绿化条例»

/- 原文
第七条　鼓励和支持城市园林绿化科学研究，加强植物物种保育，加大对珍稀、濒危植物的保护，促进植物品种优良化和生态资源多样化，推广城市园林绿化绿色防控技术，推进城市园林绿化科技成果转化应用。
-/

/- 园林绿化科研与成果应用。将城市园林绿化科学研究、科技成果转化应用分别建模为条文明确支持或推进的事项。 -/
def listedGardenResearchMeasure (urbanLandscaping research applicationOfResults : Bool) : Bool :=
  urbanLandscaping && (research || applicationOfResults)

theorem applicationOfResearchResultsListed : listedGardenResearchMeasure true false true = true := rfl

example : listedGardenResearchMeasure true true false = true := rfl
example : listedGardenResearchMeasure false true true = false := rfl

/- 原文
第二十四条　城市园林绿地养护和管理责任按照下列规定确定：
（一）公园绿地、广场绿地、防护绿地和道路绿地等公共绿地由城市园林绿化主管部门负责；
（二）机关、团体、企事业单位附属绿地和自建的防护绿地由本单位负责；
（三）居住区内依法属于业主所有的绿地，由业主或者业主委托的物业服务企业负责；
（四）生产绿地由其经营单位负责；
（五）建设工程范围内保留的绿地，在建设期间由建设单位负责；
（六）责任不明确的绿地由城市园林绿化主管部门负责；
（七）法律、法规对城市园林绿地保护和管理责任另有规定的，从其规定。
-/

/- 城市园林绿地养护和管理责任。法律法规另有规定时从其规定。通常情形按绿地分类分配责任，责任不明确时由城市园林绿化主管部门负责。 -/
inductive GreenSpace where
  | publicSpace | affiliatedOrSelfBuiltProtective | ownerHeldResidential
  | production | retainedDuringConstruction | unclear

inductive GreenSpaceManager where
  | greeningDepartment | affiliatedEntity | owner | entrustedPropertyService
  | operator | constructionEntity | accordingToOtherLaw
  deriving DecidableEq

def greenSpaceManager (otherLaw entrusted : Bool) (space : GreenSpace) : GreenSpaceManager :=
  if otherLaw then .accordingToOtherLaw
  else
    match space with
    | .publicSpace | .unclear => .greeningDepartment
    | .affiliatedOrSelfBuiltProtective => .affiliatedEntity
    | .ownerHeldResidential => if entrusted then .entrustedPropertyService else .owner
    | .production => .operator
    | .retainedDuringConstruction => .constructionEntity

theorem unclearResponsibilityFallsToGreeningDepartment (entrusted : Bool) :
    greenSpaceManager false entrusted .unclear = .greeningDepartment := rfl

example : greenSpaceManager false true .ownerHeldResidential = .entrustedPropertyService := rfl
example : greenSpaceManager true false .publicSpace ≠ .greeningDepartment := by decide

end LocalLaw.«贵州省».«毕节市».«毕节市城市园林绿化条例»
