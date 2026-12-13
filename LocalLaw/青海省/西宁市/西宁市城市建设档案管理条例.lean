import Std

/- 《西宁市城市建设档案管理条例》
西宁市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fe940a3fbf
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市城市建设档案管理条例»

/- 原文
第九条　城建档案移交的范围：
（一）各类城市建设工程档案：
１、工业、民用建筑工程档案；
２、市政公用基础设施建设工程档案；
３、公共交通基础设施建设工程档案；
４、园林建设、风景名胜建设工程档案；
５、市容环境卫生设施建设工程档案；
６、城市防洪、抗震、人防工程档案；
７、军事工程档案资料中，除军事禁区和军事管理区以外的穿越市区的地下管线走向和有关隐蔽工程的位置图。
（二）城建专业管理部门所形成的业务管理和业务技术档案。
（三）有关城市规划、建设及其管理的方针、政策、法规、计划方面的文件、科学研究成果和城市历史、自然、经济等方面的基础资料。
-/

/- 民用工程档案、专业部门档案和基础资料的移交范围。列明的民用城建工程档案、城建专业管理部门形成的业务档案，以及有关城市建设管理的文件、研究成果和基础资料纳入移交范围。 -/
inductive CivilArchiveCategory where
  | industrialConstruction | civilBuilding | municipalUtilities | publicTransit
  | landscape | scenicArea | cityAppearance | sanitation | floodControl
  | earthquakeResistance | departmentAdministration | departmentTechnical
  | planningAndManagementDocuments | relatedResearch | localBackground | unclassified
  deriving DecidableEq

def civilArchiveTransferRequired : CivilArchiveCategory → Bool
  | .unclassified => false
  | _ => true

theorem classifiedCivilRecordsAreTransferred (category : CivilArchiveCategory) :
    civilArchiveTransferRequired category = true ↔ category ≠ .unclassified := by
  cases category <;> decide

example : civilArchiveTransferRequired .departmentTechnical = true := by decide
example : civilArchiveTransferRequired .unclassified = false := by decide

/- 原文
第二十七条　本条例自2001年11月1日施行。
- 6 -
- 7 -
-/

/- 施行日。条例自2001年11月1日起施行。以八位数表示有效公历日期并按年月日排序。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedCommencement (yyyymmdd : Nat) : Bool :=
  decide (20011101 ≤ yyyymmdd)

theorem commencementBoundary :
    reachedCommencement 20011101 = true ∧ reachedCommencement 20011031 = false := by decide

example : reachedCommencement 20011101 = true := by decide
example : reachedCommencement 20011031 = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市城市建设档案管理条例»
