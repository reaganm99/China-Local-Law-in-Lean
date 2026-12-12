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

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文
第五十八条　市人民政府制定的政府规章，应当于发布之日起三十日内报送市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_c3732a083d8c_58 := remaining .day 30
theorem rule_c3732a083d8c_58 (used : Nat) :
    (∃ r : Int, check_c3732a083d8c_58 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c3732a083d8c_58 .day 29, check_c3732a083d8c_58 .day 30, check_c3732a083d8c_58 .day 31, check_c3732a083d8c_58 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文
第六十九条　市人民代表大会及其常务委员会制定的地方性法规和常务委员会对地方性法规的解释应当在公布后十五日内，将公告、法规文本、法规说明等有关备案材料送省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_c3732a083d8c_69 := remaining .day 15
theorem rule_c3732a083d8c_69 (used : Nat) :
    (∃ r : Int, check_c3732a083d8c_69 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_c3732a083d8c_69 .day 14, check_c3732a083d8c_69 .day 15, check_c3732a083d8c_69 .day 16, check_c3732a083d8c_69 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第十二条　业主委员会由业主大会会议选举产生，由五人以上单数组成。业主委员会委员实行任期制，每届任期不超过五年，可以连选连任，业主委员会委员具有同等表决权。
业主委员会委员应当具备下列条件：
（一）本物业管理区域内业主；
（二）具有完全民事行为能力；
（三）遵守国家有关法律、法规；
（四）遵守业主大会议事规则、管理规约，模范履行业主义务；
（五）热心公益事业，责任心强，具有一定的组织协调能力和必要的工作时间；
（六）本人及其近亲属不在为本物业管理区域提供服务的物业服务企业任职。
全部条件 · 「业主委员会委员应当具备下列条件：」
-/
def check_a0ee6a018fa7_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_a0ee6a018fa7_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_a0ee6a018fa7_12 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_a0ee6a018fa7_12, and_assoc]
example : (check_a0ee6a018fa7_12 true true true true true true, check_a0ee6a018fa7_12 true true true true true false, check_a0ee6a018fa7_12 false true true true true true) =
    (true, false, false) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第十六条　业主委员会委员有下列情形之一的，委员资格自情形发生之日起自然终止，由业主委员会向业主公示，并提请业主大会确认：
（一）不再是本物业管理区域内业主；
（二）以书面形式向业主委员会提出辞职；
（三）因健康等原因无法履行职责且未提出辞职。
任一情形 · 「业主委员会委员有下列情形之一的，委员资格自情形发生之日起自然终止，由业主委员会向业主公示，并提请业主大会确认：」
-/
def check_a0ee6a018fa7_16 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0ee6a018fa7_16 (x1 x2 x3 : Bool) :
    check_a0ee6a018fa7_16 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0ee6a018fa7_16, and_assoc]
example : (check_a0ee6a018fa7_16 false false false, check_a0ee6a018fa7_16 false false true, check_a0ee6a018fa7_16 true false false) =
    (false, true, true) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第二十四条　物业承接查验档案资料属于全体业主所有，物业服务人应当妥善保管。物业交接后三十日内，物业服务人应当将承接查验档案资料复制报送街道办事处、乡镇人民政府。
物业服务人在物业服务终止十日前，应当向业主委员会或者居民委员会、村民委员会移交物业承接查验档案资料。
日数余量 · 「三十日内」
-/
def check_a0ee6a018fa7_24 := remaining .day 30
theorem rule_a0ee6a018fa7_24 (used : Nat) :
    (∃ r : Int, check_a0ee6a018fa7_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a0ee6a018fa7_24 .day 29, check_a0ee6a018fa7_24 .day 30, check_a0ee6a018fa7_24 .day 31, check_a0ee6a018fa7_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第三十七条　违反本条例第二十三条规定，不按规定移交有关资料的，由县级以上人民政府住房和城乡建设部门责令限期改正；逾期仍不移交有关资料的，对建设单位、物业服务人予以通报，并处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a0ee6a018fa7_37 := inBand 1000000 10000000
theorem rule_a0ee6a018fa7_37 (fen : Nat) :
    check_a0ee6a018fa7_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a0ee6a018fa7_37 999999, check_a0ee6a018fa7_37 1000000, check_a0ee6a018fa7_37 10000000, check_a0ee6a018fa7_37 10000001) =
    (false, true, true, false) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第三十八条　违反本条例第二十五条第一款规定，建设单位在物业管理区域内不按照规定配置必要的物业管理用房的，由县级以上人民政府住房和城乡建设部门责令限期改正，给予警告，没收违法所得，并处十万元以上五十万元以下的罚款。
违反本条例第二十五条第二款规定，未经业主大会同意，物业服务人擅自改变物业管理用房用途的，由县级以上住房和城乡建设部门责令限期改正，给予警告，并处一万元以上十万元以下的罚款；有收益的，所得收益用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a0ee6a018fa7_38 := inBand 10000000 50000000
theorem rule_a0ee6a018fa7_38 (fen : Nat) :
    check_a0ee6a018fa7_38 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a0ee6a018fa7_38 9999999, check_a0ee6a018fa7_38 10000000, check_a0ee6a018fa7_38 50000000, check_a0ee6a018fa7_38 50000001) =
    (false, true, true, false) := by decide

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文
第四十三条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_a0ee6a018fa7_43 := reached 20240101
theorem rule_a0ee6a018fa7_43 (d : Nat) (h : check_a0ee6a018fa7_43 d) (later : Nat) (le : d ≤ later) :
    check_a0ee6a018fa7_43 later := reached_later h le
example : ¬ check_a0ee6a018fa7_43 20231231 ∧ check_a0ee6a018fa7_43 20240101 := by
  unfold check_a0ee6a018fa7_43 reached
  decide

/- 《酒泉市农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a
原文
第二十五条　禁止下列损毁农田防护林的行为：
（一）毁林开垦、采石、采砂、采土；
（二）排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成农田防护林污染的清淤底泥、尾矿、矿渣等；
（三）在幼林地内砍柴、毁苗、放牧；
（四）盗伐、滥伐农田防护林林木；
（五）采取剥树皮、烧树、灌洒药剂等手段蓄意造成农田防护林林木死亡；
（六）其他损毁农田防护林的行为。
禁止行为 · 「禁止下列损毁农田防护林的行为：」
-/
def check_e13c6e9a5fe4_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e13c6e9a5fe4_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e13c6e9a5fe4_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e13c6e9a5fe4_25, and_assoc]
example : (check_e13c6e9a5fe4_25 false false false false false false, check_e13c6e9a5fe4_25 false false false false false true, check_e13c6e9a5fe4_25 true false false false false false) =
    (false, true, true) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第十二条　向施工场地外排放建筑垃圾的，建设单位应当在建设工程开工前，持下列材料向建设工程所在地的住房和城乡建设主管部门申请办理《建筑垃圾处置（排放）许可证》：
（一）住房和城乡建设主管部门制定的统一格式的书面申请书；
（二）建设项目核准文件；
（三）建筑垃圾分类排放方案；
（四）与取得《建筑垃圾处置（运输）许可证》的运输企业或者个人签订的运输合同；
（五）与建筑垃圾消纳场或者综合利用企业签订的建筑垃圾排放合同。
住房和城乡建设主管部门应当在受理申请之日起七个工作日内作出决定。符合条件的，予以核发；不符合条件的，不予核发，并书面告知申请人原因。
工作日数余量 · 「七个工作日内」
-/
def check_331d1c6e4aec_12 := remaining .workday 7
theorem rule_331d1c6e4aec_12 (used : Nat) :
    (∃ r : Int, check_331d1c6e4aec_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_331d1c6e4aec_12 .workday 6, check_331d1c6e4aec_12 .workday 7, check_331d1c6e4aec_12 .workday 8, check_331d1c6e4aec_12 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第二十四条　建筑垃圾消纳场所，应当符合《建筑垃圾处理技术标准》等相关行业标准要求。设置建筑垃圾消纳场的企业和个人，应当向消纳场所在地的住房和城乡建设主管部门申请办理建筑垃圾消纳许可，并提供下列材料：
（一）自然资源主管部门核发的批准文件；
（二）消纳场场地平面图、进场路线图、消纳场运营管理方案；
（三）封场绿化、复垦或者平整设计方案；
（四）法律、法规规定的其他材料。
住房和城乡建设主管部门应当在接到申请之日起七个工作日内作出决定。符合条件的，准予许可；不符合条件的，不予许可，并书面告知申请人原因。
工作日数余量 · 「七个工作日内」
-/
def check_331d1c6e4aec_24 := remaining .workday 7
theorem rule_331d1c6e4aec_24 (used : Nat) :
    (∃ r : Int, check_331d1c6e4aec_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (check_331d1c6e4aec_24 .workday 6, check_331d1c6e4aec_24 .workday 7, check_331d1c6e4aec_24 .workday 8, check_331d1c6e4aec_24 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文
第四十条　违反本条例规定，建筑垃圾消纳场受纳工业垃圾、生活垃圾和其他有毒有害垃圾的，由城市管理主管部门责令限期改正，给予警告，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_331d1c6e4aec_40 := inBand 500000 1000000
theorem rule_331d1c6e4aec_40 (fen : Nat) :
    check_331d1c6e4aec_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_331d1c6e4aec_40 499999, check_331d1c6e4aec_40 500000, check_331d1c6e4aec_40 1000000, check_331d1c6e4aec_40 1000001) =
    (false, true, true, false) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第二十九条　有下列情形之一的，有关单位和个人可以先行采取扶正、修剪、迁移、砍伐树木等措施消除险情，但应当在事后四十八小时内向城市绿化行政主管部门和绿地管理单位报告：
（一）因不可抗力造成树木倾倒并危及人身、管线、交通设施、建（构）筑物安全；
（二）因抢险救灾、突发事件处置等紧急情况；
（三）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，有关单位和个人可以先行采取扶正、修剪、迁移、砍伐树木等措施消除险情，但应当在事后四十八小时内向城市绿化行政主管部门和绿地管理单位报告：」
-/
def check_bd3a2edd12a5_29 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_bd3a2edd12a5_29 (x1 x2 x3 : Bool) :
    check_bd3a2edd12a5_29 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_bd3a2edd12a5_29, and_assoc]
example : (check_bd3a2edd12a5_29 false false false, check_bd3a2edd12a5_29 false false true, check_bd3a2edd12a5_29 true false false) =
    (false, true, true) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第三十二条　禁止下列损害城市绿地的行为：
（一）绿地内倾倒废弃物、垃圾的；
（二）绿地内倾倒生活污水的；
（三）破坏草坪、绿篱、花卉、树木；
（四）借用树木作为支撑物或者固定物、在树木上悬挂物体；
（五）进入设有明示禁入标志的绿地或者在绿地内露宿；
（六）绿地内私自搭架、开垦种植或者饲养家禽、放牧、捕猎、打鸟；
（七）绿地内挖土取石，擅自设置广告、摆摊设点、停放车辆、野炊、生火；
（八）污染、损坏建筑小品及游艺、休息、浇灌、照明等绿化附属设施；
（九）擅自搭建建筑物、构筑物和其他设施；
（十）其他损害城市绿地的行为。
禁止行为 · 「禁止下列损害城市绿地的行为：」
-/
def check_bd3a2edd12a5_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_bd3a2edd12a5_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_bd3a2edd12a5_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_bd3a2edd12a5_32, and_assoc]
example : (check_bd3a2edd12a5_32 false false false false false false false false false false, check_bd3a2edd12a5_32 false false false false false false false false false true, check_bd3a2edd12a5_32 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文
第四十条　违反本条例第三十二条第一项规定，依据《中华人民共和国生态环境法典》相关规定进行处罚。
违反本条例第三十二条其他规定的，由城市绿化行政主管部门责令停止侵害，情节轻微的，可以并处警告或者五十元以下罚款；情节较重的，可以并处五十元以上五百元以下罚款；情节严重的，可以并处五百元以上五千元以下罚款；造成损失的，应当负赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_bd3a2edd12a5_40 := inBand 5000 50000
theorem rule_bd3a2edd12a5_40 (fen : Nat) :
    check_bd3a2edd12a5_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_bd3a2edd12a5_40 4999, check_bd3a2edd12a5_40 5000, check_bd3a2edd12a5_40 50000, check_bd3a2edd12a5_40 50001) =
    (false, true, true, false) := by decide

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文
第二十八条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠依法开展的监督检查和调查处理，或者在接受监督检查和调查处理时弄虚作假或者拒不提供必要资料的，由负有生态环境保护监督管理职责的部门、机构按照职责分工责令改正，处五万元以上二十万元以下罚款；对直接负责的主管人员和其他直接责任人员，处五千元以上五万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_7b82deb6ddfb_28 := inBand 5000000 20000000
theorem rule_7b82deb6ddfb_28 (fen : Nat) :
    check_7b82deb6ddfb_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_7b82deb6ddfb_28 4999999, check_7b82deb6ddfb_28 5000000, check_7b82deb6ddfb_28 20000000, check_7b82deb6ddfb_28 20000001) =
    (false, true, true, false) := by decide

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文
第三十条　违反本条例第十三条、第十四条、第十五条、第十六条、第十八条规定，未采取扬尘污染防治措施的，由住房和城乡建设等主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
违反本条例第十九条第一款规定，未采取扬尘污染防治措施的，由住房和城乡建设等主管部门依照前款规定予以处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7b82deb6ddfb_30 := inBand 1000000 10000000
theorem rule_7b82deb6ddfb_30 (fen : Nat) :
    check_7b82deb6ddfb_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7b82deb6ddfb_30 999999, check_7b82deb6ddfb_30 1000000, check_7b82deb6ddfb_30 10000000, check_7b82deb6ddfb_30 10000001) =
    (false, true, true, false) := by decide

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文
第三十一条　违反本条例第二十一条、第二十三条规定，未采取扬尘污染防治措施的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_7b82deb6ddfb_31 := inBand 1000000 10000000
theorem rule_7b82deb6ddfb_31 (fen : Nat) :
    check_7b82deb6ddfb_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_7b82deb6ddfb_31 999999, check_7b82deb6ddfb_31 1000000, check_7b82deb6ddfb_31 10000000, check_7b82deb6ddfb_31 10000001) =
    (false, true, true, false) := by decide

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文
第三十二条　违反本条例第二十二条规定，未采取扬尘污染防治措施的，由城市管理和综合执法部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_7b82deb6ddfb_32 := inBand 200000 2000000
theorem rule_7b82deb6ddfb_32 (fen : Nat) :
    check_7b82deb6ddfb_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_7b82deb6ddfb_32 199999, check_7b82deb6ddfb_32 200000, check_7b82deb6ddfb_32 2000000, check_7b82deb6ddfb_32 2000001) =
    (false, true, true, false) := by decide

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文
第三十二条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_59343dd7948c_32 := reached 20241001
theorem rule_59343dd7948c_32 (d : Nat) (h : check_59343dd7948c_32 d) (later : Nat) (le : d ≤ later) :
    check_59343dd7948c_32 later := reached_later h le
example : ¬ check_59343dd7948c_32 20240930 ∧ check_59343dd7948c_32 20241001 := by
  unfold check_59343dd7948c_32 reached
  decide

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文
第四十三条　电动自行车驾驶人违反本条例关于道路通行规定的，由公安机关交通管理部门处警告或者五元以上五十元以下罚款。其他电动车驾驶人违反本条例关于道路通行规定的，依照《中华人民共和国道路交通安全法》等法律、法规的相关规定处罚。
罚款区间 · 「五元以上五十元以下罚款」
-/
def check_dd769864939c_43 := inBand 500 5000
theorem rule_dd769864939c_43 (fen : Nat) :
    check_dd769864939c_43 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (check_dd769864939c_43 499, check_dd769864939c_43 500, check_dd769864939c_43 5000, check_dd769864939c_43 5001) =
    (false, true, true, false) := by decide

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文
第十七条　在锁阳城遗址保护范围内，禁止从事下列行为：
（一）砍伐或者损坏树木、放牧、采挖药材及采集动植物标本等行为；
（二）涂污、刻划、张贴或者攀爬、破坏古城墙；
（三）擅自移动、拆除或者污损破坏标志说明、界桩等保护设施；
（四）未经许可采集地表文物、勘查、测绘或者勘探；
（五）采砂、采石、取土、钻井、开荒、建坟以及其他可能改变地形地貌的活动；
（六）毁损或者破坏堤防、护岸等锁阳城遗址防洪工程设施；
（七）其他破坏、损坏文物和危害遗址的行为。
禁止行为 · 「在锁阳城遗址保护范围内，禁止从事下列行为：」
-/
def check_a9636c9b0856_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a9636c9b0856_17 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a9636c9b0856_17 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a9636c9b0856_17, and_assoc]
example : (check_a9636c9b0856_17 false false false false false false false, check_a9636c9b0856_17 false false false false false false true, check_a9636c9b0856_17 true false false false false false false) =
    (false, true, true) := by decide

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文
第二十六条　违反本条例的规定，有下列行为之一的，尚不构成犯罪的，由瓜州县文物行政部门依照《中华人民共和国文物保护法》的规定予以处罚：
（一）擅自在锁阳城遗址保护范围内进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；
（二）工程设计方案未经文物行政部门同意，擅自在锁阳城遗址建设控制地带内进行建设工程。
任一情形 · 「违反本条例的规定，有下列行为之一的，尚不构成犯罪的，由瓜州县文物行政部门依照《中华人民共和国文物保护法》的规定予以处罚：」
-/
def check_a9636c9b0856_26 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_a9636c9b0856_26 (x1 x2 : Bool) :
    check_a9636c9b0856_26 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_a9636c9b0856_26]
example : (check_a9636c9b0856_26 false false, check_a9636c9b0856_26 false true, check_a9636c9b0856_26 true false) =
    (false, true, true) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第三十六条　违反本条例第十六条的规定，在饮用水水源保护区内设置排污口的，由市、县（市、区）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由市人民政府生态环境主管部门或者其派出机构处十万元以上五十万元以下的罚款；情节严重的，处五十万以上一百万以下的罚款，责令限制生产、停产整治；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_0d34ae0a35ec_36 := inBand 10000000 50000000
theorem rule_0d34ae0a35ec_36 (fen : Nat) :
    check_0d34ae0a35ec_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0d34ae0a35ec_36 9999999, check_0d34ae0a35ec_36 10000000, check_0d34ae0a35ec_36 50000000, check_0d34ae0a35ec_36 50000001) =
    (false, true, true, false) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第三十七条　违反本条例第十七条、第十八条、第十九条的规定，在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的，在二级保护区内新建、改建、扩建排放污染物的建设项目的，在准保护区内新建、扩建对水体污染严重的建设项目或者改建建设项目增加排污量的，由市人民政府生态环境主管部门或者其派出机构责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。构成犯罪的，依法追究刑事责任。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由市人民政府生态环境行政主管部门或者其派出机构责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体活动的，由市人民政府生态环境行政主管部门或者其派出机构责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_0d34ae0a35ec_37 := inBand 10000000 50000000
theorem rule_0d34ae0a35ec_37 (fen : Nat) :
    check_0d34ae0a35ec_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_0d34ae0a35ec_37 9999999, check_0d34ae0a35ec_37 10000000, check_0d34ae0a35ec_37 50000000, check_0d34ae0a35ec_37 50000001) =
    (false, true, true, false) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第三十八条　违反本条例第十七条规定的，按下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）丢弃和掩埋动物尸体的，由市人民政府生态环境行政主管部门或者其派出机构责令限期改正，拒不改正的，处一千元以上一万元以下的罚款；
（二）采石、采砂、取土的，由市人民政府生态环境行政主管部门或者其派出机构责令停止违法行为，限期恢复原状，处一万元以上五万元以下的罚款；
（三）集训、露营、野炊的或者洗刷车辆、农机农具、衣物和其他器具的，由市人民政府生态环境行政主管部门或者其派出机构责令停止违法行为，对组织者，处二千元以上二万元以下的罚款；对个人，处五百元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_0d34ae0a35ec_38 := inBand 100000 1000000
theorem rule_0d34ae0a35ec_38 (fen : Nat) :
    check_0d34ae0a35ec_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_0d34ae0a35ec_38 99999, check_0d34ae0a35ec_38 100000, check_0d34ae0a35ec_38 1000000, check_0d34ae0a35ec_38 1000001) =
    (false, true, true, false) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第三十九条　违反本条例第十八条规定的，按下列规定予以处罚；构成犯罪的，依法追究刑事责任：
（一）未经批准实施人工回灌地下水作业或者使用水源热泵技术的，由县级以上人民政府水行政主管部门责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；
（二）从事与饮用水供水无关的勘查、开采活动或者修建火葬场、墓地的，由市人民政府生态环境行政主管部门或者其派出机构责令停止违法行为，限期采取补救措施，处二万元以上十万元以下的罚款；
（三）运输危险化学品、有毒有害物质的车辆、船舶未经批准擅自通行的，由县级以上人民政府公安机关责令改正，处五万元以上十万元以下的罚款；
（四）毁坏水源涵养林、护岸林等林草植被的，由市人民政府生态环境行政主管部门或者其派出机构责令限期改正，处一万元以上五万元以下的罚款。
在饮用水水源二级保护区内的畜禽散养户未采取必要的污染防治措施，妥善处理畜禽养殖废弃物的，由市人民政府生态环境行政主管部门或者其派出机构责令限期改正，拒不改正的，处三千元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_0d34ae0a35ec_39 := inBand 5000000 10000000
theorem rule_0d34ae0a35ec_39 (fen : Nat) :
    check_0d34ae0a35ec_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0d34ae0a35ec_39 4999999, check_0d34ae0a35ec_39 5000000, check_0d34ae0a35ec_39 10000000, check_0d34ae0a35ec_39 10000001) =
    (false, true, true, false) := by decide

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文
第四十条　违反本条例第二十条规定行为的，由市人民政府生态环境行政主管部门或者其派出机构予以处罚；构成犯罪的，依法追究刑事责任：
（一）修建与供水设施和保护水源无关的建筑物的，责令限期拆除或者关闭，并处二千元以上二万元以下的罚款；
（二）使用农药的，对单位处五万元以上十万元以下罚款，对个人处一万元以下的罚款；
（三）畜禽放养、丢弃和掩埋动物尸体的，处五千元以下的罚款；
（四）堆放、倾倒垃圾、粪便、农业生产废弃物的，处一千元以上五千元以下的罚款；
（五）挖坑、挖沟、取土、堆渣、爆破、打桩、建墓的，责令改正，处二千元以上五千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_0d34ae0a35ec_40 := inBand 200000 2000000
theorem rule_0d34ae0a35ec_40 (fen : Nat) :
    check_0d34ae0a35ec_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_0d34ae0a35ec_40 199999, check_0d34ae0a35ec_40 200000, check_0d34ae0a35ec_40 2000000, check_0d34ae0a35ec_40 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement
