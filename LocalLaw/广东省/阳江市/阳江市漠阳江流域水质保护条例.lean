import Std

/- 《阳江市漠阳江流域水质保护条例》
阳江市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-12-30
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市漠阳江流域水质保护条例»

/- 原文
第四条　漠阳江流域内各级人民政府承担属地管理责任，实行流域管理和区域行政管理相结合的管理体制。全面实行市、县、镇、村四级河（湖）长制，各级河（湖）长是所辖河湖保护的直接责任人，负责组织领导所辖河湖的管理和保护工作。
县级以上人民政府生态环境主管部门对本行政区域内漠阳江流域水质保护工作实行统一监督管理。
县级以上人民政府水、林业、农业农村、卫生健康、自然资源、财政、市场监管、发展改革、经济和信息化、住房和城乡建设、交通、城市管理、海洋渔业、海事、港务、公安等主管部门在各自职责范围内，做好漠阳江流域水质保护工作。
-/

/- 生态环境主管部门的统一监督管理。县级以上政府生态环境主管部门对本行政区域内漠阳江流域水质保护实行统一监督管理。 -/
def unifiedWaterSupervisionApplies (atLeastCounty environmentDepartment inLocalBasin : Bool) :
    Bool :=
  atLeastCounty && environmentDepartment && inLocalBasin

theorem unified_supervision_requires_environment_authority (level localBasin : Bool) :
    unifiedWaterSupervisionApplies level false localBasin = false := by
  cases level <;> cases localBasin <;> decide

example : unifiedWaterSupervisionApplies true true true = true := by decide
example : unifiedWaterSupervisionApplies true true false = false := by decide

/- 原文
第二十四条　畜禽养殖场、养殖小区应当实施雨污分流，将污水纳入集中处理的污水管网系统，配套建设污染防治设施和综合利用设施，并保证正常运转。畜禽养殖场、养殖小区应当对养殖废弃物进行无害化处理，排放污染物不得超过国家和省规定的畜禽养殖业污染排放标准。
畜禽养殖场、养殖小区或村（居）民从事畜禽养殖活动，应当对粪便、废水等养殖废弃物进行无害化处理或者综合利用。对染疫畜禽尸体和病害畜禽养殖废弃物的处理应当按照有关法律、法规和部门规章的规定，进行深埋、化制、焚烧等无害化处理。 
-/

/- 首款养殖场和养殖小区设施义务。养殖场与养殖小区均须雨污分流、接入集中处理污水管网，并配套建设、正常运行污染防治和综合利用设施。 -/
def farmFacilitiesComply (farm farmingZone separated connected control reuse operating : Bool) :
    Bool :=
  !(farm || farmingZone) || (separated && connected && control && reuse && operating)

theorem facilities_must_operate (farmingZone : Bool) :
    farmFacilitiesComply true farmingZone true true true true false = false := by
  cases farmingZone <;> decide

example : farmFacilitiesComply false true true true true true true = true := by decide
example : farmFacilitiesComply false true true false true true true = false := by decide

/- 原文
第二十五条　漠阳江流域内推广无公害水产养殖、生态养殖、循环水养殖等，减少水产养殖业污染。
禁止在水产养殖中使用以下渔药：
（一）高毒、高残留或具有致癌、致畸、致突变等毒性的渔药；
（二）对水域环境有严重破坏而又难以修复的渔药；
（三）其他法律法规禁用的渔药。
-/

/- 第一款流域内推广养殖方式。流域内推广无公害水产养殖、生态养殖、循环水养殖等，本模型仅列明文列举三类。 -/
def listedAquaculturePromotionApplies (inBasin nonPolluting ecological recirculating : Bool) :
    Bool :=
  inBasin && (nonPolluting || ecological || recirculating)

theorem recirculation_outside_basin :
    listedAquaculturePromotionApplies false false false true = false := by decide

example : listedAquaculturePromotionApplies true false false true = true := by decide
example : listedAquaculturePromotionApplies true false false false = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市漠阳江流域水质保护条例»


/- 《阳江市漠阳江流域水质保护条例》
阳江市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-12-30
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
-/

namespace LocalLaw.«广东省».«阳江市».«阳江市漠阳江流域水质保护条例».Extra17

/- 原文
第十七条　漠阳江流域内禁止利用渗井、渗坑、裂隙和溶洞排放或者倾倒、输送、存贮含有毒有害污染物的废水、含病原体的污水和其他废弃物，禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮上述物质。
-/

/- 仅其他废弃物的流域内禁令。在流域内使用前句所列设施排放、倾倒、输送或者存贮其他废弃物，或者利用缺乏防渗漏措施的沟渠、坑塘等输送或者存贮其他废弃物，适用本条禁令 -/
inductive WasteAction where
  | discharge | dump | transport | store

def otherWasteProhibited (inBasin usesListedFacility usesUnprotectedChannelOrPond : Bool)
    (action : WasteAction) : Bool :=
  inBasin &&
    (usesListedFacility ||
      (usesUnprotectedChannelOrPond &&
        match action with
        | .transport | .store => true
        | .discharge | .dump => false))

theorem storageInUnprotectedFacilityProhibited (listed : Bool) :
    otherWasteProhibited true listed true .store = true := by
  cases listed <;> decide

example : otherWasteProhibited true true false .dump = true := by decide
example : otherWasteProhibited true false true .dump = false := by decide
example : otherWasteProhibited false true true .store = false := by decide

end LocalLaw.«广东省».«阳江市».«阳江市漠阳江流域水质保护条例».Extra17
