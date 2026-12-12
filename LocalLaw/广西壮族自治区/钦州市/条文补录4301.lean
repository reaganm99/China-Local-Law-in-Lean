import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第二十六条（节选）　禁止任何单位和个人进行下列损坏传统建筑的行为：（一）拆卸传统建筑构件；（二）在传统建筑上刻划、涂污；（三）其他影响传统格局和传统风貌的行为。
逐项禁令核对
-/
def check_7e4f1afb9755_26 : Rule := ⟨.prohibition, "禁止任何单位和个人进行下列损坏传统建筑的行为：", ["拆卸传统建筑构件", "在传统建筑上刻划、涂污", "其他影响传统格局和传统风貌的行为"]⟩
theorem rule_7e4f1afb9755_26 (e : Evidence) (k : Nat) (s : String) (h : check_7e4f1afb9755_26.items[k]? = some s) :
    (review check_7e4f1afb9755_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7e4f1afb9755_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_7e4f1afb9755_26 e k s h, applicable check_7e4f1afb9755_26 e k s h⟩
example : probes check_7e4f1afb9755_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二十一条（节选）　任何单位和个人不得擅自在海滩实施下列行为：（一）摆卖、兜售、悬挂物品；（二）堆放物料或者其他物品；（三）其他影响海滩容貌的行为。
逐项禁令核对
-/
def check_b837ab368e97_21 : Rule := ⟨.prohibition, "任何单位和个人不得擅自在海滩实施下列行为：", ["摆卖、兜售、悬挂物品", "堆放物料或者其他物品", "其他影响海滩容貌的行为"]⟩
theorem rule_b837ab368e97_21 (e : Evidence) (k : Nat) (s : String) (h : check_b837ab368e97_21.items[k]? = some s) :
    (review check_b837ab368e97_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b837ab368e97_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b837ab368e97_21 e k s h, applicable check_b837ab368e97_21 e k s h⟩
example : probes check_b837ab368e97_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二十九条（节选）　禁止下列影响城市环境卫生的行为：（一）随地吐痰、便溺；（二）乱扔口香糖残渣、瓜果皮核、纸屑、一次性餐具、塑料袋、食品包装物和烟头等废弃物；（三）乱倒生活垃圾、污水，乱扔动物尸体；（四）从建（构）筑物或者车辆上向外泼撒液体、抛掷废弃物；（五）在城市道路、绿地、广场、垃圾收集器内焚烧树叶、垃圾或者其他废弃物；（六）向道路、下水道、花坛、绿化带、雨水管道、窨井等扫入或者倾倒生活垃圾；（七）在道路两旁遗留清掏下水道产生的污泥，维修、更换供电、通讯等设施产生的废弃物；（八）在街道上屠宰禽畜，加工肉类、水产品等；（九）在城市公共景观水系进行影响城市环境卫生的冲洗行为;（十）其他影响城市环境卫生的行为。
逐项禁令核对
-/
def check_b837ab368e97_29 : Rule := ⟨.prohibition, "禁止下列影响城市环境卫生的行为：", ["随地吐痰、便溺", "乱扔口香糖残渣、瓜果皮核、纸屑、一次性餐具、塑料袋、食品包装物和烟头等废弃物", "乱倒生活垃圾、污水，乱扔动物尸体", "从建（构）筑物或者车辆上向外泼撒液体、抛掷废弃物", "在城市道路、绿地、广场、垃圾收集器内焚烧树叶、垃圾或者其他废弃物", "向道路、下水道、花坛、绿化带、雨水管道、窨井等扫入或者倾倒生活垃圾", "在道路两旁遗留清掏下水道产生的污泥，维修、更换供电、通讯等设施产生的废弃物", "在街道上屠宰禽畜，加工肉类、水产品等", "在城市公共景观水系进行影响城市环境卫生的冲洗行为", "其他影响城市环境卫生的行为"]⟩
theorem rule_b837ab368e97_29 (e : Evidence) (k : Nat) (s : String) (h : check_b837ab368e97_29.items[k]? = some s) :
    (review check_b837ab368e97_29 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b837ab368e97_29 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b837ab368e97_29 e k s h, applicable check_b837ab368e97_29 e k s h⟩
example : probes check_b837ab368e97_29 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十八条（节选）　市、县（区）人民政府应当在饮用水水源一级、二级、准保护区，备用饮用水水源保护区，农村饮用水水源保护范围和饮用水水源调水工程管理范围内，采取下列治理措施：（一）全面调查污染源，建立污染源风险档案名录，并根据各类污染源的排放状况，明确饮用水水源污染防治重点；（二）加强农村饮水工程升级改造、联通并网，提高农村集中供水率、水质达标率、供水保障率；（三）推行生活垃圾分类收集、集中转运处置，实现垃圾减量化、资源化、无害化处理，不具备生活垃圾分类收集、集中转运处置条件的，选择适当方式对生活垃圾就地进行无害化处理；（四）加强农村生活污水处理设施的建设和管理，确保生活污水达标排放。
逐项履行核对
-/
def check_6f5d7de4f754_18 : Rule := ⟨.duty, "市、县（区）人民政府应当在饮用水水源一级、二级、准保护区，备用饮用水水源保护区，农村饮用水水源保护范围和饮用水水源调水工程管理范围内，采取下列治理措施：", ["全面调查污染源，建立污染源风险档案名录，并根据各类污染源的排放状况，明确饮用水水源污染防治重点", "加强农村饮水工程升级改造、联通并网，提高农村集中供水率、水质达标率、供水保障率", "推行生活垃圾分类收集、集中转运处置，实现垃圾减量化、资源化、无害化处理，不具备生活垃圾分类收集、集中转运处置条件的，选择适当方式对生活垃圾就地进行无害化处理", "加强农村生活污水处理设施的建设和管理，确保生活污水达标排放"]⟩
theorem rule_6f5d7de4f754_18 (e : Evidence) (k : Nat) (s : String) (h : check_6f5d7de4f754_18.items[k]? = some s) :
    (review check_6f5d7de4f754_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_6f5d7de4f754_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_6f5d7de4f754_18 e k s h, applicable check_6f5d7de4f754_18 e k s h⟩
example : probes check_6f5d7de4f754_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
