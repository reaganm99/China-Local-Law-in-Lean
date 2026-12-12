import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十二条（节选）　各级人民政府应当加强下列农村人居环境基础设施建设：（一）生活垃圾、生活污水、厕所粪污治理设施；（二）道路、绿化设施；（三）文化、体育、娱乐设施；（四）其他农村人居环境基础设施。
清单义务适用
-/
def check_83908b107ac3_12 : Rule := ⟨.duty, "各级人民政府应当加强下列农村人居环境基础设施建设：", ["生活垃圾、生活污水、厕所粪污治理设施", "道路、绿化设施", "文化、体育、娱乐设施", "其他农村人居环境基础设施"]⟩
theorem rule_83908b107ac3_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_83908b107ac3_12.items[k]? = some s) (a : eligible e s) :
    review check_83908b107ac3_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_83908b107ac3_12 e k s h a
example : tests check_83908b107ac3_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十四条（节选）　城市管理部门在执法过程中，依法可以采取以下措施：（一）进入现场进行检查、勘查（验），要求相关单位和个人说明情况，提供有关资料；（二）查阅、调阅、复制、拍摄有关证据材料；（三）法律、法规、规章规定的其他措施。
清单许可适用
-/
def check_4142b0dcd456_64 : Rule := ⟨.option, "城市管理部门在执法过程中，依法可以采取以下措施：", ["进入现场进行检查、勘查（验），要求相关单位和个人说明情况，提供有关资料", "查阅、调阅、复制、拍摄有关证据材料", "法律、法规、规章规定的其他措施"]⟩
theorem rule_4142b0dcd456_64 (e : Evidence) (k : Nat) (s : String)
    (h : check_4142b0dcd456_64.items[k]? = some s) (a : eligible e s) :
    review check_4142b0dcd456_64 e (k+1) = resolve .option (e.acted s) :=
  applicable check_4142b0dcd456_64 e k s h a
example : tests check_4142b0dcd456_64 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十条（节选）　市大运河岸线保护利用规划应当明确以下内容：（一）大运河岸线保护和利用的原则、目标和任务；（二）大运河岸线的布局和功能区划；（三）大运河岸线的具体区域和红线范围；（四）重点保护的大运河岸线区域；（五）大运河岸线的保护措施；（六）其他应当纳入市大运河岸线保护利用规划的内容。
清单义务适用
-/
def check_461c8651c8b6_10 : Rule := ⟨.duty, "市大运河岸线保护利用规划应当明确以下内容：", ["大运河岸线保护和利用的原则、目标和任务", "大运河岸线的布局和功能区划", "大运河岸线的具体区域和红线范围", "重点保护的大运河岸线区域", "大运河岸线的保护措施", "其他应当纳入市大运河岸线保护利用规划的内容"]⟩
theorem rule_461c8651c8b6_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_461c8651c8b6_10.items[k]? = some s) (a : eligible e s) :
    review check_461c8651c8b6_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_461c8651c8b6_10 e k s h a
example : tests check_461c8651c8b6_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第九条（节选）　电梯制造单位应当履行下列电梯安全义务：（一）向电梯使用单位提供必需的电梯备品备件、技术培训和其他技术帮助；（二）不得设置技术障碍影响电梯正常运行；（三）配合特种设备安全监督管理部门调取电梯运行参数和故障记录等信息；（四）法律法规、安全技术规范及相关标准规定的其他义务。
清单义务适用
-/
def check_a42c22527636_9 : Rule := ⟨.duty, "电梯制造单位应当履行下列电梯安全义务：", ["向电梯使用单位提供必需的电梯备品备件、技术培训和其他技术帮助", "不得设置技术障碍影响电梯正常运行", "配合特种设备安全监督管理部门调取电梯运行参数和故障记录等信息", "法律法规、安全技术规范及相关标准规定的其他义务"]⟩
theorem rule_a42c22527636_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_a42c22527636_9.items[k]? = some s) (a : eligible e s) :
    review check_a42c22527636_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a42c22527636_9 e k s h a
example : tests check_a42c22527636_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
