import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十九条（节选）　对传统建筑进行外部修缮装饰、添加设施以及改变传统建筑的结构或者使用性质的，应当经县（市、区）住房和城乡建设部门会同文化和旅游（文物）部门批准，并依法办理相关手续。
条件下的两项义务
-/
def check_6bd8705c5241_19 : Branch := ⟨.dd, "对传统建筑进行外部修缮装饰、添加设施以及改变传统建筑的结构或者使用性质的", "", "经县（市、区）住房和城乡建设部门会同文化和旅游（文物）部门批准", "依法办理相关手续"⟩
theorem rule_6bd8705c5241_19 (e) :
    evaluate check_6bd8705c5241_19 e = .opposed ↔ Violated check_6bd8705c5241_19 e :=
  conflict_iff _ _
example : tests check_6bd8705c5241_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十一条（节选）　已建成的住宅区体育设施未达到建设标准的，应当按照有关规定，因地制宜配建体育设施。
分句条件义务
-/
def check_c77e3f17aa62_11 : Branch := ⟨.d, "已建成的住宅区体育设施未达到建设标准的", "", "按照有关规定，因地制宜配建体育设施", ""⟩
theorem rule_c77e3f17aa62_11 (e) :
    evaluate check_c77e3f17aa62_11 e = .opposed ↔ Violated check_c77e3f17aa62_11 e :=
  conflict_iff _ _
example : tests check_c77e3f17aa62_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第十五条（节选）　出现移位、损坏、丢失的，管理单位应当立即采取设置警示标志、护栏等临时防护措施，并及时维修、更换。
条件下的两项义务
-/
def check_b8fd2ca845e3_15 : Branch := ⟨.dd, "出现移位、损坏、丢失的", "管理单位", "立即采取设置警示标志、护栏等临时防护措施", "及时维修、更换"⟩
theorem rule_b8fd2ca845e3_15 (e) :
    evaluate check_b8fd2ca845e3_15 e = .opposed ↔ Violated check_b8fd2ca845e3_15 e :=
  conflict_iff _ _
example : tests check_b8fd2ca845e3_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十八条（节选）　向大气排放污染物的，应当符合排放标准。
分句条件义务
-/
def check_baec4ad0fda2_18 : Branch := ⟨.d, "向大气排放污染物的", "", "符合排放标准", ""⟩
theorem rule_baec4ad0fda2_18 (e) :
    evaluate check_baec4ad0fda2_18 e = .opposed ↔ Violated check_baec4ad0fda2_18 e :=
  conflict_iff _ _
example : tests check_baec4ad0fda2_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十四条（节选）　在沙苑从事开发建设活动的，应当依法提交环境影响评价报告；
分句条件义务
-/
def check_00025105e10a_14 : Branch := ⟨.d, "在沙苑从事开发建设活动的", "", "依法提交环境影响评价报告", ""⟩
theorem rule_00025105e10a_14 (e) :
    evaluate check_00025105e10a_14 e = .opposed ↔ Violated check_00025105e10a_14 e :=
  conflict_iff _ _
example : tests check_00025105e10a_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十六条（节选）　开发利用造成损害的，应当采取必要的补救措施，并依法承担赔偿责任。
条件下的两项义务
-/
def check_00025105e10a_16 : Branch := ⟨.dd, "开发利用造成损害的", "", "采取必要的补救措施", "依法承担赔偿责任"⟩
theorem rule_00025105e10a_16 (e) :
    evaluate check_00025105e10a_16 e = .opposed ↔ Violated check_00025105e10a_16 e :=
  conflict_iff _ _
example : tests check_00025105e10a_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第九条（节选）　湿地保护规划需要调整的，应当征求有关单位、专家和公众的意见，并按照原批准程序办理。
条件下的两项义务
-/
def check_fa2fa2b150d9_9 : Branch := ⟨.dd, "湿地保护规划需要调整的", "", "征求有关单位、专家和公众的意见", "按照原批准程序办理"⟩
theorem rule_fa2fa2b150d9_9 (e) :
    evaluate check_fa2fa2b150d9_9 e = .opposed ↔ Violated check_fa2fa2b150d9_9 e :=
  conflict_iff _ _
example : tests check_fa2fa2b150d9_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十六条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经韩城市住房和城乡建设主管部门会同文物主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_8710586137b1_26 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经韩城市住房和城乡建设主管部门会同文物主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_8710586137b1_26 (e) :
    evaluate check_8710586137b1_26 e = .opposed ↔ Violated check_8710586137b1_26 e :=
  conflict_iff _ _
example : tests check_8710586137b1_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十七条（节选）　非国有历史建筑保护责任人维护和修缮历史建筑的，韩城市人民政府应当按照规定的标准给予补助。
分句条件义务
-/
def check_8710586137b1_27 : Branch := ⟨.d, "非国有历史建筑保护责任人维护和修缮历史建筑的", "韩城市人民政府", "按照规定的标准给予补助", ""⟩
theorem rule_8710586137b1_27 (e) :
    evaluate check_8710586137b1_27 e = .opposed ↔ Violated check_8710586137b1_27 e :=
  conflict_iff _ _
example : tests check_8710586137b1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
