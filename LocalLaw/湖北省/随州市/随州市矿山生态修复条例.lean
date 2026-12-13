import Std

/- 《随州市矿山生态修复条例》
随州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
-/

namespace LocalLaw.«湖北省».«随州市».«随州市矿山生态修复条例»

/- 原文
第七条　探矿权人在矿产资源勘查活动结束后未申请采矿权的，应当及时对勘查区域进行清理，对废弃的探坑、探井等实施回填、封堵，对破坏的山体、植被等进行修复，消除安全隐患，防止水土流失，保护生态环境。
采矿权人承担矿山生态修复责任，其责任不因采矿权终止而免除。
未取得采矿许可证擅自采矿的或者超越批准的矿区范围采矿的，非法开采行为人除依法承担相应法律责任外，还应当承担生态修复责任。
由于历史原因无法确定修复责任人或者责任人灭失的矿山、政策性关闭时确定由政府修复的矿山（以下统称历史遗留矿山），由矿山所在地的县（市、区）人民政府负责组织实施生态修复。
-/

/- 历史遗留矿山组织修复。无法确定责任人、责任人灭失或政策性关闭时确定由政府修复的，由所在地县级政府组织实施。 -/
def policy_designation_triggers_local_restoration_applies (unknownOwner extinctOwner policyDesignation : Bool) : Bool := unknownOwner || extinctOwner || policyDesignation
theorem policy_designation_triggers_local_restoration  : policy_designation_triggers_local_restoration_applies false false true = true := by simp [policy_designation_triggers_local_restoration_applies]
example : policy_designation_triggers_local_restoration_applies false false true = true := by decide
example : policy_designation_triggers_local_restoration_applies false false false = false := by decide

/- 原文
第八条　矿山生态修复责任人应当采取下列生态修复措施，使矿山地质环境达到稳定、损毁植被得到复绿、土地得到复垦利用、生态系统功能得到恢复和改善：
（一）对矿区及其周边采取清除危岩、削坡减荷、坡面防护、客土喷播、修建挡护设施等措施，消除因开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患；
（二）对可能被损毁的耕地、林地、草地等，进行表土剥离、集中存放，优先用于复垦土地的土壤改良，并采取治理措施处置固体废物，预防或者减少土壤污染；
（三）对矿区及其周边采取修建拦挡坝、截排水沟、集水池、沉砂池和其他废水处理措施等，减少水土流失和环境污染，对生产废水和生活污水经分别处理达标后排放或者回收利用；
（四）对植被破坏后裸露的山体等进行生态复绿，对开采活动造成的岩坑、已经塌陷的采空区进行回填、复垦或者综合利用；
（五）对尾矿库采取防渗漏、防扬散、防溃坝等措施，防止造成环境污染，消除安全隐患，闭库和销库后及时进行土地复垦或者生态复绿；
（六）其他应当采取的生态修复措施。
-/

/- 固体废物治理。矿山生态修复责任人应采取治理措施处置固体废物。 -/
def solid_waste_treatment_follows_responsibility_applies (restorationDuty solidWastePresent : Bool) : Bool := restorationDuty && solidWastePresent
theorem solid_waste_treatment_follows_responsibility (w : Bool) : solid_waste_treatment_follows_responsibility_applies false w = false := by simp [solid_waste_treatment_follows_responsibility_applies]
example : solid_waste_treatment_follows_responsibility_applies true true = true := by decide
example : solid_waste_treatment_follows_responsibility_applies false true = false := by decide

end LocalLaw.«湖北省».«随州市».«随州市矿山生态修复条例»
