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

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文
第二十八条　本条例自2026年2月1日起施行。
施行日 · 「本条例自2026年2月1日起施行。」
-/
def check_e2026add92f2_28 := reached 20260201
theorem rule_e2026add92f2_28 (d : Nat) (h : check_e2026add92f2_28 d) (later : Nat) (le : d ≤ later) :
    check_e2026add92f2_28 later := reached_later h le
example : ¬ check_e2026add92f2_28 20260131 ∧ check_e2026add92f2_28 20260201 := by
  unfold check_e2026add92f2_28 reached
  decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文
第五十五条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内按照法规备案要求将常务委员会发布的公告、法规文本及其说明的纸质文本和电子文本报送省人民代表大会常务委员会；地方性法规被修改的，应当同时报送新的法规文本。
日数余量 · 「十五日内」
-/
def check_2a8025cadf57_55 := remaining .day 15
theorem rule_2a8025cadf57_55 (used : Nat) :
    (∃ r : Int, check_2a8025cadf57_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2a8025cadf57_55 .day 14, check_2a8025cadf57_55 .day 15, check_2a8025cadf57_55 .day 16, check_2a8025cadf57_55 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文
第六十条　地方性法规解释草案表决稿由主任会议决定提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过后，由常务委员会发布公告予以公布，并在解释作出后的十五日内报送省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_2a8025cadf57_60 := remaining .day 15
theorem rule_2a8025cadf57_60 (used : Nat) :
    (∃ r : Int, check_2a8025cadf57_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2a8025cadf57_60 .day 14, check_2a8025cadf57_60 .day 15, check_2a8025cadf57_60 .day 16, check_2a8025cadf57_60 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第十四条　新设、改设的外置式防护栏（网）、遮阳（雨）篷、空调外机以及接水管等临街建筑物外立面的各类附属设施应当按照城市容貌标准要求统一规范设置。现有临街建筑物外立面的各类附属设施不符合城市容貌标准要求的，应当逐步改造。
临街建筑物的阳台和窗外，不得堆放、吊挂有碍市容的物品。临街建筑物的范围，由县（市、区）人民政府征求公众意见后确定，并向社会公布。
违反本条第二款规定，在县（市、区）人民政府规定的临街建筑物的阳台和窗外堆放、吊挂有碍市容的物品的，由市容环境卫生主管部门责令纠正违法行为、采取补救措施，并可处以警告或者五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_00aef399f7f7_14 := inBand 5000 20000
theorem rule_00aef399f7f7_14 (fen : Nat) :
    check_00aef399f7f7_14 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_00aef399f7f7_14 4999, check_00aef399f7f7_14 5000, check_00aef399f7f7_14 20000, check_00aef399f7f7_14 20001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第十五条　任何单位和个人都不得在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。
因建设等特殊需要，在街道两侧和公共场地临时堆放物料，搭建非永久性建筑物、构筑物或者其他设施的，必须征得市容环境卫生主管部门同意后，按照有关规定办理审批手续，并应当保持周围市容和环境卫生整洁。在建设或者活动结束后及时拆除临时设置的设施和清理产生的废弃物。
违反本条规定，未经批准，擅自在街道两侧和公共场地堆放物料，影响市容的，由市容环境卫生主管部门责令停止违法行为，限期清理或者采取其他补救措施，并可对个人处以二百元以上一千元以下罚款、对单位处以五百元以上五千元以下罚款。擅自搭建建筑物、构筑物或者其他设施，影响市容的，由市容环境卫生主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，并可处以二千元以上二万元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_00aef399f7f7_15 := inBand 20000 100000
theorem rule_00aef399f7f7_15 (fen : Nat) :
    check_00aef399f7f7_15 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_00aef399f7f7_15 19999, check_00aef399f7f7_15 20000, check_00aef399f7f7_15 100000, check_00aef399f7f7_15 100001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第十七条　任何单位和个人不得擅自占用城市道路、桥梁、人行天桥、地下通道等公共场所设摊经营、兜售物品。
违反本条规定，擅自占用城市道路、桥梁、人行天桥、地下通道等公共场所设摊经营、兜售物品，影响市容和环境卫生的，由市容环境卫生主管部门责令改正；拒不改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_00aef399f7f7_17 := inBand 5000 20000
theorem rule_00aef399f7f7_17 (fen : Nat) :
    check_00aef399f7f7_17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_00aef399f7f7_17 4999, check_00aef399f7f7_17 5000, check_00aef399f7f7_17 20000, check_00aef399f7f7_17 20001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第十八条　沿街和公共广场周围的店铺应当按照市容和环境卫生责任要求履行相应责任，不得违反市容和环境卫生、道路通行等规定进行店外经营。
县（市、区）人民政府市容环境卫生主管部门可以会同镇人民政府、街道办事处根据实际需要，经征求公众意见后确定并公布允许超出门窗、外墙进行店外经营、作业或者展示商品的区域范围、时段，并明确经营者的市容和环境卫生责任等管理要求。
违反本条规定，擅自超出门窗、外墙占用户外公共场地进行店外经营、作业或者展示商品，影响市容和环境卫生的，由市容环境卫生主管部门责令改正；拒不改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_00aef399f7f7_18 := inBand 20000 200000
theorem rule_00aef399f7f7_18 (fen : Nat) :
    check_00aef399f7f7_18 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_00aef399f7f7_18 19999, check_00aef399f7f7_18 20000, check_00aef399f7f7_18 200000, check_00aef399f7f7_18 200001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第十九条　县（市、区）人民政府应当按照有关技术规范和城市容貌标准要求，加强停车场、立体停车库等停车设施的规划和建设。
在不影响行人、车辆通行的情况下，公安机关交通管理部门或者县（市、区）人民政府确定的管理部门会同公安机关交通管理部门可以根据道路交通状况，在城市道路范围内施划、调整机动车停车泊位、非机动车停放点，并及时将机动车停车泊位、非机动车停放点的情况向社会公布。
鼓励支持机关团体、企事业单位在本单位的停车场所划定办事群众专用停车泊位，并向社会开放停车场所。
各类机动车和非机动车应当按照规定的泊车时间、区域和车辆类型等要求，规范、有序停放，不得影响交通、安全和市容。
任何单位和个人不得擅自在城市道路停车泊位设置地锁、地桩等障碍物。任何单位和个人不得擅自施划或者铲除城市道路停车泊位标线。
违反本条第五款规定，在城市道路停车泊位设置障碍物，妨碍他人停车的，由市容环境卫生主管部门责令限期改正；逾期不改正的，处以警告或者二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_00aef399f7f7_19 := inBand 20000 100000
theorem rule_00aef399f7f7_19 (fen : Nat) :
    check_00aef399f7f7_19 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_00aef399f7f7_19 19999, check_00aef399f7f7_19 20000, check_00aef399f7f7_19 100000, check_00aef399f7f7_19 100001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第二十二条　城市雕塑、街景艺术品和其他景观设施应当保持完好、整洁。出现污损、毁坏的，设置或者管理单位应当及时清洗、整修或者拆除。
违反本条规定，城市雕塑、街景艺术品和其他景观设施出现污损、毁坏，设置或者管理单位不按规定及时清洗、整修或者拆除，不符合城市容貌标准的，由市容环境卫生主管部门责令限期改正；逾期不改正的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_00aef399f7f7_22 := inBand 20000 200000
theorem rule_00aef399f7f7_22 (fen : Nat) :
    check_00aef399f7f7_22 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_00aef399f7f7_22 19999, check_00aef399f7f7_22 20000, check_00aef399f7f7_22 200000, check_00aef399f7f7_22 200001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第二十五条　禁止在城市建筑物、设施以及树木上涂写、刻画。
禁止擅自在城市建筑物、设施上张挂、张贴横额、标语等宣传品。因重大活动或者政治性、公益性活动等需要临时在城市建筑物、设施上张挂、张贴宣传品等，须经市容环境卫生主管部门或者其他有关部门批准，并应当按照批准的范围、地点、数量、规格、内容和期限张挂、张贴，保持整洁美观、字迹清晰，无破损、残缺，期满后及时拆除，恢复原状。
镇人民政府、街道办事处、村（居）民委员会和社区物业服务企业，应当在责任区域内合理设置公共信息栏，供单位和个人免费发布信息，并负责日常管理和保洁。
违反本条规定，在城市建筑物、设施以及树木上涂写、刻画的，或者擅自在城市建筑物、设施上张挂、张贴宣传品等的，由市容环境卫生主管部门责令纠正违法行为、采取补救措施，并可处以警告或者一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_00aef399f7f7_25 := inBand 10000 50000
theorem rule_00aef399f7f7_25 (fen : Nat) :
    check_00aef399f7f7_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_00aef399f7f7_25 9999, check_00aef399f7f7_25 10000, check_00aef399f7f7_25 50000, check_00aef399f7f7_25 50001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第二十九条　任何单位和个人不得损坏或者擅自拆除环境卫生设施及其附属设施。因建设需要必须拆除环境卫生设施的，建设单位必须事先提出拆迁方案，报市容环境卫生主管部门批准，并按批准的拆迁方案进行拆迁。
违反本条规定，损坏各类环境卫生设施及其附属设施的，由市容环境卫生主管部门责令恢复原状，并可处以修复费用或者重建价一倍以上三倍以下罚款。擅自拆除环境卫生设施的，由市容环境卫生主管部门责令停止违法行为、采取补救措施，并可处以原环境卫生设施造价一倍以上三倍以下罚款。未按批准的拆迁方案进行拆迁的，由市容环境卫生主管部门责令停止违法行为、采取补救措施，并可处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_00aef399f7f7_29 := inBand 50000 500000
theorem rule_00aef399f7f7_29 (fen : Nat) :
    check_00aef399f7f7_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_00aef399f7f7_29 49999, check_00aef399f7f7_29 50000, check_00aef399f7f7_29 500000, check_00aef399f7f7_29 500001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第三十二条　县（市、区）人民政府应当统筹建设粪便处理设施，集中对辖区产生的粪便进行无害化处理。
厕所粪便应当按照规定排入化粪池，再进入城市污水处理系统。
所有权人或者管理人应当定期维护、疏通、清掏化粪池，采取有效措施预防和消灭蚊蝇。化粪池堵塞、粪便及污水外溢时，所有权人或者管理人应当及时疏通、清除。
违反本条第三款规定，化粪池堵塞、粪便及污水外溢时，所有权人或者管理人未及时疏通、清除的，由市容环境卫生主管部门责令改正；拒不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_00aef399f7f7_32 := inBand 100000 500000
theorem rule_00aef399f7f7_32 (fen : Nat) :
    check_00aef399f7f7_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_00aef399f7f7_32 99999, check_00aef399f7f7_32 100000, check_00aef399f7f7_32 500000, check_00aef399f7f7_32 500001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第三十四条　在市区行驶的交通运输工具，应当保持外型完好、整洁。
从事经营性机动车辆清洗或者维修活动，应当保持经营场所和周围环境卫生整洁，采取措施防止污水、油污流溢和废弃物向外散落。禁止占用城市道路或者公共场地从事经营性机动车辆清洗或者维修业务。
违反本条第二款规定，从事经营性机动车辆清洗或者维修活动未采取措施导致污水、油污流溢或者废弃物向外散落，影响周围环境卫生的，由市容环境卫生主管部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款。占用城市道路或者公共场地从事经营性机动车辆清洗或者维修业务的，由市容环境卫生主管部门责令限期改正；逾期不改正的，对个人处以二百元以上五百元以下罚款，对单位处以五百元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_00aef399f7f7_34 := inBand 20000 50000
theorem rule_00aef399f7f7_34 (fen : Nat) :
    check_00aef399f7f7_34 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_00aef399f7f7_34 19999, check_00aef399f7f7_34 20000, check_00aef399f7f7_34 50000, check_00aef399f7f7_34 50001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第三十六条　收购废旧物品的经营者应当保持收购场所整洁，防止废旧物品向外散落，并采取围挡、遮盖等有效措施，不得影响周围环境卫生。
违反本条规定，收购废旧物品的经营者未采取有效措施导致废旧物品向外散落，影响周围环境卫生的，由市容环境卫生主管部门责令限期改正；逾期不改正的，处以五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_00aef399f7f7_36 := inBand 50000 200000
theorem rule_00aef399f7f7_36 (fen : Nat) :
    check_00aef399f7f7_36 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_00aef399f7f7_36 49999, check_00aef399f7f7_36 50000, check_00aef399f7f7_36 200000, check_00aef399f7f7_36 200001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第三十七条　禁止下列影响环境卫生的行为：
（一）在公共场所随地吐痰、便溺；
（二）在公共场所乱扔口香糖、瓜果皮核、纸屑、烟蒂、废电池以及各种食品包装物等废弃物；
（三）在城市市区室内公共场所、学校等以未成年人为主要活动人群的公共场所、各级各类医疗卫生机构的室内区域、公共交通工具、公共电梯等公共场所吸烟；
（四）乱倒垃圾、污水、粪便，乱扔动物尸体等废弃物；
（五）在露天场所和垃圾收集容器内焚烧树枝树叶、生活垃圾及其他废弃物；
（六）法律、法规规定的其他影响环境卫生的行为。
违反本条第一款第三项规定，在禁止吸烟的公共场所吸烟的，由卫生健康、教育、市场监督管理等部门按照职责分工责令改正，可以并处五十元罚款；拒不改正的，可处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_00aef399f7f7_37 := inBand 5000 20000
theorem rule_00aef399f7f7_37 (fen : Nat) :
    check_00aef399f7f7_37 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_00aef399f7f7_37 4999, check_00aef399f7f7_37 5000, check_00aef399f7f7_37 20000, check_00aef399f7f7_37 20001) =
    (false, true, true, false) := by decide

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文
第三十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_00aef399f7f7_39 := reached 20240301
theorem rule_00aef399f7f7_39 (d : Nat) (h : check_00aef399f7f7_39 d) (later : Nat) (le : d ≤ later) :
    check_00aef399f7f7_39 later := reached_later h le
example : ¬ check_00aef399f7f7_39 20240229 ∧ check_00aef399f7f7_39 20240301 := by
  unfold check_00aef399f7f7_39 reached
  decide

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文
第三十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_116f64bd05ae_34 := reached 20240501
theorem rule_116f64bd05ae_34 (d : Nat) (h : check_116f64bd05ae_34 d) (later : Nat) (le : d ≤ later) :
    check_116f64bd05ae_34 later := reached_later h le
example : ¬ check_116f64bd05ae_34 20240430 ∧ check_116f64bd05ae_34 20240501 := by
  unfold check_116f64bd05ae_34 reached
  decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文
第二十三条　城镇排水与污水处理规划范围内的城镇排水与污水处理设施建设项目以及需要与城镇公共排水与污水处理设施相连接的新建、改建、扩建建设工程竣工后，建设单位应当按照规定组织验收。验收合格的，建设单位应当在验收合格之日起十五日内将竣工报告以及相关资料报送县（市、区）城镇排水主管部门备案。
城镇排水与污水处理设施未经验收或者验收不合格的，不得投入使用；验收不合格的，建设单位应当组织返修或者重建。
日数余量 · 「十五日内」
-/
def check_a17d194bf51c_23 := remaining .day 15
theorem rule_a17d194bf51c_23 (used : Nat) :
    (∃ r : Int, check_a17d194bf51c_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a17d194bf51c_23 .day 14, check_a17d194bf51c_23 .day 15, check_a17d194bf51c_23 .day 16, check_a17d194bf51c_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文
第二十八条　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下统称排水户）向城镇公共排水设施排放污水的，应当依法向县（市、区）城镇排水主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）。
有下列情形之一的，由相关单位申请领取排水许可证，并对排水户的排水行为负责：
（一）通过居住区的自用排水设施向城镇公共排水设施排放污水的，由物业服务人统一申请领取；
（二）商业综合体等集中管理的建筑或者单位内有多个排水户的，由产权人、经营管理单位或者物业服务人统一申请领取；
（三）施工作业需要向城镇公共排水设施排水的，由建设单位申请领取。
任一情形 · 「有下列情形之一的，由相关单位申请领取排水许可证，并对排水户的排水行为负责：」
-/
def check_a17d194bf51c_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a17d194bf51c_28 (x1 x2 x3 : Bool) :
    check_a17d194bf51c_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a17d194bf51c_28, and_assoc]
example : (check_a17d194bf51c_28 false false false, check_a17d194bf51c_28 false false true, check_a17d194bf51c_28 true false false) =
    (false, true, true) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文
第五十一条　违反本条例第三十八条第二款规定，排水户因发生事故或者其他突发事件，排放的污水可能危及城镇公共排水与污水处理设施安全运行，没有立即暂停排放、未采取措施消除危害的，或者并未按规定及时向城镇排水主管部门等有关部门报告的，城镇排水主管部门可以处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_a17d194bf51c_51 := inBand 300000 3000000
theorem rule_a17d194bf51c_51 (fen : Nat) :
    check_a17d194bf51c_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_a17d194bf51c_51 299999, check_a17d194bf51c_51 300000, check_a17d194bf51c_51 3000000, check_a17d194bf51c_51 3000001) =
    (false, true, true, false) := by decide

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文
第五十二条　违反本条例第四十一条规定，从事危及城镇公共排水与污水处理设施安全的活动的，由城镇排水主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十五万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款。
罚款区间 · 「十五万元以上三十万元以下罚款」
-/
def check_a17d194bf51c_52 := inBand 15000000 30000000
theorem rule_a17d194bf51c_52 (fen : Nat) :
    check_a17d194bf51c_52 fen = true ↔ 15000000 ≤ fen ∧ fen - 15000000 ≤ 15000000 :=
  offset_iff 15000000 30000000 fen (by decide)
example : (check_a17d194bf51c_52 14999999, check_a17d194bf51c_52 15000000, check_a17d194bf51c_52 30000000, check_a17d194bf51c_52 30000001) =
    (false, true, true, false) := by decide

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文
第三十四条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_d797307f3cdf_34 := reached 20220701
theorem rule_d797307f3cdf_34 (d : Nat) (h : check_d797307f3cdf_34 d) (later : Nat) (le : d ≤ later) :
    check_d797307f3cdf_34 later := reached_later h le
example : ¬ check_d797307f3cdf_34 20220630 ∧ check_d797307f3cdf_34 20220701 := by
  unfold check_d797307f3cdf_34 reached
  decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第二十二条　禁止下列村庄建设行为：
（一）在村庄规划区内未依法取得乡村建设规划许可证进行建设的；
（二）擅自改变乡村建设规划许可证许可的用地面积、位置、规模等进行建设的；
（三）未经批准或者采取欺骗手段骗取批准，非法占用土地建住宅的；
（四）应当取得施工许可证的建设工程，在未取得施工许可证前擅自开工建设的；
（五）其他法律法规禁止的行为。
禁止行为 · 「禁止下列村庄建设行为：」
-/
def check_598401ebae92_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_598401ebae92_22 (x1 x2 x3 x4 x5 : Bool) :
    check_598401ebae92_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_598401ebae92_22, and_assoc]
example : (check_598401ebae92_22 false false false false false, check_598401ebae92_22 false false false false true, check_598401ebae92_22 true false false false false) =
    (false, true, true) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第三十五条　农村村民申请宅基地，有下列情形之一的，不予批准：
（一）不符合“一户一宅”要求的；
（二）不符合村庄规划的；
（三）所申请的宅基地存在权属争议未经依法确权的；
（四）原有住房被依法征收已得到住房安置的；
（五）占用农用地，未办理转用审批手续的；
（六）将原有住宅出卖、出租或赠与他人后再申请宅基地的；
（七）法律法规规定的其他情形。
任一情形 · 「农村村民申请宅基地，有下列情形之一的，不予批准：」
-/
def check_598401ebae92_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_598401ebae92_35 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_598401ebae92_35 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_598401ebae92_35, and_assoc]
example : (check_598401ebae92_35 false false false false false false false, check_598401ebae92_35 false false false false false false true, check_598401ebae92_35 true false false false false false false) =
    (false, true, true) := by decide

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文
第五十七条　本条例自2021年11月1日起施行。
施行日 · 「本条例自2021年11月1日起施行。」
-/
def check_598401ebae92_57 := reached 20211101
theorem rule_598401ebae92_57 (d : Nat) (h : check_598401ebae92_57 d) (later : Nat) (le : d ≤ later) :
    check_598401ebae92_57 later := reached_later h le
example : ¬ check_598401ebae92_57 20211031 ∧ check_598401ebae92_57 20211101 := by
  unfold check_598401ebae92_57 reached
  decide

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文
第三十一条　违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府生态环境主管部门依照《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律法规规定予以处罚：
（一）向环境直接排放未经处理的畜禽养殖污染物的；
（二）未依法取得排污许可证排放畜禽养殖污染物的；
（三）超过污染物排放标准或者超过重点污染物排放总量控制指标排放畜禽养殖污染物的；
（四）通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放畜禽养殖污染物的；
（五）未采取有效措施，导致畜禽养殖废弃物渗出、泄漏的；
（六）将畜禽养殖废弃物用作肥料，超出土地消纳能力，造成环境污染的。
任一情形 · 「违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府生态环境主管部门依照《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律法规规定予以处罚：」
-/
def check_212ff0d5ddb7_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_212ff0d5ddb7_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_212ff0d5ddb7_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_212ff0d5ddb7_31, and_assoc]
example : (check_212ff0d5ddb7_31 false false false false false false, check_212ff0d5ddb7_31 false false false false false true, check_212ff0d5ddb7_31 true false false false false false) =
    (false, true, true) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十一条　违反本条例第十九条规定，超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4f588c050059_31 := inBand 10000000 100000000
theorem rule_4f588c050059_31 (fen : Nat) :
    check_4f588c050059_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4f588c050059_31 9999999, check_4f588c050059_31 10000000, check_4f588c050059_31 100000000, check_4f588c050059_31 100000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十二条　违反本条例第二十条规定，产生粉尘等大气污染物的石材生产加工活动未按照规定采取集中收集处理等措施，严格控制粉尘和气态污染物的排放的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4f588c050059_32 := inBand 2000000 20000000
theorem rule_4f588c050059_32 (fen : Nat) :
    check_4f588c050059_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4f588c050059_32 1999999, check_4f588c050059_32 2000000, check_4f588c050059_32 20000000, check_4f588c050059_32 20000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十三条　违反本条例第二十一条规定，产生含挥发性有机物废气的石材生产加工活动，未在密闭空间或者设备中进行并安装、使用用于收集处理含挥发性有机物废气污染防治设施或者未采取减少废气排放措施的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_4f588c050059_33 := inBand 2000000 20000000
theorem rule_4f588c050059_33 (fen : Nat) :
    check_4f588c050059_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_4f588c050059_33 1999999, check_4f588c050059_33 2000000, check_4f588c050059_33 20000000, check_4f588c050059_33 20000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十四条　违反本条例第二十二条规定，运输石材废渣、灰浆等散装、流体物料的车辆，未采取密闭运输或者其他有效措施防止物料遗撒，或者未按照规定路线要求行驶的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_4f588c050059_34 := inBand 200000 2000000
theorem rule_4f588c050059_34 (fen : Nat) :
    check_4f588c050059_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4f588c050059_34 199999, check_4f588c050059_34 200000, check_4f588c050059_34 2000000, check_4f588c050059_34 2000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十六条　违反本条例第二十四条第一款规定，将危险废物提供或者委托给无危险废物经营许可证的单位或其他生产经营者处置的，由生态环境主管部门责令改正，没收违法所得，并处二十万元以上二百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第二十四条第二款规定，未经消除污染处理，将收集、贮存、运输、处置危险废物的场所、设施、设备和容器、包装物及其他物品转作他用的，由生态环境主管部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_4f588c050059_36 := inBand 20000000 200000000
theorem rule_4f588c050059_36 (fen : Nat) :
    check_4f588c050059_36 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_4f588c050059_36 19999999, check_4f588c050059_36 20000000, check_4f588c050059_36 200000000, check_4f588c050059_36 200000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十八条　违反本条例第二十六条规定，超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4f588c050059_38 := inBand 10000000 100000000
theorem rule_4f588c050059_38 (fen : Nat) :
    check_4f588c050059_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4f588c050059_38 9999999, check_4f588c050059_38 10000000, check_4f588c050059_38 100000000, check_4f588c050059_38 100000001) =
    (false, true, true, false) := by decide

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文
第三十九条　违反本条例第二十七条第二款规定，未按照规定进行预处理，向工业集聚区的污水集中处理设施排放不符合处理工艺要求的工业废水的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_4f588c050059_39 := inBand 10000000 100000000
theorem rule_4f588c050059_39 (fen : Nat) :
    check_4f588c050059_39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_4f588c050059_39 9999999, check_4f588c050059_39 10000000, check_4f588c050059_39 100000000, check_4f588c050059_39 100000001) =
    (false, true, true, false) := by decide

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文
第三十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_1f38f23d24cc_34 := reached 20260101
theorem rule_1f38f23d24cc_34 (d : Nat) (h : check_1f38f23d24cc_34 d) (later : Nat) (le : d ≤ later) :
    check_1f38f23d24cc_34 later := reached_later h le
example : ¬ check_1f38f23d24cc_34 20251231 ∧ check_1f38f23d24cc_34 20260101 := by
  unfold check_1f38f23d24cc_34 reached
  decide

end LocalLaw.Supplement
