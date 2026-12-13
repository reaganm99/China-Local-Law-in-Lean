import Std

/- 《巴中市烟花爆竹燃放管理条例》
巴中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少空气污染和噪声扰民，保障公共安全和人身安全、财产安全，根据《中华人民共和国生态环境法典》、《烟花爆竹安全管理条例》等法律法规，结合巴中市实际，制定本条例。
-/

/- 立法目的。立法目的涵盖减少污染、扰民和保障安全。 -/
def addressesStatutoryAimRule (airPollution noise publicSafety personalSafety propertySafety : Bool) : Bool := airPollution || noise || publicSafety || personalSafety || propertySafety

theorem addressesStatutoryAim : addressesStatutoryAimRule false true false false false = true := by decide
example : addressesStatutoryAimRule false true false false false = true := by decide
example : addressesStatutoryAimRule false false false false false = false := by decide

/- 原文
第十二条　任何单位和个人发现有违反本条例禁止行为的，有权向公安机关或者其他监督管理部门举报。有关部门接到举报后应当对相关举报及时查处，将查处结果答复举报人，并对举报人的信息予以保密。
-/

/- 举报处理。有关部门收到相关举报后履行查处、答复、保密义务。 -/
def properlyHandlesReportRule (received timely reply confidential : Bool) : Bool := received && timely && reply && confidential

theorem properlyHandlesReport : properlyHandlesReportRule true true true true = true := by decide
example : properlyHandlesReportRule true true true true = true := by decide
example : properlyHandlesReportRule true true true false = false := by decide

/- 原文
第十九条　本条例自2022年1月1日起施行。
-/

/- 说明：原文施行日期。用原文日期比较，不判断现行效力。 -/
def reachesStart (ymd : Nat) : Bool := decide (20220101 ≤ ymd)

theorem onStartDate : reachesStart 20220101 = true := by decide
example : reachesStart 20220101 = true := by decide
example : reachesStart 20211231 = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市烟花爆竹燃放管理条例»


/- 《巴中市烟花爆竹燃放管理条例》
巴中市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市烟花爆竹燃放管理条例».Extra5

/- 原文
第五条　除第四条规定的禁止区域外，还禁止在下列地点、场所和区域燃放烟花爆竹：
（一）文物保护单位、历史文化街区、历史建筑、古树名木的保护范围内，集中式饮用水水源一级保护区；
（二）车站、码头、机场等交通枢纽以及铁路线路安全保护区，广播电视、通讯线路安全保护区，军事设施保护区；
（三）易燃易爆物品生产、储存、经营场所，粮、棉、油等重要物资储存仓库，输油（气）管线、加（配）油（气）站、输变电设施安全保护区，污水处理厂、垃圾填埋场；
（四）地质公园、风景名胜区、自然保护地和重点林地、草地等防火区以及严禁被污染的湿地；
（五）医疗机构、养老机构、学校（幼儿园）、儿童福利院、商场（集贸市场）、文化娱乐体育场馆等；
（六）法律、法规规定禁止燃放烟花爆竹的其他地点、场所或者区域。
前款规定的禁止燃放烟花爆竹的地点、场所和区域，其所有权人、使用权人或者管理单位应当设置明显的禁止燃放烟花爆竹警示标识。
-/

/- 第二款。第一款所列禁放地点、场所或区域的所有权人、使用权人或者管理单位应设置明显禁放警示标识。 -/
inductive SiteRole5 where
  | owner | useRightHolder | manager | other

def mustPostWarning5 (listedSite : Bool) (role : SiteRole5) : Bool :=
  listedSite && (match role with
    | .owner | .useRightHolder | .manager => true
    | .other => false)

theorem listed_site_manager_must_post : mustPostWarning5 true .manager = true := rfl
example : mustPostWarning5 true .useRightHolder = true := rfl
example : mustPostWarning5 false .owner = false := rfl
example : mustPostWarning5 true .other = false := rfl

/- 原文
第六条　除第四条、第五条规定的禁止区域、地点和场所外，因举办重大活动等特殊情形的需要，市、县级人民政府可以设定特定区域、特定时间禁止燃放烟花爆竹，并向社会公布。
重污染天气预警期间，高考、中考期间，禁止在相关区域范围燃放烟花爆竹。有关部门、新闻媒体在重污染天气预警和高考、中考期间发布相关信息时，应当提示社会公众禁止燃放烟花爆竹。
-/

/- 第一款及第二款提示义务。既有禁放区以外，因特殊情形需要，市、县级人民政府可设定特定区域和时间的禁放规则，并向社会公布。有关部门和新闻媒体在法定期间发布相关信息时应向公众提示禁放。 -/
inductive DesignatingAuthority6 where
  | cityGovernment | countyGovernment | other

inductive InformationPublisher6 where
  | relevantDepartment | newsMedia | other

def mayDesignate6 (outsideExistingZones specialNeed areaSpecified timeSpecified : Bool)
    (authority : DesignatingAuthority6) : Bool :=
  outsideExistingZones && specialNeed && areaSpecified && timeSpecified &&
    (match authority with
     | .cityGovernment | .countyGovernment => true
     | .other => false)

def mustAnnounce6 (designationMade : Bool) (authority : DesignatingAuthority6) : Bool :=
  designationMade && (match authority with
    | .cityGovernment | .countyGovernment => true
    | .other => false)

def mustIncludeReminder6 (pollutionAlert entranceExam secondaryExam relatedRelease : Bool)
    (publisher : InformationPublisher6) : Bool :=
  (pollutionAlert || entranceExam || secondaryExam) && relatedRelease &&
    (match publisher with
     | .relevantDepartment | .newsMedia => true
     | .other => false)

theorem city_may_designate_and_must_announce :
    mayDesignate6 true true true true .cityGovernment = true ∧
    mustAnnounce6 true .cityGovernment = true ∧
    mustIncludeReminder6 false false true true .newsMedia = true :=
  ⟨rfl, rfl, rfl⟩
example : mayDesignate6 true true true true .countyGovernment = true := rfl
example : mayDesignate6 false true true true .countyGovernment = false := rfl
example : mustAnnounce6 false .cityGovernment = false := rfl
example : mustIncludeReminder6 true false false false .newsMedia = false := rfl

/- 原文
第七条　在禁止燃放烟花爆竹的区域、地点和场所，不得布设烟花爆竹零售网点，不得销售烟花爆竹。
-/

/- 全文。禁放区域、地点或场所内，禁止布设零售网点及销售烟花爆竹。 -/
inductive RetailActivity7 where
  | siteOutlet | sellFireworks | other

def prohibitedRetailActivity7 (prohibitedSite : Bool) (activity : RetailActivity7) : Bool :=
  prohibitedSite && (match activity with
    | .siteOutlet | .sellFireworks => true
    | .other => false)

theorem prohibited_site_bars_outlets_and_sales :
    prohibitedRetailActivity7 true .siteOutlet = true ∧
    prohibitedRetailActivity7 true .sellFireworks = true := ⟨rfl, rfl⟩
example : prohibitedRetailActivity7 true .sellFireworks = true := rfl
example : prohibitedRetailActivity7 false .sellFireworks = false := rfl
example : prohibitedRetailActivity7 true .other = false := rfl

end LocalLaw.«四川省».«巴中市».«巴中市烟花爆竹燃放管理条例».Extra5
