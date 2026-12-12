import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十二条（节选）　为了维护法制统一和适应改革发展的需要，有下列情形之一的，市人民代表大会常务委员会应当组织地方性法规清理：（一）上位法制定、修改或者废止后，地方性法规与上位法不一致的；（二）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会要求进行清理的；（三）国家政策发生重大调整或者管理体制、管理事项发生重大变化的；（四）地方性法规实施的客观条件发生重大变化的；（五）其他需要清理的情形。
列举情形择一核对
-/
def check_36473c9b213a_62 : Rule := ⟨"为了维护法制统一和适应改革发展的需要，有", "下列情形之一的，市人民代表大会常务委员会应当组织地方性法规清理",
    "上位法制定、修改或者废止后，地方性法规与上位法不一致的", "全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会要求进行清理的", ["国家政策发生重大调整或者管理体制、管理事项发生重大变化的", "地方性法规实施的客观条件发生重大变化的", "其他需要清理的情形"], some "其他需要清理的情形"⟩
theorem rule_36473c9b213a_62 (e : Evidence) :
    review check_36473c9b213a_62 e = .triggered ↔ hit check_36473c9b213a_62 e :=
  hit_iff check_36473c9b213a_62 e
example : tests check_36473c9b213a_62 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十五条（节选）　在特许经营期限内，管道燃气经营企业有下列情形之一的，燃气管理部门报本级人民政府批准，可以终止特许经营协议，并组织实施临时接管：（一）转让、出租、质押特许经营权的；（二）存在重大事故隐患且拒不整改的；（三）对发生重大、特别重大生产安全事故负有责任的；（四）擅自停业、歇业，严重影响社会公共利益和公共安全的；（五）法律、法规规定和特许经营协议规定可以终止的其他情形。
列举情形择一核对
-/
def check_02cc5790fb53_15 : Rule := ⟨"在特许经营期限内，管道燃气经营企业有", "下列情形之一的，燃气管理部门报本级人民政府批准，可以终止特许经营协议，并组织实施临时接管",
    "转让、出租、质押特许经营权的", "存在重大事故隐患且拒不整改的", ["对发生重大、特别重大生产安全事故负有责任的", "擅自停业、歇业，严重影响社会公共利益和公共安全的", "法律、法规规定和特许经营协议规定可以终止的其他情形"], some "法律、法规规定和特许经营协议规定可以终止的其他情形"⟩
theorem rule_02cc5790fb53_15 (e : Evidence) :
    review check_02cc5790fb53_15 e = .triggered ↔ hit check_02cc5790fb53_15 e :=
  hit_iff check_02cc5790fb53_15 e
example : tests check_02cc5790fb53_15 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
