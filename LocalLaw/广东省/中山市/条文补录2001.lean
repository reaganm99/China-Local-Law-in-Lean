import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十三条（节选）　公共停车场和专用停车场应当符合以下设置规范：（一）设置停车场标示牌；（二）使用混凝土、沥青或者砂石等进行地面硬底化处理，并保持坚实、平整；（三）设置交通标志，划定交通标线和泊位标线，对停车泊位实施编号管理；（四）在停车泊位内安装车轮定位器；（五）室内停车场应当配备通风、照明、排水、通讯、消防、安全监控等设施、设备，并保证其正常使用；（六）配建、加装电动汽车充电基础设施，并保证安全用电；（七）设置并标明残疾人专用的无障碍停车泊位以及配备无障碍设施；（八）法律、法规规定的其他规范。
清单义务适用
-/
def check_f0c272dc9683_13 : Rule := ⟨.duty, "公共停车场和专用停车场应当符合以下设置规范：", ["设置停车场标示牌", "使用混凝土、沥青或者砂石等进行地面硬底化处理，并保持坚实、平整", "设置交通标志，划定交通标线和泊位标线，对停车泊位实施编号管理", "在停车泊位内安装车轮定位器", "室内停车场应当配备通风、照明、排水、通讯、消防、安全监控等设施、设备，并保证其正常使用", "配建、加装电动汽车充电基础设施，并保证安全用电", "设置并标明残疾人专用的无障碍停车泊位以及配备无障碍设施", "法律、法规规定的其他规范"]⟩
theorem rule_f0c272dc9683_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_f0c272dc9683_13.items[k]? = some s) (a : eligible e s) :
    review check_f0c272dc9683_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f0c272dc9683_13 e k s h a
example : tests check_f0c272dc9683_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
