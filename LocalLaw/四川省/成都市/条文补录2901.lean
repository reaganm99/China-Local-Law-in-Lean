import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第二十六条（节选）　在市人民代表大会闭会期间，市长可以向市人大常委会提出撤销个别副市长职务的议案。
可选程序对象核对
-/
def check_fd803b1c39d5_26 : Rule := ⟨"在市人民代表大会闭会期间，市长", .permission, none, "市人大常委会", "提出", "撤销个别副市长职务的议案"⟩
theorem rule_fd803b1c39d5_26 (e : Evidence) (c : Claim) :
    review check_fd803b1c39d5_26 e c = .matched ↔ matchesRule check_fd803b1c39d5_26 e c :=
  matches_iff check_fd803b1c39d5_26 e c
example : tests check_fd803b1c39d5_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十九条（节选）　任何单位和个人在兴隆湖区域内进行建设，应当依法向相关主管部门申请办理有关规划、建设等审批手续。
义务接收对象核对
-/
def check_4c9598dcd48e_19 : Rule := ⟨"任何单位和个人在兴隆湖区域内进行建设，", .obligation, some "依法", "相关主管部门", "申请", "办理有关规划、建设等审批手续"⟩
theorem rule_4c9598dcd48e_19 (e : Evidence) (c : Claim) :
    review check_4c9598dcd48e_19 e c = .matched ↔ matchesRule check_4c9598dcd48e_19 e c :=
  matches_iff check_4c9598dcd48e_19 e c
example : tests check_4c9598dcd48e_19 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第十五条（节选）　对未纳入城市更新专项规划、片区策划方案，物业权利人有更新意愿且具备实施条件的其他零星项目，可以向县（市、区）人民政府城市更新部门提出申请，
可选程序对象核对
-/
def check_8b551e7085db_15 : Rule := ⟨"对未纳入城市更新专项规划、片区策划方案，物业权利人有更新意愿且具备实施条件的其他零星项目，", .permission, none, "县（市、区）人民政府城市更新部门", "提出", "申请"⟩
theorem rule_8b551e7085db_15 (e : Evidence) (c : Claim) :
    review check_8b551e7085db_15 e c = .matched ↔ matchesRule check_8b551e7085db_15 e c :=
  matches_iff check_8b551e7085db_15 e c
example : tests check_8b551e7085db_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
