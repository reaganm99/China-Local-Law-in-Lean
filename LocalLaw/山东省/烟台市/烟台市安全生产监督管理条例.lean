import Std

/- 《烟台市安全生产监督管理条例》
烟台市人民代表大会常务委员会 · 索引公布日 2022-09-22，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市安全生产监督管理条例»

/- 原文
第十四条　生产经营单位应当明确本单位从业人员配备劳动防护用品的种类和型号，按照规定为从业人员无偿提供符合国家标准或者行业标准的劳动防护用品，督促、检查、教育从业人员按照使用规则佩戴和使用，不得以货币形式或者其他物品替代。购买和发放劳动防护用品的情况应当如实记录。
从业人员在作业过程中，应当严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，正确佩戴和使用劳动防护用品。
-/

/- 生产经营单位提供劳动防护用品。用品须无偿提供，符合国家或行业标准，不得以货币或其他物品替代 -/
def meetsEquipmentProvision (free nationalStandard industryStandard substituted : Bool) : Bool :=
  free && (nationalStandard || industryStandard) && !substituted

theorem replacementFailsProvision :
    meetsEquipmentProvision true true true true = false := rfl

example : meetsEquipmentProvision true false true false = true := rfl
example : meetsEquipmentProvision true false false false = false := rfl

/- 原文
第十九条　建筑、安装、拆除施工以及外墙清洗等高空作业，应当严格遵守国家和省相关安全管理规定，采取由专业人员搭建脚手架和吊装设施设备、铺设安全网等防护措施，相关作业人员应当依法取得相关作业资格。
恶劣气象条件可能危及生产、施工、经营场所安全的，应当停止作业或者运行，并采取应急处置措施；因特殊情况确需作业或者运行的，应当采取专门措施保障安全。
-/

/- 恶劣气象可能危及场所安全时的作业管理。一般要求停止作业或运行并采取应急处置措施，特殊情况确需继续时须有专门措施 -/
def meetsWeatherProcedure (stopped emergencyResponse speciallyNecessary specialMeasures : Bool) :
    Bool :=
  if stopped then emergencyResponse else speciallyNecessary && specialMeasures

theorem continuationNeedsSpecialMeasures :
    meetsWeatherProcedure false true true false = false := rfl

example : meetsWeatherProcedure true true false false = true := rfl
example : meetsWeatherProcedure false true false true = false := rfl

end LocalLaw.«山东省».«烟台市».«烟台市安全生产监督管理条例»
