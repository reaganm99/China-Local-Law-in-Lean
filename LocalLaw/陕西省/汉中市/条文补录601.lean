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

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第二十五条（节选）　物业服务区域内依法配建的人民防空工程平时用作停车位的，应当优先向业主出租，不得出售、附赠。
条件下的义务与禁止
-/
def check_6e1c84881818_25 : Branch := ⟨.db, "物业服务区域内依法配建的人民防空工程平时用作停车位的", "", "优先向业主出租", "出售、附赠"⟩
theorem rule_6e1c84881818_25 (e) :
    evaluate check_6e1c84881818_25 e = .opposed ↔ Violated check_6e1c84881818_25 e :=
  conflict_iff _ _
example : tests check_6e1c84881818_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十条（节选）　犬只伤害他人的，养犬人、养犬单位应当立即将受害人送至医疗机构诊治，并依法承担相应的法律责任。
条件下的两项义务
-/
def check_433b3eab09f7_20 : Branch := ⟨.dd, "犬只伤害他人的", "养犬人、养犬单位", "立即将受害人送至医疗机构诊治", "依法承担相应的法律责任"⟩
theorem rule_433b3eab09f7_20 (e) :
    evaluate check_433b3eab09f7_20 e = .opposed ↔ Violated check_433b3eab09f7_20 e :=
  conflict_iff _ _
example : tests check_433b3eab09f7_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十二条（节选）　占用农用地的，应当依法办理农用地转用和使用手续。
分句条件义务
-/
def check_30ee02ec2b22_12 : Branch := ⟨.d, "占用农用地的", "", "依法办理农用地转用和使用手续", ""⟩
theorem rule_30ee02ec2b22_12 (e) :
    evaluate check_30ee02ec2b22_12 e = .opposed ↔ Violated check_30ee02ec2b22_12 e :=
  conflict_iff _ _
example : tests check_30ee02ec2b22_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十一条（节选）　气象预报风速达到四级以上或者出现重污染天气状况时，应当停止土石方作业、拆除工程以及其他可能产生扬尘污染的施工；
分句条件义务
-/
def check_dec71b6852e1_21 : Branch := ⟨.d, "气象预报风速达到四级以上或者出现重污染天气状况时", "", "停止土石方作业、拆除工程以及其他可能产生扬尘污染的施工", ""⟩
theorem rule_dec71b6852e1_21 (e) :
    evaluate check_dec71b6852e1_21 e = .opposed ↔ Violated check_dec71b6852e1_21 e :=
  conflict_iff _ _
example : tests check_dec71b6852e1_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十二条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_dec71b6852e1_22 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_dec71b6852e1_22 (e) :
    evaluate check_dec71b6852e1_22 e = .opposed ↔ Violated check_dec71b6852e1_22 e :=
  conflict_iff _ _
example : tests check_dec71b6852e1_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十三条（节选）　在用机动车排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_dec71b6852e1_33 : Branch := ⟨.d, "在用机动车排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_dec71b6852e1_33 (e) :
    evaluate check_dec71b6852e1_33 e = .opposed ↔ Violated check_dec71b6852e1_33 e :=
  conflict_iff _ _
example : tests check_dec71b6852e1_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《汉中藤编保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d
原文节选
第七条（节选）　市、县（区）人民政府有关部门在工作中发现汉中藤编相关资料的，应当将有关实物图片、资料复制件以及电子档案，及时汇交本级文化主管部门。
分句条件义务
-/
def check_b990a0f55b61_7 : Branch := ⟨.d, "市、县（区）人民政府有关部门在工作中发现汉中藤编相关资料的", "", "将有关实物图片、资料复制件以及电子档案，及时汇交本级文化主管部门", ""⟩
theorem rule_b990a0f55b61_7 (e) :
    evaluate check_b990a0f55b61_7 e = .opposed ↔ Violated check_b990a0f55b61_7 e :=
  conflict_iff _ _
example : tests check_b990a0f55b61_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
