import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文
第三十六条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_5d22049e413e_36 := moreThanHalf
theorem rule_5d22049e413e_36 (total yes : Nat) :
    check_5d22049e413e_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5d22049e413e_36 6 3, check_5d22049e413e_36 6 4, check_5d22049e413e_36 5 3, check_5d22049e413e_36 5 6, check_5d22049e413e_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文
第五十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于十五日。征求意见的情况以适当形式向社会反馈。
数量下限 · 「不少于十五日」
-/
def check_5d22049e413e_51 := floorMet 15
theorem rule_5d22049e413e_51 (actual : Nat) : check_5d22049e413e_51 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5d22049e413e_51 14, check_5d22049e413e_51 15, check_5d22049e413e_51 16) = (false, true, true) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文
第五十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿。法规草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_5d22049e413e_56 := moreThanHalf
theorem rule_5d22049e413e_56 (total yes : Nat) :
    check_5d22049e413e_56 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5d22049e413e_56 6 3, check_5d22049e413e_56 6 4, check_5d22049e413e_56 5 3, check_5d22049e413e_56 5 6, check_5d22049e413e_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文
第六十九条　地方性法规解释草案的表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
经常务委员会审议并表决通过后，报请省人民代表大会常务委员会批准后实施。
过半数 · 「过半数」
-/
def check_5d22049e413e_69 := moreThanHalf
theorem rule_5d22049e413e_69 (total yes : Nat) :
    check_5d22049e413e_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5d22049e413e_69 6 3, check_5d22049e413e_69 6 4, check_5d22049e413e_69 5 3, check_5d22049e413e_69 5 6, check_5d22049e413e_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第十四条　供热单位应当对管理范围内的供热设施进行定期巡检，发现共用供热设施存在隐患的，应当及时消除；用户自用供热设施存在隐患的，应当告知用户及时消除。
供热单位应当按照相应的技术标准和供热行政主管部门要求，制定供热设施更新、改造和维修计划并组织实施，并于每年10月15日前完成年度检修，保证供热期内设施完好。
供热单位进行供热设施充水试压应当提前七日通知用户，并在供热期开始五日前进行热态试供热，做好供热系统调试、排气等工作。
供热单位按照国家有关规定提取的供热设施折旧费，应当专项用于供热设施的更新改造，供热行政主管部门应当对其提取、使用情况监督检查。
提前量 · 「提前七日」
-/
def check_f36863c622a0_14 := leadDifference 7
theorem rule_f36863c622a0_14 (actual : Nat) : check_f36863c622a0_14 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_f36863c622a0_14 6, check_f36863c622a0_14 7, check_f36863c622a0_14 8) = (-1, 0, 1) := by decide

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文
第二十四条　在供热期间，供热单位应当保证安全、稳定、连续供热，实行二十四小时不间断服务，加强巡视检查，发现问题或者接到报修，应当及时处理，不得擅自停止供热。向供热单位供应水、电、燃气、燃油、煤炭或者热能的单位，应当依法保障供应，不得擅自中断。
采用分散锅炉间歇式供热的，每天锅炉供热运行时间不得少于十六小时。
因供热设施故障造成暂停供热的，供热单位应当立即组织抢修。供热设施发生故障不能正常供热，需要停热八小时以上的，热源单位和供热单位应当及时通知用户，并立即组织抢修，及时恢复供热，同时报告所在地供热行政主管部门。连续停热超过二十四小时的，供热单位应当自停热之时起至温度达标之日止，按照已交热费日平均数的两倍向用户退费。
数量下限 · 「不得少于十六小时」
-/
def check_f36863c622a0_24 := floorMet 16
theorem rule_f36863c622a0_24 (actual : Nat) : check_f36863c622a0_24 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_f36863c622a0_24 15, check_f36863c622a0_24 16, check_f36863c622a0_24 17) = (false, true, true) := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第十三条　公墓经营单位一次性收取墓位管理维护费周期不超过二十年。在缴费期限届满前一百八十日内，公墓经营单位以事后可查方式告知用户，用户需要保留墓位的，应当办理续缴手续。逾期三个月不缴纳，且没有合同约定的，按照节地生态安葬方式处理。
数量上限 · 「不超过二十年」
-/
def check_2973d5493536_13 := ceilingMet 20
theorem rule_2973d5493536_13 (actual : Nat) : check_2973d5493536_13 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_2973d5493536_13 19, check_2973d5493536_13 20, check_2973d5493536_13 21) = (true, true, false) := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第二十条　殡仪馆应当建立遗体实名登记制度，加强遗体管理。
非正常死亡人员遗体需要保存在殡仪馆的，保存时间一般不超过三十日；确需延期保存的，由申请人到殡仪馆办理延期火化手续，费用由申请人承担。
未知名的遗体，由公安机关按照相关程序和规定处理。公安机关调查处理后，对于无人认领且死因明确的未知名遗体，书面通知殡仪馆火化。
患有甲类以及其他严重传染性疾病的患者死亡后，由疾病预防控制机构通知殡仪馆二十四小时内火化。
无人认领的遗体火化、接运等基本服务费用由同级人民政府承担。
数量上限 · 「不超过三十日」
-/
def check_2973d5493536_20 := ceilingMet 30
theorem rule_2973d5493536_20 (actual : Nat) : check_2973d5493536_20 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_2973d5493536_20 29, check_2973d5493536_20 30, check_2973d5493536_20 31) = (true, true, false) := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第二十七条　违反本条例第十条规定，未经批准，擅自设立殡葬设施的，由民政部门会同住房和城乡建设、国土资源、林业等部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得一倍以上三倍以下罚款，并向社会发布警示公告。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2973d5493536_27 := scaledBand 1 3
theorem rule_2973d5493536_27 (base paid : Nat) :
    check_2973d5493536_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2973d5493536_27 101 100, check_2973d5493536_27 101 101, check_2973d5493536_27 101 303, check_2973d5493536_27 101 304, check_2973d5493536_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第二十八条　违反本条例第十二条第三款规定，擅自将公益性公墓改变为经营性公墓的，由民政部门责令限期改正，没收违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2973d5493536_28 := scaledBand 1 3
theorem rule_2973d5493536_28 (base paid : Nat) :
    check_2973d5493536_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2973d5493536_28 101 100, check_2973d5493536_28 101 101, check_2973d5493536_28 101 303, check_2973d5493536_28 101 304, check_2973d5493536_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文
第三十一条　违反本条例第十九条第一款规定，非法接运遗体的，由民政部门责令停止违法行为，没收违法所得，可以并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_2973d5493536_31 := scaledBand 1 3
theorem rule_2973d5493536_31 (base paid : Nat) :
    check_2973d5493536_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_2973d5493536_31 101 100, check_2973d5493536_31 101 101, check_2973d5493536_31 101 303, check_2973d5493536_31 101 304, check_2973d5493536_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文
第三十条　从事生活垃圾分类收集、运输单位，应当遵守下列规定：
（一）按照生活垃圾收集量、分类方法、作业时间等因素，配备相应收集设备以及符合要求的人员。使用符合国家有关规定和本市生活垃圾类别标志的专用运输车辆，并做到密闭、整洁。保持设备正常运行，对接收的生活垃圾及时进行处理；
（二）已经分类投放的生活垃圾，应当按照规定分类收集、分类运输、分类处理；
（三）不得随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾；
（四）作业完毕后，将生活垃圾分类收集容器及时保洁、复位，并清理作业场地，保持生活垃圾分类容器和周边环境干净整洁；
（五）建立生活垃圾收集、运输管理台账，如实记录生活垃圾来源、种类、数量、去向等情况，并定期向所在地环境卫生主管部门报告；
（六）餐厨垃圾交由具备法定资质条件的单位进行无害化处理；
（七）不得擅自停业、歇业；确需停业、歇业的，应当按照规定提前六个月向环境卫生主管部门报告，经批准后方可停业、歇业；
（八）有关生活垃圾分类收集、运输的其他规定。
提前量 · 「提前六个月」
-/
def check_9309fe406a6e_30 := leadDifference 6
theorem rule_9309fe406a6e_30 (actual : Nat) : check_9309fe406a6e_30 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_9309fe406a6e_30 5, check_9309fe406a6e_30 6, check_9309fe406a6e_30 7) = (-1, 0, 1) := by decide

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文
第二十一条　驾驶电动自行车上道路行驶，应当符合下列要求：
（一）驾驶人应当年满十六周岁，无法律、法规规定的妨碍安全驾驶的身体缺陷或者疾病；
（二）按照规定悬挂号牌并随车携带行驶证；
（三）保持制动器、喇叭、后视镜、夜间照明灯、反光装置等设备性能符合安全要求；
（四）驾驶人和乘车人应当规范佩戴符合相关质量标准的安全头盔；
（五）法律、法规规定的其他情形。
年满周岁 · 「年满十六周岁」
-/
def check_0e10219e9434_21 := floorMet 16
theorem rule_0e10219e9434_21 (actual : Nat) : check_0e10219e9434_21 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_0e10219e9434_21 15, check_0e10219e9434_21 16, check_0e10219e9434_21 17) = (false, true, true) := by decide

end LocalLaw.Supplement
