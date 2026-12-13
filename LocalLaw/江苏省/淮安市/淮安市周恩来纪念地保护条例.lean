import Std

/- 《淮安市周恩来纪念地保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-10-13
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市周恩来纪念地保护条例»

/- 原文
第七条　纪念地的保护区域分为保护范围、建设控制地带和风貌协调区。
市人民政府应当将纪念地保护范围、建设控制地带、风貌协调区作为城市总体规划的强制性内容。
-/

/- 城市总体规划的强制性内容。市人民政府应将纪念地保护范围、建设控制地带和风貌协调区作为城市总体规划的强制性内容。 -/
def includesMandatoryAreas (protectionArea constructionControlBelt landscapeCoordinationArea : Bool) : Bool :=
  protectionArea && constructionControlBelt && landscapeCoordinationArea

theorem mandatoryPlanRequiresCoordinationArea (protectionArea constructionControlBelt : Bool) :
    includesMandatoryAreas protectionArea constructionControlBelt false = false := by
  simp [includesMandatoryAreas]

example : includesMandatoryAreas true true true = true := by decide
example : includesMandatoryAreas true true false = false := by decide

/- 原文
第二十六条　佩戴、张贴、悬挂周恩来肖像或者开展纪念周恩来的活动应当庄重，利用周恩来形象开发文化创意产品应当合法、得体。
-/

/- 以周恩来形象开发文化创意产品。开发文化创意产品时，使用周恩来形象应当同时合法、得体。 -/
def culturalProductUseComplies (lawful appropriate : Bool) : Bool :=
  lawful && appropriate

theorem lawfulnessDoesNotSatisfyProductRuleWithoutDecorum (lawful : Bool) :
    culturalProductUseComplies lawful false = false := by
  simp [culturalProductUseComplies]

example : culturalProductUseComplies true true = true := by decide
example : culturalProductUseComplies true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市周恩来纪念地保护条例»


/- 《淮安市周恩来纪念地保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2025-10-13
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市周恩来纪念地保护条例».Extra8

/- 原文
第八条　周恩来故居保护范围依法确定为：东至文渠河西岸，西至楚州博物馆东墙，南至镇淮楼西路，北至勺湖幼儿园南墙。
建设控制地带依法确定为：东至龙窝巷，西至西长街，南至镇淮楼西路，北至小人堂巷。
风貌协调区确定为：东至韩信南路，西至西长街，南至文渠河，北至西门大街。
-/

/- 故居三区的四向法定边界。按保护范围、建设控制地带及风貌协调区分别核对东、西、南、北边界。 -/
inductive ResidenceZone where
  | protectedArea | constructionControl | landscapeCoordination
structure ResidenceLimits where
  east : String
  west : String
  south : String
  north : String
def residenceLimits : ResidenceZone → ResidenceLimits
  | .protectedArea => ⟨"文渠河西岸", "楚州博物馆东墙", "镇淮楼西路", "勺湖幼儿园南墙"⟩
  | .constructionControl => ⟨"龙窝巷", "西长街", "镇淮楼西路", "小人堂巷"⟩
  | .landscapeCoordination => ⟨"韩信南路", "西长街", "文渠河", "西门大街"⟩
theorem residenceSharesSouthernBoundary :
    (residenceLimits .protectedArea).south = (residenceLimits .constructionControl).south := rfl
example : (residenceLimits .landscapeCoordination).west = "西长街" := rfl
example : (residenceLimits .protectedArea).east ≠ "龙窝巷" := by decide

/- 原文
第九条　周恩来童年读书旧址保护范围依法确定为：西至院落围墙，北、东至围墙外六米，南至漕运路。
建设控制地带依法确定为：西距保护范围线六十米，北距保护范围线六十米，东至勤政路，南至里运河。
风貌协调区确定为：东至利苑路，西至清河路，南至里运河，北至公园路。
-/

/- 童年读书旧址三区法定边界。区分围墙或道路等具名边界、围墙外六米的保护范围边界及距保护范围线六十米的建设控制边界。 -/
inductive SchoolZone where
  | protectedArea | constructionControl | landscapeCoordination
inductive SchoolEdge where
  | landmark (name : String)
  | outsideWall (meters : Nat)
  | fromProtectionLine (meters : Nat)
  deriving DecidableEq
structure SchoolLimits where
  east : SchoolEdge
  west : SchoolEdge
  south : SchoolEdge
  north : SchoolEdge
def schoolLimits : SchoolZone → SchoolLimits
  | .protectedArea => ⟨.outsideWall 6, .landmark "院落围墙", .landmark "漕运路", .outsideWall 6⟩
  | .constructionControl =>
    ⟨.landmark "勤政路", .fromProtectionLine 60, .landmark "里运河", .fromProtectionLine 60⟩
  | .landscapeCoordination => ⟨.landmark "利苑路", .landmark "清河路", .landmark "里运河", .landmark "公园路"⟩
theorem schoolSiteEastNorthWallOffsets :
    (schoolLimits .protectedArea).east = .outsideWall 6 ∧
    (schoolLimits .protectedArea).north = .outsideWall 6 := ⟨rfl, rfl⟩
example : (schoolLimits .constructionControl).west = .fromProtectionLine 60 := rfl
example : (schoolLimits .constructionControl).north ≠ .outsideWall 60 := by decide

/- 原文
第十条　周恩来纪念馆保护范围确定为：纪念馆本体围墙内（含水域）。
建设控制地带确定为：东至楚州大道，西至北门大街，南至永怀西路，北至长安路。
风貌协调区确定为：东至楚州大道，西、南至文渠河，北至莲花东路。
-/

/- 纪念馆保护范围及两类外围地带的边界。保护范围按纪念馆本体围墙以内认定且包括其中水域，两类外围地带分别以法定地标限定。 -/
inductive MemorialSurface where
  | land | water
def memorialProtected (insideMainWall : Bool) (_ : MemorialSurface) : Bool :=
  insideMainWall
inductive MemorialOuterZone where
  | constructionControl | landscapeCoordination
structure MemorialLimits where
  east : String
  west : String
  south : String
  north : String
def memorialOuterLimits : MemorialOuterZone → MemorialLimits
  | .constructionControl => ⟨"楚州大道", "北门大街", "永怀西路", "长安路"⟩
  | .landscapeCoordination => ⟨"楚州大道", "文渠河", "文渠河", "莲花东路"⟩
theorem waterInsideMemorialWallProtected :
    memorialProtected true .water = true := rfl
example : (memorialOuterLimits .landscapeCoordination).west = "文渠河" := rfl
example : memorialProtected false .water = false := rfl

end LocalLaw.«江苏省».«淮安市».«淮安市周恩来纪念地保护条例».Extra8
