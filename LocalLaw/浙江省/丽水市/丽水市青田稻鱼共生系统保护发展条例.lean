import Std

/- 《丽水市青田稻鱼共生系统保护发展条例》
丽水市人民代表大会常务委员会 · 索引公布日 2025-01-08，施行日 2025-06-05
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市青田稻鱼共生系统保护发展条例»

/- 原文
第二条　在本市行政区域内开展青田稻鱼共生系统的保护、传承、利用、发展以及相关监督管理活动，适用本条例。
文物保护、非物质文化遗产保护、土地管理、湿地保护等有关法律、法规另有规定的，从其规定。
本条例所称青田稻鱼共生系统，是指长期形成的人与自然环境相适应的“种稻养鱼、以稻护鱼、以鱼促稻、互利共生”传统农业生态种养模式，以及由此衍生出的农业生态景观和传统稻鱼文化，并经联合国粮食及农业组织和农业农村部认定的遗产地位于青田县域内的重要农业文化遗产。
-/

/- 第一、二款关于相关保护活动的适用及另有规定。本市行政区域内的相关活动适用本条例，有关法律、法规另有规定的，从其规定 -/
inductive ApplicableRule where
  | outsideScope | thisRegulation | otherProvisions
  deriving DecidableEq

def applicableRule (inCity activityCovered otherProvisions : Bool) : ApplicableRule :=
  if inCity && activityCovered then
    if otherProvisions then .otherProvisions else .thisRegulation
  else .outsideScope

theorem specific_provisions_take_precedence :
    applicableRule true true true = .otherProvisions := by rfl

example : applicableRule true true false = .thisRegulation := by rfl
example : applicableRule false true true ≠ .thisRegulation := by decide

/- 原文
第十二条　核心保护区应当整体保护，保持空间格局、生态系统的完整性和协调性，尊重村民的生活习惯、生产方式，维护遗产形态、内涵的延续传承。
青田县人民政府应当组织相关部门在核心保护区落实下列保护和利用措施：
（一）确保开展的项目建设符合青田稻鱼共生系统保护利用专项规划，与青田稻鱼共生系统的景观和生态相协调，并采取最有利于保护的建设方案和施工工艺；
（二）加强“十三闸”、水塘、沟渠等水利设施的保护和建设，优化水源水系，维护自然灌溉系统、灌溉方式；
（三）加强农业面源污染防治，防止有毒有害物质破坏生态环境；
（四）及时组织维护整修农业基础设施，保持梯田功能；
（五）引导生产主体按照稻鱼共生种养技术规范开展稻鱼种养，在一定范围内对传统的种养模式开展活态保护；
（六）利用传统稻鱼文化和民俗资源，开展民俗活动；
（七）其他有利于遗产保护和利用的措施。
-/

/- 第二款第一项所列核心保护区项目建设。项目建设须符合专项规划，与景观和生态相协调，并采取最有利于保护的建设方案和施工工艺 -/
def coreAreaProjectCompliant
    (matchesPlan landscapeCompatible ecologyCompatible bestDesign bestMethod : Bool) : Prop :=
  matchesPlan = true ∧ landscapeCompatible = true ∧ ecologyCompatible = true ∧
    bestDesign = true ∧ bestMethod = true

theorem project_requires_protective_construction_method
    (matchesPlan landscapeCompatible ecologyCompatible bestDesign : Bool) :
    ¬ coreAreaProjectCompliant matchesPlan landscapeCompatible ecologyCompatible bestDesign false := by
  intro bad
  exact Bool.noConfusion bad.2.2.2.2

example : coreAreaProjectCompliant true true true true true := by unfold coreAreaProjectCompliant; decide
example : ¬ coreAreaProjectCompliant true true true true false := by unfold coreAreaProjectCompliant; decide
example : ¬ coreAreaProjectCompliant true true false true true := by unfold coreAreaProjectCompliant; decide

end LocalLaw.«浙江省».«丽水市».«丽水市青田稻鱼共生系统保护发展条例»
