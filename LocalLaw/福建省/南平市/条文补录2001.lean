import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第九条（节选）　个人科技特派员应当具备以下基本条件：（一）具有良好的政治素质，身心健康、吃苦耐劳、遵纪守法、诚实守信、廉洁奉公；（二）具备创新创业的积极性、主动性，有较强的事业心、责任感、使命感；（三）具备与服务领域相适应的专业技术和知识能力；（四）具有中级及以上技术职称或者同等专业技术水平。
清单义务适用
-/
def check_1337f75b0e61_9 : Rule := ⟨.duty, "个人科技特派员应当具备以下基本条件：", ["具有良好的政治素质，身心健康、吃苦耐劳、遵纪守法、诚实守信、廉洁奉公", "具备创新创业的积极性、主动性，有较强的事业心、责任感、使命感", "具备与服务领域相适应的专业技术和知识能力", "具有中级及以上技术职称或者同等专业技术水平"]⟩
theorem rule_1337f75b0e61_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_1337f75b0e61_9.items[k]? = some s) (a : eligible e s) :
    review check_1337f75b0e61_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1337f75b0e61_9 e k s h a
example : tests check_1337f75b0e61_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第九条（节选）　专项规划应当明确下列内容：（一）户外广告设施设置的总体布局和控制目标；（二）户外广告设施设置的原则和类型；（三）户外广告设施设置的禁设区和严控区；（四）重要节点及风貌特色的规划指引；（五）公益广告设施设置的比例、区位以及其他要求。
清单义务适用
-/
def check_2d0f699c5cce_9 : Rule := ⟨.duty, "专项规划应当明确下列内容：", ["户外广告设施设置的总体布局和控制目标", "户外广告设施设置的原则和类型", "户外广告设施设置的禁设区和严控区", "重要节点及风貌特色的规划指引", "公益广告设施设置的比例、区位以及其他要求"]⟩
theorem rule_2d0f699c5cce_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_2d0f699c5cce_9.items[k]? = some s) (a : eligible e s) :
    review check_2d0f699c5cce_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2d0f699c5cce_9 e k s h a
example : tests check_2d0f699c5cce_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
