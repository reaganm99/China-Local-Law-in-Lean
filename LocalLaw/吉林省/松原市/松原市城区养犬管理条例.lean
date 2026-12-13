import Std

/- 《松原市城区养犬管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-08-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城区养犬管理条例»

/- 原文
第八条　城市建成区内不得饲养、繁殖、携带大型犬和烈性犬等本条例禁养犬名录中的犬种。
对本条例施行前已经饲养的禁养犬只，养犬人应当自禁养犬名录公布之日起两个月内自行处理。
-/

/- 城市建成区的禁养犬管理。建成区内的禁养名录犬种不得饲养、繁殖或携带。 -/
inductive ListedDogAction where
  | keep | breed | carry | other

def listedDogActionProhibited (builtUp listed : Bool) (action : ListedDogAction) : Bool :=
  builtUp && listed && (match action with
    | .keep | .breed | .carry => true
    | .other => false)

theorem listed_dog_actions_prohibited :
    listedDogActionProhibited true true .keep = true ∧
    listedDogActionProhibited true true .breed = true ∧
    listedDogActionProhibited true true .carry = true := by decide

example : listedDogActionProhibited true true .carry = true := by decide
example : listedDogActionProhibited false true .carry = false := by decide
example : listedDogActionProhibited true false .keep = false := by decide

/- 原文
第二十三条　城市公园、广场行政管理部门可以在其管理的公园内开设犬只活动公共区域。犬只活动区域应当设立相应的环境卫生设施以及注明区域范围、开放时间、警示事项等内容的告示牌。
鼓励有条件的住宅区设立专门的遛犬场所。遛犬场所应当符合关于动物防疫和环境保护的规定，配备必要的设备设施，设置围栏、标识，并保持场地清洁。
-/

/- 管理部门在所管公园内开设的犬只活动公共区域。公园内开设的犬只活动公共区域须设置环境卫生设施及载明范围、开放时间和警示事项的告示牌。 -/
def publicDogAreaComplies (sanitation sign statesBoundary statesHours statesWarnings : Bool) : Bool :=
  sanitation && sign && statesBoundary && statesHours && statesWarnings

theorem public_dog_area_requires_all_notices (sanitation sign boundary hours warnings : Bool) :
    publicDogAreaComplies sanitation sign boundary hours warnings = true →
      sanitation = true ∧ sign = true ∧ boundary = true ∧ hours = true ∧ warnings = true := by
  cases sanitation <;> cases sign <;> cases boundary <;> cases hours <;> cases warnings <;> decide

example : publicDogAreaComplies true true true true true = true := by decide
example : publicDogAreaComplies true true true false true = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城区养犬管理条例»


/- 《松原市城区养犬管理条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-08-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
-/

namespace LocalLaw.«吉林省».«松原市».«松原市城区养犬管理条例».Extra9

/- 原文
第九条　对犬只实行强制免疫和养犬登记制度。养犬人应当定期携带犬只到动物诊疗机构为犬只注射狂犬疫苗，狂犬病免疫的费用由养犬人承担。未经免疫和登记不得交易、饲养。
-/

/- 免疫及登记门槛和费用归属。交易、饲养均须经免疫和登记，狂犬病免疫费用由养犬人承担。此处登记资格门槛及费用归属 -/
def passesArticle9Gate (immunized registered : Bool) : Bool :=
  immunized && registered

inductive ImmunizationCostBearer where
  | dogKeeper | government | clinic
  deriving DecidableEq

def bearsImmunizationCost (actor : ImmunizationCostBearer) : Bool :=
  decide (actor = .dogKeeper)

theorem registrationAloneInsufficient :
    passesArticle9Gate false true = false := by decide

example : passesArticle9Gate true true = true := by decide
example : passesArticle9Gate true false = false := by decide
example : bearsImmunizationCost .dogKeeper = true := by decide
example : bearsImmunizationCost .clinic = false := by decide

/- 原文
第四十四条　本条例中的禁养犬名录为：藏獒、獒犬、罗威那犬、意大利扭玻利顿犬、法国波尔多獒犬、斗牛獒犬、西班牙獒犬、高加索犬、比利牛斯獒犬、巴西菲勒犬、阿根廷杜高獒犬、丹麦布罗荷马獒、法国狼犬、昆明狼犬、英国斗牛犬、英国老式斗牛犬、美国斗牛犬、土佐犬、牛头梗、德国杜宾犬，上述血统的杂交犬，以及经市公安机关和市畜牧业管理部门联合认定并向社会公布的其它犬种。
-/

/- 禁养犬名录。名录涵盖列举犬种、上述血统的杂交犬，以及两部门联合认定并向社会公布的其他犬种 -/
def listedBreeds : List String :=
  ["藏獒", "獒犬", "罗威那犬", "意大利扭玻利顿犬", "法国波尔多獒犬",
   "斗牛獒犬", "西班牙獒犬", "高加索犬", "比利牛斯獒犬", "巴西菲勒犬",
   "阿根廷杜高獒犬", "丹麦布罗荷马獒", "法国狼犬", "昆明狼犬",
   "英国斗牛犬", "英国老式斗牛犬", "美国斗牛犬", "土佐犬", "牛头梗", "德国杜宾犬"]

def inProhibitedBreedList (breed : String) (crossOfListedBreed jointlyRecognized publiclyAnnounced : Bool) :
    Bool :=
  listedBreeds.contains breed || crossOfListedBreed || (jointlyRecognized && publiclyAnnounced)

theorem additionalBreedRequiresPublication (breed : String)
    (unlisted : listedBreeds.contains breed = false) :
    inProhibitedBreedList breed false true false = false := by
  unfold inProhibitedBreedList
  rw [unlisted]
  rfl

example : inProhibitedBreedList "德国杜宾犬" false false false = true := by decide
example : inProhibitedBreedList "其他犬种" true false false = true := by decide
example : inProhibitedBreedList "其他犬种" false true true = true := by decide
example : inProhibitedBreedList "其他犬种" false false true = false := by decide

end LocalLaw.«吉林省».«松原市».«松原市城区养犬管理条例».Extra9
