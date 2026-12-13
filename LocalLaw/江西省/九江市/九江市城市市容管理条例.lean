import Std

/- 《九江市城市市容管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2017-12-07，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市市容管理条例»

/- 原文
第十九条　大型户外广告应当按批准的时间、地点、形式、规格设置，到期后设置人应当拆除。
大型户外广告设施逾期不发布内容的，由广告的经营者登设公益广告，登设公益广告的费用由经营者承担。
-/

/- 大型户外广告设施逾期未发布内容。逾期未发布内容时，广告经营者登设公益广告并承担费用。 -/
def publicAdRequired (overdue published : Bool) : Bool :=
  overdue && !published

theorem operatorPublishesAndFundsPublicAd (overdue published : Bool)
    (late : overdue = true) (empty : published = false) :
    publicAdRequired overdue published = true := by
  simp [publicAdRequired, late, empty]

example : publicAdRequired true false = true := by decide
example : publicAdRequired true true = false := by decide

/- 原文
第二十七条　城市主次干道两侧建筑物前需要设置分界设施的，应当选用通透、美观的栅栏、绿篱、花坛、草坪等，出现损毁、污染的，应当及时修复、清理。闲置用地、预留地或者其他待建用地，其临街一侧应当设置临时围挡。
城市主次干道两侧已设的实体围墙应当予以改造，因安全、保密等特定需要的除外。
-/

/- 城市主次干道两侧已设实体围墙改造。已设实体围墙应改造，因安全、保密等特定需要的除外。 -/
def wallAlterationRequired (arterialFront existingSolidWall specialNeed : Bool) : Bool :=
  arterialFront && existingSolidWall && !specialNeed

theorem existingWallWithoutExceptionNeedsAlteration
    (arterialFront existingSolidWall specialNeed : Bool)
    (front : arterialFront = true) (wall : existingSolidWall = true)
    (ordinary : specialNeed = false) :
    wallAlterationRequired arterialFront existingSolidWall specialNeed = true := by
  simp [wallAlterationRequired, front, wall, ordinary]

example : wallAlterationRequired true true false = true := by decide
example : wallAlterationRequired true true true = false := by decide

end LocalLaw.«江西省».«九江市».«九江市城市市容管理条例»
