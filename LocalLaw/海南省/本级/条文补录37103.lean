import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第十八条（节选）　政务部门通过全省统一的政务信息资源共享开放基础设施获取的政务信息资源，与纸质文书具有同等效力。
政务信息资源与纸质文书的效力
-/
-- 限政务部门从指定平台获取的信息资源，核对相应纸质文书与该资源的效力类别。
def informationParity_9693e8ff41f2_18 (governmentAgency provincialPlatform : Bool) (dataRank paperRank : Nat) : Bool :=
  governmentAgency && provincialPlatform && dataRank == paperRank
theorem rule_9693e8ff41f2_18 : informationParity_9693e8ff41f2_18 true true 2 2 = true ∧ informationParity_9693e8ff41f2_18 false true 2 2 = false := by decide
example : informationParity_9693e8ff41f2_18 true true 2 2 = true := by decide
example : informationParity_9693e8ff41f2_18 false true 2 2 = false := by decide
example : informationParity_9693e8ff41f2_18 true false 2 2 = false := by decide
example : informationParity_9693e8ff41f2_18 true true 3 2 = false := by decide

end LocalLaw.Supplement
