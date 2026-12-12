import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文
第三十二条　违反本条例第十九条规定的，由人民防空主管部门给予警告，责令限期修建，可以并处十万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_be37a6e5850b_32 := ceilingMet 10000000
theorem rule_be37a6e5850b_32 (actual : Nat) : check_be37a6e5850b_32 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_be37a6e5850b_32 9999999, check_be37a6e5850b_32 10000000, check_be37a6e5850b_32 10000001) = (true, true, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第十一条　职工人数在一百人以上的企业，职工代表人数按照不少于全体职工人数的百分之十确定，且不少于三十人；职工代表人数按全体职工人数的百分之十计算超过一百人的，一百人以上的部分可以由企业与工会协商确定。
数量下限 · 「不少于三十人」
-/
def check_450c1c9ee4cc_11 := floorMet 30
theorem rule_450c1c9ee4cc_11 (actual : Nat) : check_450c1c9ee4cc_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_450c1c9ee4cc_11 29, check_450c1c9ee4cc_11 30, check_450c1c9ee4cc_11 31) = (false, true, true) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第十三条　职工代表选举应当坚持民主、公正、公开的原则。选举单位的划分、职工代表的名额分配、职工代表候选人的产生方式由企业工会确定。职工代表候选人由职工民主推荐或者采用竞选的方式产生，经选举单位全体职工过半数同意，方可当选为职工代表。
职工代表任期与职工代表大会届期相同，可以连选连任。
过半数 · 「过半数」
-/
def check_450c1c9ee4cc_13 := moreThanHalf
theorem rule_450c1c9ee4cc_13 (total yes : Nat) :
    check_450c1c9ee4cc_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_450c1c9ee4cc_13 6 3, check_450c1c9ee4cc_13 6 4, check_450c1c9ee4cc_13 5 3, check_450c1c9ee4cc_13 5 6, check_450c1c9ee4cc_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第十四条　职工代表对选举单位的职工负责。对不称职或者因故不能履行代表职责的职工代表，经原选举单位全体职工五分之一以上联名提议且过半数同意予以罢免。
依法解除或者终止劳动合同的职工代表，其代表资格自行终止。
职工代表被罢免、解除或者终止劳动合同、辞去职工代表职务的，选举单位应当自职工代表出现空缺之日起三个月内补选。
罢免、补选结果由选举单位向企业工会备案，并由职工代表大会确认。
过半数 · 「过半数」
-/
def check_450c1c9ee4cc_14 := moreThanHalf
theorem rule_450c1c9ee4cc_14 (total yes : Nat) :
    check_450c1c9ee4cc_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_450c1c9ee4cc_14 6 3, check_450c1c9ee4cc_14 6 4, check_450c1c9ee4cc_14 5 3, check_450c1c9ee4cc_14 5 6, check_450c1c9ee4cc_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第十六条　职工代表履行下列义务:
（一）学习有关法律、法规、政策，提高政治、文化、技术、业务素质和参与管理的水平；
（二）代表职工合法利益，反映职工的意见和要求，执行职工代表大会的决议，做好职工代表大会交办的各项工作；
（三）每年至少一次向选举单位职工报告履职情况，并接受职工的评议和监督；
（四）保守履职期间知悉的企业商业秘密和技术秘密；
（五）法律、法规规定的其他义务。
数量下限 · 「至少一次」
-/
def check_450c1c9ee4cc_16 := floorMet 1
theorem rule_450c1c9ee4cc_16 (actual : Nat) : check_450c1c9ee4cc_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_450c1c9ee4cc_16 0, check_450c1c9ee4cc_16 1, check_450c1c9ee4cc_16 2) = (false, true, true) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第十八条　职工代表大会每年至少召开一次会议，每次会议应当有三分之二以上职工代表出席。
企业工会应当与企业协商确定会议议题草案和议案，并于会议召开十五日前以书面形式送达职工代表，由职工代表向职工征求意见。
职工代表大会闭会期间，如遇企业重大事项，经企业管理机构、工会或者三分之一以上职工代表提议，应当召开职工代表大会临时会议。
比例下限 · 「三分之二以上」
-/
def check_450c1c9ee4cc_18 := fractionMin 2 3
theorem rule_450c1c9ee4cc_18 (total part : Nat) :
    check_450c1c9ee4cc_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_450c1c9ee4cc_18 3 1, check_450c1c9ee4cc_18 3 2, check_450c1c9ee4cc_18 3 3, check_450c1c9ee4cc_18 0 0, check_450c1c9ee4cc_18 3 4) =
    (false, true, true, false, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第十九条　职工代表大会选举和审议通过重大事项时，应当采取无记名投票方式表决，须经企业全体职工代表过半数通过。
过半数 · 「过半数」
-/
def check_450c1c9ee4cc_19 := moreThanHalf
theorem rule_450c1c9ee4cc_19 (total yes : Nat) :
    check_450c1c9ee4cc_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_450c1c9ee4cc_19 6 3, check_450c1c9ee4cc_19 6 4, check_450c1c9ee4cc_19 5 3, check_450c1c9ee4cc_19 5 6, check_450c1c9ee4cc_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第二十二条　职工代表大会应当由会议选举的主席团主持。
主席团成员候选人名单由企业工会与职工代表大会各团（组）协商提出，经职工代表大会预备会议表决通过。其中一线职工、技术人员、中层以下管理人员不少于百分之五十。
职工代表按照选举单位组成代表团（组），并推选团（组）长。
比例下限 · 「不少于百分之五十」
-/
def check_450c1c9ee4cc_22 := fractionMin 50 100
theorem rule_450c1c9ee4cc_22 (total part : Nat) :
    check_450c1c9ee4cc_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_450c1c9ee4cc_22 100 49, check_450c1c9ee4cc_22 100 50, check_450c1c9ee4cc_22 100 51, check_450c1c9ee4cc_22 0 0, check_450c1c9ee4cc_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第四十条　工资集体协商的双方协商代表人数应当对等，且不得相互兼任，各方至少三人，并共同确定记录员一人。
数量下限 · 「至少三人」
-/
def check_450c1c9ee4cc_40 := floorMet 3
theorem rule_450c1c9ee4cc_40 (actual : Nat) : check_450c1c9ee4cc_40 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_450c1c9ee4cc_40 2, check_450c1c9ee4cc_40 3, check_450c1c9ee4cc_40 4) = (false, true, true) := by decide

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文
第五十六条　职工董事、职工监事的候选人由公司工会提名，经职工代表大会或者职工大会选举，全体职工代表或者全体职工过半数通过方可当选，选举结果应当报上一级工会备案。
公司工会主席、副主席应当作为职工董事、职工监事候选人人选。
职工董事、职工监事的任期与公司其他董事、监事的任期相同，可以连选连任。
职工董事、职工监事出现空缺，应当自空缺之日起三个月内进行补选。
过半数 · 「过半数」
-/
def check_450c1c9ee4cc_56 := moreThanHalf
theorem rule_450c1c9ee4cc_56 (total yes : Nat) :
    check_450c1c9ee4cc_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_450c1c9ee4cc_56 6 3, check_450c1c9ee4cc_56 6 4, check_450c1c9ee4cc_56 5 3, check_450c1c9ee4cc_56 5 6, check_450c1c9ee4cc_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文
第二十九条　违反本条例第十五条规定，未取得资质证书或者超越资质等级许可范围承揽信息工程的，由信息化主管部门责令改正，有违法所得的，没收违法所得，并可处以违法所得一倍以上三倍以下罚款；没有违法所得的，处以二万元罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a29dac7b1305_29 := scaledBand 1 3
theorem rule_a29dac7b1305_29 (base paid : Nat) :
    check_a29dac7b1305_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a29dac7b1305_29 101 100, check_a29dac7b1305_29 101 101, check_a29dac7b1305_29 101 303, check_a29dac7b1305_29 101 304, check_a29dac7b1305_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文
第十六条　重点管理区内接收临时寄养犬只的，犬只寄养数量不得超过一只，寄养时间不得超过三十日，且寄养的犬只已办理养犬登记手续。
数量上限 · 「不得超过三十日」
-/
def check_6b7c0005acd7_16 := ceilingMet 30
theorem rule_6b7c0005acd7_16 (actual : Nat) : check_6b7c0005acd7_16 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_6b7c0005acd7_16 29, check_6b7c0005acd7_16 30, check_6b7c0005acd7_16 31) = (true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第二十三条　因地下管线工程施工需要占用、挖掘道路，或者穿越道路增设管线设施的，建设单位应当依法征得城市道路主管部门的同意，并通过媒体向社会公告；影响交通安全的，建设单位应当依法征得公安机关交通管理部门的同意，由施工单位提前五日向社会公告。
提前量 · 「提前五日」
-/
def check_c7fd25d443ef_23 := leadDifference 5
theorem rule_c7fd25d443ef_23 (actual : Nat) : check_c7fd25d443ef_23 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_c7fd25d443ef_23 4, check_c7fd25d443ef_23 5, check_c7fd25d443ef_23 6) = (-1, 0, 1) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第四十五条　违反本条例第二十条第一款第四项规定，建设单位未同步敷设地下管线金属标识和信标的，以及违反第二十四条第二款规定，未经工程测绘将地下管线覆土的，由住房城乡建设行政主管部门或者相关行业管理部门责令其限期改正；逾期不改正的，处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_c7fd25d443ef_45 := ceilingMet 2000000
theorem rule_c7fd25d443ef_45 (actual : Nat) : check_c7fd25d443ef_45 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_c7fd25d443ef_45 1999999, check_c7fd25d443ef_45 2000000, check_c7fd25d443ef_45 2000001) = (true, true, false) := by decide

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文
第四十八条　违反本条例第二十三条规定，未征得城市道路主管部门的同意，擅自占用、挖掘道路施工的或者穿越道路增设管线设施的，由城市管理和行政执法部门责令限期改正，可以处以二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款上限 · 「二万元以下的罚款」
-/
def check_c7fd25d443ef_48 := ceilingMet 2000000
theorem rule_c7fd25d443ef_48 (actual : Nat) : check_c7fd25d443ef_48 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_c7fd25d443ef_48 1999999, check_c7fd25d443ef_48 2000000, check_c7fd25d443ef_48 2000001) = (true, true, false) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第十四条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向城乡规划主管部门依法申请核发建设项目选址意见书。
选址意见书有效期为一年。有效期满未取得批准或者核准文件的，建设单位或者个人应当在期限届满三十日前向城乡规划主管部门提出延期申请。经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定的期限内未取得批准或者核准文件的，建设项目选址意见书自行失效。
数量上限 · 「不得超过一年」
-/
def check_06f1855bafa6_14 := ceilingMet 1
theorem rule_06f1855bafa6_14 (actual : Nat) : check_06f1855bafa6_14 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_06f1855bafa6_14 0, check_06f1855bafa6_14 1, check_06f1855bafa6_14 2) = (true, true, false) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第十五条　在城市、县城、镇总体规划确定的建设用地范围内，使用国有土地或者集体建设用地进行建设活动的建设单位或者个人，应当取得城乡规划主管部门核发的建设用地规划许可证。
建设用地规划许可证应当载明建设用地的位置、范围、面积、用地性质、建设规模等，并附规划条件、用地红线图等材料。规划条件应当由城乡规划主管部门结合地块情况，依据控制性详细规划、相关技术标准和规范等确定。
建设单位或者个人应当自建设用地规划许可证核发之日起一年内，取得建设项目使用土地的有关证明文件。一年内未能取得使用土地有关证明文件的，建设单位或者个人应当在期限届满三十日内向城乡规划主管部门提出延期申请。经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得使用土地有关证明文件的，建设用地规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_06f1855bafa6_15 := ceilingMet 1
theorem rule_06f1855bafa6_15 (actual : Nat) : check_06f1855bafa6_15 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_06f1855bafa6_15 0, check_06f1855bafa6_15 1, check_06f1855bafa6_15 2) = (true, true, false) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第十六条　在城市、县城、镇总体规划确定的建设用地范围内，新建、改建、扩建项目的建设单位或者个人，应当向城乡规划主管部门依法申请核发建设工程规划许可证。
建设单位或者个人应当自建设工程规划许可证核发之日起两年内，取得建设项目施工许可证。两年内未能取得施工许可证的，建设单位或者个人应当在期限届满三十日内向城乡规划主管部门提出延期申请。经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得施工许可证的，建设工程规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_06f1855bafa6_16 := ceilingMet 1
theorem rule_06f1855bafa6_16 (actual : Nat) : check_06f1855bafa6_16 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_06f1855bafa6_16 0, check_06f1855bafa6_16 1, check_06f1855bafa6_16 2) = (true, true, false) := by decide

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文
第十七条　在村庄规划区内进行乡镇企业、新型农村社区、农村公共设施和公益事业建设的，建设单位或者个人应当向镇人民政府、街道办事处提出乡村建设规划许可申请，由镇人民政府、街道办事处报城乡规划主管部门依法核发乡村建设规划许可证。
建设单位或者个人应当自乡村建设规划许可证核发之日起两年内，取得建设项目施工许可证。两年内未能取得施工许可证的，建设单位或者个人应当在期限届满三十日内向城乡规划主管部门提出延期申请。经批准可以延期一次，期限不得超过一年；未获得延期批准或者在规定期限内未取得施工许可证的，乡村建设规划许可证自行失效。
数量上限 · 「不得超过一年」
-/
def check_06f1855bafa6_17 := ceilingMet 1
theorem rule_06f1855bafa6_17 (actual : Nat) : check_06f1855bafa6_17 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_06f1855bafa6_17 0, check_06f1855bafa6_17 1, check_06f1855bafa6_17 2) = (true, true, false) := by decide

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文
第二十六条　违反本办法第十三条、第十五条第(二)、(三)项禁止性规定的，由土地行政主管部门责令其停止违法行为，限期改正，恢复土地的原种植条件，处占用基本农田的耕地开垦费1倍以上2倍以下的罚款；违反第十五条第(四)、(五)项禁止性规定的，由水利、环保等行政主管部门依照有关法律、法规的规定处理；情节严重、构成犯罪的，依法追究刑事责任。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_ec16154cc421_26 := scaledBand 1 2
theorem rule_ec16154cc421_26 (base paid : Nat) :
    check_ec16154cc421_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_ec16154cc421_26 101 100, check_ec16154cc421_26 101 101, check_ec16154cc421_26 101 202, check_ec16154cc421_26 101 203, check_ec16154cc421_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第二十五条　城市管理部门应当会同有关部门，按照下列规定划定城市排水设施安全保护范围，并向社会公布：
（一）直径六百毫米以上排水管道外壁两侧各不少于五米的区域；
（二）直径不足六百毫米排水管道外壁两侧各不少于2.5米的区域；
（三）排水沟渠护坡边缘两侧各不少于三米的区域；
（四）泵站及其附属设施以规划用地红线为界。
在城市排水设施安全保护范围内，有关单位从事爆破、钻探、打桩、顶进、挖掘、取土等可能影响城市排水设施安全活动的，应当与设施所有权人或者管理人共同制定设施保护方案，并采取相应的安全防护措施。
数量下限 · 「不少于五米」
-/
def check_a706f4520460_25 := floorMet 5
theorem rule_a706f4520460_25 (actual : Nat) : check_a706f4520460_25 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a706f4520460_25 4, check_a706f4520460_25 5, check_a706f4520460_25 6) = (false, true, true) := by decide

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文
第四十条　市政基础设施改建、扩建、维修时，依附市政基础设施设置的管线、杆线等设施的所有权人或者管理人应当做好配合工作。
依附市政基础设施设置的管线、杆线等设施不能确定所有权人或者管理人的，城市管理部门或者相关行业主管部门应当在市级主要媒体上发布认领公告，公告时间不少于十五日。公告期满后仍无人认领的，城市管理部门或者相关行业主管部门应当根据有关规定予以处理。
数量下限 · 「不少于十五日」
-/
def check_a706f4520460_40 := floorMet 15
theorem rule_a706f4520460_40 (actual : Nat) : check_a706f4520460_40 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_a706f4520460_40 14, check_a706f4520460_40 15, check_a706f4520460_40 16) = (false, true, true) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第二十八条　商品房交付十五日前，房地产开发企业应当告知住房城乡建设主管部门交付时间，并在交付现场醒目位置公示开发项目及其配套建设的基础设施和公共服务配套设施验收合格文件。公示期限自交付之日起不得少于三十日。
住房城乡建设主管部门应当组织相关部门、单位对商品房交付条件和公示情况进行监督核实。不符合规定的，相关部门、单位应当书面通知房地产开发企业整改后交付。
数量下限 · 「不得少于三十日」
-/
def check_a18af50f8859_28 := floorMet 30
theorem rule_a18af50f8859_28 (actual : Nat) : check_a18af50f8859_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a18af50f8859_28 29, check_a18af50f8859_28 30, check_a18af50f8859_28 31) = (false, true, true) := by decide

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文
第四十条　房地产开发企业和商品房承销机构销售商品房设置样板房的，应当向买受人说明实际交付的商品房质量、设施设备以及装修标准等与样板房是否一致，并在商品房买卖合同中载明。
样板房保留时间自商品房集中交付买受人之日起不少于三个月。
鼓励房地产开发企业对样板房实施影像保全。
数量下限 · 「不少于三个月」
-/
def check_a18af50f8859_40 := floorMet 3
theorem rule_a18af50f8859_40 (actual : Nat) : check_a18af50f8859_40 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_a18af50f8859_40 2, check_a18af50f8859_40 3, check_a18af50f8859_40 4) = (false, true, true) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第十九条　资格预审文件或者招标文件的发售期不得少于五日。依法必须进行招标的工程建设项目提交资格预审申请文件的时间，自资格预审文件停止发售之日起不得少于五日；提交投标文件的时间，自招标文件开始发售之日起不得少于二十日。
招标人委托招标的，应当在发售期内将招标文件（资格预审文件）、招标公告（资格预审公告或者投标邀请书）文本、发布公告的媒介名称报送有关行政监督部门。
数量下限 · 「不得少于二十日」
-/
def check_c4f65ec0abb4_19 := floorMet 20
theorem rule_c4f65ec0abb4_19 (actual : Nat) : check_c4f65ec0abb4_19 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c4f65ec0abb4_19 19, check_c4f65ec0abb4_19 20, check_c4f65ec0abb4_19 21) = (false, true, true) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第三十七条　评标过程中，评标委员会发现投标人有下列情形之一的，应当否决其投标:
（一）投标文件未经投标单位盖章和法定代表人或者法定代表人委托人签字；
（二）投标联合体没有提交共同投标协议；
（三）投标人不符合国家或者招标文件规定的资格条件；
（四）同一投标人提交两个以上不同的投标文件或者投标报价，但招标文件要求提交备选投标的除外；
（五）投标报价低于成本或者高于招标文件设定的最高投标限价；
（六）投标文件没有对招标文件的实质性要求和条件作出响应；
（七）投标人有串通投标、弄虚作假、行贿等违法行为；
（八）法律、法规规定的其他情形。
评标委员会认为投标报价低于成本的，应当书面通知投标人澄清、说明。投标人应当采取书面形式澄清、说明，并提供相关证明。评标委员会认定投标报价低于成本的，应当经半数以上成员同意。
比例下限 · 「半数以上」
-/
def check_c4f65ec0abb4_37 := fractionMin 1 2
theorem rule_c4f65ec0abb4_37 (total part : Nat) :
    check_c4f65ec0abb4_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_c4f65ec0abb4_37 2 0, check_c4f65ec0abb4_37 2 1, check_c4f65ec0abb4_37 2 2, check_c4f65ec0abb4_37 0 0, check_c4f65ec0abb4_37 2 3) =
    (false, true, true, false, false) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十八条　招标人超过本条例规定的比例收取投标保证金、履约保证金或者不按照规定退还投标保证金及银行同期存款利息的，由有关行政监督部门责令改正，可以处五万元以下的罚款；给他人造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_c4f65ec0abb4_58 := ceilingMet 5000000
theorem rule_c4f65ec0abb4_58 (actual : Nat) : check_c4f65ec0abb4_58 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c4f65ec0abb4_58 4999999, check_c4f65ec0abb4_58 5000000, check_c4f65ec0abb4_58 5000001) = (true, true, false) := by decide

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文
第五十九条　违反本条例规定，招标人不按照规定组建评标委员会，或者不按照规定确定、更换评标委员会成员的，由有关行政监督部门责令改正，可以处十万元以下的罚款，对单位直接负责的主管人员和其他直接责任人员依法给予处分；违法确定或者更换的评标委员会成员作出的评审结论无效，依法重新进行评审。
罚款上限 · 「十万元以下的罚款」
-/
def check_c4f65ec0abb4_59 := ceilingMet 10000000
theorem rule_c4f65ec0abb4_59 (actual : Nat) : check_c4f65ec0abb4_59 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_c4f65ec0abb4_59 9999999, check_c4f65ec0abb4_59 10000000, check_c4f65ec0abb4_59 10000001) = (true, true, false) := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第十九条　违反本规定第十条第（一）项规定，擅自在林地内开垦种植农作物造成林木毁坏的，依法赔偿损失；由区、县以上林业行政主管部门责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_bba5986f57b5_19 := scaledBand 1 5
theorem rule_bba5986f57b5_19 (base paid : Nat) :
    check_bba5986f57b5_19 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_bba5986f57b5_19 101 100, check_bba5986f57b5_19 101 101, check_bba5986f57b5_19 101 505, check_bba5986f57b5_19 101 506, check_bba5986f57b5_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第二十六条　违反本规定第十四条规定，收购明知是盗伐、滥伐的林木的，由区、县以上林业行政主管部门责令停止违法行为，没收违法收购的林木或者销售所得，可以并处违法收购林木价款一倍以上三倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_bba5986f57b5_26 := scaledBand 1 3
theorem rule_bba5986f57b5_26 (base paid : Nat) :
    check_bba5986f57b5_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_bba5986f57b5_26 101 100, check_bba5986f57b5_26 101 101, check_bba5986f57b5_26 101 303, check_bba5986f57b5_26 101 304, check_bba5986f57b5_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文
第二十七条　违反本规定第十七条规定，未经林业行政主管部门批准，擅自在林地内采石、挖沙、取土造成林木毁坏的，依法赔偿损失；由区、县以上林业行政主管部门责令停止违法行为、补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_bba5986f57b5_27 := scaledBand 1 5
theorem rule_bba5986f57b5_27 (base paid : Nat) :
    check_bba5986f57b5_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_bba5986f57b5_27 101 100, check_bba5986f57b5_27 101 101, check_bba5986f57b5_27 101 505, check_bba5986f57b5_27 101 506, check_bba5986f57b5_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第四十九条　违反本条例第十三条规定，未取得取水申请批准文件擅自建设取水工程的，责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除或者封闭其取水工程；逾期不拆除或者不封闭其取水工程的，由水行政主管部门组织拆除或者封闭，所需费用由违法行为人承担，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_dc53312064fc_49 := ceilingMet 5000000
theorem rule_dc53312064fc_49 (actual : Nat) : check_dc53312064fc_49 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_dc53312064fc_49 4999999, check_dc53312064fc_49 5000000, check_dc53312064fc_49 5000001) = (true, true, false) := by decide

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文
第五十八条　违反本条例规定，拒不缴纳或者拖欠水资源费及超计划用水加价水资源费的，由水行政主管部门给予警告，责令限期缴纳；逾期不缴纳的，从滞纳之日起按日加收应缴额千分之二的滞纳金，处应缴或者补缴水资源费一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_dc53312064fc_58 := scaledBand 1 5
theorem rule_dc53312064fc_58 (base paid : Nat) :
    check_dc53312064fc_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_dc53312064fc_58 101 100, check_dc53312064fc_58 101 101, check_dc53312064fc_58 101 505, check_dc53312064fc_58 101 506, check_dc53312064fc_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第二十条　有关部门或单位在修建道路以及停电、停水、切断通信线路时有可能影响灭火救援的，应当提前二十四小时通知公安机关消防机构。
提前量 · 「提前二十四小时」
-/
def check_7e20130375a1_20 := leadDifference 24
theorem rule_7e20130375a1_20 (actual : Nat) : check_7e20130375a1_20 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_7e20130375a1_20 23, check_7e20130375a1_20 24, check_7e20130375a1_20 25) = (-1, 0, 1) := by decide

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文
第五十九条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令改正，对单位处一千元以下罚款，对直接责任人员可以处警告或五百元以下罚款:
（一）消防控制室值守人员脱岗的；
（二）人员密集场所常闭式防火门未保持常闭状态的；
（三）人员密集场所防火卷帘下放置物品的；
（四）人员密集场所的厨房油气烟道未定期清理的。
罚款上限 · 「一千元以下罚款」
-/
def check_7e20130375a1_59 := ceilingMet 100000
theorem rule_7e20130375a1_59 (actual : Nat) : check_7e20130375a1_59 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_7e20130375a1_59 99999, check_7e20130375a1_59 100000, check_7e20130375a1_59 100001) = (true, true, false) := by decide

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文
第十五条　烟草专卖行政主管部门的专卖检查人员进行烟草专卖检查时不得少于两人，并应当出示烟草专卖执法检查证件；未出示的，当事人有权拒绝检查。
数量下限 · 「不得少于两人」
-/
def check_15b5ac0d291c_15 := floorMet 2
theorem rule_15b5ac0d291c_15 (actual : Nat) : check_15b5ac0d291c_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_15b5ac0d291c_15 1, check_15b5ac0d291c_15 2, check_15b5ac0d291c_15 3) = (false, true, true) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第二十条　 
因燃气设施施工、检修等原因确需降压或者停气的，管道燃气经营企业应当提前四十八小时予以公告或者书面通知燃气用户，并按照有关规定及时恢复供气；因突发事件降压或者停气的，应当及时通知燃气用户。
燃气经营企业停业或者歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地的区县住房城乡建设主管部门报告，经批准方可停业、歇业。
提前量 · 「提前四十八小时」
-/
def check_01e3bef050d1_20 := leadDifference 48
theorem rule_01e3bef050d1_20 (actual : Nat) : check_01e3bef050d1_20 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_01e3bef050d1_20 47, check_01e3bef050d1_20 48, check_01e3bef050d1_20 49) = (-1, 0, 1) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十条　违反本条例规定，有第二十四条第一项至第六项行为之一的，由住房城乡建设主管部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
盗用燃气的，依照有关治安管理处罚的法律规定进行处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「十万元以下罚款」
-/
def check_01e3bef050d1_50 := ceilingMet 10000000
theorem rule_01e3bef050d1_50 (actual : Nat) : check_01e3bef050d1_50 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_01e3bef050d1_50 9999999, check_01e3bef050d1_50 10000000, check_01e3bef050d1_50 10000001) = (true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十二条　违反本条例第二十八条第一款规定的，由住房城乡建设主管部门责令限期改正；逾期不改正的，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_01e3bef050d1_52 := ceilingMet 1000000
theorem rule_01e3bef050d1_52 (actual : Nat) : check_01e3bef050d1_52 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_01e3bef050d1_52 999999, check_01e3bef050d1_52 1000000, check_01e3bef050d1_52 1000001) = (true, true, false) := by decide

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文
第五十三条　违反本条例第二十九条规定的，由区县住房城乡建设主管部门责令限期改正，没收违法所得；逾期不改正的，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_01e3bef050d1_53 := ceilingMet 1000000
theorem rule_01e3bef050d1_53 (actual : Nat) : check_01e3bef050d1_53 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_01e3bef050d1_53 999999, check_01e3bef050d1_53 1000000, check_01e3bef050d1_53 1000001) = (true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十二条　业主委员会是业主大会的执行机构，依照有关法律、法规规定和业主大会的授权开展活动，接受业主大会和业主的监督。
业主委员会履行下列职责：
（一）召集并主持业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）执行业主大会的决议、决定；
（四）拟定共有部分、共有资金使用与管理办法草案；
（五）监督专项维修资金的使用以及组织专项维修资金的补建、再次筹集；
（六）督促业主按时支付物业服务费，监督和协助物业服务人履行物业服务合同；
（七）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行劝阻、制止；
（八）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（九）定期向业主通报工作情况；
（十）协调解决因物业使用、维护和管理产生的纠纷；
（十一）业主大会赋予的其他职责。
业主委员会应当听取业主、物业使用人对物业管理和业主委员会日常工作的意见和建议，接受业主查询其所保管的物业管理信息。
业主委员会不得决定应由业主大会决定的事项。业主大会不得授权业主委员会决定应由业主大会决定的事项。
使用业主大会、业主委员会印章，应当经业主委员会过半数成员签字同意。
过半数 · 「过半数」
-/
def check_a19fcb1ab656_32 := moreThanHalf
theorem rule_a19fcb1ab656_32 (total yes : Nat) :
    check_a19fcb1ab656_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a19fcb1ab656_32 6 3, check_a19fcb1ab656_32 6 4, check_a19fcb1ab656_32 5 3, check_a19fcb1ab656_32 5 6, check_a19fcb1ab656_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第三十三条　业主委员会应当按照业主大会议事规则的规定定期召开会议，经三分之一以上业主委员会成员提议，业主委员会应当召开临时会议。
业主委员会会议由主任或者执行成员负责召集。业主委员会会议应当有三分之二以上成员出席，成员不得委托他人参会，作出决定时应当经全体成员过半数签字同意。候补成员可以列席业主委员会会议，但不具有表决权。
业主委员会应当在会议召开五日前将会议议题告知居民委员会，在物业服务区域内显著位置公示，并听取意见和建议。居民委员会可以根据情况派代表参加。
过半数 · 「过半数」
-/
def check_a19fcb1ab656_33 := moreThanHalf
theorem rule_a19fcb1ab656_33 (total yes : Nat) :
    check_a19fcb1ab656_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a19fcb1ab656_33 6 3, check_a19fcb1ab656_33 6 4, check_a19fcb1ab656_33 5 3, check_a19fcb1ab656_33 5 6, check_a19fcb1ab656_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第五十一条　物业服务区域突发失管状态时，街道办事处、镇人民政府应当确定应急物业服务人，提供保洁、秩序维护、共用设施设备运行管理等基本物业服务，并及时告知区县城市管理部门。
提供应急物业服务的，街道办事处、镇人民政府应当将服务内容、服务期限、服务费用等相关内容在物业服务区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处、镇人民政府应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_a19fcb1ab656_51 := ceilingMet 6
theorem rule_a19fcb1ab656_51 (actual : Nat) : check_a19fcb1ab656_51 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a19fcb1ab656_51 5, check_a19fcb1ab656_51 6, check_a19fcb1ab656_51 7) = (true, true, false) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第五十五条　因政府指导价变动需要调整普通住宅前期物业服务收费标准的，物业服务人应当在政府指导价变动范围内作相应调整。
因服务成本变化需要调整普通住宅前期物业服务收费标准的，物业服务人应当遵循下列程序：
（一）委托具有资质的中介机构对上一年度物业服务项目经营情况进行审计，审计报告在物业服务区域内显著位置公示三十日；
（二）将拟调整的收费标准、服务内容和标准在物业服务区域内显著位置公示三十日，并书面告知街道办事处、镇人民政府、居民委员会以及区县发展改革、市场监督管理和城市管理部门；
（三）调价方案按照本条例第二十六条规定表决同意后，表决结果应当在物业服务区域内显著位置公示，公示时间不得少于七日。
数量下限 · 「不得少于七日」
-/
def check_a19fcb1ab656_55 := floorMet 7
theorem rule_a19fcb1ab656_55 (actual : Nat) : check_a19fcb1ab656_55 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a19fcb1ab656_55 6, check_a19fcb1ab656_55 7, check_a19fcb1ab656_55 8) = (false, true, true) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第六十条　建设单位、物业服务人、业主委员会利用业主的共有部分产生的收入，在扣除合理成本后产生的收益属于业主共有。下列收益属于业主共有：
（一）利用小区公共道路或者场地设置停车位收取的车位场地使用费；
（二）利用电梯、车库、场地、楼体等共用部位、共用设施设备发布广告的经营性收入；
（三）利用物业服务用房或者公共区域获取的收入；
（四）法律、法规规定的其他应当归业主共有的收入。
共有部分收益的管理与分配由业主大会决定。
共有部分收益由物业服务人代为管理的，应当单独列账，独立核算，并接受业主委员会的监督；由业主委员会自行管理的，应当以业主委员会名义开设共有部分收益账户，接受业主和居民委员会的监督。共有部分收益应当按季度在物业服务区域内显著位置公示，公示日期不少于三十日。
业主委员会成员或者十名以上业主对共有部分收益有异议的，可以查询有关财务账簿。
数量下限 · 「不少于三十日」
-/
def check_a19fcb1ab656_60 := floorMet 30
theorem rule_a19fcb1ab656_60 (actual : Nat) : check_a19fcb1ab656_60 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a19fcb1ab656_60 29, check_a19fcb1ab656_60 30, check_a19fcb1ab656_60 31) = (false, true, true) := by decide

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文
第六十七条　应急维修竣工验收后，物业服务人、业主委员会、相关业主、居民委员会等维修资金使用申请人应当将下列材料在物业服务区域内显著位置进行公示：
（一）维修、更新、改造方案；
（二）工程造价结算报告；
（三）工程验收合格证明；
（四）涉及户数和清册、分摊方案；
（五）区县城市管理部门要求公示的其他材料。
公示时间不少于五日。公示期满后，申请人按照规定申请列支专项维修资金。
数量下限 · 「不少于五日」
-/
def check_a19fcb1ab656_67 := floorMet 5
theorem rule_a19fcb1ab656_67 (actual : Nat) : check_a19fcb1ab656_67 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_a19fcb1ab656_67 4, check_a19fcb1ab656_67 5, check_a19fcb1ab656_67 6) = (false, true, true) := by decide

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文
第三十条　维护保养单位应当履行下列义务：
（一）按照电梯安全技术规范、相关标准和使用维护保养说明的要求，制定维护保养计划和方案，开展维护保养工作;
（二）现场作业不得少于二人，作业现场应当设置警示标志，采取安全防护措施，保证作业安全;
（三）设立二十四小时维护保养值班电话，及时受理电梯故障报告;
（四）实施或者配合应急救援机构救援;
（五）真实、完整记录每台电梯维护保养和故障处置情况，维护保养记录(含无纸化电梯维护保养记录)保存期限不少于四年;
（六）协助使用管理单位制定电梯安全管理制度和专项应急预案，配合使用管理单位进行应急演练;
（七）对维护保养作业人员进行安全教育和技能培训，安全教育和技能培训记录保存期限不少于四年。
数量下限 · 「不得少于二人」
-/
def check_67190466cbb5_30 := floorMet 2
theorem rule_67190466cbb5_30 (actual : Nat) : check_67190466cbb5_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_67190466cbb5_30 1, check_67190466cbb5_30 2, check_67190466cbb5_30 3) = (false, true, true) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第二十三条　 **指挥调度人员接到呼救信息后，应当按照是否为急危重症患者进行分类和信息登记，按照就急、就近的原则，在接听完呼救信息后一分钟内向"120"急救医院发出调度指令，并根据具体情况对患者或者现场其他人员给予必要的急救指导。
发生突发传染病疫情时，应当按照疫情防控要求和有关规定施救。指挥调度人员在获知患者具有相关症状且有流行病学史时，应当向具备传染病救治条件和能力的"120"急救医院发出调度指令。
市医疗急救指挥机构应当妥善保存"120"呼救专线电话录音、派车记录资料，保存时间不少于两年。
数量下限 · 「不少于两年」
-/
def check_a3808cc90842_23 := floorMet 2
theorem rule_a3808cc90842_23 (actual : Nat) : check_a3808cc90842_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a3808cc90842_23 1, check_a3808cc90842_23 2, check_a3808cc90842_23 3) = (false, true, true) := by decide

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文
第三十六条　大型会议或者文体、商业等大型群众性活动的承办单位，应当提前三日将会议或者活动的时间、地点、参加人数等有关事项书面告知卫生健康主管部门。
提前量 · 「提前三日」
-/
def check_a3808cc90842_36 := leadDifference 3
theorem rule_a3808cc90842_36 (actual : Nat) : check_a3808cc90842_36 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_a3808cc90842_36 2, check_a3808cc90842_36 3, check_a3808cc90842_36 4) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
