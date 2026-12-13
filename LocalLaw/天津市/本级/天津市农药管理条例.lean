import Std

/- 《天津市农药管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-12-14，施行日 2018-12-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
-/

namespace LocalLaw.«天津市».«本级».«天津市农药管理条例»

/- 原文
第一条　为加强农药监督管理，保证农药质量，保护生态环境，保障农产品质量和人畜安全，根据国家有关法律、法规规定，结合我市实际，制定本条例。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：监督管理、保证农药质量、保护生态环境、保障农产品质量和人畜安全。 -/
def article1Rule : String → Bool
  | "监督管理" => true
  | "保证农药质量" => true
  | "保护生态环境" => true
  | "保障农产品质量和人畜安全" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "保障农产品质量和人畜安全" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide

/- 原文
第二条　在本市行政区域内生产（含原药生产、制剂加工）、分装、经营、运输和使用农药的单位和个人，必须遵守本条例。
-/

/- 适用本条例。同时满足以下条件，按参数顺序：在本市行政区域、从事所列活动。 -/
def article2Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article2Boundary : article2Rule false true = false := by decide
example : article2Rule true true = true := by decide
example : article2Rule false true ≠ true := by decide

/- 原文
第四条　本市鼓励和支持开发、研制、生产及使用安全、高效、经济的农药，对研制、开发者的合法权益予以保护。
-/

/- 开发研制生产及使用获鼓励支持。同时满足以下条件，按参数顺序：安全、高效、经济。 -/
def article4Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article4Boundary : article4Rule false true true = false := by decide
example : article4Rule true true true = true := by decide
example : article4Rule false true true ≠ true := by decide

/- 原文
第七条　在本市生产、分装和进口农药必须依法取得农药临时登记证、农药登记证。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：生产、分装、进口。 -/
def article7Rule : String → Bool
  | "生产" => true
  | "分装" => true
  | "进口" => true
  | _ => false
theorem article7Boundary : article7Rule "其他未列事项" = false := by decide
example : article7Rule "进口" = true := by decide
example : article7Rule "其他未列事项" ≠ true := by decide

/- 原文
第八条　申请生产、进口农药登记，应当提供农药样品及下列资料：
（一）农药的产品化学资料；
（二）农药毒理学、药效试验报告；
（三）环境影响评价、残留试验报告；
（四）标签、标准等其他资料。
-/

/- 满足登记申请的样品和资料要求。同时满足以下条件，按参数顺序：农药样品、条文所列申请资料。 -/
def article8Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article8Boundary : article8Rule false true = false := by decide
example : article8Rule true true = true := by decide
example : article8Rule false true ≠ true := by decide

/- 原文
第九条　申请农药分装登记，应当提供分装授权书、农药登记证、产品质量标准、产品质量检测报告、标签等资料。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：分装授权书、农药登记证、产品质量标准、产品质量检测报告、标签。 -/
def article9Rule : String → Bool
  | "分装授权书" => true
  | "农药登记证" => true
  | "产品质量标准" => true
  | "产品质量检测报告" => true
  | "标签" => true
  | _ => false
theorem article9Boundary : article9Rule "其他未列事项" = false := by decide
example : article9Rule "标签" = true := by decide
example : article9Rule "其他未列事项" ≠ true := by decide

/- 原文
第二十一条　下列农药不得经营：
（一）未经登记的；
（二）未取得农药生产许可证或者生产批准证书的；
（三）未取得产品质量合格证书的；
（四）假冒、伪劣的；
（五）国家已撤销农药登记或明令禁止生产的；
（六）超过质量保证期限而未经鉴定的。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：未经登记、缺生产许可或批准证书、缺质量合格证书、假冒伪劣、登记撤销或明令禁产、超期未经鉴定。 -/
def article21Rule : String → Bool
  | "未经登记" => true
  | "缺生产许可或批准证书" => true
  | "缺质量合格证书" => true
  | "假冒伪劣" => true
  | "登记撤销或明令禁产" => true
  | "超期未经鉴定" => true
  | _ => false
theorem article21Boundary : article21Rule "其他未列事项" = false := by decide
example : article21Rule "超期未经鉴定" = true := by decide
example : article21Rule "其他未列事项" ≠ true := by decide

/- 原文
第二十四条　市农业行政主管部门可以根据国家有关规定，划定一定区域禁止销售某些限制使用的农药。
前款规定区域的划定，由市农业行政主管部门提出，报市人民政府批准并发布。
-/

/- 满足禁售区域的划定程序。同时满足以下条件，按参数顺序：市农业主管部门提出、市政府批准、发布。 -/
def article24Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article24Boundary : article24Rule false true true = false := by decide
example : article24Rule true true true = true := by decide
example : article24Rule false true true ≠ true := by decide

/- 原文
第二十六条　农业行政主管部门应当根据预防为主、综合防治的方针，加强对农药合理使用的指导，推广使用安全高效农药，开展技术培训，提高农药使用者科学施药技术水平；开展农药对农业生态环境影响的调查评估，减少和消除农药对农业生态环境的不利影响。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：合理使用指导、技术培训、农业生态环境影响调查评估。 -/
def article26Rule : String → Bool
  | "合理使用指导" => true
  | "技术培训" => true
  | "农业生态环境影响调查评估" => true
  | _ => false
theorem article26Boundary : article26Rule "其他未列事项" = false := by decide
example : article26Rule "农业生态环境影响调查评估" = true := by decide
example : article26Rule "其他未列事项" ≠ true := by decide

/- 原文
第二十七条　农药使用者应当严格执行农药使用安全间隔期或者休药期规定，按照标签标明的内容施用农药，不得随意扩大使用范围、加大施药剂量和改变使用方法。
-/

/- 满足间隔期和标签要求。同时满足以下条件，按参数顺序：遵守安全间隔期或休药期、遵守标签。 -/
def article27Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article27Boundary : article27Rule false true = false := by decide
example : article27Rule true true = true := by decide
example : article27Rule false true ≠ true := by decide

/- 原文
第二十九条　以下情况不得使用高毒、剧毒农药：
（一）蔬菜、瓜类、果树和中草药材等作物；
（二）园林绿化、花卉种植和一定区域内的森林病虫害防治；
（三）蝗虫等病虫害防治；
（四）苍蝇、蚊子、蟑螂等卫生害虫防治。
饲料中不得含有农药成份。
-/

/- 不得含有农药成份。同时满足以下条件，按参数顺序：属于饲料、含农药成份。 -/
def article29Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article29Boundary : article29Rule false true = false := by decide
example : article29Rule true true = true := by decide
example : article29Rule false true ≠ true := by decide

/- 原文
第三十条　市农业行政主管部门根据本市农业生态环境安全和农产品质量安全需要，报经国务院农业行政主管部门审查批准后，在一定区域内限制使用某些农药。
-/

/- 区域限制使用须经的行政审查。同时满足以下条件，按参数顺序：本地农业生态或农产品安全需要、国务院农业主管部门批准。 -/
def article30Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article30Boundary : article30Rule false true = false := by decide
example : article30Rule true true = true := by decide
example : article30Rule false true ≠ true := by decide

/- 原文
第三十一条　实施统一灭鼠应当使用国家规定的杀鼠剂，其组织者应在施药前将杀鼠剂样品送检，并经市农药监督管理机构检验合格后方可使用。
农药监督管理机构应当对销售的杀鼠剂产品进行抽检。
-/

/- 满足统一灭鼠的检验程序。同时满足以下条件，按参数顺序：施药前送样、市农药监督管理机构检验合格。 -/
def article31Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article31Boundary : article31Rule false true = false := by decide
example : article31Rule true true = true := by decide
example : article31Rule false true ≠ true := by decide

/- 原文
第三十五条　农药监督管理机构进行执法检查时，按照规定抽取样品和索取有关资料，有关单位和个人应当予以配合，不得隐瞒和拒绝。
农药监督管理人员对农药生产、经营单位提供的技术资料和所涉及的商业秘密，应当承担保密责任。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：生产经营单位提供的技术资料、涉及的商业秘密。 -/
def article35Rule : String → Bool
  | "生产经营单位提供的技术资料" => true
  | "涉及的商业秘密" => true
  | _ => false
theorem article35Boundary : article35Rule "其他未列事项" = false := by decide
example : article35Rule "涉及的商业秘密" = true := by decide
example : article35Rule "其他未列事项" ≠ true := by decide

/- 原文
第三十七条　运输农药的承运人，应当采取必要的安全防范措施，防止农药的洒落、污染。运输列入国家《危险货物品名表》的农药，承运人应当遵守国家有关危险化学品运输的管理规定。
-/

/- 承运人遵守危险化学品运输管理规定。同时满足以下条件，按参数顺序：承运农药、列入危险货物品名表。 -/
def article37Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article37Boundary : article37Rule false true = false := by decide
example : article37Rule true true = true := by decide
example : article37Rule false true ≠ true := by decide

/- 原文
第四十三条　违反本条例规定，经营与农药登记证、生产许可证或者农药生产批准证书及产品标准号等复印资料不相符农药的，由农药监督管理机构给予警告，责令限期改正，并可对销售的农药先行登记保存。
-/

/- 农药监督管理机构警告并责令限期改正。同时满足以下条件，按参数顺序：经营农药、与所列复印资料不符。 -/
def article43Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article43Boundary : article43Rule false true = false := by decide
example : article43Rule true true = true := by decide
example : article43Rule false true ≠ true := by decide

/- 原文
第四十五条　违反本条例规定，对超过质量保证期限的农药未经检验而销售的，由农药监督管理机构按照国家有关规定予以处罚。
-/

/- 农药监督管理机构按国家规定处罚。同时满足以下条件，按参数顺序：销售、超过质量保证期限、未经检验。 -/
def article45Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article45Boundary : article45Rule false true true = false := by decide
example : article45Rule true true true = true := by decide
example : article45Rule false true true ≠ true := by decide

/- 原文
第五十条　本条例所称农药包括：
（一）用于预防、消灭或者控制危害农业、林业的病、虫、草和其他有害生物以及有目的地调节植物、昆虫生长的化学合成或者来源于生物、其他天然物质的一种物质或者几种物质的混合物及其制剂；
（二）预防、消灭或者控制苍蝇、蚊子、蟑螂、鼠和其他有害生物的物质或者制剂；
（三）用于农业、林业产品防腐或者保鲜的化合物或者混合物；
（四）有害生物的商业化天敌生物；
（五）农药与肥料等物质的混合物。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：农林产品防腐保鲜化合物、农林产品防腐保鲜混合物、农药与肥料的混合物。 -/
def article50Rule : String → Bool
  | "农林产品防腐保鲜化合物" => true
  | "农林产品防腐保鲜混合物" => true
  | "农药与肥料的混合物" => true
  | _ => false
theorem article50Boundary : article50Rule "其他未列事项" = false := by decide
example : article50Rule "农药与肥料的混合物" = true := by decide
example : article50Rule "其他未列事项" ≠ true := by decide

/- 原文
第五十一条　对农药生产的管理，法律、法规另有规定的，从其规定。
农药生产许可证或者农药生产批准证书，按照国家有关规定办理。
-/

/- 适用另有规定。同时满足以下条件，按参数顺序：农药生产管理、法律法规另有规定。 -/
def article51Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article51Boundary : article51Rule false true = false := by decide
example : article51Rule true true = true := by decide
example : article51Rule false true ≠ true := by decide

/- 原文
第五十二条　本条例自2006年8月1日起施行。2001年天津市人民政府发布的《天津市农药管理办法》（2001年市政府令第39号）同时废止。
- 1 -
-/

/- 施行日。施行日为 20060801，定理核对其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article52Rule (date : Nat) : Bool := decide (20060801 ≤ date)
theorem article52Boundary : article52Rule 20060731 = false := by decide
example : article52Rule 20060801 = true := by decide
example : article52Rule 20060731 ≠ true := by decide

end LocalLaw.«天津市».«本级».«天津市农药管理条例»
