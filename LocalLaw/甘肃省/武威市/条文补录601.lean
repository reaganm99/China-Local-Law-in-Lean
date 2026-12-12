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

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十七条（节选）　分歧较大的，应当组织分歧各方进行辩论。
分句条件义务
-/
def check_2655412843ea_37 : Branch := ⟨.d, "分歧较大的", "", "组织分歧各方进行辩论", ""⟩
theorem rule_2655412843ea_37 (e) :
    evaluate check_2655412843ea_37 e = .opposed ↔ Violated check_2655412843ea_37 e :=
  conflict_iff _ _
example : tests check_2655412843ea_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第二十六条（节选）　任何单位和个人不得损坏城市树木花草和绿化设施，不得擅自砍伐和迁移树木。
两项禁止
-/
def check_4ab6886f219c_26 : Branch := ⟨.bb, "", "任何单位和个人", "损坏城市树木花草和绿化设施", "擅自砍伐和迁移树木"⟩
theorem rule_4ab6886f219c_26 (e) :
    evaluate check_4ab6886f219c_26 e = .opposed ↔ Violated check_4ab6886f219c_26 e :=
  conflict_iff _ _
example : tests check_4ab6886f219c_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第三十条（节选）　对影响电力、通信、交通等公共安全的，应当及时修剪；
分句条件义务
-/
def check_4ab6886f219c_30 : Branch := ⟨.d, "对影响电力、通信、交通等公共安全的", "", "及时修剪", ""⟩
theorem rule_4ab6886f219c_30 (e) :
    evaluate check_4ab6886f219c_30 e = .opposed ↔ Violated check_4ab6886f219c_30 e :=
  conflict_iff _ _
example : tests check_4ab6886f219c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第三十三条（节选）　临时占用绿地、迁移或者砍伐树木的，施工单位应当在现场显著位置设立告示牌进行公示，并于工程完工后及时拆除。
条件下的两项义务
-/
def check_4ab6886f219c_33 : Branch := ⟨.dd, "临时占用绿地、迁移或者砍伐树木的", "施工单位", "在现场显著位置设立告示牌进行公示", "于工程完工后及时拆除"⟩
theorem rule_4ab6886f219c_33 (e) :
    evaluate check_4ab6886f219c_33 e = .opposed ↔ Violated check_4ab6886f219c_33 e :=
  conflict_iff _ _
example : tests check_4ab6886f219c_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十四条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_ded606e038a1_14 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_ded606e038a1_14 (e) :
    evaluate check_ded606e038a1_14 e = .opposed ↔ Violated check_ded606e038a1_14 e :=
  conflict_iff _ _
example : tests check_ded606e038a1_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第十六条（节选）　市中心血站在献血者献血后，应当依法颁发无偿献血证，并发放适当纪念品；
条件下的两项义务
-/
def check_cffd34ff9a46_16 : Branch := ⟨.dd, "市中心血站在献血者献血后", "", "依法颁发无偿献血证", "发放适当纪念品"⟩
theorem rule_cffd34ff9a46_16 (e) :
    evaluate check_cffd34ff9a46_16 e = .opposed ↔ Violated check_cffd34ff9a46_16 e :=
  conflict_iff _ _
example : tests check_cffd34ff9a46_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十五条（节选）　对区域用水总量达到或者超过年度用水总量控制指标的，不得许可新增取水。
分句条件禁止
-/
def check_4e54edfe860c_15 : Branch := ⟨.b, "对区域用水总量达到或者超过年度用水总量控制指标的", "", "许可新增取水", ""⟩
theorem rule_4e54edfe860c_15 (e) :
    evaluate check_4e54edfe860c_15 e = .opposed ↔ Violated check_4e54edfe860c_15 e :=
  conflict_iff _ _
example : tests check_4e54edfe860c_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十八条（节选）　已经开垦并对生态产生不良影响的，应当有计划地组织实施退耕还林还草。
分句条件义务
-/
def check_39c0eee88c4c_18 : Branch := ⟨.d, "已经开垦并对生态产生不良影响的", "", "有计划地组织实施退耕还林还草", ""⟩
theorem rule_39c0eee88c4c_18 (e) :
    evaluate check_39c0eee88c4c_18 e = .opposed ↔ Violated check_39c0eee88c4c_18 e :=
  conflict_iff _ _
example : tests check_39c0eee88c4c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第四十条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_39c0eee88c4c_40 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_39c0eee88c4c_40 (e) :
    evaluate check_39c0eee88c4c_40 e = .opposed ↔ Violated check_39c0eee88c4c_40 e :=
  conflict_iff _ _
example : tests check_39c0eee88c4c_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
