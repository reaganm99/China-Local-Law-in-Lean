import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文
第四十八条　依法达成调解协议后，双方当事人可以自调解协议生效之日起三十日内，共同向主持调解的人民调解组织所在地基层人民法院或者派出法庭申请司法确认。人民法院委托人民调解组织调解的，向委托的人民法院申请司法确认。
经司法确认有效的调解协议，一方当事人拒绝履行或者未全部履行的，对方当事人可以向人民法院申请强制执行。
人民法院确认调解协议无效的，当事人可以通过人民调解方式变更原调解协议或者达成新的调解协议，也可以向人民法院提起诉讼。
人民法院应当及时将调解协议的司法确认情况告知同级司法行政部门或者相关人民调解组织。
期限余量 · 「自调解协议生效之日起三十日内」
-/
def left_ff8081818a1cb546018b1343ca63117d := remaining .day 30
theorem rule_ff8081818a1cb546018b1343ca63117d (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018b1343ca63117d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818a1cb546018b1343ca63117d .day 29, left_ff8081818a1cb546018b1343ca63117d .day 30, left_ff8081818a1cb546018b1343ca63117d .day 31, left_ff8081818a1cb546018b1343ca63117d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文
第四十五条　公路两侧边沟（截水沟、坡脚护坡道）外缘起（无边沟的以坡角外3.5米）的下列范围以内为公路建筑控制区：
（一）国道不少于20米；
（二）省道不少于15米；
（三）县道、专用公路不少于10米；
（四）乡道、村道不少于5米；
（五）高速公路和一级公路隔离栅外侧不少于20米，特大型桥梁外两侧不少于100米。
新建、改建公路的两侧建筑控制区，应当自公路规划批准之日起30日内，由当地县级人民政府划定，并予以公告。
本条例第十条、第四十五条规定的公路两侧建筑控制区内土地的原所有权不变。
期限余量 · 「自公路规划批准之日起30日内」
-/
def left_4028abcc6127779301612865e8a524be := remaining .day 30
theorem rule_4028abcc6127779301612865e8a524be (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612865e8a524be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612865e8a524be .day 29, left_4028abcc6127779301612865e8a524be .day 30, left_4028abcc6127779301612865e8a524be .day 31, left_4028abcc6127779301612865e8a524be .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文
第二十七条　违反本条例规定，建设单位或者被许可人在未划入自然保护地以及生态保护红线的冰川周边区域从事道路交通基础设施建设或者采砂、采矿、采石、采伐、取土、取水等活动，未按照要求采取措施消除、减少对冰川不利影响的，由有关部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff808181907351a501914981a0e210a9 := inBand 2000000 10000000
theorem rule_ff808181907351a501914981a0e210a9 (fen : Nat) :
    fine_ff808181907351a501914981a0e210a9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181907351a501914981a0e210a9 1999999, fine_ff808181907351a501914981a0e210a9 2000000, fine_ff808181907351a501914981a0e210a9 10000000, fine_ff808181907351a501914981a0e210a9 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文
第三十四条　违反本条例规定，未建立管理制度、台账或者未进行视频监控的，由县级以上人民政府农业农村主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181842c261c01850afc24ac00df := inBand 200000 2000000
theorem rule_ff808181842c261c01850afc24ac00df (fen : Nat) :
    fine_ff808181842c261c01850afc24ac00df fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181842c261c01850afc24ac00df 199999, fine_ff808181842c261c01850afc24ac00df 200000, fine_ff808181842c261c01850afc24ac00df 2000000, fine_ff808181842c261c01850afc24ac00df 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文
第二十二条　司法鉴定机构应当自收到委托之日起七个工作日内作出是否受理的决定。不予受理鉴定委托的，应当向委托人书面说明理由，退还鉴定材料。对于复杂、疑难或者特殊鉴定事项的委托，司法鉴定机构可以与委托人协商决定受理的时间。
期限余量 · 「自收到委托之日起七个工作日内」
-/
def left_2c90e5bb64fa831301658dc4a9d50eed := remaining .workday 7
theorem rule_2c90e5bb64fa831301658dc4a9d50eed (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa831301658dc4a9d50eed .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_2c90e5bb64fa831301658dc4a9d50eed .workday 6, left_2c90e5bb64fa831301658dc4a9d50eed .workday 7, left_2c90e5bb64fa831301658dc4a9d50eed .workday 8, left_2c90e5bb64fa831301658dc4a9d50eed .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文
第三十五条　危险废物转移应当遵循就近原则。危险废物产生单位转移危险废物的，应当如实填写电子转移联单。因特殊原因无法填写电子转移联单的，可以先使用纸质转移联单，并在转移完成后十个工作日内，将相关信息补录至电子转移联单系统。
跨自治区转移危险废物的，应当依法报经批准。
期限余量 · 「十个工作日内」
-/
def left_ff8081819f12cdb7019f16a0239d15e1 := remaining .workday 10
theorem rule_ff8081819f12cdb7019f16a0239d15e1 (used : Nat) :
    (∃ r : Int, left_ff8081819f12cdb7019f16a0239d15e1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819f12cdb7019f16a0239d15e1 .workday 9, left_ff8081819f12cdb7019f16a0239d15e1 .workday 10, left_ff8081819f12cdb7019f16a0239d15e1 .workday 11, left_ff8081819f12cdb7019f16a0239d15e1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文
第十条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育；农牧区的儿童，可以推迟到七周岁。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当凭医院等相关部门出具的证明，向乡镇人民政府或者县级人民政府教育行政部门提出申请，乡镇人民政府或者县级人民政府教育行政部门应当在收到申请后10个工作日内作出批准或不批准的决定，并书面通知申请人。
适龄儿童或者少年经批准延缓入学或者休学的，在所提出延缓入学或者休学的理由消失后，其父母或者其他法定监护人应当及时送其入学；在规定延缓入学或者休学期限届满仍不能入学的，应当重新提出申请。
期限余量 · 「10个工作日内」
-/
def left_4028abcc61277793016127fbcb103cbb := remaining .workday 10
theorem rule_4028abcc61277793016127fbcb103cbb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fbcb103cbb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127fbcb103cbb .workday 9, left_4028abcc61277793016127fbcb103cbb .workday 10, left_4028abcc61277793016127fbcb103cbb .workday 11, left_4028abcc61277793016127fbcb103cbb .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752e7ffbe32d9
原文
第四十六条　有下列行为之一的，由县级以上人民防空主管部门对当事人给予警告，并责令其限期改正，对个人并处五百元以上五千元以下罚款，对单位并处一万元以上五万元以下罚款，造成损失的，应当依法赔偿损失：
（一）侵占人民防空工程的；
（二）不按照国家规定的防护标准和质量标准修建人民防空工程的；
（三）擅自改变人民防空工程主体结构的；
（四）拆除人民防空工程后拒不补建的；
（五）占用人民防空通信专用频率，使用与防空警报相同音响信号或者擅自拆除人民防空通信、警报设备设施的；
（六）阻挠安装人民防空通信、警报设施，影响防空袭警报音响覆盖面的；
（七）向人民防空工程内排放废水、废气或者倾倒废弃物的；
（八）其他危害人民防空工程的安全和使用效能的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181971b8973019752e7ffbe32d9 := inBand 1000000 5000000
theorem rule_ff808181971b8973019752e7ffbe32d9 (fen : Nat) :
    fine_ff808181971b8973019752e7ffbe32d9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181971b8973019752e7ffbe32d9 999999, fine_ff808181971b8973019752e7ffbe32d9 1000000, fine_ff808181971b8973019752e7ffbe32d9 5000000, fine_ff808181971b8973019752e7ffbe32d9 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文
第三十二条　对公布的选民名单有不同意见的，在选民名单公布之日起五日内可以向选举委员会提出申诉。选举委员会应当在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日之前向人民法院起诉，人民法院应当在选举日之前作出判决。人民法院判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff808081773f35b501774348714f06cf := remaining .day 3
theorem rule_ff808081773f35b501774348714f06cf (used : Nat) :
    (∃ r : Int, left_ff808081773f35b501774348714f06cf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081773f35b501774348714f06cf .day 2, left_ff808081773f35b501774348714f06cf .day 3, left_ff808081773f35b501774348714f06cf .day 4, left_ff808081773f35b501774348714f06cf .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文
第十八条　农牧民专业合作社拟合并的，应当全面清理债权债务，自合并决议作出之日起十日内通知债权人。合并各方的债权债务由合并后存续或者新设的农牧民专业合作社承继。
期限余量 · 「自合并决议作出之日起十日内」
-/
def left_ff808181927f127601960e555cf075b8 := remaining .day 10
theorem rule_ff808181927f127601960e555cf075b8 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601960e555cf075b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f127601960e555cf075b8 .day 9, left_ff808181927f127601960e555cf075b8 .day 10, left_ff808181927f127601960e555cf075b8 .day 11, left_ff808181927f127601960e555cf075b8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文
第三十七条　县级以上人民政府依法完成征收土地预公告、土地现状调查及结果确认、社会稳定风险评估、征地补偿安置方案公告、征地补偿登记与协议签订等前期工作后，方可提出征收土地申请，报有批准权的人民政府批准。
征收土地申请经依法批准后，县级以上人民政府应当在收到批准文件之日起十五个工作日内，在政府门户网站和拟征收土地所在的乡镇和村、村民小组范围内发布征收土地公告并组织实施。公告时间不少于十个工作日。公告内容应当包括：
（一）征地批准机关、文号、时间、用途；
（二）征收目的、范围、时间和土地现状；
（三）征地补偿费、安置补助费、农村村民住宅、其他地上附着物和青苗以及社会保障等费用的支付方式和期限等；
（四）其他需要公告的内容。
对个别未达成征地补偿安置协议的，县级以上人民政府应当作出征地补偿安置决定，并依法组织实施。
期限余量 · 「十五个工作日内」
-/
def left_ff8081818d736dae018dc98db5775c04 := remaining .workday 15
theorem rule_ff8081818d736dae018dc98db5775c04 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dc98db5775c04 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818d736dae018dc98db5775c04 .workday 14, left_ff8081818d736dae018dc98db5775c04 .workday 15, left_ff8081818d736dae018dc98db5775c04 .workday 16, left_ff8081818d736dae018dc98db5775c04 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文
第四十八条　县级以上人民政府人力资源和社会保障行政部门自收到申请人提交的设立职业中介机构申请材料之日起15个工作日内，应当对申请材料进行审查，必要时可以组织听证。符合条件的，发放职业中介许可证；不符合条件的，应当书面通知申请人并说明理由。
期限余量 · 「自收到申请人提交的设立职业中介机构申请材料之日起15个工作日内」
-/
def left_ff8081817cdd483f017cdde450800ba9 := remaining .workday 15
theorem rule_ff8081817cdd483f017cdde450800ba9 (used : Nat) :
    (∃ r : Int, left_ff8081817cdd483f017cdde450800ba9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817cdd483f017cdde450800ba9 .workday 14, left_ff8081817cdd483f017cdde450800ba9 .workday 15, left_ff8081817cdd483f017cdde450800ba9 .workday 16, left_ff8081817cdd483f017cdde450800ba9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文
第十五条　工会主席、副主席由会员大会或者会员代表大会选举产生，可以连选连任。任期未满的，不得随意调动其工作。确因工作需要调动的，应当事先书面征得本级工会委员会和上一级工会组织的同意。上一级工会组织应当在接到征求意见书后三十日内做出书面答复，逾期不答复视为同意。工会主席、副主席空缺时应当及时补选。
期限余量 · 「三十日内」
-/
def left_ff8081818c24e05b018c80c03893104b := remaining .day 30
theorem rule_ff8081818c24e05b018c80c03893104b (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c80c03893104b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24e05b018c80c03893104b .day 29, left_ff8081818c24e05b018c80c03893104b .day 30, left_ff8081818c24e05b018c80c03893104b .day 31, left_ff8081818c24e05b018c80c03893104b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文
第七十条　违反本办法规定，在未成年人集中活动的公共场所吸烟、饮酒的，由卫生健康、教育、市场监督管理等部门按照职责分工责令改正，给予警告，可以并处五十元以上五百元以下罚款；场所管理者未及时制止的，由卫生健康、教育、市场监督管理等部门按照职责分工给予警告，并处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818d736dae018dc999e5865d59 := inBand 100000 1000000
theorem rule_ff8081818d736dae018dc999e5865d59 (fen : Nat) :
    fine_ff8081818d736dae018dc999e5865d59 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818d736dae018dc999e5865d59 99999, fine_ff8081818d736dae018dc999e5865d59 100000, fine_ff8081818d736dae018dc999e5865d59 1000000, fine_ff8081818d736dae018dc999e5865d59 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文
第四十五条　公民、法人和其他组织需要利用综合档案馆尚未开放的档案的，应当向保存该档案的综合档案馆提出申请。
综合档案馆应当自收到申请之日起15个工作日内作出是否准许的书面决定。对不符合要求的，应当书面通知申请人并说明理由。
期限余量 · 「自收到申请之日起15个工作日内」
-/
def left_4028abcc61277793016127f56fa535a3 := remaining .workday 15
theorem rule_4028abcc61277793016127f56fa535a3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f56fa535a3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127f56fa535a3 .workday 14, left_4028abcc61277793016127f56fa535a3 .workday 15, left_4028abcc61277793016127f56fa535a3 .workday 16, left_4028abcc61277793016127f56fa535a3 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文
第二十三条　医疗、保健机构或者人员未取得母婴保健技术许可，擅自从事婚前医学检查、遗传病诊断、产前诊断、终止妊娠手术和医学技术鉴定或者出具有关医学证明的，由卫生健康行政部门给予警告，责令停止违法行为，没收违法所得；违法所得5000元以上的，并处违法所得3倍以上5倍以下的罚款；没有违法所得或者违法所得不足5000元的，并处5000元以上2万元以下的罚款。
罚款区间 · 「5000元以上2万元以下的罚款」
-/
def fine_ff808181971b86bf019752e79db03a52 := inBand 500000 2000000
theorem rule_ff808181971b86bf019752e79db03a52 (fen : Nat) :
    fine_ff808181971b86bf019752e79db03a52 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181971b86bf019752e79db03a52 499999, fine_ff808181971b86bf019752e79db03a52 500000, fine_ff808181971b86bf019752e79db03a52 2000000, fine_ff808181971b86bf019752e79db03a52 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文
第四十七条　违反本办法规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由县级以上人民政府水行政主管部门责令停止生产或者使用，直至验收合格，并处5万元以上50万元以下的罚款。
罚款区间 · 「5万元以上50万元以下的罚款」
-/
def fine_ff8081819ff54ab801a139c1b5a7240f := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a139c1b5a7240f (fen : Nat) :
    fine_ff8081819ff54ab801a139c1b5a7240f fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a139c1b5a7240f 4999999, fine_ff8081819ff54ab801a139c1b5a7240f 5000000, fine_ff8081819ff54ab801a139c1b5a7240f 50000000, fine_ff8081819ff54ab801a139c1b5a7240f 50000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文
第十四条　建设水工程，应当符合流域综合规划。水工程项目在审批或者核准前，由县级以上人民政府水行政主管部门按照管辖权限，自受理之日起三十日内根据流域综合规划对该水工程项目进行审查并签署意见。
未取得规划同意书的建设项目，有关部门不得审批或者核准。
期限余量 · 「自受理之日起三十日内」
-/
def left_ff8081819ff54ab801a139c0599c2408 := remaining .day 30
theorem rule_ff8081819ff54ab801a139c0599c2408 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a139c0599c2408 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a139c0599c2408 .day 29, left_ff8081819ff54ab801a139c0599c2408 .day 30, left_ff8081819ff54ab801a139c0599c2408 .day 31, left_ff8081819ff54ab801a139c0599c2408 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文
第六十条　消费者协会应当自接到消费者权益争议投诉之日起五个工作日内作出是否受理的决定。
消费者协会受理投诉后，应当在十个工作日内进行调解。
行政部门对消费者协会提出的查询，应当在五个工作日内作出答复。拒不答复的，消费者权益保护委员会可以向有关行政部门的本级人民政府或者其上级行政机关报告。
期限余量 · 「自接到消费者权益争议投诉之日起五个工作日内」
-/
def left_ff8080816f21a161016f2702e13e0bd7 := remaining .workday 5
theorem rule_ff8080816f21a161016f2702e13e0bd7 (used : Nat) :
    (∃ r : Int, left_ff8080816f21a161016f2702e13e0bd7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816f21a161016f2702e13e0bd7 .workday 4, left_ff8080816f21a161016f2702e13e0bd7 .workday 5, left_ff8080816f21a161016f2702e13e0bd7 .workday 6, left_ff8080816f21a161016f2702e13e0bd7 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文
第三十四条　制造、销售禁用渔具的，没收渔获物、违法所得和渔具，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181a0bc9b0a01a139c28ea41f0b := inBand 1000000 10000000
theorem rule_ff808181a0bc9b0a01a139c28ea41f0b (fen : Nat) :
    fine_ff808181a0bc9b0a01a139c28ea41f0b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a139c28ea41f0b 999999, fine_ff808181a0bc9b0a01a139c28ea41f0b 1000000, fine_ff808181a0bc9b0a01a139c28ea41f0b 10000000, fine_ff808181a0bc9b0a01a139c28ea41f0b 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文
第十三条　矿山建设工程安全卫生设施竣工后，应当按照国家有关规定申请验收。建设单位应当在验收前60日向管理矿山企业的主管部门、劳动行政主管部门报送矿山建设工程安全卫生设施施工、竣工情况的综合报告。管理矿山企业的主管部门、劳动行政主管部门应当自收到建设单位报送的矿山建设工程安全卫生设施施工、竣工情况的综合报告之日起30日内，对矿山建设工程安全卫生设施进行检查；不符合矿山安全法律、法规及矿山安全规程、行业技术规范的，不得验收，不得投入生产或者使用。
期限余量 · 「自收到建设单位报送的矿山建设工程安全卫生设施施工、竣工情况的综合报告之日起30日内」
-/
def left_ff80818198a7ecd40198e985d7a15362 := remaining .day 30
theorem rule_ff80818198a7ecd40198e985d7a15362 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198e985d7a15362 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7ecd40198e985d7a15362 .day 29, left_ff80818198a7ecd40198e985d7a15362 .day 30, left_ff80818198a7ecd40198e985d7a15362 .day 31, left_ff80818198a7ecd40198e985d7a15362 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文
第二十一条　红十字会应当按照募捐方案、捐赠人意愿或者捐赠协议处分其接受的捐赠财产。确需改变捐赠财产用途的，应当征得捐赠人的书面同意。
捐赠人有权查询、复制其捐赠财产管理使用的有关资料，接受捐赠的红十字会应当在十五个工作日内向捐赠人反馈有关情况。
红十字会违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向人民政府民政部门投诉、举报或者向人民法院提起诉讼。
对没有具体捐赠意向的捐赠财产，红十字会可以依法根据事业和救助需要使用，并及时向捐赠人反馈使用情况。
期限余量 · 「十五个工作日内」
-/
def left_ff80818199e72d6e019a0fdacba24d56 := remaining .workday 15
theorem rule_ff80818199e72d6e019a0fdacba24d56 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a0fdacba24d56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818199e72d6e019a0fdacba24d56 .workday 14, left_ff80818199e72d6e019a0fdacba24d56 .workday 15, left_ff80818199e72d6e019a0fdacba24d56 .workday 16, left_ff80818199e72d6e019a0fdacba24d56 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文
第四十三条　县级以上人民政府统计机构可以向检查对象发出统计检查查询书，检查对象应当自接到统计检查查询书之日起15个工作日内如实作出书面答复。
期限余量 · 「自接到统计检查查询书之日起15个工作日内」
-/
def left_4028abcc6127779301612866cb152591 := remaining .workday 15
theorem rule_4028abcc6127779301612866cb152591 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612866cb152591 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612866cb152591 .workday 14, left_4028abcc6127779301612866cb152591 .workday 15, left_4028abcc6127779301612866cb152591 .workday 16, left_4028abcc6127779301612866cb152591 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文
第二十五条　违反本办法的下列行为，由县级以上人民政府野生动物行政主管部门或其授权单位按下列规定处罚。
（一）无特许猎捕证或未按特许猎捕证规定对国家和自治区重点保护野生动物进行猎捕的，没收猎物、猎捕工具和违法所得，吊销特许猎捕证，并处以相当于猎获物价值的七至十倍罚款。没有猎获物的处五千至一万元罚款；
（二）无猎捕证或未按猎捕证规定对国家或自治区非重点保护野生动物和自治区保护的有益的或有重要经济、科研价值的陆生野生动物进行猎捕的，没收猎物、猎捕工具和违法所得，吊销猎捕证，并处以相当于猎获物价值的三至五倍罚款。没有猎获物的处五百至一千元罚款；
（三）未经自治区人民政府野生动物行政主管部门审批，擅自安排组织狩猎的单位或个人罚款二万至五万元，并勒令终止其任何形式的狩猎活动，对直接责任者由所在单位给予行政处分；
（四）未经自治区人民政府野生动物行政主管部门批准，擅自组织对国家及自治区重点保护野生动物进行参观、考察、采集标本、拍摄电影电视等活动，视情节予以批评教育，没收工具、器材、资料，情节严重的，可处以五千元以上五万元以下的罚款；
（五）非法采集野生动物卵或捣毁野生动物巢穴、洞的，没收工具和违法所得，可并处五百至一千元罚款；
（六）在自然保护区、禁猎区、禁渔区破坏国家或自治区重点保护野生动物主要生息繁衍场所的，责令其停止破坏行为，限期恢复原状，并处以恢复原状所需费用三倍以下罚款；破坏非国家或自治区重点保护野生动物主要生息繁衍场所的，责令其停止破坏行为，限期恢复原状，并处以恢复原状所需费用二倍以下罚款；
（七）在自然保护区、禁猎区、禁猎期、禁渔区、禁渔期或使用禁用工具、方法猎捕非国家或自治区重点保护野生动物的，没收猎获物、猎捕工具和违法所得，并处以相当于猎获物价值的五至八倍罚款；没有猎获物的处一千至二千元罚款；
（八）未取得驯养繁殖许可证或超越驯养繁殖许可证规定范围驯养繁殖国家或自治区重点保护野生动物的，没收驯养繁殖的野生动物和违法所得，可并处以三千元以下罚款；
（九）野生动物名录所列以外的鸟类、采集鸟蛋的，没收所获物、猎捕工具，可并处以五百元以下罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff808181971b8973019780ed630c76ce := inBand 500000 5000000
theorem rule_ff808181971b8973019780ed630c76ce (fen : Nat) :
    fine_ff808181971b8973019780ed630c76ce fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181971b8973019780ed630c76ce 499999, fine_ff808181971b8973019780ed630c76ce 500000, fine_ff808181971b8973019780ed630c76ce 5000000, fine_ff808181971b8973019780ed630c76ce 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文
第七十二条　违反本办法第三十六条第二款规定，未依法进行地震安全性评价，或者未按照地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上人民政府负责管理地震工作的部门或者机构责令限期改正；逾期不改正的，处3万元以上30万元以下的罚款。
罚款区间 · 「3万元以上30万元以下的罚款」
-/
def fine_4028abcc612777930161285ee5a91e18 := inBand 3000000 30000000
theorem rule_4028abcc612777930161285ee5a91e18 (fen : Nat) :
    fine_4028abcc612777930161285ee5a91e18 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_4028abcc612777930161285ee5a91e18 2999999, fine_4028abcc612777930161285ee5a91e18 3000000, fine_4028abcc612777930161285ee5a91e18 30000000, fine_4028abcc612777930161285ee5a91e18 30000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文
第十一条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向作出不许可决定的主管机关的同级人民政府申请复议，人民政府应当自接到申请复议书之日起三日内作出决定。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_ff808181971b83ab019758fa7d6c6b58 := remaining .day 3
theorem rule_ff808181971b83ab019758fa7d6c6b58 (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab019758fa7d6c6b58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181971b83ab019758fa7d6c6b58 .day 2, left_ff808181971b83ab019758fa7d6c6b58 .day 3, left_ff808181971b83ab019758fa7d6c6b58 .day 4, left_ff808181971b83ab019758fa7d6c6b58 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文
第十四条　文化主管部门和其他有关部门进行非物质文化遗产调查，应当对非物质文化遗产予以认定，运用文字、录音、录像、数字化多媒体等方式，对非物质文化遗产进行真实、系统和全面记录，建立非物质文化遗产档案及相关数据库。除依法应当保密的外，非物质文化遗产档案及相关数据信息应当公开，便于公众查阅。
文化主管部门和其他有关部门进行非物质文化遗产调查，应当收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料，并妥善保存，防止损毁、流失。其他有关部门取得的实物图片、资料复制件，应当在调查结束后三十日内汇交同级文化主管部门。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127f2c8b832a8 := remaining .day 30
theorem rule_4028abcc61277793016127f2c8b832a8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f2c8b832a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f2c8b832a8 .day 29, left_4028abcc61277793016127f2c8b832a8 .day 30, left_4028abcc61277793016127f2c8b832a8 .day 31, left_4028abcc61277793016127f2c8b832a8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文
第三十条　违反本条例第十二条第一项至第十一项规定的行为，由文物保护管理机构责令停止其违法行为，予以警告，可以处以5000元以上1万元以下罚款；情节严重的由文物行政部门处以3万元以上5万元以下罚款；造成损失、损坏、损毁的，依法予以赔偿；涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「3万元以上5万元以下罚款」
-/
def fine_ff8080816ea719d7016eab5b9c0c166b := inBand 3000000 5000000
theorem rule_ff8080816ea719d7016eab5b9c0c166b (fen : Nat) :
    fine_ff8080816ea719d7016eab5b9c0c166b fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8080816ea719d7016eab5b9c0c166b 2999999, fine_ff8080816ea719d7016eab5b9c0c166b 3000000, fine_ff8080816ea719d7016eab5b9c0c166b 5000000, fine_ff8080816ea719d7016eab5b9c0c166b 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文
第二十条　建筑工程的招标人与投标人应当自中标通知书发出之日起三十日内，按照招标文件和中标人的投标文件参照合同文件范本签订书面合同。
期限余量 · 「自中标通知书发出之日起三十日内」
-/
def left_ff8081819aedd63e019afbeb461e56dd := remaining .day 30
theorem rule_ff8081819aedd63e019afbeb461e56dd (used : Nat) :
    (∃ r : Int, left_ff8081819aedd63e019afbeb461e56dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819aedd63e019afbeb461e56dd .day 29, left_ff8081819aedd63e019afbeb461e56dd .day 30, left_ff8081819aedd63e019afbeb461e56dd .day 31, left_ff8081819aedd63e019afbeb461e56dd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文
第四十九条　违反本条例第二十二条第三款规定，总监理工程师和监理工程师委托他人代行监理职责或者同时承担两个以及两个以上建设工程项目安全监理的，责令限期改正;逾期不改的，处以3万元以上5万元以下的罚款；造成建设工程安全生产事故的，暂扣或者吊销监理人员资格证书；涉嫌犯罪的，移送司法机关处理。
罚款区间 · 「3万元以上5万元以下的罚款」
-/
def fine_4028abcc61277793016127fcefa83dee := inBand 3000000 5000000
theorem rule_4028abcc61277793016127fcefa83dee (fen : Nat) :
    fine_4028abcc61277793016127fcefa83dee fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127fcefa83dee 2999999, fine_4028abcc61277793016127fcefa83dee 3000000, fine_4028abcc61277793016127fcefa83dee 5000000, fine_4028abcc61277793016127fcefa83dee 5000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文
第五十条　县级以上人民政府文化市场行政主管部门及公安、市场监督管理等相关部门对从事文化经营活动的单位或者个人所作的处罚决定，应当自作出决定之日起10日内，以书面形式通报相关单位。
期限余量 · 「自作出决定之日起10日内」
-/
def left_ff8081817cdb0404017cdef1bba91868 := remaining .day 10
theorem rule_ff8081817cdb0404017cdef1bba91868 (used : Nat) :
    (∃ r : Int, left_ff8081817cdb0404017cdef1bba91868 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817cdb0404017cdef1bba91868 .day 9, left_ff8081817cdb0404017cdef1bba91868 .day 10, left_ff8081817cdb0404017cdef1bba91868 .day 11, left_ff8081817cdb0404017cdef1bba91868 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文
第三十五条　县级以上人民政府应当提供必要的经费，支持文物收藏单位对馆藏文物进行保护修复。文物收藏单位应当加强对馆藏珍贵濒危文物、材质脆弱珍贵文物的保护修复。
修复、复制、拍摄、拓印馆藏文物，应当遵守文物保护相关法律法规和技术规范，不得对馆藏文物造成损害。修复、复制、拓印馆藏二级文物和馆藏三级文物的，应当报自治区人民政府文物行政部门批准；修复、复制、拓印馆藏一级文物的，应当报国务院文物行政部门批准。
为制作出版物、音像制品等拍摄馆藏文物的，应当征得文物收藏单位同意，并签订拍摄协议，明确文物保护措施和责任。文物收藏单位应当自拍摄工作完成后十个工作日内，将拍摄情况向本级文物行政部门报告。
不可移动文物的单体文物的修复、复制、拍摄、拓印，适用前款规定。
期限余量 · 「十个工作日内」
-/
def left_ff8081819f12cba7019f16932ba812fa := remaining .workday 10
theorem rule_ff8081819f12cba7019f16932ba812fa (used : Nat) :
    (∃ r : Int, left_ff8081819f12cba7019f16932ba812fa .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819f12cba7019f16932ba812fa .workday 9, left_ff8081819f12cba7019f16932ba812fa .workday 10, left_ff8081819f12cba7019f16932ba812fa .workday 11, left_ff8081819f12cba7019f16932ba812fa .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文
第八十条　违反本条例第四十三条规定的，由旅游主管部门责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081817cdd480b017cdddc106e061a := inBand 200000 2000000
theorem rule_ff8081817cdd480b017cdddc106e061a (fen : Nat) :
    fine_ff8081817cdd480b017cdddc106e061a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081817cdd480b017cdddc106e061a 199999, fine_ff8081817cdd480b017cdddc106e061a 200000, fine_ff8081817cdd480b017cdddc106e061a 2000000, fine_ff8081817cdd480b017cdddc106e061a 2000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文
第三十一条　销售应当取得型号核准的无线电发射设备的，应当自设备销售之日起十个工作日内向注册地无线电主管部门办理销售备案手续，并对备案信息的真实性负责。
期限余量 · 「自设备销售之日起十个工作日内」
-/
def left_ff80808177e75f8801790724c1125d4b := remaining .workday 10
theorem rule_ff80808177e75f8801790724c1125d4b (used : Nat) :
    (∃ r : Int, left_ff80808177e75f8801790724c1125d4b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80808177e75f8801790724c1125d4b .workday 9, left_ff80808177e75f8801790724c1125d4b .workday 10, left_ff80808177e75f8801790724c1125d4b .workday 11, left_ff80808177e75f8801790724c1125d4b .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文
第十五条　村民选举委员会应当对选民进行登记并在选举日的20日以前将选民名单张榜公布，并发给选民证。村民对公布的选民名单有异议的，可以向村民选举委员会提出。村民选举委员会应当在选民名单公布后的10日内依法作出处理。村民对处理结果仍有异议的，可以向县(市、区)村民委员会选举工作指导小组申诉，村民委员会选举工作指导小组应当在接到申诉后5日内作出答复。
期限余量 · 「10日内」
-/
def left_ff808081752b7d4301766eba74ea01fa := remaining .day 10
theorem rule_ff808081752b7d4301766eba74ea01fa (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301766eba74ea01fa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081752b7d4301766eba74ea01fa .day 9, left_ff808081752b7d4301766eba74ea01fa .day 10, left_ff808081752b7d4301766eba74ea01fa .day 11, left_ff808081752b7d4301766eba74ea01fa .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文
第三十五条　发展和改革、国土资源、住房和城乡建设等主管部门审批民用机场净空保护区域内的建设项目，应当书面征求民航管理机构的意见。
民航管理机构应当自收到征求意见书之日起20个工作日内作出书面答复。民航管理机构作出不予同意的书面意见时，应当说明不同意的理由。
期限余量 · 「自收到征求意见书之日起20个工作日内」
-/
def left_4028abcc61277793016127ed80da2d3f := remaining .workday 20
theorem rule_4028abcc61277793016127ed80da2d3f (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ed80da2d3f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127ed80da2d3f .workday 19, left_4028abcc61277793016127ed80da2d3f .workday 20, left_4028abcc61277793016127ed80da2d3f .workday 21, left_4028abcc61277793016127ed80da2d3f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文
第四十七条　违反本条例第四十条规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告；拒不改正的，处以1000元以上5000元以下罚款:
（一）被检查单位人员拒不说明情况，提供有关资料的；
（二）无正当理由阻止检查人员检查有关场所和设施的；
（三）转移、隐匿、销毁与违法行为有关的资料、仪器和设备的。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff8080816ea719d7016eab74cb1017dd := inBand 100000 500000
theorem rule_ff8080816ea719d7016eab74cb1017dd (fen : Nat) :
    fine_ff8080816ea719d7016eab74cb1017dd fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816ea719d7016eab74cb1017dd 99999, fine_ff8080816ea719d7016eab74cb1017dd 100000, fine_ff8080816ea719d7016eab74cb1017dd 500000, fine_ff8080816ea719d7016eab74cb1017dd 500001) =
    (false, true, true, false) := by decide

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文
第三十一条　违反本条例第十条第一款、第二十二条规定的，由县级以上人民政府水行政主管部门责令其停止违法行为，采取补救措施，可以并处5000元以上10000元以下的罚款。
罚款区间 · 「5000元以上10000元以下的罚款」
-/
def fine_ff808181971b83ab019752f133494531 := inBand 500000 1000000
theorem rule_ff808181971b83ab019752f133494531 (fen : Nat) :
    fine_ff808181971b83ab019752f133494531 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181971b83ab019752f133494531 499999, fine_ff808181971b83ab019752f133494531 500000, fine_ff808181971b83ab019752f133494531 1000000, fine_ff808181971b83ab019752f133494531 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文
第二十八条　流动人口应当自到达居住地起三个工作日内，持本人居民身份证或者其他有效身份证明到居住地公安派出所申报居住登记。
居住地址发生变动的，应当自变动之日起三个工作日内到现居住地公安派出所申报变更登记。
期限余量 · 「自变动之日起三个工作日内」
-/
def left_ff8080816ea719d7016eab6301e016d6 := remaining .workday 3
theorem rule_ff8080816ea719d7016eab6301e016d6 (used : Nat) :
    (∃ r : Int, left_ff8080816ea719d7016eab6301e016d6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8080816ea719d7016eab6301e016d6 .workday 2, left_ff8080816ea719d7016eab6301e016d6 .workday 3, left_ff8080816ea719d7016eab6301e016d6 .workday 4, left_ff8080816ea719d7016eab6301e016d6 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文
第三十四条　使用财政资金的测绘项目和涉及测绘的其他使用财政资金的项目，有关部门在批准立项前，应当书面征求本级人民政府测绘地理信息主管部门的意见；测绘地理信息主管部门应当自收到征求意见材料之日起十日内反馈意见。已有适宜测绘成果的，应当充分利用已有测绘成果，避免重复测绘。
期限余量 · 「自收到征求意见材料之日起十日内」
-/
def left_ff80818199e72c4f019a0fe55d6822ab := remaining .day 10
theorem rule_ff80818199e72c4f019a0fe55d6822ab (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a0fe55d6822ab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818199e72c4f019a0fe55d6822ab .day 9, left_ff80818199e72c4f019a0fe55d6822ab .day 10, left_ff80818199e72c4f019a0fe55d6822ab .day 11, left_ff80818199e72c4f019a0fe55d6822ab .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文
第三十六条　公众聚集场所投入使用、营业前消防安全检查实行告知承诺管理。公众聚集场所在投入使用、营业前，建设单位或者使用单位应当向场所所在地的县级以上人民政府消防救援机构申请消防安全检查，作出场所符合消防技术标准和管理规定的承诺，提交规定的材料，并对其承诺和材料的真实性负责。
消防救援机构对申请人提交的材料进行审查；申请材料齐全、符合法定形式的，应当予以许可。消防救援机构应当根据消防技术标准和管理规定，及时对作出承诺的公众聚集场所进行核查。
申请人选择不采用告知承诺方式办理的，消防救援机构应当自受理申请之日起十个工作日内，根据消防技术标准和管理规定，对该场所进行检查。经检查符合消防安全要求的，应当予以许可。
公众聚集场所未经消防救援机构许可的，不得投入使用、营业。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff80818181668bed01816a7dc3a6162d := remaining .workday 10
theorem rule_ff80818181668bed01816a7dc3a6162d (used : Nat) :
    (∃ r : Int, left_ff80818181668bed01816a7dc3a6162d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff80818181668bed01816a7dc3a6162d .workday 9, left_ff80818181668bed01816a7dc3a6162d .workday 10, left_ff80818181668bed01816a7dc3a6162d .workday 11, left_ff80818181668bed01816a7dc3a6162d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文
第八条　价格主管部门的价格认定机构收到价格认定协助书后，依照程序对价格认定协助书的内容及相关材料进行审核，并当场作出是否受理的决定；当场不能决定的，应当自收到协助书之日起二个工作日内作出是否受理的决定。不予受理的，应当出具价格认定不予受理通知书并说明理由。
期限余量 · 「自收到协助书之日起二个工作日内」
-/
def left_ff808181842c261c01850b04bf2000f9 := remaining .workday 2
theorem rule_ff808181842c261c01850b04bf2000f9 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01850b04bf2000f9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff808181842c261c01850b04bf2000f9 .workday 1, left_ff808181842c261c01850b04bf2000f9 .workday 2, left_ff808181842c261c01850b04bf2000f9 .workday 3, left_ff808181842c261c01850b04bf2000f9 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文
第四十二条　违反本条例规定，建设项目擅自占用自治区级重要湿地或者一般湿地的，由县级以上人民政府林业草原等有关部门按照职责分工责令停止违法行为，限期拆除在非法占用湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施；占用自治区级重要湿地的，处每平方米一千元以上五千元以下罚款；占用一般湿地的，处每平方米五百元以上二千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181927f093101939a868c3f7a89 := inBand 100000 500000
theorem rule_ff808181927f093101939a868c3f7a89 (fen : Nat) :
    fine_ff808181927f093101939a868c3f7a89 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181927f093101939a868c3f7a89 99999, fine_ff808181927f093101939a868c3f7a89 100000, fine_ff808181927f093101939a868c3f7a89 500000, fine_ff808181927f093101939a868c3f7a89 500001) =
    (false, true, true, false) := by decide

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文
第十一条　自治区人民政府体育主管部门应当自受理登山活动申请之日起二十个工作日内作出是否批准的决定。予以批准的，颁发登山许可证；不予批准的，应当书面说明理由。
禁止涂改、倒卖、出租、出借或者以其他形式非法转让登山许可证。
期限余量 · 「自治区人民政府体育主管部门应当自受理登山活动申请之日起二十个工作日内」
-/
def left_ff80818189b5beeb018a0d5e93c123ea := remaining .workday 20
theorem rule_ff80818189b5beeb018a0d5e93c123ea (used : Nat) :
    (∃ r : Int, left_ff80818189b5beeb018a0d5e93c123ea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818189b5beeb018a0d5e93c123ea .workday 19, left_ff80818189b5beeb018a0d5e93c123ea .workday 20, left_ff80818189b5beeb018a0d5e93c123ea .workday 21, left_ff80818189b5beeb018a0d5e93c123ea .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文
第三十一条　登记管理机关在颁发采矿许可证后，应当通知矿区范围所在地县级人民政府。县级人民政府应当自收到通知之日起90日内，对矿区范围发布公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。
登记管理机关办理登记手续后，应当定期将有关资料逐级报上一级地质矿产主管部门备案。
期限余量 · 「自收到通知之日起90日内」
-/
def left_ff808181971b86bf019752ef4b8d3a6c := remaining .day 90
theorem rule_ff808181971b86bf019752ef4b8d3a6c (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf019752ef4b8d3a6c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181971b86bf019752ef4b8d3a6c .day 89, left_ff808181971b86bf019752ef4b8d3a6c .day 90, left_ff808181971b86bf019752ef4b8d3a6c .day 91, left_ff808181971b86bf019752ef4b8d3a6c .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文
第七十一条　自治区人民代表大会及其常务委员会制定的地方性法规、自治条例、单行条例应当明确规定施行日期，在公布或者刊登时，应当载明制定机关、通过日期或者批准机关、批准日期。
地方性法规、自治条例、单行条例应当在通过或者批准后的三十日内，在《西藏自治区人民代表大会常务委员会公报》和《西藏日报》上刊登。
在《西藏自治区人民代表大会常务委员会公报》刊登的地方性法规、自治条例、单行条例文本为标准文本。
期限余量 · 「三十日内」
-/
def left_ff8081819228951601926f4c47255c0d := remaining .day 30
theorem rule_ff8081819228951601926f4c47255c0d (used : Nat) :
    (∃ r : Int, left_ff8081819228951601926f4c47255c0d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819228951601926f4c47255c0d .day 29, left_ff8081819228951601926f4c47255c0d .day 30, left_ff8081819228951601926f4c47255c0d .day 31, left_ff8081819228951601926f4c47255c0d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文
第二十六条　违反本条例第十四条第一款、第三款规定的，由公安机关给予警告或者通报批评，可以并处五千元以下罚款。
违反本条例第十四条第二款规定尚不构成犯罪的，由公安机关处五日以下拘留，可以并处一万元以上十万元以下罚款；情节较重的，处五日以上十五日以下拘留，可以并处五万元以上五十万元以下罚款。关闭用于实施违法犯罪活动的网站、通讯群组。
单位有前款行为的，由公安机关处十万元以上五十万元以下罚款，并对直接负责的主管人员和其他直接责任人员依照前款规定处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808181869cda400186c40c43dc02a1 := inBand 1000000 10000000
theorem rule_ff808181869cda400186c40c43dc02a1 (fen : Nat) :
    fine_ff808181869cda400186c40c43dc02a1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181869cda400186c40c43dc02a1 999999, fine_ff808181869cda400186c40c43dc02a1 1000000, fine_ff808181869cda400186c40c43dc02a1 10000000, fine_ff808181869cda400186c40c43dc02a1 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文
第三十六条　职工代表大会闭会后七日内，企事业单位工会委员会应当将会议的有关情况报上一级工会委员会备案。
期限余量 · 「七日内」
-/
def left_4028abcc6127779301612801f1614380 := remaining .day 7
theorem rule_4028abcc6127779301612801f1614380 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612801f1614380 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612801f1614380 .day 6, left_4028abcc6127779301612801f1614380 .day 7, left_4028abcc6127779301612801f1614380 .day 8, left_4028abcc6127779301612801f1614380 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文
第四十八条　违反本条例第二十五条第二款规定，医疗机构处方未经依法经过资格认定的药师或者其他药学技术人员审核和调配的，由县级以上人民政府卫生健康主管部门责令限期改正，并可处一万元以上十万元以下的罚款；情节严重的，吊销《医疗机构执业许可证》或者责令其停止执业活动。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80818181669d2401816a84246116bd := inBand 1000000 10000000
theorem rule_ff80818181669d2401816a84246116bd (fen : Nat) :
    fine_ff80818181669d2401816a84246116bd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80818181669d2401816a84246116bd 999999, fine_ff80818181669d2401816a84246116bd 1000000, fine_ff80818181669d2401816a84246116bd 10000000, fine_ff80818181669d2401816a84246116bd 10000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文
第三十八条　被监督机关应当自收到《行政执法监督决定书》之日起三十日内向行政执法监督机关报告执行情况。
期限余量 · 「自收到《行政执法监督决定书》之日起三十日内」
-/
def left_ff8081817b38ae12017b39953420017b := remaining .day 30
theorem rule_ff8081817b38ae12017b39953420017b (used : Nat) :
    (∃ r : Int, left_ff8081817b38ae12017b39953420017b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817b38ae12017b39953420017b .day 29, left_ff8081817b38ae12017b39953420017b .day 30, left_ff8081817b38ae12017b39953420017b .day 31, left_ff8081817b38ae12017b39953420017b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文
第二十一条　对不予确认为见义勇为的，应当以书面形式告知，并说明理由。
申报人、举荐人对不予确认为见义勇为有异议的，可以在收到不确认意见决定之日起十个工作日内向上一级社会治安综合治理部门申请复核。上一级社会治安综合治理部门应当自收到申请之日起三十个工作日内作出复核决定并书面通知申请人。
期限余量 · 「自收到申请之日起三十个工作日内」
-/
def left_4028abcc612777930161282d483b7081 := remaining .workday 30
theorem rule_4028abcc612777930161282d483b7081 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282d483b7081 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_4028abcc612777930161282d483b7081 .workday 29, left_4028abcc612777930161282d483b7081 .workday 30, left_4028abcc612777930161282d483b7081 .workday 31, left_4028abcc612777930161282d483b7081 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文
第十九条　财政部门应当自收到财政监督检查报告之日起30日内做出财政监督检查结论，并送达被监督检查单位。
期限余量 · 「自收到财政监督检查报告之日起30日内」
-/
def left_4028abcc6127779301612801b914433c := remaining .day 30
theorem rule_4028abcc6127779301612801b914433c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612801b914433c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612801b914433c .day 29, left_4028abcc6127779301612801b914433c .day 30, left_4028abcc6127779301612801b914433c .day 31, left_4028abcc6127779301612801b914433c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文
第二十二条　公安机关交通管理部门应当自受理申请之日起三个工作日内完成机动车登记审查，对符合条件的，应当发放机动车登记证书、号牌和行驶证；对不符合条件的，应当向申请人说明不予登记的理由。
期限余量 · 「自受理申请之日起三个工作日内」
-/
def left_ff80818186024e9601861698725165d0 := remaining .workday 3
theorem rule_ff80818186024e9601861698725165d0 (used : Nat) :
    (∃ r : Int, left_ff80818186024e9601861698725165d0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818186024e9601861698725165d0 .workday 2, left_ff80818186024e9601861698725165d0 .workday 3, left_ff80818186024e9601861698725165d0 .workday 4, left_ff80818186024e9601861698725165d0 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文
第六十四条　违反本条例规定，网络货运经营者线上提供服务的车辆、驾驶员与线下实际提供服务的车辆、驾驶员不一致的，由县级以上人民政府交通运输主管部门责令改正，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff808181927f093101939a7da3697a29 := inBand 300000 1000000
theorem rule_ff808181927f093101939a7da3697a29 (fen : Nat) :
    fine_ff808181927f093101939a7da3697a29 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808181927f093101939a7da3697a29 299999, fine_ff808181927f093101939a7da3697a29 300000, fine_ff808181927f093101939a7da3697a29 1000000, fine_ff808181927f093101939a7da3697a29 1000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文
第二十六条　用户交寄给据邮件后，对国内邮件可以自交寄之日起一年内持收据向邮政企业查询，对国际邮件可以自交寄之日起一百八十日内持收据向邮政企业查询；邮政汇款的汇款人自汇款之日起一年内，可以持收据向邮政企业查询。邮政企业应当负责免费查询，并依法将查询结果以书面或者其他方式通知查询人。
期限余量 · 「自交寄之日起一百八十日内」
-/
def left_ff8081817cdd483f017cddf0630e0c0c := remaining .day 180
theorem rule_ff8081817cdd483f017cddf0630e0c0c (used : Nat) :
    (∃ r : Int, left_ff8081817cdd483f017cddf0630e0c0c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (left_ff8081817cdd483f017cddf0630e0c0c .day 179, left_ff8081817cdd483f017cddf0630e0c0c .day 180, left_ff8081817cdd483f017cddf0630e0c0c .day 181, left_ff8081817cdd483f017cddf0630e0c0c .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文
第二十五条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关部门按照职责分工责令改正，给予警告，可以并处1万元以上3万元以下的罚款；给他人造成损失的，依法承担赔偿责任：
（一）应当安装雷电防护装置而拒不安装的；
（二）拒绝接受检测或者经检测不合格又拒不整改的。
罚款区间 · 「1万元以上3万元以下的罚款」
-/
def fine_ff808181971b8973019752d9bce93297 := inBand 1000000 3000000
theorem rule_ff808181971b8973019752d9bce93297 (fen : Nat) :
    fine_ff808181971b8973019752d9bce93297 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181971b8973019752d9bce93297 999999, fine_ff808181971b8973019752d9bce93297 1000000, fine_ff808181971b8973019752d9bce93297 3000000, fine_ff808181971b8973019752d9bce93297 3000001) =
    (false, true, true, false) := by decide

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文
第三十六条　县级以上人民代表大会财政经济委员会应当在收到本级决算草案之日起十日内进行初步审查，提出初步审查意见，并及时反馈本级人民政府财政部门研究处理。本级人民政府财政部门应当在收到初步审查意见七日内反馈处理情况。
前款规定的初步审查意见以及本级人民政府财政部门反馈的处理情况报告，应当印发本级人民代表大会常务委员会组成人员。
期限余量 · 「十日内」
-/
def left_ff808081774c72b30177659bd38b0f15 := remaining .day 10
theorem rule_ff808081774c72b30177659bd38b0f15 (used : Nat) :
    (∃ r : Int, left_ff808081774c72b30177659bd38b0f15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081774c72b30177659bd38b0f15 .day 9, left_ff808081774c72b30177659bd38b0f15 .day 10, left_ff808081774c72b30177659bd38b0f15 .day 11, left_ff808081774c72b30177659bd38b0f15 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
