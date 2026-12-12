import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文
第四十七条　地方性法规报经批准后，由常务委员会发布公告予以公布；附审查修改意见批准的，修改后由常务委员会发布公告予以公布。常务委员会法制工作机构应当在地方性法规批准后七个工作日内向省人民代表大会常务委员会备案。
地方性法规公布后，法规文本以及草案的说明、审议结果的报告等，应当及时在常务委员会公报、市人民代表大会网站全文刊载。法规文本应当自批准之日起十个工作日内在市人民政府网站、《齐齐哈尔日报》等媒体刊载。
地方性法规应当明确规定施行日期。施行日期与公布日期的间隔至少为三十日，但特殊情况除外。
期限余量 · 「自批准之日起十个工作日内」
-/
def left_ff808181968021090196a33f753b4890 := remaining .workday 10
theorem rule_ff808181968021090196a33f753b4890 (used : Nat) :
    (∃ r : Int, left_ff808181968021090196a33f753b4890 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181968021090196a33f753b4890 .workday 9, left_ff808181968021090196a33f753b4890 .workday 10, left_ff808181968021090196a33f753b4890 .workday 11, left_ff808181968021090196a33f753b4890 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文
第二十五条　常务委员会办事机构应当在常务委员会会议结束后五个工作日内，将整理后的审议意见交有关机关研究处理。有关机关应当将研究处理情况送交有关专门委员会或者常务委员会工作机构征求意见，并在四个月内向常务委员会会议提出研究处理情况报告。
常务委员会组成人员可以对审议意见处理情况进行满意度测评。对测评结果不满意的，退回重新处理。必要时，由常务委员会组织跟踪监督。
期限余量 · 「五个工作日内」
-/
def left_ff808181857bbb76018585199c701259 := remaining .workday 5
theorem rule_ff808181857bbb76018585199c701259 (used : Nat) :
    (∃ r : Int, left_ff808181857bbb76018585199c701259 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181857bbb76018585199c701259 .workday 4, left_ff808181857bbb76018585199c701259 .workday 5, left_ff808181857bbb76018585199c701259 .workday 6, left_ff808181857bbb76018585199c701259 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
原文
第十三条　业主委员会由业主大会会议选举产生，由五至十五人的单数组成。业主委员会成员应当由物业管理区域内的业主担任，每届任期一般不超过五年，可连选连任。
业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会成员中推选主任、副主任。
期限余量 · 「自选举产生之日起七日内」
-/
def left_ff80818190734f1d0190b9360c8f405e := remaining .day 7
theorem rule_ff80818190734f1d0190b9360c8f405e (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d0190b9360c8f405e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818190734f1d0190b9360c8f405e .day 6, left_ff80818190734f1d0190b9360c8f405e .day 7, left_ff80818190734f1d0190b9360c8f405e .day 8, left_ff80818190734f1d0190b9360c8f405e .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文
第十二条　废旧金属类再生资源回收经营者，还应当自取得营业执照后十五日内到所在地公安机关办理备案手续，备案事项发生变更的，自变更之日起十五日内书面告知公安机关。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff80818180e0a4410180f4acf8e12c02 := remaining .day 15
theorem rule_ff80818180e0a4410180f4acf8e12c02 (used : Nat) :
    (∃ r : Int, left_ff80818180e0a4410180f4acf8e12c02 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818180e0a4410180f4acf8e12c02 .day 14, left_ff80818180e0a4410180f4acf8e12c02 .day 15, left_ff80818180e0a4410180f4acf8e12c02 .day 16, left_ff80818180e0a4410180f4acf8e12c02 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文
第四十条　历史建筑的修缮竣工档案由保护责任人报送所在地住建部门备案。历史建筑的原始档案以及建筑修缮工程形成的文字、图纸、图片等档案资料，保护责任人应当自竣工之日起三十日内报送市城市建设档案馆。
期限余量 · 「自竣工之日起三十日内」
-/
def left_ff80818180e0a5d00180f4b182b22b60 := remaining .day 30
theorem rule_ff80818180e0a5d00180f4b182b22b60 (used : Nat) :
    (∃ r : Int, left_ff80818180e0a5d00180f4b182b22b60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818180e0a5d00180f4b182b22b60 .day 29, left_ff80818180e0a5d00180f4b182b22b60 .day 30, left_ff80818180e0a5d00180f4b182b22b60 .day 31, left_ff80818180e0a5d00180f4b182b22b60 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文
第十八条　城乡规划应当自批准后二十个工作日内向社会公布，国家规定不得公开的内容除外。
依法应当备案的城乡规划，应当自批准之日起二十个工作日内报法定机关备案。
期限余量 · 「自批准之日起二十个工作日内」
-/
def left_ff80818180e0a6130180f4b83ced2b9d := remaining .workday 20
theorem rule_ff80818180e0a6130180f4b83ced2b9d (used : Nat) :
    (∃ r : Int, left_ff80818180e0a6130180f4b83ced2b9d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff80818180e0a6130180f4b83ced2b9d .workday 19, left_ff80818180e0a6130180f4b83ced2b9d .workday 20, left_ff80818180e0a6130180f4b83ced2b9d .workday 21, left_ff80818180e0a6130180f4b83ced2b9d .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文
第三十六条　违反本条例第九条第二款规定，损毁、移动、拆除城市饮用水水源地地理界标、警示标志的，由城市供水行政主管部门责令改正，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8080817703add20177182e00b81b45 := inBand 100000 500000
theorem rule_ff8080817703add20177182e00b81b45 (fen : Nat) :
    fine_ff8080817703add20177182e00b81b45 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080817703add20177182e00b81b45 99999, fine_ff8080817703add20177182e00b81b45 100000, fine_ff8080817703add20177182e00b81b45 500000, fine_ff8080817703add20177182e00b81b45 500001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文
第二十二条　违反本规定第二十条，有下列情形之一的，由供热主管部门给予以下处罚：
1.  热网挂表供热单位未按照时限交费，影响供热质量和供热安全的，责令其限期整改；逾期未整改的，处以5千元以上1万元以下罚款；
2.  热电联产供热单位未履行合同约定，影响供热质量和供热安全的，处以3万元以上5万元以下罚款；
3.  热网挂表供热单位未按照供热标准科学运行，擅自调低或者关闭热网流量的，处以1万元以上3万元以下罚款；影响供热质量和热网系统安全运行的，依法吊销其《供热许可证》。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_2c90e5bb617a3f0f0161d019351a088c := inBand 1000000 3000000
theorem rule_2c90e5bb617a3f0f0161d019351a088c (fen : Nat) :
    fine_2c90e5bb617a3f0f0161d019351a088c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb617a3f0f0161d019351a088c 999999, fine_2c90e5bb617a3f0f0161d019351a088c 1000000, fine_2c90e5bb617a3f0f0161d019351a088c 3000000, fine_2c90e5bb617a3f0f0161d019351a088c 3000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文
第三十八条　违反本条例规定，有下列行为之一的，由建设行政主管部门按照下列规定处罚：
（一）未经验收或者验收不合格的城市道路擅自投入使用的，责令限期改正，给予警告，可以并处工程造价2%以下罚款。
（二）城市道路的各类管线附属设施，未按照规定时间补缺或者修复的，责令限期改正，并处管线养护维修责任单位1000元以上2000元以下罚款。
（三）城市道路养护、维修责任单位未按照本规定对城市道路进行养护、维修或者拒绝接受建设行政主管部门监督、检查的，责令限期改正，由其所在单位或者上级机关视其情节给予行政处分或者经济处罚。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def fine_4028abcc61277793016128123bef52ca := inBand 100000 200000
theorem rule_4028abcc61277793016128123bef52ca (fen : Nat) :
    fine_4028abcc61277793016128123bef52ca fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc61277793016128123bef52ca 99999, fine_4028abcc61277793016128123bef52ca 100000, fine_4028abcc61277793016128123bef52ca 200000, fine_4028abcc61277793016128123bef52ca 200001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文
第二十二条　违反本条例第十六条规定，在划定的区域外停放移动压力容器的，由燃气行政主管部门责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817e008c43017e33524932027a := inBand 1000000 5000000
theorem rule_ff8081817e008c43017e33524932027a (fen : Nat) :
    fine_ff8081817e008c43017e33524932027a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e008c43017e33524932027a 999999, fine_ff8081817e008c43017e33524932027a 1000000, fine_ff8081817e008c43017e33524932027a 5000000, fine_ff8081817e008c43017e33524932027a 5000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文
第三十五条　违反本条例第十七条第二款规定的，由市容环境卫生行政主管部门责令限期改正；逾期未改正的，处每车位二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081818364d9f60183d3f7adea37c9 := inBand 20000 50000
theorem rule_ff8081818364d9f60183d3f7adea37c9 (fen : Nat) :
    fine_ff8081818364d9f60183d3f7adea37c9 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818364d9f60183d3f7adea37c9 19999, fine_ff8081818364d9f60183d3f7adea37c9 20000, fine_ff8081818364d9f60183d3f7adea37c9 50000, fine_ff8081818364d9f60183d3f7adea37c9 50001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文
第二十四条　导游人员违反规定索要小费的，由旅游管理部门责令退还，处1000元以上10000元以下罚款；情节严重的，暂扣或者吊销导游证。导游人员欺骗、胁迫旅游者消费或者与经营者串通欺骗、胁迫旅游者消费的，由旅游管理部门责令改正，并处1000元以上30000元以下罚款；有违法所得的，没收违法所得；情节严重的，由省级旅游管理部门吊销导游证并予以公告；构成犯罪的，依法追究刑事责任。对委派该导游人员的旅行社视情节给予警告、处罚直至责令停业整改。
罚款区间 · 「1000元以上10000元以下罚款」
-/
def fine_ff8080816eb1afb8016eca6f36e83aa1 := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016eca6f36e83aa1 (fen : Nat) :
    fine_ff8080816eb1afb8016eca6f36e83aa1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eca6f36e83aa1 99999, fine_ff8080816eb1afb8016eca6f36e83aa1 100000, fine_ff8080816eb1afb8016eca6f36e83aa1 1000000, fine_ff8080816eb1afb8016eca6f36e83aa1 1000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文
第二十二条　非殡仪服务机构经营遗体运送业务的，由县级以上民政部门予以取缔，并处10000元以上20000元以下罚款。
罚款区间 · 「10000元以上20000元以下罚款」
-/
def fine_4028abcc6127779301612879308a368e := inBand 1000000 2000000
theorem rule_4028abcc6127779301612879308a368e (fen : Nat) :
    fine_4028abcc6127779301612879308a368e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc6127779301612879308a368e 999999, fine_4028abcc6127779301612879308a368e 1000000, fine_4028abcc6127779301612879308a368e 2000000, fine_4028abcc6127779301612879308a368e 2000001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文
第三十三条　违反本条例规定，由水行政主管部门按照下列规定予以处罚或者处理：
（一）违反本条例第十三条规定的，责令停止违法行为，限期采取补救措施，处二万元以上十万元以下罚款；情节严重的，吊销其取水许可证。
（二）违反本条例第十八条规定的，责令限期缴纳水资源费；逾期不缴纳的，从滞纳之日起按日加收滞纳部分千分之二的滞纳金，并处应缴或者补缴水资源费一倍以上五倍以下的罚款。
（三）违反本条例第三十一条第（一）项、第（二）项规定的，除责令补交水资源费外，并处二万元以上五万元以下罚款。
（四）违反本条例第三十一条第（三）项、第（四）项规定的，处一千元以上五千元以下罚款。
（五）违反本条例第三十一条第（五）项规定的，处二万元以上十万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818180e0a4410180f4a7b1382bf2 := inBand 100000 500000
theorem rule_ff80818180e0a4410180f4a7b1382bf2 (fen : Nat) :
    fine_ff80818180e0a4410180f4a7b1382bf2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818180e0a4410180f4a7b1382bf2 99999, fine_ff80818180e0a4410180f4a7b1382bf2 100000, fine_ff80818180e0a4410180f4a7b1382bf2 500000, fine_ff80818180e0a4410180f4a7b1382bf2 500001) =
    (false, true, true, false) := by decide

/- 《齐齐哈尔市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc
原文
第十二条　城市管理行政主管部门、乡镇人民政府治理违法建设，涉及下列专业事项，可以函询城乡规划行政主管部门：
（一）建设项目是否办理建设工程规划许可证、乡村建设规划许可证或者临时建设审批手续；
（二）违法建设是否可以采取改正措施消除对规划实施的影响；
（三）其他城乡规划相关专业事项。
城乡规划行政主管部门应当自收到函询文件之日起两个工作日内出具明确的规划核查意见；情况复杂的，五个工作日内出具。正在进行建设的，二十四小时内出具。
需要提供其他专业意见或者复制与违法建设有关资料的，有关部门和单位应当自收到违法建设治理机关函询文件之日起两个工作日内提供；情况复杂不能按时提供的，应当以书面形式说明理由、告知提供期限。
期限余量 · 「自收到函询文件之日起两个工作日内」
-/
def left_ff8081818cfd7b15018d0ac54f7626fc := remaining .workday 2
theorem rule_ff8081818cfd7b15018d0ac54f7626fc (used : Nat) :
    (∃ r : Int, left_ff8081818cfd7b15018d0ac54f7626fc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081818cfd7b15018d0ac54f7626fc .workday 1, left_ff8081818cfd7b15018d0ac54f7626fc .workday 2, left_ff8081818cfd7b15018d0ac54f7626fc .workday 3, left_ff8081818cfd7b15018d0ac54f7626fc .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文
第二十条　临街屠宰和存养犬类的，由限制养犬工作办公室没收其犬（肉），对责任人处以1000元以上2000元以下罚款。
罚款区间 · 「1000元以上2000元以下罚款」
-/
def fine_4028abcc612777930161281a14d05b08 := inBand 100000 200000
theorem rule_4028abcc612777930161281a14d05b08 (fen : Nat) :
    fine_4028abcc612777930161281a14d05b08 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc612777930161281a14d05b08 99999, fine_4028abcc612777930161281a14d05b08 100000, fine_4028abcc612777930161281a14d05b08 200000, fine_4028abcc612777930161281a14d05b08 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
