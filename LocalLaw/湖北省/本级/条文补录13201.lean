import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第八条（节选）　华侨在本省居住六个月以上，具备有合法稳定就业、合法稳定住所、连续就读等条件之一的，可以依法申领居住证，享受居住地基本公共服务和便利。
完整前件与可选分支
-/
def check_e4b29cf23f13_8 : Rule :=
  ⟨"华侨在本省居住六个月以上，具备有合法稳定就业、合法稳定住所、连续就读等条件之一的", "可以依法申领居住证，享受居住地基本公共服务和便利", .option⟩
theorem rule_e4b29cf23f13_8 (e : Evidence) :
    applyRule check_e4b29cf23f13_8 e = result check_e4b29cf23f13_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4b29cf23f13_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4b29cf23f13_8.response = .yes :=
  triggered_iff check_e4b29cf23f13_8 e
example : tests check_e4b29cf23f13_8 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十六条（节选）　非金融企业存在资金周转困难或者资不抵债等情况，可能引发或者已经形成重大金融风险的，由企业所在地市（州）、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作。
完整前件与指定办理分支
-/
def check_4f44de9d7fdf_36 : Rule :=
  ⟨"非金融企业存在资金周转困难或者资不抵债等情况，可能引发或者已经形成重大金融风险的", "由企业所在地市（州）、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作", .assignment⟩
theorem rule_4f44de9d7fdf_36 (e : Evidence) :
    applyRule check_4f44de9d7fdf_36 e = result check_4f44de9d7fdf_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f44de9d7fdf_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f44de9d7fdf_36.response = .yes :=
  triggered_iff check_4f44de9d7fdf_36 e
example : tests check_4f44de9d7fdf_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第八条（节选）　对国家和省鼓励勘查的矿种或者区域进行勘查的，按国家规定减缴、免缴探矿权使用费和探矿权价款。
完整前件与适用依据分支
-/
def check_f9b96ddbc9d3_8 : Rule :=
  ⟨"对国家和省鼓励勘查的矿种或者区域进行勘查的", "按国家规定减缴、免缴探矿权使用费和探矿权价款", .referral⟩
theorem rule_f9b96ddbc9d3_8 (e : Evidence) :
    applyRule check_f9b96ddbc9d3_8 e = result check_f9b96ddbc9d3_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f9b96ddbc9d3_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f9b96ddbc9d3_8.response = .yes :=
  triggered_iff check_f9b96ddbc9d3_8 e
example : tests check_f9b96ddbc9d3_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第四十五条（节选）　拒不按照本条例第四十二条至第四十四条规定补种树木或者补种树木不符合国家规定的，由林业主管部门组织代为补种，所需费用由违法行为人承担。
完整前件与指定办理分支
-/
def check_a4ed74d30762_45 : Rule :=
  ⟨"拒不按照本条例第四十二条至第四十四条规定补种树木或者补种树木不符合国家规定的", "由林业主管部门组织代为补种，所需费用由违法行为人承担", .assignment⟩
theorem rule_a4ed74d30762_45 (e : Evidence) :
    applyRule check_a4ed74d30762_45 e = result check_a4ed74d30762_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a4ed74d30762_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a4ed74d30762_45.response = .yes :=
  triggered_iff check_a4ed74d30762_45 e
example : tests check_a4ed74d30762_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第五条（节选）　法律对产品质量的监督检查另有规定的，依照有关法律的规定执行。
完整前件与适用依据分支
-/
def check_eb8144c73feb_5 : Rule :=
  ⟨"法律对产品质量的监督检查另有规定的", "依照有关法律的规定执行", .referral⟩
theorem rule_eb8144c73feb_5 (e : Evidence) :
    applyRule check_eb8144c73feb_5 e = result check_eb8144c73feb_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb8144c73feb_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb8144c73feb_5.response = .yes :=
  triggered_iff check_eb8144c73feb_5 e
example : tests check_eb8144c73feb_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十九条（节选）　申请人没有法定代理人或者其法定代理人不履行申请义务的，由其住所地村（居）民委员会或者法律、法规规定的其他组织、人员代为提出申请。
完整前件与指定办理分支
-/
def check_09bf010a5a0e_19 : Rule :=
  ⟨"申请人没有法定代理人或者其法定代理人不履行申请义务的", "由其住所地村（居）民委员会或者法律、法规规定的其他组织、人员代为提出申请", .assignment⟩
theorem rule_09bf010a5a0e_19 (e : Evidence) :
    applyRule check_09bf010a5a0e_19 e = result check_09bf010a5a0e_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_09bf010a5a0e_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_09bf010a5a0e_19.response = .yes :=
  triggered_iff check_09bf010a5a0e_19 e
example : tests check_09bf010a5a0e_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
