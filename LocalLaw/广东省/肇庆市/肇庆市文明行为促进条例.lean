import Std

/- 《肇庆市文明行为促进条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2019-11-30，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市文明行为促进条例»

/- 原文
第八条　村（居）民委员会在乡镇人民政府（街道办事处）的指导下，组织开展文明乡村、文明社区创建活动，加强文明行为宣传和引导，协助做好文明行为促进工作。
-/

/- 村居文明创建。村居委在乡镇或街道指导下组织创建、宣传引导及协助。 -/
def committeeDuties (creation outreach assistance : Prop) : Prop :=
  creation ∧ outreach ∧ assistance

theorem committeeAssists {a b c : Prop} (h : committeeDuties a b c) : c :=
  h.2.2

example : committeeDuties True True True := ⟨trivial, trivial, trivial⟩
example : ¬ committeeDuties True True False := fun h => committeeAssists h

/- 原文
第九条　文明行为促进工作是全社会的共同责任。
法人和非法人组织制定行业规范、团体章程、村规民约、学生守则等，应当对文明行为予以具体约定。
-/

/- 组织行为规范。法人和非法人组织制定规范时须具体约定文明行为。 -/
def mustSpecify (legalPerson unincorporated drafting : Bool) : Bool :=
  (legalPerson || unincorporated) && drafting

theorem legalPersonMustSpecify (other : Bool) : mustSpecify true other true = true :=
  rfl

example : mustSpecify false true true = true := rfl
example : mustSpecify true false false = false := rfl

/- 原文
第十四条　公民应当遵守下列生态环境保护文明行为规范：
（一）倡导简约适度、绿色低碳的生活与工作方式。
（二）按照规定将生活垃圾分类投放到指定位置。
（三）节约水、电、燃油、燃气等资源，鼓励使用节能、节水、废弃物再生利用等有利于保护环境与节约资源的产品。
（四）自觉减少一次性产品的使用，减少日常生活废弃物**。
（五）文明用餐，反对铺张浪费。
（六）自觉参加植树造林、护林防火、养绿护绿等活动，在公共园林不随意采摘花果、攀折树木、踩踏绿地。
（七）减少污染产生，不在禁止区域内露天焚烧秸秆、树叶、垃圾等杂物和露天烧烤食品。
（八）爱护自然生态，不在禁止游泳、垂钓等活动的水域内从事相关活动。保护野生动植物，拒食依法受保护的珍稀野生动植物。
（九）公民应遵守的其他生态环境保护文明行为规范。
-/

/- 生活垃圾分类投放。生活垃圾按规定分类并投放到指定位置。 -/
def compliantDisposal (classified designated : Bool) : Bool :=
  classified && designated

theorem wrongLocationFails (c : Bool) : compliantDisposal c false = false := by
  cases c <;> rfl

example : compliantDisposal true true = true := rfl
example : compliantDisposal true false = false := rfl

/- 原文
第二十条　公民应当遵守下列养犬文明行为规范：
（一）携犬只出户时应当由成年人以牵引带牵领或者装入笼内等方式对其进行约束，并注意避让他人。
（二）遵守市容环境卫生管理相关规定，即时清理犬只排泄物。
（三）除携带导盲犬、扶助犬等工作犬外，禁止携带犬只乘坐公共交通工具、进入室内公共场所及设有禁止动物进入标志的室外公共场所。
（四）公民应遵守的其他养犬文明行为规范。
为动物开设的专门服务场所和区域不受前款第三项规定限制。
-/

/- 携犬进入场所。工作犬以及为动物开设的专门服务场所或区域适用例外。 -/
def dogEntryProhibited (listedPlace workingDog animalServiceArea : Bool) : Bool :=
  listedPlace && !workingDog && !animalServiceArea

theorem workingDogExempt (place service : Bool) :
    dogEntryProhibited place true service = false := by
  cases place <;> rfl

example : dogEntryProhibited true false false = true := rfl
example : dogEntryProhibited true false true = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市文明行为促进条例»


/- 《肇庆市文明行为促进条例》
肇庆市人民代表大会常务委员会 · 索引公布日 2019-11-30，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
-/

namespace LocalLaw.«广东省».«肇庆市».«肇庆市文明行为促进条例».Extra25

/- 原文
第二十五条　鼓励公民无偿献血及捐献造血干细胞、人体组织和器官的行为。
无偿献血者及其配偶和直系亲属可以依法享有临床用血的权利。
-/

/- 第二款临床用血权利的主体范围。无偿献血者本人、其配偶及其直系亲属属于本款规定的权利主体，具体权利依法享有。 -/
inductive DonorRelation where
  | donor | spouse | linealRelative | other

def withinArticle25 (relation : DonorRelation) : Bool :=
  match relation with
  | .donor | .spouse | .linealRelative => true
  | .other => false

theorem spouse_is_covered : withinArticle25 .spouse = true := rfl

example : withinArticle25 .linealRelative = true := rfl
example : withinArticle25 .other = false := rfl

end LocalLaw.«广东省».«肇庆市».«肇庆市文明行为促进条例».Extra25
