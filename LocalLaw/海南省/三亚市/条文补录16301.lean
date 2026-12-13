import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第二十六条（节选）　住客登记入住后，除下列情形外，未经住客允许，任何人不得擅自进入住客房间或者以其他方式影响住客住宿：（一）遇到可能危及住客人身、财产安全的紧急情况的；（二）国家机关工作人员依法执行公务的；
按引导语核对前两项的归属
-/
def check_c97512fdbe0e_26 : Rule :=
  ⟨"住客登记入住后，除下列情形外，未经住客允许，任何人不得擅自进入住客房间或者以其他方式影响住客住宿", .member, "遇到可能危及住客人身、财产安全的紧急情况的", "国家机关工作人员依法执行公务的"⟩
theorem rule_c97512fdbe0e_26 (e : Evidence) (i : Position) :
    review check_c97512fdbe0e_26 e i = .listed ↔
    e.applies check_c97512fdbe0e_26 i (words check_c97512fdbe0e_26 i) = .yes ∧
    e.fact check_c97512fdbe0e_26 i (words check_c97512fdbe0e_26 i) = .yes :=
  positive_iff check_c97512fdbe0e_26 e i
example : tests check_c97512fdbe0e_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十六条（节选）　电梯使用单位按照下列原则确定：（一）新安装的电梯未移交所有权人的，建设单位为使用单位；（二）电梯所有权单一，自行管理的，电梯所有权人为使用单位；委托物业服务人等市场主体管理的，受委托方为使用单位；
按引导语核对前两项的归属
-/
def check_c81e1785719e_16 : Rule :=
  ⟨"电梯使用单位按照下列原则确定", .member, "新安装的电梯未移交所有权人的，建设单位为使用单位", "电梯所有权单一，自行管理的，电梯所有权人为使用单位；委托物业服务人等市场主体管理的，受委托方为使用单位"⟩
theorem rule_c81e1785719e_16 (e : Evidence) (i : Position) :
    review check_c81e1785719e_16 e i = .listed ↔
    e.applies check_c81e1785719e_16 i (words check_c81e1785719e_16 i) = .yes ∧
    e.fact check_c81e1785719e_16 i (words check_c81e1785719e_16 i) = .yes :=
  positive_iff check_c81e1785719e_16 e i
example : tests check_c81e1785719e_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第二十五条（节选）　电梯维护保养单位和电梯检验、检测机构发现有下列影响电梯安全使用情形之一的，应当及时告知电梯使用单位停止使用电梯或者采取其他安全措施，并向市场监督管理部门报告：（一）使用未办理使用登记或者已经报停、注销使用登记证书电梯的；（二）电梯未经定期检验、自行检测或者定期检验、自行检测不合格，仍继续使用的；
按引导语核对前两项的归属
-/
def check_c81e1785719e_25 : Rule :=
  ⟨"电梯维护保养单位和电梯检验、检测机构发现有下列影响电梯安全使用情形之一的，应当及时告知电梯使用单位停止使用电梯或者采取其他安全措施，并向市场监督管理部门报告", .member, "使用未办理使用登记或者已经报停、注销使用登记证书电梯的", "电梯未经定期检验、自行检测或者定期检验、自行检测不合格，仍继续使用的"⟩
theorem rule_c81e1785719e_25 (e : Evidence) (i : Position) :
    review check_c81e1785719e_25 e i = .listed ↔
    e.applies check_c81e1785719e_25 i (words check_c81e1785719e_25 i) = .yes ∧
    e.fact check_c81e1785719e_25 i (words check_c81e1785719e_25 i) = .yes :=
  positive_iff check_c81e1785719e_25 e i
example : tests check_c81e1785719e_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
