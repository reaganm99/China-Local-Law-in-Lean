import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第四十条（节选）　承担文明行为促进工作职责的相关部门及其工作人员，在文明行为促进工作中有下列行为之一的，按照管理权限由其上级主管部门、监察机关或者工作人员所在单位责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）不履行或者怠于履行监督管理职责的；（二）未建立完善日常检查制度的；（三）未建立不文明行为投诉、举报、查处制度或者接到投诉、举报后不及时处理的；（四）其他不履行或者不正确履行职责的行为。
列举行为择一核对
-/
def check_26b1e29f03cf_40 : Rule := ⟨"承担文明行为促进工作职责的相关部门及其工作人员，在文明行为促进工作中有", "下列行为之一的，按照管理权限由其上级主管部门、监察机关或者工作人员所在单位责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "不履行或者怠于履行监督管理职责的", "未建立完善日常检查制度的", ["未建立不文明行为投诉、举报、查处制度或者接到投诉、举报后不及时处理的", "其他不履行或者不正确履行职责的行为"], some "其他不履行或者不正确履行职责的行为"⟩
theorem rule_26b1e29f03cf_40 (e : Evidence) :
    review check_26b1e29f03cf_40 e = .triggered ↔ hit check_26b1e29f03cf_40 e :=
  hit_iff check_26b1e29f03cf_40 e
example : tests check_26b1e29f03cf_40 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
