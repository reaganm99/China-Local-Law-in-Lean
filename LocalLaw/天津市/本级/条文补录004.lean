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

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文
第二十一条　血站不得有下列行为：
（一）擅自与外地调剂血源和血液；
（二）以营利为目的的采供血；
（三）采集不符合《献血者健康检查标准》者的血液；
（四）将单采原料血浆供给医疗机构用于临床；
（五）将无偿献血者的血液出售给单采血浆站或者血液制品生产单位；
（六）违反规定对献血者超量或者违背间隔时间采集血液。
禁止行为 · 「血站不得有下列行为：」
-/
def check_56e5d664e1ad_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_56e5d664e1ad_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_56e5d664e1ad_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_56e5d664e1ad_21, and_assoc]
example : (check_56e5d664e1ad_21 false false false false false false, check_56e5d664e1ad_21 false false false false false true, check_56e5d664e1ad_21 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文
第三十一条　有下列行为之一的，由市或者区、县卫生行政部门予以取缔，取得许可证的予以收缴，没收违法所得，并可处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_56e5d664e1ad_31 := inBand 1000000 5000000
theorem rule_56e5d664e1ad_31 (fen : Nat) :
    check_56e5d664e1ad_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_56e5d664e1ad_31 999999, check_56e5d664e1ad_31 1000000, check_56e5d664e1ad_31 5000000, check_56e5d664e1ad_31 5000001) =
    (false, true, true, false) := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文
第三十二条　伪造、涂改、出租、买卖、转让有关献血证书、记录或者出具有关虚假证明的，由市或者区、县卫生行政部门没收该证件，并处以五百元以上五千元以下的罚款。
单位雇用他人冒名顶替献血的，由市或者区、县卫生行政部门处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款，并视为未完成组织献血任务。
个人雇用他人冒名顶替献血的，由市或者区、县卫生行政部门处以一千元以上五千元以下的罚款；情节严重的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_56e5d664e1ad_32 := inBand 50000 500000
theorem rule_56e5d664e1ad_32 (fen : Nat) :
    check_56e5d664e1ad_32 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_56e5d664e1ad_32 49999, check_56e5d664e1ad_32 50000, check_56e5d664e1ad_32 500000, check_56e5d664e1ad_32 500001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第七十四条　违反本条例规定，企业事业单位和其他生产经营者通过暗管、渗井、渗坑、灌注或者篡改、伪造监测数据，或者不正常运行污染防治设施等逃避监管的方式违法排放污染物的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_bff3b40f8659_74 := inBand 10000000 100000000
theorem rule_bff3b40f8659_74 (fen : Nat) :
    check_bff3b40f8659_74 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_bff3b40f8659_74 9999999, check_bff3b40f8659_74 10000000, check_bff3b40f8659_74 100000000, check_bff3b40f8659_74 100000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第七十五条　生态环境监测机构、从事环境监测设备和污染防治设施维护运营的机构篡改、伪造监测数据或者出具虚假监测报告的，由生态环境主管部门责令改正，并处十万元以上五十万元以下的罚款；情节严重的，移送相关资质认定部门撤销其资质认定证书。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_bff3b40f8659_75 := inBand 10000000 50000000
theorem rule_bff3b40f8659_75 (fen : Nat) :
    check_bff3b40f8659_75 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bff3b40f8659_75 9999999, check_bff3b40f8659_75 10000000, check_bff3b40f8659_75 50000000, check_bff3b40f8659_75 50000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第七十六条　违反本条例规定，污染防治设施因异常情况影响处理效果或者因故障、不可抗力等紧急情况停运，未停运排放相应污染物的生产设施、未采取应急措施或者未按照规定报告的，由生态环境主管部门责令改正，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_bff3b40f8659_76 := inBand 1000000 10000000
theorem rule_bff3b40f8659_76 (fen : Nat) :
    check_bff3b40f8659_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bff3b40f8659_76 999999, check_bff3b40f8659_76 1000000, check_bff3b40f8659_76 10000000, check_bff3b40f8659_76 10000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第七十七条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令改正，并处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治：
（一）未按照规定安装自动监测设备，或者未与生态环境主管部门的监控设备联网的；
（二）未按照规定完成自动监测设备验收的；
（三）不正常运行自动监测设备的；
（四）未按照规定向社会公开监测数据的；
（五）未按照规定保存原始监测记录的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_bff3b40f8659_77 := inBand 2000000 20000000
theorem rule_bff3b40f8659_77 (fen : Nat) :
    check_bff3b40f8659_77 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_bff3b40f8659_77 1999999, check_bff3b40f8659_77 2000000, check_bff3b40f8659_77 20000000, check_bff3b40f8659_77 20000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第七十八条　违反本条例规定，未如实填写危险废物台账，或者未按照规定保存危险废物台账的，由生态环境主管部门责令改正，并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_bff3b40f8659_78 := inBand 5000000 20000000
theorem rule_bff3b40f8659_78 (fen : Nat) :
    check_bff3b40f8659_78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_bff3b40f8659_78 4999999, check_bff3b40f8659_78 5000000, check_bff3b40f8659_78 20000000, check_bff3b40f8659_78 20000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第八十条　违反本条例规定，在禁止区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_bff3b40f8659_80 := inBand 5000000 20000000
theorem rule_bff3b40f8659_80 (fen : Nat) :
    check_bff3b40f8659_80 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_bff3b40f8659_80 4999999, check_bff3b40f8659_80 5000000, check_bff3b40f8659_80 20000000, check_bff3b40f8659_80 20000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第八十一条　违反本条例规定，拒不执行停产或者限产、停
止工地土石方作业或者建筑物拆除施工等重污染天气应急措施的，由负有相应生态环境保护监督管理职责的部门责令改正，并处一万元以上十万元以下的罚款。拒不执行机动车管控措施的，由公安机关依照有关规定予以处罚。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_bff3b40f8659_81 := inBand 1000000 10000000
theorem rule_bff3b40f8659_81 (fen : Nat) :
    check_bff3b40f8659_81 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_bff3b40f8659_81 999999, check_bff3b40f8659_81 1000000, check_bff3b40f8659_81 10000000, check_bff3b40f8659_81 10000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十条　违反本条例规定，各级人民政府、有关部门及其工作人员有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）未按照要求组织落实生活垃圾收集、贮存、运输、处理等设施建设的；
（二）未依法作出行政许可的；
（三）未按照规定履行生活垃圾源头减量以及分类投放、收集、运输、处理、资源化利用的监督管理职责的；
（四）发现违法行为或者接到对违法行为的投诉和举报后未依法调查处理的；
（五）有其他滥用职权、玩忽职守、徇私舞弊等违法行为的。
任一情形 · 「违反本条例规定，各级人民政府、有关部门及其工作人员有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_97e8557f0368_60 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_97e8557f0368_60 (x1 x2 x3 x4 x5 : Bool) :
    check_97e8557f0368_60 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_97e8557f0368_60, and_assoc]
example : (check_97e8557f0368_60 false false false false false, check_97e8557f0368_60 false false false false true, check_97e8557f0368_60 true false false false false) =
    (false, true, true) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十二条　违反本条例规定，生产经营者未遵守限制商品过度包装的强制性标准的，由市场监督管理部门责令改正；拒不改正的，处二千元以上二万元以下罚款；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_97e8557f0368_62 := inBand 200000 2000000
theorem rule_97e8557f0368_62 (fen : Nat) :
    check_97e8557f0368_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_97e8557f0368_62 199999, check_97e8557f0368_62 200000, check_97e8557f0368_62 2000000, check_97e8557f0368_62 2000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十三条　违反本条例规定，未遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，或者未按照国家有关规定报告塑料袋等一次性塑料制品使用、回收情况的，由商务、邮政等部门按照职责分工责令改正，对企业事业单位处一万元以上十万元以下罚款，对其他生产经营者处五百元以上五千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_97e8557f0368_63 := inBand 1000000 10000000
theorem rule_97e8557f0368_63 (fen : Nat) :
    check_97e8557f0368_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_97e8557f0368_63 999999, check_97e8557f0368_63 1000000, check_97e8557f0368_63 10000000, check_97e8557f0368_63 10000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十五条　违反本条例规定，未将生活垃圾分类投放至相应收集容器的，由城市管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
依据前款规定应当受到罚款处罚的个人，自愿参加与生活垃圾分类相关社区服务活动的，城市管理部门可以依法从轻、减轻或者免予处罚。
违反本条例规定，产生生活垃圾的单位擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由城市管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，依法指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由城市管理部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_97e8557f0368_65 := inBand 5000000 50000000
theorem rule_97e8557f0368_65 (fen : Nat) :
    check_97e8557f0368_65 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_97e8557f0368_65 4999999, check_97e8557f0368_65 5000000, check_97e8557f0368_65 50000000, check_97e8557f0368_65 50000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十六条　违反本条例规定，生活垃圾分类投放管理责任人未按照规定设置收集点位、配备收集容器或者对不符合分类投放要求的行为未进行劝告、制止的，由城市管理部门责令改正；拒不改正的，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_97e8557f0368_66 := inBand 300000 3000000
theorem rule_97e8557f0368_66 (fen : Nat) :
    check_97e8557f0368_66 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_97e8557f0368_66 299999, check_97e8557f0368_66 300000, check_97e8557f0368_66 3000000, check_97e8557f0368_66 3000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十七条　违反本条例规定，生活垃圾分类投放管理责任人将生活垃圾交由不符合规定的单位或者其他经营者进行收集、运输、处理的，由城市管理部门责令改正，处一万元以上十万元以下罚款。
违反本条例规定，产生、收集厨余垃圾的单位和其他生产经营者将厨余垃圾交由不具备相应资质条件的单位进行处理的，由城市管理部门责令改正，没收违法所得，处十万元以上一百万元以下罚款；个人有该项行为的，由城市管理部门责令改正，没收违法所得，处一百元以上五百元以下罚款。
违反本条例规定，畜禽养殖场、养殖小区将未经无害化处理的厨余垃圾饲喂畜禽的，由城市管理部门责令改正，可以处十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_97e8557f0368_67 := inBand 1000000 10000000
theorem rule_97e8557f0368_67 (fen : Nat) :
    check_97e8557f0368_67 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_97e8557f0368_67 999999, check_97e8557f0368_67 1000000, check_97e8557f0368_67 10000000, check_97e8557f0368_67 10000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十八条　违反本条例规定，未按照规定取得生活垃圾经营性服务许可证从事生活垃圾经营性收集、运输、处理的，由城市管理部门责令停止违法行为，处五万元以上五十万元以下罚款，没收违法所得。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_97e8557f0368_68 := inBand 5000000 50000000
theorem rule_97e8557f0368_68 (fen : Nat) :
    check_97e8557f0368_68 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_97e8557f0368_68 4999999, check_97e8557f0368_68 5000000, check_97e8557f0368_68 50000000, check_97e8557f0368_68 50000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十九条　违反本条例规定，生活垃圾收集、运输单位将已分类的生活垃圾混合收集、混合运输的，由城市管理部门责令改正，处五万元以上五十万元以下罚款，没收违法所得；情节严重的，吊销其生活垃圾经营性收集、运输服务许可证。
违反本条例规定，生活垃圾收集、运输单位在收集、运输过程中擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由城市管理部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，依法指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_97e8557f0368_69 := inBand 5000000 50000000
theorem rule_97e8557f0368_69 (fen : Nat) :
    check_97e8557f0368_69 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_97e8557f0368_69 4999999, check_97e8557f0368_69 5000000, check_97e8557f0368_69 50000000, check_97e8557f0368_69 50000001) =
    (false, true, true, false) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第七十条　违反本条例规定，生活垃圾处理单位未保持处理设施、设备正常运行或者未按照有关规定和技术标准分类处理生活垃圾的，由城市管理部门责令改正，处五万元以上五十万元以下罚款，没收违法所得；情节严重的，吊销其生活垃圾经营性处理服务许可证。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_97e8557f0368_70 := inBand 5000000 50000000
theorem rule_97e8557f0368_70 (fen : Nat) :
    check_97e8557f0368_70 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_97e8557f0368_70 4999999, check_97e8557f0368_70 5000000, check_97e8557f0368_70 50000000, check_97e8557f0368_70 50000001) =
    (false, true, true, false) := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第二十五条　电力设施与农作物、林木相互妨碍时，按照下列规定处理：
(一)新建、改建或者扩建电力设施作业中，损害农作物或者林木的，电力设施建设单位应当与其所有人或者管理人达成协议，对需砍伐、迁移的树木由电力设施建设单位按规定办理手续，并按照国家和本市有关规定给予其所有人一次性补偿。
(二)在既有电力设施保护区内新种植或者自然生长的林木，可能危及电力设施安全的，电力设施所有人、管理人应当按照规定及时予以修剪或者砍伐，不予补偿。
(三)电力设施所有人、管理人发现林木危及电力设施安全的，应当及时通知林木所有人或者管理人进行修剪；因林木侵犯安全距离造成电力供应中断，需要采取紧急措施处理的，电力设施所有人、管理人可以对林木先行采取修剪、砍伐或者其他处理措施，事后应当在五日内到市容园林、林业等行政主管部门补办相关手续。
日数余量 · 「五日内」
-/
def check_42d4e63e4bc2_25 := remaining .day 5
theorem rule_42d4e63e4bc2_25 (used : Nat) :
    (∃ r : Int, check_42d4e63e4bc2_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_42d4e63e4bc2_25 .day 4, check_42d4e63e4bc2_25 .day 5, check_42d4e63e4bc2_25 .day 6, check_42d4e63e4bc2_25 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第二十九条　违反本条例第十三条第一、二、三项，第十四条，第十五条第二、三、四、五项规定，尚未造成电力设施损坏的，由电力主管部门予以制止，责令其限期改正；拒不改正的，处以五百元以上三千元以下的罚款；拒不改正并造成电力设施损坏的，处以五千元以上一万元以下的罚款，并赔偿损失。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def check_42d4e63e4bc2_29 := inBand 50000 300000
theorem rule_42d4e63e4bc2_29 (fen : Nat) :
    check_42d4e63e4bc2_29 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_42d4e63e4bc2_29 49999, check_42d4e63e4bc2_29 50000, check_42d4e63e4bc2_29 300000, check_42d4e63e4bc2_29 300001) =
    (false, true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第十三条　畜禽养殖场、养殖小区应当在投入生产后十五日内向所在地区畜牧兽医行政主管部门备案。
未备案的畜禽养殖场、养殖小区不得享受国家和本市的相关优惠政策。
日数余量 · 「十五日内」
-/
def check_51f6bbf57ecc_13 := remaining .day 15
theorem rule_51f6bbf57ecc_13 (used : Nat) :
    (∃ r : Int, check_51f6bbf57ecc_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_51f6bbf57ecc_13 .day 14, check_51f6bbf57ecc_13 .day 15, check_51f6bbf57ecc_13 .day 16, check_51f6bbf57ecc_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第三十九条　违反本条例第十八条第一款规定，养殖场、养殖小区的水禽与旱禽、家禽与家畜混养的，由畜牧兽医行政主管部门责令改正；逾期不改正的，由畜牧兽医行政主管部门处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_51f6bbf57ecc_39 := inBand 200000 1000000
theorem rule_51f6bbf57ecc_39 (fen : Nat) :
    check_51f6bbf57ecc_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_51f6bbf57ecc_39 199999, check_51f6bbf57ecc_39 200000, check_51f6bbf57ecc_39 1000000, check_51f6bbf57ecc_39 1000001) =
    (false, true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第四十条　违反本条例第二十三条第二款规定，畜禽和畜禽产品生产者销售未经检测的畜禽或者畜禽产品的，由畜牧兽医行政主管部门责令检测，并处五千元以上二万元以下罚款。销售检测不合格的畜禽产品的，由畜牧兽医行政主管部门责令其追回，予以销毁。货值金额不足五千元的，并处二万元罚款；货值金额五千元以上不足一万元的，并处五万元罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_51f6bbf57ecc_40 := inBand 500000 2000000
theorem rule_51f6bbf57ecc_40 (fen : Nat) :
    check_51f6bbf57ecc_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_51f6bbf57ecc_40 499999, check_51f6bbf57ecc_40 500000, check_51f6bbf57ecc_40 2000000, check_51f6bbf57ecc_40 2000001) =
    (false, true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第四十一条　违反本条例第二十七条规定，销售的畜禽产品未在包装或者标识上标明品名、产地、生产者或者销售者名称、生产日期、保质期等内容的，或者从事屠宰加工的企业或者个人销售未经包装的畜禽内脏的，由畜牧兽医行政主管部门或者市场监督管理部门责令改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_51f6bbf57ecc_41 := inBand 200000 1000000
theorem rule_51f6bbf57ecc_41 (fen : Nat) :
    check_51f6bbf57ecc_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_51f6bbf57ecc_41 199999, check_51f6bbf57ecc_41 200000, check_51f6bbf57ecc_41 1000000, check_51f6bbf57ecc_41 1000001) =
    (false, true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第四十四条　违反本条例第三十七条规定，外埠畜禽和畜禽产品进入本市未经本市动物卫生监督机构检查和防疫消毒的，由动物卫生监督机构处五千元以上三万元以下罚款。
接收未经本市动物卫生监督机构检查和防疫消毒的畜禽和畜禽产品的，由动物卫生监督机构予以警告，并处一万元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_51f6bbf57ecc_44 := inBand 500000 3000000
theorem rule_51f6bbf57ecc_44 (fen : Nat) :
    check_51f6bbf57ecc_44 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_51f6bbf57ecc_44 499999, check_51f6bbf57ecc_44 500000, check_51f6bbf57ecc_44 3000000, check_51f6bbf57ecc_44 3000001) =
    (false, true, true, false) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第三十一条　鼓励知识产权服务业发展，规范知识产权服务，维护公平竞争的市场秩序，提升知识产权服务水平。
知识产权服务机构依法开展知识产权代理、法律、信息、商用化、咨询、培训等执业活动，不得有下列行为：
（一）泄露委托人商业秘密；
（二）以诋毁其他服务机构等不正当手段招揽业务；
（三）就同一事项接受利害关系人双方委托；
（四）其他损害委托人合法权益的行为。
禁止行为 · 「知识产权服务机构依法开展知识产权代理、法律、信息、商用化、咨询、培训等执业活动，不得有下列行为：」
-/
def check_9845eba9a994_31 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_9845eba9a994_31 (x1 x2 x3 x4 : Bool) :
    check_9845eba9a994_31 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_9845eba9a994_31, and_assoc]
example : (check_9845eba9a994_31 false false false false, check_9845eba9a994_31 false false false true, check_9845eba9a994_31 true false false false) =
    (false, true, true) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第四十四条　市场监督管理部门依专利权人或者利害关系人请求，对经认定的专利侵权行为，责令侵权人立即停止侵权行为。
假冒专利的，由市场监督管理部门责令改正并予以公告，没收违法所得，并处违法所得二倍以上四倍以下的罚款；没有违法所得的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def check_9845eba9a994_44 := inBand 5000000 20000000
theorem rule_9845eba9a994_44 (fen : Nat) :
    check_9845eba9a994_44 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_9845eba9a994_44 4999999, check_9845eba9a994_44 5000000, check_9845eba9a994_44 20000000, check_9845eba9a994_44 20000001) =
    (false, true, true, false) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第四十五条　市场监督管理部门依商标权利人或者利害关系人请求，对经认定的商标侵权行为，责令侵权人立即停止侵权行为，没收、销毁侵权商品和主要用于制造侵权商品、伪造注册商标标识的工具，违法经营额五万元以上的，处违法经营额三倍以上五倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，处十万元以上二十五万元以下的罚款。
将未注册商标冒充注册商标使用的，由市场监督管理部门予以制止，限期改正，并予以通报，违法经营额五万元以上的，处违法经营额百分之二十以下的罚款；没有违法经营额或者违法经营额不足五万元的，处一万元以下的罚款。
罚款区间 · 「十万元以上二十五万元以下的罚款」
-/
def check_9845eba9a994_45 := inBand 10000000 25000000
theorem rule_9845eba9a994_45 (fen : Nat) :
    check_9845eba9a994_45 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 15000000 :=
  offset_iff 10000000 25000000 fen (by decide)
example : (check_9845eba9a994_45 9999999, check_9845eba9a994_45 10000000, check_9845eba9a994_45 25000000, check_9845eba9a994_45 25000001) =
    (false, true, true, false) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第四十六条　侵犯著作权同时损害社会公共利益的，由文化和旅游部门责令停止侵权行为，没收违法所得，没收、销毁侵权复制品，违法经营额五万元以上的，处违法经营额三倍以上五倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，处五万元以上二十五万元以下的罚款；情节严重的，没收主要用于制作侵权复制品的材料、工具、设备等。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_9845eba9a994_46 := inBand 5000000 25000000
theorem rule_9845eba9a994_46 (fen : Nat) :
    check_9845eba9a994_46 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_9845eba9a994_46 4999999, check_9845eba9a994_46 5000000, check_9845eba9a994_46 25000000, check_9845eba9a994_46 25000001) =
    (false, true, true, false) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第五十条　将他人注册商标、未注册的驰名商标作为企业名称中的字号使用，误导公众，构成不正当竞争的，由市场监督管理部门责令停止违法行为，没收违法商品，违法经营额五万元以上的，并处违法经营额二倍以上五倍以下的罚款；没有违法经营额或者违法经营额不足五万元的，并处五万元以上二十五万元以下的罚款；情节严重的，吊销营业执照。
罚款区间 · 「五万元以上二十五万元以下的罚款」
-/
def check_9845eba9a994_50 := inBand 5000000 25000000
theorem rule_9845eba9a994_50 (fen : Nat) :
    check_9845eba9a994_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 20000000 :=
  offset_iff 5000000 25000000 fen (by decide)
example : (check_9845eba9a994_50 4999999, check_9845eba9a994_50 5000000, check_9845eba9a994_50 25000000, check_9845eba9a994_50 25000001) =
    (false, true, true, false) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第十九条　禁止下列危害管道安全的行为：
（一）擅自开启、关闭管道阀门；
（二）采用移动、切割、打孔、砸撬、拆卸等手段损坏管道；
（三）移动、毁损、涂改管道标志；
（四）在埋地管道上方巡查便道上行驶重型车辆；
（五）在地面管道线路、架空管道线路和管桥上行走或者放置重物。
禁止行为 · 「禁止下列危害管道安全的行为：」
-/
def check_90dd59f693af_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_90dd59f693af_19 (x1 x2 x3 x4 x5 : Bool) :
    check_90dd59f693af_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_90dd59f693af_19, and_assoc]
example : (check_90dd59f693af_19 false false false false false, check_90dd59f693af_19 false false false false true, check_90dd59f693af_19 true false false false false) =
    (false, true, true) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第二十一条　在管道线路中心线两侧各五米地域范围内，禁止下列危害管道安全的行为：
（一）种植乔木、灌木、藤类、芦苇、竹子或者其他根系深达管道埋设部位可能损坏管道防腐层的深根植物；
（二）取土、采石、用火、堆放重物、排放腐蚀性物质、使用机械工具进行挖掘施工；
（三）挖塘、修渠、修晒场、修建水产养殖场、建温室、建家畜棚圈、建房以及修建其他建筑物、构筑物。
禁止行为 · 「在管道线路中心线两侧各五米地域范围内，禁止下列危害管道安全的行为：」
-/
def check_90dd59f693af_21 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_90dd59f693af_21 (x1 x2 x3 : Bool) :
    check_90dd59f693af_21 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_90dd59f693af_21, and_assoc]
example : (check_90dd59f693af_21 false false false, check_90dd59f693af_21 false false true, check_90dd59f693af_21 true false false) =
    (false, true, true) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第三十六条　管道企业有下列行为之一的，由发展改革部门责令限期改正；逾期不改正的，处三万元以上十万元以下的罚款；对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定对管道进行巡护、检测和维修的；
（二）对不符合安全使用条件的管道未及时更新、改造或者停止使用的；
（三）未依法设置、修复或者更新有关管道标志的；
（四）未按照规定将管道竣工测量图报送备案的；
（五）未制定本企业管道事故应急预案，或者未依法将本企业管道事故应急预案报送备案的；
（六）发生管道事故，未采取有效措施消除或者减轻事故危害的；
（七）未对停止运行、封存、报废的管道采取必要的安全防护措施的。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_90dd59f693af_36 := inBand 3000000 10000000
theorem rule_90dd59f693af_36 (fen : Nat) :
    check_90dd59f693af_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_90dd59f693af_36 2999999, check_90dd59f693af_36 3000000, check_90dd59f693af_36 10000000, check_90dd59f693af_36 10000001) =
    (false, true, true, false) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第三十七条　违反本条例第二十条、第二十一条、第二十三条或者第二十四条第一款的规定，实施危害管道安全行为的，由发展改革部门责令停止违法行为；情节较重的，对单位处二万元以上十万元以下的罚款，对个人处五百元以上二千元以下的罚款；对违法修建的建筑物、构筑物或者其他设施限期拆除；逾期未拆除的，由发展改革部门组织拆除，所需费用由违法行为人承担。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_90dd59f693af_37 := inBand 2000000 10000000
theorem rule_90dd59f693af_37 (fen : Nat) :
    check_90dd59f693af_37 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_90dd59f693af_37 1999999, check_90dd59f693af_37 2000000, check_90dd59f693af_37 10000000, check_90dd59f693af_37 10000001) =
    (false, true, true, false) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第三十九条　违反本条例规定，有下列行为之一的，由发展改革部门责令改正；情节严重的，处五百元以上一千元以下的罚款：
（一）擅自开启、关闭管道阀门的；
（二）移动、毁损、涂改管道标志的；
（三）在埋地管道上方巡查便道上行驶重型车辆的；
（四）在地面管道线路、架空管道线路和管桥上行走或者放置重物的；
（五）阻碍依法进行的管道建设的。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def check_90dd59f693af_39 := inBand 50000 100000
theorem rule_90dd59f693af_39 (fen : Nat) :
    check_90dd59f693af_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_90dd59f693af_39 49999, check_90dd59f693af_39 50000, check_90dd59f693af_39 100000, check_90dd59f693af_39 100001) =
    (false, true, true, false) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第四十条　违反本条例规定，发展改革部门或者其他有关部门有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：
（一）未依法实施行政许可的；
（二）发现违法行为未按照规定查处的；
（三）对应当组织排除的管道外部安全隐患不及时组织排除的；
（四）接到报告或者举报未按照规定及时处理的；
（五）其他不依法履行职责的行为。
任一情形 · 「违反本条例规定，发展改革部门或者其他有关部门有下列行为之一的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处理：」
-/
def check_90dd59f693af_40 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_90dd59f693af_40 (x1 x2 x3 x4 x5 : Bool) :
    check_90dd59f693af_40 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_90dd59f693af_40, and_assoc]
example : (check_90dd59f693af_40 false false false false false, check_90dd59f693af_40 false false false false true, check_90dd59f693af_40 true false false false false) =
    (false, true, true) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第二十三条　地质矿产主管部门自受理采矿权申请之日起三十日内，应当做出准予登记或者不予登记的决定，并书面通知采矿权申请人。
采矿权申请人获准登记的，应当自收到通知之日起三十日内，到地质矿产主管部门缴纳矿业权占用费和矿业权出让收益，办理许可手续，领取采矿许可证，取得采矿权。采矿权人应当在采矿许可证批准的采矿范围内进行开采活动。
矿业权占用费的标准按照国家和本市有关规定执行。
日数余量 · 「自受理采矿权申请之日起三十日内」
-/
def check_f9fb3963a707_23 := remaining .day 30
theorem rule_f9fb3963a707_23 (used : Nat) :
    (∃ r : Int, check_f9fb3963a707_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f9fb3963a707_23 .day 29, check_f9fb3963a707_23 .day 30, check_f9fb3963a707_23 .day 31, check_f9fb3963a707_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十三条　违反本条例规定，重点排放单位未清缴或者未足额清缴碳排放配额的，由市生态环境部门责令改正，处一百万元以上五百万元以下罚款；限期内未完成清缴的，处未清缴的碳排放配额清缴时限前一个月市场交易平均成交价格五倍以上十倍以下罚款，可以责令停产整治。
罚款区间 · 「一百万元以上五百万元以下罚款」
-/
def check_c4127df071bb_73 := inBand 100000000 500000000
theorem rule_c4127df071bb_73 (fen : Nat) :
    check_c4127df071bb_73 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 400000000 :=
  offset_iff 100000000 500000000 fen (by decide)
example : (check_c4127df071bb_73 99999999, check_c4127df071bb_73 100000000, check_c4127df071bb_73 500000000, check_c4127df071bb_73 500000001) =
    (false, true, true, false) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十四条　违反本条例规定，重点排放单位有下列行为之一的，由市生态环境部门责令改正，处五万元以上五十万元以下罚款；拒不改正的，可以责令停产整治：
（一）未按照规定制定并执行温室气体排放数据质量控制方案的；
（二）未按照规定报送排放统计核算数据、温室气体排放报告的；
（三）未按照规定向社会公开温室气体排放报告中的排放量、排放设施、统计核算方法等信息的；
（四）未按照规定保存温室气体排放报告所涉数据的原始记录和管理台账的。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_c4127df071bb_74 := inBand 5000000 50000000
theorem rule_c4127df071bb_74 (fen : Nat) :
    check_c4127df071bb_74 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_c4127df071bb_74 4999999, check_c4127df071bb_74 5000000, check_c4127df071bb_74 50000000, check_c4127df071bb_74 50000001) =
    (false, true, true, false) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十六条　建设单位违反建筑节能标准的，由住房城乡建设部门责令改正，处二十万元以上五十万元以下罚款。
设计单位、施工单位、监理单位违反建筑节能标准的，由住房城乡建设部门责令改正，处十万元以上五十万元以下罚款；情节严重的，由颁发资质证书的部门依法降低资质等级或者吊销资质证书。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_c4127df071bb_76 := inBand 20000000 50000000
theorem rule_c4127df071bb_76 (fen : Nat) :
    check_c4127df071bb_76 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_c4127df071bb_76 19999999, check_c4127df071bb_76 20000000, check_c4127df071bb_76 50000000, check_c4127df071bb_76 50000001) =
    (false, true, true, false) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十七条　违反本条例规定，盗伐林木的，由林业主管部门责令限期在原地或者异地补种盗伐株数一倍以上五倍以下的树木，并处盗伐林木价值五倍以上十倍以下罚款。
滥伐林木的，由林业主管部门责令限期在原地或者异地补种滥伐株数一倍以上三倍以下的树木，可以处滥伐林木价值三倍以上五倍以下罚款。
未经批准擅自迁移、砍伐城市树木的，由城市管理部门责令限期补植；擅自迁移的，并处树木基准价值三倍以上五倍以下罚款，擅自砍伐的，并处树木基准价值五倍以上十倍以下罚款。
未经许可擅自占用城市绿化用地的，由城市管理部门责令限期恢复原状，并可以按照占用面积处每平方米一百元以上三百元以下罚款。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def check_c4127df071bb_77 := inBand 10000 30000
theorem rule_c4127df071bb_77 (fen : Nat) :
    check_c4127df071bb_77 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_c4127df071bb_77 9999, check_c4127df071bb_77 10000, check_c4127df071bb_77 30000, check_c4127df071bb_77 30001) =
    (false, true, true, false) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十八条　违反本条例规定，开（围）垦、填埋自然湿地的，由市和相关区有关主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下罚款。
违反本条例规定，排干自然湿地或者永久性截断自然湿地水源的，由市规划资源主管部门或者相关区湿地保护管理部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_c4127df071bb_78 := inBand 50000 500000
theorem rule_c4127df071bb_78 (fen : Nat) :
    check_c4127df071bb_78 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_c4127df071bb_78 49999, check_c4127df071bb_78 50000, check_c4127df071bb_78 500000, check_c4127df071bb_78 500001) =
    (false, true, true, false) := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文
第六十三条　信用服务机构、行业协会商会、其他企业事业单位及其工作人员违反本条例第二十二条规定的，[由发展改革部门或者法律、行政法规规定]{.mark}的部门责令限期改正，没收违法所得，对单位并处五万元以上十万元以下罚款，情节严重的，处十万元以上三十万元以下罚款；对个人并处一万元以上三万元以下罚款，情节严重的，处三万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3f085cebdfae_63 := inBand 5000000 10000000
theorem rule_3f085cebdfae_63 (fen : Nat) :
    check_3f085cebdfae_63 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3f085cebdfae_63 4999999, check_3f085cebdfae_63 5000000, check_3f085cebdfae_63 10000000, check_3f085cebdfae_63 10000001) =
    (false, true, true, false) := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文
第六十四条　公共信用管理机构、信用服务机构违反本条例第四十一条、第四十二条、第四十三条、第五十一条规定的，由发展改革部门责令限期改正，拒不改正的，可处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_3f085cebdfae_64 := inBand 1000000 5000000
theorem rule_3f085cebdfae_64 (fen : Nat) :
    check_3f085cebdfae_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_3f085cebdfae_64 999999, check_3f085cebdfae_64 1000000, check_3f085cebdfae_64 5000000, check_3f085cebdfae_64 5000001) =
    (false, true, true, false) := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文
第六十六条　本条例自2021年1月1日起施行。
施行日 · 「本条例自2021年1月1日起施行。」
-/
def check_3f085cebdfae_66 := reached 20210101
theorem rule_3f085cebdfae_66 (d : Nat) (h : check_3f085cebdfae_66 d) (later : Nat) (le : d ≤ later) :
    check_3f085cebdfae_66 later := reached_later h le
example : ¬ check_3f085cebdfae_66 20201231 ∧ check_3f085cebdfae_66 20210101 := by
  unfold check_3f085cebdfae_66 reached
  decide

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文
第六十八条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_31d3ab42cd18_68 := reached 20230101
theorem rule_31d3ab42cd18_68 (d : Nat) (h : check_31d3ab42cd18_68 d) (later : Nat) (le : d ≤ later) :
    check_31d3ab42cd18_68 later := reached_later h le
example : ¬ check_31d3ab42cd18_68 20221231 ∧ check_31d3ab42cd18_68 20230101 := by
  unfold check_31d3ab42cd18_68 reached
  decide

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文
第七十四条　本条例自2026年11月1日起施行。
施行日 · 「本条例自2026年11月1日起施行。」
-/
def check_23a30bbbffe6_74 := reached 20261101
theorem rule_23a30bbbffe6_74 (d : Nat) (h : check_23a30bbbffe6_74 d) (later : Nat) (le : d ≤ later) :
    check_23a30bbbffe6_74 later := reached_later h le
example : ¬ check_23a30bbbffe6_74 20261031 ∧ check_23a30bbbffe6_74 20261101 := by
  unfold check_23a30bbbffe6_74 reached
  decide

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文
第二十九条　统计调查对象有虚报、瞒报、伪造、篡改、拒报或者屡次迟报统计资料等违法行为之一的，由市或者区、县统计行政管理部门责令改正，予以通报批评；情节严重的，对负有直接责任的主管人员和其他责任人员由其所在单位或者上级主管部门给予行政处分。
企业事业组织、个体工商户有前款违法行为之一的，由市或者区、县统计行政管理部门予以警告，并按照下列规定处以罚款：
（一）虚报、瞒报统计资料的，对企业事业组织处以二千元以上二万元以下罚款；情节严重的，处以二万元以上五万元以下罚款；并可视情节，对负有直接责任的主管人员和其他责任人员处以三百元以上一千元以下罚款。对个体工商户处以二百元以上二千元以下罚款。
（二）伪造、篡改统计资料的，对企业事业组织处以五千元以上三万元以下罚款；情节严重的，处以三万元以上五万元以下罚款；并可视情节，对负有直接责任的主管人员和其他责任人员处以五百元以上一千元以下罚款。
（三）拒报统计资料的，对企业事业组织处以一千元以上二万元以下罚款；情节严重的，处以二万元以上五万元以下罚款；并可视情节，对负有直接责任的主管人员和其他责任人员处以二百元以上一千元以下罚款。对个体工商户处以五百元以上二千元以下罚款。
（四）屡次迟报统计资料的，对企业事业组织处以五百元以上一千元以下罚款；情节严重的，处以一千元以上五千元以下罚款；并可视情节，对负有直接责任的主管人员和其他责任人员处以五十元以上五百元以下罚款。对个体工商户处以一百元以上五百元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_4f213ae6c14b_29 := inBand 200000 2000000
theorem rule_4f213ae6c14b_29 (fen : Nat) :
    check_4f213ae6c14b_29 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_4f213ae6c14b_29 199999, check_4f213ae6c14b_29 200000, check_4f213ae6c14b_29 2000000, check_4f213ae6c14b_29 2000001) =
    (false, true, true, false) := by decide

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文
第三十一条　单位和个人擅自涂改或者销毁统计原始记录和统计资料的，由市或者区、县统计行政管理部门责令改正，对单位可处以五百元以上一万元以下罚款；对个人可处以一百元以上五百元以下罚款。
罚款区间 · 「五百元以上一万元以下罚款」
-/
def check_4f213ae6c14b_31 := inBand 50000 1000000
theorem rule_4f213ae6c14b_31 (fen : Nat) :
    check_4f213ae6c14b_31 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_4f213ae6c14b_31 49999, check_4f213ae6c14b_31 50000, check_4f213ae6c14b_31 1000000, check_4f213ae6c14b_31 1000001) =
    (false, true, true, false) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第二十四条　公园绿地绿化工程竣工后，由城市管理主管部门组织验收，验收合格后方可交付使用。
建设工程项目的附属绿化工程竣工后，由建设单位组织验收，并在十五日内将竣工验收报告报城市管理主管部门备案。
日数余量 · 「十五日内」
-/
def check_99faa2112e8c_24 := remaining .day 15
theorem rule_99faa2112e8c_24 (used : Nat) :
    (∃ r : Int, check_99faa2112e8c_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_99faa2112e8c_24 .day 14, check_99faa2112e8c_24 .day 15, check_99faa2112e8c_24 .day 16, check_99faa2112e8c_24 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第四十七条　禁止下列破坏古树名木及其生存的生态环境的行为：
（一）非法采伐或者移植古树名木；
（二）买卖、运输、加工非法采伐、移植的古树名木；
（三）挖根、攀树折枝、剥损树皮、过度修剪枝干；
（四）向古树名木灌注有毒有害物质；
（五）在古树名木保护范围内铺设非通透性硬化地面、使用明火、堆放重物、倾倒易燃易爆物品或者有毒有害物质；
（六）在古树名木上刻划、钉钉、架设线缆、缠绕或者悬挂物体等；
（七）借树搭棚或者做支撑物；
（八）破坏古树名木保护设施、保护标志；
（九）其他破坏古树名木及其生存的生态环境的行为。
禁止行为 · 「禁止下列破坏古树名木及其生存的生态环境的行为：」
-/
def check_99faa2112e8c_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_99faa2112e8c_47 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_99faa2112e8c_47 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_99faa2112e8c_47, and_assoc]
example : (check_99faa2112e8c_47 false false false false false false false false false, check_99faa2112e8c_47 false false false false false false false false true, check_99faa2112e8c_47 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第四十九条　因紧急抢险救灾确需临时占用城市绿化用地或者砍伐城市树木的，可以先行占用或者砍伐。险情排除后，抢险救灾单位应当在五日内向城市管理主管部门报告。
日数余量 · 「五日内」
-/
def check_99faa2112e8c_49 := remaining .day 5
theorem rule_99faa2112e8c_49 (used : Nat) :
    (∃ r : Int, check_99faa2112e8c_49 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_99faa2112e8c_49 .day 4, check_99faa2112e8c_49 .day 5, check_99faa2112e8c_49 .day 6, check_99faa2112e8c_49 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第五十二条　禁止下列损害绿化及绿化设施的行为：
（一）向绿地、树穴倾倒有毒有害物质；
（二）占压绿地，损害树根、树干、树皮，利用树木搭建违章建筑；
（三）占用住宅小区绿地，种菜或者饲养家禽家畜等；
（四）在树木或者绿化设施上悬挂广告牌、照明灯具或者其它物品；
（五）在绿地内取土、用火、烧烤；
（六）违反有关标准规范截除树冠；
（七）其他破坏绿化及绿化设施的行为。
禁止行为 · 「禁止下列损害绿化及绿化设施的行为：」
-/
def check_99faa2112e8c_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_99faa2112e8c_52 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_99faa2112e8c_52 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_99faa2112e8c_52, and_assoc]
example : (check_99faa2112e8c_52 false false false false false false false, check_99faa2112e8c_52 false false false false false false true, check_99faa2112e8c_52 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第五十九条　违反本条例第三十九条规定，未经许可擅自占用城市绿化用地或者临时占用期满未按规定进行恢复的，责令限期恢复原状，并可以按照占用面积处以每平方米一百元以上三百元以下的罚款。
罚款区间 · 「一百元以上三百元以下的罚款」
-/
def check_99faa2112e8c_59 := inBand 10000 30000
theorem rule_99faa2112e8c_59 (fen : Nat) :
    check_99faa2112e8c_59 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (check_99faa2112e8c_59 9999, check_99faa2112e8c_59 10000, check_99faa2112e8c_59 30000, check_99faa2112e8c_59 30001) =
    (false, true, true, false) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第六十四条　违反本条例第五十二条规定，损害绿化或者绿化设施的，责令停止违法行为，恢复原状，处以五百元以上五千元以下的罚款；造成树木死亡的，处以树木基准价值五倍以上十倍以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_99faa2112e8c_64 := inBand 50000 500000
theorem rule_99faa2112e8c_64 (fen : Nat) :
    check_99faa2112e8c_64 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_99faa2112e8c_64 49999, check_99faa2112e8c_64 50000, check_99faa2112e8c_64 500000, check_99faa2112e8c_64 500001) =
    (false, true, true, false) := by decide

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文
第二十二条　违反本规定，在绿色生态屏障一级管控区内损害树木花草或者绿化设施的，由市和相关区城市管理部门、林业主管部门按照职责分工，责令停止违法行为，恢复原状，处一千元以上一万元以下罚款；造成树木花草死亡的，处基准价值十倍以上十五倍以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_61ba3e15cbbf_22 := inBand 100000 1000000
theorem rule_61ba3e15cbbf_22 (fen : Nat) :
    check_61ba3e15cbbf_22 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_61ba3e15cbbf_22 99999, check_61ba3e15cbbf_22 100000, check_61ba3e15cbbf_22 1000000, check_61ba3e15cbbf_22 1000001) =
    (false, true, true, false) := by decide

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文
第二十六条　违反本规定，在绿色生态屏障管控地区内开（围）垦、填埋自然湿地的，由市和相关区有关主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并按照破坏湿地面积，处每平方米五百元以上五千元以下罚款；破坏国家重要湿地的，并按照破坏湿地面积，处每平方米一千元以上一万元以下罚款。
违反本规定，在绿色生态屏障管控地区内排干自然湿地或者永久性截断自然湿地水源的，由市规划资源主管部门或者相关区湿地保护管理部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_61ba3e15cbbf_26 := inBand 50000 500000
theorem rule_61ba3e15cbbf_26 (fen : Nat) :
    check_61ba3e15cbbf_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_61ba3e15cbbf_26 49999, check_61ba3e15cbbf_26 50000, check_61ba3e15cbbf_26 500000, check_61ba3e15cbbf_26 500001) =
    (false, true, true, false) := by decide

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文
第二十七条　违反本规定，在绿色生态屏障管控地区内擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧危险废物的，由市和相关区生态环境主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处二十万元以上二百万元以下罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下罚款；造成严重后果的，处二百万元以上五百万元以下罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，依法指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二十万元以上二百万元以下罚款」
-/
def check_61ba3e15cbbf_27 := inBand 20000000 200000000
theorem rule_61ba3e15cbbf_27 (fen : Nat) :
    check_61ba3e15cbbf_27 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_61ba3e15cbbf_27 19999999, check_61ba3e15cbbf_27 20000000, check_61ba3e15cbbf_27 200000000, check_61ba3e15cbbf_27 200000001) =
    (false, true, true, false) := by decide

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文
第四十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_d81165adba48_44 := reached 20240301
theorem rule_d81165adba48_44 (d : Nat) (h : check_d81165adba48_44 d) (later : Nat) (le : d ≤ later) :
    check_d81165adba48_44 later := reached_later h le
example : ¬ check_d81165adba48_44 20240229 ∧ check_d81165adba48_44 20240301 := by
  unfold check_d81165adba48_44 reached
  decide

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文
第六十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_8b2b9d4ca953_60 := reached 20240101
theorem rule_8b2b9d4ca953_60 (d : Nat) (h : check_8b2b9d4ca953_60 d) (later : Nat) (le : d ≤ later) :
    check_8b2b9d4ca953_60 later := reached_later h le
example : ¬ check_8b2b9d4ca953_60 20231231 ∧ check_8b2b9d4ca953_60 20240101 := by
  unfold check_8b2b9d4ca953_60 reached
  decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第十条　市农业行政主管部门应当在收到登记申请资料后十五个工作日内，对申请登记的肥料产品的配方、成分、肥效和安全性进行审核。符合要求的，发放肥料登记证，并予以公告；不符合要求的，应当书面通知申请者，并说明理由。
工作日数余量 · 「十五个工作日内」
-/
def check_f226822ee1b4_10 := remaining .workday 15
theorem rule_f226822ee1b4_10 (used : Nat) :
    (∃ r : Int, check_f226822ee1b4_10 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_f226822ee1b4_10 .workday 14, check_f226822ee1b4_10 .workday 15, check_f226822ee1b4_10 .workday 16, check_f226822ee1b4_10 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第三十六条　违反本条例规定，肥料检验机构、试验单位伪造检验结果或者出具虚假报告的，由市农业行政主管部门或者法律、法规规定的其他部门责令改正，对单位处五万元以上十万元以下罚款，对直接负责的主管人员和其他直接责任人员处一万元以上五万元以下罚款；有违法所得的，并处没收违法所得；情节严重的，取消其检验、试验资格。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_f226822ee1b4_36 := inBand 5000000 10000000
theorem rule_f226822ee1b4_36 (fen : Nat) :
    check_f226822ee1b4_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_f226822ee1b4_36 4999999, check_f226822ee1b4_36 5000000, check_f226822ee1b4_36 10000000, check_f226822ee1b4_36 10000001) =
    (false, true, true, false) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第三十七条　违反本条例规定，生产、经营应当登记而未经登记的肥料产品或者肥料产品的有效成分及含量与登记证批准内容不符的，由土壤肥料管理机构责令停止生产、经营，没收其违法所得及产品，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_f226822ee1b4_37 := inBand 500000 2000000
theorem rule_f226822ee1b4_37 (fen : Nat) :
    check_f226822ee1b4_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_f226822ee1b4_37 499999, check_f226822ee1b4_37 500000, check_f226822ee1b4_37 2000000, check_f226822ee1b4_37 2000001) =
    (false, true, true, false) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第四十二条　违反本条例规定，肥料产品包装、标识（标签）、使用说明书不符合规定要求的，由土壤肥料管理机构责令限期改正；情节严重的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_f226822ee1b4_42 := inBand 200000 1000000
theorem rule_f226822ee1b4_42 (fen : Nat) :
    check_f226822ee1b4_42 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_f226822ee1b4_42 199999, check_f226822ee1b4_42 200000, check_f226822ee1b4_42 1000000, check_f226822ee1b4_42 1000001) =
    (false, true, true, false) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第四十三条　违反本条例规定，外地肥料产品进入本市销售未备案的，由土壤肥料管理机构责令限期改正；逾期不改正的，处五百元以上两千元以下罚款。
罚款区间 · 「五百元以上两千元以下罚款」
-/
def check_f226822ee1b4_43 := inBand 50000 200000
theorem rule_f226822ee1b4_43 (fen : Nat) :
    check_f226822ee1b4_43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_f226822ee1b4_43 49999, check_f226822ee1b4_43 50000, check_f226822ee1b4_43 200000, check_f226822ee1b4_43 200001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第十三条　非生活用水户临时用水的，应当提前三十日向节水主管部门提出用水计划指标，经核定后方可用水。
节水主管部门应当自收到申请后十五日内予以答复，逾期不答复的视为同意。
日数余量 · 「十五日内」
-/
def check_4d01c3ceb63c_13 := remaining .day 15
theorem rule_4d01c3ceb63c_13 (used : Nat) :
    (∃ r : Int, check_4d01c3ceb63c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_4d01c3ceb63c_13 .day 14, check_4d01c3ceb63c_13 .day 15, check_4d01c3ceb63c_13 .day 16, check_4d01c3ceb63c_13 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十一条　非生活用水户未取得用水计划指标用水的，由节水主管部门责令限期改正，并处二万元以上二十万元以下罚款。
将公共消防设施用水取作他用的，由节水主管部门责令改正，并可处一万元以下罚款；情节严重的，处一万元以上十万元以下罚款。
供水企业向未取得用水计划指标的非生活用水户供水的，由节水主管部门责令限期改正；逾期不改正的，处二万元以上二十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_4d01c3ceb63c_51 := inBand 1000000 10000000
theorem rule_4d01c3ceb63c_51 (fen : Nat) :
    check_4d01c3ceb63c_51 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_4d01c3ceb63c_51 999999, check_4d01c3ceb63c_51 1000000, check_4d01c3ceb63c_51 10000000, check_4d01c3ceb63c_51 10000001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十二条　从地下或者河道、水库直接取水未按规定安装计量设施的，由节水主管部门责令改正，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处一万元以上二万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_4d01c3ceb63c_52 := inBand 1000000 2000000
theorem rule_4d01c3ceb63c_52 (fen : Nat) :
    check_4d01c3ceb63c_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_4d01c3ceb63c_52 999999, check_4d01c3ceb63c_52 1000000, check_4d01c3ceb63c_52 2000000, check_4d01c3ceb63c_52 2000001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十三条　违反本条例有下列行为之一的，由节水主管部门责令限期改正，并可处五千元以下罚款；情节严重的，处五千元以上十万元以下罚款:
（一）逾期不缴纳超计划用水加价水费、水资源费的；
（二）未按规定进行水平衡测试或者经测试发现不合格未整改的；
（三）对消防、绿化、环卫用水设施不及时维修，造成水泄漏流失或者取作他用的；
（四）对公园、花园以及建筑物、构筑物附属绿地实行大水漫灌的。
有前款第二项规定行为的，由节水主管部门约谈其负责人，并限制其用水量。
罚款区间 · 「五千元以上十万元以下罚款」
-/
def check_4d01c3ceb63c_53 := inBand 500000 10000000
theorem rule_4d01c3ceb63c_53 (fen : Nat) :
    check_4d01c3ceb63c_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_4d01c3ceb63c_53 499999, check_4d01c3ceb63c_53 500000, check_4d01c3ceb63c_53 10000000, check_4d01c3ceb63c_53 10000001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十六条　洗浴业、水上娱乐、游泳场馆、人工滑雪场和高尔夫球场等取用水未采取节水措施的，由节水主管部门责令限期改正，逾期不改正的处一万元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_4d01c3ceb63c_56 := inBand 1000000 2000000
theorem rule_4d01c3ceb63c_56 (fen : Nat) :
    check_4d01c3ceb63c_56 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_4d01c3ceb63c_56 999999, check_4d01c3ceb63c_56 1000000, check_4d01c3ceb63c_56 2000000, check_4d01c3ceb63c_56 2000001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十七条　以水为原料生产饮料、纯净水，未采用节水措施或者未将生产后的尾水回收利用的，由节水主管部门责令限期整改，逾期不改正的处五千元以上二万元以下罚款；情节严重的，处二万元以上二十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_4d01c3ceb63c_57 := inBand 500000 2000000
theorem rule_4d01c3ceb63c_57 (fen : Nat) :
    check_4d01c3ceb63c_57 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_4d01c3ceb63c_57 499999, check_4d01c3ceb63c_57 500000, check_4d01c3ceb63c_57 2000000, check_4d01c3ceb63c_57 2000001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十八条　营业性洗车场（点）违反规定使用自来水、地下水冲洗车辆的，由节水主管部门责令停止违法行为，暂扣洗车器具，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_4d01c3ceb63c_58 := inBand 500000 5000000
theorem rule_4d01c3ceb63c_58 (fen : Nat) :
    check_4d01c3ceb63c_58 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_4d01c3ceb63c_58 499999, check_4d01c3ceb63c_58 500000, check_4d01c3ceb63c_58 5000000, check_4d01c3ceb63c_58 5000001) =
    (false, true, true, false) := by decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文
第六十一条　节能服务机构从事节能咨询、设计、评估、检测、审计、认证等活动提供虚假信息或者报告的，由节能行政主管部门责令改正，没收违法所得，并处五万元以上十万元以下的罚款。法律、法规另有规定的从其规定。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_bd5974a5473a_61 := inBand 5000000 10000000
theorem rule_bd5974a5473a_61 (fen : Nat) :
    check_bd5974a5473a_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_bd5974a5473a_61 4999999, check_bd5974a5473a_61 5000000, check_bd5974a5473a_61 10000000, check_bd5974a5473a_61 10000001) =
    (false, true, true, false) := by decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文
第六十三条　重点用能单位不按照规定设立能源管理岗位、聘任能源管理负责人或者不将设立、聘任情况报市节能行政主管部门和有关部门备案的，由节能行政主管部门责令改正；拒不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def check_bd5974a5473a_63 := inBand 1000000 3000000
theorem rule_bd5974a5473a_63 (fen : Nat) :
    check_bd5974a5473a_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_bd5974a5473a_63 999999, check_bd5974a5473a_63 1000000, check_bd5974a5473a_63 3000000, check_bd5974a5473a_63 3000001) =
    (false, true, true, false) := by decide

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文
第九条　有下列情形之一且事迹突出的，应当确认为见义勇为：
（一）制止危害国家安全、公共安全或者妨害社会管理秩序的违法犯罪行为的；
（二）制止侵害国家、集体的财产或者他人人身、财产权益的违法犯罪行为的；
（三）主动协助公安、司法机关侦破重大刑事案件或者协助追捕犯罪嫌疑人、逃犯的；
（四）抢险、救灾、救人表现突出的；
（五）其他见义勇为情形。
任一情形 · 「有下列情形之一且事迹突出的，应当确认为见义勇为：」
-/
def check_43572fc1f7f1_9 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43572fc1f7f1_9 (x1 x2 x3 x4 x5 : Bool) :
    check_43572fc1f7f1_9 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43572fc1f7f1_9, and_assoc]
example : (check_43572fc1f7f1_9 false false false false false, check_43572fc1f7f1_9 false false false false true, check_43572fc1f7f1_9 true false false false false) =
    (false, true, true) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第三十八条　违反本条例第十八条、第十九条、第二十条第（四）项规定的，责令停止使用，可处以一千元以下罚款；情节严重的，可处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_7a93d9ae69e7_38 := inBand 100000 1000000
theorem rule_7a93d9ae69e7_38 (fen : Nat) :
    check_7a93d9ae69e7_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_7a93d9ae69e7_38 99999, check_7a93d9ae69e7_38 100000, check_7a93d9ae69e7_38 1000000, check_7a93d9ae69e7_38 1000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第二十条　禁止下列危害轨道交通设施设备安全的行为：
（一）损坏隧道、轨道、路基、高架、车站、通风亭、冷却塔、变电站、管线、护栏护网等设施；
（二）损坏车辆或者干扰车辆正常运行；
（三）损坏或者干扰机电、电缆、自动售检票、视频监控设备、通信信号、供电系统及站外附属设施等；
（四）损坏、移动、遮盖安全、消防、疏散、导向、站牌等标志、监测设施以及安全防护设备；
（五）擅自在高架桥梁及附属结构上钻孔打眼、搭设电线或者其他承力绳索、设置附着物；
（六）其他危害轨道交通设施设备安全的行为。
禁止行为 · 「禁止下列危害轨道交通设施设备安全的行为：」
-/
def check_c1d7edb43805_20 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c1d7edb43805_20 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c1d7edb43805_20 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c1d7edb43805_20, and_assoc]
example : (check_c1d7edb43805_20 false false false false false false, check_c1d7edb43805_20 false false false false false true, check_c1d7edb43805_20 true false false false false false) =
    (false, true, true) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第三十二条　禁止下列危害轨道交通运营安全的行为：
（一）阻碍列车正常运行或者强行上下车；
（二）擅自进入轨道、隧道等高度危险活动区域或者控制室、车辆驾驶室等非公共区域；
（三）攀爬或者跨越高架、围墙、护栏护网、闸机、屏蔽门等设施；
（四）擅自操作有警示标志的按钮和开关装置，在非紧急状态下动用紧急或者安全装置；
（五）在轨道交通车站出入口五米范围内停放车辆、乱设摊点等，妨碍乘客通行和救援疏散；
（六）在通风口、车站出入口五十米范围内存放有毒、有害、易燃、易爆、放射性和腐蚀性等物品；
（七）在出入口、通风亭、变电站、冷却塔周边躺卧、留宿、堆放和晾晒物品；
（八）在地面或者高架线路两侧各一百米范围内升放风筝、气球等低空飘浮物体和无人机等低空飞行器；
（九）向列车或者其他轨道交通设施设备投掷物品；
（十）在轨道线路上放置、丢弃障碍物；
（十一）在运行的自动扶梯上逆行；
（十二）其他危害轨道交通运营和乘客安全的行为。
禁止行为 · 「禁止下列危害轨道交通运营安全的行为：」
-/
def check_c1d7edb43805_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_c1d7edb43805_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_c1d7edb43805_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_c1d7edb43805_32, and_assoc]
example : (check_c1d7edb43805_32 false false false false false false false false false false false false, check_c1d7edb43805_32 false false false false false false false false false false false true, check_c1d7edb43805_32 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十一条　违反本条例第十五条规定，设置广告、商业设施影响正常运营，影响安全标志和乘客导向标识的识别、设施设备的使用和检修，挤占出入口、通道和应急疏散设施空间，或者在车站站台、站厅层设置妨碍安全疏散的非运营设施的，由交通运输管理部门责令限期改正；逾期未改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c1d7edb43805_41 := inBand 2000000 10000000
theorem rule_c1d7edb43805_41 (fen : Nat) :
    check_c1d7edb43805_41 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c1d7edb43805_41 1999999, check_c1d7edb43805_41 2000000, check_c1d7edb43805_41 10000000, check_c1d7edb43805_41 10000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十三条　违反本条例第十九条规定，轨道交通地面、高架线路沿线新建、改建的建筑物、构筑物或者植物、堆积物等妨碍行车瞭望、侵入轨道交通线路限界，其所有者或者管理者不采取措施消除影响的，由交通运输管理部门责令限期改正；逾期未改正的，对单位处五千元以上三万元以下罚款，对个人处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c1d7edb43805_43 := inBand 500000 3000000
theorem rule_c1d7edb43805_43 (fen : Nat) :
    check_c1d7edb43805_43 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c1d7edb43805_43 499999, check_c1d7edb43805_43 500000, check_c1d7edb43805_43 3000000, check_c1d7edb43805_43 3000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十四条　违反本条例第二十条规定，实施危害轨道交通设施设备安全行为的，轨道交通运营单位应当予以制止，并由交通运输管理部门责令改正，可以对单位处三千元以上三万元以下罚款，对个人处一千元以上五千元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_c1d7edb43805_44 := inBand 300000 3000000
theorem rule_c1d7edb43805_44 (fen : Nat) :
    check_c1d7edb43805_44 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_c1d7edb43805_44 299999, check_c1d7edb43805_44 300000, check_c1d7edb43805_44 3000000, check_c1d7edb43805_44 3000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十五条　违反本条例规定，轨道交通运营单位有下列行为之一的，由交通运输管理部门责令限期改正；逾期未改正的，处五千元以上三万元以下罚款，并可以对其主要负责人处三千元以上一万元以下罚款：
（一）未全程参与试运行的；
（二）未建立风险数据库和隐患排查手册的；
（三）未对设施设备定期检查、检测评估和及时养护维修、更新改造的；
（四）未建立巡查管理制度或者未对轨道交通设施设备和安全保护区开展日常安全巡查的；
（五）未对重点岗位人员进行考核和安全背景审查的；
（六）列车驾驶员未按照规定取得职业准入资格的；
（七）未对列车驾驶员定期开展心理测试或者未将心理测试不符合要求的列车驾驶员调整工作岗位的；
（八）进行改建、扩建、设施设备重大养护维修、更新改造或者系统调试等作业未制定安全防护方案的；
（九）未建立本单位运营突发事件应急预案体系的；
（十）未储备必要的应急物资，未配备专业应急救援装备，或者未建立应急救援队伍的；
（十一）未按照规定组织运营突发事件应急演练的。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_c1d7edb43805_45 := inBand 500000 3000000
theorem rule_c1d7edb43805_45 (fen : Nat) :
    check_c1d7edb43805_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_c1d7edb43805_45 499999, check_c1d7edb43805_45 500000, check_c1d7edb43805_45 3000000, check_c1d7edb43805_45 3000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十六条　违反本条例第二十四条规定，轨道交通运营单位未按照要求报告运营安全风险隐患整改情况的，由交通运输管理部门责令限期改正，处十万元以下罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_c1d7edb43805_46 := inBand 10000000 20000000
theorem rule_c1d7edb43805_46 (fen : Nat) :
    check_c1d7edb43805_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_c1d7edb43805_46 9999999, check_c1d7edb43805_46 10000000, check_c1d7edb43805_46 20000000, check_c1d7edb43805_46 20000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十七条　违反本条例第三十二条规定，实施危害轨道交通运营安全行为的，轨道交通运营单位应当予以制止，并由交通运输管理部门责令改正，可以对个人处五十元以上五百元以下罚款，对单位处五百元以上三千元以下罚款；情节严重的，对个人处五百元以上五千元以下罚款，对单位处三千元以上三万元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_c1d7edb43805_47 := inBand 5000 50000
theorem rule_c1d7edb43805_47 (fen : Nat) :
    check_c1d7edb43805_47 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_c1d7edb43805_47 4999, check_c1d7edb43805_47 5000, check_c1d7edb43805_47 50000, check_c1d7edb43805_47 50001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十八条　违反本条例规定，轨道交通运营单位有下列行为之一的，由交通运输管理部门责令改正，处一万元以上五万元以下罚款：
（一）进行改建、扩建、设施设备重大养护维修、更新改造或者系统调试等作业，未经交通运输管理部门同意擅自暂停线路运营或者缩短运营时间，或者暂停线路运营、缩短运营时间未按照要求及时告知公众的；
（二）因应急需要采取限流、封站、暂停运营等措施，未及时告知公众或者未向交通运输管理部门报告的。
任一情形 · 「违反本条例规定，轨道交通运营单位有下列行为之一的，由交通运输管理部门责令改正，处一万元以上五万元以下罚款：」
-/
def check_c1d7edb43805_48 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_c1d7edb43805_48 (x1 x2 : Bool) :
    check_c1d7edb43805_48 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_c1d7edb43805_48]
example : (check_c1d7edb43805_48 false false, check_c1d7edb43805_48 false true, check_c1d7edb43805_48 true false) =
    (false, true, true) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第五十七条　驾驶电动自行车、残疾人机动轮椅车上道路通行，有下列情形之一的，由公安机关交通管理部门予以处罚：
（一）未按照规定安装号牌；
（二）故意遮挡、污损号牌；
（三）使用其他非机动车的号牌；
（四）伪造、变造或者使用伪造、变造的非机动车号牌。
驾驶人违反前款第一项、第二项规定情形的，处警告或者五十元罚款；违反前款第三项、第四项规定情形的，由公安机关交通管理部门收缴号牌，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_a97898b6f428_57 := inBand 20000 100000
theorem rule_a97898b6f428_57 (fen : Nat) :
    check_a97898b6f428_57 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_a97898b6f428_57 19999, check_a97898b6f428_57 20000, check_a97898b6f428_57 100000, check_a97898b6f428_57 100001) =
    (false, true, true, false) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第五十八条　乘车人有下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款：
（一）明知驾驶人无驾驶证、饮酒或者吸毒，仍乘坐其驾驶的机动车的；
（二）乘坐货运机动车时，坐在车厢栏板上或者站立的。
任一情形 · 「乘车人有下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款：」
-/
def check_a97898b6f428_58 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a97898b6f428_58 (x1 x2 : Bool) :
    check_a97898b6f428_58 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a97898b6f428_58]
example : (check_a97898b6f428_58 false false, check_a97898b6f428_58 false true, check_a97898b6f428_58 true false) =
    (false, true, true) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第五十九条　行人有下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款：
（一）在交叉路口、车行道等地点散发宣传品、兜售商品或者乞讨的；
（二）进入高速公路、城市快速路的；
（三）在车行道上等候车辆或者招呼营运车辆的；
（四）通过路口或者横过道路时，浏览电子设备的。
任一情形 · 「行人有下列情形之一的，由公安机关交通管理部门处警告或者五十元罚款：」
-/
def check_a97898b6f428_59 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_a97898b6f428_59 (x1 x2 x3 x4 : Bool) :
    check_a97898b6f428_59 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_a97898b6f428_59, and_assoc]
example : (check_a97898b6f428_59 false false false false, check_a97898b6f428_59 false false false true, check_a97898b6f428_59 true false false false) =
    (false, true, true) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第六十三条　已投入使用的停车场擅自停止使用或者改作他用的，由公安机关交通管理部门责令限期改正，并可按设计泊位数每一泊位处一千元以上二千元以下罚款。
擅自设置道路停车泊位或者在道路上使用地桩、地锁、锥筒等物体妨碍车辆停放和通行的，由公安机关交通管理部门责令限期改正，并可处二百元以上一千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_a97898b6f428_63 := inBand 100000 200000
theorem rule_a97898b6f428_63 (fen : Nat) :
    check_a97898b6f428_63 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_a97898b6f428_63 99999, check_a97898b6f428_63 100000, check_a97898b6f428_63 200000, check_a97898b6f428_63 200001) =
    (false, true, true, false) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第六十四条　互联网租赁自行车经营企业未按照国家和本市有关规定投放车辆的，由交通运输部门责令改正；拒不改正的，可以限制车辆投放，并可处五万元以上十万元以下罚款。
互联网租赁自行车经营企业未按照国家和本市有关规定履行车辆停放管理责任，或者未及时清理违规停放、存在安全隐患、不能提供服务的互联网租赁自行车的，由城市管理部门责令改正；拒不改正的，并可处一万元以上五万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a97898b6f428_64 := inBand 5000000 10000000
theorem rule_a97898b6f428_64 (fen : Nat) :
    check_a97898b6f428_64 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a97898b6f428_64 4999999, check_a97898b6f428_64 5000000, check_a97898b6f428_64 10000000, check_a97898b6f428_64 10000001) =
    (false, true, true, false) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第六十五条　驾驶叉车、场地观光游览车等非道路车辆上道路行驶的，由公安机关交通管理部门处二百元以上五百元以下罚款，并责令当事人采取托运等措施驶离道路。
使用电动滑板车、平衡车等非道路车辆或者滑行工具上道路行驶的，由公安机关交通管理部门处警告或者五十元罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_a97898b6f428_65 := inBand 20000 50000
theorem rule_a97898b6f428_65 (fen : Nat) :
    check_a97898b6f428_65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_a97898b6f428_65 19999, check_a97898b6f428_65 20000, check_a97898b6f428_65 50000, check_a97898b6f428_65 50001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第五十一条　交通运输主管部门应当建立健全公开办事和举报投诉制度，并将有关事项向社会公布。交通运输主管部门收到举报投诉后，应当在二十日内依法处理，并予以答复。
日数余量 · 「二十日内」
-/
def check_b31ded5f9ff3_51 := remaining .day 20
theorem rule_b31ded5f9ff3_51 (used : Nat) :
    (∃ r : Int, check_b31ded5f9ff3_51 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_b31ded5f9ff3_51 .day 19, check_b31ded5f9ff3_51 .day 20, check_b31ded5f9ff3_51 .day 21, check_b31ded5f9ff3_51 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第五十六条　违反本条例规定，道路运输经营者未按照道路运输证注明的范围从事道路运输活动的，由交通运输主管部门责令限期改正，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_b31ded5f9ff3_56 := inBand 100000 500000
theorem rule_b31ded5f9ff3_56 (fen : Nat) :
    check_b31ded5f9ff3_56 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_b31ded5f9ff3_56 99999, check_b31ded5f9ff3_56 100000, check_b31ded5f9ff3_56 500000, check_b31ded5f9ff3_56 500001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第五十七条　违反本条例规定，客运经营者和危险货物运输经营者允许其他单位或者个人的道路运输车辆挂靠本单位经营的，由交通运输主管部门责令限期改正，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_b31ded5f9ff3_57 := inBand 1000000 5000000
theorem rule_b31ded5f9ff3_57 (fen : Nat) :
    check_b31ded5f9ff3_57 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_b31ded5f9ff3_57 999999, check_b31ded5f9ff3_57 1000000, check_b31ded5f9ff3_57 5000000, check_b31ded5f9ff3_57 5000001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第五十八条　违反本条例规定，客运经营者有下列情形之一的，由交通运输主管部门责令限期改正，处一千元以上二千元以下罚款；情节严重的，由原许可机关吊销相应道路运输经营许可证：
（一）在高速公路封闭路段内上下旅客的；
（二）在途中滞留、甩客的；
（三）因特殊原因确需旅客换乘车辆，降低换乘客车类型等级或者另收费用的。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def check_b31ded5f9ff3_58 := inBand 100000 200000
theorem rule_b31ded5f9ff3_58 (fen : Nat) :
    check_b31ded5f9ff3_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (check_b31ded5f9ff3_58 99999, check_b31ded5f9ff3_58 100000, check_b31ded5f9ff3_58 200000, check_b31ded5f9ff3_58 200001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第六十条　违反本条例规定，客运站经营者出售未经批准的站点车票的，由交通运输主管部门责令限期改正；逾期拒不改正的，处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_b31ded5f9ff3_60 := inBand 300000 1000000
theorem rule_b31ded5f9ff3_60 (fen : Nat) :
    check_b31ded5f9ff3_60 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_b31ded5f9ff3_60 299999, check_b31ded5f9ff3_60 300000, check_b31ded5f9ff3_60 1000000, check_b31ded5f9ff3_60 1000001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第六十一条　违反本条例规定，机动车维修经营者有下列情形之一的，由交通运输主管部门责令限期改正；逾期拒不改正的，处三千元以上一万元以下罚款：
（一）未向托修方提供维修费用明细单的；
（二）超出备案经营范围维修机动车的；
（三）擅自扩大机动车维修项目的。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_b31ded5f9ff3_61 := inBand 300000 1000000
theorem rule_b31ded5f9ff3_61 (fen : Nat) :
    check_b31ded5f9ff3_61 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_b31ded5f9ff3_61 299999, check_b31ded5f9ff3_61 300000, check_b31ded5f9ff3_61 1000000, check_b31ded5f9ff3_61 1000001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第六十四条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_b31ded5f9ff3_64 := reached 20240301
theorem rule_b31ded5f9ff3_64 (d : Nat) (h : check_b31ded5f9ff3_64 d) (later : Nat) (le : d ≤ later) :
    check_b31ded5f9ff3_64 later := reached_later h le
example : ¬ check_b31ded5f9ff3_64 20240229 ∧ check_b31ded5f9ff3_64 20240301 := by
  unfold check_b31ded5f9ff3_64 reached
  decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文
第四十一条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_898ca07b41fa_41 := reached 20250101
theorem rule_898ca07b41fa_41 (d : Nat) (h : check_898ca07b41fa_41 d) (later : Nat) (le : d ≤ later) :
    check_898ca07b41fa_41 later := reached_later h le
example : ¬ check_898ca07b41fa_41 20241231 ∧ check_898ca07b41fa_41 20250101 := by
  unfold check_898ca07b41fa_41 reached
  decide

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文
第三十六条　本条例自2026年9月1日起施行。
施行日 · 「本条例自2026年9月1日起施行。」
-/
def check_64f87b800f49_36 := reached 20260901
theorem rule_64f87b800f49_36 (d : Nat) (h : check_64f87b800f49_36 d) (later : Nat) (le : d ≤ later) :
    check_64f87b800f49_36 later := reached_later h le
example : ¬ check_64f87b800f49_36 20260831 ∧ check_64f87b800f49_36 20260901 := by
  unfold check_64f87b800f49_36 reached
  decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文
第四十二条　违反本条例规定，工程管理责任单位对不符合防洪（含防潮）标准或者有严重质量缺陷的防洪抗旱工程设施，未按照水行政主管部门要求采取除险加固措施，按期消除危险的，由水行政主管部门责令限期改正，并处一万元以上五万元以下罚款；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_9a1738c56eb8_42 := inBand 1000000 5000000
theorem rule_9a1738c56eb8_42 (fen : Nat) :
    check_9a1738c56eb8_42 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_9a1738c56eb8_42 999999, check_9a1738c56eb8_42 1000000, check_9a1738c56eb8_42 5000000, check_9a1738c56eb8_42 5000001) =
    (false, true, true, false) := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文
第八条　文化主管部门和其他有关部门进行非物质文化遗产调查，应当对非物质文化遗产予以认定，并通过记录、建档等方式，妥善保存相关实物和资料。其他有关部门应当自调查结束之日起六十日内，将调查所取得的实物图片、资料复制件汇交给同级文化主管部门。
文化主管部门应当建立健全非物质文化遗产档案管理制度，按照有关规定接收、整理、保管非物质文化遗产档案，并采取必要的保护措施，防止档案的损毁或者丢失。
文化主管部门应当健全非物质文化遗产信息采集和共享机制，依法公开非物质文化遗产相关信息。
日数余量 · 「自调查结束之日起六十日内」
-/
def check_15cc1f10c5cf_8 := remaining .day 60
theorem rule_15cc1f10c5cf_8 (used : Nat) :
    (∃ r : Int, check_15cc1f10c5cf_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_15cc1f10c5cf_8 .day 59, check_15cc1f10c5cf_8 .day 60, check_15cc1f10c5cf_8 .day 61, check_15cc1f10c5cf_8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文
第九条　境外组织或者个人在本市进行非物质文化遗产调查，应当报市文化主管部门批准，并自调查结束之日起三十日内，提交调查报告和调查中取得的实物图片、资料复制件等。
境外组织在本市进行非物质文化遗产调查，应当与境内非物质文化遗产学术研究机构合作进行。
日数余量 · 「自调查结束之日起三十日内」
-/
def check_15cc1f10c5cf_9 := remaining .day 30
theorem rule_15cc1f10c5cf_9 (used : Nat) :
    (∃ r : Int, check_15cc1f10c5cf_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_15cc1f10c5cf_9 .day 29, check_15cc1f10c5cf_9 .day 30, check_15cc1f10c5cf_9 .day 31, check_15cc1f10c5cf_9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文
第十条　进行非物质文化遗产调查，应当征得调查对象的同意，尊重其风俗习惯，并不得有下列行为：
（一）非法占有或者损毁相关实物和资料；
（二）歪曲或者滥用调查成果；
（三）其他损害调查对象合法权益的行为。
禁止行为 · 「进行非物质文化遗产调查，应当征得调查对象的同意，尊重其风俗习惯，并不得有下列行为：」
-/
def check_15cc1f10c5cf_10 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_15cc1f10c5cf_10 (x1 x2 x3 : Bool) :
    check_15cc1f10c5cf_10 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_15cc1f10c5cf_10, and_assoc]
example : (check_15cc1f10c5cf_10 false false false, check_15cc1f10c5cf_10 false false true, check_15cc1f10c5cf_10 true false false) =
    (false, true, true) := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文
第十三条　列入名录的项目，应当符合下列条件：
（一）体现中华优秀传统文化，具有典型性、代表性；
（二）具有历史、文学、艺术、科学价值；
（三）在一定地域范围内世代传承，具有清晰的传承脉络，至今仍以活态形式存在；
（四）特色鲜明，在本区域内有较大影响力。
全部条件 · 「列入名录的项目，应当符合下列条件：」
-/
def check_15cc1f10c5cf_13 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_15cc1f10c5cf_13 (x1 x2 x3 x4 : Bool) :
    check_15cc1f10c5cf_13 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_15cc1f10c5cf_13, and_assoc]
example : (check_15cc1f10c5cf_13 true true true true, check_15cc1f10c5cf_13 true true true false, check_15cc1f10c5cf_13 false true true true) =
    (true, false, false) := by decide

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文
第三十一条　对学校的调查结论，学生或者学生的监护人可以向学校的教育行政主管部门提出申诉请求。
教育行政主管部门接到申诉请求，应当按照有关规定组成调查组，自接到申请之日起十五日内作出处理，并将处理结果书面通知学校、学生或者学生的监护人。
日数余量 · 「自接到申请之日起十五日内」
-/
def check_7c815777aa26_31 := remaining .day 15
theorem rule_7c815777aa26_31 (used : Nat) :
    (∃ r : Int, check_7c815777aa26_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7c815777aa26_31 .day 14, check_7c815777aa26_31 .day 15, check_7c815777aa26_31 .day 16, check_7c815777aa26_31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文
第三十五条　未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：
（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；
（二）多次实施严重危害社会的行为；
（三）拒不接受或者配合矫治教育措施；
（四）法律、行政法规规定的其他情形。
任一情形 · 「未成年人有下列情形之一的，经专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校接受专门教育：」
-/
def check_7748fcb17c58_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7748fcb17c58_35 (x1 x2 x3 x4 : Bool) :
    check_7748fcb17c58_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7748fcb17c58_35, and_assoc]
example : (check_7748fcb17c58_35 false false false false, check_7748fcb17c58_35 false false false true, check_7748fcb17c58_35 true false false false) =
    (false, true, true) := by decide

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文
第五十六条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_7748fcb17c58_56 := reached 20221101
theorem rule_7748fcb17c58_56 (d : Nat) (h : check_7748fcb17c58_56 d) (later : Nat) (le : d ≤ later) :
    check_7748fcb17c58_56 later := reached_later h le
example : ¬ check_7748fcb17c58_56 20221031 ∧ check_7748fcb17c58_56 20221101 := by
  unfold check_7748fcb17c58_56 reached
  decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第三十三条　禁止在食用农产品生产经营活动中从事下列行为：
（一）使用国家禁止使用的农业投入品以及其他有毒有害物质；
（二）超范围或者超剂量使用农业投入品；
（三）收获、屠宰、捕捞未达到安全间隔期、休药期的食用农产品；
（四）对畜禽、畜禽产品灌注水或者注入其他物质；
（五）在食用农产品屠宰、清洗、保鲜、包装、贮存、运输等过程中使用不符合有关强制性规定的清洗剂、防腐剂等物质以及工具、包装材料；
（六）在水产养殖中使用假、劣水产养殖用兽药，未取得许可证明文件的水产养殖用饲料、饲料添加剂，以及禁止使用的药品、停用兽药、人用药、原料药、农药和其他化学物质；
（七）法律、法规、规章规定禁止的其他行为。
禁止行为 · 「禁止在食用农产品生产经营活动中从事下列行为：」
-/
def check_19272fb95564_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_19272fb95564_33 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_19272fb95564_33 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_19272fb95564_33, and_assoc]
example : (check_19272fb95564_33 false false false false false false false, check_19272fb95564_33 false false false false false false true, check_19272fb95564_33 true false false false false false false) =
    (false, true, true) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第五十三条　申请食品小作坊许可，应当具备下列条件：
（一）生产加工场所卫生环境整洁，与有毒、有害场所以及其他污染源保持规定距离；
（二）生活区与生产加工区有效分隔；
（三）具有相应的生产设备、设施以及防腐保鲜、防虫、防尘、垃圾处理等卫生防护设施；
（四）建立食品从业人员管理和保证食品安全的规章制度。
全部条件 · 「申请食品小作坊许可，应当具备下列条件：」
-/
def check_19272fb95564_53 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_19272fb95564_53 (x1 x2 x3 x4 : Bool) :
    check_19272fb95564_53 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_19272fb95564_53, and_assoc]
example : (check_19272fb95564_53 true true true true, check_19272fb95564_53 true true true false, check_19272fb95564_53 false true true true) =
    (true, false, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第五十五条　申请小餐饮许可，应当具备下列条件：
（一）经营场所卫生环境整洁，通风良好，与有毒、有害场所以及其他污染源保持规定距离；
（二）具有与经营食品品种、数量相适应的经营布局、工艺流程、设备设施以及防腐保鲜、防虫、防尘、垃圾处理等卫生防护设施；
（三）依法建立进货查验和采购记录制度。
全部条件 · 「申请小餐饮许可，应当具备下列条件：」
-/
def check_19272fb95564_55 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_19272fb95564_55 (x1 x2 x3 : Bool) :
    check_19272fb95564_55 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_19272fb95564_55, and_assoc]
example : (check_19272fb95564_55 true true true, check_19272fb95564_55 true true false, check_19272fb95564_55 false true true) =
    (true, false, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第六十二条　食品小作坊、小餐饮终止食品生产经营的，应当在二十个工作日内向原发证部门提交注销申请书，由原发证部门办理注销手续。
工作日数余量 · 「二十个工作日内」
-/
def check_19272fb95564_62 := remaining .workday 20
theorem rule_19272fb95564_62 (used : Nat) :
    (∃ r : Int, check_19272fb95564_62 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_19272fb95564_62 .workday 19, check_19272fb95564_62 .workday 20, check_19272fb95564_62 .workday 21, check_19272fb95564_62 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第八十六条　违反本条例规定，未取得食品小作坊、小餐饮许可从事食品生产加工或者餐饮服务活动的，由食品安全监督管理部门责令改正，并处二千元以上二万元以下罚款。
违反本条例规定，食品摊贩从事食品经营活动未进行备案的，由食品安全监督管理部门责令限期改正；逾期拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_19272fb95564_86 := inBand 200000 2000000
theorem rule_19272fb95564_86 (fen : Nat) :
    check_19272fb95564_86 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_19272fb95564_86 199999, check_19272fb95564_86 200000, check_19272fb95564_86 2000000, check_19272fb95564_86 2000001) =
    (false, true, true, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第八十七条　食品小作坊在生产加工活动中违反本条例第五十二条规定的，由食品安全监督管理部门责令改正，并处三千元以上三万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_19272fb95564_87 := inBand 300000 3000000
theorem rule_19272fb95564_87 (fen : Nat) :
    check_19272fb95564_87 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_19272fb95564_87 299999, check_19272fb95564_87 300000, check_19272fb95564_87 3000000, check_19272fb95564_87 3000001) =
    (false, true, true, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第八十八条　食品小作坊未按照许可的食品类别从事食品生产加工活动的，视为未取得食品小作坊许可从事食品生产加工活动，依照本条例第八十六条第一款的规定予以处罚。
食品小作坊在生产加工活动中违反本条例第五十八条第一款第二项至第十项规定的，由食品安全监督管理部门责令限期改正；逾期拒不改正的，处二千元以上二万元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_19272fb95564_88 := inBand 200000 2000000
theorem rule_19272fb95564_88 (fen : Nat) :
    check_19272fb95564_88 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_19272fb95564_88 199999, check_19272fb95564_88 200000, check_19272fb95564_88 2000000, check_19272fb95564_88 2000001) =
    (false, true, true, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第八十九条　小餐饮超出许可的经营项目从事食品经营活动，未按照规定申请变更小餐饮许可的，由食品安全监督管理部门责令改正，没收违法所得，并处二百元以上二千元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
小餐饮在经营活动中违反本条例第五十九条第二项至第九项规定的，由食品安全监督管理部门责令限期改正；逾期拒不改正的，处二百元以上一千元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
小餐饮在经营活动中违反本条例第六十一条规定的，由食品安全监督管理部门责令改正，没收违法所得，并处三百元以上三千元以下罚款；情节严重的，责令停产停业，直至吊销许可证。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_19272fb95564_89 := inBand 20000 200000
theorem rule_19272fb95564_89 (fen : Nat) :
    check_19272fb95564_89 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_19272fb95564_89 19999, check_19272fb95564_89 20000, check_19272fb95564_89 200000, check_19272fb95564_89 200001) =
    (false, true, true, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第九十条　食品摊贩在经营活动中违反本条例第六十条规定的，由食品安全监督管理部门责令限期改正；逾期拒不改正的，处五十元以上五百元以下罚款；情节严重的，责令停产停业。
食品摊贩在经营活动中违反本条例第六十一条规定的，由食品安全监督管理部门责令改正，没收违法所得，并处三百元以上三千元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_19272fb95564_90 := inBand 5000 50000
theorem rule_19272fb95564_90 (fen : Nat) :
    check_19272fb95564_90 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_19272fb95564_90 4999, check_19272fb95564_90 5000, check_19272fb95564_90 50000, check_19272fb95564_90 50001) =
    (false, true, true, false) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第九十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_19272fb95564_94 := reached 20240501
theorem rule_19272fb95564_94 (d : Nat) (h : check_19272fb95564_94 d) (later : Nat) (le : d ≤ later) :
    check_19272fb95564_94 later := reached_later h le
example : ¬ check_19272fb95564_94 20240430 ∧ check_19272fb95564_94 20240501 := by
  unfold check_19272fb95564_94 reached
  decide

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文
第三十七条　本条例自2025年12月1日起施行。
施行日 · 「本条例自2025年12月1日起施行。」
-/
def check_82fe368a224f_37 := reached 20251201
theorem rule_82fe368a224f_37 (d : Nat) (h : check_82fe368a224f_37 d) (later : Nat) (le : d ≤ later) :
    check_82fe368a224f_37 later := reached_later h le
example : ¬ check_82fe368a224f_37 20251130 ∧ check_82fe368a224f_37 20251201 := by
  unfold check_82fe368a224f_37 reached
  decide

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文
第五十四条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_3cc4e70e5bb8_54 := reached 20260101
theorem rule_3cc4e70e5bb8_54 (d : Nat) (h : check_3cc4e70e5bb8_54 d) (later : Nat) (le : d ≤ later) :
    check_3cc4e70e5bb8_54 later := reached_later h le
example : ¬ check_3cc4e70e5bb8_54 20251231 ∧ check_3cc4e70e5bb8_54 20260101 := by
  unfold check_3cc4e70e5bb8_54 reached
  decide

end LocalLaw.Supplement
