import Std

/- 《辽宁省大气污染防治条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-04-21，施行日 2022-04-21
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省大气污染防治条例»

/- 原文
第三十一条　市、县人民政府应当采取下列措施加强民用散煤污染治理：
（一）推广使用洁净型煤、优质煤炭，限制销售、使用高灰分、高硫分散煤；
（二）推广使用民用清洁燃烧炉具，淘汰低效直燃式高污染炉具；
（三）推广使用太阳能、风能、电能、燃气、沼气、地热能等清洁能源；
（四）加强农作物秸秆、沼气等生物质能综合利用，推进农村清洁能源的替代和开发利用；
（五）推广使用新型外墙保温节能材料，推进既有建筑节能改造和老旧供热管网改造。
-/

/- 市县政府的民用散煤治理，第（一）、（二）、（五）项。检查优质燃料推广与高灰分高硫分散煤的销售和使用限制、炉具更新、围护与供热设施改造。 -/
def selectedCoalMeasures
    (promoteCleanCoal restrictSales restrictUse promoteCleanStoves retirePollutingStoves
      promoteInsulation retrofitBuildings retrofitHeatingNetwork : Bool) : Prop :=
  promoteCleanCoal = true ∧ restrictSales = true ∧ restrictUse = true ∧
    promoteCleanStoves = true ∧ retirePollutingStoves = true ∧
    promoteInsulation = true ∧ retrofitBuildings = true ∧ retrofitHeatingNetwork = true

theorem selectedCoalMeasuresIncludeFurnaceAndNetwork
    {coal sales use promote retire insulation buildings network : Bool}
    (h : selectedCoalMeasures coal sales use promote retire insulation buildings network) :
    promote = true ∧ retire = true ∧ network = true :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

example : selectedCoalMeasures true true true true true true true true := by
  unfold selectedCoalMeasures
  decide
example : ¬ selectedCoalMeasures true true true true false true true true := by
  unfold selectedCoalMeasures
  decide

/- 原文
第四十九条　省人民政府应当根据实际情况，划定禁烧区域和时段，禁止露天焚烧秸秆、落叶等产生烟尘污染的物质，并向社会公布。
市、县人民政府可以根据实际情况，确定禁止或者限制燃放烟花爆竹的时段、区域和种类，减少烟花爆竹燃放产生的大气污染物。
-/

/- 第一款，省政府露天焚烧禁令和公开义务。按实际情况划定禁烧区域和时段，对产生烟尘污染物质规定禁烧，并向社会公布。 -/
def provincialBurningBan (basedOnConditions area time ban publication : Bool) : Prop :=
  basedOnConditions = true ∧ area = true ∧ time = true ∧ ban = true ∧ publication = true

theorem unpublishedBurningBanFails {conditions area time ban : Bool} :
    ¬ provincialBurningBan conditions area time ban false :=
  fun h => Bool.noConfusion h.2.2.2.2

example : provincialBurningBan true true true true true := by
  unfold provincialBurningBan
  decide
example : ¬ provincialBurningBan true true true true false := by
  unfold provincialBurningBan
  decide
example : ¬ provincialBurningBan true true false true true := by
  unfold provincialBurningBan
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省大气污染防治条例»
