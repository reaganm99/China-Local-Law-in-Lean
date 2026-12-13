import Std

/- 《延安市非物质文化遗产条例》
延安市人民代表大会常务委员会 · 索引公布日 2021-08-13，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
-/

namespace LocalLaw.«陕西省».«延安市».«延安市非物质文化遗产条例»

/- 原文
第四条　非物质文化遗产保护工作应当贯彻保护为主、抢救第一、合理利用、传承发展的方针，按照政府主导、社会参与、权责明确、突出重点、属地与分级管理相结合，取其精华、剔除糟粕，注重真实性、整体性和传承性的原则。
-/

/- 保护原则。保护工作兼顾真实性、整体性和传承性 -/
def observesHeritageQualities (authenticity integrity continuity : Bool) : Bool :=
  authenticity && integrity && continuity

theorem authenticityNecessary (integrity continuity : Bool) :
    observesHeritageQualities false integrity continuity = false := by rfl

example : observesHeritageQualities true true true = true := by decide
example : observesHeritageQualities true true false = false := by decide

/- 原文
第二十三条　市、县（市、区）文化主管部门根据需要采取下列措施，支持非物质文化遗产代表性传承人开展传承、传播活动：
提供必要的传习活动场所；
提供必要经费，资助传承人开展授徒、传艺、交流等活动；
指导、支持其开展非物质文化遗产记录、整理、建档、研究、出版、展览、展示、展演等活动；
（四）支持其参加学习、培训等活动；
（五）支持其参与社会公益性活动；
（六）支持其开展传承、传播等活动的其他措施。
-/

/- 对代表性传承人的支持。市、县级文化主管部门按需支持传承传播，建档和学习属于列举措施 -/
inductive CultureAuthority where
  | city | countyLevel | other

inductive HeritageSupport where
  | venue | funding | documentation | training | publicService | otherTransmission | unrelated

def heritageSupportApplies (authority : CultureAuthority) (needed representative : Bool)
    (measure : HeritageSupport) : Bool :=
  needed && representative && (match authority with
    | .city | .countyLevel => true
    | .other => false) && (match measure with
    | .unrelated => false
    | _ => true)

theorem countyMaySupportArchiving :
    heritageSupportApplies .countyLevel true true .documentation = true := by decide

example : heritageSupportApplies .city true true .training = true := by decide
example : heritageSupportApplies .city false true .venue = false := by decide

/- 原文
第三十四条　鼓励非物质文化遗产代表性传承人、生产单位、保护单位和其他社会力量，在有效保护的基础上，采取下列方式合理开发利用：
开展传统技艺的应用推广和产品设计研发工作，促进非物质文化遗产技术研究和成果转化；
（二）建立工坊、传习所、新型创业基地等场所，为非物质文化遗产传播提供平台；
（三）通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，开发具有地方特色的传统文化产品和服务；
（四）开展非物质文化遗产原始文献、典籍、资料的整理、翻译、出版，开展以弘扬优秀非物质文化遗产为主题的文化艺术创作；
（五）开展非物质文化遗产代表性项目对外合作与交流。
-/

/- 合理开发利用。有效保护是鼓励有关主体采用条内列举方式进行合理开发利用的前提 -/
inductive HeritageDevelopment where
  | craftResearch | platform | marketMechanism | publicationOrArt | externalExchange | other

def listedHeritageDevelopment (effectivelyProtected : Bool) (method : HeritageDevelopment) :
    Bool :=
  effectivelyProtected && (match method with
    | .other => false
    | _ => true)

theorem effectiveProtectionRequired (method : HeritageDevelopment) :
    listedHeritageDevelopment false method = false := by rfl

example : listedHeritageDevelopment true .marketMechanism = true := by decide
example : listedHeritageDevelopment false .externalExchange = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市非物质文化遗产条例»
