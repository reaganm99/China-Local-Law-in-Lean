import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二十九条（节选）　违反本条例规定，相关部门及其工作人员有下列行为之一的，由有权机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未依法组织编制、审批甜城湖保护规划；（二）未经法定程序修改甜城湖保护规划；（三）超越职权或者违反规划改变甜城湖保护范围内土地用途；（四）违反规划改变市政基础设施和公共服务设施用途；（五）未依法公开甜城湖保护范围内水环境质量监测结果。
列举行为择一核对
-/
def check_5df02355e17d_29 : Rule := ⟨"违反本条例规定，相关部门及其工作人员有", "下列行为之一的，由有权机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "未依法组织编制、审批甜城湖保护规划", "未经法定程序修改甜城湖保护规划", ["超越职权或者违反规划改变甜城湖保护范围内土地用途", "违反规划改变市政基础设施和公共服务设施用途", "未依法公开甜城湖保护范围内水环境质量监测结果"], none⟩
theorem rule_5df02355e17d_29 (e : Evidence) :
    review check_5df02355e17d_29 e = .triggered ↔ hit check_5df02355e17d_29 e :=
  hit_iff check_5df02355e17d_29 e
example : tests check_5df02355e17d_29 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第十六条（节选）　违法建设有下列情形之一的，属于尚可采取改正措施消除对规划实施的影响:（一）未取得建设工程规划许可证即开工建设，但建设工程设计方案已经城乡规划主管部门审查通过，且建设内容符合或者采取改正措施后符合规划要求的；（二）擅自改变建设工程规划许可证内容进行建设，采取局部拆除等整改措施后符合规划要求的；（三）其他尚可采取改正措施消除对规划实施的影响的。
列举情形择一核对
-/
def check_ba3efecb2ba9_16 : Rule := ⟨"违法建设有", "下列情形之一的，属于尚可采取改正措施消除对规划实施的影响",
    "未取得建设工程规划许可证即开工建设，但建设工程设计方案已经城乡规划主管部门审查通过，且建设内容符合或者采取改正措施后符合规划要求的", "擅自改变建设工程规划许可证内容进行建设，采取局部拆除等整改措施后符合规划要求的", ["其他尚可采取改正措施消除对规划实施的影响的"], some "其他尚可采取改正措施消除对规划实施的影响的"⟩
theorem rule_ba3efecb2ba9_16 (e : Evidence) :
    review check_ba3efecb2ba9_16 e = .triggered ↔ hit check_ba3efecb2ba9_16 e :=
  hit_iff check_ba3efecb2ba9_16 e
example : tests check_ba3efecb2ba9_16 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
