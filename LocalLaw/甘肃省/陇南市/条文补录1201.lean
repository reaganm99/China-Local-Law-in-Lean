import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十八条（节选）　市、县（区）人民政府公安机关应当及时受理社会公众举报的处于遭受侵害的留守儿童案件，
及时办理
-/
def check_6181c52bb955_18 : Rule := ⟨.time, "市、县（区）人民政府公安机关", "及时", "受理社会公众举报的处于遭受侵害的留守儿童案件"⟩
theorem rule_6181c52bb955_18 (e : Evidence) :
    review check_6181c52bb955_18 e = .complete ↔ fulfilled check_6181c52bb955_18 e :=
  complete_iff check_6181c52bb955_18 e
example : tests check_6181c52bb955_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第十七条（节选）　电力、广播电视、通信等各类管线运营单位应当及时对影响村容村貌的管线进行整理、清理，
及时办理
-/
def check_a64400ca802b_17 : Rule := ⟨.time, "电力、广播电视、通信等各类管线运营单位", "及时", "对影响村容村貌的管线进行整理、清理"⟩
theorem rule_a64400ca802b_17 (e : Evidence) :
    review check_a64400ca802b_17 e = .complete ↔ fulfilled check_a64400ca802b_17 e :=
  complete_iff check_a64400ca802b_17 e
example : tests check_a64400ca802b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第十二条（节选）　对哈达铺红军长征旧址保护、传承利用工作作出突出贡献的单位和个人，市人民政府、宕昌县人民政府应当按照有关规定给予表彰奖励。
依指定依据办理
-/
def check_df932d460ccb_12 : Rule := ⟨.basis, "对哈达铺红军长征旧址保护、传承利用工作作出突出贡献的单位和个人，市人民政府、宕昌县人民政府", "按照有关规定", "给予表彰奖励"⟩
theorem rule_df932d460ccb_12 (e : Evidence) :
    review check_df932d460ccb_12 e = .complete ↔ fulfilled check_df932d460ccb_12 e :=
  complete_iff check_df932d460ccb_12 e
example : tests check_df932d460ccb_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第二十九条（节选）　哈达铺红军长征旧址展览展示的说明、讲解词和史料等内容，应当按照国家有关规定报相关部门审核。
依指定依据办理
-/
def check_df932d460ccb_29 : Rule := ⟨.basis, "哈达铺红军长征旧址展览展示的说明、讲解词和史料等内容，", "按照国家有关规定", "报相关部门审核"⟩
theorem rule_df932d460ccb_29 (e : Evidence) :
    review check_df932d460ccb_29 e = .complete ↔ fulfilled check_df932d460ccb_29 e :=
  complete_iff check_df932d460ccb_29 e
example : tests check_df932d460ccb_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十七条（节选）　存在安全隐患或者废弃的管线、设备，应当及时清理拆除。
及时办理
-/
def check_f6fb202c9c35_17 : Rule := ⟨.time, "存在安全隐患或者废弃的管线、设备，", "及时", "清理拆除"⟩
theorem rule_f6fb202c9c35_17 (e : Evidence) :
    review check_f6fb202c9c35_17 e = .complete ↔ fulfilled check_f6fb202c9c35_17 e :=
  complete_iff check_f6fb202c9c35_17 e
example : tests check_f6fb202c9c35_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文节选
第二十一条（节选）　利用公共区域设置的停车场附属设施破损、损坏的，按照谁经营、谁维护的原则，经营服务单位应当及时进行修复。
及时办理
-/
def check_0eab1c420efe_21 : Rule := ⟨.time, "利用公共区域设置的停车场附属设施破损、损坏的，按照谁经营、谁维护的原则，经营服务单位", "及时", "进行修复"⟩
theorem rule_0eab1c420efe_21 (e : Evidence) :
    review check_0eab1c420efe_21 e = .complete ↔ fulfilled check_0eab1c420efe_21 e :=
  complete_iff check_0eab1c420efe_21 e
example : tests check_0eab1c420efe_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第十五条（节选）　业主委员会应当每年向业主大会报告收支情况。
逐年办理
-/
def check_7c74d41aef51_15 : Rule := ⟨.period, "业主委员会", "每年", "向业主大会报告收支情况"⟩
theorem rule_7c74d41aef51_15 (e : Evidence) :
    review check_7c74d41aef51_15 e = .complete ↔ fulfilled check_7c74d41aef51_15 e :=
  complete_iff check_7c74d41aef51_15 e
example : tests check_7c74d41aef51_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《陇南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769
原文节选
第二十七条（节选）　对于因受污染达不到饮用水水源水质要求，经论证难以恢复饮用水功能的水源地，应当按照相关规定进行撤销和调整，
依指定依据办理
-/
def check_83f1837a87aa_27 : Rule := ⟨.basis, "对于因受污染达不到饮用水水源水质要求，经论证难以恢复饮用水功能的水源地，", "按照相关规定", "进行撤销和调整"⟩
theorem rule_83f1837a87aa_27 (e : Evidence) :
    review check_83f1837a87aa_27 e = .complete ↔ fulfilled check_83f1837a87aa_27 e :=
  complete_iff check_83f1837a87aa_27 e
example : tests check_83f1837a87aa_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
