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

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第六十七条　违反本条例第二十条第二款规定，城市建成区内提供饮食、洗浴、住宿等服务的单位不使用清洁能源的，由生态环境主管部门责令限期改正，处三千元以上三万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_22c0a992b1de_67 := inBand 300000 3000000
theorem rule_22c0a992b1de_67 (fen : Nat) :
    check_22c0a992b1de_67 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_22c0a992b1de_67 299999, check_22c0a992b1de_67 300000, check_22c0a992b1de_67 3000000, check_22c0a992b1de_67 3000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第六十九条　违反本条例第二十三条第一款第一项、第二款规定，拆除建（构）筑物时未设置围挡，未采取持续加压喷淋等措施抑制扬尘产生的；爆破作业时，未在爆破作业区外围洒水喷湿的，由城市管理部门责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_22c0a992b1de_69 := inBand 1000000 5000000
theorem rule_22c0a992b1de_69 (fen : Nat) :
    check_22c0a992b1de_69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_22c0a992b1de_69 999999, check_22c0a992b1de_69 1000000, check_22c0a992b1de_69 5000000, check_22c0a992b1de_69 5000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十条　违反本条例第二十五条规定，建设项目监理单位未将扬尘污染防治纳入工程监理细则；对发现的扬尘污染行为，未及时要求施工单位改正，并报告建设单位及有关主管部门的，由住房和城乡建设、交通运输、水利等扬尘监督管理部门按照职责分工，责令限期改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_22c0a992b1de_70 := inBand 1000000 5000000
theorem rule_22c0a992b1de_70 (fen : Nat) :
    check_22c0a992b1de_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_22c0a992b1de_70 999999, check_22c0a992b1de_70 1000000, check_22c0a992b1de_70 5000000, check_22c0a992b1de_70 5000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十一条　违反本条例第二十六条第一款第一项至第三项规定，有下列情形之一的，由城市管理部门责令限期改正；拒不改正的，处二千元以上一万元以下罚款：
（一）城市主要道路清扫方式未采取低尘作业的；
（二）采用专人清扫道路的，不符合市容环境卫生作业规范的；
（三）城市生活垃圾、下水道的清疏污泥未及时清运，在道路上堆积的。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_22c0a992b1de_71 := inBand 200000 1000000
theorem rule_22c0a992b1de_71 (fen : Nat) :
    check_22c0a992b1de_71 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_22c0a992b1de_71 199999, check_22c0a992b1de_71 200000, check_22c0a992b1de_71 1000000, check_22c0a992b1de_71 1000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十二条　违反本条例第二十九条规定的，由生态环境主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_22c0a992b1de_72 := inBand 1000000 10000000
theorem rule_22c0a992b1de_72 (fen : Nat) :
    check_22c0a992b1de_72 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_22c0a992b1de_72 999999, check_22c0a992b1de_72 1000000, check_22c0a992b1de_72 10000000, check_22c0a992b1de_72 10000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十三条　违反本条例第四十条第二款规定，在居民住宅楼和商住综合楼内新建、改建、扩建含有喷漆业务的机动车维修经营项目的，由生态环境主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_22c0a992b1de_73 := inBand 200000 2000000
theorem rule_22c0a992b1de_73 (fen : Nat) :
    check_22c0a992b1de_73 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_22c0a992b1de_73 199999, check_22c0a992b1de_73 200000, check_22c0a992b1de_73 2000000, check_22c0a992b1de_73 2000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十四条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正或者限制生产、停产整治，处十万元以上三十万元以下罚款；情节较重的，处三十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府同意，责令停业、关闭：
（一）未依法取得排污许可证排放大气污染物的；
（二）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的；
（三）通过偷排、偷放，篡改、伪造监测数据等逃避监管的方式排放大气污染物的。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_22c0a992b1de_74 := inBand 10000000 30000000
theorem rule_22c0a992b1de_74 (fen : Nat) :
    check_22c0a992b1de_74 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_22c0a992b1de_74 9999999, check_22c0a992b1de_74 10000000, check_22c0a992b1de_74 30000000, check_22c0a992b1de_74 30000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十五条　违反本条例第六十条第一款、第二款规定，重点排污单位、排放工业废气或者有毒有害大气污染物的单位、使用每小时二十蒸吨以上燃煤锅炉或者大气污染物排放量与其相当的窑炉的单位，有下列行为之一的，由生态环境主管部门责令限期改正，处二万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与生态环境主管部门监控设备联网，并保证监测设备正常运行的；
（二）未按照规定开展大气污染物监测，并保存原始监测记录的；
（三）不公开或者不如实公开自动监测数据信息的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_22c0a992b1de_75 := inBand 2000000 10000000
theorem rule_22c0a992b1de_75 (fen : Nat) :
    check_22c0a992b1de_75 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_22c0a992b1de_75 1999999, check_22c0a992b1de_75 2000000, check_22c0a992b1de_75 10000000, check_22c0a992b1de_75 10000001) =
    (false, true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第七十七条　各级人民政府、生态环境主管部门和其他有关主管部门在大气污染防治工作中，有下列行为之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）违反法律法规、主体功能区定位、生态环境保护规划等盲目决策，致使大气环境遭受破坏的；
（二）在职责范围内对严重大气污染事件处置不力导致严重后果的；
（三）违反规定核发排污许可证的；
（四）应当依法公开大气环境信息而未公开的；
（五）篡改、伪造或者指使篡改、伪造监测数据的；
（六）对环境违法行为进行包庇的；
（七）截留、挪用大气污染防治专项资金的；
（八）对举报不及时查处或者泄露举报人相关信息的；
（九）应当移送司法机关立案侦查的大气污染案件不移送的；
（十）其他滥用职权、玩忽职守、徇私舞弊、弄虚作假的。
任一情形 · 「各级人民政府、生态环境主管部门和其他有关主管部门在大气污染防治工作中，有下列行为之一的，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_22c0a992b1de_77 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_22c0a992b1de_77 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_22c0a992b1de_77 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_22c0a992b1de_77, and_assoc]
example : (check_22c0a992b1de_77 false false false false false false false false false false, check_22c0a992b1de_77 false false false false false false false false false true, check_22c0a992b1de_77 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第二十六条　发生学生人身伤害事故，学校应当及时组织调查处理，并通知保险人参与；学校无法调查处理的，由县级以上人民政府教育主管部门或者有关部门组织调查处理。
发生重大学生人身伤害事故，由学校所在地县级以上人民政府组织教育、公安、卫生计生、安全生产监督、食品药品监督等有关部门组成联合调查组进行事故调查，并自事故发生之日起三十日内提出事故调查处理意见。法律、法规另有规定的，从其规定。
受伤害学生的监护人或者抚养人有权了解学生伤害事故及相关调查处理情况，学校及有关部门应当如实告知。
日数余量 · 「自事故发生之日起三十日内」
-/
def check_16bc05201aec_26 := remaining .day 30
theorem rule_16bc05201aec_26 (used : Nat) :
    (∃ r : Int, check_16bc05201aec_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_16bc05201aec_26 .day 29, check_16bc05201aec_26 .day 30, check_16bc05201aec_26 .day 31, check_16bc05201aec_26 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第三十三条　学生人身伤害事故纠纷人民调解委员会收到调解申请后，应当在三个工作日内予以审查。决定受理的，及时答复当事人；不予受理的，应当书面通知当事人并说明理由。
学生人身伤害事故纠纷人民调解委员会受理调解申请后，应当告知双方当事人在调解过程中的权利和义务。
代理人从事学生人身伤害事故纠纷代理活动应当出示授权委托书，代理人属于律师或者基层法律服务工作者的，还应当出示执业证。参加学生人身伤害事故纠纷调解活动的学生监护人、抚养人或者其代理人不得超过5人。
法律援助机构应当依法为符合法律援助条件的学生或者其监护人、抚养人提供法律援助。
工作日数余量 · 「三个工作日内」
-/
def check_16bc05201aec_33 := remaining .workday 3
theorem rule_16bc05201aec_33 (used : Nat) :
    (∃ r : Int, check_16bc05201aec_33 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_16bc05201aec_33 .workday 2, check_16bc05201aec_33 .workday 3, check_16bc05201aec_33 .workday 4, check_16bc05201aec_33 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第三十六条　学生人身伤害事故纠纷人民调解委员会应当自受理申请之日起三十日内调解终结。调解期限不包含鉴定时间。
因特殊情况需要延长调解期限的，当事人可以约定延长期限；超过约定期限仍未达成调解协议的，视为调解不成。调解不成的，应当书面告知当事人并说明理由。
调解学生人身伤害事故纠纷需要鉴定的，鉴定费用由相关当事人按照责任比例承担。
日数余量 · 「自受理申请之日起三十日内」
-/
def check_16bc05201aec_36 := remaining .day 30
theorem rule_16bc05201aec_36 (used : Nat) :
    (∃ r : Int, check_16bc05201aec_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_16bc05201aec_36 .day 29, check_16bc05201aec_36 .day 30, check_16bc05201aec_36 .day 31, check_16bc05201aec_36 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第三十八条　经学生人身伤害事故纠纷人民调解委员会调解达成调解协议后，双方当事人认为有必要的，可以自调解协议生效之日起三十日内共同向学生人身伤害事故纠纷人民调解委员会所在地的基层人民法院申请司法确认。学生人身伤害事故纠纷人民调解委员会可以协助当事人进行司法确认。经人民法院依法确认有效的调解协议，一方当事人拒绝履行或者未全部履行的，对方当事人可以向人民法院申请强制执行。
人民法院依法确认调解协议无效的，当事人可以通过人民调解方式变更原调解协议或者达成新的调解协议，也可以向人民法院提起诉讼。
日数余量 · 「自调解协议生效之日起三十日内」
-/
def check_16bc05201aec_38 := remaining .day 30
theorem rule_16bc05201aec_38 (used : Nat) :
    (∃ r : Int, check_16bc05201aec_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_16bc05201aec_38 .day 29, check_16bc05201aec_38 .day 30, check_16bc05201aec_38 .day 31, check_16bc05201aec_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第四十条　学生及其监护人、抚养人或者其代理人以及其他相关人员有下列行为之一，经劝阻无效的，学校应当立即向所在地公安机关报案，并保护好现场，配合公安机关做好调查取证等工作：
（一）侮辱、威胁、恐吓、故意伤害教职工、学生或者非法限制教职工、学生人身自由的；
（二）围堵学校或者进入学校拉条幅、设灵堂、焚香烧纸、摆花圈、散发传单、喧闹、张贴大字报等聚众闹事的；
（三）侵占、破坏学校房屋、设施、设备等寻衅滋事行为的；
（四）在学校等公共场所停尸或者拒不按照规定处理遗体的；
（五）携带易燃易爆危险物质和管制器具进入学校的；
（六）制造、散布谣言等其他扰乱学校教学、生活秩序行为的。
任一情形 · 「学生及其监护人、抚养人或者其代理人以及其他相关人员有下列行为之一，经劝阻无效的，学校应当立即向所在地公安机关报案，并保护好现场，配合公安机关做好调查取证等工作：」
-/
def check_16bc05201aec_40 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_16bc05201aec_40 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_16bc05201aec_40 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_16bc05201aec_40, and_assoc]
example : (check_16bc05201aec_40 false false false false false false, check_16bc05201aec_40 false false false false false true, check_16bc05201aec_40 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文
第四十七条　有下列情形之一造成学生人身伤害事故的，学生或者其监护人应当依法承担相应责任：
（一）违反法律法规、社会公共行为准则、学校规章制度和纪律，实施危害他人或者自身行为的；
（二）行为具有危险性，学校、教师已经告诫并要求纠正，学生不听劝阻、拒不改正的；
（三）违反学校规定擅自租住房屋，学校、教师已经告诫并要求纠正，学生不听劝阻、拒不改正的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一造成学生人身伤害事故的，学生或者其监护人应当依法承担相应责任：」
-/
def check_16bc05201aec_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_16bc05201aec_47 (x1 x2 x3 x4 : Bool) :
    check_16bc05201aec_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_16bc05201aec_47, and_assoc]
example : (check_16bc05201aec_47 false false false false, check_16bc05201aec_47 false false false true, check_16bc05201aec_47 true false false false) =
    (false, true, true) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第十四条　生产经营单位的主要负责人、管理人员应当履行安全生产职责，不得有下列行为：
（一）指挥、强令或者放任从业人员违章、冒险作业；
（二）超过核定的生产能力、生产强度或者生产定员组织生产；
（三）违反操作规程、生产工艺、技术标准或者安全管理规定组织作业；
（四）法律、法规禁止的其他行为。
禁止行为 · 「生产经营单位的主要负责人、管理人员应当履行安全生产职责，不得有下列行为：」
-/
def check_3dc590c7f321_14 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3dc590c7f321_14 (x1 x2 x3 x4 : Bool) :
    check_3dc590c7f321_14 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3dc590c7f321_14, and_assoc]
example : (check_3dc590c7f321_14 false false false false, check_3dc590c7f321_14 false false false true, check_3dc590c7f321_14 true false false false) =
    (false, true, true) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第五十一条　各级人民政府及其有关部门、管理机构的工作人员，有下列行为之一的，依法给予处分：
（一）未依法履行安全生产监督管理职责并造成严重后果的；
（二）对生产安全事故迟报、漏报、谎报或者瞒报的；
（三）发生生产安全事故后，未按规定及时有效地组织事故抢救或者故意掩盖、破坏事故现场的；
（四）阻碍或者干涉依法对生产安全事故进行调查处理或者责任追究的；
（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
任一情形 · 「各级人民政府及其有关部门、管理机构的工作人员，有下列行为之一的，依法给予处分：」
-/
def check_3dc590c7f321_51 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3dc590c7f321_51 (x1 x2 x3 x4 x5 : Bool) :
    check_3dc590c7f321_51 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3dc590c7f321_51, and_assoc]
example : (check_3dc590c7f321_51 false false false false false, check_3dc590c7f321_51 false false false false true, check_3dc590c7f321_51 true false false false false) =
    (false, true, true) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第五十二条　违反本条例第二十一条规定，生产经营单位有下列行为之一的，由县级以上人民政府负有安全生产监督管理职责的部门给予警告，责令限期改正，并可以处一万元以上二万元以下罚款；逾期未改正的，处二万元以上三万元以下罚款：
（一）未编制事故隐患排查治理清单的；
（二）未明确各部门（车间）、安全生产管理机构、班组负责人和具体岗位从业人员的事故隐患排查治理责任的；
（三）未建立事故隐患排查治理台账或者信息档案的。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_3dc590c7f321_52 := inBand 1000000 2000000
theorem rule_3dc590c7f321_52 (fen : Nat) :
    check_3dc590c7f321_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_3dc590c7f321_52 999999, check_3dc590c7f321_52 1000000, check_3dc590c7f321_52 2000000, check_3dc590c7f321_52 2000001) =
    (false, true, true, false) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第五十三条　违反本条例第二十四条规定，餐饮等行业的生产经营单位使用燃气未安装可燃气体报警装置的，责令限期改正，处五万元以下罚款；逾期未改正的，处五万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处一万元以上二万元以下罚款；情节严重的，责令停产停业整顿。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_3dc590c7f321_53 := inBand 5000000 20000000
theorem rule_3dc590c7f321_53 (fen : Nat) :
    check_3dc590c7f321_53 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_3dc590c7f321_53 4999999, check_3dc590c7f321_53 5000000, check_3dc590c7f321_53 20000000, check_3dc590c7f321_53 20000001) =
    (false, true, true, false) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第五十七条　本条例自2023年9月1日起施行。
施行日 · 「本条例自2023年9月1日起施行。」
-/
def check_3dc590c7f321_57 := reached 20230901
theorem rule_3dc590c7f321_57 (d : Nat) (h : check_3dc590c7f321_57 d) (later : Nat) (le : d ≤ later) :
    check_3dc590c7f321_57 later := reached_later h le
example : ¬ check_3dc590c7f321_57 20230831 ∧ check_3dc590c7f321_57 20230901 := by
  unfold check_3dc590c7f321_57 reached
  decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第七条　申请成立宗教团体应当具备下列条件：
（一）有团体名称、固定住所和负责人；
（二）有不违反宪法、法律、法规、规章和国家宗教政策规定的章程；
（三）有合法的经济来源；
（四）有可考证的、符合我国现存宗教历史沿革的、不违背本团体章程的经典、教义、教规；
（五）组织机构的组成人员有广泛的代表性。
全部条件 · 「申请成立宗教团体应当具备下列条件：」
-/
def check_6d7e5fd787dc_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_6d7e5fd787dc_7 (x1 x2 x3 x4 x5 : Bool) :
    check_6d7e5fd787dc_7 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_6d7e5fd787dc_7, and_assoc]
example : (check_6d7e5fd787dc_7 true true true true true, check_6d7e5fd787dc_7 true true true true false, check_6d7e5fd787dc_7 false true true true true) =
    (true, false, false) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第十条　设立宗教院校，应当由全省性宗教团体向省人民政府宗教事务部门提出申请。省人民政府宗教事务部门应当自收到申请之日起三十日内提出意见，对拟同意的，报国务院宗教事务部门审批；不同意的，应当以书面形式向申请人说明理由。
宗教院校由全省性宗教团体或者其委托的院校所在地的宗教活动场所负责管理，接受省人民政府宗教事务部门的指导、监督和检查。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_6d7e5fd787dc_10 := remaining .day 30
theorem rule_6d7e5fd787dc_10 (used : Nat) :
    (∃ r : Int, check_6d7e5fd787dc_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d7e5fd787dc_10 .day 29, check_6d7e5fd787dc_10 .day 30, check_6d7e5fd787dc_10 .day 31, check_6d7e5fd787dc_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第十四条　宗教活动场所经批准筹备并建设完工后，应当向所在地的县级人民政府宗教事务部门申请登记，填写《宗教活动场所登记申请表》，并提交下列材料：
（一）宗教活动场所的名称和设立宗教活动场所的批准文件；
（二）民主协商成立管理组织的情况说明；
（三）管理组织成员的居民身份证明；
（四）主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员的基本情况及居民身份证明和宗教教职人员证书；
（五）宗教活动场所有关管理制度文本；
（六）消防等部门对场所房屋等建筑物的验收合格证明和有效的土地使用权、房屋所有权或者使用权证明；
（七）合法的经济来源的情况说明。
县级人民政府宗教事务部门应当自收到申请之日起三十日内进行审核，对符合条件的予以登记，发给《宗教活动场所登记证》；对不符合条件的不予登记，并书面说明理由。
宗教活动场所经登记取得《宗教活动场所登记证》后，方可开展宗教活动。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_6d7e5fd787dc_14 := remaining .day 30
theorem rule_6d7e5fd787dc_14 (used : Nat) :
    (∃ r : Int, check_6d7e5fd787dc_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6d7e5fd787dc_14 .day 29, check_6d7e5fd787dc_14 .day 30, check_6d7e5fd787dc_14 .day 31, check_6d7e5fd787dc_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第十九条　跨设区的市、县（市、区）举行超过宗教活动场所容纳规模的大型宗教活动，主办的宗教团体或者寺观教堂应当在拟举行日的三十日前，分别向省或者设区的市人民政府宗教事务部门提出申请。宗教事务部门应当自收到申请之日起十五日内作出批准或者不予批准的决定。
申请举行超过宗教活动场所容纳规模的大型宗教活动，应当具备下列条件：
（一）符合该宗教教义教规和宗教习惯；
（二）确有举办大型宗教活动的需要；
（三）有具体的活动方案，包括发生意外事件的应急预案；
（四）其他应当具备的条件。
全部条件 · 「申请举行超过宗教活动场所容纳规模的大型宗教活动，应当具备下列条件：」
-/
def check_6d7e5fd787dc_19 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_6d7e5fd787dc_19 (x1 x2 x3 x4 : Bool) :
    check_6d7e5fd787dc_19 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_6d7e5fd787dc_19, and_assoc]
example : (check_6d7e5fd787dc_19 true true true true, check_6d7e5fd787dc_19 true true true false, check_6d7e5fd787dc_19 false true true true) =
    (true, false, false) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文
第二十二条　禁止下列危害人民防空工程安全的行为：
（一）向人民防空工程内及其孔口周围二十米范围内排放废水、废气或者倾倒废弃物；
（二）在人民防空工程内生产或者储存爆炸、剧毒、易燃、放射性、腐蚀性等危险物品；
（三）在人民防空工程安全使用范围内进行采石、取土、钻探、爆破等作业；
（四）堵塞、毁坏、擅自占用人民防空工程及其出入口；
（五）法律、法规禁止的其他危害人民防空工程安全和使用效能的行为。
禁止行为 · 「禁止下列危害人民防空工程安全的行为：」
-/
def check_313f0374b5f5_22 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_313f0374b5f5_22 (x1 x2 x3 x4 x5 : Bool) :
    check_313f0374b5f5_22 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_313f0374b5f5_22, and_assoc]
example : (check_313f0374b5f5_22 false false false false false, check_313f0374b5f5_22 false false false false true, check_313f0374b5f5_22 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文
第三十六条　有下列情形之一的单位和个人，县级以上人民政府和军事机关应当给予表彰、奖励：
（一）在保护人民防空设施方面有重大成绩的；
（二）平时开发利用人民防空设施取得显著社会效益和经济效益的；
（三）在人民防空科研方面有重大发明创造的；
（四）在人民防空设施维护管理、群众防空组织训练、人民防空宣传教育等方面成绩显著的；
（五）战时采取有效措施保护国家财产和人民生命安全的。
任一情形 · 「有下列情形之一的单位和个人，县级以上人民政府和军事机关应当给予表彰、奖励：」
-/
def check_313f0374b5f5_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_313f0374b5f5_36 (x1 x2 x3 x4 x5 : Bool) :
    check_313f0374b5f5_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_313f0374b5f5_36, and_assoc]
example : (check_313f0374b5f5_36 false false false false false, check_313f0374b5f5_36 false false false false true, check_313f0374b5f5_36 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文
第三十九条　有下列行为之一的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令限期改正，造成损失的，应当依法赔偿损失，并可按下列规定处以罚款：
（一）侵占人民防空工程的，对个人处以一千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；
（二）不按照国家规定的防护标准和质量标准修建人民防空工程，且在限期内未整改或者无法整改的，除按照人民防空工程应建面积和收费标准足额缴纳防空地下室易地建设费外，面积在四百平方米以下的，对个人处以一千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；面积超过四百平方米的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款；
（三）违反国家和本省有关规定，改变人民防空工程主体结构、拆除人民防空工程设备设施或者采用其他方法危害人民防空工程安全和使用效能的，损失不足一万元的，对个人处以一千元以上三千元以下罚款，对单位处以一万元以上三万元以下罚款；损失在一万元以上的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款；
（四）违反本办法第二十一条第三款规定，拆除、封填人民防空工程后不补建或者未按规定缴纳人民防空工程补偿费的，对个人处以一千元以上五千元以下罚款，对单位处以一万元以上五万元以下罚款；
（五）占用人民防空通信专用频率、使用与防空警报相同的音响信号或者擅自拆除人民防空通信、警报设备设施的，对个人处以一千元以上五千元以下罚款，对单位处以一万元以上五万元以下罚款；
（六）阻挠安装人民防空通信、警报设施，拒不改正的，对个人处以一千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款；
（七）向人民防空工程内排入废水、废气或者倾倒废弃物的，对个人处以一千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款。
任一情形 · 「有下列行为之一的，由县级以上人民政府人民防空主管部门对当事人给予警告，责令限期改正，造成损失的，应当依法赔偿损失，并可按下列规定处以罚款：」
-/
def check_313f0374b5f5_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_313f0374b5f5_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_313f0374b5f5_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_313f0374b5f5_39, and_assoc]
example : (check_313f0374b5f5_39 false false false false false false false, check_313f0374b5f5_39 false false false false false false true, check_313f0374b5f5_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第三十三条　违反本办法第十二条第一款规定，实行手工记账的单位使用的总账、现金日记账和银行存款日记账未采用订本式账簿的，由财政部门责令限期改正；逾期不改正的，可以对单位处二千元以上二万元以下的罚款；对其直接负责的主管人员和其他直接责任人员可以处一千元以上一万元以下的罚款；属于国家工作人员的，还应当依法给予行政处分。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_306f0468118d_33 := inBand 200000 2000000
theorem rule_306f0468118d_33 (fen : Nat) :
    check_306f0468118d_33 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_306f0468118d_33 199999, check_306f0468118d_33 200000, check_306f0468118d_33 2000000, check_306f0468118d_33 2000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第三十六条　单位负责人违反本办法第二十一条第二款规定，对会计机构、会计人员提出的书面报告在规定的期限内不处理或者处理错误的，由财政部门责令限期改正，并可处二千元以上二万元以下罚款；属于国家工作人员的，还应当依法给予行政处分。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_306f0468118d_36 := inBand 200000 2000000
theorem rule_306f0468118d_36 (fen : Nat) :
    check_306f0468118d_36 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_306f0468118d_36 199999, check_306f0468118d_36 200000, check_306f0468118d_36 2000000, check_306f0468118d_36 2000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第三十七条　违反本办法第二十五条第一款规定，未经批准擅自从事会计代理记账业务的，由财政部门责令停止会计代理记账业务，没收违法所得，并可处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_306f0468118d_37 := inBand 500000 5000000
theorem rule_306f0468118d_37 (fen : Nat) :
    check_306f0468118d_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_306f0468118d_37 499999, check_306f0468118d_37 500000, check_306f0468118d_37 5000000, check_306f0468118d_37 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第三十八条　违反本办法第三十条规定，任用会计人员未实行回避制度的，由财政部门责令限期改正；逾期不改正的，可以对单位处二千元以上二万元以下的罚款；对其直接负责的主管人员和其他直接责任人员，可以处一千元以上一万元以下的罚款；属于国家工作人员的，还应当依法给予行政处分。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_306f0468118d_38 := inBand 200000 2000000
theorem rule_306f0468118d_38 (fen : Nat) :
    check_306f0468118d_38 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_306f0468118d_38 199999, check_306f0468118d_38 200000, check_306f0468118d_38 2000000, check_306f0468118d_38 2000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文
第三十九条　授意、指使、强令会计机构、会计人员及其他人员伪造、变造会计凭证、会计账簿，编制虚假财务会计报告或者隐匿、故意销毁依法应当保存的会计凭证、会计账簿、财务会计报告的，财政部门可以处五千元以上五万元以下的罚款；属于国家工作人员的，还应当由其所在单位或者有关单位依法给予降级、撤职、开除的行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_306f0468118d_39 := inBand 500000 5000000
theorem rule_306f0468118d_39 (fen : Nat) :
    check_306f0468118d_39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_306f0468118d_39 499999, check_306f0468118d_39 500000, check_306f0468118d_39 5000000, check_306f0468118d_39 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第十八条　承包方应当依法保护和合理利用所承包的土地，在承包地上不得有下列行为：
（一）挖砂、取土等破坏土地耕作条件的；
（二）建房、烧窑、开矿、建坟等改变土地农业用途的；
（三）抛荒耕地的；
（四）破坏原有的灌溉、排涝、道路等生产设施的；
（五）违反土地保护和利用的有关法律、法规、规章规定的其他行为。
禁止行为 · 「承包方应当依法保护和合理利用所承包的土地，在承包地上不得有下列行为：」
-/
def check_e091b4510f99_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e091b4510f99_18 (x1 x2 x3 x4 x5 : Bool) :
    check_e091b4510f99_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e091b4510f99_18, and_assoc]
example : (check_e091b4510f99_18 false false false false false, check_e091b4510f99_18 false false false false true, check_e091b4510f99_18 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第三十一条　经发包方同意，承包方可以将全部或者部分的土地承包经营权转让给本集体经济组织的其他农户，由该农户同发包方确立新的承包关系，原承包方与发包方在该土地上的承包关系即行终止。
承包方转让土地承包经营权，应当向发包方提出书面申请。发包方应当在收到书面申请之日起7日内给予答复。
日数余量 · 「7日内」
-/
def check_e091b4510f99_31 := remaining .day 7
theorem rule_e091b4510f99_31 (used : Nat) :
    (∃ r : Int, check_e091b4510f99_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_e091b4510f99_31 .day 6, check_e091b4510f99_31 .day 7, check_e091b4510f99_31 .day 8, check_e091b4510f99_31 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文
第二十九条　本办法自2025年10月1日起施行。
施行日 · 「本办法自2025年10月1日起施行。」
-/
def check_287fae14f6aa_29 := reached 20251001
theorem rule_287fae14f6aa_29 (d : Nat) (h : check_287fae14f6aa_29 d) (later : Nat) (le : d ≤ later) :
    check_287fae14f6aa_29 later := reached_later h le
example : ¬ check_287fae14f6aa_29 20250930 ∧ check_287fae14f6aa_29 20251001 := by
  unfold check_287fae14f6aa_29 reached
  decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第十七条　人民政府、监察委员会、人民法院、人民检察院应当在常务委员会举行会议的二十日前，由其办事机构将专项工作报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见。有关专门委员会或者常务委员会有关工作机构应当在七日内提出书面意见并反馈。
人民政府、监察委员会、人民法院、人民检察院对专项工作报告修改后，应当在常务委员会举行会议的十日前送交常务委员会。常务委员会办事机构应当在常务委员会举行会议的七日前，将专项工作报告印发常务委员会组成人员。
日数余量 · 「七日内」
-/
def check_269aa5382a83_17 := remaining .day 7
theorem rule_269aa5382a83_17 (used : Nat) :
    (∃ r : Int, check_269aa5382a83_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_269aa5382a83_17 .day 6, check_269aa5382a83_17 .day 7, check_269aa5382a83_17 .day 8, check_269aa5382a83_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第二十条　人民代表大会有关专门委员会或者常务委员会有关工作机构应当在常务委员会会议结束后七日内整理常务委员会组成人员对专项工作报告的审议意见。
审议意见由常务委员会办事机构交由本级人民政府、监察委员会、人民法院、人民检察院研究处理。必要时，可以召开审议意见交办会。
日数余量 · 「七日内」
-/
def check_269aa5382a83_20 := remaining .day 7
theorem rule_269aa5382a83_20 (used : Nat) :
    (∃ r : Int, check_269aa5382a83_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_269aa5382a83_20 .day 6, check_269aa5382a83_20 .day 7, check_269aa5382a83_20 .day 8, check_269aa5382a83_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第二十一条　人民政府、监察委员会、人民法院、人民检察院应当在收到审议意见后三个月内，向本级人民代表大会常务委员会提出对审议意见研究处理情况的书面报告。因特殊情况无法在规定时间内报告的，经主任会议同意，最迟应当在五个月内提出对审议意见研究处理情况的书面报告。
人民政府、监察委员会、人民法院、人民检察院提交书面报告二十日前，应当由其办事机构将报告送交本级人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见。有关专门委员会或者常务委员会有关工作机构应当在七日内提出书面意见并反馈。
日数余量 · 「七日内」
-/
def check_269aa5382a83_21 := remaining .day 7
theorem rule_269aa5382a83_21 (used : Nat) :
    (∃ r : Int, check_269aa5382a83_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_269aa5382a83_21 .day 6, check_269aa5382a83_21 .day 7, check_269aa5382a83_21 .day 8, check_269aa5382a83_21 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第四十六条　人民代表大会有关专门委员会或者常务委员会有关工作机构应当在常务委员会会议结束后七日内整理常务委员会组成人员对执法检查报告的审议意见。执法检查报告和审议意见的交办、研究处理以及作出决议等，按照本办法第二十条至第二十三条的有关规定执行。
日数余量 · 「七日内」
-/
def check_269aa5382a83_46 := remaining .day 7
theorem rule_269aa5382a83_46 (used : Nat) :
    (∃ r : Int, check_269aa5382a83_46 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_269aa5382a83_46 .day 6, check_269aa5382a83_46 .day 7, check_269aa5382a83_46 .day 8, check_269aa5382a83_46 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文
第六十六条　本办法自2026年3月1日起施行。
施行日 · 「本办法自2026年3月1日起施行。」
-/
def check_269aa5382a83_66 := reached 20260301
theorem rule_269aa5382a83_66 (d : Nat) (h : check_269aa5382a83_66 d) (later : Nat) (le : d ≤ later) :
    check_269aa5382a83_66 later := reached_later h le
example : ¬ check_269aa5382a83_66 20260228 ∧ check_269aa5382a83_66 20260301 := by
  unfold check_269aa5382a83_66 reached
  decide

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文
第十九条　有下列情形之一的，可以使用方言：
（一）国家机关的工作人员执行公务时确需使用的；
（二）经省广播电影电视主管部门批准的播音用语；
（三）戏曲、影视等艺术形式中需要使用的；
（四）出版、教学、研究中确需使用的。
任一情形 · 「有下列情形之一的，可以使用方言：」
-/
def check_5347b250296c_19 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_5347b250296c_19 (x1 x2 x3 x4 : Bool) :
    check_5347b250296c_19 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_5347b250296c_19, and_assoc]
example : (check_5347b250296c_19 false false false false, check_5347b250296c_19 false false false true, check_5347b250296c_19 true false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文
第六十四条　本办法自2022年6月1日起施行。
施行日 · 「本办法自2022年6月1日起施行。」
-/
def check_a99591739121_64 := reached 20220601
theorem rule_a99591739121_64 (d : Nat) (h : check_a99591739121_64 d) (later : Nat) (le : d ≤ later) :
    check_a99591739121_64 later := reached_later h le
example : ¬ check_a99591739121_64 20220531 ∧ check_a99591739121_64 20220601 := by
  unfold check_a99591739121_64 reached
  decide

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文
第十六条　妇女的姓名权、肖像权、名誉权、荣誉权、隐私权和个人信息等人格权益受法律保护。禁止下列行为：
（一）通过报刊、图书、广播、电影、电视、网络或者人工智能技术等制作、传播贬低损害妇女人格尊严的内容；
（二）在广告、商业宣传以及其他商业经营活动中贬低损害妇女人格尊严；
（三）以刺探、侵扰、泄露、公开等方式侵害妇女的隐私；
（四）侮辱、诽谤妇女；
（五）其他贬损、侵犯妇女人格权益的行为。
禁止行为 · 「禁止下列行为：」
-/
def check_59500a935225_16 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_59500a935225_16 (x1 x2 x3 x4 x5 : Bool) :
    check_59500a935225_16 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_59500a935225_16, and_assoc]
example : (check_59500a935225_16 false false false false false, check_59500a935225_16 false false false false true, check_59500a935225_16 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文
第五十四条　本办法自2024年11月1日起施行。
施行日 · 「本办法自2024年11月1日起施行。」
-/
def check_59500a935225_54 := reached 20241101
theorem rule_59500a935225_54 (d : Nat) (h : check_59500a935225_54 d) (later : Nat) (le : d ≤ later) :
    check_59500a935225_54 later := reached_later h le
example : ¬ check_59500a935225_54 20241031 ∧ check_59500a935225_54 20241101 := by
  unfold check_59500a935225_54 reached
  decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文
第十一条　工会主席、副主席按《中国工会章程》规定民主选举产生，实行任期制，可以连选连任；在任期内需要改选、增选、补选的，均应当按《中国工会章程》规定，经民主选举产生后，方能正式到职。
工会主席、副主席任期未满的，不得随意调动其工作和解除其劳动合同。确因工作需要而调动或者解除劳动合同的，应当事先征得本级工会和上一级工会的同意。上一级工会应当在接到征求意见书后三十日内作出书面答复；逾期不答复的，视为同意。
基层工会专职主席、副主席或者委员自任职之日起，其劳动合同期限自动延长，延长期限相当于其任职期间；非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动合同期限短于任期的，劳动合同期限自动延长至任期期满。但是，任职期间个人严重过失或者达到法定退休年龄的除外。
企业、事业单位的工会主席、副主席的工资、福利等待遇按照国家和本省的有关规定执行。
任职期满不再担任企业工会主席、副主席职务的，所在单位应当为其作出妥善安排。
日数余量 · 「三十日内」
-/
def check_3d0fd4af6e80_11 := remaining .day 30
theorem rule_3d0fd4af6e80_11 (used : Nat) :
    (∃ r : Int, check_3d0fd4af6e80_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3d0fd4af6e80_11 .day 29, check_3d0fd4af6e80_11 .day 30, check_3d0fd4af6e80_11 .day 31, check_3d0fd4af6e80_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文
第十三条　工会对企业、事业单位执行劳动法律、法规的情况实行监督。企业、事业单位违反劳动法律、法规，侵犯职工合法权益的，工会有权要求单位或者有关部门认真处理。负责处理的单位或者部门应当在六十日内作出处理，并将处理情况告知工会。
日数余量 · 「六十日内」
-/
def check_3d0fd4af6e80_13 := remaining .day 60
theorem rule_3d0fd4af6e80_13 (used : Nat) :
    (∃ r : Int, check_3d0fd4af6e80_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_3d0fd4af6e80_13 .day 59, check_3d0fd4af6e80_13 .day 60, check_3d0fd4af6e80_13 .day 61, check_3d0fd4af6e80_13 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文
第四十四条　违反本办法规定，有下列情形之一的，工会可以提请县级以上人民政府责令改正，依法处理：
（一）擅自将依法建立的工会组织撤销、合并，或者将工会组织及其机构归属于其他部门的；
（二）妨碍工会组织通过职工代表大会和其他形式依法行使民主权利的；
（三）妨碍工会参加职工因工伤亡事故以及其他侵犯职工合法权益问题的调查处理的；
（四）无正当理由拒绝进行平等协商、签订集体合同，阻挠工会帮助、指导职工签订劳动合同或者阻挠上级工会帮助、指导下级工会推行平等协商、签订集体合同的；
（五）其他限制工会依法行使职权的行为。
任一情形 · 「违反本办法规定，有下列情形之一的，工会可以提请县级以上人民政府责令改正，依法处理：」
-/
def check_3d0fd4af6e80_44 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3d0fd4af6e80_44 (x1 x2 x3 x4 x5 : Bool) :
    check_3d0fd4af6e80_44 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3d0fd4af6e80_44, and_assoc]
example : (check_3d0fd4af6e80_44 false false false false false, check_3d0fd4af6e80_44 false false false false true, check_3d0fd4af6e80_44 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文
第八条　有下列情形之一的，不得担任慈善组织的负责人：
（一）无民事行为能力或者限制民事行为能力的；
（二）因故意犯罪被判处刑罚，自刑罚执行完毕之日起未逾五年的；
（三）在被吊销登记证书或者被取缔的组织担任负责人，自该组织被吊销登记证书或者被取缔之日起未逾五年的；
（四）被列入严重违法失信名单的；
（五）法律、行政法规规定的其他情形。
任一情形 · 「有下列情形之一的，不得担任慈善组织的负责人：」
-/
def check_b7594f51f245_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_b7594f51f245_8 (x1 x2 x3 x4 x5 : Bool) :
    check_b7594f51f245_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_b7594f51f245_8, and_assoc]
example : (check_b7594f51f245_8 false false false false false, check_b7594f51f245_8 false false false false true, check_b7594f51f245_8 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文
第二十五条　受托人应当自慈善信托文件签订之日起七日内，将相关文件向受托人所在地县级以上人民政府民政部门备案；未按照规定将相关文件向民政部门备案的，不享受税收优惠。
信托公司担任受托人的，由其登记注册地设区的市人民政府民政部门履行备案职责；慈善组织担任受托人的，由准予其登记或者予以认定的民政部门履行备案职责。
同一慈善信托有两个或者两个以上的受托人时，委托人应当确定其中一个承担主要受托管理责任的受托人按照规定进行备案。受托人分别在不同所在地的，备案的民政部门应当将备案信息与其他受托人所在地的县级以上人民政府民政部门共享。
日数余量 · 「自慈善信托文件签订之日起七日内」
-/
def check_b7594f51f245_25 := remaining .day 7
theorem rule_b7594f51f245_25 (used : Nat) :
    (∃ r : Int, check_b7594f51f245_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b7594f51f245_25 .day 6, check_b7594f51f245_25 .day 7, check_b7594f51f245_25 .day 8, check_b7594f51f245_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文
第二十六条　慈善信托的受托人违反慈善信托义务或者出现依法解散、法定资格丧失、被依法撤销、被宣告破产或者其他难以履行职责的情形的，委托人可以变更受托人。
根据慈善信托文件的约定或者经原委托人同意，可以增加新的委托人、增加信托财产或者变更信托受益人范围及其选定程序和方法等信托事项。
按照本条前两款规定变更受托人或者信托事项的，受托人应当自变更之日起七日内向原备案的民政部门重新备案。
日数余量 · 「自变更之日起七日内」
-/
def check_b7594f51f245_26 := remaining .day 7
theorem rule_b7594f51f245_26 (used : Nat) :
    (∃ r : Int, check_b7594f51f245_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b7594f51f245_26 .day 6, check_b7594f51f245_26 .day 7, check_b7594f51f245_26 .day 8, check_b7594f51f245_26 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文
第二十七条　慈善信托终止应当依法进行。
慈善信托终止的，自终止事由发生之日起十五日内，受托人应当将终止事由、日期、剩余信托财产处分方案和有关情况报告备案的民政部门。
慈善信托终止的，受托人应当在三十日内作出处理慈善信托事务的清算报告，经委托人或者信托监察人认可后，向备案的民政部门报告。
慈善信托终止，没有信托财产权利归属人或者信托财产权利归属人是不特定的社会公众的，经备案的民政部门批准，受托人应当依法将信托财产用于与原慈善目的相近似的目的，或者将信托财产转移给具有近似目的的其他慈善信托或者慈善组织。
日数余量 · 「自终止事由发生之日起十五日内」
-/
def check_b7594f51f245_27 := remaining .day 15
theorem rule_b7594f51f245_27 (used : Nat) :
    (∃ r : Int, check_b7594f51f245_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_b7594f51f245_27 .day 14, check_b7594f51f245_27 .day 15, check_b7594f51f245_27 .day 16, check_b7594f51f245_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文
第六十五条　本办法自2019年7月1日起施行。
施行日 · 「本办法自2019年7月1日起施行。」
-/
def check_b7594f51f245_65 := reached 20190701
theorem rule_b7594f51f245_65 (d : Nat) (h : check_b7594f51f245_65 d) (later : Nat) (le : d ≤ later) :
    check_b7594f51f245_65 later := reached_later h le
example : ¬ check_b7594f51f245_65 20190630 ∧ check_b7594f51f245_65 20190701 := by
  unfold check_b7594f51f245_65 reached
  decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第二十八条　投标文件有下列情形之一的，招标人应当拒收：
（一）投标文件逾期送达或者未送达到指定地点的；
（二）投标文件未按照招标文件要求密封的；
（三）提交投标文件的申请人未通过资格预审的。
任一情形 · 「投标文件有下列情形之一的，招标人应当拒收：」
-/
def check_db8c38cd5f79_28 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_db8c38cd5f79_28 (x1 x2 x3 : Bool) :
    check_db8c38cd5f79_28 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_db8c38cd5f79_28, and_assoc]
example : (check_db8c38cd5f79_28 false false false, check_db8c38cd5f79_28 false false true, check_db8c38cd5f79_28 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第三十八条　有下列情形之一的，评标委员会应当否决所有投标：
（一）有效投标不足三个使得投标明显缺乏竞争的；
（二）所有投标均未能在实质性要求和条件方面响应招标文件的。
依法必须进行招标的项目，所有投标被否决的，招标人应当在十日内退还所有投标人的投标保证金，且在分析招标失败的原因并采取相应措施后依法重新招标。重新招标后仍出现上述情形的，需要审批、核准的项目，经原审批或者核准部门审批或者核准后，可以不进行招标；不需要审批、核准的项目，招标人可以自行决定不进行招标。
日数余量 · 「十日内」
-/
def check_db8c38cd5f79_38 := remaining .day 10
theorem rule_db8c38cd5f79_38 (used : Nat) :
    (∃ r : Int, check_db8c38cd5f79_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db8c38cd5f79_38 .day 9, check_db8c38cd5f79_38 .day 10, check_db8c38cd5f79_38 .day 11, check_db8c38cd5f79_38 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第四十条　评标委员会提出书面评标报告后，招标人应当在十五日内确定中标人；该时间内不能确定的，应当在投标有效期结束日的三十日前确定。
国有资金占控股或者主导地位的依法必须进行招标的项目，招标人应当确定排名第一的中标候选人为中标人。排名第一的中标候选人放弃中标、因不可抗力不能履行合同、不按照招标文件要求提交履约保证金，或者被查实存在影响中标结果的违法行为等情形，不符合中标条件的，招标人可以按照评标委员会提出的中标候选人名单排序依次确定其他中标候选人为中标人，也可以重新招标。使用民营资金为主的依法必须进行招标的项目，招标人可以采用评定分离的方式进行评标、定标，评标委员会完成评标报告后，招标人组建定标委员会确定中标人。
招标项目评定分离的具体办法由省人民政府发展改革部门会同有关部门拟定，报省人民政府批准后实施。
日数余量 · 「十五日内」
-/
def check_db8c38cd5f79_40 := remaining .day 15
theorem rule_db8c38cd5f79_40 (used : Nat) :
    (∃ r : Int, check_db8c38cd5f79_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_db8c38cd5f79_40 .day 14, check_db8c38cd5f79_40 .day 15, check_db8c38cd5f79_40 .day 16, check_db8c38cd5f79_40 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第四十二条　招标人和中标人应当自中标通知书发出之日起三十日内按照招标文件和中标人投标文件的约定依法签订书面合同，合同的标的、价款、质量、履行期限等主要条款应当与招标文件和中标人的投标文件的内容一致。招标人和中标人不得再行订立背离合同实质性内容的其他协议。
中标人在前款规定的期限内无正当理由不与招标人签订合同，或者未能按照招标文件的要求提供履约保证金的，视为放弃中标，招标人应当自期限届满之日起三个工作日内，按照中标候选人名单排序向后一个中标候选人发出中标通知书，也可以重新招标。
日数余量 · 「自中标通知书发出之日起三十日内」
-/
def check_db8c38cd5f79_42 := remaining .day 30
theorem rule_db8c38cd5f79_42 (used : Nat) :
    (∃ r : Int, check_db8c38cd5f79_42 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_db8c38cd5f79_42 .day 29, check_db8c38cd5f79_42 .day 30, check_db8c38cd5f79_42 .day 31, check_db8c38cd5f79_42 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第五十五条　投标人或者其他利害关系人发现招标投标活动存在违法行为的，可以自知道或者应当知道之日起十日内向有关行政监督部门投诉；属于国家工作人员违法违纪的，可以向监察机关投诉。投诉应当有明确的请求和必要的证明材料。
招标人发现投标人、受托的招标代理机构及评标专家存在违法行为的，或者认为其自身在招标过程中的合法权益受到非法干涉或者侵犯的，有权向有关人民政府或者有关行政监督部门举报或者投诉。
日数余量 · 「自知道或者应当知道之日起十日内」
-/
def check_db8c38cd5f79_55 := remaining .day 10
theorem rule_db8c38cd5f79_55 (used : Nat) :
    (∃ r : Int, check_db8c38cd5f79_55 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_db8c38cd5f79_55 .day 9, check_db8c38cd5f79_55 .day 10, check_db8c38cd5f79_55 .day 11, check_db8c38cd5f79_55 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第五十六条　有关行政监督部门应当自收到投诉或者举报之日起三个工作日内，作出是否受理的决定。决定受理的，应当及时进行调查、核实和处理，并自受理投诉之日起三十个工作日内作出书面处理决定，将结果及时告知投诉人或者举报人；不受理的应当书面通知投诉人或者举报人并说明理由。需要检验、检测、鉴定、专家评审的，所需时间不计算在内。
工作日数余量 · 「自收到投诉或者举报之日起三个工作日内」
-/
def check_db8c38cd5f79_56 := remaining .workday 3
theorem rule_db8c38cd5f79_56 (used : Nat) :
    (∃ r : Int, check_db8c38cd5f79_56 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_db8c38cd5f79_56 .workday 2, check_db8c38cd5f79_56 .workday 3, check_db8c38cd5f79_56 .workday 4, check_db8c38cd5f79_56 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第六十三条　招标人在发布招标公告、发出投标邀请书、售出招标文件或者资格预审文件后终止招标，应当及时退还所收取的资格预审文件、招标文件的费用，以及所收取的投标保证金及银行同期存款利息，由有关行政监督部门视其情节轻重可以处一万元以上三万元以下的罚款；给潜在投标人或者投标人造成损失的，应当依法赔偿损失。对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_db8c38cd5f79_63 := inBand 1000000 3000000
theorem rule_db8c38cd5f79_63 (fen : Nat) :
    check_db8c38cd5f79_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_db8c38cd5f79_63 999999, check_db8c38cd5f79_63 1000000, check_db8c38cd5f79_63 3000000, check_db8c38cd5f79_63 3000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第六十四条　招标人违反本办法第二十三条第二款规定，以行政手段或者其他不合理方式限制投标人数量的，由有关行政监督部门责令限期改正，视其情节轻重，可以处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def check_db8c38cd5f79_64 := inBand 3000000 5000000
theorem rule_db8c38cd5f79_64 (fen : Nat) :
    check_db8c38cd5f79_64 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_db8c38cd5f79_64 2999999, check_db8c38cd5f79_64 3000000, check_db8c38cd5f79_64 5000000, check_db8c38cd5f79_64 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第六十五条　招标人有下列行为之一的，由有关行政监督部门给予警告，视其情节轻重，可以处五万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）泄露标底的；
（二）泄露投标人商业秘密的；
（三）泄露评标委员会成员名单的；
（四）依法应当公开招标而擅自采用邀请招标方式的。
前款所列行为，影响中标结果，并且中标人为前款所列行为的受益人的，中标无效。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_db8c38cd5f79_65 := inBand 5000000 10000000
theorem rule_db8c38cd5f79_65 (fen : Nat) :
    check_db8c38cd5f79_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_db8c38cd5f79_65 4999999, check_db8c38cd5f79_65 5000000, check_db8c38cd5f79_65 10000000, check_db8c38cd5f79_65 10000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文
第二十六条　教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者低聘、解聘、辞退：
（一）在年度考核中，连续两年被确定为不合格的；
（二）旷工或者未经批准逾期不归连续超过十五日，或者一年内累计超过三十日的。
任一情形 · 「教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者低聘、解聘、辞退：」
-/
def check_653be1cb680f_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_653be1cb680f_26 (x1 x2 : Bool) :
    check_653be1cb680f_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_653be1cb680f_26]
example : (check_653be1cb680f_26 false false, check_653be1cb680f_26 false true, check_653be1cb680f_26 true false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第十八条　村民委员会实行村务公开制度。下列事项应当及时公布，接受村民的监督：
（一）由村民会议、村民代表会议讨论决定的事项及其实施情况；
（二）国家计划生育政策的落实方案及其执行情况；
（三）政府拨付和接受社会捐赠的救灾救助、补贴补助等资金、物资的管理使用情况；
（四）集体经济组织土地承包和经营权的流转、调整情况；
（五）农村最低生活保障、五保供养、农村医疗救助等社会保障的享受对象、标准；
（六）征地补偿费的收支情况；
（七）村集体财务收支情况；
（八）民主评议村民委员会成员以及其他村务管理人员情况；
（九）村民委员会协助人民政府开展工作的情况；
（十）涉及本村村民利益，村民普遍关心的其他事项。
前款规定事项中，一般事项至少每季度公布一次；集体财务往来较多的，财务收支情况应当每月公布一次；涉及村民利益的重大事项应当随时公布。
定期公开的村务应当在每季度、每月结束后十日内公布，随时公开的村务应当在公开事项发生之日起三日内公布。
公布事项中涉及村民个人隐私的，村民委员会应当采取适当方式予以保护。
日数余量 · 「十日内」
-/
def check_a76189e16ff2_18 := remaining .day 10
theorem rule_a76189e16ff2_18 (used : Nat) :
    (∃ r : Int, check_a76189e16ff2_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a76189e16ff2_18 .day 9, check_a76189e16ff2_18 .day 10, check_a76189e16ff2_18 .day 11, check_a76189e16ff2_18 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文
第六条　准备结婚的男女，经婚前医学检查，一方有下列情形之一的，医师应当提出医学意见，准备结婚的男女双方应当暂缓结婚：
（一）患指定传染病在传染期内的；
（二）患精神分裂症、躁狂抑郁型精神病以及其他重型精神病在发病期内的。
任一情形 · 「准备结婚的男女，经婚前医学检查，一方有下列情形之一的，医师应当提出医学意见，准备结婚的男女双方应当暂缓结婚：」
-/
def check_930992925cd6_6 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_930992925cd6_6 (x1 x2 : Bool) :
    check_930992925cd6_6 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_930992925cd6_6]
example : (check_930992925cd6_6 false false, check_930992925cd6_6 false true, check_930992925cd6_6 true false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文
第十三条　经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：
（一）胎儿患严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）因患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的。
任一情形 · 「经产前诊断，有下列情形之一的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见：」
-/
def check_930992925cd6_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_930992925cd6_13 (x1 x2 x3 : Bool) :
    check_930992925cd6_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_930992925cd6_13, and_assoc]
example : (check_930992925cd6_13 false false false, check_930992925cd6_13 false false true, check_930992925cd6_13 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文
第二十三条　公民对依法许可的医疗、保健机构出具的婚前医学检查、遗传病诊断、产前诊断结果持有异议的，可以在接到检查或者诊断结果之日起十五日内，向出具结果的医疗、保健机构所在地县级或者设区的市级的医学技术鉴定委员会申请医学技术鉴定。公民对鉴定意见不服的，可以在收到鉴定意见之日起十五日内向上一级医学技术鉴定委员会申请再鉴定。
医学技术鉴定委员会应当在接到鉴定申请之日起三十日内作出医学技术鉴定意见，并及时通知申请人。
日数余量 · 「三十日内」
-/
def check_930992925cd6_23 := remaining .day 30
theorem rule_930992925cd6_23 (used : Nat) :
    (∃ r : Int, check_930992925cd6_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_930992925cd6_23 .day 29, check_930992925cd6_23 .day 30, check_930992925cd6_23 .day 31, check_930992925cd6_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文
第十三条　在气象探测环境保护范围内禁止下列危害气象探测环境的行为：
（一）设置障碍物、进行爆破和采石；
（二）设置影响气象探测设施工作效能的高频电磁辐射装置；
（三）从事其他影响气象探测的行为。
禁止行为 · 「在气象探测环境保护范围内禁止下列危害气象探测环境的行为：」
-/
def check_f9cd050fb1b9_13 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f9cd050fb1b9_13 (x1 x2 x3 : Bool) :
    check_f9cd050fb1b9_13 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f9cd050fb1b9_13, and_assoc]
example : (check_f9cd050fb1b9_13 false false false, check_f9cd050fb1b9_13 false false true, check_f9cd050fb1b9_13 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第八条　有下列情形之一的单位和个人，由县级以上人民政府给予表彰、奖励：
（一）预防和治理水土流失取得显著成绩的；
（二）热心水土保持事业，支持和推动水土保持工作有突出贡献的；
（三）在水土保持监测、知识普及与教育、科学研究和科研成果推广中成绩突出的。
任一情形 · 「有下列情形之一的单位和个人，由县级以上人民政府给予表彰、奖励：」
-/
def check_9635c3aa9001_8 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9635c3aa9001_8 (x1 x2 x3 : Bool) :
    check_9635c3aa9001_8 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9635c3aa9001_8, and_assoc]
example : (check_9635c3aa9001_8 false false false, check_9635c3aa9001_8 false false true, check_9635c3aa9001_8 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第三十八条　水行政主管部门或者其他有关部门及其工作人员，有下列情形之一的，由有关部门按照管辖权限对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不依法作出行政许可决定或者办理批准文件的；
（二）发现违法行为或者接到对违法行为的举报不予查处的；
（三）其他未依照本办法规定履行职责的。
任一情形 · 「水行政主管部门或者其他有关部门及其工作人员，有下列情形之一的，由有关部门按照管辖权限对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_9635c3aa9001_38 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_9635c3aa9001_38 (x1 x2 x3 : Bool) :
    check_9635c3aa9001_38 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_9635c3aa9001_38, and_assoc]
example : (check_9635c3aa9001_38 false false false, check_9635c3aa9001_38 false false true, check_9635c3aa9001_38 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第三十九条　违反本办法第十六条第二款规定，在崩塌、滑坡危险区或者泥石流易发区从事取土、挖砂、采石等可能造成水土流失活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并按照取土、挖砂、采石的数量处以罚款：
（一）对个人取土、挖砂、采石累计二十立方米以下的，处一千元的罚款；二十立方米以上五十立方米以下的，处一千元以上三千元以下的罚款；五十立方米以上的，处三千元以上一万元以下的罚款。
（二）对单位取土、挖砂、采石累计一百立方米以下的，处二万元的罚款；一百立方米以上一千立方米以下的，处二万元以上十万元以下的罚款；一千立方米以上的，处十万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def check_9635c3aa9001_39 := inBand 100000 300000
theorem rule_9635c3aa9001_39 (fen : Nat) :
    check_9635c3aa9001_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_9635c3aa9001_39 99999, check_9635c3aa9001_39 100000, check_9635c3aa9001_39 300000, check_9635c3aa9001_39 300001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第四十条　违反本办法第十七条、第十九条规定，在禁止开垦、开发的植物保护带内开垦、开发或者在二十五度以上陡坡地开垦种植农作物的，由县级以上人民政府水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦或者开发面积，可以处以罚款：
（一）对个人开垦、开发面积一千平方米以下的，处每平方米一元的罚款；一千平方米以上五千平方米以下的，处每平方米一元以上一点五元以下的罚款；五千平方米以上的，处每平方米一点五元以上二元以下的罚款。
（二）对单位开垦、开发面积在一万平方米以下的，处每平方米二元的罚款；一万平方米以上五万平方米以下的，处每平方米二元以上五元以下的罚款；五万平方米以上的，处每平方米五元以上十元以下的罚款。
违反本办法规定，毁林开垦的，依照《中华人民共和国森林法》的有关规定处罚。
罚款区间 · 「二元以上五元以下的罚款」
-/
def check_9635c3aa9001_40 := inBand 200 500
theorem rule_9635c3aa9001_40 (fen : Nat) :
    check_9635c3aa9001_40 fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 300 :=
  offset_iff 200 500 fen (by decide)
example : (check_9635c3aa9001_40 199, check_9635c3aa9001_40 200, check_9635c3aa9001_40 500, check_9635c3aa9001_40 501) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第四十二条　违反本办法第二十三条规定，水土保持设施未经验收或者验收不合格将生产建设项目投产使用的，由县级以上人民政府水行政主管部门责令停止生产或者使用，直至验收合格，并按照下列规定处以罚款：
（一）水土保持设施未经验收，生产建设项目投产使用的，处五万元以上五十万元以下的罚款；
（二）水土保持设施验收不合格，生产建设项目投产使用的，处二十万元以上五十万元以下的罚款；
（三）拒不验收水土保持设施的生产建设项目，处四十万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_9635c3aa9001_42 := inBand 5000000 50000000
theorem rule_9635c3aa9001_42 (fen : Nat) :
    check_9635c3aa9001_42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_9635c3aa9001_42 4999999, check_9635c3aa9001_42 5000000, check_9635c3aa9001_42 50000000, check_9635c3aa9001_42 50000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第四十三条　违反本办法第三十一条规定，在水土保持方案确定的专门存放地以外的区域倾倒砂、石、土、矸石、尾矿、废渣等的，由县级以上人民政府水行政主管部门责令停止违法行为，限期清理，并按照倾倒数量处以罚款：
（一）倾倒数量累计在五十立方米以下的，处每立方米十元的罚款；
（二）倾倒数量累计在五十立方米以上五百立方米以下的，处每立方米十元以上十五元以下的罚款；
（三）倾倒数量累计在五百立方米以上的，处每立方米十五元以上二十元以下的罚款。
逾期仍不清理的，县级以上人民政府水行政主管部门可以指定有清理能力的单位代为清理，所需费用由违法行为人承担。
罚款区间 · 「十元以上十五元以下的罚款」
-/
def check_9635c3aa9001_43 := inBand 1000 1500
theorem rule_9635c3aa9001_43 (fen : Nat) :
    check_9635c3aa9001_43 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 500 :=
  offset_iff 1000 1500 fen (by decide)
example : (check_9635c3aa9001_43 999, check_9635c3aa9001_43 1000, check_9635c3aa9001_43 1500, check_9635c3aa9001_43 1501) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第二十二条　经营者采用网络、电视、电话、邮购等方式销售商品，消费者有权自收到商品之日起七日内退货，且无需说明理由，但下列商品除外：
（一）消费者定作的；
（二）鲜活易腐的；
（三）在线下载或者消费者拆封的音像制品、计算机软件等数字化商品；
（四）交付的报纸、期刊；
（五）药品。
除前款所列商品外，其他根据商品性质不宜退货的商品，经营者应当通过显著方式告知消费者，并设置提示程序，采取措施或者技术手段，供消费者进行确认。经消费者在购买结算前确认的，不适用无理由退货。
消费者退货的商品应当完好，该次消费获得奖品、赠品的，应当同时返还奖品、赠品或者等值价款。经营者应当自收到退回商品之日起七日内返还消费者支付的商品价款。退回商品的运费由消费者承担；经营者和消费者另有约定的，按照约定。
消费者为检查、试用商品而拆封且商品本身不污损的，属于前款规定的商品完好。
日数余量 · 「自收到商品之日起七日内」
-/
def check_35382b1984c0_22 := remaining .day 7
theorem rule_35382b1984c0_22 (used : Nat) :
    (∃ r : Int, check_35382b1984c0_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_35382b1984c0_22 .day 6, check_35382b1984c0_22 .day 7, check_35382b1984c0_22 .day 8, check_35382b1984c0_22 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第三十六条　有下列情形之一，消费者可以根据有关法律、法规的规定要求从事开发建设商品房的经营者退房、赔偿损失：
（一）未取得预售许可证预售商品房的；
（二）房屋套内面积或者建筑面积小于合同约定的面积，面积误差比绝对值超过百分之三的；
（三）违反合同约定擅自变更房屋选址、结构、户型、层高、朝向、楼层、配套设施、装修标准的；
（四）交房时间比合同约定时间迟延，经催告后在三个月的合理期限内仍未履行的；
（五）房屋已设定抵押未事先告知消费者的，或者房屋已经出卖给第三人，以及故意隐瞒所售房屋为拆迁补偿安置房屋的事实的；
（六）超过合同约定或者法律、法规规定办理房屋产权登记的期限一年，由于经营者的原因无法办理产权登记的；
（七）因房屋质量问题严重影响正常居住使用的。
任一情形 · 「有下列情形之一，消费者可以根据有关法律、法规的规定要求从事开发建设商品房的经营者退房、赔偿损失：」
-/
def check_35382b1984c0_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_35382b1984c0_36 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_35382b1984c0_36 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_35382b1984c0_36, and_assoc]
example : (check_35382b1984c0_36 false false false false false false false, check_35382b1984c0_36 false false false false false false true, check_35382b1984c0_36 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第四十七条　市场监督管理及其他有关部门在查处违法经营案件的行政执法过程中，发现经营者的违法经营行为不属于本部门行政执法范畴的，应当及时将案件移送有执法权的其他行政主管部门；有执法权的行政主管部门对移送的违法经营案件应当依法立案调查处理，并在案件处理结束后十五日内，将调查处理结果书面反馈给移送案件的行政主管部门。
日数余量 · 「十五日内」
-/
def check_35382b1984c0_47 := remaining .day 15
theorem rule_35382b1984c0_47 (used : Nat) :
    (∃ r : Int, check_35382b1984c0_47 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_35382b1984c0_47 .day 14, check_35382b1984c0_47 .day 15, check_35382b1984c0_47 .day 16, check_35382b1984c0_47 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第四十八条　市场监督管理及其他有关部门应当建立涉嫌违法经营行为投诉、举报、通报案件登记制度，将消费者投诉、举报或者消费者组织通报的涉嫌违法经营行为登记入册。对符合立案条件的，及时立案调查处理，依法打击违法经营行为，保护消费者的合法权益，并在案件调查处理结束后十五日内，以书面等形式将调查处理结果反馈给投诉、举报人或者通报情况的消费者组织；对不符合立案条件的，应当在受理后十五日内以书面等形式告知投诉、举报人或者通报情况的消费者组织；对需要补充材料的，应当自受理之日起三日内告知投诉、举报人或者消费者组织。
日数余量 · 「自受理之日起三日内」
-/
def check_35382b1984c0_48 := remaining .day 3
theorem rule_35382b1984c0_48 (used : Nat) :
    (∃ r : Int, check_35382b1984c0_48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_35382b1984c0_48 .day 2, check_35382b1984c0_48 .day 3, check_35382b1984c0_48 .day 4, check_35382b1984c0_48 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第六十三条　消费者权益保护委员会应当制定消费投诉受理制度。在收到消费者投诉后七个工作日内作出是否受理的决定，并及时告知消费者。
对于应当由其他消费者组织或者有关部门处理的，转送给其他消费者组织或者有关部门处理，并告知消费者。
工作日数余量 · 「七个工作日内」
-/
def check_35382b1984c0_63 := remaining .workday 7
theorem rule_35382b1984c0_63 (used : Nat) :
    (∃ r : Int, check_35382b1984c0_63 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_35382b1984c0_63 .workday 6, check_35382b1984c0_63 .workday 7, check_35382b1984c0_63 .workday 8, check_35382b1984c0_63 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第六十四条　消费者权益保护委员会对消费者投诉的案件进行调查、调解，应当在受理投诉后三十日内完成，疑难、复杂的投诉案件，调查、调解时间可以适当延长，但延长时间不得超过三十日。
消费者权益保护委员会进行调查、调解，应当有两人以上，情节简单的也可以安排一人。
日数余量 · 「三十日内」
-/
def check_35382b1984c0_64 := remaining .day 30
theorem rule_35382b1984c0_64 (used : Nat) :
    (∃ r : Int, check_35382b1984c0_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_35382b1984c0_64 .day 29, check_35382b1984c0_64 .day 30, check_35382b1984c0_64 .day 31, check_35382b1984c0_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第六十五条　消费者就消费者权益争议向有关行政主管部门投诉的，有关行政主管部门收到投诉后，应当在七个工作日内予以处理并告知消费者。消费争议双方同意调解的，有关行政主管部门应当组织调解，并在受理消费者投诉之日起六十日内终结调解。达成调解协议的，有关行政主管部门应当制作调解协议书；未能达成调解协议的，终止调解。
有关行政主管部门发现经营者有涉嫌违法行为的，应当依法作出处理决定；经营者的违法行为造成消费者损失的，有关行政主管部门应当督促经营者对消费者依法承担赔偿损失等民事责任。
工作日数余量 · 「七个工作日内」
-/
def check_35382b1984c0_65 := remaining .workday 7
theorem rule_35382b1984c0_65 (used : Nat) :
    (∃ r : Int, check_35382b1984c0_65 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_35382b1984c0_65 .workday 6, check_35382b1984c0_65 .workday 7, check_35382b1984c0_65 .workday 8, check_35382b1984c0_65 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第七十二条　经营者有下列情形之一，其他有关法律、法规对行政处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门责令改正，情节轻微的，可以单处或者并处警告、一千元以上一万元以下罚款；情节严重的，可以单处或者并处一万元以上五万元以下罚款、责令停业整顿：
（一）违反本办法第十四条第三款规定，强制或者误导消费者交易的；
（二）违反本办法第十八条第二款规定，未审验场内经营者的经营证照的；
（三）违反本办法第二十七条第二款规定，收取包厢费、开瓶费、餐具消毒费等不合理费用的；
（四）违反本办法第二十八条规定，使用伪劣美容美发用品或者违法从事医疗美容服务的；
（五）违反本办法第三十九条规定，侵害受教育者合法权益的。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_35382b1984c0_72 := inBand 100000 1000000
theorem rule_35382b1984c0_72 (fen : Nat) :
    check_35382b1984c0_72 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_35382b1984c0_72 99999, check_35382b1984c0_72 100000, check_35382b1984c0_72 1000000, check_35382b1984c0_72 1000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第七十三条　在查处侵害消费者合法权益案件过程中，经营者有下列行为之一的，有关行政主管部门可以对经营者从轻或者减轻处罚：
（一）主动赔偿消费者或者受害人损失的；
（二）积极履行有关行政主管部门和消费者组织主持调解达成的调解协议的；
（三）法律、法规规定的其他情形。
任一情形 · 「在查处侵害消费者合法权益案件过程中，经营者有下列行为之一的，有关行政主管部门可以对经营者从轻或者减轻处罚：」
-/
def check_35382b1984c0_73 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_35382b1984c0_73 (x1 x2 x3 : Bool) :
    check_35382b1984c0_73 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_35382b1984c0_73, and_assoc]
example : (check_35382b1984c0_73 false false false, check_35382b1984c0_73 false false true, check_35382b1984c0_73 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文
第二十一条　煤矿企业、煤炭经营企业应当依法经营、公平竞争，禁止下列经营行为：
（一）采取掺杂、掺假、以次充好、数量短缺等欺诈手段；
（二）违反国家有关价格的规定，哄抬煤价或者低价倾销；
（三）违反国家有关税收的规定，偷漏税款；
（四）违反法律、行政法规规定的其他行为。
禁止行为 · 「煤矿企业、煤炭经营企业应当依法经营、公平竞争，禁止下列经营行为：」
-/
def check_837e4969f6ce_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_837e4969f6ce_21 (x1 x2 x3 x4 : Bool) :
    check_837e4969f6ce_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_837e4969f6ce_21, and_assoc]
example : (check_837e4969f6ce_21 false false false false, check_837e4969f6ce_21 false false false true, check_837e4969f6ce_21 true false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文
第二十九条　违反本办法第十一条第一款的规定，开采保安煤柱或者采用危及相邻煤矿生产安全的危险方法进行采矿作业的，由省煤矿安全监察机构责令停止作业，由煤炭管理部门没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，处五千元以上三万元以下的罚款；构成犯罪的，由司法机关依法追究刑事责任；造成损失的，依法承担赔偿责任。
违反本办法第十一条第二款的规定，擅自改建、扩建煤矿或者变更煤矿设计生产能力的，由煤炭管理等有关部门责令停止违法行为，限期改正，可以并处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_837e4969f6ce_29 := inBand 500000 3000000
theorem rule_837e4969f6ce_29 (fen : Nat) :
    check_837e4969f6ce_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_837e4969f6ce_29 499999, check_837e4969f6ce_29 500000, check_837e4969f6ce_29 3000000, check_837e4969f6ce_29 3000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文
第三十条　凡重伤以上事故，组织事故调查的部门应当在事故发生之日起六十日内，向具有管辖权的矿山安全监管部门报送《职工伤亡事故调查报告》。矿山事故调查处理工作应当在事故发生之日起九十日内结案，特殊情况不得超过一百八十日。
矿山伤亡事故经审批结案后，由发生事故的企业及其行业管理部门根据事故结案意见和防范措施建议进行处理，并应当公布处理结果。矿山安全监管部门对事故处理决定的执行情况实施监督检查。
日数余量 · 「六十日内」
-/
def check_ff68e9000a86_30 := remaining .day 60
theorem rule_ff68e9000a86_30 (used : Nat) :
    (∃ r : Int, check_ff68e9000a86_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_ff68e9000a86_30 .day 59, check_ff68e9000a86_30 .day 60, check_ff68e9000a86_30 .day 61, check_ff68e9000a86_30 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文
第四十二条　养老机构应当与接受服务的老年人或者其代理人签订服务协议，明确双方的权利、义务。
养老机构不得有下列行为：
（一）不与老年人或者其代理人签订服务协议，或者协议不符合国家和本省有关规定的；
（二）不按照国家和省有关标准和规定开展养老服务的；
（三）向县级以上人民政府民政、消防救援、市场监督管理、药品监督管理等部门隐瞒有关情况、提供虚假材料或者拒绝提供真实材料的；
（四）利用养老机构的房屋、场地、设施开展与养老服务宗旨无关的活动的；
（五）擅自暂停或者终止养老服务的；
（六）歧视、侮辱、虐待或者遗弃老年人以及其他侵犯老年人合法权益的；
（七）其他侵害老年人权益的行为。
禁止行为 · 「养老机构不得有下列行为：」
-/
def check_a0a3e8b3a550_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a0a3e8b3a550_42 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a0a3e8b3a550_42 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a0a3e8b3a550_42, and_assoc]
example : (check_a0a3e8b3a550_42 false false false false false false false, check_a0a3e8b3a550_42 false false false false false false true, check_a0a3e8b3a550_42 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第二十二条　申请机动车驾驶证应当提供真实、合法、有效的证明、凭证，并符合国家规定的条件。机动车驾驶证档案记载的机动车驾驶人信息发生变化的，机动车驾驶人应当在信息变化后的三十日内向公安机关交通管理部门备案。
日数余量 · 「三十日内」
-/
def check_618dfc6ecd17_22 := remaining .day 30
theorem rule_618dfc6ecd17_22 (used : Nat) :
    (∃ r : Int, check_618dfc6ecd17_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_618dfc6ecd17_22 .day 29, check_618dfc6ecd17_22 .day 30, check_618dfc6ecd17_22 .day 31, check_618dfc6ecd17_22 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第六十条　公安机关交通管理部门在处理交通事故时，因收集证据的需要，可以扣留事故车辆、逃逸嫌疑车辆。
公安机关交通管理部门扣留车辆的，应当当场向当事人出具凭证，并妥善保管，在检验鉴定结论确定之日起五日内通知当事人领取。
日数余量 · 「五日内」
-/
def check_618dfc6ecd17_60 := remaining .day 5
theorem rule_618dfc6ecd17_60 (used : Nat) :
    (∃ r : Int, check_618dfc6ecd17_60 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_618dfc6ecd17_60 .day 4, check_618dfc6ecd17_60 .day 5, check_618dfc6ecd17_60 .day 6, check_618dfc6ecd17_60 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第六十一条　对交通事故车辆及其行驶速度、痕迹、物品以及现场的道路状况等需要进行一般性认定的，公安机关交通管理部门可以指派本部门专业人员进行。需要进行检验、鉴定的，应当在勘验、检查现场之日起三日内委托具备相关资格的鉴定机构进行鉴定。
日数余量 · 「三日内」
-/
def check_618dfc6ecd17_61 := remaining .day 3
theorem rule_618dfc6ecd17_61 (used : Nat) :
    (∃ r : Int, check_618dfc6ecd17_61 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_618dfc6ecd17_61 .day 2, check_618dfc6ecd17_61 .day 3, check_618dfc6ecd17_61 .day 4, check_618dfc6ecd17_61 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第六十四条　公安机关交通管理部门应当在现场调查之日起十日内制作交通事故认定书。对需要进行检验、鉴定的，应当在检验、鉴定结果确定之日起五日内制作交通事故认定书。
交通事故认定书应当载明下列内容：
（一）交通事故当事人、车辆、道路和交通环境的基本情况；
（二）交通事故的发生经过；
（三）交通事故证据及事故形成原因的分析；
（四）当事人导致交通事故的过错及责任或者意外原因；
（五）作出交通事故认定的公安机关交通管理部门名称和日期。
日数余量 · 「十日内」
-/
def check_618dfc6ecd17_64 := remaining .day 10
theorem rule_618dfc6ecd17_64 (used : Nat) :
    (∃ r : Int, check_618dfc6ecd17_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_618dfc6ecd17_64 .day 9, check_618dfc6ecd17_64 .day 10, check_618dfc6ecd17_64 .day 11, check_618dfc6ecd17_64 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十二条　行人有下列行为之一的，处十元罚款：
（一）通过路口或者横过道路，不走人行横道或者过街设施的；
（二）通过铁路道口违反法律、法规规定的。
任一情形 · 「行人有下列行为之一的，处十元罚款：」
-/
def check_618dfc6ecd17_72 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_618dfc6ecd17_72 (x1 x2 : Bool) :
    check_618dfc6ecd17_72 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_618dfc6ecd17_72]
example : (check_618dfc6ecd17_72 false false, check_618dfc6ecd17_72 false true, check_618dfc6ecd17_72 true false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十三条　行人有下列行为之一的，处二十元罚款：
（一）不按交通信号指示通行的；
（二）在道路上使用滑板、旱冰鞋等滑行工具的；
（三）在车行道上坐卧、停留、嬉闹，或者兜售、发送物品的。
任一情形 · 「行人有下列行为之一的，处二十元罚款：」
-/
def check_618dfc6ecd17_73 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_618dfc6ecd17_73 (x1 x2 x3 : Bool) :
    check_618dfc6ecd17_73 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_618dfc6ecd17_73, and_assoc]
example : (check_618dfc6ecd17_73 false false false, check_618dfc6ecd17_73 false false true, check_618dfc6ecd17_73 true false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十四条　行人有下列行为之一的，处五十元罚款：
（一）跨越或者倚坐道路隔离设施的；
（二）不给执行紧急任务的警车、消防车、救护车、工程救险车让行的；
（三）扒车、强行拦车、追车、抛物击车的；
（四）进入高速公路、城市快速路的。
任一情形 · 「行人有下列行为之一的，处五十元罚款：」
-/
def check_618dfc6ecd17_74 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_618dfc6ecd17_74 (x1 x2 x3 x4 : Bool) :
    check_618dfc6ecd17_74 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_618dfc6ecd17_74, and_assoc]
example : (check_618dfc6ecd17_74 false false false false, check_618dfc6ecd17_74 false false false true, check_618dfc6ecd17_74 true false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十五条　乘车人有下列行为之一的，处十元罚款：
（一）不按规定使用安全带的；
（二）在机动车行驶中将身体任何部分伸出车外的。
任一情形 · 「乘车人有下列行为之一的，处十元罚款：」
-/
def check_618dfc6ecd17_75 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_618dfc6ecd17_75 (x1 x2 : Bool) :
    check_618dfc6ecd17_75 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_618dfc6ecd17_75]
example : (check_618dfc6ecd17_75 false false, check_618dfc6ecd17_75 false true, check_618dfc6ecd17_75 true false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十六条　乘车人有下列行为之一的，处二十元罚款：
（一）乘坐摩托车不按规定戴摩托车专用安全头盔或者乘坐两轮摩托车不正向骑坐的；
（二）向车外抛洒物品的；
（三）在机动车道上拦乘机动车的；
（四）在机动车道上从机动车左侧上下车或者开关车门妨碍其他车辆和行人通行的；
（五）机动车在高速公路、城市快速路上发生故障难以移动时，不按规定转移到安全地点的；
（六）有影响、干扰安全驾驶行为的。
任一情形 · 「乘车人有下列行为之一的，处二十元罚款：」
-/
def check_618dfc6ecd17_76 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_618dfc6ecd17_76 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_618dfc6ecd17_76 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_618dfc6ecd17_76, and_assoc]
example : (check_618dfc6ecd17_76 false false false false false false, check_618dfc6ecd17_76 false false false false false true, check_618dfc6ecd17_76 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十七条　乘车人有下列行为之一的，处三十元罚款：
（一）机动车行驶中跳车的；
（二）在高速公路上不按规定使用安全带的。
任一情形 · 「乘车人有下列行为之一的，处三十元罚款：」
-/
def check_618dfc6ecd17_77 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_618dfc6ecd17_77 (x1 x2 : Bool) :
    check_618dfc6ecd17_77 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_618dfc6ecd17_77]
example : (check_618dfc6ecd17_77 false false, check_618dfc6ecd17_77 false true, check_618dfc6ecd17_77 true false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第七十九条　非机动车驾驶人有下列行为之一的，处十元罚款：
（一）不避让正在作业的道路养护车、工程作业车的；
（二）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车时双手离把或者手中持物的；
（三）在道路上学习驾驶非机动车的；
（四）不在规定地点停车或者停车妨碍其他车辆和行人通行的。
任一情形 · 「非机动车驾驶人有下列行为之一的，处十元罚款：」
-/
def check_618dfc6ecd17_79 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_618dfc6ecd17_79 (x1 x2 x3 x4 : Bool) :
    check_618dfc6ecd17_79 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_618dfc6ecd17_79, and_assoc]
example : (check_618dfc6ecd17_79 false false false false, check_618dfc6ecd17_79 false false false true, check_618dfc6ecd17_79 true false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十一条　非机动车驾驶人有下列行为之一的，处三十元罚款：
（一）不按交通信号指示通行的；
（二）横过机动车道不按法律、法规规定通过的；
（三）违反非机动车限制通行、禁止通行规定的；
（四）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车扶身并行、互相追逐或者曲折竞驶的；
（五）在受阻路段借道行驶后不迅速驶回非机动车道的。
任一情形 · 「非机动车驾驶人有下列行为之一的，处三十元罚款：」
-/
def check_618dfc6ecd17_81 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_618dfc6ecd17_81 (x1 x2 x3 x4 x5 : Bool) :
    check_618dfc6ecd17_81 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_618dfc6ecd17_81, and_assoc]
example : (check_618dfc6ecd17_81 false false false false false, check_618dfc6ecd17_81 false false false false true, check_618dfc6ecd17_81 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十二条　非机动车驾驶人有下列行为之一的，处五十元罚款：
（一）醉酒后驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车或者醉酒后驾驭畜力车的；
（二）不给执行紧急任务的警车、消防车、救护车、工程救险车让行的；
（三）驾驶自行车、三轮车、电动自行车、残疾人机动轮椅车等，牵引车辆、攀扶车辆或者被其他车辆牵引的；
（四）自行车、三轮车加装动力装置的；
（五）非机动车进入高速公路、城市快速路的；
（六）电动自行车、残疾人机动轮椅车在非机动车道内行驶时，时速超过十五公里的；
（七）违反规定在机动车道、人行道内行驶的；
（八）驾驶自行车、电动自行车、残疾人机动轮椅车违反规定载人的；
（九）非下肢残疾的人驾驶残疾人机动轮椅车的；
（十）逆向行驶的。
任一情形 · 「非机动车驾驶人有下列行为之一的，处五十元罚款：」
-/
def check_618dfc6ecd17_82 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_618dfc6ecd17_82 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_618dfc6ecd17_82 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_618dfc6ecd17_82, and_assoc]
example : (check_618dfc6ecd17_82 false false false false false false false false false false, check_618dfc6ecd17_82 false false false false false false false false false true, check_618dfc6ecd17_82 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十三条　机动车驾驶人有下列行为之一的，处二十元罚款：
（一）未随车携带行驶证、驾驶证的；
（二）上道路行驶的机动车未放置检验合格标志或者保险标志的；
（三）不按规定使用安全带的；
（四）驾驶摩托车不戴安全头盔的；
（五）不避让正在作业的道路养护车、工程作业车的；
（六）在驾驶室前后窗范围内悬挂、放置妨碍驾驶人视线物品的；
（七）向道路上抛洒物品的。
任一情形 · 「机动车驾驶人有下列行为之一的，处二十元罚款：」
-/
def check_618dfc6ecd17_83 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_618dfc6ecd17_83 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_618dfc6ecd17_83 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_618dfc6ecd17_83, and_assoc]
example : (check_618dfc6ecd17_83 false false false false false false false, check_618dfc6ecd17_83 false false false false false false true, check_618dfc6ecd17_83 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十四条　机动车驾驶人有下列行为之一的，处五十元罚款：
（一）不避让盲人的；
（二）以手持方式使用电话、观看电视等妨碍安全驾驶的；
（三）在道路上临时停车妨碍其他车辆、行人通行，驾驶人不在现场或者虽在现场但拒绝立即驶离的；
（四）变更车道时影响相关车道内行驶的机动车正常行驶的；
（五）使用转向灯不按法规规定的；
（六）在夜间没有路灯、照明不良或者遇有雾、雨、雪、沙尘、冰雹等低能见度情况下行驶时，不按法律、法规规定使用车灯的；
（七）机动车在道路上发生故障或者事故，不按法律、法规规定处置的。
任一情形 · 「机动车驾驶人有下列行为之一的，处五十元罚款：」
-/
def check_618dfc6ecd17_84 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_618dfc6ecd17_84 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_618dfc6ecd17_84 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_618dfc6ecd17_84, and_assoc]
example : (check_618dfc6ecd17_84 false false false false false false false, check_618dfc6ecd17_84 false false false false false false true, check_618dfc6ecd17_84 true false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十八条　在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处一百元罚款：
（一）不按规定使用安全带的；
（二）车速低于法律规定的最低限速的；
（三）不按法律、法规规定驶入或者驶离高速公路的；
（四）不按法律、法规规定与同车道前车保持距离的；
（五）通过施工作业路段，不减速行驶的；
（六）机动车在高速公路上遇交通阻塞停车时，车上人员在行驶车道内活动、逗留，或者驾驶人在夜间未开启危险报警闪光灯、示廓灯和前后位灯。
任一情形 · 「在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处一百元罚款：」
-/
def check_618dfc6ecd17_88 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_618dfc6ecd17_88 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_618dfc6ecd17_88 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_618dfc6ecd17_88, and_assoc]
example : (check_618dfc6ecd17_88 false false false false false false, check_618dfc6ecd17_88 false false false false false true, check_618dfc6ecd17_88 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第八十九条　在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处二百元罚款：
（一）驾驶拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车、低速载货汽车、三轮汽车以及其他设计最高时速低于七十公里的机动车进入高速公路的；
（二）发生故障或者交通事故，不按规定使用危险报警闪光灯、设置警告标志的；
（三）遇有低能见度气象条件时，不遵守法律、法规规定行驶的；
（四）倒车、逆行、穿越中央分隔带掉头或者在车道内停车的；
（五）在匝道、加速车道或者减速车道上超车的；
（六）骑、轧车行道分界线或者在路肩上行驶的；
（七）非紧急情况时在应急车道行驶或者停车的；
（八）试车或者学习驾驶机动车的；
（九）在高速公路上驾驶的载货汽车车厢载人的。
任一情形 · 「在高速公路或者城市快速路上，机动车驾驶人有下列行为之一的，处二百元罚款：」
-/
def check_618dfc6ecd17_89 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_618dfc6ecd17_89 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_618dfc6ecd17_89 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_618dfc6ecd17_89, and_assoc]
example : (check_618dfc6ecd17_89 false false false false false false false false false, check_618dfc6ecd17_89 false false false false false false false false true, check_618dfc6ecd17_89 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第九十五条　公路客运车辆载客超过额定乘员百分之二十以下的，处二百元以上四百元以下罚款；超过额定乘员百分之二十的，处五百元罚款；超过额定乘员百分之二十以上，每增加百分之十的，加处二百元罚款，但最高罚款数额不得超过二千元。情节严重的，公安机关交通管理部门可以依法扣留机动车。
公路客运车辆违反规定载货的，处五百元以上以一千元以下罚款。运输单位的车辆有本条第一款、第二款规定行为之一的，经处罚不改的，对直接负责的主管人员处二千元以上四千元以下罚款。
罚款区间 · 「二百元以上四百元以下罚款」
-/
def check_618dfc6ecd17_95 := inBand 20000 40000
theorem rule_618dfc6ecd17_95 (fen : Nat) :
    check_618dfc6ecd17_95 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 20000 :=
  offset_iff 20000 40000 fen (by decide)
example : (check_618dfc6ecd17_95 19999, check_618dfc6ecd17_95 20000, check_618dfc6ecd17_95 40000, check_618dfc6ecd17_95 40001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第九十六条　货运机动车超过核定载质量百分之三十以下的，处二百元元以上四百元以下罚款；超过核定载质量百分之三十的，处五百元罚款；超过核定载质量百分之三十以上，每增加百分之十的，加处二百元罚款，但最高罚款数额不得超过二千元。
货运机动车违反规定载客的，处一千元以上二千元以下罚款。运输单位的车辆有本条第一款、第二款规定的行为之一的，经处罚不改的，对直接负责的主管人员处二千元以上四千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_618dfc6ecd17_96 := inBand 100000 200000
theorem rule_618dfc6ecd17_96 (fen : Nat) :
    check_618dfc6ecd17_96 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_618dfc6ecd17_96 99999, check_618dfc6ecd17_96 100000, check_618dfc6ecd17_96 200000, check_618dfc6ecd17_96 200001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第九十七条　机动车载人超过核定人数或者客运机动车违反规定载货的，处一百元以上二百元以下罚款。本办法另有具体规定的，依照具体规定处罚。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def check_618dfc6ecd17_97 := inBand 10000 20000
theorem rule_618dfc6ecd17_97 (fen : Nat) :
    check_618dfc6ecd17_97 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (check_618dfc6ecd17_97 9999, check_618dfc6ecd17_97 10000, check_618dfc6ecd17_97 20000, check_618dfc6ecd17_97 20001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第九十八条　擅自改变机动车外形、外廓尺寸、座椅、品牌标识等已登记的有关技术数据的，由公安机关交通管理部门责令恢复原状，并处三百元以上五百元以下罚款。
罚款区间 · 「三百元以上五百元以下罚款」
-/
def check_618dfc6ecd17_98 := inBand 30000 50000
theorem rule_618dfc6ecd17_98 (fen : Nat) :
    check_618dfc6ecd17_98 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 20000 :=
  offset_iff 30000 50000 fen (by decide)
example : (check_618dfc6ecd17_98 29999, check_618dfc6ecd17_98 30000, check_618dfc6ecd17_98 50000, check_618dfc6ecd17_98 50001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第九十九条　有下列行为之一的，处五百元以上一千元以下罚款：
（一）非法安装警报器、标志灯具的；
（二）强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的；
（三）违反交通管制的规定强行通行，不听劝阻的；
（四）驾驶拼装或者已达到报废标准的机动车上道路行驶的。
任一情形 · 「有下列行为之一的，处五百元以上一千元以下罚款：」
-/
def check_618dfc6ecd17_99 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_618dfc6ecd17_99 (x1 x2 x3 x4 : Bool) :
    check_618dfc6ecd17_99 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_618dfc6ecd17_99, and_assoc]
example : (check_618dfc6ecd17_99 false false false false, check_618dfc6ecd17_99 false false false true, check_618dfc6ecd17_99 true false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第一百条　有下列行为之一的，处一千元以上一千五百元以下罚款：
（一）造成交通事故后逃逸，尚不构成犯罪的；
（二）故意损毁、移动、涂改交通设施，造成危害后果，尚不构成犯罪的；
（三）非法拦截、扣留机动车辆，不听劝阻，造成交通严重阻塞或者较大财产损失的；
（四）在道路两侧及隔离带上种植树木、其他植物或者设置广告牌、管线等，遮挡路灯、交通信号灯、交通标志，妨碍安全视距，经公安机关交通管理部门责令排除妨碍，拒不执行的。
任一情形 · 「有下列行为之一的，处一千元以上一千五百元以下罚款：」
-/
def check_618dfc6ecd17_100 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_618dfc6ecd17_100 (x1 x2 x3 x4 : Bool) :
    check_618dfc6ecd17_100 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_618dfc6ecd17_100, and_assoc]
example : (check_618dfc6ecd17_100 false false false false, check_618dfc6ecd17_100 false false false true, check_618dfc6ecd17_100 true false false false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第一百零一条　使用其他车辆的机动车登记证书、号牌、行驶证、检验合格标志或者保险标志的，由公安机关交通管理部门处二千元以上五千元以下罚款。
伪造、变造或者使用伪造、变造的机动车登记证书、号牌、行驶证、驾驶证的，由公安机关交通管理部门处二千元以上五千元以下罚款。
伪造、变造或者使用伪造、变造的检验合格标志、保险标志的，由公安机关交通管理部门处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_618dfc6ecd17_101 := inBand 100000 300000
theorem rule_618dfc6ecd17_101 (fen : Nat) :
    check_618dfc6ecd17_101 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_618dfc6ecd17_101 99999, check_618dfc6ecd17_101 100000, check_618dfc6ecd17_101 300000, check_618dfc6ecd17_101 300001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第一百零三条　违反本办法第三十三条第三款规定，擅自停用停车场或者改变其用途的，由城乡规划主管部门责令限期改正，并处一万元以上五万元以下罚款；逾期不改的，责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_618dfc6ecd17_103 := inBand 1000000 5000000
theorem rule_618dfc6ecd17_103 (fen : Nat) :
    check_618dfc6ecd17_103 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_618dfc6ecd17_103 999999, check_618dfc6ecd17_103 1000000, check_618dfc6ecd17_103 5000000, check_618dfc6ecd17_103 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文
第三十三条　违反本办法规定，未取得特许猎捕证或者未按特许猎捕证规定，猎捕省级重点保护野生动物的，没收猎获物、猎捕工具和违法所得，有特许猎捕证的，吊销特许猎捕证，并按下列规定处以罚款：
（一）有猎获物的，处以相当于猎获物价值三倍以上五倍以下罚款；
（二）没有猎获物的，处以二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ef334dbfde52_33 := inBand 20000 100000
theorem rule_ef334dbfde52_33 (fen : Nat) :
    check_ef334dbfde52_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ef334dbfde52_33 19999, check_ef334dbfde52_33 20000, check_ef334dbfde52_33 100000, check_ef334dbfde52_33 100001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文
第三十四条　违反本办法规定，未取得狩猎证或者未按狩猎证规定，猎捕省保护的有益的或者有重要经济、科学研究价值的陆生野生动物的，没收猎获物和违法所得，并按下列规定处以罚款：
（一）有猎获物的，处以相当于猎获物价值一倍以上三倍以下罚款；
（二）没有猎获物的，处以一百元以上五百元以下罚款。
违反本办法规定，情节严重的，没收猎捕工具，有狩猎证的，吊销狩猎证。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_ef334dbfde52_34 := inBand 10000 50000
theorem rule_ef334dbfde52_34 (fen : Nat) :
    check_ef334dbfde52_34 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_ef334dbfde52_34 9999, check_ef334dbfde52_34 10000, check_ef334dbfde52_34 50000, check_ef334dbfde52_34 50001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文
第三十五条　违反本办法规定，在禁猎区、禁猎期或者使用禁止使用的工具、方法，猎捕省级重点和省保护的有益的或者有重要经济、科学研究价值的陆生野生动物的，没收猎获物、猎捕工具和违法所得，并按下列规定处以罚款：
（一）有猎获物的，处以相当于猎获物价值五倍以上八倍以下罚款；
（二）没有猎获物的，处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_ef334dbfde52_35 := inBand 20000 200000
theorem rule_ef334dbfde52_35 (fen : Nat) :
    check_ef334dbfde52_35 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_ef334dbfde52_35 19999, check_ef334dbfde52_35 20000, check_ef334dbfde52_35 200000, check_ef334dbfde52_35 200001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文
第三十八条　违反本办法规定，未取得驯养繁殖许可证或者超越驯养繁殖许可证规定范围驯养繁殖野生动物的，没收违法所得，情节严重的，并处没收野生动物；有驯养繁殖许可证的，吊销驯养繁殖许可证，并按下列规定罚款：
（一）属于重点保护野生动物的，处以一千元以上三千元以下罚款。
（二）属于省保护的有益的或者有重要经济、科学研究价值的陆生野生动物的，处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_ef334dbfde52_38 := inBand 100000 300000
theorem rule_ef334dbfde52_38 (fen : Nat) :
    check_ef334dbfde52_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_ef334dbfde52_38 99999, check_ef334dbfde52_38 100000, check_ef334dbfde52_38 300000, check_ef334dbfde52_38 300001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文
第十六条　在水库大坝管理范围内，禁止下列影响防洪安全的行为：
(一)乱伐林木、陡坡开荒等导致水土流失的；
(二)进行钻探、爆破、采石、取土、采矿、炸鱼以及在坝体滑木、修建码头等危害大坝安全的。
禁止行为 · 「在水库大坝管理范围内，禁止下列影响防洪安全的行为：」
-/
def check_b5d1a5ca8b9e_16 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_b5d1a5ca8b9e_16 (x1 x2 : Bool) :
    check_b5d1a5ca8b9e_16 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_b5d1a5ca8b9e_16]
example : (check_b5d1a5ca8b9e_16 false false, check_b5d1a5ca8b9e_16 false true, check_b5d1a5ca8b9e_16 true false) =
    (false, true, true) := by decide

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文
第四十七条　违反本办法第十三条规定，开发利用河道、湖泊、水库的，由水行政主管部门责令停止违法行为；影响防洪但尚可采取补救措施的，责令限期采取补救措施，可处一万元以上五万元以下罚款；严重影响防洪的，责令限期拆除，可处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b5d1a5ca8b9e_47 := inBand 1000000 5000000
theorem rule_b5d1a5ca8b9e_47 (fen : Nat) :
    check_b5d1a5ca8b9e_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b5d1a5ca8b9e_47 999999, check_b5d1a5ca8b9e_47 1000000, check_b5d1a5ca8b9e_47 5000000, check_b5d1a5ca8b9e_47 5000001) =
    (false, true, true, false) := by decide

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文
第十八条　参加集会、游行、示威的人员必须严格遵守本办法第五条规定，并禁止下列行为：
（一）包围、冲击国家机关或者妨碍国家机关的公务活动；
（二）散布谣言或者发表、呼喊和举持与集会、游行、示威目的不相符的以及有诽谤、侮辱性语言的演说、口号和标语；
（三）沿途刻画、涂写或张贴标语，抛撒宣传品；
（四）侵占、损毁绿地、园林、公共设施；
（五）拦截车辆，阻塞交通，破坏交通工具和交通设施，扰乱交通秩序。
禁止行为 · 「参加集会、游行、示威的人员必须严格遵守本办法第五条规定，并禁止下列行为：」
-/
def check_406dceff1c4c_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_406dceff1c4c_18 (x1 x2 x3 x4 x5 : Bool) :
    check_406dceff1c4c_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_406dceff1c4c_18, and_assoc]
example : (check_406dceff1c4c_18 false false false false false, check_406dceff1c4c_18 false false false false true, check_406dceff1c4c_18 true false false false false) =
    (false, true, true) := by decide

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文
第三十条　各级河长、湖长未按照规定履行职责，有下列行为之一的，由上级河长、湖长进行约谈：
（一）未按照规定要求进行巡查督导的；
（二）对发现的问题未按照规定及时处理的；
（三）未按时完成上级布置专项任务的；
（四）其他怠于履行河长、湖长职责的行为的。
任一情形 · 「各级河长、湖长未按照规定履行职责，有下列行为之一的，由上级河长、湖长进行约谈：」
-/
def check_87b30ca91a15_30 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_87b30ca91a15_30 (x1 x2 x3 x4 : Bool) :
    check_87b30ca91a15_30 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_87b30ca91a15_30, and_assoc]
example : (check_87b30ca91a15_30 false false false false, check_87b30ca91a15_30 false false false true, check_87b30ca91a15_30 true false false false) =
    (false, true, true) := by decide

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文
第三十四条　对于预算管理或者国有资产管理使用等与国家财政收支有关的特定事项，具有下列情形之一的，审计机关可以依法向有关地方、部门、单位进行专项审计调查：
（一）涉及宏观性、普遍性、政策性或者体制、机制问题的；
（二）事项跨行业、跨地区、跨单位的；
（三）事项涉及大量非财务数据的；
（四）其他适宜进行专项审计调查的。
任一情形 · 「对于预算管理或者国有资产管理使用等与国家财政收支有关的特定事项，具有下列情形之一的，审计机关可以依法向有关地方、部门、单位进行专项审计调查：」
-/
def check_b27ad4300a79_34 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b27ad4300a79_34 (x1 x2 x3 x4 : Bool) :
    check_b27ad4300a79_34 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b27ad4300a79_34, and_assoc]
example : (check_b27ad4300a79_34 false false false false, check_b27ad4300a79_34 false false false true, check_b27ad4300a79_34 true false false false) =
    (false, true, true) := by decide

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文
第三十七条　被审计单位应当配合审计机关的工作，提供必要的工作条件，并不得有下列行为：
（一）拒绝、拖延提供或者谎报与审计事项有关的情况和资料；
（二）拒绝、阻碍审计机关检查本单位与审计事项有关的资料和资产；
（三）转移、隐匿、篡改、毁弃会计凭证、会计账簿、财务会计报告以及其他与财政收支、财务收支有关的资料；
（四）转移、隐匿所持有的违反国家规定取得的资产。
禁止行为 · 「被审计单位应当配合审计机关的工作，提供必要的工作条件，并不得有下列行为：」
-/
def check_b27ad4300a79_37 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b27ad4300a79_37 (x1 x2 x3 x4 : Bool) :
    check_b27ad4300a79_37 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b27ad4300a79_37, and_assoc]
example : (check_b27ad4300a79_37 false false false false, check_b27ad4300a79_37 false false false true, check_b27ad4300a79_37 true false false false) =
    (false, true, true) := by decide

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文
第四十六条　从事家庭教育服务的机构和组织有下列情形之一的，按照管理权限由有关主管部门依法处理：
（一）未依法登记，擅自从事家庭教育活动的；
（二）违反有关规定收取家庭教育服务费用的；
（三）宣传封建迷信、邪教、暴力、色情等非法内容的；
（四）泄露未成年人及其家庭成员隐私的；
（五）唆使、引诱未成年人违法犯罪的；
（六）其他违反相关法律法规的行为。
任一情形 · 「从事家庭教育服务的机构和组织有下列情形之一的，按照管理权限由有关主管部门依法处理：」
-/
def check_54b4d3be4eb1_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_54b4d3be4eb1_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_54b4d3be4eb1_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_54b4d3be4eb1_46, and_assoc]
example : (check_54b4d3be4eb1_46 false false false false false false, check_54b4d3be4eb1_46 false false false false false true, check_54b4d3be4eb1_46 true false false false false false) =
    (false, true, true) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第十二条　家畜定点屠宰厂应当具备下列条件：
（一）有与屠宰规模相适应、水质符合国家规定标准的水源条件；
（二）有符合国家规定的待宰间、屠宰间、急宰间、检验室以及屠宰设备和运载工具，屠宰多种家畜的应当分别具备独立的待宰间、屠宰间、急宰间等；
（三）有依法取得健康证明的屠宰技术人员；
（四）有经考核合格的兽医卫生检验人员；
（五）有符合国家规定的检验设备、消毒设备设施以及符合环境保护要求的污染防治设施；
（六）有病死家畜和病害家畜产品无害化处理设施或者无害化处理委托协议；
（七）依法取得动物防疫条件合格证和其他法律法规规定的证明文件。
全部条件 · 「家畜定点屠宰厂应当具备下列条件：」
-/
def check_8049c53ef6ec_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7
theorem rule_8049c53ef6ec_12 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8049c53ef6ec_12 x1 x2 x3 x4 x5 x6 x7 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true := by
  simp [check_8049c53ef6ec_12, and_assoc]
example : (check_8049c53ef6ec_12 true true true true true true true, check_8049c53ef6ec_12 true true true true true true false, check_8049c53ef6ec_12 false true true true true true true) =
    (true, false, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第十三条　家畜定点屠宰企业应当将家畜定点屠宰标志牌悬挂于厂（点）区的显著位置。
家畜定点屠宰企业不得出借、转让家畜定点屠宰证书和家畜定点屠宰标志牌。任何单位和个人不得冒用或者使用伪造的家畜定点屠宰证书和家畜定点屠宰标志牌。
家畜定点屠宰企业变更名称、法定代表人（负责人），以及实际生产地址未发生变化仅变更生产地址名称的，应当在市场主体登记机关办理变更登记手续后十五个工作日内，向设区的市人民政府办理变更家畜定点屠宰证书。
工作日数余量 · 「十五个工作日内」
-/
def check_8049c53ef6ec_13 := remaining .workday 15
theorem rule_8049c53ef6ec_13 (used : Nat) :
    (∃ r : Int, check_8049c53ef6ec_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_8049c53ef6ec_13 .workday 14, check_8049c53ef6ec_13 .workday 15, check_8049c53ef6ec_13 .workday 16, check_8049c53ef6ec_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十四条　违反本条例规定，家畜定点屠宰企业有下列情形之一的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，处五千元以上五万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款；情节严重的，由设区的市人民政府吊销家畜定点屠宰证书，收回家畜定点屠宰标志牌：
（一）屠宰家畜不遵守国家规定的操作规程、技术要求、质量管理规范以及消毒技术规范；
（二）未按照规定建立并遵守家畜入厂（点）查验登记制度、家畜产品出厂（点）登记制度；
（三）未按照规定建立并遵守肉品品质检验管理制度；
（四）对经肉品品质检验不合格的家畜产品未按照国家有关规定处理并如实记录处理情况；
（五）未按照规定签订、保存委托屠宰协议。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8049c53ef6ec_44 := inBand 500000 5000000
theorem rule_8049c53ef6ec_44 (fen : Nat) :
    check_8049c53ef6ec_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8049c53ef6ec_44 499999, check_8049c53ef6ec_44 500000, check_8049c53ef6ec_44 5000000, check_8049c53ef6ec_44 5000001) =
    (false, true, true, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十五条　违反本条例规定，家畜定点屠宰企业出厂（点）未经肉品品质检验或者经肉品品质检验不合格的家畜产品的，由县级以上人民政府农业农村主管部门责令停业整顿，没收家畜产品和违法所得；货值金额不足一万元的，并处十万元以上十五万元以下罚款；货值金额一万元以上的，并处货值金额十五倍以上三十倍以下罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；情节严重的，由设区的市人民政府吊销家畜定点屠宰证书，收回家畜定点屠宰标志牌，并可以由公安机关依照《中华人民共和国食品安全法》的有关规定予以处罚。
罚款区间 · 「十万元以上十五万元以下罚款」
-/
def check_8049c53ef6ec_45 := inBand 10000000 15000000
theorem rule_8049c53ef6ec_45 (fen : Nat) :
    check_8049c53ef6ec_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000 :=
  offset_iff 10000000 15000000 fen (by decide)
example : (check_8049c53ef6ec_45 9999999, check_8049c53ef6ec_45 10000000, check_8049c53ef6ec_45 15000000, check_8049c53ef6ec_45 15000001) =
    (false, true, true, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十六条　违反本条例规定，家畜定点屠宰企业屠宰的种猪、晚阉猪等生猪产品出厂（点）时，未加施专用检验标志、未在肉品品质检验合格证上标明种猪、晚阉猪信息的，由县级以上人民政府农业农村主管部门责令改正，给予警告；拒不改正的，对家畜定点屠宰企业处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_8049c53ef6ec_46 := inBand 200000 1000000
theorem rule_8049c53ef6ec_46 (fen : Nat) :
    check_8049c53ef6ec_46 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8049c53ef6ec_46 199999, check_8049c53ef6ec_46 200000, check_8049c53ef6ec_46 1000000, check_8049c53ef6ec_46 1000001) =
    (false, true, true, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第五十六条　本条例自2026年5月1日起施行。
施行日 · 「本条例自2026年5月1日起施行。」
-/
def check_8049c53ef6ec_56 := reached 20260501
theorem rule_8049c53ef6ec_56 (d : Nat) (h : check_8049c53ef6ec_56 d) (later : Nat) (le : d ≤ later) :
    check_8049c53ef6ec_56 later := reached_later h le
example : ¬ check_8049c53ef6ec_56 20260430 ∧ check_8049c53ef6ec_56 20260501 := by
  unfold check_8049c53ef6ec_56 reached
  decide

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文
第二十九条　职业中介机构不得有下列行为：
（一）违反规定介绍未满十六周岁的未成年人就业；
（二）为无有效身份证件的劳动者提供职业中介服务；
（三）超出核准的业务范围经营；
（四）其他违反法律、法规、规章规定的行为。
禁止行为 · 「职业中介机构不得有下列行为：」
-/
def check_57e3d3b5b0ff_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_57e3d3b5b0ff_29 (x1 x2 x3 x4 : Bool) :
    check_57e3d3b5b0ff_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_57e3d3b5b0ff_29, and_assoc]
example : (check_57e3d3b5b0ff_29 false false false false, check_57e3d3b5b0ff_29 false false false true, check_57e3d3b5b0ff_29 true false false false) =
    (false, true, true) := by decide

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文
第八条　生产经营者制定列入价格监审范围的商品和经营性服务价格，应当依照省人民政府的规定向价格主管部门申报或者备案。
价格主管部门在收到价格申报报告之日起七日内应当作出书面答复。逾期不作答复的，生产经营者可按申报要求自行调价。
日数余量 · 「七日内」
-/
def check_c771d5297f5d_8 := remaining .day 7
theorem rule_c771d5297f5d_8 (used : Nat) :
    (∃ r : Int, check_c771d5297f5d_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_c771d5297f5d_8 .day 6, check_c771d5297f5d_8 .day 7, check_c771d5297f5d_8 .day 8, check_c771d5297f5d_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文
第二十七条　生产经营者不执行最高限价、价格申报、备案制度以及价格主管部门依法采取的其他价格管理措施的，责令改正，没收违法所得，可以并处违法所得一倍以上五倍以下罚款；没有违法所得的，对单位可以处四万元以上四十万元以下罚款，对个人可以处五千元以上五万元以下罚款；情节严重的，责令停业整顿。
罚款区间 · 「四万元以上四十万元以下罚款」
-/
def check_c771d5297f5d_27 := inBand 4000000 40000000
theorem rule_c771d5297f5d_27 (fen : Nat) :
    check_c771d5297f5d_27 fen = true ↔ 4000000 ≤ fen ∧ fen - 4000000 ≤ 36000000 :=
  offset_iff 4000000 40000000 fen (by decide)
example : (check_c771d5297f5d_27 3999999, check_c771d5297f5d_27 4000000, check_c771d5297f5d_27 40000000, check_c771d5297f5d_27 40000001) =
    (false, true, true, false) := by decide

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文
第二十八条　违反本条例规定，有下列行为之一的，责令改正，给予警告；逾期不改正的，可以处五千元以上五万元以下罚款，对直接负责的主管人员和其他直接责任人员给予纪律处分。
(一)不按规定提供审核价格、成本调查、价格监测和价格监督检查等价格管理所需资料的；
(二)伪造、涂改、销毁凭证或者采取其他弄虚作假行为，妨碍、逃避价格监督检查的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_c771d5297f5d_28 := inBand 500000 5000000
theorem rule_c771d5297f5d_28 (fen : Nat) :
    check_c771d5297f5d_28 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_c771d5297f5d_28 499999, check_c771d5297f5d_28 500000, check_c771d5297f5d_28 5000000, check_c771d5297f5d_28 5000001) =
    (false, true, true, false) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文
第三十六条　违反本条例第十条第三款规定，出租、出借或者转让许可证的，由广播电视行政部门没收其设备、违法所得，并处以五千元以上二万元以下罚款；情节严重的，吊销其许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_3c7c0a43d31e_36 := inBand 500000 2000000
theorem rule_3c7c0a43d31e_36 (fen : Nat) :
    check_3c7c0a43d31e_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_3c7c0a43d31e_36 499999, check_3c7c0a43d31e_36 500000, check_3c7c0a43d31e_36 2000000, check_3c7c0a43d31e_36 2000001) =
    (false, true, true, false) := by decide

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文
第三十九条　违反本条例规定，有下列行为之一的，由广播电视行政部门或者监察机关对直接负责的主管人员和其他直接责任人员依法予以处分：
（一）未按国家规定的节　目设置范围开办节目的；
（二）播放含有禁止内容的节　目的；
（三）未经批准，擅自播放境外影视节　目的；
（四）转播的广播电视节　目违反规定的；
（五）播放严重失实的新闻报道的。
任一情形 · 「违反本条例规定，有下列行为之一的，由广播电视行政部门或者监察机关对直接负责的主管人员和其他直接责任人员依法予以处分：」
-/
def check_3c7c0a43d31e_39 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3c7c0a43d31e_39 (x1 x2 x3 x4 x5 : Bool) :
    check_3c7c0a43d31e_39 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3c7c0a43d31e_39, and_assoc]
example : (check_3c7c0a43d31e_39 false false false false false, check_3c7c0a43d31e_39 false false false false true, check_3c7c0a43d31e_39 true false false false false) =
    (false, true, true) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文
第二十一条　经批准在风景区内进行施工活动的，应当采取有效措施，保护好施工现场周围的山体、水体、林木、植被、名胜古迹、地质遗迹等景物和环境，施工结束后，建设和施工单位应当在三十日内清理场地，恢复环境原貌。
日数余量 · 「三十日内」
-/
def check_7ccb75805a56_21 := remaining .day 30
theorem rule_7ccb75805a56_21 (used : Nat) :
    (∃ r : Int, check_7ccb75805a56_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7ccb75805a56_21 .day 29, check_7ccb75805a56_21 .day 30, check_7ccb75805a56_21 .day 31, check_7ccb75805a56_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文
第三十四条　违反本条例第十五条规定的，由风景区管理机构责令停止违法行为，对攀折树木、采摘花卉的，处五十元罚款；放养家禽家畜，拒不停止违法行为的，予以没收，并可处五十元以上五百元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_7ccb75805a56_34 := inBand 5000 50000
theorem rule_7ccb75805a56_34 (fen : Nat) :
    check_7ccb75805a56_34 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_7ccb75805a56_34 4999, check_7ccb75805a56_34 5000, check_7ccb75805a56_34 50000, check_7ccb75805a56_34 50001) =
    (false, true, true, false) := by decide

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文
第三十八条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_7ccb75805a56_38 := reached 20231201
theorem rule_7ccb75805a56_38 (d : Nat) (h : check_7ccb75805a56_38 d) (later : Nat) (le : d ≤ later) :
    check_7ccb75805a56_38 later := reached_later h le
example : ¬ check_7ccb75805a56_38 20231130 ∧ check_7ccb75805a56_38 20231201 := by
  unfold check_7ccb75805a56_38 reached
  decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第八条　建筑工程开工前，建设单位应当按照有关规定向县级以上人民政府住房和城乡建设主管部门依法申请领取建筑工程施工许可证。住房和城乡建设主管部门应当自收到申请之日起七日内对符合条件的颁发施工许可证，对不符合条件的应当书面答复；国务院住房和城乡建设主管部门确定的限额以下的小型工程除外。
按照国务院规定的权限和程序批准开工报告的建筑工程，不再领取施工许可证。
日数余量 · 「自收到申请之日起七日内」
-/
def check_8d837087e819_8 := remaining .day 7
theorem rule_8d837087e819_8 (used : Nat) :
    (∃ r : Int, check_8d837087e819_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_8d837087e819_8 .day 6, check_8d837087e819_8 .day 7, check_8d837087e819_8 .day 8, check_8d837087e819_8 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第九条　申请领取施工许可证，应当具备下列条件：
（一）已经办理建筑工程用地批准手续；
（二）在城市规划区的建筑工程，已经取得建设用地规划许可证、建设工程规划许可证；
（三）需要拆迁的，已经办理拆迁手续，并已完成“三通一平”工作；
（四）已按规定确定建筑施工单位；
（五）有能满足施工需要的资金安排、施工图纸及技术资料；
（六）有保证工程质量和安全的具体措施。
全部条件 · 「申请领取施工许可证，应当具备下列条件：」
-/
def check_8d837087e819_9 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_8d837087e819_9 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8d837087e819_9 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_8d837087e819_9, and_assoc]
example : (check_8d837087e819_9 true true true true true true, check_8d837087e819_9 true true true true true false, check_8d837087e819_9 false true true true true true) =
    (true, false, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第二十六条　建筑工程竣工后，建设单位应当在一百八十日内将建筑工程档案移交工程所在地县级以上人民政府住房和城乡建设主管部门。
日数余量 · 「一百八十日内」
-/
def check_8d837087e819_26 := remaining .day 180
theorem rule_8d837087e819_26 (used : Nat) :
    (∃ r : Int, check_8d837087e819_26 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (check_8d837087e819_26 .day 179, check_8d837087e819_26 .day 180, check_8d837087e819_26 .day 181, check_8d837087e819_26 .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第三十七条　建设单位将工程发包给不具有相应资质等级的勘察、设计、施工单位或者委托给不具有相应资质等级的工程监理单位的，责令改正，处五十万元以上一百万元以下的罚款。
建设单位将建筑工程肢解发包的，责令改正，处工程合同价款0.5%以上1%以下的罚款。
勘察设计、施工、工程监理单位超越本单位资质等级承揽工程的，对勘察设计单位或者工程监理单位处合同约定的勘察费、设计费或者监理酬金一倍以上二倍以下的罚款；对施工单位处工程合同价款百分之二以上百分之四以下的罚款，可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书；有违法所得的，予以没收。
未取得资质证书承揽工程的，予以取缔，并依照前款规定处以罚款；有违法所得的，予以没收。
以欺骗手段取得资质证书承揽工程的，吊销资质证书，依照本条第三款规定处以罚款；有违法所得的，予以没收。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_8d837087e819_37 := inBand 50000000 100000000
theorem rule_8d837087e819_37 (fen : Nat) :
    check_8d837087e819_37 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_8d837087e819_37 49999999, check_8d837087e819_37 50000000, check_8d837087e819_37 100000000, check_8d837087e819_37 100000001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十一条　工程监理单位与建设单位或者建筑施工单位串通，弄虚作假、降低工程质量及将不合格的建设工程、建筑材料、建筑构配件和设备按照合格签字的，责令改正，处五十万元以上一百万元以下的罚款，降低资质等级或者吊销资质证书；有违法所得的，予以没收；造成损失的，承担连带赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_8d837087e819_41 := inBand 50000000 100000000
theorem rule_8d837087e819_41 (fen : Nat) :
    check_8d837087e819_41 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_8d837087e819_41 49999999, check_8d837087e819_41 50000000, check_8d837087e819_41 100000000, check_8d837087e819_41 100000001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十二条　涉及建筑主体或者承重结构变动的装修工程，没有设计方案擅自施工的，责令改正，处五十万元以上一百万元以下的罚款；房屋建筑使用者在装修过程中擅自变动房屋建筑主体和承重结构的，责令改正，处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_8d837087e819_42 := inBand 50000000 100000000
theorem rule_8d837087e819_42 (fen : Nat) :
    check_8d837087e819_42 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_8d837087e819_42 49999999, check_8d837087e819_42 50000000, check_8d837087e819_42 100000000, check_8d837087e819_42 100000001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十四条　建设单位明示或者暗示设计单位或者施工单位违反工程建设强制性标准，降低工程质量的，责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_8d837087e819_44 := inBand 20000000 50000000
theorem rule_8d837087e819_44 (fen : Nat) :
    check_8d837087e819_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_8d837087e819_44 19999999, check_8d837087e819_44 20000000, check_8d837087e819_44 50000000, check_8d837087e819_44 50000001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十五条　勘察设计单位不按照工程建设强制性标准进行勘察设计的，责令改正，处以十万元以上三十万元以下的罚款；造成工程质量事故的，责令停业整顿，降低资质等级；情节严重的，吊销资质证书；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def check_8d837087e819_45 := inBand 10000000 30000000
theorem rule_8d837087e819_45 (fen : Nat) :
    check_8d837087e819_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_8d837087e819_45 9999999, check_8d837087e819_45 10000000, check_8d837087e819_45 30000000, check_8d837087e819_45 30000001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十七条　建筑施工单位不依法履行保修义务或者拖延履行保修义务的，责令改正，处十万元以上二十万元以下的罚款，并对在保修期内因质量缺陷造成的损失承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_8d837087e819_47 := inBand 10000000 20000000
theorem rule_8d837087e819_47 (fen : Nat) :
    check_8d837087e819_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_8d837087e819_47 9999999, check_8d837087e819_47 10000000, check_8d837087e819_47 20000000, check_8d837087e819_47 20000001) =
    (false, true, true, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十八条　建筑工程竣工验收后，建设单位未向住房和城乡建设主管部门或者其他有关部门移交建筑工程档案的，责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8d837087e819_48 := inBand 1000000 10000000
theorem rule_8d837087e819_48 (fen : Nat) :
    check_8d837087e819_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8d837087e819_48 999999, check_8d837087e819_48 1000000, check_8d837087e819_48 10000000, check_8d837087e819_48 10000001) =
    (false, true, true, false) := by decide

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文
第四十五条　本条例自2019年10月1日起施行。
施行日 · 「本条例自2019年10月1日起施行。」
-/
def check_6acfc96cd556_45 := reached 20191001
theorem rule_6acfc96cd556_45 (d : Nat) (h : check_6acfc96cd556_45 d) (later : Nat) (le : d ≤ later) :
    check_6acfc96cd556_45 later := reached_later h le
example : ¬ check_6acfc96cd556_45 20190930 ∧ check_6acfc96cd556_45 20191001 := by
  unfold check_6acfc96cd556_45 reached
  decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文
第三十条　应征公民无正当理由拒绝、逃避体格检查或者征集的，由县级人民政府责令限期改正；逾期不改的，由县级人民政府强制其履行兵役义务，并可以处以五千元以上二万元以下罚款。
应征公民拒绝、逃避征集，拒不改正的，不得被录取为公务员、参照《中华人民共和国公务员法》管理的工作人员，在两年内不得出国、出境或者升学，并作为严重失信行为纳入个人信用记录。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_b1f4b07838ae_30 := inBand 500000 2000000
theorem rule_b1f4b07838ae_30 (fen : Nat) :
    check_b1f4b07838ae_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_b1f4b07838ae_30 499999, check_b1f4b07838ae_30 500000, check_b1f4b07838ae_30 2000000, check_b1f4b07838ae_30 2000001) =
    (false, true, true, false) := by decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文
第三十二条　机关、团体、企业事业单位违反本条例规定，有下列行为之一的，由县级人民政府责令改正，并可以处以一万元以上五万元以下罚款；对单位直接负责的主管人员和其他直接责任人员，依法给予处分：
(一)拒绝完成征兵任务的；
(二)阻挠适龄公民参加应征或者入伍服役的；
(三)拒绝接受退伍安置任务的；
(四)其他妨害征兵工作行为的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b1f4b07838ae_32 := inBand 1000000 5000000
theorem rule_b1f4b07838ae_32 (fen : Nat) :
    check_b1f4b07838ae_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b1f4b07838ae_32 999999, check_b1f4b07838ae_32 1000000, check_b1f4b07838ae_32 5000000, check_b1f4b07838ae_32 5000001) =
    (false, true, true, false) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第二十条　对个别未达成征地补偿安置协议的，设区的市、县（市、区）人民政府应当在征收土地公告发布之日起四十五日内，依据土地现状调查公示结果、征地补偿安置方案、补偿登记结果等，作出征收土地补偿安置决定并送达征收土地所有权人、使用权人，依法组织实施。
征收土地补偿安置决定应当包括征收土地的人民政府与征收土地所有权人、使用权人的基本情况，征收土地的批准机关和批准文号，争议的主要事实和理由，补偿安置的标准、方式、金额、支付期限等，补偿决定的依据以及理由，申请行政复议和提起行政诉讼的权利和期限等内容。
日数余量 · 「四十五日内」
-/
def check_d6a105acbdd2_20 := remaining .day 45
theorem rule_d6a105acbdd2_20 (used : Nat) :
    (∃ r : Int, check_d6a105acbdd2_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (check_d6a105acbdd2_20 .day 44, check_d6a105acbdd2_20 .day 45, check_d6a105acbdd2_20 .day 46, check_d6a105acbdd2_20 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第二十一条　设区的市、县（市、区）人民政府应当在征收土地公告发布之日起六十日内，将土地补偿费、安置补助费足额支付给被征地农村集体经济组织，将农村村民住宅、其他地上附着物和青苗等的补偿等费用足额支付给其所有权人，并将被征地农民的社会保障资金足额计入被征地农民基本养老保险等个人的社会保障基金账户。
对个别未达成征地补偿安置协议的，支付征收土地补偿费用的期限自征收土地补偿安置决定作出之日起计算。
征收土地补偿费用和社会保障资金未足额支付到位的，不得要求征收土地所有权人、使用权人腾退土地和房屋。
日数余量 · 「六十日内」
-/
def check_d6a105acbdd2_21 := remaining .day 60
theorem rule_d6a105acbdd2_21 (used : Nat) :
    (∃ r : Int, check_d6a105acbdd2_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_d6a105acbdd2_21 .day 59, check_d6a105acbdd2_21 .day 60, check_d6a105acbdd2_21 .day 61, check_d6a105acbdd2_21 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第三十三条　农村集体经济组织应当在收到土地补偿费、安置补助费之日起三十日内制定分配使用方案，并将不少于百分之八十的土地补偿费和全部的安置补助费支付给被征地农民。土地补偿费分配使用方案应当公平、合理，不得损害妇女、儿童以及其他弱势群体的合法权益，依法经本农村集体经济组织成员的村民会议讨论决定，并书面报告乡（镇）人民政府、街道办事处。
征收土地补偿费用的收支明细应当及时在征收土地所在的乡（镇）、街道和村、村民小组范围内，以在公共场所张贴等有利于社会公众知晓的方式公布，公布时间不少于三十日。
日数余量 · 「三十日内」
-/
def check_d6a105acbdd2_33 := remaining .day 30
theorem rule_d6a105acbdd2_33 (used : Nat) :
    (∃ r : Int, check_d6a105acbdd2_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d6a105acbdd2_33 .day 29, check_d6a105acbdd2_33 .day 30, check_d6a105acbdd2_33 .day 31, check_d6a105acbdd2_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第三十七条　本办法自2022年6月1日起施行。
施行日 · 「本办法自2022年6月1日起施行。」
-/
def check_d6a105acbdd2_37 := reached 20220601
theorem rule_d6a105acbdd2_37 (d : Nat) (h : check_d6a105acbdd2_37 d) (later : Nat) (le : d ≤ later) :
    check_d6a105acbdd2_37 later := reached_later h le
example : ¬ check_d6a105acbdd2_37 20220531 ∧ check_d6a105acbdd2_37 20220601 := by
  unfold check_d6a105acbdd2_37 reached
  decide

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文
第二十五条　有下列行为之一的，由工商行政管理部门予以处理：
(一)违反本条例第十七条第一款规定，无合法的广告经营资格发布户外广告的，责令限期拆除，没收违法所得，并处一千元以上五千元以下罚款；
（二）违反本条例第十八条第一款、第二十一条规定，未经登记擅自发布户外广告的，责令限期补办登记手续，处二百元以上二千元以下罚款；
(三)违反本条例第二十条第一款规定，在户外广告中未注明户外广告登记编号的，责令限期改正；在限期内不改正的，处二百元以上一千元以下罚款；
（四）违反本条例第二十二条第三款规定，未经批准擅自变更户外广告内容或者其他登记事项的，责令限期改正，并处一千元以上二千元以下罚款。
任一情形 · 「有下列行为之一的，由工商行政管理部门予以处理：」
-/
def check_c1007b3c4dc5_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c1007b3c4dc5_25 (x1 x2 x3 x4 : Bool) :
    check_c1007b3c4dc5_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c1007b3c4dc5_25, and_assoc]
example : (check_c1007b3c4dc5_25 false false false false, check_c1007b3c4dc5_25 false false false true, check_c1007b3c4dc5_25 true false false false) =
    (false, true, true) := by decide

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文
第二十六条　违反本条例第二十三条规定的，由城市市容行政管理部门责令限期清除，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_c1007b3c4dc5_26 := inBand 20000 100000
theorem rule_c1007b3c4dc5_26 (fen : Nat) :
    check_c1007b3c4dc5_26 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_c1007b3c4dc5_26 19999, check_c1007b3c4dc5_26 20000, check_c1007b3c4dc5_26 100000, check_c1007b3c4dc5_26 100001) =
    (false, true, true, false) := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文
第十一条　成立技术贸易机构应当具备下列条件：
（一）有体现技术贸易特点的机构名称；
（二）有固定的技术贸易经营场所或设施；
（三）有相应的管理机构和负责人；
（四）有从事技术贸易经营活动所需要的资金和专业技术人员；
（五）有明确的技术贸易经营范围；
（六）有相应的财务管理制度。
全部条件 · 「成立技术贸易机构应当具备下列条件：」
-/
def check_36dcc2842532_11 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_36dcc2842532_11 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_36dcc2842532_11 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_36dcc2842532_11, and_assoc]
example : (check_36dcc2842532_11 true true true true true true, check_36dcc2842532_11 true true true true true false, check_36dcc2842532_11 false true true true true true) =
    (true, false, false) := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文
第十五条　在技术交易活动中，禁止下列行为：
（一）冒充专利技术；
（二）窃取、泄露国家或者他人技术秘密；
（三）提供虚假技术信息；
（四）以欺诈、胁迫、贿赂等手段订立技术合同；
（五）法律、法规禁止的其他行为。
禁止行为 · 「在技术交易活动中，禁止下列行为：」
-/
def check_36dcc2842532_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_36dcc2842532_15 (x1 x2 x3 x4 x5 : Bool) :
    check_36dcc2842532_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_36dcc2842532_15, and_assoc]
example : (check_36dcc2842532_15 false false false false false, check_36dcc2842532_15 false false false false true, check_36dcc2842532_15 true false false false false) =
    (false, true, true) := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文
第三十条　违反本条例有关规定的，由县级以上人民政府科学技术主管部门按下列规定处罚：
（一）骗取技术合同认定登记证明的，撤销其证明，并对当事人处五千元以上一万元以下罚款；已经享受优惠政策的，依法追回非法获利。
（二）侵害他人或者单位技术权益，擅自转让技术成果的，责令其停止侵害，并没收违法所得。
（三）提供虚假技术信息、冒充专利技术的，或者窃取他人技术秘密的，或者以欺诈、胁迫、贿赂等手段订立技术合同的，责令其停止违法行为，并处三万元以下罚款。
违反上述规定，给他人造成经济损失的，依法赔偿；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_36dcc2842532_30 := inBand 500000 1000000
theorem rule_36dcc2842532_30 (fen : Nat) :
    check_36dcc2842532_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_36dcc2842532_30 499999, check_36dcc2842532_30 500000, check_36dcc2842532_30 1000000, check_36dcc2842532_30 1000001) =
    (false, true, true, false) := by decide

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文
第四十五条　违反本条例规定，侵占、破坏水源和抗旱设施的，由县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上三万元以下罚款；情节严重的，处三万元以上五万元以下罚款；造成损坏的，依法承担民事责任；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_71cb889bf1d7_45 := inBand 1000000 3000000
theorem rule_71cb889bf1d7_45 (fen : Nat) :
    check_71cb889bf1d7_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_71cb889bf1d7_45 999999, check_71cb889bf1d7_45 1000000, check_71cb889bf1d7_45 3000000, check_71cb889bf1d7_45 3000001) =
    (false, true, true, false) := by decide

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文
第四十条　任何单位和个人有权监督、举报和投诉政府非税收入执收、使用和监督管理中的违法行为。
县级以上人民政府财政、审计、发展改革、市场监督管理等部门以及监察机关和人民银行应当按照各自职责受理、调查、处理有关举报或者投诉，将处理结果及时反馈举报人、投诉人，并为举报人、投诉人保密。举报或者投诉事项不属于本部门职责范围的，受理举报或者投诉的部门和单位应当在三个工作日内移交有权处理的部门。
工作日数余量 · 「三个工作日内」
-/
def check_1034aad14dff_40 := remaining .workday 3
theorem rule_1034aad14dff_40 (used : Nat) :
    (∃ r : Int, check_1034aad14dff_40 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1034aad14dff_40 .workday 2, check_1034aad14dff_40 .workday 3, check_1034aad14dff_40 .workday 4, check_1034aad14dff_40 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文
第三十条　数据交易活动有下列情形之一的，不得交易：
（一）可能危害国家安全、公共利益，侵害个人和组织合法权益的；
（二）未经合法权利人授权同意的；
（三）法律、法规禁止交易的其他情形。
任一情形 · 「数据交易活动有下列情形之一的，不得交易：」
-/
def check_bd71bb2d39e5_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bd71bb2d39e5_30 (x1 x2 x3 : Bool) :
    check_bd71bb2d39e5_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bd71bb2d39e5_30, and_assoc]
example : (check_bd71bb2d39e5_30 false false false, check_bd71bb2d39e5_30 false false true, check_bd71bb2d39e5_30 true false false) =
    (false, true, true) := by decide

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文
第五十二条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_bd71bb2d39e5_52 := reached 20240301
theorem rule_bd71bb2d39e5_52 (d : Nat) (h : check_bd71bb2d39e5_52 d) (later : Nat) (le : d ≤ later) :
    check_bd71bb2d39e5_52 later := reached_later h le
example : ¬ check_bd71bb2d39e5_52 20240229 ∧ check_bd71bb2d39e5_52 20240301 := by
  unfold check_bd71bb2d39e5_52 reached
  decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第二十四条　大型基本建设工程选址，应当尽可能避开地下文物埋藏区；确实无法避开的，建设单位应当事先报请省人民政府文物主管部门组织考古发掘单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
省人民政府文物主管部门应当自收到申请之日起二十个工作日内，组织从事考古发掘的单位进行考古调查、勘探；从事考古发掘的单位应当自考古调查、勘探结束之日起十五个工作日内完成考古调查、勘探报告。
省人民政府文物主管部门应当自收到考古调查、勘探报告之日起十个工作日内，将考古调查、勘探处理意见书告知建设单位。需要考古发掘的，由省人民政府文物主管部门组织发掘。
工作日数余量 · 「自收到申请之日起二十个工作日内」
-/
def check_bd47c9e6c64a_24 := remaining .workday 20
theorem rule_bd47c9e6c64a_24 (used : Nat) :
    (∃ r : Int, check_bd47c9e6c64a_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bd47c9e6c64a_24 .workday 19, check_bd47c9e6c64a_24 .workday 20, check_bd47c9e6c64a_24 .workday 21, check_bd47c9e6c64a_24 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第二十六条　在进行建设工程或者在农业生产中，所有单位或者个人发现文物，应当保护现场，并及时报告当地文物主管部门。
文物主管部门接到报告后，应当在二十四小时内赶赴现场，并在七个工作日内提出处理意见。文物主管部门可以报请当地人民政府通知公安机关协助保护现场。
工作日数余量 · 「七个工作日内」
-/
def check_bd47c9e6c64a_26 := remaining .workday 7
theorem rule_bd47c9e6c64a_26 (used : Nat) :
    (∃ r : Int, check_bd47c9e6c64a_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_bd47c9e6c64a_26 .workday 6, check_bd47c9e6c64a_26 .workday 7, check_bd47c9e6c64a_26 .workday 8, check_bd47c9e6c64a_26 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第三十六条　人民法院、人民检察院、公安机关、海关和市场监督管理部门依法没收的文物应当登记造册，妥善保管，结案后三十个工作日内无偿移交文物主管部门，由文物主管部门指定的国有文物收藏单位收藏。
工作日数余量 · 「三十个工作日内」
-/
def check_bd47c9e6c64a_36 := remaining .workday 30
theorem rule_bd47c9e6c64a_36 (used : Nat) :
    (∃ r : Int, check_bd47c9e6c64a_36 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_bd47c9e6c64a_36 .workday 29, check_bd47c9e6c64a_36 .workday 30, check_bd47c9e6c64a_36 .workday 31, check_bd47c9e6c64a_36 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第四十一条　修复、复制、拓印馆藏二级文物和馆藏三级文物的，应当报省人民政府文物主管部门批准；修复、复制、拓印馆藏一级文物的，应当报国务院文物主管部门批准。
省人民政府文物主管部门应当自收到申请之日起二十日内作出批准或者不予批准的决定，或者提出审核意见。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_bd47c9e6c64a_41 := remaining .day 20
theorem rule_bd47c9e6c64a_41 (used : Nat) :
    (∃ r : Int, check_bd47c9e6c64a_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_bd47c9e6c64a_41 .day 19, check_bd47c9e6c64a_41 .day 20, check_bd47c9e6c64a_41 .day 21, check_bd47c9e6c64a_41 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第四十五条　违反本条例规定，在文物保护单位的保护范围内，有下列行为之一，造成损害尚不严重的，由公安机关或者文物所在单位给予警告，可以并处二百元以下的罚款：
（一）刻划、涂污、损坏文物的；
（二）刻划、涂污、损毁、擅自移动文物保护单位标志的；
（三）损坏文物保护设施的；
（四）毁林开荒、开挖沟渠、采石、取土的。
任一情形 · 「违反本条例规定，在文物保护单位的保护范围内，有下列行为之一，造成损害尚不严重的，由公安机关或者文物所在单位给予警告，可以并处二百元以下的罚款：」
-/
def check_bd47c9e6c64a_45 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bd47c9e6c64a_45 (x1 x2 x3 x4 : Bool) :
    check_bd47c9e6c64a_45 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bd47c9e6c64a_45, and_assoc]
example : (check_bd47c9e6c64a_45 false false false false, check_bd47c9e6c64a_45 false false false true, check_bd47c9e6c64a_45 true false false false) =
    (false, true, true) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第四十六条　违反本条例规定，被批准迁移、拆除的不可移动文物，建设单位事先未进行测绘、摄像和文字记录等资料工作而迁移、拆除的，或者不可移动文物迁移工程未与异地保护工程同步进行的，由文物主管部门责令改正，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_bd47c9e6c64a_46 := inBand 1000000 10000000
theorem rule_bd47c9e6c64a_46 (fen : Nat) :
    check_bd47c9e6c64a_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bd47c9e6c64a_46 999999, check_bd47c9e6c64a_46 1000000, check_bd47c9e6c64a_46 10000000, check_bd47c9e6c64a_46 10000001) =
    (false, true, true, false) := by decide

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文
第四十七条　违反本条例规定，有下列行为之一的，由文物主管部门责令改正；造成严重后果的，处一万元以上十万元以下的罚款：
（一）阻挠考古发掘单位进行考古工作的；
（二）擅自在考古发掘区域内进行施工或者生产活动的。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_bd47c9e6c64a_47 := inBand 1000000 10000000
theorem rule_bd47c9e6c64a_47 (fen : Nat) :
    check_bd47c9e6c64a_47 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bd47c9e6c64a_47 999999, check_bd47c9e6c64a_47 1000000, check_bd47c9e6c64a_47 10000000, check_bd47c9e6c64a_47 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
