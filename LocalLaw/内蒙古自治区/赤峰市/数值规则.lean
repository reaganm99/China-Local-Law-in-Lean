import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文
第四十一条　违反本条例第二十一条第四项规定，损坏、侵占农村牧区生活垃圾收集、运输设施和场所的，由苏木乡镇人民政府或者街道办事处责令改正，对单位处1000元以上5000元以下罚款，对个人处200元以上1000元以下罚款；造成损失的，依法予以赔偿。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8081819ff541ea01a07aafcd0e7725 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a07aafcd0e7725 (fen : Nat) :
    fine_ff8081819ff541ea01a07aafcd0e7725 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a07aafcd0e7725 99999, fine_ff8081819ff541ea01a07aafcd0e7725 100000, fine_ff8081819ff541ea01a07aafcd0e7725 500000, fine_ff8081819ff541ea01a07aafcd0e7725 500001) =
    (false, true, true, false) := by decide

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文
第二十九条　违反本条例第十五条规定，将地下水、生活饮用水作为景观河、人工湖用水的，由市或者旗县区人民政府水行政主管部门责令限期改正，处5万元以上10万元以下的罚款。
罚款区间 · 「5万元以上10万元以下的罚款」
-/
def fine_ff8081819ff54a6401a0570db7097b79 := inBand 5000000 10000000
theorem rule_ff8081819ff54a6401a0570db7097b79 (fen : Nat) :
    fine_ff8081819ff54a6401a0570db7097b79 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0570db7097b79 4999999, fine_ff8081819ff54a6401a0570db7097b79 5000000, fine_ff8081819ff54a6401a0570db7097b79 10000000, fine_ff8081819ff54a6401a0570db7097b79 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文
第三十六条　供热企业有违反本条例第二十一条规定行为之一的，由市、旗县区人民政府供热主管部门责令停止违法行为，限期改正，处5万元以上10万元以下罚款；给热用户造成损失的，依法承担赔偿责任。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff8081818b2884d0018b5105eae01e57 := inBand 5000000 10000000
theorem rule_ff8081818b2884d0018b5105eae01e57 (fen : Nat) :
    fine_ff8081818b2884d0018b5105eae01e57 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818b2884d0018b5105eae01e57 4999999, fine_ff8081818b2884d0018b5105eae01e57 5000000, fine_ff8081818b2884d0018b5105eae01e57 10000000, fine_ff8081818b2884d0018b5105eae01e57 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文
第三十四条　违反本条例第十一条、第十二条、第十三条、第十四条规定，工程施工未采取相应扬尘污染防治措施的，由市、旗县区人民政府住房城乡建设或者城市管理、交通运输、水行政、自然资源等部门按照职责分工责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081819ff54ab801a0570cdf083894 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a0570cdf083894 (fen : Nat) :
    fine_ff8081819ff54ab801a0570cdf083894 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0570cdf083894 999999, fine_ff8081819ff54ab801a0570cdf083894 1000000, fine_ff8081819ff54ab801a0570cdf083894 10000000, fine_ff8081819ff54ab801a0570cdf083894 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
原文
第四十二条　违反本条例第十三条第一项规定，在公共区域乱涂乱画、乱贴小广告的，由市、旗县区人民政府城市管理综合执法部门责令改正；拒不改正的，给予警告，并处100元以上1000元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def fine_ff808181844230ec01853f2cc8ee2eb8 := inBand 10000 100000
theorem rule_ff808181844230ec01853f2cc8ee2eb8 (fen : Nat) :
    fine_ff808181844230ec01853f2cc8ee2eb8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181844230ec01853f2cc8ee2eb8 9999, fine_ff808181844230ec01853f2cc8ee2eb8 10000, fine_ff808181844230ec01853f2cc8ee2eb8 100000, fine_ff808181844230ec01853f2cc8ee2eb8 100001) =
    (false, true, true, false) := by decide

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文
第十三条　电动车经公安机关交通管理部门登记，取得号牌后，方可上道路行驶。电动车登记之前，可以凭购车凭证临时上道路行驶，逾期未登记的不得上道路行驶。
申请电动自行车登记，应当自购车之日起15日内到公安机关交通管理部门申请，现场交验车辆，并提交所有人身份证明、购车凭证、强制性产品认证证书和电动自行车产品合格证，符合强制性国家标准的经登记后发放通行号牌，不符合强制性国家标准或者未经强制性产品认证的不予登记，不得上道路行驶；本条例施行之前购买的电动自行车未经登记的，应当在本条例施行之日起三个月内向公安机关交通管理部门申请登记，符合强制性国家标准的发放通行号牌，不符合强制性国家标准的发放临时通行号牌。
纳入道路机动车辆生产企业及产品公告的电动摩托车和低速电动车，按照有关法律、法规关于机动车的规定登记。
本条例施行之前购买的未纳入道路机动车辆生产企业及产品公告的电动摩托车和低速电动车未经登记的，应当在本条例施行之日起三个月内向公安机关交通管理部门申请登记，并提交所有人身份证明和购车凭证，发放临时通行号牌；本条例施行之后购买的未纳入道路机动车辆生产企业及产品公告的电动摩托车和低速电动车不予登记，不得上道路行驶。
临时通行号牌有效期和在农村牧区使用的电动车开始登记的时间由市人民政府根据实际情况确定。
期限余量 · 「自购车之日起15日内」
-/
def left_ff80818188d322d5018923b498f4324a := remaining .day 15
theorem rule_ff80818188d322d5018923b498f4324a (used : Nat) :
    (∃ r : Int, left_ff80818188d322d5018923b498f4324a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818188d322d5018923b498f4324a .day 14, left_ff80818188d322d5018923b498f4324a .day 15, left_ff80818188d322d5018923b498f4324a .day 16, left_ff80818188d322d5018923b498f4324a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文
第二十九条　违反本条例第十八条第七项、第九项规定，擅自修建陵园、坟墓、设立高压线塔、大型广告物或者其他影响红山文化遗址群环境风貌设施的，责令改正，造成严重后果的，对个人处1000元以上1万元以下的罚款，对单位处2万元以上20万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_ff808181844232f701853f3818c40bdd := inBand 100000 1000000
theorem rule_ff808181844232f701853f3818c40bdd (fen : Nat) :
    fine_ff808181844232f701853f3818c40bdd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181844232f701853f3818c40bdd 99999, fine_ff808181844232f701853f3818c40bdd 100000, fine_ff808181844232f701853f3818c40bdd 1000000, fine_ff808181844232f701853f3818c40bdd 1000001) =
    (false, true, true, false) := by decide

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文
第二十九条　违反本条例第十三条第五项规定，在遗址保护范围和建设控制地带内从事垦荒、放牧、规模化养殖、修渠、打井、深耕等活动的，由市或者旗县区人民政府文物主管部门责令改正，处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff8080816fbc57c10170d2adec267e3b := inBand 50000 500000
theorem rule_ff8080816fbc57c10170d2adec267e3b (fen : Nat) :
    fine_ff8080816fbc57c10170d2adec267e3b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8080816fbc57c10170d2adec267e3b 49999, fine_ff8080816fbc57c10170d2adec267e3b 50000, fine_ff8080816fbc57c10170d2adec267e3b 500000, fine_ff8080816fbc57c10170d2adec267e3b 500001) =
    (false, true, true, false) := by decide

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文
第二十条　违反本条例第九条规定，防火期内，在森林草原防火区野外用火或者未经批准擅自野外用火的，由市、旗县区人民政府林业草原主管部门责令停止违法行为，对单位处2万元以上10万元以下罚款，对个人处300元以上5000元以下罚款。
罚款区间 · 「2万元以上10万元以下罚款」
-/
def fine_ff8081819ff54ab801a0570e7b0738b6 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a0570e7b0738b6 (fen : Nat) :
    fine_ff8081819ff54ab801a0570e7b0738b6 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0570e7b0738b6 1999999, fine_ff8081819ff54ab801a0570e7b0738b6 2000000, fine_ff8081819ff54ab801a0570e7b0738b6 10000000, fine_ff8081819ff54ab801a0570e7b0738b6 10000001) =
    (false, true, true, false) := by decide

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文
第三十三条　违反本条例规定，在长城上种植作物、栽种树木或者放养牲畜的，由长城所在地旗县区人民政府文物主管部门责令改正，给予警告；情节严重的，对个人并处1000元以上5000元以下的罚款，对单位并处1万元以上5万元以下的罚款。
罚款区间 · 「1000元以上5000元以下的罚款」
-/
def fine_ff808181927f0e7b0196619d44f61f3d := inBand 100000 500000
theorem rule_ff808181927f0e7b0196619d44f61f3d (fen : Nat) :
    fine_ff808181927f0e7b0196619d44f61f3d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f0e7b0196619d44f61f3d 99999, fine_ff808181927f0e7b0196619d44f61f3d 100000, fine_ff808181927f0e7b0196619d44f61f3d 500000, fine_ff808181927f0e7b0196619d44f61f3d 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
