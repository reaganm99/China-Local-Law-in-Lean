import Std

/- 《宁波市非物质文化遗产保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市非物质文化遗产保护条例»

/- 原文
第七条　本市非物质文化遗产实行名录保护、属地管理。
市和区县（市）人民政府负责编制本级非物质文化遗产代表性项目名录（以下简称代表性项目名录），并将符合下列条件的非物质文化遗产项目，列入代表性项目名录：
（一）符合社会主义核心价值观，对增强中华民族的文化认同、维护国家统一和民族团结、促进社会和谐和可持续发展有积极作用；
（二）具有历史、文学、艺术、科学价值；
（三）具有世代传承传播、活态存在的特点；
（四）具有鲜明的民族或者区域特色，已存在一定年限，并在本地有较大影响。
市和区县（市）人民政府应当从本级代表性项目名录中遴选项目，推荐列入上一级代表性项目名录。
对列入国家级、省级、市级、县级代表性项目名录的非物质文化遗产项目，市和区县（市）人民政府文化主管部门应当按照非物质文化遗产保护规划及其年度工作计划的要求实行严格保护。
市和区县（市）文化主管部门可以编制代表性项目备选名录，将尚不符合第二款规定条件，但具有保护价值、有待发掘整理的非物质文化遗产项目列入备选名录。
-/

/- 代表性项目备选名录。文化主管部门可以将尚未满足正式列入条件而有保护价值、待发掘整理的项目列入备选名录 -/
def article7ReserveEligible (meetsMainCriteria preservationValue needsFurtherResearch : Bool) : Bool :=
  !meetsMainCriteria && preservationValue && needsFurtherResearch

theorem Article7RequiresFurtherResearchForReserve
    (meetsMainCriteria preservationValue needsFurtherResearch : Bool)
    (eligible : article7ReserveEligible meetsMainCriteria preservationValue needsFurtherResearch = true) :
    needsFurtherResearch = true := by
  cases needsFurtherResearch <;> simp_all [article7ReserveEligible]

example : article7ReserveEligible false true true = true := rfl
example : article7ReserveEligible true true true = false := rfl

/- 原文
第十三条　市和区县（市）人民政府应当根据代表性项目的属性、特点以及存续状况，对其实行分类保护：
（一）对客观存续条件已经消失或者基本消失的代表性项目，应当组织调查，收集相关资料和实物，建立图片、文字、录音、录像、多媒体等资料档案库，实行记忆性保护；
（二）对濒临消失、活态传承较为困难的代表性项目，应当通过制定抢救保护方案，对重点扶持代表性传承人给予重点扶持、安排或者招募人员学艺、提供和改善传承条件、记录并保存代表性传承人技艺和项目技艺流程，实行抢救性保护；
（三）对受众较为广泛、活态传承基础较好的代表性项目，应当通过培养后继人才、提供必要场所和资金、开展项目保护优秀实践案例和创新案例遴选、加强宣传推广等方式，实行传承性保护；
（四）对具有生产性技艺和社会需求，能够转化为文化产品或者文化服务的代表性项目，应当通过培育和开发市场、完善和创新产品或者服务、引导金融机构提供金融支持等方式，实行生产性保护。
-/

/- 代表性项目的生产性保护。生产性保护要求具有生产性技艺和社会需求，并能形成文化产品或服务 -/
def article13ProductiveProtection
    (productiveSkill demand culturalProduct culturalService : Bool) : Bool :=
  productiveSkill && demand && (culturalProduct || culturalService)

theorem Article13AlternativeConversionPaths (culturalProduct culturalService : Bool) :
    article13ProductiveProtection true true culturalProduct culturalService = true ↔
      culturalProduct = true ∨ culturalService = true := by
  cases culturalProduct <;> cases culturalService <;> decide

example : article13ProductiveProtection true true false true = true := rfl
example : article13ProductiveProtection true false true false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市非物质文化遗产保护条例»
