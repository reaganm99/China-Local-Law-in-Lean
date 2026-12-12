import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第十条（节选）　公民应当自觉遵守下列健康生活文明行为规范：（一）文明用餐，不酗酒、不劝酒、不浪费；（二）生活垃圾分类投放到指定的收集点或者收集容器内；（三）文明办理喜庆事宜，不铺张，不恶俗闹婚；（四）文明殡葬，绿色祭奠，不在公共区域吹奏丧事鼓乐、抛撒冥纸，不在指定区域以外焚烧祭品和衣物等，不将骨灰装棺土葬；（五）不参与封建迷信活动；（六）未成年人的父母或者其他监护人主动教育、引导未成年人遵守文明行为规范；（七）邻里之间发生矛盾、纠纷，不争吵谩骂，依法处理。
逐项履行核对
-/
def check_d81e3b84bb66_10 : Rule := ⟨.duty, "公民应当自觉遵守下列健康生活文明行为规范：", ["文明用餐，不酗酒、不劝酒、不浪费", "生活垃圾分类投放到指定的收集点或者收集容器内", "文明办理喜庆事宜，不铺张，不恶俗闹婚", "文明殡葬，绿色祭奠，不在公共区域吹奏丧事鼓乐、抛撒冥纸，不在指定区域以外焚烧祭品和衣物等，不将骨灰装棺土葬", "不参与封建迷信活动", "未成年人的父母或者其他监护人主动教育、引导未成年人遵守文明行为规范", "邻里之间发生矛盾、纠纷，不争吵谩骂，依法处理"]⟩
theorem rule_d81e3b84bb66_10 (e : Evidence) (k : Nat) (s : String) (h : check_d81e3b84bb66_10.items[k]? = some s) :
    (review check_d81e3b84bb66_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d81e3b84bb66_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d81e3b84bb66_10 e k s h, applicable check_d81e3b84bb66_10 e k s h⟩
example : probes check_d81e3b84bb66_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第十六条（节选）　公民应当自觉遵守下列旅游文明行为规范：（一）尊重当地文化传统、风俗习惯和宗教信仰；（二）在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范，不从事有损纪念英雄烈士、爱国主义教育的行为；（三）爱护文物古迹、风景名胜、旅游设施等，不刻划、涂画、张贴，不攀爬、触摸文物，拍照摄像遵守当地规定；（四）服从景区景点管理，不从事危及人身财产安全的行为；（五）出境旅游自觉维护国家荣誉，不从事有损国格、人格的行为。
逐项履行核对
-/
def check_d81e3b84bb66_16 : Rule := ⟨.duty, "公民应当自觉遵守下列旅游文明行为规范：", ["尊重当地文化传统、风俗习惯和宗教信仰", "在英雄烈士纪念设施、爱国主义教育基地等场所内瞻仰、祭扫、参观时，遵守祭扫制度和礼仪规范，不从事有损纪念英雄烈士、爱国主义教育的行为", "爱护文物古迹、风景名胜、旅游设施等，不刻划、涂画、张贴，不攀爬、触摸文物，拍照摄像遵守当地规定", "服从景区景点管理，不从事危及人身财产安全的行为", "出境旅游自觉维护国家荣誉，不从事有损国格、人格的行为"]⟩
theorem rule_d81e3b84bb66_16 (e : Evidence) (k : Nat) (s : String) (h : check_d81e3b84bb66_16.items[k]? = some s) :
    (review check_d81e3b84bb66_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_d81e3b84bb66_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_d81e3b84bb66_16 e k s h, applicable check_d81e3b84bb66_16 e k s h⟩
example : probes check_d81e3b84bb66_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
