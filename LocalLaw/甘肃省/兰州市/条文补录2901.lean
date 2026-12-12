import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第二十三条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_e40e3e9871ba_23 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_e40e3e9871ba_23 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_23 e c = .matched ↔ matchesRule check_e40e3e9871ba_23 e c :=
  matches_iff check_e40e3e9871ba_23 e c
example : tests check_e40e3e9871ba_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第四十八条（节选）　列入常务委员会会议议程的法规案，常务委员会有关工作机构应当向法制委员会和其他有关专门委员会、常务委员会提供审议所必需的有关材料。
义务接收对象核对
-/
def check_e40e3e9871ba_48 : Rule := ⟨"列入常务委员会会议议程的法规案，常务委员会有关工作机构", .obligation, none, "法制委员会和其他有关专门委员会、常务委员会", "提供", "审议所必需的有关材料"⟩
theorem rule_e40e3e9871ba_48 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_48 e c = .matched ↔ matchesRule check_e40e3e9871ba_48 e c :=
  matches_iff check_e40e3e9871ba_48 e c
example : tests check_e40e3e9871ba_48 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十六条（节选）　以划拨方式提供国有土地使用权的建设项目和在已有用地上新建、改建、扩建项目，经有关部门批准、核准、备案后，建设单位应当向市、县人民政府城乡规划主管部门申请建设用地规划许可。
义务接收对象核对
-/
def check_63e4f5ba690c_36 : Rule := ⟨"以划拨方式提供国有土地使用权的建设项目和在已有用地上新建、改建、扩建项目，经有关部门批准、核准、备案后，建设单位", .obligation, none, "市、县人民政府城乡规划主管部门", "申请", "建设用地规划许可"⟩
theorem rule_63e4f5ba690c_36 (e : Evidence) (c : Claim) :
    review check_63e4f5ba690c_36 e c = .matched ↔ matchesRule check_63e4f5ba690c_36 e c :=
  matches_iff check_63e4f5ba690c_36 e c
example : tests check_63e4f5ba690c_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第十条（节选）　工程施工、园林绿化、环境卫生等临时用水，有关单位应当向市城市节约用水管理机构申请临时用水计划指标，
义务接收对象核对
-/
def check_56c3efcd5cb8_10 : Rule := ⟨"工程施工、园林绿化、环境卫生等临时用水，有关单位", .obligation, none, "市城市节约用水管理机构", "申请", "临时用水计划指标"⟩
theorem rule_56c3efcd5cb8_10 (e : Evidence) (c : Claim) :
    review check_56c3efcd5cb8_10 e c = .matched ↔ matchesRule check_56c3efcd5cb8_10 e c :=
  matches_iff check_56c3efcd5cb8_10 e c
example : tests check_56c3efcd5cb8_10 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
