import Std

/- 《太原市公园条例》
太原市人民代表大会常务委员会 · 索引公布日 2016-02-02，施行日 2016-02-02
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
-/

namespace LocalLaw.«山西省».«太原市».«太原市公园条例»

/- 原文
第二十一条　公园内水、电、燃气等管线应当隐蔽设置，不得影响公园景观及树木生长，不得危及游人人身及财产安全。
已建成公园不符合前款要求的，应当进行改建。
-/

/- 已建成公园的管线改建。将影响景观或树木、未隐蔽设置或危及游人人身或财产安全视作不符合要求 -/
def needsPipelineRetrofit (built concealed harmsLandscape harmsTrees threatensVisitors : Bool) : Bool :=
  built && (!concealed || harmsLandscape || harmsTrees || threatensVisitors)

theorem retrofitWhenTreeGrowthAffected (concealed harmsLandscape threatensVisitors : Bool) :
    needsPipelineRetrofit true concealed harmsLandscape true threatensVisitors = true := by
  cases concealed <;> cases harmsLandscape <;> rfl

example : needsPipelineRetrofit true false false false false = true := rfl
example : needsPipelineRetrofit true true false false false = false := rfl
example : needsPipelineRetrofit false false false false false = false := rfl

/- 原文
第二十二条　公园内引进游乐和商业服务项目，应当采取公开招投标的形式。
-/

/- 公园项目引进方式。把公园内引进的游乐和商业服务项目列入公开招投标要求 -/
def meetsOpenTenderRequirement (inPark introduced amusement commercial openTender : Bool) : Bool :=
  !(inPark && introduced && (amusement || commercial)) || openTender

theorem commercialProjectWithoutOpenTender (amusement : Bool) :
    meetsOpenTenderRequirement true true amusement true false = false := by
  cases amusement <;> rfl

example : meetsOpenTenderRequirement true true true false false = false := rfl
example : meetsOpenTenderRequirement true true false true true = true := rfl
example : meetsOpenTenderRequirement false true true true false = true := rfl

end LocalLaw.«山西省».«太原市».«太原市公园条例»
