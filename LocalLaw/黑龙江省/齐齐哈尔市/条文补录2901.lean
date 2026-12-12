import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十九条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_10332f7df3b4_19 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_10332f7df3b4_19 (e : Evidence) (c : Claim) :
    review check_10332f7df3b4_19 e c = .matched ↔ matchesRule check_10332f7df3b4_19 e c :=
  matches_iff check_10332f7df3b4_19 e c
example : tests check_10332f7df3b4_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十三条（节选）　任何组织、机构和个人均可以向市住建部门推荐历史街区、历史建筑。
可选程序对象核对
-/
def check_7677cf8e5ebb_13 : Rule := ⟨"任何组织、机构和个人均", .permission, none, "市住建部门", "推荐", "历史街区、历史建筑"⟩
theorem rule_7677cf8e5ebb_13 (e : Evidence) (c : Claim) :
    review check_7677cf8e5ebb_13 e c = .matched ↔ matchesRule check_7677cf8e5ebb_13 e c :=
  matches_iff check_7677cf8e5ebb_13 e c
example : tests check_7677cf8e5ebb_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四十二条（节选）　严格控制临时建设，确需在城市、镇规划区内进行临时建设的，应当向城乡规划行政主管部门申请办理临时建设用地规划许可证、临时建设工程规划许可证。
义务接收对象核对
-/
def check_50564963874a_42 : Rule := ⟨"严格控制临时建设，确需在城市、镇规划区内进行临时建设的，", .obligation, none, "城乡规划行政主管部门", "申请", "办理临时建设用地规划许可证、临时建设工程规划许可证"⟩
theorem rule_50564963874a_42 (e : Evidence) (c : Claim) :
    review check_50564963874a_42 e c = .matched ↔ matchesRule check_50564963874a_42 e c :=
  matches_iff check_50564963874a_42 e c
example : tests check_50564963874a_42 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第二十六条（节选）　取水人应当向当地水行政主管部门提出下一年度的取水计划申请。
义务接收对象核对
-/
def check_a63113e4cea6_26 : Rule := ⟨"取水人", .obligation, none, "当地水行政主管部门", "提出", "下一年度的取水计划申请"⟩
theorem rule_a63113e4cea6_26 (e : Evidence) (c : Claim) :
    review check_a63113e4cea6_26 e c = .matched ↔ matchesRule check_a63113e4cea6_26 e c :=
  matches_iff check_a63113e4cea6_26 e c
example : tests check_a63113e4cea6_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
