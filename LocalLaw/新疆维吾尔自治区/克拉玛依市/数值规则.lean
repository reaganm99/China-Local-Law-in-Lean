import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文
第十四条　养犬人姓名或者单位名称、联系方式、养犬地址等信息发生变更的，养犬人应当自信息变更之日起十五日内办理养犬变更登记手续。
养犬登记证、犬只电子身份标识、犬牌毁损或者灭失的，养犬人应当自毁损、灭失之日起十五日内申请补发或者重新植入。
饲养的犬只死亡、失踪的，养犬人应当到原登记机构办理注销手续。
期限余量 · 「自信息变更之日起十五日内」
-/
def left_ff8081819ff54ab801a0a316544e525d := remaining .day 15
theorem rule_ff8081819ff54ab801a0a316544e525d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0a316544e525d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a0a316544e525d .day 14, left_ff8081819ff54ab801a0a316544e525d .day 15, left_ff8081819ff54ab801a0a316544e525d .day 16, left_ff8081819ff54ab801a0a316544e525d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文
第二十一条　建设单位或者个人进行城乡建设活动，应当依照相关法律、法规的规定向市自然资源主管部门申请核发建设项目选址意见书、建设用地规划许可证、建设工程规划许可证及乡村建设规划许可证等。未经规划许可不得动工建设。
市自然资源主管部门应当自受理项目选址、规划许可申请之日起二十个工作日内对申请内容进行审查并作出决定，法律、法规另有规定的，从其规定。
建设单位或者个人取得选址意见书后二年内未取得建设项目批准、核准文件的，取得建设用地规划许可证后二年内未取得用地批准文件的，取得建设工程规划许可证后二年内未取得施工许可证或者取得乡村建设规划许可证二年内未施工的，可以在期限届满前三十日内向原核发机关申请办理延续手续；申请延续的期限不得超过一年；逾期未申请延续或者申请未获批准的，相应的选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证失效。
期限余量 · 「自然资源主管部门应当自受理项目选址、规划许可申请之日起二十个工作日内」
-/
def left_ff80808172b5fee80172fe2a75f41e83 := remaining .workday 20
theorem rule_ff80808172b5fee80172fe2a75f41e83 (used : Nat) :
    (∃ r : Int, left_ff80808172b5fee80172fe2a75f41e83 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80808172b5fee80172fe2a75f41e83 .workday 19, left_ff80808172b5fee80172fe2a75f41e83 .workday 20, left_ff80808172b5fee80172fe2a75f41e83 .workday 21, left_ff80808172b5fee80172fe2a75f41e83 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《克拉玛依市城区路面防滑规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
原文
第六条　违反本规定的行为，按照下列情形处罚：
（一）设计单位未按照规定的防滑标准进行城区路面防滑设计的，由住房和城乡建设部门责令改正；拒不改正的，处五万元以上二十万元以下的罚款。
（二）施工单位新建、改建、扩建城区路面不符合防滑建设设计标准的，由住房和城乡建设部门责令改正；拒不改正的，处路面防滑单项工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，依照《建设工程质量管理条例》相关规定处理。
（三）城区路面养护单位未按规定对城区路面进行维修养护的，由住房和城乡建设部门责令限期改正，给予警告。
（四）城区路面防滑责任单位未及时清除责任区内路面积水、积雪、积冰或者采取其他防滑措施的，由住房和城乡建设部门或者城市管理行政执法部门责令改正；拒不改正的，可以按面积处每平方米五元以上十元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081818c00e12e018c13e646cd337c := inBand 5000000 20000000
theorem rule_ff8081818c00e12e018c13e646cd337c (fen : Nat) :
    fine_ff8081818c00e12e018c13e646cd337c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081818c00e12e018c13e646cd337c 4999999, fine_ff8081818c00e12e018c13e646cd337c 5000000, fine_ff8081818c00e12e018c13e646cd337c 20000000, fine_ff8081818c00e12e018c13e646cd337c 20000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文
第三十条　违反本条例第二十六条第一项至第八项规定的，由区城市管理部门责令停止违法行为，对个人可以处五十元以上二百元以下罚款，对单位可以处二百元以上一千元以下罚款；属于从事经营活动的，可以处违法所得一倍以上三倍以下罚款，无违法所得的，可以处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818187c29b5001881ec963105880 := inBand 100000 1000000
theorem rule_ff80818187c29b5001881ec963105880 (fen : Nat) :
    fine_ff80818187c29b5001881ec963105880 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818187c29b5001881ec963105880 99999, fine_ff80818187c29b5001881ec963105880 100000, fine_ff80818187c29b5001881ec963105880 1000000, fine_ff80818187c29b5001881ec963105880 1000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文
第二十四条　违反本条例第十五条规定，驾驶不符合国家标准的电动三轮车、电动四轮车，在城市道路上行驶的，由公安机关交通管理部门处五元以上五十元以下罚款；拒绝接受罚款处罚的，可以扣留其车辆。当事人未在规定期限内接受处理，经公告三个月仍未接受处理的，公安机关交通管理部门对扣留的车辆依法处理。
罚款区间 · 「五元以上五十元以下罚款」
-/
def fine_ff8081819150415e0191bc571d2e4b83 := inBand 500 5000
theorem rule_ff8081819150415e0191bc571d2e4b83 (fen : Nat) :
    fine_ff8081819150415e0191bc571d2e4b83 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (fine_ff8081819150415e0191bc571d2e4b83 499, fine_ff8081819150415e0191bc571d2e4b83 500, fine_ff8081819150415e0191bc571d2e4b83 5000, fine_ff8081819150415e0191bc571d2e4b83 5001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文
第二十九条　违反本条例第二十四条规定的，由城市管理行政执法部门责令改正，处五千元以上二万元以下罚款；情节严重的，处二万元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff808081752b7d43017698bbf7cc2ab5 := inBand 2000000 5000000
theorem rule_ff808081752b7d43017698bbf7cc2ab5 (fen : Nat) :
    fine_ff808081752b7d43017698bbf7cc2ab5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808081752b7d43017698bbf7cc2ab5 1999999, fine_ff808081752b7d43017698bbf7cc2ab5 2000000, fine_ff808081752b7d43017698bbf7cc2ab5 5000000, fine_ff808081752b7d43017698bbf7cc2ab5 5000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文
第三十五条　违反本条例第二十六条规定，由工业和信息化主管部门责令改正，处二万元以上十万元以下罚款；拒不改正的，处十万元以上二十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8080816fbc57c1016fc612ca9d102d := inBand 2000000 10000000
theorem rule_ff8080816fbc57c1016fc612ca9d102d (fen : Nat) :
    fine_ff8080816fbc57c1016fc612ca9d102d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fc612ca9d102d 1999999, fine_ff8080816fbc57c1016fc612ca9d102d 2000000, fine_ff8080816fbc57c1016fc612ca9d102d 10000000, fine_ff8080816fbc57c1016fc612ca9d102d 10000001) =
    (false, true, true, false) := by decide

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文
第三十八条　信用服务机构、行业协会商会以及其他企业事业单位和社会组织及其工作人员，有违反本条例第三十二条规定行为之一的，由发展和改革部门或者有关监督管理部门按照管理权限责令改正，有违法所得的，没收违法所得；情节严重的，对单位处一万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处五千元以上五万元以下罚款。造成信用主体合法权益损害的，依法承担民事责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818180a12d01818aceb18065ff := inBand 1000000 10000000
theorem rule_ff8081818180a12d01818aceb18065ff (fen : Nat) :
    fine_ff8081818180a12d01818aceb18065ff fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818180a12d01818aceb18065ff 999999, fine_ff8081818180a12d01818aceb18065ff 1000000, fine_ff8081818180a12d01818aceb18065ff 10000000, fine_ff8081818180a12d01818aceb18065ff 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
