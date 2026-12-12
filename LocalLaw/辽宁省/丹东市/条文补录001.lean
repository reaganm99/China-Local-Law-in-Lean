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

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文
第六十六条　地方性法规有下列情形之一的，应当予以修改或者废止：
（一）与宪法、法律、行政法规、本省的地方性法规相抵触的；
（二）因经济社会发展、重大政策调整，地方性法规存在明显不适应的；
（三）地方性法规之间对同一事项规定不一致或者不协调的；
（四）需要修改或废止的其他情形。
任一情形 · 「地方性法规有下列情形之一的，应当予以修改或者废止：」
-/
def check_ceb1fe453721_66 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_ceb1fe453721_66 (x1 x2 x3 x4 : Bool) :
    check_ceb1fe453721_66 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_ceb1fe453721_66, and_assoc]
example : (check_ceb1fe453721_66 false false false false, check_ceb1fe453721_66 false false false true, check_ceb1fe453721_66 true false false false) =
    (false, true, true) := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文
第三十二条　养老机构及其工作人员应当尊重入住老年人的人格尊严，依法保障老年人的人身和财产权益。不得有下列行为：
（一）谩骂、侮辱、虐待、殴打老年人；
（二）偷盗、骗取、强行索要或者故意损毁老年人的财物；
（三）泄露老年人的隐私；
（四）诱导、欺骗老年人消费和投资；
（五）其他侵害老年人权益的行为。
禁止行为 · 「不得有下列行为：」
-/
def check_76b65bc62918_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_76b65bc62918_32 (x1 x2 x3 x4 x5 : Bool) :
    check_76b65bc62918_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_76b65bc62918_32, and_assoc]
example : (check_76b65bc62918_32 false false false false false, check_76b65bc62918_32 false false false false true, check_76b65bc62918_32 true false false false false) =
    (false, true, true) := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文
第七十二条　本条例自2025年6月1日起施行。
施行日 · 「本条例自2025年6月1日起施行。」
-/
def check_76b65bc62918_72 := reached 20250601
theorem rule_76b65bc62918_72 (d : Nat) (h : check_76b65bc62918_72 d) (later : Nat) (le : d ≤ later) :
    check_76b65bc62918_72 later := reached_later h le
example : ¬ check_76b65bc62918_72 20250531 ∧ check_76b65bc62918_72 20250601 := by
  unfold check_76b65bc62918_72 reached
  decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文
第二十八条　农村垃圾处置设施、场所运行单位违反本条例第十七条规定，有下列情形之一的，由县（市）区城乡建设行政主管部门处二万元以上五万元以下罚款：
（一）未按照有关规定处置垃圾的；
（二）未进行技术升级改造，破坏周边环境的。
任一情形 · 「农村垃圾处置设施、场所运行单位违反本条例第十七条规定，有下列情形之一的，由县（市）区城乡建设行政主管部门处二万元以上五万元以下罚款：」
-/
def check_78f27b9850b9_28 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_78f27b9850b9_28 (x1 x2 : Bool) :
    check_78f27b9850b9_28 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_78f27b9850b9_28]
example : (check_78f27b9850b9_28 false false, check_78f27b9850b9_28 false true, check_78f27b9850b9_28 true false) =
    (false, true, true) := by decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文
第二十九条　违反本条例第十八条规定，擅自拆除、迁移、改建、停用农村垃圾收集、转运、处置设施、场所或者擅自改变其用途的，由县（市）区城乡建设行政主管部门责令停止违法行为，限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_78f27b9850b9_29 := inBand 1000000 5000000
theorem rule_78f27b9850b9_29 (fen : Nat) :
    check_78f27b9850b9_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_78f27b9850b9_29 999999, check_78f27b9850b9_29 1000000, check_78f27b9850b9_29 5000000, check_78f27b9850b9_29 5000001) =
    (false, true, true, false) := by decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文
第三十条　违反本条例第十九条规定的，由县（市）区城乡建设行政主管部门责令停止违法行为，限期改正，并对单位处五千元以上五万元以下罚款，对个人处二百元以下罚款。
法律、法规另有规定的，从其规定。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_78f27b9850b9_30 := inBand 500000 5000000
theorem rule_78f27b9850b9_30 (fen : Nat) :
    check_78f27b9850b9_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_78f27b9850b9_30 499999, check_78f27b9850b9_30 500000, check_78f27b9850b9_30 5000000, check_78f27b9850b9_30 5000001) =
    (false, true, true, false) := by decide

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文
第三十一条　违反本条例第二十条规定的，由县（市）区城乡建设行政主管部门按照下列规定处罚：
（一）将已分类的垃圾混合投放的，责令限期改正；逾期未改正的，处一百元以下罚款；
（二）将已分类的垃圾混合收集、运输的，对垃圾收集、运输责任主体处三千元以上二万元以下罚款；
（三）将已分类的垃圾混合处置的，对垃圾处置设施、场所运行单位处三万元以上五万元以下罚款。
罚款区间 · 「三千元以上二万元以下罚款」
-/
def check_78f27b9850b9_31 := inBand 300000 2000000
theorem rule_78f27b9850b9_31 (fen : Nat) :
    check_78f27b9850b9_31 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 1700000 :=
  offset_iff 300000 2000000 fen (by decide)
example : (check_78f27b9850b9_31 299999, check_78f27b9850b9_31 300000, check_78f27b9850b9_31 2000000, check_78f27b9850b9_31 2000001) =
    (false, true, true, false) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文
第二十条　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当向市、县（市）城乡规划主管部门申请核发建设项目选址意见书。
受理申请的城乡规划主管部门应当依法审查，对项目选址符合城乡规划要求的，应当自受理申请之日起二十个工作日内核发建设项目选址意见书；对不符合城乡规划要求的，不予核发，书面告知申请人并说明理由。
建设项目规划选址需要调整城乡规划的，应当先依法调整城乡规划后再核发建设项目选址意见书。
取得选址意见书的建设项目，在有效期内需要对选址意见书所规定的内容进行调整或者变更的，应当经原核发部门批准。
取得建设项目选址意见书一年内尚未获得建设项目批准或者核准的，应当在有效期满前三十日内向原核发部门申请办理延期手续，经批准可以延期一次，延长期限不得超过一年。有效期满未办理延期手续或者延长期限届满仍未获得建设项目批准、核准的，选址意见书自行失效。
建设项目所依据的批准、核准文件被依法撤销、撤回、吊销，或者土地使用权被依法收回的，相应的项目选址意见书由原核发部门依法予以注销。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_afed4ad3c930_20 := remaining .workday 20
theorem rule_afed4ad3c930_20 (used : Nat) :
    (∃ r : Int, check_afed4ad3c930_20 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_afed4ad3c930_20 .workday 19, check_afed4ad3c930_20 .workday 20, check_afed4ad3c930_20 .workday 21, check_afed4ad3c930_20 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文
第二十五条　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向市、县（市）城乡规划主管部门申请核发建设工程规划许可证。
受理申请的城乡规划主管部门应当依法审核。对符合要求的，应当自受理申请之日起二十个工作日内核发建设工程规划许可证；对不符合要求的不予核发，书面告知申请人并说明理由。
建设项目需分期建设的，城乡规划主管部门根据使用土地的有关证明文件和分期建设的内容，分期核发建设工程规划许可证。各期核发的建设工程规划许可计入容积率规模总和，不得超出规划条件及修建性详细规划或者建设工程设计方案总平面图的要求。
建设单位或者个人取得建设工程规划许可证后，在建设项目开工前,应当按照建设项目所在地城乡规划主管部门规定，在施工现场设置建设工程规划许可公告牌。
建设单位或者个人取得建设工程规划许可证后，应当在一年内向市、县（市）建设管理部门申请施工许可。需要延期的，应当在建设工程规划许可证有效期满前三十日内向原核发部门申请办理延期手续，经批准可以延期一次，延长期限不得超过一年。有效期满未获得施工许可证或者申请延期未批准的，建设工程规划许可证自行失效。
实行建设工程规划许可告知承诺制，具体规定由城乡规划主管部门另行制定，报本级人民政府批准后执行。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_afed4ad3c930_25 := remaining .workday 20
theorem rule_afed4ad3c930_25 (used : Nat) :
    (∃ r : Int, check_afed4ad3c930_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_afed4ad3c930_25 .workday 19, check_afed4ad3c930_25 .workday 20, check_afed4ad3c930_25 .workday 21, check_afed4ad3c930_25 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文
第五十三条　违反本条例第三十二条规定，建设单位或者个人未经城乡规划主管部门审定立面更新方案或者未按照规划部门审定的立面更新方案擅自施工的，由城乡规划主管部门责令停止建设、限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_afed4ad3c930_53 := inBand 500000 2000000
theorem rule_afed4ad3c930_53 (fen : Nat) :
    check_afed4ad3c930_53 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_afed4ad3c930_53 499999, check_afed4ad3c930_53 500000, check_afed4ad3c930_53 2000000, check_afed4ad3c930_53 2000001) =
    (false, true, true, false) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第二十八条　供热管理实行供热质量保证金制度。供热单位应当于供热期前向供热行政主管部门指定的银行存入供热质量保证金。供热质量保证金实行专户管理，专款专用，用于发生供热温度不达标、供热单位违规收费或者未按规定期限供热等情况时，对用户的退费和赔偿。
供热质量保证金由供热行政主管部门监督使用，其储蓄收益归供热单位所有。供热期满或者供热单位退出供热市场时，供热行政主管部门应当将供热质量保证金及利息返还给供热单位。供热质量保证金扣缴后，供热单位应当在三十日内补齐。
供热质量保证金的收取及管理办法由市供热行政主管部门另行制定。
日数余量 · 「三十日内」
-/
def check_428261599381_28 := remaining .day 30
theorem rule_428261599381_28 (used : Nat) :
    (∃ r : Int, check_428261599381_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_428261599381_28 .day 29, check_428261599381_28 .day 30, check_428261599381_28 .day 31, check_428261599381_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第三十一条　供热行政主管部门应当建立城市供热信息平台管理制度，实现供热信息共享和网络化监督管理，对供热设施运行情况实时远程监控，采集供热数据信息，并向社会公开。具备条件的供热单位应当建立供热信息监控平台，并与供热行政主管部门建立的供热信息平台进行联网。
供热行政主管部门应当建立供热质量综合评价制度，对供热单位的供热设施运行、维护服务以及安全管理等情况进行检查和考核，并建立诚信档案。供热期满后三十日内，对供热单位进行供热质量综合评价，并将评价结果向社会公布。
供热行政主管部门应当建立供用热举报和投诉制度，公布举报电话和电子信箱，受理举报和投诉，依法调查处理，并将处理结果告知举报人或者投诉人。
日数余量 · 「三十日内」
-/
def check_428261599381_31 := remaining .day 30
theorem rule_428261599381_31 (used : Nat) :
    (∃ r : Int, check_428261599381_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_428261599381_31 .day 29, check_428261599381_31 .day 30, check_428261599381_31 .day 31, check_428261599381_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第四十三条　供热单位有下列情形之一，供热行政主管部门应当实施应急接管：
（一）供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
（二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
（三）擅自停业或者歇业的；
（四）无故中断供热持续四十八小时，或者缩短供热运行期的；
（五）用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
（六）供热单位申请被接管的；
（七）其他严重影响供热公共利益的。
任一情形 · 「供热单位有下列情形之一，供热行政主管部门应当实施应急接管：」
-/
def check_428261599381_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_428261599381_43 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_428261599381_43 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_428261599381_43, and_assoc]
example : (check_428261599381_43 false false false false false false false, check_428261599381_43 false false false false false false true, check_428261599381_43 true false false false false false false) =
    (false, true, true) := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第五十三条　本条例自2018年11月1日起施行。
施行日 · 「本条例自2018年11月1日起施行。」
-/
def check_428261599381_53 := reached 20181101
theorem rule_428261599381_53 (d : Nat) (h : check_428261599381_53 d) (later : Nat) (le : d ≤ later) :
    check_428261599381_53 later := reached_later h le
example : ¬ check_428261599381_53 20181031 ∧ check_428261599381_53 20181101 := by
  unfold check_428261599381_53 reached
  decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第四十六条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_2de90f02b8fc_46 := reached 20210601
theorem rule_2de90f02b8fc_46 (d : Nat) (h : check_2de90f02b8fc_46 d) (later : Nat) (le : d ≤ later) :
    check_2de90f02b8fc_46 later := reached_later h le
example : ¬ check_2de90f02b8fc_46 20210531 ∧ check_2de90f02b8fc_46 20210601 := by
  unfold check_2de90f02b8fc_46 reached
  decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文
第三十一条　本条例自2023年5月1日起施行。
施行日 · 「本条例自2023年5月1日起施行。」
-/
def check_29cafb5215a4_31 := reached 20230501
theorem rule_29cafb5215a4_31 (d : Nat) (h : check_29cafb5215a4_31 d) (later : Nat) (le : d ≤ later) :
    check_29cafb5215a4_31 later := reached_later h le
example : ¬ check_29cafb5215a4_31 20230430 ∧ check_29cafb5215a4_31 20230501 := by
  unfold check_29cafb5215a4_31 reached
  decide

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文
第三十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_a57559c58517_34 := reached 20240501
theorem rule_a57559c58517_34 (d : Nat) (h : check_a57559c58517_34 d) (later : Nat) (le : d ≤ later) :
    check_a57559c58517_34 later := reached_later h le
example : ¬ check_a57559c58517_34 20240430 ∧ check_a57559c58517_34 20240501 := by
  unfold check_a57559c58517_34 reached
  decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第四十三条　违反本条例第二十六条第二款、第三款规定，由水行政主管部门责令停止违法行为，限期补办手续；逾期不补办的，责令限期拆除，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_094012389146_43 := inBand 1000000 10000000
theorem rule_094012389146_43 (fen : Nat) :
    check_094012389146_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_094012389146_43 999999, check_094012389146_43 1000000, check_094012389146_43 10000000, check_094012389146_43 10000001) =
    (false, true, true, false) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第四十五条　违反本条例第二十九条规定，有下列行为之一的，由水行政主管部门按照下列规定予以处罚：
（一）弃置矿渣、石渣、煤灰、泥土、垃圾等，向河道中倾倒渣土、排放泥浆的，责令停止违法行为、采取补救措施，可以处一万元以下罚款；情节严重或者造成重大损失的，可以处一万元以上五万元以下罚款；
（二）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动的，责令其纠正违法行为、采取补救措施，处警告、没收违法所得，可以并处一万元以下罚款；情节严重或者造成重大损失的，可以并处一万元以上五万元以下罚款。
任一情形 · 「违反本条例第二十九条规定，有下列行为之一的，由水行政主管部门按照下列规定予以处罚：」
-/
def check_094012389146_45 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_094012389146_45 (x1 x2 : Bool) :
    check_094012389146_45 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_094012389146_45]
example : (check_094012389146_45 false false, check_094012389146_45 false true, check_094012389146_45 true false) =
    (false, true, true) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第四十六条　违反本条例第三十条规定，擅自砍伐护堤、护岸林木的，由水行政主管部门责令其纠正违法行为、采取补救措施，处警告、没收违法所得，可以并处一万元以下罚款；情节严重或者造成重大损失的，可以并处一万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_094012389146_46 := inBand 1000000 10000000
theorem rule_094012389146_46 (fen : Nat) :
    check_094012389146_46 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_094012389146_46 999999, check_094012389146_46 1000000, check_094012389146_46 10000000, check_094012389146_46 10000001) =
    (false, true, true, false) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第四十八条　违反本条例第三十九条规定，有下列行为之一的，由水行政主管部门按照下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）未办理河道采砂许可证进行采砂或者在禁采区、禁采期、临时禁采期采砂的，责令停止违法行为，没收违法所得，可以扣押采砂作业机具，并处五万元以上十万元以下罚款；情节严重的，并处十万元以上二十万元以下罚款；
（二）伪造、涂改、出租、出借或者私自转让河道采砂许可证的，没收违法所得，并处一万元以上五万元以下罚款，收缴伪造、涂改、出租、出借或者私自转让的河道采砂许可证。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_094012389146_48 := inBand 5000000 10000000
theorem rule_094012389146_48 (fen : Nat) :
    check_094012389146_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_094012389146_48 4999999, check_094012389146_48 5000000, check_094012389146_48 10000000, check_094012389146_48 10000001) =
    (false, true, true, false) := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第五十一条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_094012389146_51 := reached 20210601
theorem rule_094012389146_51 (d : Nat) (h : check_094012389146_51 d) (later : Nat) (le : d ≤ later) :
    check_094012389146_51 later := reached_later h le
example : ¬ check_094012389146_51 20210531 ∧ check_094012389146_51 20210601 := by
  unfold check_094012389146_51 reached
  decide

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文
第三十三条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_c4f8dae6f95c_33 := reached 20240701
theorem rule_c4f8dae6f95c_33 (d : Nat) (h : check_c4f8dae6f95c_33 d) (later : Nat) (le : d ≤ later) :
    check_c4f8dae6f95c_33 later := reached_later h le
example : ¬ check_c4f8dae6f95c_33 20240630 ∧ check_c4f8dae6f95c_33 20240701 := by
  unfold check_c4f8dae6f95c_33 reached
  decide

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文
第二十六条　销售草莓及其产品时不得有下列行为：
（一）销售冒用丹东草莓质量标志的草莓；
（二）将非丹东草莓加工的产品冒充丹东草莓产品进行销售；
（三）掺杂掺假、以次充好，销售不符合质量安全标准的草莓及其产品；
（四）法律、法规禁止的其他行为。
禁止行为 · 「销售草莓及其产品时不得有下列行为：」
-/
def check_b7136f5f1f43_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_b7136f5f1f43_26 (x1 x2 x3 x4 : Bool) :
    check_b7136f5f1f43_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_b7136f5f1f43_26, and_assoc]
example : (check_b7136f5f1f43_26 false false false false, check_b7136f5f1f43_26 false false false true, check_b7136f5f1f43_26 true false false false) =
    (false, true, true) := by decide

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文
第四十一条　违反本条例第二十二条规定，丹东草莓种植企业、农民专业合作社、农业社会化服务组织未建立、保存草莓种植记录，或者伪造、变造草莓种植记录的，由市、县（市、区）农业农村主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_b7136f5f1f43_41 := inBand 200000 2000000
theorem rule_b7136f5f1f43_41 (fen : Nat) :
    check_b7136f5f1f43_41 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_b7136f5f1f43_41 199999, check_b7136f5f1f43_41 200000, check_b7136f5f1f43_41 2000000, check_b7136f5f1f43_41 2000001) =
    (false, true, true, false) := by decide

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文
第四十二条　违反本条例第二十六条第一项规定，销售冒用丹东草莓质量标志的草莓的，由市、县（市、区）农业农村主管部门按照职责责令改正，没收违法所得；违法销售的草莓货值金额不足五千元的，并处五千元以上五万元以下罚款，货值金额五千元以上的，并处货值金额十倍以上二十倍以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b7136f5f1f43_42 := inBand 500000 5000000
theorem rule_b7136f5f1f43_42 (fen : Nat) :
    check_b7136f5f1f43_42 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b7136f5f1f43_42 499999, check_b7136f5f1f43_42 500000, check_b7136f5f1f43_42 5000000, check_b7136f5f1f43_42 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
