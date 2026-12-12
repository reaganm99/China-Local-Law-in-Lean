import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第三十一条（节选）　从事车辆清洗、修理和废品收购等易对环境卫生产生影响的经营活动，应当采取措施防止污染地面，并保持周边卫生整洁。
并列行为核对
-/
def check_82213b7c4ea9_31 : Rule := ⟨"从事车辆清洗、修理和废品收购等易对环境卫生产生影响的经营活动，", "采取措施防止污染地面", .none, "保持周边卫生整洁"⟩
theorem rule_82213b7c4ea9_31 (e : Evidence) :
    review check_82213b7c4ea9_31 e = .met ↔ fulfilled check_82213b7c4ea9_31 e :=
  met_iff check_82213b7c4ea9_31 e
example : tests check_82213b7c4ea9_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十二条（节选）　限期淘汰钢结构露天喷涂，钢结构制造企业应当在车间内作业，并建设废气收集与治理设施。
并列行为核对
-/
def check_6706978b09b5_22 : Rule := ⟨"限期淘汰钢结构露天喷涂，钢结构制造企业", "在车间内作业", .none, "建设废气收集与治理设施"⟩
theorem rule_6706978b09b5_22 (e : Evidence) :
    review check_6706978b09b5_22 e = .met ↔ fulfilled check_6706978b09b5_22 e :=
  met_iff check_6706978b09b5_22 e
example : tests check_6706978b09b5_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十一条（节选）　采矿权人在采矿过程中、停止开采后、关闭矿山前，应当整修被损坏的道路和露天采矿场的边坡、断面，恢复植被，并按照规定处置矿山开采废弃物，
并列行为核对
-/
def check_6706978b09b5_31 : Rule := ⟨"采矿权人在采矿过程中、停止开采后、关闭矿山前，", "整修被损坏的道路和露天采矿场的边坡、断面，恢复植被", .none, "按照规定处置矿山开采废弃物"⟩
theorem rule_6706978b09b5_31 (e : Evidence) :
    review check_6706978b09b5_31 e = .met ↔ fulfilled check_6706978b09b5_31 e :=
  met_iff check_6706978b09b5_31 e
example : tests check_6706978b09b5_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十四条（节选）　市、县（市）、区人民政府应当在国家和本省基本养老服务清单的基础上，根据本地经济发展水平和养老服务需求建立并公布本级基本养老服务清单，
并列行为核对
-/
def check_5af196fa6a08_14 : Rule := ⟨"市、县（市）、区人民政府", "在国家和本省基本养老服务清单的基础上，根据本地经济发展水平和养老服务需求建立", .none, "公布本级基本养老服务清单"⟩
theorem rule_5af196fa6a08_14 (e : Evidence) :
    review check_5af196fa6a08_14 e = .met ↔ fulfilled check_5af196fa6a08_14 e :=
  met_iff check_5af196fa6a08_14 e
example : tests check_5af196fa6a08_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
