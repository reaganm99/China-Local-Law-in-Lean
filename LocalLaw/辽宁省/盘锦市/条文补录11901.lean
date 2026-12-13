import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第十七条（节选）　未取得《商品住房交付使用条件确认书》的建设单位，向买受人交付房屋的，应当承担相应的法律责任，并承担自商品住房交付使用之日起至取得《商品住房交付使用条件确认书》期间的物业服务费。
义务中的两项关联记录
-/
def check_7ec2117abf3f_17 : Rule :=
  ⟨"未取得《商品住房交付使用条件确认书》的建设单位，向买受人交付房屋的，应当承担相应的法律责任，并承担自商品住房交付使用之日起至取得《商品住房交付使用条件确认书》期间的物业服务费。", .duty, "承担相应的法律责任", "承担自商品住房交付使用之日起至取得《商品住房交付使用条件确认书》期间的物业服务费"⟩
theorem rule_7ec2117abf3f_17 (e : Evidence)
    (hs : e.scope check_7ec2117abf3f_17.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_7ec2117abf3f_17 e = .both ↔
      e.recorded check_7ec2117abf3f_17.first = .yes ∧ e.recorded check_7ec2117abf3f_17.second = .yes :=
  complete_iff check_7ec2117abf3f_17 e hs hm
example : tests check_7ec2117abf3f_17 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
