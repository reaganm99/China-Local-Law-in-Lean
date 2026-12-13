import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第三十一条（节选）　侵犯企业专利权和商标权的，分别由科技、工商行政部门依照《中华人民共和国专利法》和《中华人民共和国商标法》的有关规定予以处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_e5b6c16f48c5_31 : Rule :=
  ⟨"侵犯企业专利权和商标权的", "分别由科技、工商行政部门依照《中华人民共和国专利法》和《中华人民共和国商标法》的有关规定予以处罚", .assignment⟩
theorem rule_e5b6c16f48c5_31 (e : Evidence) :
    applyRule check_e5b6c16f48c5_31 e = result check_e5b6c16f48c5_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5b6c16f48c5_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5b6c16f48c5_31.response = .yes :=
  triggered_iff check_e5b6c16f48c5_31 e
example : tests check_e5b6c16f48c5_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四十条（节选）　列入常委会会议议程的法规议案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常委会报告，对该法规议案的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_f42f8f9dbd44_40 : Rule :=
  ⟨"列入常委会会议议程的法规议案，在交付表决前，提案人要求撤回的", "应当说明理由，经主任会议同意，并向常委会报告，对该法规议案的审议即行终止", .duty⟩
theorem rule_f42f8f9dbd44_40 (e : Evidence) :
    applyRule check_f42f8f9dbd44_40 e = result check_f42f8f9dbd44_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f42f8f9dbd44_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f42f8f9dbd44_40.response = .yes :=
  triggered_iff check_f42f8f9dbd44_40 e
example : tests check_f42f8f9dbd44_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第三十一条（节选）　违反规定的，按照国家有关法律、法规处理。
分句明示条件·完整前件与适用依据分支
-/
def check_2c9bd2872cb0_31 : Rule :=
  ⟨"违反规定的", "按照国家有关法律、法规处理", .referral⟩
theorem rule_2c9bd2872cb0_31 (e : Evidence) :
    applyRule check_2c9bd2872cb0_31 e = result check_2c9bd2872cb0_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2c9bd2872cb0_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2c9bd2872cb0_31.response = .yes :=
  triggered_iff check_2c9bd2872cb0_31 e
example : tests check_2c9bd2872cb0_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第二十条（节选）　在文物保护范围内进行危及文物安全的活动，但对文物尚未造成损坏的，由公安部门协助文化行政管理部门责令停止，限期改正，可并处三百元至五千元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_c63d367dcba8_20 : Rule :=
  ⟨"在文物保护范围内进行危及文物安全的活动，但对文物尚未造成损坏的", "由公安部门协助文化行政管理部门责令停止，限期改正，可并处三百元至五千元罚款", .assignment⟩
theorem rule_c63d367dcba8_20 (e : Evidence) :
    applyRule check_c63d367dcba8_20 e = result check_c63d367dcba8_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c63d367dcba8_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c63d367dcba8_20.response = .yes :=
  triggered_iff check_c63d367dcba8_20 e
example : tests check_c63d367dcba8_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第三十四条（节选）　对扰乱、阻碍卫生执法人员依法执行公务的，由公安机关依照《中华人民共和国治安管理处罚法》规定予以处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_effd397e1e1c_34 : Rule :=
  ⟨"对扰乱、阻碍卫生执法人员依法执行公务的", "由公安机关依照《中华人民共和国治安管理处罚法》规定予以处罚", .assignment⟩
theorem rule_effd397e1e1c_34 (e : Evidence) :
    applyRule check_effd397e1e1c_34 e = result check_effd397e1e1c_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_effd397e1e1c_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_effd397e1e1c_34.response = .yes :=
  triggered_iff check_effd397e1e1c_34 e
example : tests check_effd397e1e1c_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十六条（节选）　危及文物安全构成违法犯罪的，由公安机关依照有关法律法规的规定予以查处。
分句明示条件·完整前件与指定办理分支
-/
def check_6b15441ca0f6_16 : Rule :=
  ⟨"危及文物安全构成违法犯罪的", "由公安机关依照有关法律法规的规定予以查处", .assignment⟩
theorem rule_6b15441ca0f6_16 (e : Evidence) :
    applyRule check_6b15441ca0f6_16 e = result check_6b15441ca0f6_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6b15441ca0f6_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6b15441ca0f6_16.response = .yes :=
  triggered_iff check_6b15441ca0f6_16 e
example : tests check_6b15441ca0f6_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
