import Std

/- 《韶关市城市绿地管理条例》
韶关市人民代表大会常务委员会 · 索引公布日 2024-02-04，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市城市绿地管理条例»

/- 原文
第十条　建设工程项目依法应当安排配套绿化用地的，绿化用地面积占建设工程项目用地面积的比例，应当符合国家城市绿地建设标准。
-/

/- 配套绿化用地比例要求。依法应安排配套绿化用地的，实际用地比例须符合国家城市绿地建设标准。 -/
def meetsGreenLandRatioDuty (required ratioMeetsNationalStandard : Bool) : Bool :=
  !required || ratioMeetsNationalStandard

theorem requiredLandRatioFailsWithoutCompliance :
    meetsGreenLandRatioDuty true false = false := rfl

example : meetsGreenLandRatioDuty true true = true := rfl
example : meetsGreenLandRatioDuty false false = true := rfl

end LocalLaw.«广东省».«韶关市».«韶关市城市绿地管理条例»
