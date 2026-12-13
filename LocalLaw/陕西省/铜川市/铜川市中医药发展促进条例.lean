import Std

/- 《铜川市中医药发展促进条例》
铜川市人民代表大会常务委员会 · 索引公布日 2026-01-22，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15
-/

namespace LocalLaw.«陕西省».«铜川市».«铜川市中医药发展促进条例»

/- 原文
第一条　为了促进中医药传承创新发展，弘扬药王孙思邈中医药文化，建设中医药强市，保护人民健康，根据《中华人民共和国中医药法》、《陕西省中医药条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。弘扬药王孙思邈中医药文化属于制定条例的目的。 -/
def isStatedPurpose (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2 || purpose == 3

theorem culturalPromotionIsPurpose : isStatedPurpose 1 = true := by decide

example : isStatedPurpose 1 = true := by decide
example : isStatedPurpose 4 = false := by decide

/- 原文
第七条　农业农村主管部门应当采取下列措施，促进中药材发展：
（一）制定中药材种植技术规范，优化中药材生产区域布局。支持在铜川自建、共建中药材生产示范园和种子种苗繁育、种植养殖基地。引导中医药企业与种植养殖经营主体协作；
（二）重点培育党参、黄芩、丹参、艾草、连翘、金银花、柴胡等道地药材。申请国家农产品地理标志、申报国家地理标志保护产品，注册地理标志商标，申报道地药材产品认证；
（三）会同林业、财政部门扶持中药材种植养殖产业发展，加大中药材种植养殖有关的农机购置补贴、特色作物种植养殖专项补贴等，推行中药材种植养殖业保险。
-/

/- 第二项地理标志事项。以事项编码区分地理标志申请、保护产品申报及商标注册，三项均列入主管部门的促进措施。 -/
def isGeographicalIndicationMeasure (task : Nat) : Bool :=
  task == 0 || task == 1 || task == 2

theorem trademarkRegistrationListed : isGeographicalIndicationMeasure 2 = true := by decide

example : isGeographicalIndicationMeasure 2 = true := by decide
example : isGeographicalIndicationMeasure 3 = false := by decide

/- 原文
第八条　市、县（区）人民政府及其有关部门应当采取下列措施，促进中医药产业发展：
（一）将中医药科学研究和技术创新纳入科技创新规划，支持中医药科研平台建设，对中医药科研项目立项、评审、奖励给予扶持。支持医疗机构、科研机构、学术机构、院校与企业合作，推动中医药产学研用一体化协同创新发展，促进科研成果转化；
（二）建立市级中医药研发中心和重点实验室。鼓励高等院校、科研机构、医疗机构、中药企业开展中药材、中药饮片、中成药的研发、生产和临床应用，开展中医医疗器械和中药制药设备研发；
（三）支持以中药材为原材料的食品饮品、保健品、化妆品、中兽药等新产品的研发、生产和市场推广，延伸中药产业链；
（四）鼓励建设标准化、集约化、规模化的现代中药材物流基地；
（五）加强中药资源循环利用研究，对医疗机构、中药工业等产生的非药用部位、废弃物、副产物等实现高值化利用，推进中药产业绿色发展。
-/

/- 第四项物流基地。市、县（区）人民政府及有关部门鼓励建设具有标准化、集约化、规模化特征的现代中药材物流基地。 -/
def isEncouragedLogisticsBase (modern standardized intensive scaled : Bool) : Bool :=
  modern && standardized && intensive && scaled

theorem qualifyingBaseEncouraged : isEncouragedLogisticsBase true true true true = true := by decide

example : isEncouragedLogisticsBase true true true true = true := by decide
example : isEncouragedLogisticsBase true true false true = false := by decide

end LocalLaw.«陕西省».«铜川市».«铜川市中医药发展促进条例»
