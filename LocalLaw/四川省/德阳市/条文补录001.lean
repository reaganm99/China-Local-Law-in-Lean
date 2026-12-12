import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文
第五十五条　市人民政府依法制定的规章，由市人民政府法制机构在公布之日起三十日内报常务委员会备案。报送备案的文件应当包括备案报告、相关公告、规章正式文本、有关修改或者废止的决定、起草或者修改情况的说明、制定或者修改的主要依据以及其他参考资料等。
常务委员会办事机构收到报送备案的文件后，应当及时进行登记，并分送有关的专门委员会、常务委员会工作机构进行审查。
日数余量 · 「三十日内」
-/
def check_bf0f55f0c6b3_55 := remaining .day 30
theorem rule_bf0f55f0c6b3_55 (used : Nat) :
    (∃ r : Int, check_bf0f55f0c6b3_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bf0f55f0c6b3_55 .day 29, check_bf0f55f0c6b3_55 .day 30, check_bf0f55f0c6b3_55 .day 31, check_bf0f55f0c6b3_55 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文
第五十八条　市人民政府应当在收到审查意见之日起三十日内，研究提出是否修改或者废止的意见，并向常务委员会反馈。
市人民政府按照审查意见对其发布的规章进行修改或者废止的，审查终止。
市人民政府未按照审查意见对其发布的规章进行修改或者废止的，法制委员会、有关的专门委员会、常务委员会工作机构可以向主任会议提出修改、废止或者撤销的议案、建议，由主任会议决定提请常务委员会会议审议决定。
日数余量 · 「三十日内」
-/
def check_bf0f55f0c6b3_58 := remaining .day 30
theorem rule_bf0f55f0c6b3_58 (used : Nat) :
    (∃ r : Int, check_bf0f55f0c6b3_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_bf0f55f0c6b3_58 .day 29, check_bf0f55f0c6b3_58 .day 30, check_bf0f55f0c6b3_58 .day 31, check_bf0f55f0c6b3_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文
第五十二条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_493a3e7989c6_52 := reached 20230901
theorem rule_493a3e7989c6_52 (d : Nat) (h : check_493a3e7989c6_52 d) (later : Nat) (le : d ≤ later) :
    check_493a3e7989c6_52 later := reached_later h le
example : ¬ check_493a3e7989c6_52 20230831 ∧ check_493a3e7989c6_52 20230901 := by
  unfold check_493a3e7989c6_52 reached
  decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文
第十五条　违反本条例第八条第二款规定，擅自改变、损坏华强沟水库饮用水水源保护设施设备和标识标牌的，由生态环境主管部门责令停止违法行为，恢复原状；情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_423f8109b586_15 := inBand 200000 2000000
theorem rule_423f8109b586_15 (fen : Nat) :
    check_423f8109b586_15 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_423f8109b586_15 199999, check_423f8109b586_15 200000, check_423f8109b586_15 2000000, check_423f8109b586_15 2000001) =
    (false, true, true, false) := by decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文
第十六条　违反本条例第九条第一款第一项规定，在二级保护区水域范围内从事游泳、垂钓、水上娱乐等污染华强沟水库饮用水水体活动的，由生态环境主管部门责令停止违法行为，对单位可以处一万元以上五万元以下罚款，对个人可以处一百元以上五百元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_423f8109b586_16 := inBand 1000000 5000000
theorem rule_423f8109b586_16 (fen : Nat) :
    check_423f8109b586_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_423f8109b586_16 999999, check_423f8109b586_16 1000000, check_423f8109b586_16 5000000, check_423f8109b586_16 5000001) =
    (false, true, true, false) := by decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文
第十八条　企业事业单位违反本条例第十三条第二款规定，迟报、谎报、瞒报、漏报饮用水水源污染事故造成影响的，由生态环境主管部门责令改正，处一万元以上五万元以下罚款；造成严重后果或者重大影响的，由生态环境主管部门处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_423f8109b586_18 := inBand 1000000 5000000
theorem rule_423f8109b586_18 (fen : Nat) :
    check_423f8109b586_18 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_423f8109b586_18 999999, check_423f8109b586_18 1000000, check_423f8109b586_18 5000000, check_423f8109b586_18 5000001) =
    (false, true, true, false) := by decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文
第十九条　违反本条例规定有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人依法给予处理：
（一）擅自调整饮用水水源保护区、准保护区的；
（二）未严格执行水源环境保护和污染防治专项规划的；
（三）未正确履行职责开展执法检查、日常巡查、水质监测和评估的；
（四）对污染源未采取有效措施及时治理的；
（五）因监督管理失职导致饮用水水源水质不达标的；
（六）发生事故或者突发事件未按照规定启动应急预案的；
（七）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「违反本条例规定有下列行为之一的，由有权机关对负有责任的主管人员和直接责任人依法给予处理：」
-/
def check_423f8109b586_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_423f8109b586_19 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_423f8109b586_19 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_423f8109b586_19, and_assoc]
example : (check_423f8109b586_19 false false false false false false false, check_423f8109b586_19 false false false false false false true, check_423f8109b586_19 true false false false false false false) =
    (false, true, true) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第二十条　禁止下列产生噪声污染，影响周边居民正常生活的行为：
（一）在商业经营活动中使用高音喇叭或者采取其他发出高噪声方式招揽顾客；
（二）在商业经营活动中使用空调器、排风扇、冷却塔等设备、设施，其边界噪声超过国家规定的环境噪声排放标准；
（三）经营中的歌舞厅、酒吧、游艺、茶楼、烧烤店等场所，其边界噪声超过国家规定的环境噪声排放标准；
（四）在街道、广场、公园等公共场所以及居民小区周边组织娱乐、健身等活动，使用音响器材发出的音量超过国家规定的环境噪声排放标准；
（五）法律法规规定的其他产生噪声污染的行为。
禁止行为 · 「禁止下列产生噪声污染，影响周边居民正常生活的行为：」
-/
def check_44fc5c5e9d0f_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_44fc5c5e9d0f_20 (x1 x2 x3 x4 x5 : Bool) :
    check_44fc5c5e9d0f_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_44fc5c5e9d0f_20, and_assoc]
example : (check_44fc5c5e9d0f_20 false false false false false, check_44fc5c5e9d0f_20 false false false false true, check_44fc5c5e9d0f_20 true false false false false) =
    (false, true, true) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第二十三条　禁止下列影响城市公共交通秩序的行为：
（一）行人不按照交通信号灯指示通行、不从人行横道通过或者跨越、倚坐道路隔离设施；
（二）机动车、非机动车不按照交通信号、标志标线行驶或者超速行驶；
（三）机动车、非机动车不按照规定停放；
（四）在公共停车泊位设置障碍物，妨碍他人正常使用；
（五）法律法规规定的其他影响交通秩序的行为。
禁止行为 · 「禁止下列影响城市公共交通秩序的行为：」
-/
def check_44fc5c5e9d0f_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_44fc5c5e9d0f_23 (x1 x2 x3 x4 x5 : Bool) :
    check_44fc5c5e9d0f_23 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_44fc5c5e9d0f_23, and_assoc]
example : (check_44fc5c5e9d0f_23 false false false false false, check_44fc5c5e9d0f_23 false false false false true, check_44fc5c5e9d0f_23 true false false false false) =
    (false, true, true) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第二十七条　城市管理行政执法涉及城乡规划、住房和城乡建设、环境保护、食品药品监督等部门职能职责的，相关行政主管部门应当予以配合。相关行政主管部门意见不一致的，同级人民政府应当及时协调处理。
城市管理主管部门查处违法行为需要相关行政主管部门认定违法行为、提供专业意见的，应当出具协助通知书。相关行政主管部门应当自收到协助通知书之日起五个工作日内出具书面决定或者意见；情况复杂需要延期的，不得超过十五个工作日。鉴定、检验、检测等所需时间不计算在期限内。
工作日数余量 · 「自收到协助通知书之日起五个工作日内」
-/
def check_44fc5c5e9d0f_27 := remaining .workday 5
theorem rule_44fc5c5e9d0f_27 (used : Nat) :
    (∃ r : Int, check_44fc5c5e9d0f_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_44fc5c5e9d0f_27 .workday 4, check_44fc5c5e9d0f_27 .workday 5, check_44fc5c5e9d0f_27 .workday 6, check_44fc5c5e9d0f_27 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第三十二条　违反本条例第十条第一款、第二款、第三款规定，擅自占用、挖掘城市道路的，经批准占用城市道路期满或者挖掘城市道路后不及时清理现场的，由城市管理主管部门责令限期改正，可以处五千元以下的罚款；情节严重的，处五千元以上二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_44fc5c5e9d0f_32 := inBand 500000 2000000
theorem rule_44fc5c5e9d0f_32 (fen : Nat) :
    check_44fc5c5e9d0f_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_44fc5c5e9d0f_32 499999, check_44fc5c5e9d0f_32 500000, check_44fc5c5e9d0f_32 2000000, check_44fc5c5e9d0f_32 2000001) =
    (false, true, true, false) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第三十四条　违反本条例第十二条第一款规定，户外广告、店招店牌出现外形污损、图文残缺、显示不完整、脱落等影响市容的，由城市管理主管部门责令限期改造或者拆除；逾期未改造或者未拆除的，处五百元以上二千元以下的罚款。
违反本条例第十二条第二款规定，未经批准擅自设置大型户外广告影响市容的，由城市管理主管部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处五千元以上二万元以下的罚款。
违反本条例第十二条第三款规定，在城市道路、建（构）筑物、树木和其他设施上涂写、刻画，擅自张贴广告、墙报、标语、海报等宣传品的，由城市管理主管部门责令改正或者清除；拒不改正或者清除的，处五十元以上二百元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_44fc5c5e9d0f_34 := inBand 50000 200000
theorem rule_44fc5c5e9d0f_34 (fen : Nat) :
    check_44fc5c5e9d0f_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_44fc5c5e9d0f_34 49999, check_44fc5c5e9d0f_34 50000, check_44fc5c5e9d0f_34 200000, check_44fc5c5e9d0f_34 200001) =
    (false, true, true, false) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第三十五条　违反本条例第十三条第一项、第二项、第三项规定，影响公共环境卫生的，由城市管理主管部门责令改正或者清除；情节严重或者造成严重后果的，对个人处五十元以上二百元以下的罚款，对单位处五百元以上二千元以下的罚款。
违反本条例第十三条第四项规定，饲养家畜家禽影响市容和环境卫生的，由城市管理主管部门责令限期处理或者予以没收，并可处五十元以上二百元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def check_44fc5c5e9d0f_35 := inBand 50000 200000
theorem rule_44fc5c5e9d0f_35 (fen : Nat) :
    check_44fc5c5e9d0f_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_44fc5c5e9d0f_35 49999, check_44fc5c5e9d0f_35 50000, check_44fc5c5e9d0f_35 200000, check_44fc5c5e9d0f_35 200001) =
    (false, true, true, false) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第三十六条　违反本条例第十四条第一款规定，依照《中华人民共和国生态环境法典》的规定处理。
违反本条例第十四条第二款规定，餐饮服务业经营者将餐厨垃圾交由不符合要求的城市生活垃圾收集、运输企业或者个人收集、运输、处置的，由城市管理主管部门责令改正，对个人处二百元以上一千元以下的罚款，对单位处二千元以上一万元以下的罚款。
违反本条例第十四条第三款规定，对分类投放的生活垃圾进行混合收集、混合运输的，由城市管理主管部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def check_44fc5c5e9d0f_36 := inBand 20000 100000
theorem rule_44fc5c5e9d0f_36 (fen : Nat) :
    check_44fc5c5e9d0f_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_44fc5c5e9d0f_36 19999, check_44fc5c5e9d0f_36 20000, check_44fc5c5e9d0f_36 100000, check_44fc5c5e9d0f_36 100001) =
    (false, true, true, false) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第三十七条　违反本条例第十六条第二款规定，占用城市道路、桥梁、人行天桥、地下通道、广场及其他公共场所设摊经营、堆放物料、拍卖或者兜售物品，影响市容和环境卫生的，由城市管理主管部门责令改正或者清除；情节严重或者造成严重后果的，对个人处五十元以上二百元以下的罚款，对单位处五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_44fc5c5e9d0f_37 := inBand 5000 20000
theorem rule_44fc5c5e9d0f_37 (fen : Nat) :
    check_44fc5c5e9d0f_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_44fc5c5e9d0f_37 4999, check_44fc5c5e9d0f_37 5000, check_44fc5c5e9d0f_37 20000, check_44fc5c5e9d0f_37 20001) =
    (false, true, true, false) := by decide

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文
第三十九条　违反本条例第二十一条第五款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟或者将油烟排入下水管网的，由城市管理主管部门责令改正，处五千元以上二万元以下的罚款；情节严重或者造成严重后果的，处二万元以上五万元以下的罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_44fc5c5e9d0f_39 := inBand 500000 2000000
theorem rule_44fc5c5e9d0f_39 (fen : Nat) :
    check_44fc5c5e9d0f_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_44fc5c5e9d0f_39 499999, check_44fc5c5e9d0f_39 500000, check_44fc5c5e9d0f_39 2000000, check_44fc5c5e9d0f_39 2000001) =
    (false, true, true, false) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文
第四十五条　违反本条例第二十五条规定，发生泄漏未按照规定及时修复的，由生态环境主管部门责令改正，处二万元以上五万元以下的罚款；情节严重的，处五万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
违反本条例第二十五条规定，在停机维修、检修过程中违反挥发性有机物排放控制技术规范的，由生态环境主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def check_2f28138581ab_45 := inBand 2000000 5000000
theorem rule_2f28138581ab_45 (fen : Nat) :
    check_2f28138581ab_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_2f28138581ab_45 1999999, check_2f28138581ab_45 2000000, check_2f28138581ab_45 5000000, check_2f28138581ab_45 5000001) =
    (false, true, true, false) := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文
第四十六条　违反本条例第三十八条规定，拒不执行重污染天气应急措施的，按照下列规定处理：
（一）拒不执行企业停产限产的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；
（二）拒不执行停用施工现场部分非道路移动机械的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；
（三）拒不执行停止工地土石方作业或者建（构）筑物拆除施工的，由县级以上人民政府确定的监督管理部门责令停工整治，处二万元以上十万元以下的罚款；
（四）拒不执行停止在房屋建设、房屋修缮、大型商业建筑装修、防水作业、外立面改造作业和道路画线、道路沥青铺设、管道以及栏杆喷涂作业中使用有机溶剂的，由行业主管部门责令停工整治，处二万元以上十万元以下的罚款；
（五）拒不执行停止在汽车维修喷涂作业中使用有机溶剂的，由交通运输主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_2f28138581ab_46 := inBand 1000000 10000000
theorem rule_2f28138581ab_46 (fen : Nat) :
    check_2f28138581ab_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_2f28138581ab_46 999999, check_2f28138581ab_46 1000000, check_2f28138581ab_46 10000000, check_2f28138581ab_46 10000001) =
    (false, true, true, false) := by decide

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文
第二十二条　违反本条例第十三条第一项规定，侵占、破坏孝文化物质资源的，由文化主管部门责令改正，处二百元以上二千元以下罚款。
违反本条例第十三条第二项规定，刻划、涂污、损毁或者擅自移动孝文化物质资源保护标识的，由文化主管部门责令改正；拒不改正的，处二百元以下罚款。
违反本条例第十三条第三项规定，歪曲、贬损、丑化孝文化非物质资源的，由文化主管部门责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_14dd5fec70dc_22 := inBand 20000 200000
theorem rule_14dd5fec70dc_22 (fen : Nat) :
    check_14dd5fec70dc_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_14dd5fec70dc_22 19999, check_14dd5fec70dc_22 20000, check_14dd5fec70dc_22 200000, check_14dd5fec70dc_22 200001) =
    (false, true, true, false) := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第四十三条　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门、监察机关或者所在单位责令改正，并视情节轻重，对直接负责的主管人员和其他直接责任人员给予处分或者处理：
（一）在文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动中不履行或者不正确履行职责的；
（二）对有关设施设备疏于管理、维护，致使该设施设备丧失功能或者缺损，影响安全使用的；
（三）未依法及时受理投诉、举报，未及时对投诉、举报事项进行调查、处理，或者泄露投诉人、举报人信息的；
（四）未依法实施监督管理的；
（五）其他玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由其上级主管部门、监察机关或者所在单位责令改正，并视情节轻重，对直接负责的主管人员和其他直接责任人员给予处分或者处理：」
-/
def check_75944c281c74_43 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_75944c281c74_43 (x1 x2 x3 x4 x5 : Bool) :
    check_75944c281c74_43 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_75944c281c74_43, and_assoc]
example : (check_75944c281c74_43 false false false false false, check_75944c281c74_43 false false false false true, check_75944c281c74_43 true false false false false) =
    (false, true, true) := by decide

/- 《德阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7607120bf5
原文
第二十八条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_6807aac419f3_28 := reached 20230501
theorem rule_6807aac419f3_28 (d : Nat) (h : check_6807aac419f3_28 d) (later : Nat) (le : d ≤ later) :
    check_6807aac419f3_28 later := reached_later h le
example : ¬ check_6807aac419f3_28 20230430 ∧ check_6807aac419f3_28 20230501 := by
  unfold check_6807aac419f3_28 reached
  decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第十三条　符合首次业主大会成立条件的，街道办事处（乡镇人民政府）应当在接到建设单位书面报告或者业主联名书面申请后三十日内，指导成立业主大会筹备组，居（村）民委员会予以协助。
筹备组组长由街道办事处（乡镇人民政府）或者居（村）民委员会代表担任，鼓励遵纪守法、公正廉洁、责任心强的业主担任筹备组成员。
业主对筹备组成员有异议的，由街道办事处（乡镇人民政府）协调处理。
日数余量 · 「三十日内」
-/
def check_aaa98b92eee5_13 := remaining .day 30
theorem rule_aaa98b92eee5_13 (used : Nat) :
    (∃ r : Int, check_aaa98b92eee5_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aaa98b92eee5_13 .day 29, check_aaa98b92eee5_13 .day 30, check_aaa98b92eee5_13 .day 31, check_aaa98b92eee5_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第十七条　在物业服务区域内有下列情形之一的，经专有部分面积占比百分之十以上且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当组建物业管理委员会：
（一）前期物业管理期间达不到规定的条件而无法成立业主大会、选举产生业主委员会的；
（二）具备成立业主大会条件但未成立，经物业所在地的街道办事处（乡镇人民政府）指导后仍不能成立的；
（三）业主委员会不能正常开展工作、不履行职责达半年以上，需要调整或者重新选举业主委员会，经街道办事处（乡镇人民政府）指导后仍不能调整或者重新选举的；
（四）其他不能依法选举产生业主委员会的情形。
任一情形 · 「在物业服务区域内有下列情形之一的，经专有部分面积占比百分之十以上且人数占比百分之十以上的业主向街道办事处（乡镇人民政府）提出书面申请，街道办事处（乡镇人民政府）应当组建物业管理委员会：」
-/
def check_aaa98b92eee5_17 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_aaa98b92eee5_17 (x1 x2 x3 x4 : Bool) :
    check_aaa98b92eee5_17 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_aaa98b92eee5_17, and_assoc]
example : (check_aaa98b92eee5_17 false false false false, check_aaa98b92eee5_17 false false false true, check_aaa98b92eee5_17 true false false false) =
    (false, true, true) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第二十九条　违反本条例规定，由城市管理主管部门按照下列规定予以处罚：
（一）建设单位违反第十一条第一款的规定，未在销售现场向买受人明示相关事项的，责令限期改正；逾期未改正的，处一万元以上三万元以下的罚款。
（二）物业服务人违反本条例第二十条第三款规定，未按照规定报告的，责令限期改正；逾期未改正的，可以处警告、通报批评或者二千元以上一万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_aaa98b92eee5_29 := inBand 1000000 3000000
theorem rule_aaa98b92eee5_29 (fen : Nat) :
    check_aaa98b92eee5_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_aaa98b92eee5_29 999999, check_aaa98b92eee5_29 1000000, check_aaa98b92eee5_29 3000000, check_aaa98b92eee5_29 3000001) =
    (false, true, true, false) := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第三十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_aaa98b92eee5_30 := reached 20250301
theorem rule_aaa98b92eee5_30 (d : Nat) (h : check_aaa98b92eee5_30 d) (later : Nat) (le : d ≤ later) :
    check_aaa98b92eee5_30 later := reached_later h le
example : ¬ check_aaa98b92eee5_30 20250228 ∧ check_aaa98b92eee5_30 20250301 := by
  unfold check_aaa98b92eee5_30 reached
  decide

/- 《德阳市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
原文
第二十二条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_62f0ed91e0b8_22 := reached 20251201
theorem rule_62f0ed91e0b8_22 (d : Nat) (h : check_62f0ed91e0b8_22 d) (later : Nat) (le : d ≤ later) :
    check_62f0ed91e0b8_22 later := reached_later h le
example : ¬ check_62f0ed91e0b8_22 20251130 ∧ check_62f0ed91e0b8_22 20251201 := by
  unfold check_62f0ed91e0b8_22 reached
  decide

/- 《德阳市绵竹年画保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01b3ee33533a
原文
第二十六条　文化主管部门和其他有关部门、保护工作机构及其工作人员在绵竹年画保护工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法处理：
（一）进行绵竹年画资源调查时不尊重风俗习惯和宗教信仰，造成严重后果的；
（二）违反法定条件和程序评审保护目录、认定保护单位或者代表性传承人、绵竹年画工匠的；
（三）截留、挪用、挤占绵竹年画保护经费的；
（四）玩忽职守、滥用职权、徇私舞弊的。
任一情形 · 「文化主管部门和其他有关部门、保护工作机构及其工作人员在绵竹年画保护工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法处理：」
-/
def check_2ce8be850ce8_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2ce8be850ce8_26 (x1 x2 x3 x4 : Bool) :
    check_2ce8be850ce8_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2ce8be850ce8_26, and_assoc]
example : (check_2ce8be850ce8_26 false false false false, check_2ce8be850ce8_26 false false false true, check_2ce8be850ce8_26 true false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
