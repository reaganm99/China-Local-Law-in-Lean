import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第十三条　城乡规划报送审批前，组织编制单位应当通过政府网站和展示厅等进行公示，其中控制性详细规划在批准前还应当在所在地块的主要街道或者公共场所进行公示，乡规划、村庄规划通过现场或者政府网站进行公示。公示时间不得少于三十日。
城乡规划报送审批前，组织编制单位还应当采取论证会、听证会或者其他方式征求专家、公众、相关单位的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_751fefcb07a5_13 := floorMet 30
theorem rule_751fefcb07a5_13 (actual : Nat) : check_751fefcb07a5_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_751fefcb07a5_13 29, check_751fefcb07a5_13 30, check_751fefcb07a5_13 31) = (false, true, true) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第三十一条　建设工程规划许可的审批前公示应当至少进行现场公示和政府网站公示，公示期不得少于七日。公示期间涉及听证事项的，按照本条例第十四条规定执行。
建设工程规划许可后，建设单位应当在建设工程现场醒目位置设立公告牌，直至规划核实合格后方可拆除。
数量下限 · 「不得少于七日」
-/
def check_751fefcb07a5_31 := floorMet 7
theorem rule_751fefcb07a5_31 (actual : Nat) : check_751fefcb07a5_31 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_751fefcb07a5_31 6, check_751fefcb07a5_31 7, check_751fefcb07a5_31 8) = (false, true, true) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第三十五条　市、县（市）人民政府应当每届至少两次向本级人民代表大会常务委员会报告城乡规划的实施情况，并接受监督。
乡镇人民政府应当向本级人民代表大会报告城乡规划的实施情况，并接受监督。
数量下限 · 「至少两次」
-/
def check_751fefcb07a5_35 := floorMet 2
theorem rule_751fefcb07a5_35 (actual : Nat) : check_751fefcb07a5_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_751fefcb07a5_35 1, check_751fefcb07a5_35 2, check_751fefcb07a5_35 3) = (false, true, true) := by decide

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文
第四十九条　规划设计单位、建筑设计单位、勘察测绘单位未按照规划要求、规划条件进行设计、勘察、测绘，第三方评价机构作出错误影响评价的，责令改正；造成严重后果的，没收违法所得，可以并处行业收费标准一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_751fefcb07a5_49 := scaledBand 1 2
theorem rule_751fefcb07a5_49 (base paid : Nat) :
    check_751fefcb07a5_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_751fefcb07a5_49 101 100, check_751fefcb07a5_49 101 101, check_751fefcb07a5_49 101 202, check_751fefcb07a5_49 101 203, check_751fefcb07a5_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文
第四十七条　违反本条例第二十三条规定，未按照要求配套建设环境卫生设施的，处以警告，责令限期建设，并处该设施造价一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_9835f3a0e0aa_47 := scaledBand 1 3
theorem rule_9835f3a0e0aa_47 (base paid : Nat) :
    check_9835f3a0e0aa_47 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_9835f3a0e0aa_47 101 100, check_9835f3a0e0aa_47 101 101, check_9835f3a0e0aa_47 101 303, check_9835f3a0e0aa_47 101 304, check_9835f3a0e0aa_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第二十三条　更换城市主次干道行道树种的，由城市绿化行政主管部门按照下列程序进行：
（一）提出实施方案，实施方案中明确对原有行道树妥善移植的内容；
（二）组织专家论证会对更换的必要性和可行性进行论证评估；
（三）采取听证会、公示等形式征求社会公众意见，公示期不得少于三十日；
（四）提请市、县（市）人民政府常务会议审议通过，并报同级人民代表大会常务委员会备案。
其他单位和个人不得更换城市行道树种。
数量下限 · 「不得少于三十日」
-/
def check_a4212af67cb9_23 := floorMet 30
theorem rule_a4212af67cb9_23 (actual : Nat) : check_a4212af67cb9_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a4212af67cb9_23 29, check_a4212af67cb9_23 30, check_a4212af67cb9_23 31) = (false, true, true) := by decide

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文
第二十九条　违反本条例第十二条第一款第三项规定，建设单位未按照设计方案和施工图纸施工的，责令停止施工、限期改正或者采取其他补救措施；在主体工程竣工后的第一个绿化季节内未完成附属绿化工程的，责令限期完成，逾期未完成的，处未完成绿地建设预算费用一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a4212af67cb9_29 := scaledBand 1 3
theorem rule_a4212af67cb9_29 (base paid : Nat) :
    check_a4212af67cb9_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a4212af67cb9_29 101 100, check_a4212af67cb9_29 101 101, check_a4212af67cb9_29 101 303, check_a4212af67cb9_29 101 304, check_a4212af67cb9_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第十四条　餐厨垃圾产生、收集、运输、处理实行台账和联单管理。
餐厨垃圾产生者和收集、运输、处理企业应当建立台账，真实、完整记录每日餐厨垃圾的来源、种类、数量、去向等情况。
餐厨垃圾产生者和收集、运输、处理企业应当对交付的餐厨垃圾来源、种类、数量、去向等在电子联单中予以确认。
餐厨垃圾收集、运输、处理企业应当每月向城市管理部门报送上月餐厨垃圾收集、运输、处理台账和联单资料。城市管理部门应当对台账和联单资料的真实性进行核查。
台账和联单资料的保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_00fb21695229_14 := floorMet 2
theorem rule_00fb21695229_14 (actual : Nat) : check_00fb21695229_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_00fb21695229_14 1, check_00fb21695229_14 2, check_00fb21695229_14 3) = (false, true, true) := by decide

/- 《许昌市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768
原文
第十六条　餐厨垃圾收集、运输、处理企业在收集、运输环节，应当遵守下列规定：
（一）提供符合标准的餐厨垃圾专用收集容器，并定期对专用收集容器进行清洁、消毒，保持其完好、密闭、整洁；
（二）使用安装行驶装卸记录仪和监控设备、喷涂统一标识标志以及具有防臭味扩散、防抛洒、防滴漏功能的专用运输车辆密闭化运输餐厨垃圾，并保持车辆完好、密闭、整洁；
（三）按照环境卫生作业标准和相关规范，及时收集、运输餐厨垃圾，保持作业区域环境整洁，收集、运输间隔时限除遇到暴雨雪等恶劣天气，一般不超过二十四小时，并根据餐厨垃圾产生量和夏季炎热天气对餐厨垃圾存放的影响，及时调整收集、运输的时间和频次，提升收集、运输服务质量；
（四）发现交付的餐厨垃圾种类、数量、产生时间等出现异常情况，及时将相关情况和数据报送城市管理部门；
（五）法律、法规规定的其他要求。
数量上限 · 「不超过二十四小时」
-/
def check_00fb21695229_16 := ceilingMet 24
theorem rule_00fb21695229_16 (actual : Nat) : check_00fb21695229_16 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_00fb21695229_16 23, check_00fb21695229_16 24, check_00fb21695229_16 25) = (true, true, false) := by decide

end LocalLaw.Supplement
