import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文
第十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a4f0c10d137c_16 := moreThanHalf
theorem rule_a4f0c10d137c_16 (total yes : Nat) :
    check_a4f0c10d137c_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4f0c10d137c_16 6 3, check_a4f0c10d137c_16 6 4, check_a4f0c10d137c_16 5 3, check_a4f0c10d137c_16 5 6, check_a4f0c10d137c_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文
第二十八条　在市人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改的说明等通过《郴州日报》、郴州人大网等媒介向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_a4f0c10d137c_28 := floorMet 30
theorem rule_a4f0c10d137c_28 (actual : Nat) : check_a4f0c10d137c_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a4f0c10d137c_28 29, check_a4f0c10d137c_28 30, check_a4f0c10d137c_28 31) = (false, true, true) := by decide

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文
第三十二条　法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_a4f0c10d137c_32 := moreThanHalf
theorem rule_a4f0c10d137c_32 (total yes : Nat) :
    check_a4f0c10d137c_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a4f0c10d137c_32 6 3, check_a4f0c10d137c_32 6 4, check_a4f0c10d137c_32 5 3, check_a4f0c10d137c_32 5 6, check_a4f0c10d137c_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第十八条　符合住房建设申请条件的村民，应当以户为单位向所在村民小组提出宅基地和建房书面申请。村民小组收到申请后，应当在五个工作日内提交村民小组会议讨论或者经三分之二以上的户的代表同意，并将申请理由、拟用地位置和面积、拟建房面积和层高等情况在本小组范围内公示。公示时间为五个工作日。
公示无异议或者异议不成立的，村民小组将村民申请、村民小组会议记录等材料交村民委员会，村民委员会应当在五个工作日内出具书面意见报送乡镇人民政府、街道办事处审批。
比例下限 · 「三分之二以上」
-/
def check_52d8074c8eb8_18 := fractionMin 2 3
theorem rule_52d8074c8eb8_18 (total part : Nat) :
    check_52d8074c8eb8_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_52d8074c8eb8_18 3 1, check_52d8074c8eb8_18 3 2, check_52d8074c8eb8_18 3 3, check_52d8074c8eb8_18 0 0, check_52d8074c8eb8_18 3 4) =
    (false, true, true, false, false) := by decide

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文
第二十六条　占用永久基本农田进行住房建设的，毁坏种植条件的，由自然资源和规划主管部门责令改正或者治理，恢复原种植条件，处占用永久基本农田的耕地开垦费一倍以上二倍以下的罚款。
未经批准或者采取欺骗手段骗取批准，非法占用土地建住房的，由农业农村主管部门责令退还非法占用的土地，限期拆除在非法占用的土地上新建的房屋；逾期不拆除的，由农业农村主管部门依法申请人民法院强制执行，费用由违法者承担。
未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行住房建设的，由乡镇人民政府责令停止建设、限期改正；逾期不改正的，依法拆除。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_52d8074c8eb8_26 := scaledBand 1 2
theorem rule_52d8074c8eb8_26 (base paid : Nat) :
    check_52d8074c8eb8_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_52d8074c8eb8_26 101 100, check_52d8074c8eb8_26 101 101, check_52d8074c8eb8_26 101 202, check_52d8074c8eb8_26 101 203, check_52d8074c8eb8_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文
第十八条　保护规划的编制应当符合下列要求：
（一）通过招标、政府采购等方式依法公开遴选具有相应资质的城乡规划编制单位；
（二）采取论证会、听证会、座谈会等方式征求有关行政管理部门、专家和公众的意见，并向社会公布保护规划草案，公示时间不得少于三十日。
保护规划应当自历史文化名城、名镇、名村批准公布之日起一年内编制完成。
保护规划上报审批前，应当先经本级人民代表大会常务委员会审议。
数量下限 · 「不得少于三十日」
-/
def check_4b5aa0d8d87f_18 := floorMet 30
theorem rule_4b5aa0d8d87f_18 (actual : Nat) : check_4b5aa0d8d87f_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4b5aa0d8d87f_18 29, check_4b5aa0d8d87f_18 30, check_4b5aa0d8d87f_18 31) = (false, true, true) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第十三条　农贸市场开办者、场内经营者应当依照法律、法规规定办理相关的证照。
农贸市场开办者如需歇业或者终止经营的，应当提前三个月书面告知商务管理部门、市场监督管理部门和场内经营者。
提前量 · 「提前三个月」
-/
def check_c4557adc36ee_13 := leadDifference 3
theorem rule_c4557adc36ee_13 (actual : Nat) : check_c4557adc36ee_13 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_c4557adc36ee_13 2, check_c4557adc36ee_13 3, check_c4557adc36ee_13 4) = (-1, 0, 1) := by decide

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文
第二十条　场内经营者应当遵守食品安全法律、法规的规定，不得销售不符合食品安全管理规定的农产品。
场内经营者应当如实记录食用农产品的名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证。记录和凭证保存期限不得少于六个月。
肉品经营者应当在摊位（店面）明显位置公示肉品检疫检验合格证明，不得销售无检疫检验合格证明的肉类及肉类制品。
农贸市场内不得屠宰猪、牛、羊等大型活畜。
数量下限 · 「不得少于六个月」
-/
def check_c4557adc36ee_20 := floorMet 6
theorem rule_c4557adc36ee_20 (actual : Nat) : check_c4557adc36ee_20 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_c4557adc36ee_20 5, check_c4557adc36ee_20 6, check_c4557adc36ee_20 7) = (false, true, true) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第十六条　占用或者挖掘城市道路应当办理审批手续，并按规定交纳城市道路占用费或者城市道路挖掘修复费；影响交通安全的，还应当征得公安机关交通管理部门的同意。
任何单位和个人不得擅自占用或者破坏盲道等无障碍设施。
对因敷设或者维护管线等需要挖掘城市道路的，实行年度计划管理。电力、通信、供水、供气等单位应当每年定期向市容环境卫生行政主管部门申报计划。
违反第一款规定擅自占用或者挖掘城市道路的和第二款规定的，责令改正；拒不改正的，由市容环境卫生行政主管部门采取措施恢复原状，费用由违法者承担，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_0b8f22303edb_16 := ceilingMet 2000000
theorem rule_0b8f22303edb_16 (actual : Nat) : check_0b8f22303edb_16 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_0b8f22303edb_16 1999999, check_0b8f22303edb_16 2000000, check_0b8f22303edb_16 2000001) = (true, true, false) := by decide

/- 《郴州市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23
原文
第二十四条　乡镇人民政府、街道办事处应当合理设置信息发布栏并定期清理，方便公众发布信息。
任何单位和个人不得在建（构）筑物、公共设施、树木上张贴、涂写、刻画各类信息广告；不得在交通路口、公园广场、城市道路等公共场所散发宣传单、卡片等广告品。违反规定的，责令限期改正，拒不改正的，处一千元以下的罚款。
在违法张贴、涂写、刻画、散发的信息广告和广告品中注明通信号码的，通信业务运营商应当根据市容环境卫生行政主管部门的书面建议，按照相关法律、法规规定和通信服务合同约定及时处理。
罚款上限 · 「一千元以下的罚款」
-/
def check_0b8f22303edb_24 := ceilingMet 100000
theorem rule_0b8f22303edb_24 (actual : Nat) : check_0b8f22303edb_24 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_0b8f22303edb_24 99999, check_0b8f22303edb_24 100000, check_0b8f22303edb_24 100001) = (true, true, false) := by decide

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文
第六条　市、县（市、区）人民政府应当将居家养老服务工作经费列入本级财政预算，建立与居家养老服务工作和经济社会发展水平相适应的经费保障机制以及居家养老服务发展专项补贴制度。
市、县（市、区）两级留成的福利彩票公益金应当按照不低于百分之五十五的比例用于支持发展养老服务，逐步提高居家养老服务的投入比例。
比例下限 · 「不低于百分之五十五」
-/
def check_422c45febc0c_6 := fractionMin 55 100
theorem rule_422c45febc0c_6 (total part : Nat) :
    check_422c45febc0c_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 55 * total - 100 * part = 0 :=
  fraction_min_gap 55 100 total part
example : (check_422c45febc0c_6 100 54, check_422c45febc0c_6 100 55, check_422c45febc0c_6 100 56, check_422c45febc0c_6 0 0, check_422c45febc0c_6 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
