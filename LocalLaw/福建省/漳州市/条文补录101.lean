import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第二十八条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_a97c2fdcdf8b_28 := moreThanHalf
theorem rule_a97c2fdcdf8b_28 (total yes : Nat) :
    check_a97c2fdcdf8b_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a97c2fdcdf8b_28 6 3, check_a97c2fdcdf8b_28 6 4, check_a97c2fdcdf8b_28 5 3, check_a97c2fdcdf8b_28 5 6, check_a97c2fdcdf8b_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文
第四十三条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_a97c2fdcdf8b_43 := moreThanHalf
theorem rule_a97c2fdcdf8b_43 (total yes : Nat) :
    check_a97c2fdcdf8b_43 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a97c2fdcdf8b_43 6 3, check_a97c2fdcdf8b_43 6 4, check_a97c2fdcdf8b_43 5 3, check_a97c2fdcdf8b_43 5 6, check_a97c2fdcdf8b_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文
第二十五条　禁止生产、进口、销售不符合标准的供机动车船、非道路移动机械使用的燃料和氮氧化物还原剂。
市、县（区）人民政府市场监督主管部门应当每年不少于两次对供机动车船、非道路移动机械使用的燃料和氮氧化物还原剂实施监督抽查，并向社会公布监督抽查结果。
国家监督抽查的产品和上级监督抽查的产品，按照有关规定执行。
数量下限 · 「不少于两次」
-/
def check_63f46cd41419_25 := floorMet 2
theorem rule_63f46cd41419_25 (actual : Nat) : check_63f46cd41419_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_63f46cd41419_25 1, check_63f46cd41419_25 2, check_63f46cd41419_25 3) = (false, true, true) := by decide

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文
第十六条　在市区内河管理范围内，禁止新建、改建、扩建妨碍行洪的建筑物、构筑物和其他设施，禁止堆放阻碍行洪的物料。
因建设等特殊需要，在市区内河管理范围内临时搭建、堆放且不妨（阻）碍行洪的，建设单位应当依法向市水利主管部门申请办理审批手续，并在获得批准后报市区内河行政主管部门和市区内河管理责任单位备案，临时搭建、堆放期限不得超过两年；建设单位应当在批准的临时搭建、堆放期限届满之日恢复原状。
数量上限 · 「不得超过两年」
-/
def check_f69eb893d04a_16 := ceilingMet 2
theorem rule_f69eb893d04a_16 (actual : Nat) : check_f69eb893d04a_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f69eb893d04a_16 1, check_f69eb893d04a_16 2, check_f69eb893d04a_16 3) = (true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第六条　市中心城区的户外广告设置专项规划，由市城市管理部门会同市自然资源等有关部门组织编制，报市人民政府批准后公布实施；市中心城区以外区域的户外广告设置专项规划由县（区）城市管理部门会同同级自然资源等有关部门组织编制，报同级人民政府批准后公布实施。县级户外广告设置专项规划应当报市城市管理部门备案。
户外广告设置专项规划报送审批前，组织编制机关应当将规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众的意见。公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_5385b59c8073_6 := floorMet 30
theorem rule_5385b59c8073_6 (actual : Nat) : check_5385b59c8073_6 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5385b59c8073_6 29, check_5385b59c8073_6 30, check_5385b59c8073_6 31) = (false, true, true) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第十六条　户外广告设施版面空置时间不得超过十五日。
鼓励设置人在商业户外广告空置期间发布公益广告。
数量上限 · 「不得超过十五日」
-/
def check_5385b59c8073_16 := ceilingMet 15
theorem rule_5385b59c8073_16 (actual : Nat) : check_5385b59c8073_16 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_5385b59c8073_16 14, check_5385b59c8073_16 15, check_5385b59c8073_16 16) = (true, true, false) := by decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文
第二十二条　收集、运输单位应当遵守下列规定：
（一）配备符合要求的专用车辆以及人员，车辆应当密闭、整洁、完好，有明显的标识；
（二）按时分类收集生活垃圾并分类运输至规定的转运站或者处置场所，不得混装混运，不得将危险废物、医疗废物、工业废物、建筑垃圾等混入生活垃圾；
（三）运输过程中不得沿途随意倾倒、丢弃、遗撒、滴漏；
（四）经过转运站转运的生活垃圾密闭存放并及时转运，厨余垃圾存放时间最长不得超过二十四小时；
（五）保持生活垃圾收集设施和周边环境干净整洁；
（六）建立管理台账，记录生活垃圾来源、种类、数量、去向等，并定期向所在地的县级人民政府生活垃圾监督管理部门备案；
（七）制定生活垃圾分类收集、运输应急方案，报所在地的县级人民政府生活垃圾监督管理部门备案；
（八）国家、省和本市的其他有关规定。
收集、运输单位发现交付的生活垃圾不符合分类要求的，应当要求管理责任人改正；拒不改正的，有权拒绝接收，并向所在地的县级人民政府生活垃圾监督管理部门报告。管理责任人改正后，收集、运输单位应当及时清运。
数量上限 · 「最长不得超过二十四小时」
-/
def check_cbaa54626751_22 := ceilingMet 24
theorem rule_cbaa54626751_22 (actual : Nat) : check_cbaa54626751_22 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_cbaa54626751_22 23, check_cbaa54626751_22 24, check_cbaa54626751_22 25) = (true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第十九条　违反本办法第十一条第一款第三项的规定，在饮用水水源保护范围内掩埋病死或者死因不明的动物尸体的，由动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，可以处三千元以下的罚款。
罚款上限 · 「三千元以下的罚款」
-/
def check_2b80cc9487a2_19 := ceilingMet 300000
theorem rule_2b80cc9487a2_19 (actual : Nat) : check_2b80cc9487a2_19 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_2b80cc9487a2_19 299999, check_2b80cc9487a2_19 300000, check_2b80cc9487a2_19 300001) = (true, true, false) := by decide

end LocalLaw.Supplement
