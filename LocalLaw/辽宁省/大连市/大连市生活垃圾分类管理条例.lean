import Std

/- 《大连市生活垃圾分类管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-10-19，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市生活垃圾分类管理条例»

/- 原文
第三十四条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）机关、团体、企事业单位以及其他组织等的办公和生产经营等场所，单位为管理责任人；
（二）住宅小区实行物业管理的，物业服务企业为管理责任人；未实行物业管理的，居民委员会为管理责任人；
（三）行政村所辖区域，村民委员会为管理责任人；
（四）道路、广场、公园、公共绿地等公共场所，管理部门或者管理部门委托的服务单位为管理责任人；机场、码头、车站以及旅游、文化、体育、娱乐、商业等公共场所，经营管理单位为管理责任人；
（五）建设工程的施工现场，施工单位为管理责任人。
依照前款第二项、第三项规定，管理责任人无法落实管理责任的，由其所在地乡镇人民政府、街道办事处履行管理责任人责任。
-/

/- 第一款第二项、第三项与第二款的责任承接。小区有物业时由物业服务企业负责，无物业时由居民委员会负责，行政村由村民委员会负责。前述主体无法落实管理责任时，由所在地乡镇人民政府或街道办事处履行 -/
inductive CommunitySite where
  | residential (hasPropertyManagement : Bool)
  | administrativeVillage

inductive WasteManager where
  | propertyServiceCompany
  | residentsCommittee
  | villagersCommittee
  | localTownshipOrSubdistrict
  deriving DecidableEq

def communityWasteManager (site : CommunitySite) (originalCanAct : Bool) : WasteManager :=
  if originalCanAct then
    match site with
    | .residential true => .propertyServiceCompany
    | .residential false => .residentsCommittee
    | .administrativeVillage => .villagersCommittee
  else
    .localTownshipOrSubdistrict

theorem localGovernmentTakesOverOnlyWhenOriginalCannotAct
    (site : CommunitySite) (originalCanAct : Bool) :
    communityWasteManager site originalCanAct = .localTownshipOrSubdistrict ↔
      originalCanAct = false := by
  cases site with
  | residential hasPropertyManagement =>
    cases hasPropertyManagement <;> cases originalCanAct <;> decide
  | administrativeVillage =>
    cases originalCanAct <;> decide

example : communityWasteManager (.residential true) false = .localTownshipOrSubdistrict := by decide
example : communityWasteManager (.residential true) true ≠ .localTownshipOrSubdistrict := by decide
example : communityWasteManager (.residential false) true = .residentsCommittee := by decide
example : communityWasteManager .administrativeVillage true = .villagersCommittee := by decide

/- 原文
第四十一条　生活垃圾收集、运输服务单位发现所收集的生活垃圾不符合分类标准的，应当要求予以改正；拒不改正的，有权拒绝接收，同时向所在地区（市）县人民政府生活垃圾分类管理主管部门报告，由其及时协调处理。
分类处置和资源化利用
-/

/- 发现分类不合标准及拒不改正时的处理程序。发现分类不合标准后应要求改正。对方拒不改正时有权拒收，同时向所在地区县级主管部门报告，由主管部门及时协调处理 -/
inductive SortingResponse where
  | noAction
  | requestCorrection
  | mayRejectAndMustReport
  deriving DecidableEq

def sortingResponse (foundNoncompliance requestedCorrection refusedCorrection : Bool) :
    SortingResponse :=
  match foundNoncompliance, requestedCorrection, refusedCorrection with
  | true, true, true => .mayRejectAndMustReport
  | true, false, _ => .requestCorrection
  | _, _, _ => .noAction

theorem refusalAndReportRequireUncorrectedViolation
    (foundNoncompliance requestedCorrection refusedCorrection : Bool) :
    sortingResponse foundNoncompliance requestedCorrection refusedCorrection =
      .mayRejectAndMustReport ↔
        foundNoncompliance = true ∧ requestedCorrection = true ∧ refusedCorrection = true := by
  cases foundNoncompliance <;> cases requestedCorrection <;> cases refusedCorrection <;> decide

example : sortingResponse true true true = .mayRejectAndMustReport := by decide
example : sortingResponse true false false = .requestCorrection := by decide
example : sortingResponse true true false ≠ .mayRejectAndMustReport := by decide
example : sortingResponse false true true ≠ .mayRejectAndMustReport := by decide


end LocalLaw.«辽宁省».«大连市».«大连市生活垃圾分类管理条例»


/- 《大连市生活垃圾分类管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-10-19，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市生活垃圾分类管理条例».Extra3

/- 原文
第三条　本市生活垃圾按照可回收物、厨余垃圾、有害垃圾、其他垃圾标准分类。
-/

/- 生活垃圾的法定分类。按条文明列的四类建立分类标准枚举。 -/
inductive WasteStandard where
  | recyclable | kitchen | hazardous | other
  deriving DecidableEq
def classificationStandards : List WasteStandard :=
  [.recyclable, .kitchen, .hazardous, .other]
theorem allFourStandardsListed (s : WasteStandard) :
    s ∈ classificationStandards := by
  cases s <;> decide
example : WasteStandard.kitchen ∈ classificationStandards := by decide
example : WasteStandard.hazardous ∉ classificationStandards.take 2 := by decide

end LocalLaw.«辽宁省».«大连市».«大连市生活垃圾分类管理条例».Extra3
