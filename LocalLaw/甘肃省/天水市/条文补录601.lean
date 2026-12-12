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

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十条（节选）　法制委员会统一审议地方性法规案时，应当邀请有关专门委员会的成员列席会议；
分句条件义务
-/
def check_ff11cf0aafc1_40 : Branch := ⟨.d, "法制委员会统一审议地方性法规案时", "", "邀请有关专门委员会的成员列席会议", ""⟩
theorem rule_ff11cf0aafc1_40 (e) :
    evaluate check_ff11cf0aafc1_40 e = .opposed ↔ Violated check_ff11cf0aafc1_40 e :=
  conflict_iff _ _
example : tests check_ff11cf0aafc1_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第五十二条（节选）　修订或者修正的，应当载明原法规通过、批准的日期和机关、修订或者修正通过、批准的日期和机关；
分句条件义务
-/
def check_ff11cf0aafc1_52 : Branch := ⟨.d, "修订或者修正的", "", "载明原法规通过、批准的日期和机关、修订或者修正通过、批准的日期和机关", ""⟩
theorem rule_ff11cf0aafc1_52 (e) :
    evaluate check_ff11cf0aafc1_52 e = .opposed ↔ Violated check_ff11cf0aafc1_52 e :=
  conflict_iff _ _
example : tests check_ff11cf0aafc1_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第二十四条（节选）　养犬人领回犬只的，应当承担犬只在留检收容场所发生的饲养费、免疫费用；
分句条件义务
-/
def check_00d8551127d1_24 : Branch := ⟨.d, "养犬人领回犬只的", "", "承担犬只在留检收容场所发生的饲养费、免疫费用", ""⟩
theorem rule_00d8551127d1_24 (e) :
    evaluate check_00d8551127d1_24 e = .opposed ↔ Violated check_00d8551127d1_24 e :=
  conflict_iff _ _
example : tests check_00d8551127d1_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十四条（节选）　经批准移植的，应当按照批准的移植方案实施移植，移植费用和五年内的复壮、养护费用由申请移植单位或者个人承担。
分句条件义务
-/
def check_218e73942c8d_14 : Branch := ⟨.d, "经批准移植的", "", "按照批准的移植方案实施移植，移植费用和五年内的复壮、养护费用由申请移植单位或者个人承担", ""⟩
theorem rule_218e73942c8d_14 (e) :
    evaluate check_218e73942c8d_14 e = .opposed ↔ Violated check_218e73942c8d_14 e :=
  conflict_iff _ _
example : tests check_218e73942c8d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第七条（节选）　对实名举报的，应当反馈处理结果等情况。
分句条件义务
-/
def check_3391d8373615_7 : Branch := ⟨.d, "对实名举报的", "", "反馈处理结果等情况", ""⟩
theorem rule_3391d8373615_7 (e) :
    evaluate check_3391d8373615_7 e = .opposed ↔ Violated check_3391d8373615_7 e :=
  conflict_iff _ _
example : tests check_3391d8373615_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第九条（节选）　编制城市总体规划、控制性详细规划以及道路、绿地、广场、水系统、排水防涝等专项规划时，应当将雨水年径流总量控制率等作为约束性控制指标，并与各层级海绵城市专项规划相衔接。
条件下的两项义务
-/
def check_3391d8373615_9 : Branch := ⟨.dd, "编制城市总体规划、控制性详细规划以及道路、绿地、广场、水系统、排水防涝等专项规划时", "", "将雨水年径流总量控制率等作为约束性控制指标", "与各层级海绵城市专项规划相衔接"⟩
theorem rule_3391d8373615_9 (e) :
    evaluate check_3391d8373615_9 e = .opposed ↔ Violated check_3391d8373615_9 e :=
  conflict_iff _ _
example : tests check_3391d8373615_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十一条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
分句条件义务
-/
def check_0deb042d1e21_41 : Branch := ⟨.d, "确实无法避免降低行洪和调蓄能力、缩小水域面积的", "", "同时建设等效替代工程或者采取其他功能补救措施", ""⟩
theorem rule_0deb042d1e21_41 (e) :
    evaluate check_0deb042d1e21_41 e = .opposed ↔ Violated check_0deb042d1e21_41 e :=
  conflict_iff _ _
example : tests check_0deb042d1e21_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第四十七条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_0deb042d1e21_47 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_0deb042d1e21_47 (e) :
    evaluate check_0deb042d1e21_47 e = .opposed ↔ Violated check_0deb042d1e21_47 e :=
  conflict_iff _ _
example : tests check_0deb042d1e21_47 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第五十一条（节选）　在饮用水水源二级保护区内从事网箱养殖、旅游等活动的，应当按照规定采取措施，防止污染饮用水水体。
分句条件义务
-/
def check_0deb042d1e21_51 : Branch := ⟨.d, "在饮用水水源二级保护区内从事网箱养殖、旅游等活动的", "", "按照规定采取措施，防止污染饮用水水体", ""⟩
theorem rule_0deb042d1e21_51 (e) :
    evaluate check_0deb042d1e21_51 e = .opposed ↔ Violated check_0deb042d1e21_51 e :=
  conflict_iff _ _
example : tests check_0deb042d1e21_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
