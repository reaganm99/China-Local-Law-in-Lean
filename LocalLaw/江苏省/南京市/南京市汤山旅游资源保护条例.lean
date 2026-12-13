import Std

/- 《南京市汤山旅游资源保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市汤山旅游资源保护条例»

/- 原文
第二十一条　对报废、闲置或者施工未成的深井，责任单位应当按照规定采取封填措施，防止地下水污染。
-/

/- 深井封填义务。责任单位应按照规定封填报废、闲置或者施工未成的深井。 -/
def mustSealWell (deepWell scrapped idle unfinished : Bool) : Bool :=
  deepWell && (scrapped || idle || unfinished)

theorem deep_well_sealing_trigger (scrapped idle unfinished : Bool) :
    mustSealWell true scrapped idle unfinished = true ↔
      scrapped = true ∨ idle = true ∨ unfinished = true := by
  cases scrapped <;> cases idle <;> cases unfinished <;> decide

example : mustSealWell true false true false = true := rfl
example : mustSealWell true false false false = false := rfl

/- 原文
第三十四条　保护范围内举办大型游乐、演出或者拍摄影视剧、广告等活动涉及汤山旅游资源的，有关行政主管部门在审批时，应当征求管理机构意见。
举办单位应当采取措施保护景观和环境。举办单位搭建的临时设施，应当在管理机构规定的期限内拆除，并恢复原状。
-/

/- 有关行政主管部门在审批时征求意见。在保护范围内举办条文所列类型的活动且涉及汤山旅游资源时，有关行政主管部门在审批时应征求管理机构意见。 -/
def mustConsultDuringApproval (withinProtectedArea coveredActivity involvesTourismResources : Bool) : Bool :=
  withinProtectedArea && coveredActivity && involvesTourismResources

theorem resource_connection_required_for_consultation (involvesTourismResources : Bool) :
    mustConsultDuringApproval true true involvesTourismResources = involvesTourismResources := by
  cases involvesTourismResources <;> rfl

example : mustConsultDuringApproval true true true = true := rfl
example : mustConsultDuringApproval false true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市汤山旅游资源保护条例»


/- 《南京市汤山旅游资源保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-08-13，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市汤山旅游资源保护条例».Extra24

/- 原文
第二十四条　汤山景点景区主要包括：黄龙山、青龙山等山林，安基湖、龙尚湖等湖泊（水库），雷公洞、朱砂洞等江南典型溶洞，地质断层构造遗迹，南朝陵墓石刻，阳山碑材，南京人化石地点，藏龙寺，民国时期的军事设施、名人故居等。
-/

/- 全文。汤山列举保护对象包括山林湖泊、溶洞、地质遗迹、石刻、化石地点等。 -/
def tangshanNamedHeritage24 (tangshan namedLandscape karstCave geologicalRemains historicalCarvings fossilSite otherEnumeratedSite : Bool) : Bool := tangshan && (namedLandscape || karstCave || geologicalRemains || historicalCarvings || fossilSite || otherEnumeratedSite)
theorem tangshanNamedHeritage24Positive : tangshanNamedHeritage24 true false false false false true false = true := rfl
example : tangshanNamedHeritage24 true false false false false true false = true := rfl
example : tangshanNamedHeritage24 false false false false false true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市汤山旅游资源保护条例».Extra24
