import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《珠海市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7
原文节选
第十三条（节选）　市、区人民政府应当会同中山市、相关镇人民政府推动前山河水运高质量发展，做好下列工作：（一）开展航道项目研究论证，推进纳入国家水运发展规划；（二）推动航道项目实施；（三）改善通航条件；（四）保护航道安全。
逐项履行核对
-/
def check_c3a431782db0_13 : Rule := ⟨.duty, "市、区人民政府应当会同中山市、相关镇人民政府推动前山河水运高质量发展，做好下列工作：", ["开展航道项目研究论证，推进纳入国家水运发展规划", "推动航道项目实施", "改善通航条件", "保护航道安全"]⟩
theorem rule_c3a431782db0_13 (e : Evidence) (k : Nat) (s : String) (h : check_c3a431782db0_13.items[k]? = some s) :
    (review check_c3a431782db0_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c3a431782db0_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c3a431782db0_13 e k s h, applicable check_c3a431782db0_13 e k s h⟩
example : probes check_c3a431782db0_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第十四条（节选）　市场开办者享有下列权利：（一）依法自主经营；（二）依法收取场地、设施租金和其他服务费用；（三）拒绝法律、法规规定以外的其他行政性收费和各种形式的摊派；（四）法律、法规赋予的其他权利。
逐项权利核对
-/
def check_301cf70e3713_14 : Rule := ⟨.right, "市场开办者享有下列权利：", ["依法自主经营", "依法收取场地、设施租金和其他服务费用", "拒绝法律、法规规定以外的其他行政性收费和各种形式的摊派", "法律、法规赋予的其他权利"]⟩
theorem rule_301cf70e3713_14 (e : Evidence) (k : Nat) (s : String) (h : check_301cf70e3713_14.items[k]? = some s) :
    (review check_301cf70e3713_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_301cf70e3713_14 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_301cf70e3713_14 e k s h, applicable check_301cf70e3713_14 e k s h⟩
example : probes check_301cf70e3713_14 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第十八条（节选）　学校应当将文明行为规范纳入学校法治和德育范围，建设文明校园，自觉遵守下列文明行为规范：（一）坚持立德树人，培养德智体美劳全面发展的人才；（二）弘扬中华优秀传统文化，开展学生礼仪礼节教育和心理健康教育，培育健康向上的校园文化；（三）加强法治宣传教育，防止校园欺凌，建设安全校园；（四）加强师德师风建设，规范教育教学行为，不得侮辱、体罚学生；（五）其他应当遵守的校园文明行为规范。
逐项履行核对
-/
def check_a7368e6db50d_18 : Rule := ⟨.duty, "学校应当将文明行为规范纳入学校法治和德育范围，建设文明校园，自觉遵守下列文明行为规范：", ["坚持立德树人，培养德智体美劳全面发展的人才", "弘扬中华优秀传统文化，开展学生礼仪礼节教育和心理健康教育，培育健康向上的校园文化", "加强法治宣传教育，防止校园欺凌，建设安全校园", "加强师德师风建设，规范教育教学行为，不得侮辱、体罚学生", "其他应当遵守的校园文明行为规范"]⟩
theorem rule_a7368e6db50d_18 (e : Evidence) (k : Nat) (s : String) (h : check_a7368e6db50d_18.items[k]? = some s) :
    (review check_a7368e6db50d_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a7368e6db50d_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_a7368e6db50d_18 e k s h, applicable check_a7368e6db50d_18 e k s h⟩
example : probes check_a7368e6db50d_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第十七条（节选）　相关行政主管部门应当及时向档案行政管理部门提供下列信息：（一）行政区划的变动；（二）机构的建立、变动或者撤销；（三）重点建设项目、重点科学技术研究和技术改造项目以及有关普查项目的立项和实施；（四）市、区及其有关部门主办的重大活动；（五）辖区内发生的重大事件和突发事件；（六）档案行政管理部门认为应当提供的其他信息。
逐项履行核对
-/
def check_fe9a5c343e04_17 : Rule := ⟨.duty, "相关行政主管部门应当及时向档案行政管理部门提供下列信息：", ["行政区划的变动", "机构的建立、变动或者撤销", "重点建设项目、重点科学技术研究和技术改造项目以及有关普查项目的立项和实施", "市、区及其有关部门主办的重大活动", "辖区内发生的重大事件和突发事件", "档案行政管理部门认为应当提供的其他信息"]⟩
theorem rule_fe9a5c343e04_17 (e : Evidence) (k : Nat) (s : String) (h : check_fe9a5c343e04_17.items[k]? = some s) :
    (review check_fe9a5c343e04_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fe9a5c343e04_17 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fe9a5c343e04_17 e k s h, applicable check_fe9a5c343e04_17 e k s h⟩
example : probes check_fe9a5c343e04_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
