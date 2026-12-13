import Std

/- 《南宁市大王滩国家湿地公园保护条例》
南宁市人民代表大会常务委员会 · 索引公布日 2020-04-21，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市大王滩国家湿地公园保护条例»

/- 原文
第一条　为了加强大王滩国家湿地公园的保护和管理，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，根据有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。将湿地生态功能与生物多样性共同纳入维护目标。 -/
def wetlandMaintenanceGoals (ecology biodiversity : Bool) : Bool := ecology && biodiversity

theorem ecologyAloneInsufficient (ecology : Bool) : wetlandMaintenanceGoals ecology false = false := by cases ecology <;> rfl

example : wetlandMaintenanceGoals true true = true := by decide

example : wetlandMaintenanceGoals true false = false := by decide

/- 原文
第二条　在大王滩国家湿地公园（以下简称湿地公园）内从事湿地保护、管理和利用等活动，适用本条例。
湿地公园内饮用水水源保护和水库管理等活动，适用饮用水水源保护和水库管理等有关法律、法规的规定；有关法律、法规没有规定的，适用本条例的有关规定。
-/

/- 条例适用补充规则。公园内饮用水水源保护和水库管理事项，在相关法律法规无规定时适用本条例有关规定。 -/
def parkFallback (inPark specialMatter specialRule : Bool) : Bool := inPark && specialMatter && !specialRule

theorem specialRulePrecludesFallback (p m : Bool) : parkFallback p m true = false := by cases p <;> cases m <;> rfl

example : parkFallback true true false = true := by decide

example : parkFallback true true true = false := by decide

/- 原文
第三条　湿地公园北至良凤江国家森林公园连山管理区，西至新桥拦水坝东侧村道，南至双鱼梁桥，东至南防铁路六留铁路桥以东250米处，具体范围由经法定程序批准的湿地公园总体规划确定。
湿地公园保护范围见附图。
-/

/- 规划确定具体范围。以经过法定程序批准的湿地公园总体规划作为确定具体范围的依据。 -/
def planDeterminesBoundary (masterPlan lawfullyApproved : Bool) : Bool := masterPlan && lawfullyApproved

theorem unapprovedPlanInsufficient (p : Bool) : planDeterminesBoundary p false = false := by cases p <;> rfl

example : planDeterminesBoundary true true = true := by decide

example : planDeterminesBoundary true false = false := by decide

/- 原文
第八条　因湿地公园生态保护需要致使相关权利人的合法权益受到损失的，市人民政府、有关城区人民政府、经开区管委会应当给予补偿，对其生产、生活造成影响的，还应当做出妥善安排。
-/

/- 生态保护补偿及妥善安排。因生态保护致合法权益受损应予补偿，影响生产或生活还应妥善安排。 -/
def parkRemedies (protectionCausedLoss production life : Bool) : Bool × Bool := (protectionCausedLoss, protectionCausedLoss && (production || life))

theorem livelihoodImpactAddsArrangement (p : Bool) : parkRemedies true p true = (true, true) := by cases p <;> rfl

example : parkRemedies true true false = (true, true) := by decide

example : parkRemedies true false false = (true, false) := by decide

/- 原文
第三十一条　湿地公园实行车辆通行管制，驶入湿地公园的车辆应当服从管理机构管理，按照规定的线路行驶、在规定的区域停放。
-/

/- 入园车辆行驶和停车。入园车辆应按规定线路行驶，在规定区域停放。 -/
def parkVehicleRouteAndParking (route parking : Bool) : Bool := route && parking

theorem wrongParkingFailsTrafficRule (r : Bool) : parkVehicleRouteAndParking r false = false := by cases r <;> rfl

example : parkVehicleRouteAndParking true true = true := by decide

example : parkVehicleRouteAndParking true false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市大王滩国家湿地公园保护条例»
