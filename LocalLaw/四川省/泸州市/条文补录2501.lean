import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十五条（节选）　建筑垃圾消纳场的设置人，应当按照规定设置并有效使用硬质密闭围挡、沉砂池、洒水抑尘、车辆冲洗等设施设备，
行动与明示依据核对
-/
def check_e4c724de63d9_35 : Rule := ⟨"建筑垃圾消纳场的设置人，", .reference, "按照规定", "设置并有效使用硬质密闭围挡、沉砂池、洒水抑尘、车辆冲洗等设施设备"⟩
theorem rule_e4c724de63d9_35 (e : Evidence) :
    review check_e4c724de63d9_35 e = .met ↔ fulfilled check_e4c724de63d9_35 e :=
  met_iff check_e4c724de63d9_35 e
example : tests check_e4c724de63d9_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十条（节选）　广播、电视、报刊、网络平台和手机客户端等大众传播媒介应当积极开展文明行为宣传工作，
办理程度核对
-/
def check_7271edafc76c_20 : Rule := ⟨"广播、电视、报刊、网络平台和手机客户端等大众传播媒介", .quality, "积极", "开展文明行为宣传工作"⟩
theorem rule_7271edafc76c_20 (e : Evidence) :
    review check_7271edafc76c_20 e = .met ↔ fulfilled check_7271edafc76c_20 e :=
  met_iff check_7271edafc76c_20 e
example : tests check_7271edafc76c_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十一条（节选）　国家机关、企业事业单位、社会团体、其他组织和公民应当积极参与文明城市、文明单位、文明村镇（社区）、文明校园、文明家庭等各类群众性精神文明创建活动。
办理程度核对
-/
def check_7271edafc76c_21 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和公民", .quality, "积极", "参与文明城市、文明单位、文明村镇（社区）、文明校园、文明家庭等各类群众性精神文明创建活动"⟩
theorem rule_7271edafc76c_21 (e : Evidence) :
    review check_7271edafc76c_21 e = .met ↔ fulfilled check_7271edafc76c_21 e :=
  met_iff check_7271edafc76c_21 e
example : tests check_7271edafc76c_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第三十九条（节选）　酒类行业协会、文化遗产保护组织等依法成立的社会团体应当积极引导成员单位和个人保护、创新和发展泸州白酒历史文化。
办理程度核对
-/
def check_98c468a8704c_39 : Rule := ⟨"酒类行业协会、文化遗产保护组织等依法成立的社会团体", .quality, "积极", "引导成员单位和个人保护、创新和发展泸州白酒历史文化"⟩
theorem rule_98c468a8704c_39 (e : Evidence) :
    review check_98c468a8704c_39 e = .met ↔ fulfilled check_98c468a8704c_39 e :=
  met_iff check_98c468a8704c_39 e
example : tests check_98c468a8704c_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
