import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第四十五条（节选）　国家机关及其工作人员未按本条例规定履行职责，在文明行为促进工作中有下列行为之一的，由其所在单位、主管部门、上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未依法实施监督管理的；（二）未依法及时受理投诉举报或者未及时进行调查、处理的；（三）对推进文明行为促进工作明显不力的；（四）其他不履行或者不正确履行职责的行为。
列举行为择一核对
-/
def check_614c6c0a2801_45 : Rule := ⟨"国家机关及其工作人员未按本条例规定履行职责，在文明行为促进工作中有", "下列行为之一的，由其所在单位、主管部门、上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "未依法实施监督管理的", "未依法及时受理投诉举报或者未及时进行调查、处理的", ["对推进文明行为促进工作明显不力的", "其他不履行或者不正确履行职责的行为"], some "其他不履行或者不正确履行职责的行为"⟩
theorem rule_614c6c0a2801_45 (e : Evidence) :
    review check_614c6c0a2801_45 e = .triggered ↔ hit check_614c6c0a2801_45 e :=
  hit_iff check_614c6c0a2801_45 e
example : tests check_614c6c0a2801_45 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
