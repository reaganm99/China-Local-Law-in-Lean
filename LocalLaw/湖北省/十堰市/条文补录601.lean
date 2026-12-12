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

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告，并向提案人说明。
条件下的两项义务
-/
def check_e85621a53e60_24 : Branch := ⟨.dd, "不列入常务委员会会议议程的", "", "向常务委员会会议报告", "向提案人说明"⟩
theorem rule_e85621a53e60_24 (e) :
    evaluate check_e85621a53e60_24 e = .opposed ↔ Violated check_e85621a53e60_24 e :=
  conflict_iff _ _
example : tests check_e85621a53e60_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第二十八条（节选）　利用共用部位、共用设施设备进行经营的，应当符合法律法规和管理规约的规定，并经业主共同决定。
条件下的两项义务
-/
def check_2c1429b4073b_28 : Branch := ⟨.dd, "利用共用部位、共用设施设备进行经营的", "", "符合法律法规和管理规约的规定", "经业主共同决定"⟩
theorem rule_2c1429b4073b_28 (e) :
    evaluate check_2c1429b4073b_28 e = .opposed ↔ Violated check_2c1429b4073b_28 e :=
  conflict_iff _ _
example : tests check_2c1429b4073b_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十六条（节选）　劝阻、制止无效的，应当及时向有关部门报告。
分句条件义务
-/
def check_2c1429b4073b_46 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向有关部门报告", ""⟩
theorem rule_2c1429b4073b_46 (e) :
    evaluate check_2c1429b4073b_46 e = .opposed ↔ Violated check_2c1429b4073b_46 e :=
  conflict_iff _ _
example : tests check_2c1429b4073b_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十四条（节选）　采取就地就近消纳方式向环境排放的，应当经过无害化处理且符合有关排放标准。
分句条件义务
-/
def check_2fa121d39c19_14 : Branch := ⟨.d, "采取就地就近消纳方式向环境排放的", "", "经过无害化处理且符合有关排放标准", ""⟩
theorem rule_2fa121d39c19_14 (e) :
    evaluate check_2fa121d39c19_14 e = .opposed ↔ Violated check_2fa121d39c19_14 e :=
  conflict_iff _ _
example : tests check_2fa121d39c19_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十一条（节选）　单位和个人在生产、建设等活动中发现恐龙地质遗迹的，应当保护好现场，并立即报告所在地的县（市、区）自然资源主管部门。
条件下的两项义务
-/
def check_3641c42cccde_11 : Branch := ⟨.dd, "单位和个人在生产、建设等活动中发现恐龙地质遗迹的", "", "保护好现场", "立即报告所在地的县（市、区）自然资源主管部门"⟩
theorem rule_3641c42cccde_11 (e) :
    evaluate check_3641c42cccde_11 e = .opposed ↔ Violated check_3641c42cccde_11 e :=
  conflict_iff _ _
example : tests check_3641c42cccde_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第七条（节选）　确需更改的，应当按照原程序报批。
分句条件义务
-/
def check_cc817380cd62_7 : Branch := ⟨.d, "确需更改的", "", "按照原程序报批", ""⟩
theorem rule_cc817380cd62_7 (e) :
    evaluate check_cc817380cd62_7 e = .opposed ↔ Violated check_cc817380cd62_7 e :=
  conflict_iff _ _
example : tests check_cc817380cd62_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第二十六条（节选）　利用机动车车身进行户外广告宣传的，机动车所有人应当依照《中华人民共和国道路交通安全法实施条例》的有关规定，申请变更登记。
分句条件义务
-/
def check_cc817380cd62_26 : Branch := ⟨.d, "利用机动车车身进行户外广告宣传的", "机动车所有人", "依照《中华人民共和国道路交通安全法实施条例》的有关规定，申请变更登记", ""⟩
theorem rule_cc817380cd62_26 (e) :
    evaluate check_cc817380cd62_26 e = .opposed ↔ Violated check_cc817380cd62_26 e :=
  conflict_iff _ _
example : tests check_cc817380cd62_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十五条（节选）　不具备绿化条件的，应当实施硬化或者覆盖防尘网（布）。
分句条件义务
-/
def check_9ac9a2dbc9d8_25 : Branch := ⟨.d, "不具备绿化条件的", "", "实施硬化或者覆盖防尘网（布）", ""⟩
theorem rule_9ac9a2dbc9d8_25 (e) :
    evaluate check_9ac9a2dbc9d8_25 e = .opposed ↔ Violated check_9ac9a2dbc9d8_25 e :=
  conflict_iff _ _
example : tests check_9ac9a2dbc9d8_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十二条（节选）　武当山古建筑因部分损坏或者其他原因需要修缮的，应当依照法定程序报请批准，委托具有相应文物保护工程资质的单位承担。
分句条件义务
-/
def check_9e6c0abf6ecb_12 : Branch := ⟨.d, "武当山古建筑因部分损坏或者其他原因需要修缮的", "", "依照法定程序报请批准，委托具有相应文物保护工程资质的单位承担", ""⟩
theorem rule_9e6c0abf6ecb_12 (e) :
    evaluate check_9e6c0abf6ecb_12 e = .opposed ↔ Violated check_9e6c0abf6ecb_12 e :=
  conflict_iff _ _
example : tests check_9e6c0abf6ecb_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十六条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_0a8b83b4af27_16 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_0a8b83b4af27_16 (e) :
    evaluate check_0a8b83b4af27_16 e = .opposed ↔ Violated check_0a8b83b4af27_16 e :=
  conflict_iff _ _
example : tests check_0a8b83b4af27_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第三十五条（节选）　非居民用户以及在高层建筑、古建筑、文物保护单位和公共场所使用燃气的，应当按照国家相关规范要求设置安全保护装置，并保障其正常使用。
条件下的两项义务
-/
def check_0a8b83b4af27_35 : Branch := ⟨.dd, "非居民用户以及在高层建筑、古建筑、文物保护单位和公共场所使用燃气的", "", "按照国家相关规范要求设置安全保护装置", "保障其正常使用"⟩
theorem rule_0a8b83b4af27_35 (e) :
    evaluate check_0a8b83b4af27_35 e = .opposed ↔ Violated check_0a8b83b4af27_35 e :=
  conflict_iff _ _
example : tests check_0a8b83b4af27_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第四十九条（节选）　对查证属实的，应当将处理结果依法向社会公开，并对举报人给予奖励。
条件下的两项义务
-/
def check_c55f873407d4_49 : Branch := ⟨.dd, "对查证属实的", "", "将处理结果依法向社会公开", "对举报人给予奖励"⟩
theorem rule_c55f873407d4_49 (e) :
    evaluate check_c55f873407d4_49 e = .opposed ↔ Violated check_c55f873407d4_49 e :=
  conflict_iff _ _
example : tests check_c55f873407d4_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十二条（节选）　确定重大事项时，应当进行听证。
分句条件义务
-/
def check_c55f873407d4_52 : Branch := ⟨.d, "确定重大事项时", "", "进行听证", ""⟩
theorem rule_c55f873407d4_52 (e) :
    evaluate check_c55f873407d4_52 e = .opposed ↔ Violated check_c55f873407d4_52 e :=
  conflict_iff _ _
example : tests check_c55f873407d4_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
