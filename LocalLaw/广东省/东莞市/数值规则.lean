import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文
第十四条　已登记的犬只死亡或者失踪的，养犬人应当自犬只死亡或者失踪之日起三十日内办理注销。
期限余量 · 「自犬只死亡或者失踪之日起三十日内」
-/
def left_ff8081818364d90301838e118d046e33 := remaining .day 30
theorem rule_ff8081818364d90301838e118d046e33 (used : Nat) :
    (∃ r : Int, left_ff8081818364d90301838e118d046e33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364d90301838e118d046e33 .day 29, left_ff8081818364d90301838e118d046e33 .day 30, left_ff8081818364d90301838e118d046e33 .day 31, left_ff8081818364d90301838e118d046e33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文
第十四条　出租屋信息应当自签订房屋租赁合同之日起三个工作日内报送；未签订合同的，应当自承租人入住之日起三个工作日内报送；承租人变更或者房屋停止出租的，应当自承租人变更之日起或者自停止出租之日起三个工作日内报送；转租房屋给他人的，应当自房屋转租之日起三个工作日内报送。
期限余量 · 「自房屋转租之日起三个工作日内」
-/
def left_ff8081818ba42296018bb72cbb7a222a := remaining .workday 3
theorem rule_ff8081818ba42296018bb72cbb7a222a (used : Nat) :
    (∃ r : Int, left_ff8081818ba42296018bb72cbb7a222a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818ba42296018bb72cbb7a222a .workday 2, left_ff8081818ba42296018bb72cbb7a222a .workday 3, left_ff8081818ba42296018bb72cbb7a222a .workday 4, left_ff8081818ba42296018bb72cbb7a222a .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文
第七条　自然人、法人和非法人组织对城市管理综合执法范围内的违法行为，有权向市12345政府服务热线进行投诉、举报。
市12345政府服务热线应当自接到投诉、举报之日起十五个工作日内将处理结果反馈投诉人、举报人。
期限余量 · 「自接到投诉、举报之日起十五个工作日内」
-/
def left_ff808081736bb19d01741ed17ef46fb4 := remaining .workday 15
theorem rule_ff808081736bb19d01741ed17ef46fb4 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01741ed17ef46fb4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff808081736bb19d01741ed17ef46fb4 .workday 14, left_ff808081736bb19d01741ed17ef46fb4 .workday 15, left_ff808081736bb19d01741ed17ef46fb4 .workday 16, left_ff808081736bb19d01741ed17ef46fb4 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文
第六条　排放、运输、消纳、综合利用建筑垃圾的，应当依法向市城市管理综合执法部门申请办理城市建筑垃圾处置证；市城市管理综合执法部门应当自受理申请之日起十个工作日内作出是否准予许可的决定。予以许可的，发放建筑垃圾处置证；不予许可的，应当书面告知申请人并说明理由。
个人在装饰装修用于居住的房屋过程中，免予办理建筑垃圾排放处置证。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff808181a1cf000801a2106b4b0d36ef := remaining .workday 10
theorem rule_ff808181a1cf000801a2106b4b0d36ef (used : Nat) :
    (∃ r : Int, left_ff808181a1cf000801a2106b4b0d36ef .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181a1cf000801a2106b4b0d36ef .workday 9, left_ff808181a1cf000801a2106b4b0d36ef .workday 10, left_ff808181a1cf000801a2106b4b0d36ef .workday 11, left_ff808181a1cf000801a2106b4b0d36ef .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文
第二十四条　任何单位和个人不得涂改、出租、出借、倒卖或者以其他形式非法转让户外广告设施设置许可证。
设置人名称依法变更的，应当自名称核准变更之日起三十日内向原审批部门办理变更手续。
期限余量 · 「自名称核准变更之日起三十日内」
-/
def left_ff8081817a332fe2017a36c1cc78036e := remaining .day 30
theorem rule_ff8081817a332fe2017a36c1cc78036e (used : Nat) :
    (∃ r : Int, left_ff8081817a332fe2017a36c1cc78036e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817a332fe2017a36c1cc78036e .day 29, left_ff8081817a332fe2017a36c1cc78036e .day 30, left_ff8081817a332fe2017a36c1cc78036e .day 31, left_ff8081817a332fe2017a36c1cc78036e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文
第四十三条　违反本条例第十条第一项规定，在禁止吸烟场所吸烟的，由该禁止吸烟场所行政管理部门或者卫生健康部门责令改正，拒不改正的，给予警告，并可处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff808181869cd8610186df424af26469 := inBand 5000 20000
theorem rule_ff808181869cd8610186df424af26469 (fen : Nat) :
    fine_ff808181869cd8610186df424af26469 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181869cd8610186df424af26469 4999, fine_ff808181869cd8610186df424af26469 5000, fine_ff808181869cd8610186df424af26469 20000, fine_ff808181869cd8610186df424af26469 20001) =
    (false, true, true, false) := by decide

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文
第三十二条　违反本条例第二十一条第四款规定，擅自占用、损坏水土保持设施的，由市水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
违反本条例第二十三条第二款规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由市水行政主管部门责令停止生产或者使用，直至验收合格，并处五万元以上五十万元以下的罚款。
前款所处五万元以上五十万元以下的罚款，依照以下违法情节予以处罚：
（一）生产建设项目占地面积一公顷以上二公顷以下，处五万元以上十五万元以下的罚款；
（二）生产建设项目占地面积二公顷以上五公顷以下的，处十五万元以上二十五万元以下的罚款；
（三）生产建设项目占地面积五公顷以上十公顷以下的，处二十五万元以上三十五万元以下的罚款；
（四）生产建设项目占地面积十公顷以上的，处三十五万元以上五十万元以下的罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081736ba7420173eaf1da5f38eb := inBand 1000000 5000000
theorem rule_ff808081736ba7420173eaf1da5f38eb (fen : Nat) :
    fine_ff808081736ba7420173eaf1da5f38eb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081736ba7420173eaf1da5f38eb 999999, fine_ff808081736ba7420173eaf1da5f38eb 1000000, fine_ff808081736ba7420173eaf1da5f38eb 5000000, fine_ff808081736ba7420173eaf1da5f38eb 5000001) =
    (false, true, true, false) := by decide

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文
第二十三条　业主委员会应当自选举产生之日起三十日内，向镇人民政府（街道办事处）备案。
报送资料齐全、符合有关规定的，镇人民政府（街道办事处）应当在收到上述材料后五个工作日内发出备案回执。业主委员会隐瞒有关情况或者提供虚假资料报送备案的，镇人民政府（街道办事处）应当撤销备案，并通告全体业主。
业主委员会办理备案手续后，可持备案证明向公安机关申请刻制业主大会和业主委员会印章。业主委员会印章应当标明业主委员会的名称、届数和任期，其使用应当遵守管理规约和业主大会议事规则的约定。业主委员会应当建立印章使用登记制度。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff8081818f19d70e018f4d117efe07ca := remaining .day 30
theorem rule_ff8081818f19d70e018f4d117efe07ca (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f4d117efe07ca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818f19d70e018f4d117efe07ca .day 29, left_ff8081818f19d70e018f4d117efe07ca .day 30, left_ff8081818f19d70e018f4d117efe07ca .day 31, left_ff8081818f19d70e018f4d117efe07ca .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文
第六十三条　违反本条例第四十一条第一款规定，实行排污许可重点管理的企业事业单位和其他生产经营者未按照国家规定安装、使用、维护、正常运行污染物排放自动监测、监控设备，未与市生态环境主管部门的监控设备联网，未保存原始监测记录，由市生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，可以责令限制生产、停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181a1cf000801a2107139eb3772 := inBand 2000000 20000000
theorem rule_ff808181a1cf000801a2107139eb3772 (fen : Nat) :
    fine_ff808181a1cf000801a2107139eb3772 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a1cf000801a2107139eb3772 1999999, fine_ff808181a1cf000801a2107139eb3772 2000000, fine_ff808181a1cf000801a2107139eb3772 20000000, fine_ff808181a1cf000801a2107139eb3772 20000001) =
    (false, true, true, false) := by decide

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文
第十八条　本条例施行后购置的符合现行国家标准的电动自行车所有人应当自购车之日起十五日内向居住地公安机关交通管理部门申请办理登记上牌。登记上牌前，驾驶人可持购车凭证临时通行。
本条例施行前购置的符合现行国家标准的电动自行车所有人，自本条例施行之日起六个月内，按本条例规定向公安机关交通管理部门申请办理登记上牌。
期限余量 · 「自行车所有人应当自购车之日起十五日内」
-/
def left_ff8081817e8f99c0017e948bed422b30 := remaining .day 15
theorem rule_ff8081817e8f99c0017e948bed422b30 (used : Nat) :
    (∃ r : Int, left_ff8081817e8f99c0017e948bed422b30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817e8f99c0017e948bed422b30 .day 14, left_ff8081817e8f99c0017e948bed422b30 .day 15, left_ff8081817e8f99c0017e948bed422b30 .day 16, left_ff8081817e8f99c0017e948bed422b30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文
第二十七条　违反本条例第十条第二款的规定，零散工业废水产生单位未采取防渗漏等措施，导致零散工业废水收集、储存设施存在滴、漏、渗、溢现象的，由生态环境部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff808181a1cf000801a2106e89543733 := inBand 2000000 20000000
theorem rule_ff808181a1cf000801a2106e89543733 (fen : Nat) :
    fine_ff808181a1cf000801a2106e89543733 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff808181a1cf000801a2106e89543733 1999999, fine_ff808181a1cf000801a2106e89543733 2000000, fine_ff808181a1cf000801a2106e89543733 20000000, fine_ff808181a1cf000801a2106e89543733 20000001) =
    (false, true, true, false) := by decide

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文
第四十三条　违反本条例第二十二条第二款规定，拆除、覆盖、擅自移动饮用水源保护区地理界标、警示标志、隔离防护措施或者监控设备的，由市生态环境部门责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818364d90301838e18bf806e42 := inBand 200000 1000000
theorem rule_ff8081818364d90301838e18bf806e42 (fen : Nat) :
    fine_ff8081818364d90301838e18bf806e42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818364d90301838e18bf806e42 199999, fine_ff8081818364d90301838e18bf806e42 200000, fine_ff8081818364d90301838e18bf806e42 1000000, fine_ff8081818364d90301838e18bf806e42 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
