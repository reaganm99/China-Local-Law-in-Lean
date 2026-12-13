import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十四条（节选）　除开发住宅区项目外，其他工程建设项目的附属绿地面积，因公共设施改造、历史文化建筑修复等特殊情况，达不到国家和省有关规定和标准的，经市人民政府批准，建设单位可以按照就近等值原则进行异地补建。
可选事项明示除外核对
-/
def check_cbc12a4c2d66_14 : Rule :=
  ⟨"其他工程建设项目的附属绿地面积，因公共设施改造、历史文化建筑修复等特殊情况，达不到国家和省有关规定和标准的，经市人民政府批准，建设单位", .option, "按照就近等值原则进行异地补建", "开发住宅区项目"⟩
theorem rule_cbc12a4c2d66_14 (e : Evidence) :
    (review check_cbc12a4c2d66_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_cbc12a4c2d66_14.exception = .yes) ∧
    (review check_cbc12a4c2d66_14 e = ordinary check_cbc12a4c2d66_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_cbc12a4c2d66_14.exception = .no ∧ e.happened check_cbc12a4c2d66_14.action = .yes) :=
  ⟨exception_iff check_cbc12a4c2d66_14 e, main_iff check_cbc12a4c2d66_14 e⟩
example : tests check_cbc12a4c2d66_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement
