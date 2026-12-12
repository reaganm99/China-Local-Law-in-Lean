import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文
第十七条　违反本条例规定，生产、销售列入禁止、限制目录的不可降解一次性塑料制品的，由县级以上人民政府市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；有违法所得的，没收违法所得。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_d798d109d404_17 := scaledBand 1 3
theorem rule_d798d109d404_17 (base paid : Nat) :
    check_d798d109d404_17 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d798d109d404_17 101 100, check_d798d109d404_17 101 101, check_d798d109d404_17 101 303, check_d798d109d404_17 101 304, check_d798d109d404_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文
第十条　城市规划预留中小学校、幼儿园建设用地，应当符合下列标准：
（一）按照每千人口四十五名适龄儿童配套建设相应规模幼儿园，每班三十人，单园规模不超过十二班不少于六班。生均用地面积不低于十五平方米，服务半径不超过三百米；
（二）按照每千人口一百名小学生配套建设相应规模小学，每班四十五人，单校规模不超过三十六班。二十四个教学班及以下的生均用地面积不低于十八平方米，三十个教学班及以上的生均用地面积不低于十七平方米，服务半径不超过五百米；
（三）按照每千人口五十名初中生配套建设相应规模初中，每班五十人，单校规模不超过三十六班。二十四个教学班及以下的生均用地面积不低于二十二平方米，三十个教学班及以上的生均用地面积不低于二十平方米，服务半径不超过一千米；
（四）按照每千人口三十名高中生配套建设相应规模普通高中，每班五十人，单校规模不超过六十班。三十个教学班及以下的生均用地面积不低于二十二平方米，三十个教学班以上的生均用地面积不低于二十平方米。
寄宿制学校生均用地面积应当增加四至五平方米。
农村地区的中小学校、幼儿园布局，由县、区人民政府根据本行政区域内教育资源的实际情况合理确定。
用地条件受到限制的旧城区等特殊地区，生均用地面积基本标准在满足教育需求的情况下可以适当降低。
数量上限 · 「不超过三百米」
-/
def check_27540e950a77_10 := ceilingMet 300
theorem rule_27540e950a77_10 (actual : Nat) : check_27540e950a77_10 actual = true ↔ actual - 300 = 0 :=
  ceiling_excess 300 actual
example : (check_27540e950a77_10 299, check_27540e950a77_10 300, check_27540e950a77_10 301) = (true, true, false) := by decide

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文
第二十三条　机动车停放收费实行政府定价、政府指导价和市场调节价。
实行政府定价、政府指导价的，由发展改革部门会同公安机关、市场监管、财政等相关部门统筹考虑停车场地理位置、供需状况、服务条件、运营成本、社会承受能力等因素，按照城市中心区域高于外围区域、重点区域高于非重点区域、拥堵时段高于空闲时段、路内高于路外等原则，充分听取公众意见，制定差别化停车收费标准，报市人民政府批准后公布实施，并根据实际及时调整。
实行市场调节价管理的停车场，经营者应当按照公平合理、诚实信用的原则，依法自主确定停车服务收费标准，并在醒目位置公示。
收费价格调整的，应当提前一个月向社会公告。
提前量 · 「提前一个月」
-/
def check_7ae6a03363fe_23 := leadDifference 1
theorem rule_7ae6a03363fe_23 (actual : Nat) : check_7ae6a03363fe_23 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_7ae6a03363fe_23 0, check_7ae6a03363fe_23 1, check_7ae6a03363fe_23 2) = (-1, 0, 1) := by decide

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文
第二十六条　违反本条例第十七条第三款规定，农村生活垃圾清扫、投放责任人不按规定清扫、投放责任区内的垃圾的，由县（区）人民政府农村生活垃圾治理主管部门责令限期改正，对单位处五百元以下罚款，对个人处五十元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_409e03e541f8_26 := ceilingMet 50000
theorem rule_409e03e541f8_26 (actual : Nat) : check_409e03e541f8_26 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_409e03e541f8_26 49999, check_409e03e541f8_26 50000, check_409e03e541f8_26 50001) = (true, true, false) := by decide

/- 《濮阳市危险化学品运输车辆安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
原文
第十三条　市、县公安机关应当依法确定本行政区域危险化学品运输车辆限制通行的区域、路段和时间，设置明显标志，并提前十五日向社会公布。未经公安机关批准，危险化学品运输车辆不得进入限制通行的区域。
遇恶劣天气、重大活动、重要节假日、交通事故、突发事件等，公安机关可以临时限制危险化学品运输车辆通行，并做好公告提示。
提前量 · 「提前十五日」
-/
def check_0af0aa08bbe7_13 := leadDifference 15
theorem rule_0af0aa08bbe7_13 (actual : Nat) : check_0af0aa08bbe7_13 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_0af0aa08bbe7_13 14, check_0af0aa08bbe7_13 15, check_0af0aa08bbe7_13 16) = (-1, 0, 1) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文
第三十一条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_8197d3d17f94_31 := moreThanHalf
theorem rule_8197d3d17f94_31 (total yes : Nat) :
    check_8197d3d17f94_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8197d3d17f94_31 6 3, check_8197d3d17f94_31 6 4, check_8197d3d17f94_31 5 3, check_8197d3d17f94_31 5 6, check_8197d3d17f94_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文
第五十条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出审议结果的报告和地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_8197d3d17f94_50 := moreThanHalf
theorem rule_8197d3d17f94_50 (total yes : Nat) :
    check_8197d3d17f94_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8197d3d17f94_50 6 3, check_8197d3d17f94_50 6 4, check_8197d3d17f94_50 5 3, check_8197d3d17f94_50 5 6, check_8197d3d17f94_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文
第六十七条　地方性法规解释草案，由市人民代表大会常务委员会法制工作委员会拟定，由主任会议决定列入常务委员会会议议程进行审议。
市人民代表大会法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_8197d3d17f94_67 := moreThanHalf
theorem rule_8197d3d17f94_67 (total yes : Nat) :
    check_8197d3d17f94_67 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8197d3d17f94_67 6 3, check_8197d3d17f94_67 6 4, check_8197d3d17f94_67 5 3, check_8197d3d17f94_67 5 6, check_8197d3d17f94_67 0 0) =
    (false, true, true, false, false) := by decide

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文
第二条　本条例适用于本行政区域内马颊河保护的规划、建设和管理。
马颊河保护范围，包括马颊河干流、支流以及流经的濮阳县、清丰县、南乐县、华龙区、濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区范围内的区域。
马颊河干流支流市城区段和县城区段依据城市总体规划确定的区域，城区外干流无堤防的河段河口每侧向外不少于100米、有堤防的河段堤防背水坡脚外不少于5米、支流河口每侧向外不少于50米以内的区域，为马颊河保护的重点区域。具体范围由濮阳市人民政府划定，并向社会公布。
本条例未作规定的，适用有关法律、法规的规定。
数量下限 · 「不少于100米」
-/
def check_64efa20cae60_2 := floorMet 100
theorem rule_64efa20cae60_2 (actual : Nat) : check_64efa20cae60_2 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_64efa20cae60_2 99, check_64efa20cae60_2 100, check_64efa20cae60_2 101) = (false, true, true) := by decide

end LocalLaw.Supplement
