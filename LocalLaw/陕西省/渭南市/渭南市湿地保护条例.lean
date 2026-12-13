import Std

/- 《渭南市湿地保护条例》
渭南市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市湿地保护条例»

/- 原文
第一条　为了加强湿地保护，维护湿地生态功能和生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国湿地保护法》、《陕西省湿地保护条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。从本条列明的立法目的中选取维护湿地生态功能。 -/
inductive ProposedPurpose where
  | wetlandEcologicalFunction
  | roadTollCollection

def statedPurpose : ProposedPurpose → Bool
  | .wetlandEcologicalFunction => true
  | .roadTollCollection => false

theorem wetlandEcologicalPurpose : statedPurpose .wetlandEcologicalFunction = true := rfl

example : statedPurpose .wetlandEcologicalFunction = true := rfl
example : statedPurpose .roadTollCollection = false := rfl

/- 原文
第二条　在本市行政区域内从事湿地保护、利用、修复及相关管理等活动，适用本条例。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》、《中华人民共和国渔业法》等有关法律的规定。
-/

/- 地域与活动范围。在本市行政区域内从事湿地保护、利用、修复或相关管理活动的，适用本条例。 -/
def wetlandActivityCovered (inCity relevantActivity : Bool) : Bool := inCity && relevantActivity

theorem wetlandActivityCoveredRule (relevantActivity : Bool) : wetlandActivityCovered true relevantActivity = relevantActivity := rfl

example : wetlandActivityCovered true true = true := rfl
example : wetlandActivityCovered false true = false := rfl

/- 原文
第三条　湿地保护坚持保护优先、严格管理、系统治理、科学修复、合理利用，完善湿地生态系统保护制度，发挥湿地涵养水源、调节气候、改善生态环境、维护生物多样性等多种生态功能，实现生态效益、社会效益、经济效益相统一。
-/

/- 保护优先原则。湿地保护坚持保护优先，本模型表达保护与利用发生取舍时的优先序。 -/
inductive WetlandObjective where
  | protection
  | use

def priorityRank : WetlandObjective → Nat
  | .protection => 0
  | .use => 1

theorem protectionBeforeUse : priorityRank .protection < priorityRank .use := by decide

example : priorityRank .protection < priorityRank .use := by decide
example : ¬ (priorityRank .use < priorityRank .protection) := by decide

/- 原文
第十条　湿地实行分级分类管理，按照生态区位、面积以及维护生态功能、生物多样性的重要程度，将湿地分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，重要湿地以外的湿地为一般湿地。重要湿地依法划入生态保护红线。
具备条件的一般湿地申报重要湿地的，按照国家和省有关规定执行。
国家重要湿地和省级重要湿地的确定和管理，按照《中华人民共和国湿地保护法》、《陕西省湿地保护条例》等有关规定执行。
-/

/- 湿地分级。国家重要湿地和省级重要湿地纳入重要湿地管理，重要湿地依法划入生态保护红线。 -/
inductive WetlandGrade where
  | nationalImportant
  | provincialImportant
  | general

def requiresEcologicalRedLine : WetlandGrade → Bool
  | .nationalImportant => true
  | .provincialImportant => true
  | .general => false

theorem provincialWetlandRedLine : requiresEcologicalRedLine .provincialImportant = true := rfl

example : requiresEcologicalRedLine .nationalImportant = true := rfl
example : requiresEcologicalRedLine .general = false := rfl

/- 原文
第十二条　一般湿地按照“市名+县（市、区）名+湿地名+一般湿地”的规则命名。
-/

/- 一般湿地命名。一般湿地按市名、县级行政区名、湿地名、一般湿地后缀依次连接。 -/
def generalWetlandName (city county wetland : String) : String :=
  city ++ county ++ wetland ++ "一般湿地"

theorem generalWetlandNameOrder (county wetland : String) :
    generalWetlandName "渭南市" county wetland =
      ((("渭南市" ++ county) ++ wetland) ++ "一般湿地") := rfl

example : generalWetlandName "渭南市" "大荔县" "示例" = "渭南市大荔县示例一般湿地" := by decide
example : generalWetlandName "渭南市" "大荔县" "示例" ≠ "大荔县渭南市示例一般湿地" := by decide

/- 原文
第二十条　禁止下列破坏湿地及其生态功能的行为：
（一）开（围）垦、烧荒；
（二）排干自然湿地，永久性截断自然湿地水源；
（三）擅自填埋自然湿地，擅自采砂、采石、采矿、取土、挖塘；
（四）在泥炭沼泽湿地开采泥炭或者擅自开采地下水；
（五）将泥炭沼泽湿地蓄水向外排放，因防灾减灾需要的除外；
（六）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，排放有毒有害气体，倾倒、堆放、丢弃、抛撒、遗撒固体废物，投放可能危害水体、水生生物的化学物品；
（七）过度放牧或者滥采野生植物，捕猎、杀害野生鸟类或者捡拾鸟卵、破坏鸟巢等，过度捕捞或者采用投毒、撒网、电击等灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；
（八）破坏鱼类等水生生物洄游通道或者野生动物栖息地；
（九）放生外来物种；
（十）破坏湿地保护监测设施设备；
（十一）其他破坏湿地及其生态功能的行为。
不得擅自采伐湿地上生长的林木，确需采伐的应当依法办理采伐许可证。
-/

/- 湿地林木采伐许可。确需采伐湿地上生长的林木时，应依法办理采伐许可证。 -/
def permitRequiredForWetlandFelling (treesGrowOnWetland fellingNecessary : Bool) : Bool := treesGrowOnWetland && fellingNecessary

theorem permitRequiredForWetlandFellingRule (fellingNecessary : Bool) : permitRequiredForWetlandFelling true fellingNecessary = fellingNecessary := rfl

example : permitRequiredForWetlandFelling true true = true := rfl
example : permitRequiredForWetlandFelling false true = false := rfl

end LocalLaw.«陕西省».«渭南市».«渭南市湿地保护条例»
