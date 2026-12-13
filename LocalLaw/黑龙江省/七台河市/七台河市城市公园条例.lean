import Std

/- 《七台河市城市公园条例》
七台河市人民代表大会常务委员会 · 索引公布日 2018-07-02，施行日 2018-08-08
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市城市公园条例»

/- 原文
第十九条　公园管理单位应当按照下列要求做好公园设备设施、园林景观和园容园貌保护工作：
（一）公园内园林绿化良好、动植物得到有效保护；
（二）公园内植被品种适生、美观、无病虫害；
（三）保持公园现有水域面积，不得擅自减少或改变用途，并保持水体清洁；
（四）环境卫生整洁，符合城市卫生有关标准和要求，清冰雪不得使用融雪剂；
（五）及时更换、修复损毁、缺失的设施。
-/

/- 公园管理单位的水域保护义务。水域面积应保持，禁止擅自减少或改变用途，且应保持水体清洁。 -/
def article19WaterCompliant (areaMaintained unauthorizedReduction unauthorizedRepurposing clean : Bool) : Bool :=
  areaMaintained && !unauthorizedReduction && !unauthorizedRepurposing && clean

theorem article19_area_loss_fails (reduction repurposing clean : Bool) :
    article19WaterCompliant false reduction repurposing clean = false := by
  rfl

example : article19WaterCompliant true false false true = true := by decide
example : article19WaterCompliant true false true true = false := by decide

/- 原文
第二十条　公园入口处应当设置游园示意图、公园简介、游园须知、禁止行为警示标识;园内各路口应当设置引导标识;园内危险区域应当设置警示标识;园内健身、游乐等设施应当设置安全提示标识。
园内各类标识应当规范清晰、整洁完备，标识文字应当用规范的汉字，可以根据需要增加外文标识。
-/

/- 公园入口标识及文字要求。入口应有游园示意图、公园简介、游园须知和禁止行为警示标识，标识应当规范清晰、整洁完备，文字使用规范汉字。 -/
def article20EntranceCompliant
    (map introduction visitorNotice prohibitionSign tidyClear standardChinese : Bool) : Bool :=
  map && introduction && visitorNotice && prohibitionSign && tidyClear && standardChinese

theorem article20_foreign_text_cannot_substitute :
    article20EntranceCompliant true true true true true false = false := by
  decide

example : article20EntranceCompliant true true true true true true = true := by decide
example : article20EntranceCompliant true true false true true true = false := by decide

/- 原文
第三十四条　除老、幼、病、残等专用非机动车，执行公务的公安、消防、救护、抢险等特种车辆，公园的作业车辆外，其他车辆不得进入公园。
-/

/- 车辆入园禁令的例外。供老幼病残等使用的专用非机动车、执行公务的特种车辆和公园作业车辆不受本条入园禁令。 -/
def article34Exempt (dedicatedNonMotor specialVehicle onOfficialDuty parkWork : Bool) : Bool :=
  dedicatedNonMotor || (specialVehicle && onOfficialDuty) || parkWork

theorem article34_special_vehicle_off_duty_barred :
    article34Exempt false true false false = false := by decide

example : article34Exempt false true true false = true := by decide
example : article34Exempt false false false false = false := by decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市城市公园条例»
