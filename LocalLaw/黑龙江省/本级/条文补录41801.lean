import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第四十条（节选）　对涉及国家秘密、安全和利益的单位或者场所，国家在安全技术防范产品的选择、使用或者安全技术防范系统的设计、安装、运营服务等方面有规定的，从其规定。
国家规定的优先适用
-/
-- 国家规定的优先适用。只核对法定单位场所、事项范围及相关国家规定存在三项前提。
def nationalRule_4291c2ce2b84_40 (coveredLocation listedSubject nationalRuleExists : Bool)  : Bool :=
  coveredLocation && listedSubject && nationalRuleExists
theorem rule_4291c2ce2b84_40 : nationalRule_4291c2ce2b84_40 true true true = true ∧ nationalRule_4291c2ce2b84_40 false true true = false := by decide
example : nationalRule_4291c2ce2b84_40 true true true = true := by decide
example : nationalRule_4291c2ce2b84_40 false true true = false := by decide
example : nationalRule_4291c2ce2b84_40 true false true = false := by decide
example : nationalRule_4291c2ce2b84_40 true true false = false := by decide

end LocalLaw.Supplement
