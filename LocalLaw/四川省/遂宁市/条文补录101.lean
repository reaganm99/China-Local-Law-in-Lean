import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文
第二十九条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_2b25cd94db11_29 := moreThanHalf
theorem rule_2b25cd94db11_29 (total yes : Nat) :
    check_2b25cd94db11_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2b25cd94db11_29 6 3, check_2b25cd94db11_29 6 4, check_2b25cd94db11_29 5 3, check_2b25cd94db11_29 5 6, check_2b25cd94db11_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文
第四十八条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_2b25cd94db11_48 := moreThanHalf
theorem rule_2b25cd94db11_48 (total yes : Nat) :
    check_2b25cd94db11_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_2b25cd94db11_48 6 3, check_2b25cd94db11_48 6 4, check_2b25cd94db11_48 5 3, check_2b25cd94db11_48 5 6, check_2b25cd94db11_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第十六条　业主委员会组建换届小组的，换届小组成员组成和人数、产生方式、工作职责及终止情形等事项，按照业主大会议事规则约定执行。业主大会议事规则未约定的，业主委员会应当制定换届小组成员组成及运行工作规则，并在物业服务区域显著位置公示。
换届小组成员名单由业主委员会在物业服务区域显著位置公示，公示期不少于七日。业主对公示内容提出异议的，业主委员会应当及时答复。
数量下限 · 「不少于七日」
-/
def check_8fcc0df56b5b_16 := floorMet 7
theorem rule_8fcc0df56b5b_16 (actual : Nat) : check_8fcc0df56b5b_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_8fcc0df56b5b_16 6, check_8fcc0df56b5b_16 7, check_8fcc0df56b5b_16 8) = (false, true, true) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第二十条　法律法规规定、管理规约约定或者业主共同决定对业主共有资金进行审计的，业主委员会、物业服务人应当予以配合。
审计结果应当向全体业主公示，公示期不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_8fcc0df56b5b_20 := floorMet 30
theorem rule_8fcc0df56b5b_20 (actual : Nat) : check_8fcc0df56b5b_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8fcc0df56b5b_20 29, check_8fcc0df56b5b_20 30, check_8fcc0df56b5b_20 31) = (false, true, true) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第二十三条　物业管理委员会在物业服务区域选举产生业主委员会后停止履行职责，办理移交手续后自行解散。物业管理委员会任期一般不超过两年，在距任期届满六个月前应当推进选举业主委员会，不能依法选举产生业主委员会的，经专有部分面积占比百分之十以上的业主且人数占比百分之十以上的业主提出书面申请，街道办事处（乡镇人民政府）重新组建物业管理委员会。
物业管理委员会依法履行业主委员会相应职责，作出的决定违反法律法规规定的，街道办事处（乡镇人民政府）应当责令限期改正或者撤销，并通告全体业主。
数量上限 · 「不超过两年」
-/
def check_8fcc0df56b5b_23 := ceilingMet 2
theorem rule_8fcc0df56b5b_23 (actual : Nat) : check_8fcc0df56b5b_23 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8fcc0df56b5b_23 1, check_8fcc0df56b5b_23 2, check_8fcc0df56b5b_23 3) = (true, true, false) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第三十九条　物业服务人应当根据物业服务合同的约定进行绿化维护，定期组织植物修剪及有害生物防治，确保绿化景观整齐美观。
除物业服务合同约定的常规修剪以外，因影响到业主居住安全、通风、采光等正常生活，需要修剪共有绿地上绿化植物的，物业服务人应当制定符合城市园林绿化技术规范的修剪方案，征求城市园林绿化管理维护部门指导意见。修剪方案应当在物业服务区域显著位置公示，公示期不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_8fcc0df56b5b_39 := floorMet 5
theorem rule_8fcc0df56b5b_39 (actual : Nat) : check_8fcc0df56b5b_39 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_8fcc0df56b5b_39 4, check_8fcc0df56b5b_39 5, check_8fcc0df56b5b_39 6) = (false, true, true) := by decide

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文
第四十条　物业服务区域内按照规划设置的车位（库），应当首先满足业主需要。建设单位车位（库）有空余的，经公示后，可以临时出租给业主以外的单位或者个人，每次租期不得超过一年。
建设单位、物业服务人确需调整车位（库）租金和车辆停放服务费标准的，应当与业主委员会、业主协商价格调整方案，合理确定价格涨跌幅，不得超过同一地区、同一期间、同一档次、同种商品或者服务的市场平均价格的合理幅度。
数量上限 · 「不得超过一年」
-/
def check_8fcc0df56b5b_40 := ceilingMet 1
theorem rule_8fcc0df56b5b_40 (actual : Nat) : check_8fcc0df56b5b_40 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8fcc0df56b5b_40 0, check_8fcc0df56b5b_40 1, check_8fcc0df56b5b_40 2) = (true, true, false) := by decide

end LocalLaw.Supplement
