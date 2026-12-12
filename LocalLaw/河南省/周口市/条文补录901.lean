import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第二十二条（节选）　特种设备安全监督主管部门可以提供电梯安全运行必需的技术指导和服务。
主体许可行为
-/
def check_088736a29cc9_22 : Rule := ⟨.may, none, some "特种设备安全监督主管部门", "提供电梯安全运行必需的技术指导和服务"⟩
theorem rule_088736a29cc9_22 (x : Request) :
    basis check_088736a29cc9_22 x = .allowed ↔ established check_088736a29cc9_22 x :=
  basis_iff check_088736a29cc9_22 x
example : tests check_088736a29cc9_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十一条（节选）　市人民政府有关部门、县人民政府可以将部分行政职权委托管委会行使。
主体许可行为
-/
def check_35dabc10bc83_11 : Rule := ⟨.may, none, some "市人民政府有关部门、县人民政府", "将部分行政职权委托管委会行使"⟩
theorem rule_35dabc10bc83_11 (x : Request) :
    basis check_35dabc10bc83_11 x = .allowed ↔ established check_35dabc10bc83_11 x :=
  basis_iff check_35dabc10bc83_11 x
example : tests check_35dabc10bc83_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
