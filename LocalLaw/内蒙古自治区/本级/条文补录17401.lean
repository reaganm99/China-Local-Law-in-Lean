import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第二十八条（节选）　研究开发机构、高等院校等事业单位以科技成果对外投资实施转化活动，已经履行勤勉尽责义务且没有牟取非法利益仍发生亏损的，经主管部门会同财政等管理部门审核后，不纳入国有资产对外投资保值增值考核范围，按照科技成果转化投资损失免责办理亏损资产核销手续。
条件或办理时点对应的完整前件与排除分支
-/
def check_f430d07044b0_28 : Rule :=
  ⟨"研究开发机构、高等院校等事业单位以科技成果对外投资实施转化活动，已经履行勤勉尽责义务且没有牟取非法利益仍发生亏损的，经主管部门会同财政等管理部门审核后", "不纳入国有资产对外投资保值增值考核范围，按照科技成果转化投资损失免责办理亏损资产核销手续", .exclusion⟩
theorem rule_f430d07044b0_28 (e : Evidence) :
    applyRule check_f430d07044b0_28 e = result check_f430d07044b0_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f430d07044b0_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f430d07044b0_28.response = .yes :=
  triggered_iff check_f430d07044b0_28 e
example : tests check_f430d07044b0_28 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第三十一条（节选）　特别优秀的辅警报考公安机关人民警察职位的，按照国家有关规定优先录用。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_44d81e1be872_31 : Rule :=
  ⟨"特别优秀的辅警报考公安机关人民警察职位的", "按照国家有关规定优先录用", .referral⟩
theorem rule_44d81e1be872_31 (e : Evidence) :
    applyRule check_44d81e1be872_31 e = result check_44d81e1be872_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44d81e1be872_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44d81e1be872_31.response = .yes :=
  triggered_iff check_44d81e1be872_31 e
example : tests check_44d81e1be872_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第二十一条（节选）　上级劳动保障行政部门发现下级劳动保障行政部门作出的劳动保障监察决定违法或者不当时，有权依法予以纠正或者责令下级劳动保障行政部门自行纠正。
条件或办理时点对应的完整前件与行权分支
-/
def check_84d842b52e57_21 : Rule :=
  ⟨"上级劳动保障行政部门发现下级劳动保障行政部门作出的劳动保障监察决定违法或者不当时", "有权依法予以纠正或者责令下级劳动保障行政部门自行纠正", .right⟩
theorem rule_84d842b52e57_21 (e : Evidence) :
    applyRule check_84d842b52e57_21 e = result check_84d842b52e57_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84d842b52e57_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84d842b52e57_21.response = .yes :=
  triggered_iff check_84d842b52e57_21 e
example : tests check_84d842b52e57_21 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第二十九条（节选）　审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的，依照本条例有关规定启动审查程序。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_db7642a8880c_29 : Rule :=
  ⟨"审查建议提起人对审查结论有异议，补充新的理由后再次提出书面审查建议的，经备案审查工作机构研究，认为确有必要重新审查的", "依照本条例有关规定启动审查程序", .referral⟩
theorem rule_db7642a8880c_29 (e : Evidence) :
    applyRule check_db7642a8880c_29 e = result check_db7642a8880c_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_db7642a8880c_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_db7642a8880c_29.response = .yes :=
  triggered_iff check_db7642a8880c_29 e
example : tests check_db7642a8880c_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第四十条（节选）　逾期不改正的，有权予以改变或者撤销，并对其直接负责的主管人员和其他直接责任人员依法给予行政处分。
条件或办理时点对应的完整前件与行权分支
-/
def check_a3bd5ca8520a_40 : Rule :=
  ⟨"逾期不改正的", "有权予以改变或者撤销，并对其直接负责的主管人员和其他直接责任人员依法给予行政处分", .right⟩
theorem rule_a3bd5ca8520a_40 (e : Evidence) :
    applyRule check_a3bd5ca8520a_40 e = result check_a3bd5ca8520a_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3bd5ca8520a_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3bd5ca8520a_40.response = .yes :=
  triggered_iff check_a3bd5ca8520a_40 e
example : tests check_a3bd5ca8520a_40 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第十八条（节选）　游行队伍在行进中遇到特殊情况，致使游行队伍不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线。
条件或办理时点对应的完整前件与行权分支
-/
def check_c1c170cfee18_18 : Rule :=
  ⟨"游行队伍在行进中遇到特殊情况，致使游行队伍不能按照许可的路线行进时", "人民警察现场负责人有权改变游行队伍的行进路线", .right⟩
theorem rule_c1c170cfee18_18 (e : Evidence) :
    applyRule check_c1c170cfee18_18 e = result check_c1c170cfee18_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1c170cfee18_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1c170cfee18_18.response = .yes :=
  triggered_iff check_c1c170cfee18_18 e
example : tests check_c1c170cfee18_18 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第五十三条（节选）　违反本条例规定的行为，《中华人民共和国禁毒法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ebdd3694c9a4_53 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国禁毒法》等国家有关法律、法规已经作出具体处罚规定的", "从其规定", .referral⟩
theorem rule_ebdd3694c9a4_53 (e : Evidence) :
    applyRule check_ebdd3694c9a4_53 e = result check_ebdd3694c9a4_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebdd3694c9a4_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebdd3694c9a4_53.response = .yes :=
  triggered_iff check_ebdd3694c9a4_53 e
example : tests check_ebdd3694c9a4_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第五十七条（节选）　违反本条例规定的行为，《中华人民共和国防沙治沙法》和国家有关法律、法规已经作出具体处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_25760ed43daa_57 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国防沙治沙法》和国家有关法律、法规已经作出具体处罚规定的", "从其规定", .referral⟩
theorem rule_25760ed43daa_57 (e : Evidence) :
    applyRule check_25760ed43daa_57 e = result check_25760ed43daa_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25760ed43daa_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25760ed43daa_57.response = .yes :=
  triggered_iff check_25760ed43daa_57 e
example : tests check_25760ed43daa_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
