import Std

/- 《湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定»

/- 原文
第一条　为了保护和合理利用保靖黄金茶古茶树资源，根据相关法律法规，结合实际，制定本规定。
本规定所称保靖黄金茶古茶树资源（以下简称古茶树资源），是指位于湘西土家族苗族自治州（以下简称州）保靖县吕洞山镇黄金村库鲁、夯纳乌、德让拱、格者麦、龙颈坳、团田、冷寨河七片古茶园范围内的茶树以及相应物种、环境形成的茶树群落。
-/

/- 古茶树资源定义。保护范围对应黄金村列明的七片古茶园，对象为其范围内的茶树及由茶树、相应物种和环境形成的茶树群落。 -/
inductive Garden
  | kulu | hangnawu | deranggong | gezhemai | longjingao | tuantian | lengzhaihe
  | outside

inductive ResourceKind
  | teaTree | teaTreeCommunity | other

def listedGarden : Garden → Bool
  | .outside => false
  | _ => true

def isAncientTeaResource (garden : Garden) (kind : ResourceKind) : Bool :=
  listedGarden garden && (match kind with
    | .teaTree | .teaTreeCommunity => true
    | .other => false)

theorem communityProtectedExactlyInListedGardens (garden : Garden) :
    isAncientTeaResource garden .teaTreeCommunity = listedGarden garden := by
  cases garden <;> rfl

example : isAncientTeaResource .tuantian .teaTree = true := rfl
example : isAncientTeaResource .outside .teaTreeCommunity = false := rfl
example : isAncientTeaResource .kulu .other = false := rfl

/- 原文
第六条　禁止下列损害古茶树资源及其生存环境的行为：
（一）擅自砍伐、采挖、移植；
（二）擅自剥皮、掘根、折枝；
（三）擅自开垦、采石、采砂、采土、采矿；
（四）葬坟、烧荒；
（五）毁坏保护标志和设施；
（六）侵占和破坏古茶树种质资源；
（七）其他损害古茶树资源及其生存环境的行为。
违反前款规定的，由农业、林业、民政等主管部门按照森林、种子、殡葬管理等法律法规进行处罚。
-/

/- 古茶树资源保护行为禁令。第一至三项以擅自实施为条件，第四至六项列明的行为不附该条件，第七项涵盖其他损害行为。 -/
inductive ResourceAction
  | fell | digOut | transplant | stripBark | digRoots | breakBranches
  | reclaim | quarry | extractSand | extractSoil | mine
  | buryGrave | burnWasteGround | destroyProtectionSignsOrFacilities
  | occupyOrDamageGermplasm | other

def prohibitedResourceAction (action : ResourceAction)
    (unauthorized otherDamage : Bool) : Bool :=
  match action with
  | .fell | .digOut | .transplant | .stripBark | .digRoots | .breakBranches
  | .reclaim | .quarry | .extractSand | .extractSoil | .mine =>
    unauthorized || otherDamage
  | .buryGrave | .burnWasteGround | .destroyProtectionSignsOrFacilities
  | .occupyOrDamageGermplasm => true
  | .other => otherDamage

theorem burningAndTransplantingConditions (unauthorized : Bool) :
    prohibitedResourceAction .burnWasteGround unauthorized false = true ∧
    prohibitedResourceAction .transplant unauthorized false = unauthorized := by
  exact ⟨rfl, Bool.or_false unauthorized⟩

example : prohibitedResourceAction .extractSand true false = true := rfl
example : prohibitedResourceAction .extractSand false false = false := rfl
example : prohibitedResourceAction .other false true = true := rfl

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定»
