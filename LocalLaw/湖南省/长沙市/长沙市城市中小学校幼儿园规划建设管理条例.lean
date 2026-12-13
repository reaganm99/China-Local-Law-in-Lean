import Std

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2022-12-02
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市中小学校幼儿园规划建设管理条例»

/- 原文
第二条　本市市区和县（市）人民政府所在地的城镇中小学校、幼儿园的规划和建设均应遵守本条例。
-/

/- 学校和幼儿园规划建设。按地域、机构类别及事项判断是否纳入。 -/
def covered (urban countySeat school kindergarten planning construction : Bool) : Bool :=
  (urban || countySeat) && (school || kindergarten) && (planning || construction)
theorem countySeatKindergartenConstructionCovered : covered false true false true false true = true := rfl
example : covered true false true false true false = true := rfl
example : covered false false false true false true = false := rfl

end LocalLaw.«湖南省».«长沙市».«长沙市城市中小学校幼儿园规划建设管理条例»
