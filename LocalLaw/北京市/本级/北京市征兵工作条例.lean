import Std

/- 《北京市征兵工作条例》
国家库镜像，施行日 2003-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市征兵工作条例»

/- 原文 · 第四十一条
第四十一条　机关、团体、企业事业单位及其他组织违反本条例有下列行为之一的，由区、县人民政府责令改正，并可以处年优待金标准5倍以上10倍以下罚款；对单位直接负责的主管人员和其他直接责任人员，处2000元以上5000元以下罚款：
（一）拒绝完成征兵任务的；
（二）不按规定组织适龄公民进行兵役登记的；
（三）阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
（四）隐瞒适龄公民人数、弄虚作假或者采用其他手段庇护应征公民逃避服兵役的；
（五）录用或者录取本条例第三十九条第二款规定的应征公民就业、就学的；
（六）拒绝接收、安置退出现役军人的。
-/

/-- 1 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 199999, amount41 1 200000, amount41 1 500000, amount41 1 500001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市征兵工作条例»


/- 《北京市征兵工作条例》
北京市人民代表大会常务委员会 · 施行日 2003-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
-/

namespace LocalLaw.«北京市».«本级».«北京市征兵工作条例».Extra3

/- 原文
第三条　保卫祖国、抵抗侵略是每个公民的神圣职责。依法服兵役是公民的光荣义务。
依法做好征兵工作，是加强部队建设、巩固国防的一项重要任务，是全社会的共同责任。
-/

/- 公民法定义务的主体及法定范围。公民依法负有服兵役义务，依法做好征兵工作为社会共同责任 -/
def lawfulCitizenServiceDuty (citizen statutoryServiceConditions : Bool) : Bool :=
  citizen && statutoryServiceConditions

theorem lawfulCitizenServiceDutyBoundary :
    lawfulCitizenServiceDuty true true = true ∧ lawfulCitizenServiceDuty true false = false := by decide

example : lawfulCitizenServiceDuty true true = true := by decide
example : lawfulCitizenServiceDuty true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市征兵工作条例».Extra3
