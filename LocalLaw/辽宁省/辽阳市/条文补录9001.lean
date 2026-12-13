import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文节选
第十六条（节选）　提供公共服务的窗口单位，可以根据业务量和服务对象的需求，鼓励采取延时服务、错时服务、预约服务、上门服务等方式，适时调整服务时间，
列明手段与对应事项核对
-/
def check_f0533ce8fba7_16 : Rule :=
  ⟨"提供公共服务的窗口单位，可以根据业务量和服务对象的需求，鼓励采取", ["延时服务", "错时服务", "预约服务", "上门服务"], "方式", "适时调整服务时间"⟩
theorem rule_f0533ce8fba7_16 (e : Evidence) :
    review check_f0533ce8fba7_16 e = .listed ↔ matched check_f0533ce8fba7_16 e :=
  listed_iff check_f0533ce8fba7_16 e
example : tests check_f0533ce8fba7_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
