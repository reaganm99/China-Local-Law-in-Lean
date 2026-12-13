import Std

/- 《厦门市最低生活保障办法》
厦门市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285da3df1cdc
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da3df1cdc
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市最低生活保障办法»

/- 原文
第二条　具有本市户籍的城乡居民，凡共同生活的家庭成员人均收入低于本市最低生活保障标准、且符合本市最低生活保障家庭财产状况规定的，除本办法另有规定外，均有从户籍所在地人民政府获得基本生活物质帮助的权利。
前款所称的家庭成员包括户籍迁出本市的在校学生。
-/

/- 基本生活物质帮助的一般条件。具有本市户籍且共同生活家庭人均收入严格低于标准、符合家庭财产规定，并无另行规定 -/
def eligibleForBasicAssistance (localHukou meetsAssetRules specialRule : Bool) (income threshold : Nat) : Bool := localHukou && meetsAssetRules && !specialRule && decide (income < threshold)

theorem thresholdEqualityFails (threshold : Nat) : eligibleForBasicAssistance true true false threshold threshold = false := by simp [eligibleForBasicAssistance]

example : eligibleForBasicAssistance true true false 9 10 = true := by decide
example : eligibleForBasicAssistance true true false 10 10 = false := by decide

/- 原文
第三条　最低生活保障制度遵循保障城乡居民基本生活的原则，保障水平与经济、社会发展水平相适应的原则，坚持公开、公平、公正的原则，坚持国家保障与社会帮扶相结合、鼓励劳动自救的方针。
-/

/- 公开公平公正原则。实施最低生活保障制度须遵守公开、公平、公正原则 -/
def observesProceduralPrinciples (openProcess fairProcess impartial : Bool) : Bool := openProcess && fairProcess && impartial

theorem impartialityIsRequired (openProcess fairProcess : Bool) : observesProceduralPrinciples openProcess fairProcess false = false := by cases openProcess <;> cases fairProcess <;> decide

example : observesProceduralPrinciples true true true = true := by decide
example : observesProceduralPrinciples true true false = false := by decide

/- 原文
第十条　以下项目不计入家庭成员收入：
(一)人民政府给予优抚对象享受的抚恤金、补助金，给予老年人、残疾人以及其他特定对象的定期、专项补助和慰问款物；
(二)人民政府及其部门和有关单位对工作、学习优秀者颁发的非报酬性奖金，人民政府及其部门给予对国家、社会作出特殊贡献人员的奖励金和特殊津贴；
(三)职工由单位统一扣缴的社会基本保险费、住房公积金，城乡居民自行缴交的职工基本养老保险费、基本医疗保险费以及居民养老保险费、医疗保险费，城乡居民基础养老金；
(四)因劳动合同解除、终止，职工依照规定所获得的经济补偿金、生活补助费或者一次性安置费中，用于社会保险的部分；
(五)因公(工)负伤、一般人身伤害赔偿中除生活费以外的部分，职工丧葬费以及死亡抚恤金、困难补助金；
(六)因土地被征收而获得的补偿金中用于社会保险和购置安居性质的自住房屋等实际支出的部分；
(七)残疾人劳动收入的百分之三十；
(八)参加居民委员会、村民委员会组织的公益性活动所得；
(九)军队转业、复员、退伍军人领取的一次性安置费；
(十)老年人按照政策规定所享受的高龄补贴；
(十一)因病生活困难而得到人民政府补助和社会捐赠中用于治病支出的部分；因就学困难得到人民政府补助和社会捐赠中用于学业开支的部分；因灾生活困难而得到人民政府补助和社会捐赠中用于住房修复开支的部分；
(十二)其他法律、法规或者市人民政府规定不计入家庭成员收入的。
-/

/- 第七项残疾人劳动收入。以原货币单位的百分之一为计量单位，计算残疾人劳动收入中不计入家庭收入的百分之三十及其余部分 -/
def disabilityIncomeSplit (earned : Nat) : Nat × Nat := (earned * 30, earned * 70)

theorem incomeSplitPreservesTotal (earned : Nat) :
    (disabilityIncomeSplit earned).1 + (disabilityIncomeSplit earned).2 = earned * 100 := by
  simpa [disabilityIncomeSplit] using (Nat.mul_add earned 30 70).symm

example : (disabilityIncomeSplit 10).1 = 300 := by decide
example : (disabilityIncomeSplit 10).1 ≠ 700 := by decide

/- 原文
第二十八条　在最低生活保障管理、服务工作过程中，有下列行为之一的，由上级机关或者所在单位给予批评教育，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
(一)出具不实证明的；
(二)对符合条件的申请人，拒不签署同意享受最低生活保障待遇意见或者不予批准的；对不符合条件的申请人，故意签署同意享受最低生活保障待遇意见的或者予以批准的；
(三)对应当停发最低生活保障补助金而未予停发的；
(四)擅自改变最低生活保障补助金数额的；
(五)玩忽职守，徇私舞弊或者贪污、挪用、扣压、拖欠最低生活保障资金、最低生活保障补助金的。
-/

/- 违规发放管理中上级机关或所在单位的批评教育。出具不实证明、应停发未停发、擅自改变补助金额三种行为各自触发批评教育 -/
def needsManagementCriticism (falseProof missedStop unauthorizedChange : Bool) : Bool := falseProof || missedStop || unauthorizedChange

theorem unauthorizedChangeTriggersCriticism : needsManagementCriticism false false true = true := by decide

example : needsManagementCriticism false true false = true := by decide
example : needsManagementCriticism false false false = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市最低生活保障办法»
