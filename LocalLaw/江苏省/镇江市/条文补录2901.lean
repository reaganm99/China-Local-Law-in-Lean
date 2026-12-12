import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第十六条（节选）　无法核实的，可以向街道办镇政府报告，
可选程序对象核对
-/
def check_d7f796a17a9e_16 : Rule := ⟨"无法核实的，", .permission, none, "街道办镇政府", "报告", ""⟩
theorem rule_d7f796a17a9e_16 (e : Evidence) (c : Claim) :
    review check_d7f796a17a9e_16 e c = .matched ↔ matchesRule check_d7f796a17a9e_16 e c :=
  matches_iff check_d7f796a17a9e_16 e c
example : tests check_d7f796a17a9e_16 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第十条（节选）　房屋安全责任人、利害关系人有权向城建档案机构、建设单位、物业服务企业查询房屋承重构件、设计使用年限、楼（屋）面最大荷载、房屋结构改造等事项和白蚁预防质量保证、建筑幕墙使用维护说明等信息，
权利行使对象核对
-/
def check_c5fafa6f8ab2_10 : Rule := ⟨"房屋安全责任人、利害关系人", .right, none, "城建档案机构、建设单位、物业服务企业", "查询", "房屋承重构件、设计使用年限、楼（屋）面最大荷载、房屋结构改造等事项和白蚁预防质量保证、建筑幕墙使用维护说明等信息"⟩
theorem rule_c5fafa6f8ab2_10 (e : Evidence) (c : Claim) :
    review check_c5fafa6f8ab2_10 e c = .matched ↔ matchesRule check_c5fafa6f8ab2_10 e c :=
  matches_iff check_c5fafa6f8ab2_10 e c
example : tests check_c5fafa6f8ab2_10 .expresslyEntitled =
    [.matched, .notStated, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十一条（节选）　申报非遗代表性传承人，应当向申请人所在地辖市（区）文化主管部门提出申请。
义务接收对象核对
-/
def check_7da007a04c20_11 : Rule := ⟨"申报非遗代表性传承人，", .obligation, none, "申请人所在地辖市（区）文化主管部门", "提出", "申请"⟩
theorem rule_7da007a04c20_11 (e : Evidence) (c : Claim) :
    review check_7da007a04c20_11 e c = .matched ↔ matchesRule check_7da007a04c20_11 e c :=
  matches_iff check_7da007a04c20_11 e c
example : tests check_7da007a04c20_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
