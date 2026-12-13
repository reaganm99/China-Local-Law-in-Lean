import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第二十六条（节选）　违反本条例第二十条规定，向未成年人出售烟酒或者没有在显著位置设置不向未成年人销售烟酒标志的，由烟酒主管部门或者会同工商部门处500元至2000元罚款。
同版引条前件
-/
def check_010531181eae_26 : Rule :=
  ⟨⟨"010531181eae", 20, 0, 0⟩, "向未成年人出售烟酒或者没有在显著位置设置不向未成年人销售烟酒标志的，由烟酒主管部门或者会同工商部门处500元至2000元罚款"⟩
theorem rule_010531181eae_26 (e : Evidence) :
    review check_010531181eae_26 e = .triggerMatched ↔
      e.basis = check_010531181eae_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_010531181eae_26.remainder = .yes :=
  trigger_iff check_010531181eae_26 e
example : tests check_010531181eae_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第四十条（节选）　违反本条例第三十三条第三款规定，县级以上人民政府林业主管部门责令停止违法行为，没收违法收购、加工、运输的林木或者变卖所得，可以处违法收购、加工、运输林木价款三倍以下的罚款。
同版引款前件
-/
def check_6de4a3562e15_40 : Rule :=
  ⟨⟨"6de4a3562e15", 33, 3, 0⟩, "县级以上人民政府林业主管部门责令停止违法行为，没收违法收购、加工、运输的林木或者变卖所得，可以处违法收购、加工、运输林木价款三倍以下的罚款"⟩
theorem rule_6de4a3562e15_40 (e : Evidence) :
    review check_6de4a3562e15_40 e = .triggerMatched ↔
      e.basis = check_6de4a3562e15_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6de4a3562e15_40.remainder = .yes :=
  trigger_iff check_6de4a3562e15_40 e
example : tests check_6de4a3562e15_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第二十四条（节选）　违反本条例第九条规定，对林木皆伐后未按规定完成更新造林任务的，由县级以上人民政府林业行政主管部门依法给予处罚。
同版引条前件
-/
def check_6a6006ead327_24 : Rule :=
  ⟨⟨"6a6006ead327", 9, 0, 0⟩, "对林木皆伐后未按规定完成更新造林任务的，由县级以上人民政府林业行政主管部门依法给予处罚"⟩
theorem rule_6a6006ead327_24 (e : Evidence) :
    review check_6a6006ead327_24 e = .triggerMatched ↔
      e.basis = check_6a6006ead327_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6a6006ead327_24.remainder = .yes :=
  trigger_iff check_6a6006ead327_24 e
example : tests check_6a6006ead327_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第六十八条（节选）　违反本条例第四十四条规定，物业服务企业擅自终止服务的，录入物业服务企业信用信息档案库，并向社会公布。
同版引条前件
-/
def check_59f22f234ef8_68 : Rule :=
  ⟨⟨"59f22f234ef8", 44, 0, 0⟩, "物业服务企业擅自终止服务的，录入物业服务企业信用信息档案库，并向社会公布"⟩
theorem rule_59f22f234ef8_68 (e : Evidence) :
    review check_59f22f234ef8_68 e = .triggerMatched ↔
      e.basis = check_59f22f234ef8_68.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_59f22f234ef8_68.remainder = .yes :=
  trigger_iff check_59f22f234ef8_68 e
example : tests check_59f22f234ef8_68 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第三十五条（节选）　违反本条例第十三条规定，新建、扩建国家明令禁止的高耗能工业项目的，由县级以上人民政府管理节能工作的部门提出意见，报请同级人民政府按照国务院规定的权限责令停止投入生产或者停止使用。
同版引条前件
-/
def check_8cf206011961_35 : Rule :=
  ⟨⟨"8cf206011961", 13, 0, 0⟩, "新建、扩建国家明令禁止的高耗能工业项目的，由县级以上人民政府管理节能工作的部门提出意见，报请同级人民政府按照国务院规定的权限责令停止投入生产或者停止使用"⟩
theorem rule_8cf206011961_35 (e : Evidence) :
    review check_8cf206011961_35 e = .triggerMatched ↔
      e.basis = check_8cf206011961_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8cf206011961_35.remainder = .yes :=
  trigger_iff check_8cf206011961_35 e
example : tests check_8cf206011961_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
