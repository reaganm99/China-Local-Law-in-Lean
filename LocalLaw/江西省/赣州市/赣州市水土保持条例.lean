import Std

/- 《赣州市水土保持条例》
赣州市人民代表大会常务委员会 · 索引公布日 2020-05-26，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市水土保持条例»

/- 原文
第一条　为了预防和治理水土流失，保护和合理利用水土资源，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》《江西省实施\<中华人民共和国水土保持法\>办法》等有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 水土保持立法目的。预防和治理属于条例并列的水土保持目的。 -/
def conservationPurposes (prevention remediation : Bool) : Bool :=
  prevention && remediation

theorem conservationPurposesRequiresPrevention (remediation : Bool) : conservationPurposes false remediation = false := rfl

example : conservationPurposes true true = true := rfl
example : conservationPurposes true false = false := rfl

/- 原文
第九条　任何单位和个人不得在下列区域取土、挖砂、采石以及新开垦种植脐橙、油茶等经济林：
（一）县级以上人民政府划定的崩塌、滑坡危险区和泥石流易发区；
（二）小（二）型以上水库周边、赣江及其二级以上支流和东江及其一级支流两岸山坡的水土流失严重、生态脆弱区域；
（三）铁路、高速公路、国道、省道沿线两侧山坡的水土流失严重、生态脆弱区域；
（四）其他水土流失严重、生态脆弱的区域。
在前款规定的区域抢修铁路、公路、水工程等，进行取土、挖砂、采石或者堆放废弃固体物的，生产建设单位事后应当及时采取水土保持措施。
-/

/- 抢修后的水土保持义务。在第一款区域抢修并进行列明作业的，事后应及时采取水土保持措施。 -/
def emergencyRepairMeasures (listedArea emergencyRepair listedWork : Bool) : Bool :=
  listedArea && emergencyRepair && listedWork

theorem emergencyRepairMeasuresRequiresListedArea (emergencyRepair listedWork : Bool) : emergencyRepairMeasures false emergencyRepair listedWork = false := rfl

example : emergencyRepairMeasures true true true = true := rfl
example : emergencyRepairMeasures false true true = false := rfl

/- 原文
第三十二条　违反本条例规定，有下列情形之一的，由市、县级人民政府水行政主管部门责令限期治理；逾期仍不治理的，可以指定有治理能力的单位代为治理，所需费用由违法行为人承担。
（一）开发区内的生产建设单位未履行第十五条规定的水土流失防治责任和义务，造成水土流失，不进行治理的；
（二）开办、从事矿产资源开发、交通工程建设等生产建设项目或者生产建设活动，造成水土流失，不进行治理的。
-/

/- 代为治理费用。适用本条且逾期仍未治理并实际指定代为治理时，费用由违法行为人承担。 -/
def substituteTreatmentCosts (coveredCase overdueUntreated designatedTreatment : Bool) : Bool :=
  coveredCase && overdueUntreated && designatedTreatment

theorem substituteTreatmentCostsRequiresCoveredCase (overdueUntreated designatedTreatment : Bool) : substituteTreatmentCosts false overdueUntreated designatedTreatment = false := rfl

example : substituteTreatmentCosts true true true = true := rfl
example : substituteTreatmentCosts true false true = false := rfl

/- 原文
第三十八条　本条例涉及行政审批事项的许可权已经按照有关规定移交行政审批主管部门的，由行政审批主管部门行使。
-/

/- 行政许可权移交。涉及本条例的许可权已按规定移交时，由行政审批主管部门行使。 -/
def approvalDepartmentExercises (coveredPermit transferredUnderRules : Bool) : Bool :=
  coveredPermit && transferredUnderRules

theorem approvalDepartmentExercisesRequiresCoveredPermit (transferredUnderRules : Bool) : approvalDepartmentExercises false transferredUnderRules = false := rfl

example : approvalDepartmentExercises true true = true := rfl
example : approvalDepartmentExercises true false = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市水土保持条例»
