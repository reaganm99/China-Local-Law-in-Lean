import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第二十六条（节选）　中小微企业参加政府采购活动的，除按照国家规定出具中小微企业声明函外，任何单位和个人不得要求其提供属于中小微企业的其他身份证明文件。
禁止分支的明文例外
-/
def check_11feac31dc92_26 : Rule :=
  ⟨"中小微企业参加政府采购活动的，除按照国家规定出具中小微企业声明函外，任何单位和个人不得要求其提供属于中小微企业的其他身份证明文件。", "任何单位和个人不得要求其提供属于中小微企业的其他身份证明文件", "按照国家规定出具中小微企业声明函", .ban⟩
theorem rule_11feac31dc92_26 (e : Evidence) :
    (review check_11feac31dc92_26 e = .setAside ↔ e.generalCase check_11feac31dc92_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_11feac31dc92_26.exception = .yes) ∧
    (e.generalCase check_11feac31dc92_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_11feac31dc92_26.exception = .no → review check_11feac31dc92_26 e = active check_11feac31dc92_26 e) :=
  ⟨exception_iff check_11feac31dc92_26 e, ordinary check_11feac31dc92_26 e⟩
example : tests check_11feac31dc92_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第十三条（节选）　行政机关应当依法对申请材料齐全、符合法定形式的申请予以审查确认并作出书面决定，法律、行政法规规定需要对申请材料实质内容进行核实的除外。
义务分支的明文例外
-/
def check_75335300d542_13 : Rule :=
  ⟨"行政机关应当依法对申请材料齐全、符合法定形式的申请予以审查确认并作出书面决定，法律、行政法规规定需要对申请材料实质内容进行核实的除外。", "行政机关应当依法对申请材料齐全、符合法定形式的申请予以审查确认并作出书面决定", "法律、行政法规规定需要对申请材料实质内容进行核实的", .duty⟩
theorem rule_75335300d542_13 (e : Evidence) :
    (review check_75335300d542_13 e = .setAside ↔ e.generalCase check_75335300d542_13.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_75335300d542_13.exception = .yes) ∧
    (e.generalCase check_75335300d542_13.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_75335300d542_13.exception = .no → review check_75335300d542_13 e = active check_75335300d542_13 e) :=
  ⟨exception_iff check_75335300d542_13 e, ordinary check_75335300d542_13 e⟩
example : tests check_75335300d542_13 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七十条（节选）　除特殊情况外，省人民代表大会常务委员会办公厅应当在常务委员会会议举行的五日前，将主任会议决定提请本次会议审查批准的地方性法规文本及其说明发给常务委员会组成人员。
义务分支的明文例外
-/
def check_c36d7bfedabb_70 : Rule :=
  ⟨"除特殊情况外，省人民代表大会常务委员会办公厅应当在常务委员会会议举行的五日前，将主任会议决定提请本次会议审查批准的地方性法规文本及其说明发给常务委员会组成人员。", "省人民代表大会常务委员会办公厅应当在常务委员会会议举行的五日前，将主任会议决定提请本次会议审查批准的地方性法规文本及其说明发给常务委员会组成人员", "特殊情况", .duty⟩
theorem rule_c36d7bfedabb_70 (e : Evidence) :
    (review check_c36d7bfedabb_70 e = .setAside ↔ e.generalCase check_c36d7bfedabb_70.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_c36d7bfedabb_70.exception = .yes) ∧
    (e.generalCase check_c36d7bfedabb_70.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_c36d7bfedabb_70.exception = .no → review check_c36d7bfedabb_70 e = active check_c36d7bfedabb_70 e) :=
  ⟨exception_iff check_c36d7bfedabb_70 e, ordinary check_c36d7bfedabb_70 e⟩
example : tests check_c36d7bfedabb_70 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十四条（节选）　从事水产苗种生产的单位和个人应当向县级以上人民政府渔业行政主管部门提出申请，经批准后方可生产，但自育自用的水产苗种除外。
义务分支的明文例外
-/
def check_1ff1733f35b3_14 : Rule :=
  ⟨"从事水产苗种生产的单位和个人应当向县级以上人民政府渔业行政主管部门提出申请，经批准后方可生产，但自育自用的水产苗种除外。", "从事水产苗种生产的单位和个人应当向县级以上人民政府渔业行政主管部门提出申请，经批准后方可生产", "自育自用的水产苗种", .duty⟩
theorem rule_1ff1733f35b3_14 (e : Evidence) :
    (review check_1ff1733f35b3_14 e = .setAside ↔ e.generalCase check_1ff1733f35b3_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_1ff1733f35b3_14.exception = .yes) ∧
    (e.generalCase check_1ff1733f35b3_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_1ff1733f35b3_14.exception = .no → review check_1ff1733f35b3_14 e = active check_1ff1733f35b3_14 e) :=
  ⟨exception_iff check_1ff1733f35b3_14 e, ordinary check_1ff1733f35b3_14 e⟩
example : tests check_1ff1733f35b3_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第五十六条（节选）　以货币形式给予社会救助的，除特殊情形需要现金发放外，应当通过银行业金融机构发放。
义务分支的明文例外
-/
def check_f99aa438d81a_56 : Rule :=
  ⟨"以货币形式给予社会救助的，除特殊情形需要现金发放外，应当通过银行业金融机构发放。", "应当通过银行业金融机构发放", "特殊情形需要现金发放", .duty⟩
theorem rule_f99aa438d81a_56 (e : Evidence) :
    (review check_f99aa438d81a_56 e = .setAside ↔ e.generalCase check_f99aa438d81a_56.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f99aa438d81a_56.exception = .yes) ∧
    (e.generalCase check_f99aa438d81a_56.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f99aa438d81a_56.exception = .no → review check_f99aa438d81a_56 e = active check_f99aa438d81a_56 e) :=
  ⟨exception_iff check_f99aa438d81a_56 e, ordinary check_f99aa438d81a_56 e⟩
example : tests check_f99aa438d81a_56 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
