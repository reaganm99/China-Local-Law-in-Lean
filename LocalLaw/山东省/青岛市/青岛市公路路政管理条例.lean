import Std

/- 《青岛市公路路政管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市公路路政管理条例»

/- 原文
第十五条　在公路上从事施工作业、公路养护作业时,应当在施工路段两端设置明显的施工、警告标志。
进行施工需要车辆绕行的,应当在绕行路口设置标志;不能绕行的,必须修建临时道路,保证车辆和行人通行。需要封闭公路的,应当经公路管理机构和公安机关批准。
-/

/- 施工作业绕行与封路。需绕行且可绕行时在路口设标志，不能绕行时修建临时道路并保障车辆与行人通行。 -/
def DetourCompliant (needsDetour canDetour marked temporary vehicles pedestrians : Bool) :
    Prop :=
  (needsDetour = true ∧ canDetour = true → marked = true) ∧
  (needsDetour = true ∧ canDetour = false →
    temporary = true ∧ vehicles = true ∧ pedestrians = true)

theorem temporary_road_required (marked temporary vehicles pedestrians : Bool)
    (h : DetourCompliant true false marked temporary vehicles pedestrians) :
    temporary = true ∧ vehicles = true ∧ pedestrians = true :=
  h.2 ⟨rfl, rfl⟩

example : DetourCompliant true true true false false false := by unfold DetourCompliant; decide
example : ¬ DetourCompliant true false true true true false := by unfold DetourCompliant; decide

/- 原文
第二十三条　在公路两侧进行开发建设需在建筑控制区内填土的
,填土标高应当低于公路路肩外缘标高,并应当设置独立排水系统、分隔墙带或者将水排入公路边沟。
-/

/- 建筑控制区内填土。路侧开发填土须低于路肩外缘，并满足三种排水或分隔方式之一。 -/
def FillCompliant (fill shoulder : Nat) (independent wall ditch : Bool) : Prop :=
  fill < shoulder ∧ (independent = true ∨ wall = true ∨ ditch = true)

theorem shoulder_height_excluded (height : Nat) (a b c : Bool) :
    ¬ FillCompliant height height a b c := fun h => Nat.lt_irrefl height h.1

example : FillCompliant 4 5 false false true := by unfold FillCompliant; decide
example : ¬ FillCompliant 4 5 false false false := by unfold FillCompliant; decide

/- 原文
第三十七条　违反本条例规定,对公路路产造成损害的,应当承担赔偿责任,赔偿标准按有关规定执行;无规定标准的,按照重置价赔偿损失。
-/

/- 路产损害赔偿计价。违法损坏路产时，有规定标准按规定标准计价，缺少标准以重置价计赔。 -/
def RoadDamages (violation damage : Bool) (standard : Option Nat) (replacement : Nat) :
    Option Nat :=
  if violation && damage then some (standard.getD replacement) else none

theorem replacement_without_standard (replacement : Nat) :
    RoadDamages true true none replacement = some replacement := rfl

example : RoadDamages true true (some 100) 300 = some 100 := rfl
example : RoadDamages true false none 300 ≠ some 300 := by decide

end LocalLaw.«山东省».«青岛市».«青岛市公路路政管理条例»


/- 《青岛市公路路政管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2010-11-25
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市公路路政管理条例».Extra9

/- 原文
第九条　在大中型公路桥梁周围二百米、小型公路桥梁周围一百米范围内禁止下列行为:
(一)采挖砂石、取土、开采地下水、爆破作业 ;
(二)倾倒废弃物,堆放或者倒运物资,停放船只等;
(三)其他危及公路、公路桥梁安全和畅通的活动。
-/

/- 公路桥梁法定保护范围内的禁令。在条列尺寸桥梁的保护范围内禁止危及桥梁安全畅通的活动 -/
def bridgeProtectionActivityBan (insideStatutoryBridgeProtectionArea listedForbiddenActivity jeopardizesSafePassage : Bool) : Bool :=
  insideStatutoryBridgeProtectionArea && (listedForbiddenActivity || jeopardizesSafePassage)

theorem bridgeProtectionActivityBanBoundary :
    bridgeProtectionActivityBan true true true = true ∧ bridgeProtectionActivityBan false true true = false := by decide

example : bridgeProtectionActivityBan true true true = true := by decide
example : bridgeProtectionActivityBan false true true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市公路路政管理条例».Extra9
