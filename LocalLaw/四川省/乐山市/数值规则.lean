import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文
第三十八条　违反本条例第二十八条规定，在游人集散地、步游道等公共场所采取拉客揽客方式兜售商品或者提供服务的，由市城市行政管理执法部门责令停止违法行为；情节严重的，处二百元罚款。
擅自搭棚、设摊、设点、占道或者扩大面积经营的，由市城市行政管理执法部门责令改正或者清除；拒不改正或者清除的，对个人处二百元罚款，对单位处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819ff54ab801a13ea019c2449e := inBand 50000 200000
theorem rule_ff8081819ff54ab801a13ea019c2449e (fen : Nat) :
    fine_ff8081819ff54ab801a13ea019c2449e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a13ea019c2449e 49999, fine_ff8081819ff54ab801a13ea019c2449e 50000, fine_ff8081819ff54ab801a13ea019c2449e 200000, fine_ff8081819ff54ab801a13ea019c2449e 200001) =
    (false, true, true, false) := by decide

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文
第二十二条　违反本条例规定，违法利用、占用三江岸线的，由自然资源和规划、城市管理等部门按照职责分工，责令停止违法行为，限期拆除并恢复原状，所需费用由违法者承担，没收违法所得，并处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54ab801a13eafcd88458e := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a13eafcd88458e (fen : Nat) :
    fine_ff8081819ff54ab801a13eafcd88458e fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13eafcd88458e 4999999, fine_ff8081819ff54ab801a13eafcd88458e 5000000, fine_ff8081819ff54ab801a13eafcd88458e 50000000, fine_ff8081819ff54ab801a13eafcd88458e 50000001) =
    (false, true, true, false) := by decide

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文
第二十五条　违反本条例第二十条第二项规定，围（开）垦、烧荒、填埋、非法占用湿地的，由林业行政主管部门责令停止违法行为，恢复原状，并处每平方米二十元以上五十元以下罚款；有违法所得的，没收违法所得；造成损失的，依法予以赔偿。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff8081819ff54a6401a13e9edda26980 := inBand 2000 5000
theorem rule_ff8081819ff54a6401a13e9edda26980 (fen : Nat) :
    fine_ff8081819ff54a6401a13e9edda26980 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081819ff54a6401a13e9edda26980 1999, fine_ff8081819ff54a6401a13e9edda26980 2000, fine_ff8081819ff54a6401a13e9edda26980 5000, fine_ff8081819ff54a6401a13e9edda26980 5001) =
    (false, true, true, false) := by decide

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文
第五十六条　市人民政府发布的规章应当在公布后的三十日内报市人民代表大会常务委员会备案。
报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，并附有关法律、法规、规章等制定依据。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612825638567c3 := remaining .day 30
theorem rule_4028abcc6127779301612825638567c3 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612825638567c3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612825638567c3 .day 29, left_4028abcc6127779301612825638567c3 .day 30, left_4028abcc6127779301612825638567c3 .day 31, left_4028abcc6127779301612825638567c3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文
第五十条　城市管理行政执法部门以及其他行政机关因实施城市管理行政执法的需要，可以向有关机关提出协助请求。协助事项属于被请求机关职权范围内的，应当依法予以协助。
城市管理行政执法部门查处违法行为需要有关机关提供专业意见的，有关机关应当自收到协助函件之日起五个工作日内出具书面意见；案情复杂，需要延期的，应当书面说明理由并明确答复期限，且延长期限不得超过十个工作日。因法定事由不能提供协助的，应当以书面形式告知城市管理行政执法部门并说明理由。
行政机关实施与城市管理密切相关的行政许可，应当在作出行政许可决定后二个工作日内，将行政许可决定告知城市管理行政执法机关。城市管理行政执法机关实施与行政许可密切相关的行政处罚，应当在作出行政处罚决定后二个工作日内，将行政处罚决定告知实施行政许可的行政机关。
期限余量 · 「自收到协助函件之日起五个工作日内」
-/
def left_ff8081819ff54a6401a13eae9e456aec := remaining .workday 5
theorem rule_ff8081819ff54a6401a13eae9e456aec (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a13eae9e456aec .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff54a6401a13eae9e456aec .workday 4, left_ff8081819ff54a6401a13eae9e456aec .workday 5, left_ff8081819ff54a6401a13eae9e456aec .workday 6, left_ff8081819ff54a6401a13eae9e456aec .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文
第三十三条　违反本条例第二十三条规定，企业事业单位和其他生产经营者拒不执行停产或者限产、停止工地土石方作业、停止建（构）筑物拆除施工等重污染天气应急措施的，由生态环境、城市管理行政执法等部门按照职责分工，责令改正，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a13eaca929456b := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a13eaca929456b (fen : Nat) :
    fine_ff8081819ff54ab801a13eaca929456b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a13eaca929456b 999999, fine_ff8081819ff54ab801a13eaca929456b 1000000, fine_ff8081819ff54ab801a13eaca929456b 10000000, fine_ff8081819ff54ab801a13eaca929456b 10000001) =
    (false, true, true, false) := by decide

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文
第二十二条　违反本条例第十一条第一款规定，水产养殖者未采取循环水养殖、生物净化等措施，也未建设与养殖规模相适应的尾水处理等污染防治配套设施并确保正常运行的，由生态环境主管部门责令改正；拒不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a13e9bdcde3cf4 := inBand 100000 500000
theorem rule_ff808181a0bc9b0a01a13e9bdcde3cf4 (fen : Nat) :
    fine_ff808181a0bc9b0a01a13e9bdcde3cf4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13e9bdcde3cf4 99999, fine_ff808181a0bc9b0a01a13e9bdcde3cf4 100000, fine_ff808181a0bc9b0a01a13e9bdcde3cf4 500000, fine_ff808181a0bc9b0a01a13e9bdcde3cf4 500001) =
    (false, true, true, false) := by decide

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文
第三十三条　违反本条例第十六条第一款第十二项规定，设置工业固体废物贮存、处置的设施、场所的，由市、县（市、区）人民政府环境保护主管部门责令停止违法行为，限期改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a13e9dac2f696a := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a13e9dac2f696a (fen : Nat) :
    fine_ff8081819ff54a6401a13e9dac2f696a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a13e9dac2f696a 999999, fine_ff8081819ff54a6401a13e9dac2f696a 1000000, fine_ff8081819ff54a6401a13e9dac2f696a 10000000, fine_ff8081819ff54a6401a13e9dac2f696a 10000001) =
    (false, true, true, false) := by decide

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文
第四十五条　违反本条例第三十六条规定，旅游者擅自进入非开放区域的，由峨眉山保护管理机构给予批评教育，责令改正；拒不改正的，处五十元以上二百元以下罚款。
擅自从事探险、攀岩、滑翔等可能危及人身安全活动的，由峨眉山保护管理机构责令改正，处一百元以上五百元以下罚款；情节严重的，处五百元以上五千元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181a0bc9b0a01a13ea1fe383d8c := inBand 10000 50000
theorem rule_ff808181a0bc9b0a01a13ea1fe383d8c (fen : Nat) :
    fine_ff808181a0bc9b0a01a13ea1fe383d8c fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a13ea1fe383d8c 9999, fine_ff808181a0bc9b0a01a13ea1fe383d8c 10000, fine_ff808181a0bc9b0a01a13ea1fe383d8c 50000, fine_ff808181a0bc9b0a01a13ea1fe383d8c 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
