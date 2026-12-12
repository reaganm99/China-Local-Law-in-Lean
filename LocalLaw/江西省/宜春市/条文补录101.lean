import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文
第四十七条　物业服务人退出物业管理区域，业主大会尚未选聘新物业服务人或者决定自行管理的，街道办事处、乡镇人民政府应当会同市、县（市、区）人民政府住房和城乡建设主管部门确定应急物业服务人，提供保安、保洁、电梯运行等维持业主基本生活服务事项的应急服务。应急物业服务期限不超过六个月，服务费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当会同市、县（市、区）人民政府住房和城乡建设主管部门组织业主共同决定选聘新的物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_a7d2d527fada_47 := ceilingMet 6
theorem rule_a7d2d527fada_47 (actual : Nat) : check_a7d2d527fada_47 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_a7d2d527fada_47 5, check_a7d2d527fada_47 6, check_a7d2d527fada_47 7) = (true, true, false) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第十七条　农贸市场开办者应当履行下列职责：
（一）建立健全农贸市场内食用农产品质量安全、公共安全、环境卫生、病媒生物和动物疫病预防控制、经营秩序等管理制度并组织落实；
（二）建立场内经营者档案，核验、复印保存场内经营者营业执照、许可证件等基本资料；
（三）设置生熟干湿分开的经营区域、摊位和店铺，实行分区销售；
（四）劝阻、制止占用公共区域经营、扩摊经营等行为，对拒不改正的，及时报告有关部门；
（五）查验食用农产品产地证明或者购货凭证、合格证明文件，并留存相关证明复印件不少于六个月；
（六）对无法提供产地证明或者购货凭证、合格证明文件的食用农产品进行抽样检验或者快速检测，抽样检验或者快速检测合格后方可入场销售；
（七）设置检定合格的公用计量器具；
（八）设置垃圾分类收集容器等环境卫生设施，督促场内经营者分类投放垃圾；
（九）制定农贸市场突发事件应急预案，定期组织消防应急演练和安全隐患排查；
（十）公示投诉电话，设立投诉受理点，接受消费者投诉，协助有关部门处理纠纷；
（十一）法律、法规规定的其他职责。
数量下限 · 「不少于六个月」
-/
def check_b3ff1089132b_17 := floorMet 6
theorem rule_b3ff1089132b_17 (actual : Nat) : check_b3ff1089132b_17 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_b3ff1089132b_17 5, check_b3ff1089132b_17 6, check_b3ff1089132b_17 7) = (false, true, true) := by decide

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文
第二十三条　农贸市场开办者不得擅自歇业或者终止经营。确需歇业的，农贸市场开办者应当提前十五日向县（市、区）人民政府商务主管部门提交书面报告，同时通知场内经营者，并向社会公布；确需终止经营的，农贸市场开办者应当提前九十日向县（市、区）人民政府商务主管部门提交书面报告，同时通知场内经营者，并向社会公布。县（市、区）人民政府商务主管部门应当将农贸市场终止经营或者歇业的情况向农贸市场建设管理联席会议成员单位通报。
提前量 · 「提前十五日」
-/
def check_b3ff1089132b_23 := leadDifference 15
theorem rule_b3ff1089132b_23 (actual : Nat) : check_b3ff1089132b_23 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_b3ff1089132b_23 14, check_b3ff1089132b_23 15, check_b3ff1089132b_23 16) = (-1, 0, 1) := by decide

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文
第三十六条　违反本条例第十七条第一款规定的，由城市市容和环境卫生主管部门责令限期改正，可以按照挖掘面积处每平方米五百元罚款，但罚款总额不得超过二万元；造成损失的，应当依法承担赔偿责任。
违反本条例第十七条第二款规定，有下列行为之一的，责令限期改正，可以按照以下规定予以处罚；造成损失的，应当依法承担赔偿责任：
（一）未及时清理液泥、污物的，由城市市容和环境卫生主管部门按照污染的面积处每平方米五百元罚款，但罚款总额不得超过二万元。
（二）作业完毕后未及时拆除、清理临时设施的，由城市市容和环境卫生主管部门处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_55eb2ab81a46_36 := ceilingMet 2000000
theorem rule_55eb2ab81a46_36 (actual : Nat) : check_55eb2ab81a46_36 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_55eb2ab81a46_36 1999999, check_55eb2ab81a46_36 2000000, check_55eb2ab81a46_36 2000001) = (true, true, false) := by decide

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文
第二十七条　从事生活垃圾分类收集、运输的单位，应当执行行业规范和操作规程，并遵守下列规定：
（一）按规定配备收集、运输设备和作业人员，收集、运输车辆应当在车身清晰地标示所收集、运输生活垃圾的类别标识，并安装行驶及装卸记录仪；
（二）按规定的时间、路线分类收集、运输生活垃圾；
（三）收集、运输车辆应当实行密闭化运输，不得随意倾倒、丢弃、遗撒生活垃圾或者滴漏渗滤液；
（四）及时保洁、复位收集设施，清理作业场地，保持收集设施和周边环境干净整洁；
（五）不得在人行道、绿地、休闲区等公共区域堆放、分拣生活垃圾；
（六）经过转运站转运的生活垃圾，应当密闭存放、及时转运，存放时间不得超过二十四小时；
（七）建立收集、运输管理台账，记录生活垃圾来源、种类、数量、去向等；
（八）未经批准不得擅自停业、歇业。
数量上限 · 「不得超过二十四小时」
-/
def check_7f6cc3eec192_27 := ceilingMet 24
theorem rule_7f6cc3eec192_27 (actual : Nat) : check_7f6cc3eec192_27 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_7f6cc3eec192_27 23, check_7f6cc3eec192_27 24, check_7f6cc3eec192_27 25) = (true, true, false) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文
第二十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。法规通过后，依照本章第四节的规定报批和公布。
过半数 · 「过半数」
-/
def check_c51bdda93d44_23 := moreThanHalf
theorem rule_c51bdda93d44_23 (total yes : Nat) :
    check_c51bdda93d44_23 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c51bdda93d44_23 6 3, check_c51bdda93d44_23 6 4, check_c51bdda93d44_23 5 3, check_c51bdda93d44_23 5 6, check_c51bdda93d44_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文
第三十五条　列入常务委员会会议议程的法规案，除了依法不宜公开的以外，常务委员工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在宜春人大网站等媒体上向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_c51bdda93d44_35 := floorMet 30
theorem rule_c51bdda93d44_35 (actual : Nat) : check_c51bdda93d44_35 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c51bdda93d44_35 29, check_c51bdda93d44_35 30, check_c51bdda93d44_35 31) = (false, true, true) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文
第三十九条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。法规通过后，依照本章第四节的规定报批和公布。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会或者常务委员会工作机构进一步审议或审查。
暂不付表决的法规案，经过审议修改和协调，草案中的重大问题得到解决的，由主任会议决定提请常务委员会会议再次审议。
过半数 · 「过半数」
-/
def check_c51bdda93d44_39 := moreThanHalf
theorem rule_c51bdda93d44_39 (total yes : Nat) :
    check_c51bdda93d44_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c51bdda93d44_39 6 3, check_c51bdda93d44_39 6 4, check_c51bdda93d44_39 5 3, check_c51bdda93d44_39 5 6, check_c51bdda93d44_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文
第四十八条　列入常务委员会会议议程的法规解释案，由法制委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c51bdda93d44_48 := moreThanHalf
theorem rule_c51bdda93d44_48 (total yes : Nat) :
    check_c51bdda93d44_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c51bdda93d44_48 6 3, check_c51bdda93d44_48 6 4, check_c51bdda93d44_48 5 3, check_c51bdda93d44_48 5 6, check_c51bdda93d44_48 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
