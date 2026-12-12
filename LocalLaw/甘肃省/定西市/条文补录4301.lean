import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十二条（节选）　供热经营企业应当履行下列义务：（一）遵守国家、省、市有关规定及当地供热专项规划，依法经营；（二）按照安全生产法律法规和国家安全生产标准规范，建立安全生产责任、安全风险管控、安全隐患排查治理等制度，组织安全生产;（三）为热用户提供合格的产品和服务，并与热用户依法签订供用热力合同；（四）接受供热主管部门对供热产品和服务质量的监督检查；（五）对供热设施进行维护、维修和更新，保证设施完好、安全运行；（六）依法应当履行的其他义务。
逐项履行核对
-/
def check_f61ebcd47d51_12 : Rule := ⟨.duty, "供热经营企业应当履行下列义务：", ["遵守国家、省、市有关规定及当地供热专项规划，依法经营", "按照安全生产法律法规和国家安全生产标准规范，建立安全生产责任、安全风险管控、安全隐患排查治理等制度，组织安全生产", "为热用户提供合格的产品和服务，并与热用户依法签订供用热力合同", "接受供热主管部门对供热产品和服务质量的监督检查", "对供热设施进行维护、维修和更新，保证设施完好、安全运行", "依法应当履行的其他义务"]⟩
theorem rule_f61ebcd47d51_12 (e : Evidence) (k : Nat) (s : String) (h : check_f61ebcd47d51_12.items[k]? = some s) :
    (review check_f61ebcd47d51_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f61ebcd47d51_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_f61ebcd47d51_12 e k s h, applicable check_f61ebcd47d51_12 e k s h⟩
example : probes check_f61ebcd47d51_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第二十六条（节选）　任何人不得在物业管理区域内从事下列行为：（一）违法搭建建筑物、构筑物，违法安装设备，擅自占用地下空间；（二）变更楼房周围上下、外墙面、楼顶平台的构造、颜色、用途；（三）擅自改变公用房屋、绿地性质；（四）侵占、损坏楼道、电梯、道路、消防通道、公共通道等共有部位、共用设施设备；（五）擅自在室外悬挂、置放物品；（六）随意堆放杂物、倾倒垃圾、停放车辆；（七）妨害公共安全、公共卫生、公共安宁，损害公共设施；（八）随意踩踏、碾压绿地，砍伐、损毁树木；（九）其他影响他人生活、通行等行为。
逐项禁令核对
-/
def check_a5538cdc7801_26 : Rule := ⟨.prohibition, "任何人不得在物业管理区域内从事下列行为：", ["违法搭建建筑物、构筑物，违法安装设备，擅自占用地下空间", "变更楼房周围上下、外墙面、楼顶平台的构造、颜色、用途", "擅自改变公用房屋、绿地性质", "侵占、损坏楼道、电梯、道路、消防通道、公共通道等共有部位、共用设施设备", "擅自在室外悬挂、置放物品", "随意堆放杂物、倾倒垃圾、停放车辆", "妨害公共安全、公共卫生、公共安宁，损害公共设施", "随意踩踏、碾压绿地，砍伐、损毁树木", "其他影响他人生活、通行等行为"]⟩
theorem rule_a5538cdc7801_26 (e : Evidence) (k : Nat) (s : String) (h : check_a5538cdc7801_26.items[k]? = some s) :
    (review check_a5538cdc7801_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a5538cdc7801_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_a5538cdc7801_26 e k s h, applicable check_a5538cdc7801_26 e k s h⟩
example : probes check_a5538cdc7801_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
