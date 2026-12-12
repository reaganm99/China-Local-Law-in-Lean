import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二十六条（节选）　供热经营企业不得有下列行为：（一）擅自转让、出租供热经营项目;（二）擅自将运行的主要供热设施变卖;（三）擅自停业、歇业、弃管;（四）擅自推迟供热、提前停热、中途停热;（五）擅自转让、移交、接管供热设施、供热区域；（六）法律、法规禁止的其他行为。
逐项禁令核对
-/
def check_2e87e7ba3a0c_26 : Rule := ⟨.prohibition, "供热经营企业不得有下列行为：", ["擅自转让、出租供热经营项目", "擅自将运行的主要供热设施变卖", "擅自停业、歇业、弃管", "擅自推迟供热、提前停热、中途停热", "擅自转让、移交、接管供热设施、供热区域", "法律、法规禁止的其他行为"]⟩
theorem rule_2e87e7ba3a0c_26 (e : Evidence) (k : Nat) (s : String) (h : check_2e87e7ba3a0c_26.items[k]? = some s) :
    (review check_2e87e7ba3a0c_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2e87e7ba3a0c_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_2e87e7ba3a0c_26 e k s h, applicable check_2e87e7ba3a0c_26 e k s h⟩
example : probes check_2e87e7ba3a0c_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第十五条（节选）　在住宅楼和含住宅的综合楼内禁止任何单位和个人实施下列损害房屋结构安全的行为：（一）拆改承重墙、梁、柱、楼板、基础或者剪力墙等结构构件；（二）扩大房屋承重墙上原有的门、窗尺寸，拆除连接阳台的砖、混凝土墙体；（三）违反原设计将房间或者阳台改为卫生间、厨房；（四）违反原设计将房屋改为游泳池、浴池；（五）降低室内地面。
逐项禁令核对
-/
def check_2b4bde82e44b_15 : Rule := ⟨.prohibition, "在住宅楼和含住宅的综合楼内禁止任何单位和个人实施下列损害房屋结构安全的行为：", ["拆改承重墙、梁、柱、楼板、基础或者剪力墙等结构构件", "扩大房屋承重墙上原有的门、窗尺寸，拆除连接阳台的砖、混凝土墙体", "违反原设计将房间或者阳台改为卫生间、厨房", "违反原设计将房屋改为游泳池、浴池", "降低室内地面"]⟩
theorem rule_2b4bde82e44b_15 (e : Evidence) (k : Nat) (s : String) (h : check_2b4bde82e44b_15.items[k]? = some s) :
    (review check_2b4bde82e44b_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2b4bde82e44b_15 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_2b4bde82e44b_15 e k s h, applicable check_2b4bde82e44b_15 e k s h⟩
example : probes check_2b4bde82e44b_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第四十四条（节选）　旅游者享有下列权利：（一）了解旅游服务的内容、规格、费用等真实情况，要求旅游经营者履行旅游合同；（二）自主选择旅游经营者及服务方式，自主选择旅游商品或者服务，自主决定接受或者不接受约定外的任何服务；（三）获得人身、财产安全保障；（四）合法权益受到侵害时获得赔偿；（五）法律、法规规定的和旅游合同中约定的其他权利。
逐项权利核对
-/
def check_ef06595ad1cd_44 : Rule := ⟨.right, "旅游者享有下列权利：", ["了解旅游服务的内容、规格、费用等真实情况，要求旅游经营者履行旅游合同", "自主选择旅游经营者及服务方式，自主选择旅游商品或者服务，自主决定接受或者不接受约定外的任何服务", "获得人身、财产安全保障", "合法权益受到侵害时获得赔偿", "法律、法规规定的和旅游合同中约定的其他权利"]⟩
theorem rule_ef06595ad1cd_44 (e : Evidence) (k : Nat) (s : String) (h : check_ef06595ad1cd_44.items[k]? = some s) :
    (review check_ef06595ad1cd_44 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ef06595ad1cd_44 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_ef06595ad1cd_44 e k s h, applicable check_ef06595ad1cd_44 e k s h⟩
example : probes check_ef06595ad1cd_44 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第二十三条（节选）　公民应当爱护公共卫生环境，遵守下列公共卫生和文明行为规范：（一）不随地吐痰、便溺；（二）不乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等；（三）不乱倒垃圾、污水、粪便，乱弃动物尸体；（四）不在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；（五）不抛撒、焚烧冥币等祭祀用品；（六）不在楼道乱堆乱放杂物，不在楼道、室外墙体、电线杆、停车站等公共设施和其他建筑物上粘贴、书写、绘制影响市容环境卫生的各种广告；（七）非禁止吸烟场所吸烟合理避开他人；（八）用餐倡导分餐制，使用公筷公勺取餐；（九）按照国家和省有关规定禁止食用陆生野生动物；（十）不损坏公共卫生设施；（十一）不实施其他有碍公共卫生和不文明的行为。
逐项履行核对
-/
def check_331f7a43daa4_23 : Rule := ⟨.duty, "公民应当爱护公共卫生环境，遵守下列公共卫生和文明行为规范：", ["不随地吐痰、便溺", "不乱丢瓜果皮核、烟蒂、纸屑、口香糖、饮料瓶、包装袋等", "不乱倒垃圾、污水、粪便，乱弃动物尸体", "不在露天场所或者垃圾收集容器内焚烧树叶、垃圾或者其他废弃物", "不抛撒、焚烧冥币等祭祀用品", "不在楼道乱堆乱放杂物，不在楼道、室外墙体、电线杆、停车站等公共设施和其他建筑物上粘贴、书写、绘制影响市容环境卫生的各种广告", "非禁止吸烟场所吸烟合理避开他人", "用餐倡导分餐制，使用公筷公勺取餐", "按照国家和省有关规定禁止食用陆生野生动物", "不损坏公共卫生设施", "不实施其他有碍公共卫生和不文明的行为"]⟩
theorem rule_331f7a43daa4_23 (e : Evidence) (k : Nat) (s : String) (h : check_331f7a43daa4_23.items[k]? = some s) :
    (review check_331f7a43daa4_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_331f7a43daa4_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_331f7a43daa4_23 e k s h, applicable check_331f7a43daa4_23 e k s h⟩
example : probes check_331f7a43daa4_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement
