import Std

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2024-05-31，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
-/

namespace LocalLaw.«浙江省».«本级».«浙江省高质量发展建设共同富裕示范区促进条例»

/- 原文
第三十九条　示范区建设应当健全为民办实事长效机制，按照城乡一体、全民覆盖、均衡发展、普惠共享的要求，增强公共服务均衡性和可及性，促进公共服务优质共享。
-/

/- 为民办实事长效机制的公共服务要求。四项公共服务要求均须纳入机制 -/
def publicServiceRequirements (urbanRuralIntegration universalCoverage balancedDevelopment inclusiveSharing : Bool) : Bool :=
  urbanRuralIntegration && universalCoverage && balancedDevelopment && inclusiveSharing

theorem publicServiceIncludesSharing (a b c d : Bool)
    (h : publicServiceRequirements a b c d = true) : d = true := by
  cases d <;> simp [publicServiceRequirements] at h ⊢

example : publicServiceRequirements true true true true = true := by decide
example : publicServiceRequirements true true true false = false := by decide

/- 原文
第六十八条　示范区建设应当坚持全过程人民民主，健全吸纳民意、汇集民智工作机制，完善民主民意表达平台和载体，保障人民知情权、表达权、参与权、监督权。
-/

/- 人民民主权利保障。四项权利均列入保障范围 -/
def democraticRightsProtected (informed expression participation oversight : Bool) : Bool :=
  informed && expression && participation && oversight

theorem democraticRightsIncludeOversight (a b c d : Bool)
    (h : democraticRightsProtected a b c d = true) : d = true := by
  cases d <;> simp [democraticRightsProtected] at h ⊢

example : democraticRightsProtected true true true true = true := by decide
example : democraticRightsProtected true false true true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省高质量发展建设共同富裕示范区促进条例»
