import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第二十条（节选）　城市绿化养护管理责任人按照下列规定确定：（一）政府投资建设的城市绿化用地，在保修养护期内由建设单位负责；保修养护期届满后由城市绿化行政主管部门指定或者委托的单位负责；（二）单位土地使用权范围内的城市绿化用地，由该单位负责；（三）居住用地附属绿化用地，由业主或者其委托的物业服务人、其他单位、人员负责；（四）建设工程范围内保留的城市绿化用地，在建设期间由建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_b254d3e25eaa_20 : Rule :=
  ⟨"城市绿化养护管理责任人按照下列规定确定：", .candidate, ["政府投资建设的城市绿化用地，在保修养护期内由建设单位负责；保修养护期届满后由城市绿化行政主管部门指定或者委托的单位负责", "单位土地使用权范围内的城市绿化用地，由该单位负责", "居住用地附属绿化用地，由业主或者其委托的物业服务人、其他单位、人员负责", "建设工程范围内保留的城市绿化用地，在建设期间由建设单位负责"]⟩
theorem rule_b254d3e25eaa_20 (e : Evidence) :
    confirmed check_b254d3e25eaa_20 e = true ↔ e.sameCase = true ∧ e.common check_b254d3e25eaa_20.head = .yes ∧
      (∃ s ∈ check_b254d3e25eaa_20.items, matched check_b254d3e25eaa_20 e s = true) ∧
      (requiresAll check_b254d3e25eaa_20.mode = true → ∀ s ∈ check_b254d3e25eaa_20.items, accounted check_b254d3e25eaa_20 e s = true) :=
  confirmed_iff check_b254d3e25eaa_20 e
set_option maxRecDepth 4096 in
example : tests check_b254d3e25eaa_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第十六条（节选）　运输垃圾、渣土、砂石、土方、矿石、石灰、水泥、灰浆等散装、流体物料的车辆，应当采取下列防尘措施：（一）在城市建成区内的，采取密闭化运输；在城市建成区外的，采取密闭或者其他防止物料遗撒、泄漏的措施运输；（二）安装、使用卫星定位装置，保持正常运行；（三）按照公安机关交通管理部门规定的运输时间、路线行驶；（四）车辆冲洗干净后方可驶出装卸场所；（五）倾倒物料后，继续采取密闭或者其他防止物料遗撒、泄漏的措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_dda2eaa1bdba_16 : Rule :=
  ⟨"运输垃圾、渣土、砂石、土方、矿石、石灰、水泥、灰浆等散装、流体物料的车辆，应当采取下列防尘措施：", .duty, ["在城市建成区内的，采取密闭化运输；在城市建成区外的，采取密闭或者其他防止物料遗撒、泄漏的措施运输", "安装、使用卫星定位装置，保持正常运行", "按照公安机关交通管理部门规定的运输时间、路线行驶", "车辆冲洗干净后方可驶出装卸场所", "倾倒物料后，继续采取密闭或者其他防止物料遗撒、泄漏的措施"]⟩
theorem rule_dda2eaa1bdba_16 (e : Evidence) :
    confirmed check_dda2eaa1bdba_16 e = true ↔ e.sameCase = true ∧ e.common check_dda2eaa1bdba_16.head = .yes ∧
      (∃ s ∈ check_dda2eaa1bdba_16.items, matched check_dda2eaa1bdba_16 e s = true) ∧
      (requiresAll check_dda2eaa1bdba_16.mode = true → ∀ s ∈ check_dda2eaa1bdba_16.items, accounted check_dda2eaa1bdba_16 e s = true) :=
  confirmed_iff check_dda2eaa1bdba_16 e
set_option maxRecDepth 4096 in
example : tests check_dda2eaa1bdba_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
