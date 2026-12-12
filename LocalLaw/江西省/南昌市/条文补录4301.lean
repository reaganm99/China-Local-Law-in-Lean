import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第十九条（节选）　农贸市场开办者享有下列权利：（一）按照核准的经营方式，在核准的经营范围内自主经营；（二）按照合同约定收取市场场地和设施设备租赁等费用；（三）法律、法规规定的其他权利。
逐项权利核对
-/
def check_738bdd90df0a_19 : Rule := ⟨.right, "农贸市场开办者享有下列权利：", ["按照核准的经营方式，在核准的经营范围内自主经营", "按照合同约定收取市场场地和设施设备租赁等费用", "法律、法规规定的其他权利"]⟩
theorem rule_738bdd90df0a_19 (e : Evidence) (k : Nat) (s : String) (h : check_738bdd90df0a_19.items[k]? = some s) :
    (review check_738bdd90df0a_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_738bdd90df0a_19 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_738bdd90df0a_19 e k s h, applicable check_738bdd90df0a_19 e k s h⟩
example : probes check_738bdd90df0a_19 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十四条（节选）　场内经营者享有下列权利：（一）要求农贸市场开办者提供水电、通风、公共卫生、公共安全等必要的经营条件；（二）向农贸市场开办者提出农贸市场服务管理方面的建议意见，并可以向有关部门报告；（三）法律、法规规定的其他权利。
逐项权利核对
-/
def check_738bdd90df0a_24 : Rule := ⟨.right, "场内经营者享有下列权利：", ["要求农贸市场开办者提供水电、通风、公共卫生、公共安全等必要的经营条件", "向农贸市场开办者提出农贸市场服务管理方面的建议意见，并可以向有关部门报告", "法律、法规规定的其他权利"]⟩
theorem rule_738bdd90df0a_24 (e : Evidence) (k : Nat) (s : String) (h : check_738bdd90df0a_24.items[k]? = some s) :
    (review check_738bdd90df0a_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_738bdd90df0a_24 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_738bdd90df0a_24 e k s h, applicable check_738bdd90df0a_24 e k s h⟩
example : probes check_738bdd90df0a_24 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第十二条（节选）　实施现场监察可以采取下列措施：（一）查阅、复印、抄录有关资料；（二）对有关产品、设备、资料、现场等进行录像、拍照；（三）询问有关人员；（四）要求被监察单位就监察事项所涉及的问题作出解释和说明；（五）对有关产品、设备、生产工艺进行现场检测、检查;（六）对被监察单位违反节能法律、法规、规章和标准的行为予以制止，并责令其纠正；（七）法律、法规和规章规定可以采取的其他措施。
逐项权限核对
-/
def check_91690f3dd64b_12 : Rule := ⟨.option, "实施现场监察可以采取下列措施：", ["查阅、复印、抄录有关资料", "对有关产品、设备、资料、现场等进行录像、拍照", "询问有关人员", "要求被监察单位就监察事项所涉及的问题作出解释和说明", "对有关产品、设备、生产工艺进行现场检测、检查", "对被监察单位违反节能法律、法规、规章和标准的行为予以制止，并责令其纠正", "法律、法规和规章规定可以采取的其他措施"]⟩
theorem rule_91690f3dd64b_12 (e : Evidence) (k : Nat) (s : String) (h : check_91690f3dd64b_12.items[k]? = some s) :
    (review check_91690f3dd64b_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_91690f3dd64b_12 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_91690f3dd64b_12 e k s h, applicable check_91690f3dd64b_12 e k s h⟩
example : probes check_91690f3dd64b_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十七条（节选）　燃气主管部门或者其他有关部门实施监督检查时，可以采取下列措施：（一）查阅、复制有关文件和资料；（二）要求被检查的单位和个人就有关问题作出说明；（三）进入现场检查。
逐项权限核对
-/
def check_dfc427545f59_47 : Rule := ⟨.option, "燃气主管部门或者其他有关部门实施监督检查时，可以采取下列措施：", ["查阅、复制有关文件和资料", "要求被检查的单位和个人就有关问题作出说明", "进入现场检查"]⟩
theorem rule_dfc427545f59_47 (e : Evidence) (k : Nat) (s : String) (h : check_dfc427545f59_47.items[k]? = some s) :
    (review check_dfc427545f59_47 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_dfc427545f59_47 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_dfc427545f59_47 e k s h, applicable check_dfc427545f59_47 e k s h⟩
example : probes check_dfc427545f59_47 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
