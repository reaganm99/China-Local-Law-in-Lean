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

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第三十二条（节选）　物业服务企业应当按照合同约定和法律、法规规定提供物业服务，不得以部分业主拖欠物业服务费用、不配合管理等为由减少服务内容或者降低服务质量。
义务与禁止
-/
def check_2b54dc849111_32 : Branch := ⟨.db, "", "物业服务企业", "按照合同约定和法律、法规规定提供物业服务", "以部分业主拖欠物业服务费用、不配合管理等为由减少服务内容或者降低服务质量"⟩
theorem rule_2b54dc849111_32 (e) :
    evaluate check_2b54dc849111_32 e = .opposed ↔ Violated check_2b54dc849111_32 e :=
  conflict_iff _ _
example : tests check_2b54dc849111_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第九条（节选）　市、县（区）人民政府公安、农业农村、城市管理等相关部门接到举报、投诉后，应当及时处理，并将处理结果及时告知举报人、投诉人。
条件下的两项义务
-/
def check_ed088fda0b03_9 : Branch := ⟨.dd, "市、县（区）人民政府公安、农业农村、城市管理等相关部门接到举报、投诉后", "", "及时处理", "将处理结果及时告知举报人、投诉人"⟩
theorem rule_ed088fda0b03_9 (e) :
    evaluate check_ed088fda0b03_9 e = .opposed ↔ Violated check_ed088fda0b03_9 e :=
  conflict_iff _ _
example : tests check_ed088fda0b03_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
原文节选
第二十二条（节选）　犬只伤害他人的，养犬人或者管理人应当配合做好疫病防控工作，不得隐匿、转移伤人犬只。
条件下的义务与禁止
-/
def check_ed088fda0b03_22 : Branch := ⟨.db, "犬只伤害他人的", "养犬人或者管理人", "配合做好疫病防控工作", "隐匿、转移伤人犬只"⟩
theorem rule_ed088fda0b03_22 (e) :
    evaluate check_ed088fda0b03_22 e = .opposed ↔ Violated check_ed088fda0b03_22 e :=
  conflict_iff _ _
example : tests check_ed088fda0b03_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十三条（节选）　确实不能同步建设的，道路建设单位应当按照规划要求预留地下管线位置，并在路口预留地下管线过路通道。
条件下的两项义务
-/
def check_d8dcdb765c55_13 : Branch := ⟨.dd, "确实不能同步建设的", "道路建设单位", "按照规划要求预留地下管线位置", "在路口预留地下管线过路通道"⟩
theorem rule_d8dcdb765c55_13 (e) :
    evaluate check_d8dcdb765c55_13 e = .opposed ↔ Violated check_d8dcdb765c55_13 e :=
  conflict_iff _ _
example : tests check_d8dcdb765c55_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第二十四条（节选）　地下管线需要废弃的，地下管线权属单位应当及时拆除，并报告自然资源、住房和城乡建设、城市管理部门；
条件下的两项义务
-/
def check_d8dcdb765c55_24 : Branch := ⟨.dd, "地下管线需要废弃的", "地下管线权属单位", "及时拆除", "报告自然资源、住房和城乡建设、城市管理部门"⟩
theorem rule_d8dcdb765c55_24 (e) :
    evaluate check_d8dcdb765c55_24 e = .opposed ↔ Violated check_d8dcdb765c55_24 e :=
  conflict_iff _ _
example : tests check_d8dcdb765c55_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第二十六条（节选）　尚不具备综合管廊建设条件的，应当逐步将架空线路改造为地下管线。
分句条件义务
-/
def check_d8dcdb765c55_26 : Branch := ⟨.d, "尚不具备综合管廊建设条件的", "", "逐步将架空线路改造为地下管线", ""⟩
theorem rule_d8dcdb765c55_26 (e) :
    evaluate check_d8dcdb765c55_26 e = .opposed ↔ Violated check_d8dcdb765c55_26 e :=
  conflict_iff _ _
example : tests check_d8dcdb765c55_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚州市电动自行车通行管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c
原文节选
第十一条（节选）　对不符合登记条件的，应当说明不予登记的理由；
分句条件义务
-/
def check_3508e9d211d4_11 : Branch := ⟨.d, "对不符合登记条件的", "", "说明不予登记的理由", ""⟩
theorem rule_3508e9d211d4_11 (e) :
    evaluate check_3508e9d211d4_11 e = .opposed ↔ Violated check_3508e9d211d4_11 e :=
  conflict_iff _ _
example : tests check_3508e9d211d4_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十七条（节选）　当事人不在场的，应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_8a5e562fd23f_17 : Branch := ⟨.dd, "当事人不在场的", "", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_8a5e562fd23f_17 (e) :
    evaluate check_8a5e562fd23f_17 e = .opposed ↔ Violated check_8a5e562fd23f_17 e :=
  conflict_iff _ _
example : tests check_8a5e562fd23f_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
