import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第三十三条（节选）　市、县（市）区人民政府及有关部门、镇人民政府和街道办事处在优化营商环境工作中违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_8ab36ce845a7_33 : Rule :=
  ⟨"市、县（市）区人民政府及有关部门、镇人民政府和街道办事处在优化营商环境工作中违反本条例相关规定，未依法履行职责或者侵犯市场主体合法权益的", "由有权机关责令改正", "情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .degree⟩
theorem rule_8ab36ce845a7_33 (e : Evidence) :
    ((review check_8ab36ce845a7_33 e).1 = .refer check_8ab36ce845a7_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ab36ce845a7_33.first = .yes) ∧
    ((review check_8ab36ce845a7_33 e).2 = .refer check_8ab36ce845a7_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8ab36ce845a7_33.second = .yes ∧ additional check_8ab36ce845a7_33 e = .yes) :=
  review_iff check_8ab36ce845a7_33 e
set_option maxRecDepth 4096 in
example : tests check_8ab36ce845a7_33 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第九条（节选）　房屋所有人下落不明或者权属不清的，房屋管理人为房屋使用安全责任人；没有房屋管理人的，房屋使用人为房屋使用安全责任人。
两处明示条件及对应事项核对
-/
def check_c2db54eb4bf2_9 : Rule :=
  ⟨"房屋所有人下落不明或者权属不清的", "房屋管理人为房屋使用安全责任人", "没有房屋管理人的", "房屋使用人为房屋使用安全责任人", .independent⟩
theorem rule_c2db54eb4bf2_9 (e : Evidence) :
    ((review check_c2db54eb4bf2_9 e).1 = .refer check_c2db54eb4bf2_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c2db54eb4bf2_9.first = .yes) ∧
    ((review check_c2db54eb4bf2_9 e).2 = .refer check_c2db54eb4bf2_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c2db54eb4bf2_9.second = .yes ∧ additional check_c2db54eb4bf2_9 e = .yes) :=
  review_iff check_c2db54eb4bf2_9 e
set_option maxRecDepth 4096 in
example : tests check_c2db54eb4bf2_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第二十一条（节选）　爱卫会成员单位不依法履行爱国卫生工作职责的，由本级人民政府爱卫会责令改正；拒不改正的，予以批评，并建议本级人民政府或者有关部门依法给予直接负责的主管人员和其他责任人员处分。
后续条件和初始情形分开核对
-/
def check_01d12d6e9bbe_21 : Rule :=
  ⟨"爱卫会成员单位不依法履行爱国卫生工作职责的", "由本级人民政府爱卫会责令改正", "拒不改正的", "予以批评，并建议本级人民政府或者有关部门依法给予直接负责的主管人员和其他责任人员处分", .later⟩
theorem rule_01d12d6e9bbe_21 (e : Evidence) :
    ((review check_01d12d6e9bbe_21 e).1 = .refer check_01d12d6e9bbe_21.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_01d12d6e9bbe_21.first = .yes) ∧
    ((review check_01d12d6e9bbe_21 e).2 = .refer check_01d12d6e9bbe_21.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_01d12d6e9bbe_21.second = .yes ∧ additional check_01d12d6e9bbe_21 e = .yes) :=
  review_iff check_01d12d6e9bbe_21 e
set_option maxRecDepth 4096 in
example : tests check_01d12d6e9bbe_21 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第十九条（节选）　住宅小区电梯的维护保养费用分摊，有约定的，按照约定；没有约定或者约定不明确的，按照业主专有部分占建筑物总面积的比例确定。
两处明示条件及对应事项核对
-/
def check_6ff06faa899d_19 : Rule :=
  ⟨"住宅小区电梯的维护保养费用分摊，有约定的", "按照约定", "没有约定或者约定不明确的", "按照业主专有部分占建筑物总面积的比例确定", .independent⟩
theorem rule_6ff06faa899d_19 (e : Evidence) :
    ((review check_6ff06faa899d_19 e).1 = .refer check_6ff06faa899d_19.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6ff06faa899d_19.first = .yes) ∧
    ((review check_6ff06faa899d_19 e).2 = .refer check_6ff06faa899d_19.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6ff06faa899d_19.second = .yes ∧ additional check_6ff06faa899d_19 e = .yes) :=
  review_iff check_6ff06faa899d_19 e
set_option maxRecDepth 4096 in
example : tests check_6ff06faa899d_19 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
