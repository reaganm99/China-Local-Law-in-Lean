import Std

/- 《呼和浩特市大黑河郊野公园生态保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大黑河郊野公园生态保护条例»

/- 原文
第十七条　市和土默特左旗、玉泉区、赛罕区人民政府林业草原、生态环境、水务、农牧等部门，应当对大黑河郊野公园生态保护区域内的动物、植物、水环境等实施动态监测，定期开展林草地防火以及病虫害防治工作，评价生态环境适宜性，并制定保护措施。
-/

/- 主管部门在生态保护区域内的保护职责。动态监测、定期防火及病虫害防治、适宜性评价和制定保护措施均须落实 -/
def Article17DutiesMet
    (monitoring firePrevention pestControl assessment protectionMeasures : Bool) : Prop :=
  monitoring = true ∧ firePrevention = true ∧ pestControl = true ∧
    assessment = true ∧ protectionMeasures = true

theorem suitabilityAssessmentRequired {monitoring firePrevention pestControl assessment measures : Bool}
    (h : Article17DutiesMet monitoring firePrevention pestControl assessment measures) :
    assessment = true :=
  h.2.2.2.1

example : Article17DutiesMet true true true true true := by
  unfold Article17DutiesMet
  decide

example : ¬ Article17DutiesMet true true true false true := by
  unfold Article17DutiesMet
  decide

/- 原文
第二十三条　大黑河郊野公园生态保护区域内经营服务网点设置应当统一规划、合理布局，与景观和环境相协调，严格控制经营服务网点数量，禁止设立各类私人会所会馆等场所。
-/

/- 生态保护区域内经营服务网点的设置。统一规划和合理布局须同时符合景观环境协调、数量严格控制及禁止私人会所会馆的要求 -/
def Article23OutletAllowed
    (unifiedPlanning reasonableLayout landscapeFit environmentFit controlledCount privateClub : Bool) : Prop :=
  unifiedPlanning = true ∧ reasonableLayout = true ∧ landscapeFit = true ∧
    environmentFit = true ∧ controlledCount = true ∧ privateClub = false

theorem privateClubExcluded {planning layout landscape environment count : Bool} :
    ¬ Article23OutletAllowed planning layout landscape environment count true := by
  intro h
  have impossible : true = false := h.2.2.2.2.2
  cases impossible

example : Article23OutletAllowed true true true true true false := by
  unfold Article23OutletAllowed
  decide

example : ¬ Article23OutletAllowed true true true false true false := by
  unfold Article23OutletAllowed
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大黑河郊野公园生态保护条例»


/- 《呼和浩特市大黑河郊野公园生态保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大黑河郊野公园生态保护条例».Extra3

/- 原文
第三条　大黑河郊野公园边界范围东至大黑河与四环路交叉处，西至省道103线，南至南四环，北至南三环，具体四至范围由大黑河郊野公园总体规划确定。
-/

/- 四至与规划。东至大黑河与四环路交叉处，西至省道103线，南至南四环，北至南三环，具体四至由总体规划确定。 -/
inductive ParkDirection where
  | east | west | south | north

def parkBoundaryLandmark : ParkDirection → String
  | .east => "大黑河与四环路交叉处"
  | .west => "省道103线"
  | .south => "南四环"
  | .north => "南三环"

def specificBoundarySource : String := "大黑河郊野公园总体规划"

theorem article3SetsBoundaryLandmarks :
    parkBoundaryLandmark .east = "大黑河与四环路交叉处" ∧
    parkBoundaryLandmark .west = "省道103线" ∧
    parkBoundaryLandmark .south = "南四环" ∧
    parkBoundaryLandmark .north = "南三环" ∧
    specificBoundarySource = "大黑河郊野公园总体规划" := by decide

example : parkBoundaryLandmark .west = "省道103线" := rfl
example : parkBoundaryLandmark .north ≠ "南四环" := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市大黑河郊野公园生态保护条例».Extra3
