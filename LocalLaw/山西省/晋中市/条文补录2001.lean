import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第十五条（节选）　办理转移登记时，电动自行车所有人应当向注册登记机关现场交验车辆并提交以下材料：（一）原电动自行车所有人和现电动自行车所有人的身份证明或者统一社会信用代码证书；（二）原电动自行车证、号牌；（三）电动自行车所有权转移的有关证明、凭证。
清单义务适用
-/
def check_3bd5ade0056f_15 : Rule := ⟨.duty, "办理转移登记时，电动自行车所有人应当向注册登记机关现场交验车辆并提交以下材料：", ["原电动自行车所有人和现电动自行车所有人的身份证明或者统一社会信用代码证书", "原电动自行车证、号牌", "电动自行车所有权转移的有关证明、凭证"]⟩
theorem rule_3bd5ade0056f_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bd5ade0056f_15.items[k]? = some s) (a : eligible e s) :
    review check_3bd5ade0056f_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bd5ade0056f_15 e k s h a
example : tests check_3bd5ade0056f_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文节选
第十九条（节选）　市容环境卫生管理部门和其他有关行政主管部门实施监督检查时，可以采取下列措施：（一）查阅、复制有关文件和资料；（二）要求被检查的单位和个人就有关问题做出说明；（三）进入现场检查；（四）责令有关单位和个人改正违法行为。
清单许可适用
-/
def check_ec05bfbecb8b_19 : Rule := ⟨.option, "市容环境卫生管理部门和其他有关行政主管部门实施监督检查时，可以采取下列措施：", ["查阅、复制有关文件和资料", "要求被检查的单位和个人就有关问题做出说明", "进入现场检查", "责令有关单位和个人改正违法行为"]⟩
theorem rule_ec05bfbecb8b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_ec05bfbecb8b_19.items[k]? = some s) (a : eligible e s) :
    review check_ec05bfbecb8b_19 e (k+1) = resolve .option (e.acted s) :=
  applicable check_ec05bfbecb8b_19 e k s h a
example : tests check_ec05bfbecb8b_19 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
