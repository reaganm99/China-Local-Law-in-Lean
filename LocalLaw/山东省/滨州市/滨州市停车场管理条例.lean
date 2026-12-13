import Std

/- 《滨州市停车场管理条例》
滨州市人民代表大会常务委员会 · 索引公布日 2021-08-05，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市停车场管理条例»

/- 原文
第三条　本条例所称停车场是指供机动车停放的室内或者露天场所，包括公共停车场、专用停车场和道路停车泊位。公交车、货车和危险物品等专业运输车辆停车场除外。
公共停车场，是指在城区道路外，为社会公众提供停车服务的场所，包括独立建设的公共停车场和建设项目配建的作为公共服务设施的停车场。
专用停车场，是指在城区道路外，为本单位、本住宅区车辆提供停车服务的场所，包括建设项目配建的专用停车场、建筑区划内共有部分施划的停车位等。
道路停车泊位是指城区道路两侧路沿石之间划设的供机动车临时停放的场所。
-/

/- 条例所称停车场的范围。供机动车停放的室内或露天场所纳入范围，专业运输车辆停车场除外。 -/
def parkingSiteInScope (motorVehicleParking professionalTransport : Bool) : Bool :=
  motorVehicleParking && !professionalTransport
theorem professionalTransportExcluded (motorVehicleParking : Bool) :
    parkingSiteInScope motorVehicleParking true = false := by cases motorVehicleParking <;> decide
example : parkingSiteInScope true false = true := by decide
example : parkingSiteInScope false false = false := by decide

/- 原文
第十五条　停车场管理者应当遵守下列规定：
1.  在出入口显著位置设置停车场标志和信息公示牌；
（二）按照国家标准和设计规范施划泊位线，配备停车诱导系统，配置必要的通风、照明、排水、通讯、消防等设施；
（三）按照有关规范要求，安装视频监控、出入口控制、车牌识别等安全技防设施，并保障其安全运行；
（四）配备相应的管理人员，负责进出车辆登记，维护停车秩序；
（五）安装智能化停车设施、设备，并与停车信息系统相互连通；
（六）做好停车场日常管理和养护，保持停车场环境卫生整洁，确保各项设施完好齐全、运行正常；
（七）做好停车场的安全防范工作，不得在地下停车场设置机动车保养维修场所，不得经营、存放易燃易爆等危险品；
（八）禁止载有易燃、易爆、有毒等危险品的车辆入场停放；
（九）依法应当遵守的其他规定。
-/

/- 出入口标志及公示牌。停车场管理者应在出入口显著位置设置停车场标志和信息公示牌。 -/
def entranceNoticeComplete (prominent sign infoBoard : Bool) : Bool :=
  prominent && sign && infoBoard
theorem informationBoardRequired (prominent sign : Bool) :
    entranceNoticeComplete prominent sign false = false := by cases prominent <;> cases sign <;> decide
example : entranceNoticeComplete true true true = true := by decide
example : entranceNoticeComplete false true true = false := by decide

/- 原文
第二十四条　违反本条例第二十二条规定，在城区道路路沿石至两侧合法建筑物之间区域未将机动车停放到停车泊位标线内的，由城市管理部门指出违法行为，给予警告、令其立即驶离；机动车驾驶人拒绝立即驶离或者不在现场，妨碍其他车辆、行人通行的，处一百元罚款。
-/

/- 停车越线妨碍通行的罚款。指定区域超出停车泊位标线，妨碍通行，且驾驶人拒绝立即驶离或不在场时处百元罚款。 -/
def fineAmount (coveredViolation obstructs refused absent : Bool) : Nat :=
  if coveredViolation && obstructs && (refused || absent) then 100 else 0
theorem absentDriverFine (refused : Bool) :
    fineAmount true true refused true = 100 := by cases refused <;> decide
example : fineAmount true true true false = 100 := by decide
example : fineAmount true false true false = 0 := by decide

end LocalLaw.«山东省».«滨州市».«滨州市停车场管理条例»
