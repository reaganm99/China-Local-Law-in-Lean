import Std

/- 《吴忠市红色文化遗址保护条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市红色文化遗址保护条例»

/- 原文
第三条　本条例所称的红色文化遗址是指在中国共产党领导下反映新民主主义革命以来的重要历史活动场所及其纪念设施。主要包括：
（一）具有纪念意义、教育意义或者史料价值的红色文化史迹、实物和代表性建筑等；
（二）重大战役、战斗发生地；
（三）陕甘宁边区红色政权建设旧址及其设施；
（四）红色文化纪念碑、纪念馆、纪念园等。
-/

/- 红色文化遗址中具价值的史迹、实物和代表性建筑。符合上位历史背景时，列举的史迹、实物和代表性建筑具备纪念、教育或史料价值之一即可进入第一项。 -/
def historicObjectsCovered (historicContext listedObject commemorative educational archival : Bool) : Bool :=
  historicContext && listedObject && (commemorative || educational || archival)

theorem education_value_can_qualify_listed_object : historicObjectsCovered true true false true false = true := by decide

example : historicObjectsCovered true true false false true = true := by decide
example : historicObjectsCovered true true false false false = false := by decide

/- 原文
第二十七条　在红色文化遗址及其保护范围内不得从事下列行为：
（一）在红色文化遗址及其附属设施上刻画、涂抹或者张贴广告；
（二）污损、损坏或者擅自移动、拆除保护标志；
（三）排放污染物，倾倒、焚烧垃圾或者其它废弃物；
（四）擅自改变红色文化遗址用途；
（五）为烈士以外的其他人修建纪念设施或者坟墓；
（六）采石、采矿、爆破、毁林、开荒、挖掘、取土、射击、狩猎、圈养及其他危害、破坏红色文化遗址安全和环境的行为。
-/

/- 遗址标识及用途保护。在遗址及其保护范围内，不得擅自改变遗址用途，也不得污损、损坏或擅自移动、拆除保护标志。 -/
def siteUseOrSignViolation (withinProtectedArea unauthorizedUse prohibitedSignInterference : Bool) : Bool :=
  withinProtectedArea && (unauthorizedUse || prohibitedSignInterference)

theorem unauthorized_change_of_use_is_prohibited : siteUseOrSignViolation true true false = true := by decide

example : siteUseOrSignViolation true false true = true := by decide
example : siteUseOrSignViolation true false false = false := by decide

/- 原文
第四十一条　红色文化手稿、图片和其他实物资料的保护管理，参照本条例。
-/

/- 红色文化实物资料。红色文化手稿、图片和其他实物资料的保护管理参照本条例。 -/
def heritageMaterialsReference (redCulture protectionManagement manuscript picture otherMaterial : Bool) : Bool :=
  redCulture && protectionManagement && (manuscript || picture || otherMaterial)

theorem red_culture_pictures_reference_regulation : heritageMaterialsReference true true false true false = true := by decide

example : heritageMaterialsReference true true true false false = true := by decide
example : heritageMaterialsReference true false false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市红色文化遗址保护条例»
