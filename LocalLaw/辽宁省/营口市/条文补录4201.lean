import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第五十五条（节选）　违反本条例规定，城市供水单位有下列行为之一的，由城市管理综合行政执法主管部门责令改正，可以处罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予行政处分：（一）未履行停水通知义务的，处一万元罚款；（二）未按照规定及时抢修供水设施故障的，处二万元罚款；（三）擅自停止供水的，处二万元罚款；（四）供水水压不符合国家规定标准的，处二万元罚款。
列举行为择一核对
-/
def check_32a51c9df1f8_55 : Rule := ⟨"违反本条例规定，城市供水单位有", "下列行为之一的，由城市管理综合行政执法主管部门责令改正，可以处罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对负有直接责任的主管人员和其他直接责任人员，其所在单位或者上级机关可以给予行政处分",
    "未履行停水通知义务的，处一万元罚款", "未按照规定及时抢修供水设施故障的，处二万元罚款", ["擅自停止供水的，处二万元罚款", "供水水压不符合国家规定标准的，处二万元罚款"], none⟩
theorem rule_32a51c9df1f8_55 (e : Evidence) :
    review check_32a51c9df1f8_55 e = .triggered ↔ hit check_32a51c9df1f8_55 e :=
  hit_iff check_32a51c9df1f8_55 e
example : tests check_32a51c9df1f8_55 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
