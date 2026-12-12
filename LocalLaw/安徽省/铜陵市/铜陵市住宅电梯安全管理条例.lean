import Std

/- 《铜陵市住宅电梯安全管理条例》
国家库镜像公布日 2021-10-25，施行日 2021-10-25
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d2b5f709a0449
从接到乘客被困电梯报告起计，城市建成区或枞阳县枞阳镇的到场时限为三十分钟。
假定已确定主体、事件和起算点。仅检验按整秒计的到场时限，端点包括在内。所列两区域以外不从该项推导到场期限。
-/

namespace LocalLaw.«安徽省».«铜陵市».«电梯到场时间»

/- 原文 · 第二十条（全文）
第二十条　维护保养单位应当遵守下列规定:
（一）应当建立区域住宅电梯救援网络，实现快速专业救援；
（二）维护保养现场作业人员应当至少有一人具有相应资格；
（三）对住宅电梯应当至少每十五日进行一次清洁、润滑、调整和检查，建立每部住宅电梯的维护保养记录，维护保养记录应当经住宅电梯使用单位安全管理人员签字确认，并归入电梯技术档案，档案至少保存四年；
（四）发现事故隐患的应当及时采取措施予以消除，难以消除的，应当及时书面通知住宅电梯使用单位暂停使用电梯；发现严重事故隐患的应当同时向特种设备安全监督管理部门报告；
（五）不得转包、分包或者变相转包、分包维护保养业务；
（六）接到乘客被困电梯报告后，电梯维护保养单位的作业人员应当迅速赶赴现场实施救援，城市建成区和枞阳县枞阳镇范围内抵达时间不得超过三十分钟；
（七）法律、法规、安全技术规范的其他规定。
-/
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def namedArea (builtUp zongyangTown : Bool) : Bool := builtUp || zongyangTown
example : namedArea false true = true ∧ namedArea false false = false := by decide

end LocalLaw.«安徽省».«铜陵市».«电梯到场时间»
