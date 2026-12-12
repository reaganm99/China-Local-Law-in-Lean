import Std

/- 《广西壮族自治区农作物种子管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农作物种子管理条例»

/- 原文
第二十三条　种子生产经营者应当建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，档案记载信息应当连续、完整、真实，保证可追溯。
-/

/- 生产经营档案。生产经营档案应建立并保存，具备规定字段，记载连续、完整、真实并可追溯。 -/
def article23ArchiveCompliant (established retained requiredFields continuous complete truthful traceable : Bool) : Bool :=
  established && retained && requiredFields && continuous && complete && truthful && traceable

theorem archiveFailsWithoutRetention (established requiredFields continuous complete truthful traceable : Bool) :
    article23ArchiveCompliant established false requiredFields continuous complete truthful traceable = false := by
  simp [article23ArchiveCompliant]

example : article23ArchiveCompliant true true true true true true true = true := by decide
example : article23ArchiveCompliant true true true true true false true = false := by decide

/- 原文
第三十七条　违反本条例第二十二条第四款规定，接受无种子生产经营许可证的单位和个人委托，为其销售种子的，由县级以上人民政府农业农村主管部门责令改正，没收违法所得和种子；违法销售的货值金额不足一万元的，并处三千元以上三万元以下罚款；货值金额一万元以上的，并处货值金额三倍以上五倍以下罚款；可以吊销种子生产经营许可证。
-/

/- 未经许可委托销售的罚款。对已构成第二十二条第四款所定违法行为的案件，按货值金额分两档计算罚款区间。 -/
def article37FineRange (goodsValue : Nat) : Nat × Nat :=
  if goodsValue < 10000 then (3000, 30000) else (3 * goodsValue, 5 * goodsValue)

theorem fineAtTenThousand : article37FineRange 10000 = (30000, 50000) := by decide

example : (3000, 30000) = article37FineRange 9999 := by decide
example : article37FineRange 10000 ≠ (3000, 30000) := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农作物种子管理条例»
