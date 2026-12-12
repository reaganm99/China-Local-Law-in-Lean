import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三十七条（节选）　有关单位及其工作人员在文明行为促进工作中有下列行为之一的，由其所在单位或者上级主管部门、监察机关责令改正，批评教育；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）在各类群众性文明创建活动中不履行或者不正确履行职责的；（二）对有关设施疏于管理和维护，致使该设施残缺或者丧失功能的；（三）未依法及时受理举报或者不及时对举报事项进行调查、处理的；（四）未依法实施监督管理的；（五）无正当理由拒不接受监督检查的；（六）其他玩忽职守、滥用职权、徇私舞弊的行为。
列举行为择一核对
-/
def check_d06fbeb054ee_37 : Rule := ⟨"有关单位及其工作人员在文明行为促进工作中有", "下列行为之一的，由其所在单位或者上级主管部门、监察机关责令改正，批评教育；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "在各类群众性文明创建活动中不履行或者不正确履行职责的", "对有关设施疏于管理和维护，致使该设施残缺或者丧失功能的", ["未依法及时受理举报或者不及时对举报事项进行调查、处理的", "未依法实施监督管理的", "无正当理由拒不接受监督检查的", "其他玩忽职守、滥用职权、徇私舞弊的行为"], some "其他玩忽职守、滥用职权、徇私舞弊的行为"⟩
theorem rule_d06fbeb054ee_37 (e : Evidence) :
    review check_d06fbeb054ee_37 e = .triggered ↔ hit check_d06fbeb054ee_37 e :=
  hit_iff check_d06fbeb054ee_37 e
example : tests check_d06fbeb054ee_37 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
