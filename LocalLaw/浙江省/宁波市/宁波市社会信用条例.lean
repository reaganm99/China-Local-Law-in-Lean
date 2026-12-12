import Std

/- 《宁波市社会信用条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-04-11，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市社会信用条例»

/- 原文
第十二条　市公共信用信息补充目录应当限制在下列范围内：
（一）信用主体获得县级以上公共管理机构和群团组织给予表彰奖励等信息；
（二）经有关机关认定的志愿服务、见义勇为、慈善捐赠等公益服务信息；
（三）信用主体骗取政府荣誉、项目、专业技术资格等的信息；
（四）监察、审计等依法履行监督职责的机关在对公共管理机构及其工作人员进行监督检查中产生、获取的信用信息；
（五）本市地方性法规规定的其他信息。
-/

/- 补充目录中的表彰奖励和公益服务信息。表彰奖励项核对授予机关或组织的类型与层级，公益服务项核对是否经有关机关认定 -/
inductive CatalogAwardIssuer where
  | publicManagementBody
  | massOrganization
  | other

def awardFitsCatalogItem (issuer : CatalogAwardIssuer) (countyLevelOrAbove : Bool) : Bool :=
  match issuer with
  | .publicManagementBody | .massOrganization => countyLevelOrAbove
  | .other => false

def publicServiceFitsCatalogItem (recognizedByRelevantAuthority : Bool) : Bool :=
  recognizedByRelevantAuthority

theorem belowCountyLevelOutsideAwardItem (issuer : CatalogAwardIssuer) :
    awardFitsCatalogItem issuer false = false := by
  cases issuer <;> decide

example : publicServiceFitsCatalogItem true = true := by decide
example : publicServiceFitsCatalogItem false = false := by decide
example : awardFitsCatalogItem .massOrganization true = true := by decide
example : awardFitsCatalogItem .publicManagementBody false = false := by decide

/- 原文
第三十三条　被公共管理机构认定为失信行为的信用主体具有主动改正违法行为、消除不良影响等情形的，可以向信用信息认定单位、市信用工作机构提出修复申请；符合国家和省信用修复有关规定的，信用信息认定单位应当作出信用修复决定。市信用工作机构根据信用修复决定删除失信信息或者对修复情况予以标注。
信用主体被列入严重失信名单的，不适用前款规定。严重失信名单移出的具体条件、程序以及救济措施按照国家和省有关规定执行。
-/

/- 第一款所定信用修复申请和决定。公共管理机构作出失信认定、具备修复情形且未列入严重失信名单时可提出申请，符合国家和省规定时认定单位应作出信用修复决定 -/
def canApplyForCreditRepair (publicBodyDetermination repairCircumstances seriouslyListed : Bool) :
    Bool :=
  publicBodyDetermination && repairCircumstances && !seriouslyListed

def mustDecideCreditRepair
    (publicBodyDetermination repairCircumstances seriouslyListed compliesWithRules : Bool) :
    Bool :=
  canApplyForCreditRepair publicBodyDetermination repairCircumstances seriouslyListed &&
    compliesWithRules

theorem seriousListingExcludesFirstParagraph (determination circumstances complies : Bool) :
    canApplyForCreditRepair determination circumstances true = false ∧
    mustDecideCreditRepair determination circumstances true complies = false := by
  cases determination <;> cases circumstances <;> cases complies <;> decide

example : canApplyForCreditRepair true true false = true := by decide
example : canApplyForCreditRepair true true true = false := by decide
example : mustDecideCreditRepair true true false true = true := by decide
example : mustDecideCreditRepair true true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市社会信用条例»
