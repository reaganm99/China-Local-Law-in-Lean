import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第十六条（节选）　市、城区人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：（一）给予适当的资金支持；（二）在不改变独立建设公共停车场的用地性质、不减少停车位的前提下，配建一定比例的附属商业设施；（三）新建项目同步建设地下公共停车场和已建项目扩建地下公共停车场的，地下公共停车场的面积不计入容积率，不计收地价款；（四）利用存量建设用地建设公共停车场，涉及划拨建设用地使用权出让、出租或者转让的，在原土地用途符合规划相关标准的前提下，可以不改变土地用途，允许补缴土地出让金、租金，办理协议出让或者出租手续；（五）其他法律、法规规定的方式。
逐项权限核对
-/
def check_e272a4ac54cd_16 : Rule := ⟨.option, "市、城区人民政府可以采用下列方式支持和鼓励社会力量投资建设公共停车场：", ["给予适当的资金支持", "在不改变独立建设公共停车场的用地性质、不减少停车位的前提下，配建一定比例的附属商业设施", "新建项目同步建设地下公共停车场和已建项目扩建地下公共停车场的，地下公共停车场的面积不计入容积率，不计收地价款", "利用存量建设用地建设公共停车场，涉及划拨建设用地使用权出让、出租或者转让的，在原土地用途符合规划相关标准的前提下，可以不改变土地用途，允许补缴土地出让金、租金，办理协议出让或者出租手续", "其他法律、法规规定的方式"]⟩
theorem rule_e272a4ac54cd_16 (e : Evidence) (k : Nat) (s : String) (h : check_e272a4ac54cd_16.items[k]? = some s) :
    (review check_e272a4ac54cd_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e272a4ac54cd_16 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_e272a4ac54cd_16 e k s h, applicable check_e272a4ac54cd_16 e k s h⟩
example : probes check_e272a4ac54cd_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十一条（节选）　高层住宅建筑的业主、使用人履行下列消防安全义务：（一）严格遵守电器安全使用规定，不得超负荷用电，不得使用不合格电器产品以及与线路负荷不相匹配的保险或者漏电保护装置；（二）严格遵守燃气安全使用规定；（三）保持疏散通道、安全出口、消防车通道畅通，不得封堵、占用消防车登高操作场地、避难层、避难间或者改变其使用功能；（四）及时整改火灾隐患，并依法或者按照约定承担整改资金；（五）其他依法应当履行或者按照约定履行的义务。
逐项分工核对
-/
def check_414f7201db68_11 : Rule := ⟨.responsibility, "高层住宅建筑的业主、使用人履行下列消防安全义务：", ["严格遵守电器安全使用规定，不得超负荷用电，不得使用不合格电器产品以及与线路负荷不相匹配的保险或者漏电保护装置", "严格遵守燃气安全使用规定", "保持疏散通道、安全出口、消防车通道畅通，不得封堵、占用消防车登高操作场地、避难层、避难间或者改变其使用功能", "及时整改火灾隐患，并依法或者按照约定承担整改资金", "其他依法应当履行或者按照约定履行的义务"]⟩
theorem rule_414f7201db68_11 (e : Evidence) (k : Nat) (s : String) (h : check_414f7201db68_11.items[k]? = some s) :
    (review check_414f7201db68_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_414f7201db68_11 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_414f7201db68_11 e k s h, applicable check_414f7201db68_11 e k s h⟩
example : probes check_414f7201db68_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement
