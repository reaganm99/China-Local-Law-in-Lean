import Std

/- 《衢州市养犬管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市养犬管理条例»

/- 原文
第十条　任何单位和个人对不文明养犬行为有权进行劝阻或者投诉举报，相关部门应当及时予以处理。
-/

/- 不文明养犬行为的劝阻和投诉举报。单位和个人对不文明养犬行为均可选择劝阻或投诉举报。 -/
inductive DogConductReporter where
  | individual
  | organization

inductive DogConductResponse where
  | dissuade
  | complainOrReport
  | other

def mayRespondToUncivilDogConduct (_reporter : DogConductReporter) (uncivil : Bool)
    (response : DogConductResponse) : Bool :=
  match response with
  | .dissuade | .complainOrReport => uncivil
  | .other => false

theorem sameResponseRights (uncivil : Bool) (response : DogConductResponse) :
    mayRespondToUncivilDogConduct .individual uncivil response =
      mayRespondToUncivilDogConduct .organization uncivil response := by
  rfl

example : mayRespondToUncivilDogConduct .individual true .complainOrReport = true := by
  decide

example : mayRespondToUncivilDogConduct .organization false .dissuade = false := by
  decide

/- 原文
第二十五条　从事犬只销售、美容、诊疗等经营活动的单位和个人，应当采取有效措施防止犬只扰乱公共秩序、影响他人生产生活、破坏环境卫生，遵守下列规定：
（一）办理市场主体登记；
（二）对经营场所定期消毒；
（三）按照相关法律法规规定做好犬只防疫工作；
（四）建立和保存记载犬只详细信息的经营档案；
（五）宣传文明养犬相关规范。
禁止在住宅小区内从事犬只销售活动。
-/

/- 住宅小区内的犬只销售禁令。对经营地点与活动种类是否触发住宅小区内犬只销售禁令进行建模。 -/
inductive DogBusinessActivity where
  | sales
  | grooming
  | other
  deriving DecidableEq

def residentialDogSalesBan (inResidentialCompound : Bool)
    (activity : DogBusinessActivity) : Bool :=
  inResidentialCompound && decide (activity = .sales)

theorem residentialDogSalesBan_iff
    (inResidentialCompound : Bool) (activity : DogBusinessActivity) :
    residentialDogSalesBan inResidentialCompound activity = true ↔
      inResidentialCompound = true ∧ activity = .sales := by
  simp [residentialDogSalesBan, Bool.and_eq_true]

example : residentialDogSalesBan true .sales = true := by
  decide

example : residentialDogSalesBan true .grooming = false := by
  decide

end LocalLaw.«浙江省».«衢州市».«衢州市养犬管理条例»
