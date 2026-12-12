import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第四十二条（节选）　违反本条例规定，有下列行为之一的，由县级以上林业和草原主管部门责令限期完成造林任务；逾期未完成的，可以处未完成造林任务所需费用两倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予行政处分：（一）连续两年未完成造林任务的；（二）当年造林成活率未达到规定要求的；（三）植树造林责任单位未按照绿化要求完成任务的。
列举行为择一核对
-/
def check_97f37fe3d4c7_42 : Rule := ⟨"违反本条例规定，有", "下列行为之一的，由县级以上林业和草原主管部门责令限期完成造林任务；逾期未完成的，可以处未完成造林任务所需费用两倍以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予行政处分",
    "连续两年未完成造林任务的", "当年造林成活率未达到规定要求的", ["植树造林责任单位未按照绿化要求完成任务的"], none⟩
theorem rule_97f37fe3d4c7_42 (e : Evidence) :
    review check_97f37fe3d4c7_42 e = .triggered ↔ hit check_97f37fe3d4c7_42 e :=
  hit_iff check_97f37fe3d4c7_42 e
example : tests check_97f37fe3d4c7_42 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
