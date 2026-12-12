import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第六条（节选）　县（市、区）人均体育场地面积应当符合国家和省的有关规定。
规定要求核对
-/
def check_fa5b38d0eb39_6 : Rule := ⟨.provisions, "县（市、区）人均体育场地面积", "符合", "国家和省的有关规定", []⟩
theorem rule_fa5b38d0eb39_6 (e : Evidence) :
    review check_fa5b38d0eb39_6 e = .unmet ↔ gap check_fa5b38d0eb39_6 e :=
  gap_iff check_fa5b38d0eb39_6 e
example : tests check_fa5b38d0eb39_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第七条（节选）　公共文化设施建设应当符合国家和省有关标准。
标准规范核对
-/
def check_261dd8764af0_7 : Rule := ⟨.technical, "公共文化设施建设", "符合", "国家和省有关标准", []⟩
theorem rule_261dd8764af0_7 (e : Evidence) :
    review check_261dd8764af0_7 e = .unmet ↔ gap check_261dd8764af0_7 e :=
  gap_iff check_261dd8764af0_7 e
example : tests check_261dd8764af0_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第九条（节选）　南湖范围内建设工程项目的选址和设计方案应当符合南湖保护规划。
规划方案核对
-/
def check_44e3c0022ed4_9 : Rule := ⟨.planning, "南湖范围内建设工程项目的选址和设计方案", "符合", "南湖保护规划", []⟩
theorem rule_44e3c0022ed4_9 (e : Evidence) :
    review check_44e3c0022ed4_9 e = .unmet ↔ gap check_44e3c0022ed4_9 e :=
  gap_iff check_44e3c0022ed4_9 e
example : tests check_44e3c0022ed4_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第九条（节选）　古树名木的保护应当执行法律、法规和国家、省的有关规定。
规定要求核对
-/
def check_410af4dcbffe_9 : Rule := ⟨.provisions, "古树名木的保护", "执行", "法律、法规和国家、省的有关规定", []⟩
theorem rule_410af4dcbffe_9 (e : Evidence) :
    review check_410af4dcbffe_9 e = .unmet ↔ gap check_410af4dcbffe_9 e :=
  gap_iff check_410af4dcbffe_9 e
example : tests check_410af4dcbffe_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第九条（节选）　市大运河遗产保护规划应当符合国家大运河遗产保护与管理总体规划、浙江省大运河世界文化遗产保护规划，
规划方案核对
-/
def check_0731239c3c7e_9 : Rule := ⟨.planning, "市大运河遗产保护规划", "符合", "国家大运河遗产保护与管理总体规划、浙江省大运河世界文化遗产保护规划", []⟩
theorem rule_0731239c3c7e_9 (e : Evidence) :
    review check_0731239c3c7e_9 e = .unmet ↔ gap check_0731239c3c7e_9 e :=
  gap_iff check_0731239c3c7e_9 e
example : tests check_0731239c3c7e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
原文节选
第三条（节选）　智能网联车辆道路测试与应用促进工作，应当坚持安全有序、创新发展、包容审慎、开放合作的原则。
并列原则核对
-/
def check_2a059e1b9798_3 : Rule := ⟨.principles, "智能网联车辆道路测试与应用促进工作，", "坚持", "安全有序", ["创新发展", "包容审慎", "开放合作"]⟩
theorem rule_2a059e1b9798_3 (e : Evidence) :
    review check_2a059e1b9798_3 e = .unmet ↔ gap check_2a059e1b9798_3 e :=
  gap_iff check_2a059e1b9798_3 e
example : tests check_2a059e1b9798_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第十二条（节选）　实行市场调节价管理的停车场，运营主体应当遵循市场规律和合法、公平及诚实信用原则确定收费标准。
标准规范核对
-/
def check_b6589fee1801_12 : Rule := ⟨.technical, "实行市场调节价管理的停车场，运营主体", "遵循", "市场规律和合法、公平及诚实信用原则确定收费标准", []⟩
theorem rule_b6589fee1801_12 (e : Evidence) :
    review check_b6589fee1801_12 e = .unmet ↔ gap check_b6589fee1801_12 e :=
  gap_iff check_b6589fee1801_12 e
example : tests check_b6589fee1801_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文节选
第三条（节选）　开展综合查一次，应当遵循依法实施、规范有序、协同高效、公开透明的原则，
并列原则核对
-/
def check_67aa02b4bbb1_3 : Rule := ⟨.principles, "开展综合查一次，", "遵循", "依法实施", ["规范有序", "协同高效", "公开透明"]⟩
theorem rule_67aa02b4bbb1_3 (e : Evidence) :
    review check_67aa02b4bbb1_3 e = .unmet ↔ gap check_67aa02b4bbb1_3 e :=
  gap_iff check_67aa02b4bbb1_3 e
example : tests check_67aa02b4bbb1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第三条（节选）　西塘古镇保护应当遵循科学规划、严格保护、依法管理、有效利用的原则。
并列原则核对
-/
def check_91d68ef1e1d6_3 : Rule := ⟨.principles, "西塘古镇保护", "遵循", "科学规划", ["严格保护", "依法管理", "有效利用"]⟩
theorem rule_91d68ef1e1d6_3 (e : Evidence) :
    review check_91d68ef1e1d6_3 e = .unmet ↔ gap check_91d68ef1e1d6_3 e :=
  gap_iff check_91d68ef1e1d6_3 e
example : tests check_91d68ef1e1d6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
