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

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
原文节选
第十条（节选）　涉嫌构成违法犯罪的，应当及时劝阻并报告有关机关。
分句条件义务
-/
def check_0841deab69d1_10 : Branch := ⟨.d, "涉嫌构成违法犯罪的", "", "及时劝阻并报告有关机关", ""⟩
theorem rule_0841deab69d1_10 (e) :
    evaluate check_0841deab69d1_10 e = .opposed ↔ Violated check_0841deab69d1_10 e :=
  conflict_iff _ _
example : tests check_0841deab69d1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十七条（节选）　因工程建设需要占用、挖掘道路的，应当事先征得城市管理主管部门的同意；
分句条件义务
-/
def check_45e070625b82_37 : Branch := ⟨.d, "因工程建设需要占用、挖掘道路的", "", "事先征得城市管理主管部门的同意", ""⟩
theorem rule_45e070625b82_37 (e) :
    evaluate check_45e070625b82_37 e = .opposed ↔ Violated check_45e070625b82_37 e :=
  conflict_iff _ _
example : tests check_45e070625b82_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第十三条（节选）　相关主管部门接到报告后，应当及时调查处理，并将处理情况反馈相关河（湖）长。
条件下的两项义务
-/
def check_cff69a0b8181_13 : Branch := ⟨.dd, "相关主管部门接到报告后", "", "及时调查处理", "将处理情况反馈相关河（湖）长"⟩
theorem rule_cff69a0b8181_13 (e) :
    evaluate check_cff69a0b8181_13 e = .opposed ↔ Violated check_cff69a0b8181_13 e :=
  conflict_iff _ _
example : tests check_cff69a0b8181_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二十八条（节选）　在申请办理闭坑手续时，应当经自然资源主管部门验收合格，并提交验收合格文件。
条件下的两项义务
-/
def check_ad216f7c397d_28 : Branch := ⟨.dd, "在申请办理闭坑手续时", "", "经自然资源主管部门验收合格", "提交验收合格文件"⟩
theorem rule_ad216f7c397d_28 (e) :
    evaluate check_ad216f7c397d_28 e = .opposed ↔ Violated check_ad216f7c397d_28 e :=
  conflict_iff _ _
example : tests check_ad216f7c397d_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第十五条（节选）　在起草过程中，应当通过座谈、论证、听证、咨询等工作机制，保证人民群众的利益诉求和意志主张的充分表达。
分句条件义务
-/
def check_c9885e79679d_15 : Branch := ⟨.d, "在起草过程中", "", "通过座谈、论证、听证、咨询等工作机制，保证人民群众的利益诉求和意志主张的充分表达", ""⟩
theorem rule_c9885e79679d_15 (e) :
    evaluate check_c9885e79679d_15 e = .opposed ↔ Violated check_c9885e79679d_15 e :=
  conflict_iff _ _
example : tests check_c9885e79679d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十三条（节选）　对已确认为文物保护单位和已公布为历史建筑的，市、县（区）人民政府应当将其纳入红色文化资源保护名录，并向社会公布。
条件下的两项义务
-/
def check_5b6f965d9a34_13 : Branch := ⟨.dd, "对已确认为文物保护单位和已公布为历史建筑的", "市、县（区）人民政府", "将其纳入红色文化资源保护名录", "向社会公布"⟩
theorem rule_5b6f965d9a34_13 (e) :
    evaluate check_5b6f965d9a34_13 e = .opposed ↔ Violated check_5b6f965d9a34_13 e :=
  conflict_iff _ _
example : tests check_5b6f965d9a34_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十条（节选）　不属于文物的，建设单位应当征求当地文化（文物）和有关主管部门意见。
分句条件义务
-/
def check_5b6f965d9a34_20 : Branch := ⟨.d, "不属于文物的", "建设单位", "征求当地文化（文物）和有关主管部门意见", ""⟩
theorem rule_5b6f965d9a34_20 (e) :
    evaluate check_5b6f965d9a34_20 e = .opposed ↔ Violated check_5b6f965d9a34_20 e :=
  conflict_iff _ _
example : tests check_5b6f965d9a34_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十八条（节选）　有处理权限的河（湖）长或者相关部门接到举报后，应当及时核查、处理。
分句条件义务
-/
def check_0a781e34c219_28 : Branch := ⟨.d, "有处理权限的河（湖）长或者相关部门接到举报后", "", "及时核查、处理", ""⟩
theorem rule_0a781e34c219_28 (e) :
    evaluate check_0a781e34c219_28 e = .opposed ↔ Violated check_0a781e34c219_28 e :=
  conflict_iff _ _
example : tests check_0a781e34c219_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
