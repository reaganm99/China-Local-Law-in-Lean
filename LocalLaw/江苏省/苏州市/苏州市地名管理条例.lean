import Std

/- 《苏州市地名管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2012-01-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市地名管理条例»

/- 原文
第十一条　下列重大地名的命名、更名，在命名、更名前，市、县级市地名主管部门应当予以公示，并组织论证或者听证：
（一）在国内、省内、市内有较大影响的；
（二）在本市市区或者同一县级市内具有重大影响的；
（三）涉及吴文化地名保护名录的；
（四）历史文化名镇、名村；
（五）风景名胜区、文物保护单位；
（六）其他重大地名。
-/

/- 重大地名命名或更名前的公众参与。涵盖六类重大地名。命名或更名前应公示，并在论证和听证中至少采取一项。 -/
def majorName (wide cityImpact wuCulture historic scenicOrHeritage other : Bool) : Bool :=
  wide || cityImpact || wuCulture || historic || scenicOrHeritage || other

def namingProcedureMet (namingOrRenaming major notice review hearing : Bool) : Bool :=
  !(namingOrRenaming && major) || (notice && (review || hearing))

theorem protectedRenameNeedsNotice (review hearing : Bool) :
    namingProcedureMet true (majorName false false true false false false) false review hearing = false := rfl

example : namingProcedureMet true (majorName false false false true false false) true false true = true := rfl
example : namingProcedureMet true (majorName false true false false false false) true false false = false := rfl

/- 原文
第十六条　机关、部队、团体、社会组织、企业、事业单位和媒体的公告、文件、证件、新闻用语、广告、牌匾、地图、地名出版物，以及地名标志和公共场所、公共设施的地名标识等，应当使用标准地名。
在标准地名批准前，有关行政主管部门在办理相关行政审批事项时，应当使用土地地块编号作为暂用名称。没有土地地块编号的，使用项目名称作为暂用名称。
禁止任何单位和个人公开宣传、使用未经批准的地名。
-/

/- 标准地名批准前行政审批事项的暂用名称。有土地地块编号时以该编号为暂用名称，没有编号时以项目名称为暂用名称。 -/
def preApprovalTemporaryName (parcelNumber : Option String) (projectName : String) : String :=
  match parcelNumber with
  | some number => number
  | none => projectName

theorem temporaryNameWithoutParcelNumber (projectName : String) :
    preApprovalTemporaryName none projectName = projectName := rfl

example : preApprovalTemporaryName (some "B12") "公园项目" = "B12" := rfl
example : preApprovalTemporaryName (some "B12") "公园项目" ≠ "公园项目" := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市地名管理条例»


/- 《苏州市地名管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2012-01-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市地名管理条例».Extra15

/- 原文
第十五条　符合地名管理规定，并经批准的地名为标准地名。
本条例实施前经地名主管部门普查认定，仍在使用的地名，视为标准地名。
-/

/- 全文。批准的合规地名或施行前主管部门普查认定且仍使用的地名为标准地名。 -/
def standardPlaceName15 (compliant approved predatesOrdinance recognizedByAuthority stillUsed : Bool) : Bool := (compliant && approved) || (predatesOrdinance && recognizedByAuthority && stillUsed)
theorem standardPlaceName15Positive : standardPlaceName15 false false true true true = true := rfl
example : standardPlaceName15 false false true true true = true := rfl
example : standardPlaceName15 false false true true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市地名管理条例».Extra15
