import Std

/- 《河北省封山育林条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612877c48b35b8
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
-/

namespace LocalLaw.«河北省».«本级».«河北省封山育林条例»

/- 原文
第九条　县级人民政府对封山育林区的封育范围和封育年限应当予以公告，并在封育区周界明显处树立坚固的标牌，标明工程名称、封育区范围、面积、年限、方式、措施、责任人等内容，并督促封山育林区的村民委员会或者基层单位订立护林公约。
封育区封育期满，经县级以上人民政府林业主管部门组织验收，达到国家规定封育成效标准的，报经同级人民政府批准并公告后，应当解除封育措施，合理开发利用。
-/

/- 第二款规定的封育解除。封育期满后，由有管辖层级的林业主管部门组织验收，验收达到国家标准，再报同级人民政府批准并公告。 -/
def mustRelease (expired inspected meetsStandard approved announced : Bool) : Bool :=
  expired && inspected && meetsStandard && approved && announced

theorem release_iff_announced_after_approval (announced : Bool) :
    mustRelease true true true true announced = announced := rfl

example : mustRelease true true true true true = true := rfl
example : mustRelease true true false true true = false := rfl
example : mustRelease true true true true false = false := rfl

/- 原文
第二十一条　封山育林形成的生态公益林，应当按照其对生态的影响程度，列入森林生态效益补偿范围。
-/

/- 应当列入森林生态效益补偿范围的对象。由封山育林形成的生态公益林，应按照其对生态的影响程度列入森林生态效益补偿范围。 -/
def mustIncludeInCompensationByImpact (formedByClosure publicWelfareForest : Bool) : Bool :=
  formedByClosure && publicWelfareForest

theorem compensation_requires_public_welfare_forest (publicWelfareForest : Bool) :
    mustIncludeInCompensationByImpact true publicWelfareForest = publicWelfareForest := rfl

example : mustIncludeInCompensationByImpact true true = true := rfl
example : mustIncludeInCompensationByImpact false true = false := rfl
example : mustIncludeInCompensationByImpact true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省封山育林条例»
