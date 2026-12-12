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

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文
第十二条　中小学校未依法履行校园餐管理职责，有下列情形之一的，市、县（市、区）教育、市场监管、卫生健康等行政部门应当督促其限期整改，情节严重的，追究相关责任：
（一）对校园膳食监督家长委员会、师生、家长的投诉举报，没有采取有效措施的；
（二）校园餐管理相关工作考核不合格、不达标的；
（三）阻碍校园膳食监督家长委员会行使监督权利的；
（四）无正当理由，拒不接受监督检查的；
（五）其他需要整改的情形。
任一情形 · 「中小学校未依法履行校园餐管理职责，有下列情形之一的，市、县（市、区）教育、市场监管、卫生健康等行政部门应当督促其限期整改，情节严重的，追究相关责任：」
-/
def check_c987b08b0e09_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c987b08b0e09_12 (x1 x2 x3 x4 x5 : Bool) :
    check_c987b08b0e09_12 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c987b08b0e09_12, and_assoc]
example : (check_c987b08b0e09_12 false false false false false, check_c987b08b0e09_12 false false false false true, check_c987b08b0e09_12 true false false false false) =
    (false, true, true) := by decide

/- 《湘潭市中小学校园餐管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63
原文
第十四条　本规定自2026年3月1日起施行。
施行日 · 「本规定自2026年3月1日起施行。」
-/
def check_c987b08b0e09_14 := reached 20260301
theorem rule_c987b08b0e09_14 (d : Nat) (h : check_c987b08b0e09_14 d) (later : Nat) (le : d ≤ later) :
    check_c987b08b0e09_14 later := reached_later h le
example : ¬ check_c987b08b0e09_14 20260228 ∧ check_c987b08b0e09_14 20260301 := by
  unfold check_c987b08b0e09_14 reached
  decide

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文
第四十五条　市人民代表大会及其常务委员会制定的地方性法规，应当自表决通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，常务委员会或者主任会议可以根据省人民代表大会常务委员会的审议意见，对地方性法规个别条文进行修改。
日数余量 · 「自表决通过之日起十五日内」
-/
def check_465b776b4f52_45 := remaining .day 15
theorem rule_465b776b4f52_45 (used : Nat) :
    (∃ r : Int, check_465b776b4f52_45 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_465b776b4f52_45 .day 14, check_465b776b4f52_45 .day 15, check_465b776b4f52_45 .day 16, check_465b776b4f52_45 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文
第九条　本规定自2024年12月1日起施行。
施行日 · 「本规定自2024年12月1日起施行。」
-/
def check_a38f84906b29_9 := reached 20241201
theorem rule_a38f84906b29_9 (d : Nat) (h : check_a38f84906b29_9 d) (later : Nat) (le : d ≤ later) :
    check_a38f84906b29_9 later := reached_later h le
example : ¬ check_a38f84906b29_9 20241130 ∧ check_a38f84906b29_9 20241201 := by
  unfold check_a38f84906b29_9 reached
  decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文
第四十条　违反本条例规定，有下列行为之一的，由市、县(市、区)城市管理行政主管部门或者住房和城乡建设行政主管部门按照各自职责，责令停止违法行为、限期恢复原状或者采取其他补救措施;有违法所得的没收违法所得;造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款;造成损失的，依法承担赔偿责任：
(一)违反本条例第二十七条规定，未经批准在历史文化街区核心保护范围内擅自拆除历史建筑以外的建(构)筑物的;
(二)违反本条例第三十二条第二款规定，未经批准对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的。
有关单位或者个人经批准进行上述建设活动，但是对历史建筑和历史文化街区构成破坏性影响的，依照本条第一款规定予以处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_082a4fa46c50_40 := inBand 5000000 10000000
theorem rule_082a4fa46c50_40 (fen : Nat) :
    check_082a4fa46c50_40 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_082a4fa46c50_40 4999999, check_082a4fa46c50_40 5000000, check_082a4fa46c50_40 10000000, check_082a4fa46c50_40 10000001) =
    (false, true, true, false) := by decide

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文
第四十一条　违反本条例第三十三条第一款规定，损坏或者擅自迁移、拆除历史建筑的，由市、县(市、区)城市管理行政主管部门或者住房和城乡建设行政主管部门按照各自职责，责令停止违法行为、限期恢复原状或者采取其他补救措施;有违法所得的没收违法所得;造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款;造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_082a4fa46c50_41 := inBand 20000000 50000000
theorem rule_082a4fa46c50_41 (fen : Nat) :
    check_082a4fa46c50_41 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_082a4fa46c50_41 19999999, check_082a4fa46c50_41 20000000, check_082a4fa46c50_41 50000000, check_082a4fa46c50_41 50000001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第二条　市、县（市、区）人民政府有关部门在各自职责范围内对大气污染防治实施监督管理。大气污染防治工作中，存在职责界限不清的，由生态环境主管部门提请市人民政府确定，市人民政府应当在收到提请后三十日内予以明确。
生态环境主管部门应当会同有关部门建立大气污染防治信息共享和联合执法机制。
日数余量 · 「三十日内」
-/
def check_96b90c11fa17_2 := remaining .day 30
theorem rule_96b90c11fa17_2 (used : Nat) :
    (∃ r : Int, check_96b90c11fa17_2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_96b90c11fa17_2 .day 29, check_96b90c11fa17_2 .day 30, check_96b90c11fa17_2 .day 31, check_96b90c11fa17_2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第七条　禁止在人口集中地区对树木、花草喷洒剧毒、高毒农药。
禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶、枯草等产生烟尘污染的物质。
禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及电子废弃物等其他产生有毒有害烟尘和恶臭气体的物质。熔融、加热沥青时，应当使用具有净化设施的熔化炉，不得使用敞口设备。
违反本条第一款规定的，由城市管理和综合执法主管部门责令限期改正，并可以处五百元以上二千元以下的罚款。违反本条第二款规定的，在城市建成区内由城市管理和综合执法主管部门责令限期改正，在城市建成区外由乡镇人民政府责令限期改正，并可以处五百元以上二千元以下的罚款。违反本条第三款规定的，由城市管理和综合执法主管部门责令改正，对单位处一万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_96b90c11fa17_7 := inBand 1000000 10000000
theorem rule_96b90c11fa17_7 (fen : Nat) :
    check_96b90c11fa17_7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_96b90c11fa17_7 999999, check_96b90c11fa17_7 1000000, check_96b90c11fa17_7 10000000, check_96b90c11fa17_7 10000001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第八条　自然资源和规划主管部门应当在规划审查中落实涉及餐饮业油烟污染防治相关管控要求，对新建、改建、扩建具有餐饮服务功能的商业楼、商住综合楼要求建设单位配套设立专用烟道。住房和城乡建设主管部门应当对商业楼、商住综合楼规划配套设立专用烟道的情况纳入施工图审查和竣工验收实施监督，并会同相关部门对未配套设立专用烟道的商业楼、商住综合楼内产生油烟、异味、废气的已建餐饮业经营项目加装专用烟道制定具体规范，将设立有专用烟道的商业楼、商住综合楼点位信息向社会公布。
房地产开发企业在预售、销售住宅楼和未配套设立专用烟道的商业楼、商住综合楼以及商住综合楼内与居住层相邻的商业楼层时，应当书面告知买受人不得用于开设产生油烟、异味、废气的餐饮业经营项目。物业服务人对物业服务区域内违反本法规定的新建、改建、扩建产生油烟的餐饮服务项目的行为应当采取合理措施制止，及时向城市管理和综合执法等主管部门报告并协助处理。
违反前款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理和综合执法主管部门责令限期改正；拒不改正的，责令关闭，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_96b90c11fa17_8 := inBand 1000000 10000000
theorem rule_96b90c11fa17_8 (fen : Nat) :
    check_96b90c11fa17_8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_96b90c11fa17_8 999999, check_96b90c11fa17_8 1000000, check_96b90c11fa17_8 10000000, check_96b90c11fa17_8 10000001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第九条　排放油烟的餐饮业经营者应当安装并及时清洗、维护、正常使用油烟净化设施。
违反前款规定，排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由城市管理和综合执法主管部门责令限期改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。
城市建成区内餐饮服务业油烟无组织排放的，按照国家标准视同超标排放。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_96b90c11fa17_9 := inBand 500000 5000000
theorem rule_96b90c11fa17_9 (fen : Nat) :
    check_96b90c11fa17_9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_96b90c11fa17_9 499999, check_96b90c11fa17_9 500000, check_96b90c11fa17_9 5000000, check_96b90c11fa17_9 5000001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第十条　从事建设工程施工、土石方作业、建（构）筑物拆除等活动的建设施工单位，应当采取下列控制扬尘污染措施。
（一）施工工地应当按照标准设置硬质围挡，或者采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施；
（二）建筑土方、工程渣土、建筑垃圾应当及时清运，或者采用密闭式防尘网遮盖；
（三）对施工现场的主要道路及材料加工区地面应当进行硬化处理；
（四）建设单位应当对暂时不能开工的建设用地的裸露地面进行覆盖，或者对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖。
工程建设单位应当督促施工单位落实扬尘污染防治措施。工程建设单位自行组织施工的，承担与施工单位同等的扬尘污染防治责任。
违反本条第一款规定的，由城市管理和综合执法、生态环境、水利、交通运输等主管部门按照职责分工责令限期改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
有前款情形，受到罚款处罚，被责令限期改正，拒不改正的，依法作出处罚决定的行政机关可以自责令限期改正之日的次日起，按照原处罚数额按日连续处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_96b90c11fa17_10 := inBand 1000000 10000000
theorem rule_96b90c11fa17_10 (fen : Nat) :
    check_96b90c11fa17_10 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_96b90c11fa17_10 999999, check_96b90c11fa17_10 1000000, check_96b90c11fa17_10 10000000, check_96b90c11fa17_10 10000001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第十一条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当采取密闭运输或者其他措施防止物料遗撒。
违反前款规定的，由城市管理和综合执法、交通运输主管部门按照职责分工责令限期改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_96b90c11fa17_11 := inBand 200000 2000000
theorem rule_96b90c11fa17_11 (fen : Nat) :
    check_96b90c11fa17_11 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_96b90c11fa17_11 199999, check_96b90c11fa17_11 200000, check_96b90c11fa17_11 2000000, check_96b90c11fa17_11 2000001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第十二条　在本市注册登记或者本行政区外转入登记的机动车，应当符合机动车大气污染物排放标准。
驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处警告或者二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_96b90c11fa17_12 := inBand 2000 20000
theorem rule_96b90c11fa17_12 (fen : Nat) :
    check_96b90c11fa17_12 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_96b90c11fa17_12 1999, check_96b90c11fa17_12 2000, check_96b90c11fa17_12 20000, check_96b90c11fa17_12 20001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第十三条　对本市注册登记或者转入的重型柴油货车和非道路移动机械应当按照规定安装远程排放管理车载终端，并与生态环境主管部门联网。
任何单位和个人不得擅自干扰远程排放管理车载终端的功能或者删除、修改远程排放管理车载终端中存储、处理、传输的数据。
机动车所有者或者使用者应当保持排放污染控制装置正常使用，不得拆除、闲置或者擅自更改。
机动车所有者或者使用者在车载排放诊断系统报警后，应当及时对机动车进行维修，确保车辆达到排放标准。
违反本条第一款、第二款、第三款规定的，由生态环境主管部门责令限期改正；拒不改正的，处每辆车五百元以上二千元以下罚款。违反本条第四款规定驾车上路行驶的，由生态环境主管部门责令限期改正；拒不改正的，处一百元罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_96b90c11fa17_13 := inBand 50000 200000
theorem rule_96b90c11fa17_13 (fen : Nat) :
    check_96b90c11fa17_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_96b90c11fa17_13 49999, check_96b90c11fa17_13 50000, check_96b90c11fa17_13 200000, check_96b90c11fa17_13 200001) =
    (false, true, true, false) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第十四条　在本市行政区域内使用的非道路移动机械，所有人应当自购置之日起三十个工作日内向生态环境主管部门进行基本信息、污染控制技术信息、排放检验信息等信息编码登记，并按规定悬挂环保号牌。
使用非道路移动机械，禁止超过标准向大气排放污染物或者排放明显可见的黑烟。
市、县（市、区）人民政府可以根据大气环境质量状况，按照重大行政决策程序划定并公布禁止使用高排放非道路移动机械的区域，并且应当设置不少于三十日的过渡期。
违反本条第一款规定，未按照规定进行编码登记和悬挂环保号牌的，由生态环境主管部门责令限期改正；拒不改正的，处每辆二百元罚款。违反本条第二款规定，使用非道路移动机械超过标准向大气排放污染物或者排放明显可见的黑烟的，由生态环境主管部门责令改正，处每辆五千元罚款。违反本条第三款规定，在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，处每辆五千元罚款。
工作日数余量 · 「自购置之日起三十个工作日内」
-/
def check_96b90c11fa17_14 := remaining .workday 30
theorem rule_96b90c11fa17_14 (used : Nat) :
    (∃ r : Int, check_96b90c11fa17_14 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_96b90c11fa17_14 .workday 29, check_96b90c11fa17_14 .workday 30, check_96b90c11fa17_14 .workday 31, check_96b90c11fa17_14 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文
第十六条　本规定自2026年9月1日起施行。
施行日 · 「本规定自2026年9月1日起施行。」
-/
def check_96b90c11fa17_16 := reached 20260901
theorem rule_96b90c11fa17_16 (d : Nat) (h : check_96b90c11fa17_16 d) (later : Nat) (le : d ≤ later) :
    check_96b90c11fa17_16 later := reached_later h le
example : ¬ check_96b90c11fa17_16 20260831 ∧ check_96b90c11fa17_16 20260901 := by
  unfold check_96b90c11fa17_16 reached
  decide

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文
第十七条　禁止在韶山风景名胜区及外围保护区进行下列行为：
（一）擅自举办有关毛泽东主席的展览、演出活动；
（二）追逐、纠缠、拦截游客或者游客驾驶的车辆，推销商品或者介绍消费服务；
（三）驾驶车辆强行冲闯交通卡口；
（四）私自拦路收费或者擅自收取停车费；
（五）车辆未按规定停放在停车场或者停车泊位内；
（六）车辆从事非法运营活动；
（七）利用点香烛、烧纸钱及其他方式宣扬封建迷信骗取财物；
（八）燃放烟花爆竹和带有明火的空中漂移物；
（九）搭棚治丧、抬棺游行、放铳、使用扩音设备、抛洒冥币纸钱等行为；
（十）开荒、修坟立碑等破坏景观、植被、地形地貌活动。
禁止行为 · 「禁止在韶山风景名胜区及外围保护区进行下列行为：」
-/
def check_56c02e8356cb_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_56c02e8356cb_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_56c02e8356cb_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_56c02e8356cb_17, and_assoc]
example : (check_56c02e8356cb_17 false false false false false false false false false false, check_56c02e8356cb_17 false false false false false false false false false true, check_56c02e8356cb_17 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文
第二十条　违反本办法第十七条第一项规定，擅自举办有关毛泽东主席的展览、演出活动的，按照《中华人民共和国英雄烈士保护法》进行处罚。
违反本办法第十七条第二项规定，追逐游客兜售纪念品、农产品的，由韶山风景名胜区管理机构责令停止违法行为，没收违法所得，并处一百元以上五百元以下的罚款；情节严重的，处五百元以上一千元以下的罚款。追逐、纠缠、拦截游客或者游客车辆，推销商品或者介绍消费服务的，由韶山风景名胜区管理机构责令停止违法行为，没收违法所得，并处三千元以上五千元以下的罚款；情节严重的，处五千元以上一万元以下的罚款。
违反本办法第十七条第三项规定，驾驶车辆强行冲闯交通卡口的，由韶山风景名胜区管理机构责令改正，并处两百元以上五百元以下的罚款；情节严重的，处五百元以上一千元以下的罚款。
违反本办法第十七条第四项规定，私自拦路收费或者擅自收取停车费的，由韶山风景名胜区管理机构责令改正，并处五百元以上二千元以下的罚款；情节严重的，处两千元以上五千元以下的罚款。
违反本办法第十七条第五项规定，车辆未按规定停放在停车场或者停车泊位内的，由韶山风景名胜区管理机构责令改正，并处五十元以上二百元以下的罚款。
违反本办法第十七条第六项规定,车辆从事非法运营活动的，由韶山风景名胜区管理机构责令改正，并处五百元以上一千元以下的罚款；情节严重的，处一千元以上三千元以下的罚款。驾驶小型汽车、中巴车等车辆从事非法运营的，按照《中华人民共和国道路运输条例》进行处罚。
违反本办法第十七条第七项规定，利用点香烛、烧纸钱及其他方式宣扬封建迷信骗取财物的，由韶山风景名胜区管理机构责令停止违法行为，并处三千元以上一万元以下的罚款；情节严重的，处一万元以上二万元以下的罚款。
违反本办法第十七条第八项规定，燃放烟花爆竹和带有明火的空中漂移物的，由韶山风景名胜区管理机构责令改正，拒不改正的，处一千元以上五千元以下的罚款；情节严重的，处五千元以上一万元以下的罚款。
违反本办法第十七条第九项规定，有搭棚治丧、抬棺游行、放铳、使用扩音设备、抛洒冥币纸钱等行为的，由韶山风景名胜区管理机构责令改正，拒不改正的，处五百元以上一千元以下的罚款。
违反本办法第十七条第十项规定，有开荒、修坟立碑等破坏景观、植被、地形地貌行为的，由韶山风景名胜区管理机构责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处一千元以上五千元以下的罚款；拒不改正或者期满未恢复原状以及未采取其他补救措施的，处五千元以上一万元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_56c02e8356cb_20 := inBand 10000 50000
theorem rule_56c02e8356cb_20 (fen : Nat) :
    check_56c02e8356cb_20 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_56c02e8356cb_20 9999, check_56c02e8356cb_20 10000, check_56c02e8356cb_20 50000, check_56c02e8356cb_20 50001) =
    (false, true, true, false) := by decide

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文
第二十一条　违反本办法规定，有下列情形之一的，对主要责任人和直接责任人给予处分，构成犯罪的，依法追究刑事责任：
（一）委托不具有相应资质等级的单位编制韶山风景名胜区规划的；
（二）违反规定作出行政许可决定的；
（三）未按规定履行韶山风景名胜区保护和管理职责的；
（四）发现违法行为或者接到举报线索未依法立案查处的；
（五）有其他徇私舞弊、滥用职权、玩忽职守行为的。
任一情形 · 「违反本办法规定，有下列情形之一的，对主要责任人和直接责任人给予处分，构成犯罪的，依法追究刑事责任：」
-/
def check_56c02e8356cb_21 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_56c02e8356cb_21 (x1 x2 x3 x4 x5 : Bool) :
    check_56c02e8356cb_21 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_56c02e8356cb_21, and_assoc]
example : (check_56c02e8356cb_21 false false false false false, check_56c02e8356cb_21 false false false false true, check_56c02e8356cb_21 true false false false false) =
    (false, true, true) := by decide

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文
第二十三条　本办法自2021年12月1日起施行。
施行日 · 「本办法自2021年12月1日起施行。」
-/
def check_56c02e8356cb_23 := reached 20211201
theorem rule_56c02e8356cb_23 (d : Nat) (h : check_56c02e8356cb_23 d) (later : Nat) (le : d ≤ later) :
    check_56c02e8356cb_23 later := reached_later h le
example : ¬ check_56c02e8356cb_23 20211130 ∧ check_56c02e8356cb_23 20211201 := by
  unfold check_56c02e8356cb_23 reached
  decide

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文
第二十条　本规定自2025年10月29日起施行。
施行日 · 「本规定自2025年10月29日起施行。」
-/
def check_1dd55f92e894_20 := reached 20251029
theorem rule_1dd55f92e894_20 (d : Nat) (h : check_1dd55f92e894_20 d) (later : Nat) (le : d ≤ later) :
    check_1dd55f92e894_20 later := reached_later h le
example : ¬ check_1dd55f92e894_20 20251028 ∧ check_1dd55f92e894_20 20251029 := by
  unfold check_1dd55f92e894_20 reached
  decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第五条　在停车设施不能满足停车需求的区域，可以设置道路临时停车泊位。公安机关交通管理部门应当会同城市管理、自然资源和规划、住房和城乡建设、交通运输等部门，科学编制道路临时停车泊位设置方案。
在不妨碍行人、车辆通行和不挤占盲道等无障碍设施的情况下，公安机关交通管理部门按照设置方案在城市行车道范围内施划道路临时停车泊位；城市管理部门按照设置方案在人行道施划道路临时停车泊位。
道路临时停车泊位应当符合区域道路停车总量控制要求。公安机关交通管理部门、城市管理部门应当定期对道路临时停车泊位进行评估，并依据评估结果对道路临时停车泊位的设置进行调整。周边停车设施能够满足停车需求的，应当减少并逐步撤除道路临时停车泊位，保障城市道路的通行功能。
违反本条规定，擅自设置、撤除道路临时停车泊位或者在道路临时停车泊位设置地桩、地锁等障碍的，由公安机关交通管理部门、城市管理部门按照职责权限，责令限期改正；逾期未改正的，对单位可以处五百元以上二千元以下罚款；对个人可以处二百元以上一千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_64764830dd78_5 := inBand 50000 200000
theorem rule_64764830dd78_5 (fen : Nat) :
    check_64764830dd78_5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_64764830dd78_5 49999, check_64764830dd78_5 50000, check_64764830dd78_5 200000, check_64764830dd78_5 200001) =
    (false, true, true, false) := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第七条　开展停车服务并收取费用的停车设施所有人或者管理人应当在停车设施开放二十日前向城市管理部门报送停车设施的名称、位置、所有人或者管理人名称、泊位数量、收费时段和标准及营业执照等信息资料，城市管理部门应当在十个工作日内将收到的信息录入智慧停车管理信息平台，并将停车设施信息与公安机关交通管理部门信息共享。
工作日数余量 · 「十个工作日内」
-/
def check_64764830dd78_7 := remaining .workday 10
theorem rule_64764830dd78_7 (used : Nat) :
    (∃ r : Int, check_64764830dd78_7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_64764830dd78_7 .workday 9, check_64764830dd78_7 .workday 10, check_64764830dd78_7 .workday 11, check_64764830dd78_7 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第九条　开展停车服务并收取费用的停车设施所有人或者管理人应当遵守下列规定：
（一）在出入口或者显著位置标明停车场名称、收费依据、收费标准、准停车型、监督投诉电话等内容；
（二）配备专职管理人员进行现场管理，并制定和公布车辆停放、安全保卫等管理制度；
（三）配置照明、消防、监控等设施，确保正常使用，规范设置停车标识、标线，并保持标识、标线清晰完整；
（四）妥善保管车辆进出信息，信息保存期不得少于六个月；
（五）及时清点场内车辆，发现可疑车辆及时向公安机关报告；
（六）按照公示标准收费；
（七）法律法规关于停车设施管理的其他规定。
违反前款第三项至第五项规定的，由城市管理部门责令限期改正；逾期未改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_64764830dd78_9 := inBand 50000 100000
theorem rule_64764830dd78_9 (fen : Nat) :
    check_64764830dd78_9 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_64764830dd78_9 49999, check_64764830dd78_9 50000, check_64764830dd78_9 100000, check_64764830dd78_9 100001) =
    (false, true, true, false) := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第十三条　建设单位将住宅小区停车泊位出售的，应当优先满足业主需要；住宅小区业主单独转让停车泊位应当在同等条件下优先转让给本小区其他业主。
业主要求承租尚未出售的停车泊位的，建设单位不得以只售不租为由拒绝出租或者拒绝按月、按年等租期形式出租，建设单位不得向个别业主定向出售明显超出配建比例和合理需求数量的车位。
违反前款规定，建设单位对住宅小区规划配置的车位以只售不租为由拒绝出租或者拒绝按月、按年等租期形式出租的，由城市管理部门责令限期改正，逾期未改正的，按照拒绝出租的车位处每车位一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_64764830dd78_13 := inBand 1000000 3000000
theorem rule_64764830dd78_13 (fen : Nat) :
    check_64764830dd78_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_64764830dd78_13 999999, check_64764830dd78_13 1000000, check_64764830dd78_13 3000000, check_64764830dd78_13 3000001) =
    (false, true, true, false) := by decide

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文
第十五条　本规定自2024年10月1日起施行。
施行日 · 「本规定自2024年10月1日起施行。」
-/
def check_64764830dd78_15 := reached 20241001
theorem rule_64764830dd78_15 (d : Nat) (h : check_64764830dd78_15 d) (later : Nat) (le : d ≤ later) :
    check_64764830dd78_15 later := reached_later h le
example : ¬ check_64764830dd78_15 20240930 ∧ check_64764830dd78_15 20241001 := by
  unfold check_64764830dd78_15 reached
  decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第十九条　在村庄规划确定的建设用地范围内进行乡（镇）企业、村庄公共设施、公益事业和其他工程建设的，建设单位或者个人应当持村民委员会出具的书面意见、建设项目批准（核准）文件、建设工程设计方案或者简要设计说明、农用地转用证明等材料，向乡（镇）人民政府提出书面申请，乡（镇）人民政府应当自受理申请之日起十个工作日内提出审查意见，报县（市、区）人民政府自然资源主管部门核发乡村建设规划许可证。对符合条件的，应当在二十个工作日内核发。对不符合条件的，应当依法作出不予许可的书面决定，并说明理由。
乡村建设规划许可证应当载明建设项目位置、建设范围、建设规模和主要功能等内容。建设单位或者个人在取得乡村建设规划许可证后，应当在一年内办理用地审批手续和施工许可手续，到期未取得用地审批手续的，可依法申请办理延期手续。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_ff5879871bbb_19 := remaining .workday 10
theorem rule_ff5879871bbb_19 (used : Nat) :
    (∃ r : Int, check_ff5879871bbb_19 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_ff5879871bbb_19 .workday 9, check_ff5879871bbb_19 .workday 10, check_ff5879871bbb_19 .workday 11, check_ff5879871bbb_19 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第二十条　村民建设住宅的，应当向乡（镇）人民政府提出申请，并提供建房申请书、身份证明、农村宅基地使用承诺书、农村宅基地和建房（规划许可）申请表、房屋设计图等材料。
乡（镇）人民政府应当自受理申请之日起五个工作日内，组织有关单位和人员进行现场核查。经核查符合批准条件的，乡（镇）人民政府依法予以办理规划许可、用地审批手续。
乡（镇）人民政府应当在建房申请人办理完毕规划许可和用地审批手续次日起五个工作日内，会同村民委员会到建房现场免费进行定位放线。定位放线后，村民住宅建设方可开工。
住宅建设竣工后，村民应当向乡(镇)人民政府申请办理规划核实，经核实符合乡村建设规划许可的内容，方能组织竣工验收。
工作日数余量 · 「自受理申请之日起五个工作日内」
-/
def check_ff5879871bbb_20 := remaining .workday 5
theorem rule_ff5879871bbb_20 (used : Nat) :
    (∃ r : Int, check_ff5879871bbb_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_ff5879871bbb_20 .workday 4, check_ff5879871bbb_20 .workday 5, check_ff5879871bbb_20 .workday 6, check_ff5879871bbb_20 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第二十三条　禁止下列村庄建设行为：
（一）以虚假资料取得乡村建设规划许可证进行建设的；
（二）未取得乡村建设规划许可证或者未按乡村建设规划许可证的规定进行建设的；
（三）其他法律、法规中涉及村庄建设禁止的行为。
禁止行为 · 「禁止下列村庄建设行为：」
-/
def check_ff5879871bbb_23 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ff5879871bbb_23 (x1 x2 x3 : Bool) :
    check_ff5879871bbb_23 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ff5879871bbb_23, and_assoc]
example : (check_ff5879871bbb_23 false false false, check_ff5879871bbb_23 false false true, check_ff5879871bbb_23 true false false) =
    (false, true, true) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第二十七条　属于本集体经济组织成员的村民具有下列情形之一的，可以申请宅基地：
（一）因发生或者防御自然灾害，需要搬迁的；
（二）与本集体经济组织签订退回原有宅基地协议，申请新建住宅的；
（三）因原住宅使用的土地被征收、征用且无安置或者补偿的；
（四）已依法登记结婚或者本户中有两名以上已达法定婚龄的未婚子女需要分户，原有宅基地不能安置的；
（五）外来人口落户成为本集体经济组织成员，在本集体内没有宅基地的；
（六）法律、法规规定的其他情形。
任一情形 · 「属于本集体经济组织成员的村民具有下列情形之一的，可以申请宅基地：」
-/
def check_ff5879871bbb_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ff5879871bbb_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ff5879871bbb_27 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ff5879871bbb_27, and_assoc]
example : (check_ff5879871bbb_27 false false false false false false, check_ff5879871bbb_27 false false false false false true, check_ff5879871bbb_27 true false false false false false) =
    (false, true, true) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第二十八条　属于本集体经济组织成员的村民申请宅基地，有下列情形之一的，不予批准：
（一）不符合乡（镇）土地利用总体规划或者村庄规划的；
（二）原有宅基地的面积已经达到或者超过湖南省规定标准的；
（三）拒绝与本集体经济组织签订退出原有宅基地和承诺拆除其地上建筑物的协议的；
（四）所申请的宅基地存在权属争议的；
（五）原有住宅被依法征收已得到住宅安置或者补偿的；
（六）申请人将原有宅基地或者住宅出卖、出租、赠予或者改为经营场所等非生活居住用途后，再次申请宅基地的；
（七）法律、法规规定的其他情形。
任一情形 · 「属于本集体经济组织成员的村民申请宅基地，有下列情形之一的，不予批准：」
-/
def check_ff5879871bbb_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_ff5879871bbb_28 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_ff5879871bbb_28 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_ff5879871bbb_28, and_assoc]
example : (check_ff5879871bbb_28 false false false false false false false, check_ff5879871bbb_28 false false false false false false true, check_ff5879871bbb_28 true false false false false false false) =
    (false, true, true) := by decide

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文
第三十五条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_ff5879871bbb_35 := reached 20210101
theorem rule_ff5879871bbb_35 (d : Nat) (h : check_ff5879871bbb_35 d) (later : Nat) (le : d ≤ later) :
    check_ff5879871bbb_35 later := reached_later h le
example : ¬ check_ff5879871bbb_35 20201231 ∧ check_ff5879871bbb_35 20210101 := by
  unfold check_ff5879871bbb_35 reached
  decide

/- 《湘潭市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75
原文
第九条　除依法取得许可的烟花爆竹批发企业、零售经营者外，任何单位和个人不得以经营为目的储存烟花爆竹。
前款所称“以经营为目的”的认定，可结合储存数量、场所性质、相关交易记录等综合判断，具体标准由市应急管理部门会同市公安部门制定。
烟花爆竹零售经营者应当在其经营许可范围内储存烟花爆竹，并遵守相关安全管理规定。
违反本条第一款规定，非法储存烟花爆竹的，由应急管理部门责令改正，没收非法储存的烟花爆竹，处一千元以上五千元以下的罚款；情节严重的，处五千元以上三万元以下的罚款。违反《中华人民共和国治安管理处罚法》有关规定的，由公安部门依法处罚。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_cd34bf5e2784_9 := inBand 100000 500000
theorem rule_cd34bf5e2784_9 (fen : Nat) :
    check_cd34bf5e2784_9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_cd34bf5e2784_9 99999, check_cd34bf5e2784_9 100000, check_cd34bf5e2784_9 500000, check_cd34bf5e2784_9 500001) =
    (false, true, true, false) := by decide

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文
第三十六条　违反本条例第二十条第一款的规定，未对犬只接种兽用狂犬病疫苗的，由动物卫生监督机构责令改正，拒不改正的，处二百元以上一千元以下罚款。
违反本条例第二十条第二款的规定，未用犬绳牵引犬只并为犬只佩戴嘴套的，由公安机关责令改正，给予警告；拒不改正的，处二百元以上五百元以下罚款，并可以扣押犬只。未即时清理犬只排泄的粪便的，由城市管理部门按照《湘潭市城市市容和环境卫生管理条例》的相关规定进行处罚。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_5665a8b31a23_36 := inBand 20000 100000
theorem rule_5665a8b31a23_36 (fen : Nat) :
    check_5665a8b31a23_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_5665a8b31a23_36 19999, check_5665a8b31a23_36 20000, check_5665a8b31a23_36 100000, check_5665a8b31a23_36 100001) =
    (false, true, true, false) := by decide

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文
第三十八条　违反本条例第二十八条规定，病媒生物预防控制重点场所未设置病媒生物防制设施或者未进行经常性病媒生物灭杀，致使病媒生物密度超过国家和湖南省规定标准范围的，由卫生健康主管部门责令改正，可以处一千元以上五千元以下罚款。
违反本条例第三十一条第一款规定，从事病媒生物预防控制服务的专业机构开展病媒生物预防控制，不符合规定技术标准和操作规程的，由卫生健康主管部门责令改正，可以处二千元以上一万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_5665a8b31a23_38 := inBand 100000 500000
theorem rule_5665a8b31a23_38 (fen : Nat) :
    check_5665a8b31a23_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_5665a8b31a23_38 99999, check_5665a8b31a23_38 100000, check_5665a8b31a23_38 500000, check_5665a8b31a23_38 500001) =
    (false, true, true, false) := by decide

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文
第三十九条　本条例自2019年9月1日起施行。
施行日 · 「本条例自2019年9月1日起施行。」
-/
def check_5665a8b31a23_39 := reached 20190901
theorem rule_5665a8b31a23_39 (d : Nat) (h : check_5665a8b31a23_39 d) (later : Nat) (le : d ≤ later) :
    check_5665a8b31a23_39 later := reached_later h le
example : ¬ check_5665a8b31a23_39 20190831 ∧ check_5665a8b31a23_39 20190901 := by
  unfold check_5665a8b31a23_39 reached
  decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第七条　电梯安装、改造、修理单位履行以下义务：
（一）施工期间采取必要的安全防护措施，在电梯口等显著位置设置警示标志和公示牌；
（二）更换电梯主要部件、安全附件以及安全保护装置的，应明确质量保证期限，并做好更换记录；
（三）对电梯轿厢进行装修装饰的，应当符合国家规定和相关安全技术规范；
（四）不得采用更改软件程序、变动硬件设施、设置密码等技术障碍，影响电梯正常运行。
违反前款第一项至第三项规定的，由特种设备安全监督管理部门责令限期改正，逾期未改正的，处五千元以上二万元以下罚款；违反前款第四项规定的，由特种设备安全监督管理部门责令限期改正，逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8e4e9413bee0_7 := inBand 500000 2000000
theorem rule_8e4e9413bee0_7 (fen : Nat) :
    check_8e4e9413bee0_7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8e4e9413bee0_7 499999, check_8e4e9413bee0_7 500000, check_8e4e9413bee0_7 2000000, check_8e4e9413bee0_7 2000001) =
    (false, true, true, false) := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第九条　电梯使用管理责任人应当对电梯的使用安全负责，履行下列义务：
（一）根据电梯数量设置电梯安全管理机构或者配备安全管理人员；
（二）对电梯维护保养过程进行监督，对维护保养记录进行确认；
（三）在电梯轿厢显著位置标明电梯使用标志、电梯安全使用注意事项及警示标志等；
（四）对电梯轿厢进行装修装饰的，应当确认符合相关安全技术规范才能投入使用；
（五）公众聚集场所电梯的监控数据保存不少于三十日；
（六）电梯因故障等原因需要暂停使用的，在电梯出入口设置停用标志，并采取避免电梯乘用的安全措施；
（七）对运载建筑材料、建筑垃圾以及容易造成电梯损坏的家具、家用电器等物品的，采取有效的安全防护措施或者安排人员进行现场管理；
（八）在电梯轿厢标明维护保养单位的名称和救援电话，发生电梯困人故障时，立即通知电梯维护保养单位，并配合组织实施救援工作；
（九）发现占用、堵塞、封闭候梯厅，锁闭候梯厅出口或者设置障碍物，影响消防安全的，及时劝阻并向消防救援机构报告；
（十）配合通信运营企业保持电梯轿厢和井道通信信号有效覆盖；
（十一）法律、法规规定和电梯技术规范规定的其他管理义务。
违反前款第三项、第六项、第八项规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_8e4e9413bee0_9 := inBand 500000 1000000
theorem rule_8e4e9413bee0_9 (fen : Nat) :
    check_8e4e9413bee0_9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_8e4e9413bee0_9 499999, check_8e4e9413bee0_9 500000, check_8e4e9413bee0_9 1000000, check_8e4e9413bee0_9 1000001) =
    (false, true, true, false) := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第十二条　电梯维护保养单位应当遵守下列规定：
（一）不得转包分包，或者变相转包分包电梯维护保养业务；
（二）电梯维护保养作业现场应做好安全防护措施，保障施工安全；
（三）应及时详细记录对电梯故障处置、配件维修更换等情况；
（四）发现电梯超过检验检测期限、不符合安全技术规范或者存在事故隐患的，应当书面告知电梯使用管理责任人；存在严重事故隐患的，同时向特种设备安全监督管理部门报告；
（五）制定应急措施和救援预案，实行二十四小时值班制度；接到电梯故障报告后，在规定时间内抵达现场，并实施救援。
违反前款第一项至第五项的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8e4e9413bee0_12 := inBand 1000000 10000000
theorem rule_8e4e9413bee0_12 (fen : Nat) :
    check_8e4e9413bee0_12 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8e4e9413bee0_12 999999, check_8e4e9413bee0_12 1000000, check_8e4e9413bee0_12 10000000, check_8e4e9413bee0_12 10000001) =
    (false, true, true, false) := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第十四条　在用电梯、室外电梯的钢结构应当按照国家规定和安全技术规范进行检验、检测。
电梯检验、检测机构应当履行下列义务：
（一）不得转包分包，或者变相转包分包电梯检验、检测和安全评估业务；
（二）在规定期限内完成检验、检测或者安全评估工作，并在十个工作日内出具检验、检测或者安全评估报告；
（三）发现电梯存在事故隐患的，应当及时书面告知电梯使用管理责任人；属于严重事故隐患的，应当立即书面告知电梯使用管理责任人暂停使用电梯，同时向电梯所在地特种设备安全监督管理部门报告；
（四）法律、法规和安全技术规范及相关标准等其他规定。
违反前款第一项规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8e4e9413bee0_14 := inBand 500000 2000000
theorem rule_8e4e9413bee0_14 (fen : Nat) :
    check_8e4e9413bee0_14 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8e4e9413bee0_14 499999, check_8e4e9413bee0_14 500000, check_8e4e9413bee0_14 2000000, check_8e4e9413bee0_14 2000001) =
    (false, true, true, false) := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第十六条　电梯拟停用一年以上或者停用期跨过一次定期检验日期的，使用管理责任人应当按照国家规定和特种设备安全技术规范要求，在停用之日起三十日内到原电梯使用登记机关办理停用手续；重新启用前，使用管理责任人应当进行检查并按照国家规定进行检验、检测，书面告知电梯使用登记机关。
电梯使用管理责任人发生变更的，新的电梯使用管理责任人应当自变更之日起三十日内到使用登记机关办理变更手续，并做好有关技术档案的交接工作。
电梯存在严重事故隐患，无改造、修理价值，或者超过安全技术规范规定使用年限，电梯使用管理责任人应当及时予以报废，并在三十日内到使用登记机关办理注销手续。
违反本条电梯停用后启用、变更登记相关规定的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，责令停止使用有关电梯，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_8e4e9413bee0_16 := inBand 500000 2000000
theorem rule_8e4e9413bee0_16 (fen : Nat) :
    check_8e4e9413bee0_16 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8e4e9413bee0_16 499999, check_8e4e9413bee0_16 500000, check_8e4e9413bee0_16 2000000, check_8e4e9413bee0_16 2000001) =
    (false, true, true, false) := by decide

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文
第十九条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_8e4e9413bee0_19 := reached 20240301
theorem rule_8e4e9413bee0_19 (d : Nat) (h : check_8e4e9413bee0_19 d) (later : Nat) (le : d ≤ later) :
    check_8e4e9413bee0_19 later := reached_later h le
example : ¬ check_8e4e9413bee0_19 20240229 ∧ check_8e4e9413bee0_19 20240301 := by
  unfold check_8e4e9413bee0_19 reached
  decide

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文
第二十三条　禁止在灌区工程的管理和保护范围内从事下列行为：
（一）堆放砂石、泥土、林木、垃圾等物体，影响工程运行、渠堤通行的；
（二）擅自开沟、立杆架线、埋管、安装（悬挂）广告的；
（三）擅自埋设或者架设取水管道、提水机具，开设分水涵，设置阻水设施的；
（四）擅自启闭、拆解或者移动分水涵闸、机泵、水文、气象、信息化等工程设备以及附属设施的；
（五）在渠堤、桥梁和有限高要求的建筑物下行驶超重、超宽、超高机械或者车辆的；
（六）毁坏、盗伐、滥伐工程防护林的。
禁止行为 · 「禁止在灌区工程的管理和保护范围内从事下列行为：」
-/
def check_21aae30947d7_23 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_21aae30947d7_23 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_21aae30947d7_23 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_21aae30947d7_23, and_assoc]
example : (check_21aae30947d7_23 false false false false false false, check_21aae30947d7_23 false false false false false true, check_21aae30947d7_23 true false false false false false) =
    (false, true, true) := by decide

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文
第三十三条　违反本条例第二十三条第一项至第三项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，可以处五百元以上二千元以下罚款；造成损失的，依法承担赔偿责任。违反本条例第二十三条第四项规定的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，可以处一千元以上五千元以下罚款。
违反本条例第二十三条第五项规定的，由县级以上人民政府交通运输主管部门按照《湖南省治理货物运输车辆超限超载条例》进行处罚。
违反本条例第二十三条第六项规定的，由县级以上人民政府林业主管部门按照《中华人民共和国森林法》进行处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_21aae30947d7_33 := inBand 50000 200000
theorem rule_21aae30947d7_33 (fen : Nat) :
    check_21aae30947d7_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_21aae30947d7_33 49999, check_21aae30947d7_33 50000, check_21aae30947d7_33 200000, check_21aae30947d7_33 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
