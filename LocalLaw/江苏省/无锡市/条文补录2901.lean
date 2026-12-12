import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十四条（节选）　体育行政部门应当向社会提供信息咨询服务，
义务接收对象核对
-/
def check_5ca36d02107e_14 : Rule := ⟨"体育行政部门", .obligation, none, "社会", "提供", "信息咨询服务"⟩
theorem rule_5ca36d02107e_14 (e : Evidence) (c : Claim) :
    review check_5ca36d02107e_14 e c = .matched ↔ matchesRule check_5ca36d02107e_14 e c :=
  matches_iff check_5ca36d02107e_14 e c
example : tests check_5ca36d02107e_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十六条（节选）　对投入运营的车辆，公共汽车经营企业应当依法向道路运输管理机构申请配发道路运输证。
义务接收对象核对
-/
def check_2d1b19d5a5cd_26 : Rule := ⟨"对投入运营的车辆，公共汽车经营企业", .obligation, some "依法", "道路运输管理机构", "申请", "配发道路运输证"⟩
theorem rule_2d1b19d5a5cd_26 (e : Evidence) (c : Claim) :
    review check_2d1b19d5a5cd_26 e c = .matched ↔ matchesRule check_2d1b19d5a5cd_26 e c :=
  matches_iff check_2d1b19d5a5cd_26 e c
example : tests check_2d1b19d5a5cd_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二十条（节选）　取得燃气经营许可证的燃气经营企业变更企业名称、登记注册地址、法定代表人的，应当向原发证部门申请变更燃气经营许可，
义务接收对象核对
-/
def check_4034f05c8b82_20 : Rule := ⟨"取得燃气经营许可证的燃气经营企业变更企业名称、登记注册地址、法定代表人的，", .obligation, none, "原发证部门", "申请", "变更燃气经营许可"⟩
theorem rule_4034f05c8b82_20 (e : Evidence) (c : Claim) :
    review check_4034f05c8b82_20 e c = .matched ↔ matchesRule check_4034f05c8b82_20 e c :=
  matches_iff check_4034f05c8b82_20 e c
example : tests check_4034f05c8b82_20 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
