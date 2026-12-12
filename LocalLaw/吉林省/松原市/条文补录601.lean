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

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十二条（节选）　法规经批准后，应当于批准之日起十日内在《松原日报》、松原人大网上刊载，二十日内在常务委员会公报上刊登。
分句条件义务
-/
def check_d308f6e77b95_42 : Branch := ⟨.d, "法规经批准后", "", "于批准之日起十日内在《松原日报》、松原人大网上刊载，二十日内在常务委员会公报上刊登", ""⟩
theorem rule_d308f6e77b95_42 (e) :
    evaluate check_d308f6e77b95_42 e = .opposed ↔ Violated check_d308f6e77b95_42 e :=
  conflict_iff _ _
example : tests check_d308f6e77b95_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bc8b7623ae9
原文节选
第二十二条（节选）　临时禁入区域和时间划定后，应当予以公布，并设置明显的犬只禁入标志。
条件下的两项义务
-/
def check_3a41ff4b21d5_22 : Branch := ⟨.dd, "临时禁入区域和时间划定后", "", "予以公布", "设置明显的犬只禁入标志"⟩
theorem rule_3a41ff4b21d5_22 (e) :
    evaluate check_3a41ff4b21d5_22 e = .opposed ↔ Violated check_3a41ff4b21d5_22 e :=
  conflict_iff _ _
example : tests check_3a41ff4b21d5_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第三十八条（节选）　抢修后，现场人员应当在抢修单上签字，并共同做好热用户相关财产的安全保障工作。
条件下的两项义务
-/
def check_940757cafb8c_38 : Branch := ⟨.dd, "抢修后", "现场人员", "在抢修单上签字", "共同做好热用户相关财产的安全保障工作"⟩
theorem rule_940757cafb8c_38 (e) :
    evaluate check_940757cafb8c_38 e = .opposed ↔ Violated check_940757cafb8c_38 e :=
  conflict_iff _ _
example : tests check_940757cafb8c_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b35ce3ba45be
原文节选
第九条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_ccb20c851112_9 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_ccb20c851112_9 (e) :
    evaluate check_ccb20c851112_9 e = .opposed ↔ Violated check_ccb20c851112_9 e :=
  conflict_iff _ _
example : tests check_ccb20c851112_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第九条（节选）　编制详细规划时，应当以国土空间总体规划为依据；
分句条件义务
-/
def check_cf90b48eede3_9 : Branch := ⟨.d, "编制详细规划时", "", "以国土空间总体规划为依据", ""⟩
theorem rule_cf90b48eede3_9 (e) :
    evaluate check_cf90b48eede3_9 e = .opposed ↔ Violated check_cf90b48eede3_9 e :=
  conflict_iff _ _
example : tests check_cf90b48eede3_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十五条（节选）　设计单位应当按照海绵城市相关标准和技术规范开展海绵城市设计，不得降低海绵城市建设管控的指标要求和海绵城市设施的建设标准。
义务与禁止
-/
def check_cf90b48eede3_15 : Branch := ⟨.db, "", "设计单位", "按照海绵城市相关标准和技术规范开展海绵城市设计", "降低海绵城市建设管控的指标要求和海绵城市设施的建设标准"⟩
theorem rule_cf90b48eede3_15 (e) :
    evaluate check_cf90b48eede3_15 e = .opposed ↔ Violated check_cf90b48eede3_15 e :=
  conflict_iff _ _
example : tests check_cf90b48eede3_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第十九条（节选）　建设项目验收时，建设单位应当在竣工验收报告中载明海绵城市建设工程措施的落实情况，并提交竣工验收备案机关备案。
条件下的两项义务
-/
def check_cf90b48eede3_19 : Branch := ⟨.dd, "建设项目验收时", "建设单位", "在竣工验收报告中载明海绵城市建设工程措施的落实情况", "提交竣工验收备案机关备案"⟩
theorem rule_cf90b48eede3_19 (e) :
    evaluate check_cf90b48eede3_19 e = .opposed ↔ Violated check_cf90b48eede3_19 e :=
  conflict_iff _ _
example : tests check_cf90b48eede3_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十五条（节选）　产生含油污水的，应当进行油水分离。
分句条件义务
-/
def check_ce6447a3e0bb_15 : Branch := ⟨.d, "产生含油污水的", "", "进行油水分离", ""⟩
theorem rule_ce6447a3e0bb_15 (e) :
    evaluate check_ce6447a3e0bb_15 e = .opposed ↔ Violated check_ce6447a3e0bb_15 e :=
  conflict_iff _ _
example : tests check_ce6447a3e0bb_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第二十四条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_b01c60b5529a_24 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_b01c60b5529a_24 (e) :
    evaluate check_b01c60b5529a_24 e = .opposed ↔ Violated check_b01c60b5529a_24 e :=
  conflict_iff _ _
example : tests check_b01c60b5529a_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三十四条（节选）　枯水季节或者出现重大旱情时，应当优先保障饮用水取水。
分句条件义务
-/
def check_b01c60b5529a_34 : Branch := ⟨.d, "枯水季节或者出现重大旱情时", "", "优先保障饮用水取水", ""⟩
theorem rule_b01c60b5529a_34 (e) :
    evaluate check_b01c60b5529a_34 e = .opposed ↔ Violated check_b01c60b5529a_34 e :=
  conflict_iff _ _
example : tests check_b01c60b5529a_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
