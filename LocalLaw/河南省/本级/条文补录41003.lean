import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第九十七条（节选）　本条例规定的业主人数和总人数，按照下列方法认定：业主人数按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算；
业主人数合并计数
-/
-- 业主人数合并计数。仅核对同一买受人的专有部分或建设单位尚未出售或已售未交付部分各作为一组计一人。
def ownerBlocks_f97e84ca3def_97 (sameBuyer unsoldOrUndelivered : Bool) (units persons : Nat) : Bool :=
  decide (0 < units) && (sameBuyer || unsoldOrUndelivered) && persons == 1
theorem rule_f97e84ca3def_97 : ownerBlocks_f97e84ca3def_97 true false 2 1 = true ∧ ownerBlocks_f97e84ca3def_97 true false 2 2 = false := by decide
example : ownerBlocks_f97e84ca3def_97 true false 2 1 = true := by decide
example : ownerBlocks_f97e84ca3def_97 false true 3 1 = true := by decide
example : ownerBlocks_f97e84ca3def_97 true false 2 2 = false := by decide
example : ownerBlocks_f97e84ca3def_97 false true 0 1 = false := by decide
example : ownerBlocks_f97e84ca3def_97 false false 2 1 = false := by decide

end LocalLaw.Supplement
