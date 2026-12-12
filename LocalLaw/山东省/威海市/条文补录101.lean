import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文
第十四条　公安机关交通管理部门可以在停车供需矛盾突出的区域，施划道路停车泊位。
施划道路停车泊位，应当制定施划方案。施划方案应当征求城市管理部门的意见，并在相关区域内公示征求公众意见，公示时间不得少于十五日。
公安机关交通管理部门应当对道路停车泊位的使用情况进行定期评估，根据评估结果需要调整的，应当制定调整方案。调整方案应当按照前款规定征求意见。
数量下限 · 「不得少于十五日」
-/
def check_b1f0c753829c_14 := floorMet 15
theorem rule_b1f0c753829c_14 (actual : Nat) : check_b1f0c753829c_14 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_b1f0c753829c_14 14, check_b1f0c753829c_14 15, check_b1f0c753829c_14 16) = (false, true, true) := by decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文
第二十六条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。表决前，法制委员会向全体会议作审议结果的报告。
过半数 · 「过半数」
-/
def check_8dabf71afec6_26 := moreThanHalf
theorem rule_8dabf71afec6_26 (total yes : Nat) :
    check_8dabf71afec6_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8dabf71afec6_26 6 3, check_8dabf71afec6_26 6 4, check_8dabf71afec6_26 5 3, check_8dabf71afec6_26 5 6, check_8dabf71afec6_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文
第四十二条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，法制委员会向全体会议作草案修改稿修改情况的说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的个别重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_8dabf71afec6_42 := moreThanHalf
theorem rule_8dabf71afec6_42 (total yes : Nat) :
    check_8dabf71afec6_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8dabf71afec6_42 6 3, check_8dabf71afec6_42 6 4, check_8dabf71afec6_42 5 3, check_8dabf71afec6_42 5 6, check_8dabf71afec6_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文
第七十四条　地方性法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
地方性法规解释的报批和公布适用本条例第四章的有关规定。
过半数 · 「过半数」
-/
def check_8dabf71afec6_74 := moreThanHalf
theorem rule_8dabf71afec6_74 (total yes : Nat) :
    check_8dabf71afec6_74 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8dabf71afec6_74 6 3, check_8dabf71afec6_74 6 4, check_8dabf71afec6_74 5 3, check_8dabf71afec6_74 5 6, check_8dabf71afec6_74 0 0) =
    (false, true, true, false, false) := by decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文
第三十二条　滨河、滨湖等滨水区域一线建筑高度应当与水系环境相协调，建筑后退河岸线、湖岸线不得少于二十米。
数量下限 · 「不得少于二十米」
-/
def check_aa6d0d64f364_32 := floorMet 20
theorem rule_aa6d0d64f364_32 (actual : Nat) : check_aa6d0d64f364_32 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_aa6d0d64f364_32 19, check_aa6d0d64f364_32 20, check_aa6d0d64f364_32 21) = (false, true, true) := by decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文
第三十五条　威海中心城区下列区域内新建、改建、扩建建筑高度应当符合以下要求：
（一）环翠楼、高角山、塔山构成的三角区域内不得超过六十米；
（二）环翠楼、东山宾馆、金线顶构成的三角区域内不得超过五十米；
（三）里口山城市山地公园区域内不得超过二十四米。
数量上限 · 「不得超过六十米」
-/
def check_aa6d0d64f364_35 := ceilingMet 60
theorem rule_aa6d0d64f364_35 (actual : Nat) : check_aa6d0d64f364_35 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_aa6d0d64f364_35 59, check_aa6d0d64f364_35 60, check_aa6d0d64f364_35 61) = (true, true, false) := by decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文
第三十九条　历史文化名城的核心保护区、历史文化街区内，新建建筑高度不得高于其周边的被认定为文物保护单位的建筑、历史建筑等保护主体。
历史文化街区建设控制地带内新建建筑高度不得超过十二米。
数量上限 · 「不得超过十二米」
-/
def check_aa6d0d64f364_39 := ceilingMet 12
theorem rule_aa6d0d64f364_39 (actual : Nat) : check_aa6d0d64f364_39 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_aa6d0d64f364_39 11, check_aa6d0d64f364_39 12, check_aa6d0d64f364_39 13) = (true, true, false) := by decide

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文
第五十八条　有关单位和个人有下列行为之一的，由县级以上人民政府民政部门责令改正；情节严重的，可以处三万元以下罚款：
（一）挤占和挪用养老服务设施用房、用地；
（二）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的。
有关单位和个人歧视、侮辱或者虐待老年人以及有其他侵犯老年人合法权益行为的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「三万元以下罚款」
-/
def check_f9d788f9021c_58 := ceilingMet 3000000
theorem rule_f9d788f9021c_58 (actual : Nat) : check_f9d788f9021c_58 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_f9d788f9021c_58 2999999, check_f9d788f9021c_58 3000000, check_f9d788f9021c_58 3000001) = (true, true, false) := by decide

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文
第六十三条　本条例中下列用语的含义：
（一）养老服务设施，是指专为老年人提供生活照料、康复护理、文体娱乐、精神慰藉、日间照料、短期托养、紧急救援等服务的设施，包括居家和社区养老服务用房、各类养老机构。
（二）特困人员，是指无劳动能力，无生活来源，无法定赡养、扶养义务人或者其法定赡养、扶养义务人无赡养、扶养能力的老年人。
（三）高龄老年人，是指八十周岁以上的老年人。
（四）计划生育家庭特别扶助对象，是指1933年1月1日以后出生，符合法律法规政策有关规定生育子女或者合法收养子女，只存活一个子女且该子女伤、病残（依法鉴定为三级以上残疾）或者死亡，未再生育或者收养子女的女方年满四十九周岁的夫妻。
年满周岁 · 「年满四十九周岁」
-/
def check_f9d788f9021c_63 := floorMet 49
theorem rule_f9d788f9021c_63 (actual : Nat) : check_f9d788f9021c_63 actual = true ↔ 49 - actual = 0 :=
  floor_gap 49 actual
example : (check_f9d788f9021c_63 48, check_f9d788f9021c_63 49, check_f9d788f9021c_63 50) = (false, true, true) := by decide

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文
第十三条　编制山体保护专项规划，应当广泛听取社会各方面的意见和建议。山体保护专项规划向社会公开征求意见的时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_59c3e7be575d_13 := floorMet 30
theorem rule_59c3e7be575d_13 (actual : Nat) : check_59c3e7be575d_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_59c3e7be575d_13 29, check_59c3e7be575d_13 30, check_59c3e7be575d_13 31) = (false, true, true) := by decide

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文
第十三条　文登西洋参种植企业、农民专业合作社应当建立种植档案，记录种苗来源、农业投入品使用情况、病虫害防治措施、种植与采收日期等信息。种植档案的保存期限自收获之日起不少于二年。
禁止虚假记录、伪造文登西洋参种植档案。
数量下限 · 「不少于二年」
-/
def check_f1b72052fde5_13 := floorMet 2
theorem rule_f1b72052fde5_13 (actual : Nat) : check_f1b72052fde5_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f1b72052fde5_13 1, check_f1b72052fde5_13 2, check_f1b72052fde5_13 3) = (false, true, true) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文
第五十三条　违反本条例第十八条第二款的规定，对于应当向海事管理机构申请发布航行警告或者航行通告而未申请发布的单位或者人员，由海事管理机构责令改正，可以处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_8fc48d1f0467_53 := ceilingMet 1000000
theorem rule_8fc48d1f0467_53 (actual : Nat) : check_8fc48d1f0467_53 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_8fc48d1f0467_53 999999, check_8fc48d1f0467_53 1000000, check_8fc48d1f0467_53 1000001) = (true, true, false) := by decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文
第十八条　全市自然岸线保有率不得低于百分之四十五。禁止违法占用、损害自然岸线。
比例下限 · 「不得低于百分之四十五」
-/
def check_329ec2c4b1d8_18 := fractionMin 45 100
theorem rule_329ec2c4b1d8_18 (total part : Nat) :
    check_329ec2c4b1d8_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 45 * total - 100 * part = 0 :=
  fraction_min_gap 45 100 total part
example : (check_329ec2c4b1d8_18 100 44, check_329ec2c4b1d8_18 100 45, check_329ec2c4b1d8_18 100 46, check_329ec2c4b1d8_18 0 0, check_329ec2c4b1d8_18 100 101) =
    (false, true, true, false, false) := by decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文
第二十八条　禁止在海岸带范围内新建工业排污口和城镇污水集中处理设施排污口。对在严格保护区域和限制开发区域以及重要渔业区域、盐场保护区域等需要特别保护的区域已设置的工业排污口和城镇污水集中处理设施排污口，应当清理拆除。
海岸带范围外新设置的向海洋排放的工业排污口和城镇污水集中处理设施排污口，应当实施排污口深海设置，实行离岸排放。排污口距离海岸线不得少于一千米，水深不得少于七米。排污口的设置应当根据海洋功能区划、海水动力条件和海底工程设施等有关情况确定。
禁止向海岸带及入海河流排放未经无害化处理，或者经无害化处理后未达到标准的污水。
数量下限 · 「不得少于一千米」
-/
def check_329ec2c4b1d8_28 := floorMet 1000
theorem rule_329ec2c4b1d8_28 (actual : Nat) : check_329ec2c4b1d8_28 actual = true ↔ 1000 - actual = 0 :=
  floor_gap 1000 actual
example : (check_329ec2c4b1d8_28 999, check_329ec2c4b1d8_28 1000, check_329ec2c4b1d8_28 1001) = (false, true, true) := by decide

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文
第三十八条　违反本条例第二十四条第二款第三项规定，在沙滩内擅自设置经营摊点的，由城市管理行政执法部门责令停止违法行为，没收违法所得，可以处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_329ec2c4b1d8_38 := ceilingMet 1000000
theorem rule_329ec2c4b1d8_38 (actual : Nat) : check_329ec2c4b1d8_38 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_329ec2c4b1d8_38 999999, check_329ec2c4b1d8_38 1000000, check_329ec2c4b1d8_38 1000001) = (true, true, false) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文
第八十一条　违反本条例第四十一条第三款规定，擅自设置、占用、损毁、撤除停车泊位及其附属设施的，由公安机关交通管理部门或者城市建设管理主管部门责令改正，可以处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_a351da003a05_81 := ceilingMet 50000
theorem rule_a351da003a05_81 (actual : Nat) : check_a351da003a05_81 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_a351da003a05_81 49999, check_a351da003a05_81 50000, check_a351da003a05_81 50001) = (true, true, false) := by decide

end LocalLaw.Supplement
