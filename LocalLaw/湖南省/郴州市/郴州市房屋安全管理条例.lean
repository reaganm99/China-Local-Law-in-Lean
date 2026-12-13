import Std

/- 《郴州市房屋安全管理条例》
郴州市人民代表大会常务委员会 · 索引公布日 2017-10-17，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市房屋安全管理条例»

/- 原文
第二条　本市行政区域内国有土地上合法建造并投入使用房屋的安全管理适用本条例。
房屋消防安全，电梯、供水、供电、供气、防雷等专业设施设备的安全管理，违法建筑的处置，按照有关法律、法规的规定执行。
法律、法规对军队、宗教团体、文物保护单位的房屋安全管理另有规定的，从其规定。
-/

/- 一般房屋安全管理的适用范围。本市国有土地上合法建造并投入使用的房屋纳入一般范围，另有专门规定时按其规定。 -/
def coverage2 (withinCity stateLand legallyBuilt inUse : Bool) : Bool :=
  withinCity && stateLand && legallyBuilt && inUse

theorem coverage_requires_use (city land legal : Bool) : coverage2 city land legal false = false := by
  simp [coverage2]

example : coverage2 true true true true = true := by decide
example : coverage2 true true false true = false := by decide

/- 原文
第二十三条　因建设工程施工可能导致建筑物被破坏的下列情形之一的，建设单位应当在施工前委托房屋安全鉴定单位进行安全鉴定：
（一）进行隧道和桩基、深基坑、采矿、爆破等工程施工，可能造成周边房屋损坏的；
（二）深基坑工程项目周边四倍基坑开挖深度范围内的一般建筑物以及八倍基坑深度范围内的文物建筑和其他重要建筑；
（三）人防工程等地下工程施工距离施工边缘四倍埋深范围内的房屋。
经鉴定后，建设工程施工影响周边房屋安全的，施工单位应当采取安全措施，消除隐患。施工后造成周边房屋损坏的，施工单位应当立即停止施工，予以修复并依法赔偿。
-/

/- 建设单位施工前的鉴定委托。存在条文明列的可能破坏建筑物情形时，建设单位应当在施工前委托房屋安全鉴定单位。 -/
def assessment23 (listedCase beforeWork qualifiedAssessor : Bool) : Bool :=
  !listedCase || (beforeWork && qualifiedAssessor)

theorem assessment_must_precede_work (qualified : Bool) : assessment23 true false qualified = false := by
  simp [assessment23]

example : assessment23 true true true = true := by decide
example : assessment23 true false true = false := by decide

/- 原文
第五十一条　房产主管部门和其他有关行政主管部门、乡、镇人民政府、街道办事处及其工作人员违反本条例规定，有下列情形之一的，由所在单位或者其他有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）未及时查处危害房屋安全违法行为的；
（二）未督促房屋安全责任人对危险房屋及时治理的；
（三）在监督检查中发现重大隐患不及时处理造成重大事故的；
（四）其他滥用职权、玩忽职守、徇私舞弊等违法行为的。
-/

/- 责令改正的主体。有关部门、政府、街道办事处及工作人员有列举违法情形的，由所在单位或者其他有权机关责令改正。 -/
def correction51 (listedBreach employingUnit otherCompetentAuthority : Bool) : Bool :=
  listedBreach && (employingUnit || otherCompetentAuthority)

theorem correction_allows_other_authority (employer : Bool) : correction51 true employer true = true := by
  cases employer <;> decide

example : correction51 true false true = true := by decide
example : correction51 true false false = false := by decide

/- 原文
第五十二条　本条例中下列用语的含义：
（一）住宅室内装饰装修，是指城市住宅竣工验收合格后，业主或者住宅使用人对住宅室内进行装饰装修的建筑活动；
（二）危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋；
（三）承重结构，是指直接将本身自重与各种外加作用力系统地传递给基础地基的主要结构构件和其连接接点，包括承重墙体、立杆、框架柱、支墩、楼板、梁、屋架、悬索等；
（四）建筑幕墙，是指采用金属型材、金属连接材、粘结材料、特种玻璃、金属板材及天然石板材等材料构成的玻璃幕墙、金属板幕墙、石材幕墙及组合幕墙；
（五）既有建筑幕墙，是指各类已竣工验收交付使用的建筑幕墙；
（六）房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定；
（七）异产毗连房屋，是指结构相连或具有共有、共用设备和附属建筑，而为不同所有人所共有的房屋。
-/

/- 既有建筑幕墙术语。已竣工验收交付使用的建筑幕墙属于既有建筑幕墙。 -/
def existing52 (curtainWall accepted deliveredForUse : Bool) : Bool :=
  curtainWall && accepted && deliveredForUse

theorem existing_requires_handover (wall accepted : Bool) : existing52 wall accepted false = false := by
  simp [existing52]

example : existing52 true true true = true := by decide
example : existing52 true true false = false := by decide

/- 原文
第五十四条　本条例经湖南省人民代表大会常务委员会批准后，由郴州市人民代表大会常务委员会公布，自2018年1月1日起施行。
PAGE
1
-/

/- 施行日。条例经省人大常委会批准后由市人大常委会公布，条文明定自2018年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencement54 (yyyymmdd : Nat) : Bool :=
  decide (20180101 ≤ yyyymmdd)

theorem commencement_boundary : commencement54 20180101 = true ∧ commencement54 20171231 = false := by
  decide

example : commencement54 20180101 = true := by decide
example : commencement54 20171231 = false := by decide

end LocalLaw.«湖南省».«郴州市».«郴州市房屋安全管理条例»
