import Std

/- 《赣州市献血条例》
赣州市人民代表大会常务委员会 · 索引公布日 2025-09-28，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市献血条例»

/- 原文
第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，推动和规范献血工作，弘扬社会主义核心价值观和人道主义精神，根据《中华人民共和国献血法》、《江西省献血条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 献血工作立法目的。推动和规范献血工作均属于明示立法目的。 -/
def donationWorkPurposes (promotion regulation : Bool) : Bool :=
  promotion && regulation

theorem donationWorkPurposesRequiresPromotion (regulation : Bool) : donationWorkPurposes false regulation = false := rfl

example : donationWorkPurposes true true = true := rfl
example : donationWorkPurposes true false = false := rfl

/- 原文
第二条　本市行政区域内的献血和与献血相关的采血、供血、临床用血及其监督管理活动，适用本条例。
-/

/- 监督管理适用范围。在本市行政区域内开展的相关监督管理活动适用本条例。 -/
def oversightScope (inCity donationRelatedOversight : Bool) : Bool :=
  inCity && donationRelatedOversight

theorem oversightScopeRequiresInCity (donationRelatedOversight : Bool) : oversightScope false donationRelatedOversight = false := rfl

example : oversightScope true true = true := rfl
example : oversightScope false true = false := rfl

/- 原文
第五条　市、县（市、区）人民政府卫生健康主管部门负责监督管理本行政区域内的献血工作，履行下列职责：
（一）依法制定献血、采血、供血和医疗临床用血等有关管理制度；
（二）将献血点的设置纳入医疗卫生设施专项规划，并与国土空间详细规划相衔接；
（三）普及血液和献血科学知识，开展献血宣传工作；
（四）组织协调相关部门、红十字会、采供血机构以及健康教育与促进机构等单位开展献血工作；
（五）加强信息化建设和管理，实现血液管理信息互联互通；
（六）法律、法规规定的其他职责。
-/

/- 专项规划及衔接。卫生健康主管部门将献血点设置纳入医疗卫生设施专项规划，并与国土空间详细规划衔接。 -/
def healthFacilityPlanning (includedInSpecialPlan alignedWithDetailedPlan : Bool) : Bool :=
  includedInSpecialPlan && alignedWithDetailedPlan

theorem healthFacilityPlanningRequiresIncludedInSpecialPlan (alignedWithDetailedPlan : Bool) : healthFacilityPlanning false alignedWithDetailedPlan = false := rfl

example : healthFacilityPlanning true true = true := rfl
example : healthFacilityPlanning true false = false := rfl

/- 原文
第六条　下列部门按照各自职责做好献血相关工作：
（一）自然资源部门按照城乡统筹、方便献血的原则，综合交通、人流量等因素，将固定献血点建设纳入国土空间规划；
（二）公安机关交通管理部门负责为流动献血车在道路上临时停放提供便利，协助做好急救送血车、采血车执行紧急任务的安全保障和优先通行；
（三）城市管理部门负责协助、支持献血公益户外广告和固定献血点指示牌的设置，为户外献血活动以及献血场所提供必要的条件和便利；
（四）市场监督管理部门负责献血公益广告的监督管理工作，支持献血公益性宣传活动；
（五）教育部门负责指导学校开展献血科学知识教育，将血液和献血科学知识纳入中小学生健康（卫生）教育教学活动；
（六）财政、文化广电旅游、交通运输、医疗保障及其他有关部门应当按照各自职责，做好献血相关工作，落实本条例规定的优待措施。
红十字会应当依法参与、推动献血工作，协助政府及其有关部门开展献血宣传、教育、组织、表彰等工作，开展造血干细胞捐献相关工作。
工会、共青团、妇联等群团组织根据章程，引导、组织有关群体积极参与献血工作。
-/

/- 固定献血点的规划。自然资源部门应将固定献血点建设纳入国土空间规划，并综合交通和人流量等因素。 -/
def fixedSitePlanning (includedInSpatialPlan trafficConsidered footfallConsidered : Bool) : Bool :=
  includedInSpatialPlan && trafficConsidered && footfallConsidered

theorem fixedSitePlanningRequiresIncludedInSpatialPlan (trafficConsidered footfallConsidered : Bool) : fixedSitePlanning false trafficConsidered footfallConsidered = false := rfl

example : fixedSitePlanning true true true = true := rfl
example : fixedSitePlanning true false true = false := rfl

/- 原文
第十五条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，享受以下优待：
（一）免费游览政府投资主办的公园、风景名胜区；免费参观政府投资建设的博物馆、美术馆、科技馆、纪念馆等公共文化设施。
（二）免费乘坐城市公共交通工具。
（三）免交公立医疗机构普通门诊诊察费。
（四）享受医疗机构设立的绿色通道和提供的优先服务。
在本市获得前款规定奖项的个人，除享受前款规定的优待外，自获奖之日起一年内，还可以免费享受一次由本市居住地基层医疗卫生服务机构提供的基本公共卫生服务项目健康体检，并建立健康档案。
市、县（市、区）人民政府以及有关部门在推荐、评选道德模范、身边好人、优秀志愿者等活动中，对获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，应当予以优先考虑。
-/

/- 公共交通优待。在本省获得本条列明任一奖项的个人享受免费城市公共交通。 -/
def freePublicTransport (provincialAward listedAward : Bool) : Bool :=
  provincialAward && listedAward

theorem freePublicTransportRequiresProvincialAward (listedAward : Bool) : freePublicTransport false listedAward = false := rfl

example : freePublicTransport true true = true := rfl
example : freePublicTransport false true = false := rfl

/- 原文
第十六条　单位应当为献血者参加献血提供便利条件，并可以给予适当补贴、奖励。
城乡居民在本市当年度献血两次以上或者成功捐献造血干细胞的，其在本市参加下一年度城乡居民基本医疗保险时，个人实际缴费部分由参保地县（市、区）人民政府予以全额补助。
在本市当年度献血两次以上或者成功捐献造血干细胞的，享受下一年度本市行政区域内政府投资建设的公共停车场以及公立医院停车场停车当日首停四小时免费优待。
-/

/- 停车优待。符合当年度本市资格条件的个人，次年在本市列明停车场享受当日首停四小时免费。 -/
def initialParkingBenefit (localAnnualQualification nextYear eligibleLocalLot firstStayWithinFourHours : Bool) : Bool :=
  localAnnualQualification && nextYear && eligibleLocalLot && firstStayWithinFourHours

theorem initialParkingBenefitRequiresLocalAnnualQualification (nextYear eligibleLocalLot firstStayWithinFourHours : Bool) : initialParkingBenefit false nextYear eligibleLocalLot firstStayWithinFourHours = false := rfl

example : initialParkingBenefit true true true true = true := rfl
example : initialParkingBenefit true true true false = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市献血条例»
