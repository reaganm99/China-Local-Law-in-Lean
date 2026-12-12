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

/- 《辽阳市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d
原文
第十四条　在文物保护单位保护范围内禁止下列行为：
（一）在文物保护单位或其标志上刻划、涂画、张贴；
（二）排放污水、挖沙取土取石、修建坟墓、堆放垃圾和其他可能损害文物安全的行为；
（三）存储易燃、易爆等危险物品；
（四）设置户外广告设施，修建人造景点和其他与文物保护无关的工程；
（五）法律、法规规定的其他情形。
禁止行为 · 「在文物保护单位保护范围内禁止下列行为：」
-/
def check_43395950b01d_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_43395950b01d_14 (x1 x2 x3 x4 x5 : Bool) :
    check_43395950b01d_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_43395950b01d_14, and_assoc]
example : (check_43395950b01d_14 false false false false false, check_43395950b01d_14 false false false false true, check_43395950b01d_14 true false false false false) =
    (false, true, true) := by decide

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文
第六十二条　有下列情形之一的项目，可以优先列入年度立法计划：
（一）涉及推动本市高质量发展或者重点领域、新兴领域等亟需法规规范的；
（二）涉及重大民生事项或者社会关注度较高，亟需法规规范的；
（三）相应的法律、行政法规、省地方性法规已作修改，或者本市现行地方性法规已经不适应高质量发展需要，亟待修改的；
（四）其他需要优先列入的情形。
任一情形 · 「有下列情形之一的项目，可以优先列入年度立法计划：」
-/
def check_4aa6790e2e10_62 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_4aa6790e2e10_62 (x1 x2 x3 x4 : Bool) :
    check_4aa6790e2e10_62 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_4aa6790e2e10_62, and_assoc]
example : (check_4aa6790e2e10_62 false false false false, check_4aa6790e2e10_62 false false false true, check_4aa6790e2e10_62 true false false false) =
    (false, true, true) := by decide

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文
第十七条　任何机关及其工作人员不得有下列行为：
（一）施行或者变相施行上级已明令取消的审批、验收等事项；
（二）违反规定延长审批、验收事项时限；
（三）超越法定权限或者违反法定程序实施检查措施、执行措施；
（四）非法实施收费、罚款；
（五）做违规、无法兑现或者超出职权职能范围的政策、承诺；
（六）对已制定的政策和做出的承诺不执行；
（七）接受管理和服务对象提供的旅游、健身、娱乐等活动安排；
（八）其他侵害各类市场主体合法权益的违法行为。
禁止行为 · 「任何机关及其工作人员不得有下列行为：」
-/
def check_f0533ce8fba7_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_f0533ce8fba7_17 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_f0533ce8fba7_17 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_f0533ce8fba7_17, and_assoc]
example : (check_f0533ce8fba7_17 false false false false false false false false, check_f0533ce8fba7_17 false false false false false false false true, check_f0533ce8fba7_17 true false false false false false false false) =
    (false, true, true) := by decide

/- 《辽阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185
原文
第二十四条　本条例自2018年2月1日起施行。
施行日 · 「本条例自2018年2月1日起施行。」
-/
def check_f0533ce8fba7_24 := reached 20180201
theorem rule_f0533ce8fba7_24 (d : Nat) (h : check_f0533ce8fba7_24 d) (later : Nat) (le : d ≤ later) :
    check_f0533ce8fba7_24 later := reached_later h le
example : ¬ check_f0533ce8fba7_24 20180131 ∧ check_f0533ce8fba7_24 20180201 := by
  unfold check_f0533ce8fba7_24 reached
  decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第十一条　在市、县（市）区人民政府开展的历史文化资源普查中，或者在有关单位和个人提供的线索中，发现具有一定保护价值而尚未纳入保护名录的历史文化资源，由其所在地县（市）区人民政府组织专家评估、论证，确定为预先保护对象。需要采取预先保护措施的，书面告知预先保护对象的所有权人、使用权人或者代管人。
预先保护决定作出之日起三十日内，县（市）区人民政府应当对预先保护对象启动列入历史文化名城保护名录的申报程序。预先保护期间，由所在地乡（镇）人民政府、街道办事处开展巡查监督，任何单位和个人不得损坏、拆除预先保护对象。自预先保护决定作出之日起十二个月内未纳入保护名录的，预先保护决定自行失效。
因预先保护对有关单位或者个人的合法权益造成损失的，市、县（市）区人民政府应当给予补偿。
日数余量 · 「三十日内」
-/
def check_645ab9e87136_11 := remaining .day 30
theorem rule_645ab9e87136_11 (used : Nat) :
    (∃ r : Int, check_645ab9e87136_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_645ab9e87136_11 .day 29, check_645ab9e87136_11 .day 30, check_645ab9e87136_11 .day 31, check_645ab9e87136_11 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第十四条　历史文化名城保护规划经历史文化名城保护工作委员会审议后，由市人民政府报省人民政府审批。
历史文化名镇、历史文化名村的保护规划经历史文化名城保护工作委员会审议后，由其所在地县（市）人民政府报省人民政府审批。
历史文化街区的保护规划经历史文化名城保护工作委员会审议，由市人民政府报省有关部门审查后，由市人民政府审批。
历史地段、历史建筑的保护规划经历史文化名城保护工作委员会审议后，报市人民政府审批。
报送审批前组织编制机关应当公示规划草案，公开征求意见。公示时间不少于三十日，必要时可以举行听证。
组织编制机关应当在保护规划批准之日起三十日内，向社会公布。
保护规划批准后，不得擅自修改；确需修改的，应当广泛征求社会公众意见，并组织专家论证后，依照有关程序修改、报批并公布。
日数余量 · 「三十日内」
-/
def check_645ab9e87136_14 := remaining .day 30
theorem rule_645ab9e87136_14 (used : Nat) :
    (∃ r : Int, check_645ab9e87136_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_645ab9e87136_14 .day 29, check_645ab9e87136_14 .day 30, check_645ab9e87136_14 .day 31, check_645ab9e87136_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第十六条　历史文化名城实行保护责任人制度。
历史城区的保护责任人为市人民政府；
历史文化名镇、历史文化名村、历史文化街区、历史地段的保护责任人为其所在地县（市）区人民政府；
历史建筑的保护责任人按照下列规定确定：
（一）国有建筑，代管人为保护责任人；没有代管人的，使用权人为保护责任人；
（二）非国有建筑，所有权人为保护责任人；所有权人不明确的，使用权人或者代管人为保护责任人；
（三）所有权人、使用权人、代管人均不明确的，由所在地县（市）区人民政府指定保护责任人。
以上未列出的保护对象由县（市）区人民政府指定保护责任人。
市、县（市）区人民政府应当书面告知保护责任人。单位或者个人对保护责任人的确定有异议的，应当在书面告知送达后三十日内提出。
日数余量 · 「三十日内」
-/
def check_645ab9e87136_16 := remaining .day 30
theorem rule_645ab9e87136_16 (used : Nat) :
    (∃ r : Int, check_645ab9e87136_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_645ab9e87136_16 .day 29, check_645ab9e87136_16 .day 30, check_645ab9e87136_16 .day 31, check_645ab9e87136_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第二十九条　违反本条例第二十条规定，在保护范围内从事禁止性活动的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房和城乡建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下罚款，对个人并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_645ab9e87136_29 := inBand 50000000 100000000
theorem rule_645ab9e87136_29 (fen : Nat) :
    check_645ab9e87136_29 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_645ab9e87136_29 49999999, check_645ab9e87136_29 50000000, check_645ab9e87136_29 100000000, check_645ab9e87136_29 100000001) =
    (false, true, true, false) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第三十一条　违反本条例第二十一条第（二）项规定，未经住房和城乡建设主管部门会同同级文物主管部门批准的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房和城乡建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_645ab9e87136_31 := inBand 5000000 10000000
theorem rule_645ab9e87136_31 (fen : Nat) :
    check_645ab9e87136_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_645ab9e87136_31 4999999, check_645ab9e87136_31 5000000, check_645ab9e87136_31 10000000, check_645ab9e87136_31 10000001) =
    (false, true, true, false) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第三十三条　违反本条例第二十五条规定，损坏或者擅自迁移、拆除历史建筑的，由住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，住房和城乡建设主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def check_645ab9e87136_33 := inBand 20000000 50000000
theorem rule_645ab9e87136_33 (fen : Nat) :
    check_645ab9e87136_33 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_645ab9e87136_33 19999999, check_645ab9e87136_33 20000000, check_645ab9e87136_33 50000000, check_645ab9e87136_33 50000001) =
    (false, true, true, false) := by decide

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文
第三十五条　违反本条例规定，县（市）区人民政府有下列情形之一的，由市人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未组织编制保护规划的；
（二）未按照法定程序组织编制保护规划的；
（三）擅自修改保护规划的；
（四）未将批准的保护规划予以公布的。
任一情形 · 「违反本条例规定，县（市）区人民政府有下列情形之一的，由市人民政府责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_645ab9e87136_35 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_645ab9e87136_35 (x1 x2 x3 x4 : Bool) :
    check_645ab9e87136_35 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_645ab9e87136_35, and_assoc]
example : (check_645ab9e87136_35 false false false false, check_645ab9e87136_35 false false false true, check_645ab9e87136_35 true false false false) =
    (false, true, true) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第十四条　城市总体规划、镇（乡）规划、村庄规划、控制性详细规划报送审批前，组织编制机关应当将城乡规划草案在人民政府门户网站或者专门场所予以公告，并采取召开论证会、听证会或者其他方式广泛征求专家和社会公众的意见。意见采纳情况和理由作为报送审批的必备材料。公告时间不得少于三十日。
城乡规划及重大变更自批准后十五日内应当在人民政府门户网站或者专门场所向社会公布。法律、行政法规规定不得公开的内容除外。
日数余量 · 「十五日内」
-/
def check_bfe44ea86808_14 := remaining .day 15
theorem rule_bfe44ea86808_14 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_bfe44ea86808_14 .day 14, check_bfe44ea86808_14 .day 15, check_bfe44ea86808_14 .day 16, check_bfe44ea86808_14 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第十八条　建设项目的规划管理依法实行建设项目规划选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证等规划管理制度。
城乡规划主管部门核发行政许可前，应当在本部门网站或者建设项目现场等场所进行公示，公示期限不少于十个工作日，并在核发行政许可之日起十五个工作日内，将行政许可情况在本部门网站或者专门场所向社会公布。法律、行政法规规定不得公开的内容除外。
工作日数余量 · 「十五个工作日内」
-/
def check_bfe44ea86808_18 := remaining .workday 15
theorem rule_bfe44ea86808_18 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bfe44ea86808_18 .workday 14, check_bfe44ea86808_18 .workday 15, check_bfe44ea86808_18 .workday 16, check_bfe44ea86808_18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第二十一条　建设单位（个人）应当持下列材料，向城乡规划主管部门申请办理建设项目选址意见书：
1.  建设项目选址意见书申请表；
2.  建设单位（个人）法人等相关证明文件；
3.  建设项目建议书批复文件或者备案文件；
4.  建设项目选址方案及相关图件；
5.  法律、法规、规章规定的其他材料。
城乡规划主管部门受理申请后，对符合规定的，应当自受理申请之日起二十个工作日内核发建设项目选址意见书；对不符合规定的，不予核发，告知申请人并书面说明理由。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_bfe44ea86808_21 := remaining .workday 20
theorem rule_bfe44ea86808_21 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfe44ea86808_21 .workday 19, check_bfe44ea86808_21 .workday 20, check_bfe44ea86808_21 .workday 21, check_bfe44ea86808_21 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第二十四条　建设单位（个人）在申请办理土地批准手续前，应当持下列材料向城乡规划主管部门申请办理建设用地规划许可证：
1.  建设用地规划许可证申请表；
2.  选址意见书（划拨方式提供）；
3.  建设项目批准、核准、备案文件；
4.  国有土地使用权出让合同（出让等有偿方式提供）；
5.  法律、法规、规章规定的其他材料。
城乡规划主管部门受理申请后，对符合规定的，应当自受理申请之日起二十个工作日内核发建设用地规划许可证；对不符合规定的，不予核发，告知申请人并书面说明理由。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_bfe44ea86808_24 := remaining .workday 20
theorem rule_bfe44ea86808_24 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfe44ea86808_24 .workday 19, check_bfe44ea86808_24 .workday 20, check_bfe44ea86808_24 .workday 21, check_bfe44ea86808_24 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第二十八条　建设单位（个人）在申请办理建设工程规划许可证之前，除了由城乡规划主管部门组织编制修建性详细规划的地块外，总用地面积一千平方米(含本数)以上的建设项目，应当委托具有相应资质的编制单位编制修建性详细规划方案；总用地面积一千平方米以下的建设项目，应当委托具有相应资质的编制单位编制建设工程设计方案总平面图。
建设单位（个人）应当将修建性详细规划方案或者建设工程设计方案总平面图报送城乡规划主管部门审查。城乡规划主管部门受理申请后，应当在十五个工作日内进行审定。通过审定的，通知申请人；未通过审定的，告知申请人并书面说明理由。
工作日数余量 · 「十五个工作日内」
-/
def check_bfe44ea86808_28 := remaining .workday 15
theorem rule_bfe44ea86808_28 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_bfe44ea86808_28 .workday 14, check_bfe44ea86808_28 .workday 15, check_bfe44ea86808_28 .workday 16, check_bfe44ea86808_28 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第三十条　建设单位（个人）应当依据经审定的修建性详细规划方案或者建设工程设计方案总平面图，委托具有相应资质的编制单位编制建设工程设计方案，报送城乡规划主管部门审查。
城乡规划主管部门受理申请后，应当在十个工作日内对建设工程设计方案进行审定，通过审定的，通知申请人；未通过审定的，告知申请人并书面说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_bfe44ea86808_30 := remaining .workday 10
theorem rule_bfe44ea86808_30 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_bfe44ea86808_30 .workday 9, check_bfe44ea86808_30 .workday 10, check_bfe44ea86808_30 .workday 11, check_bfe44ea86808_30 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第三十一条　建设单位（个人）应当持下列材料，向城乡规划主管部门申请办理建设工程规划许可证：
1.  建设工程规划许可证申请表；
2.  建设项目审批、核准、备案文件；
3.  土地使用证或者使用土地的合法证明文件；
4.  经审定的建设工程设计方案；
5.  法律、法规、规章规定的其他材料。\
城乡规划主管部门受理申请后，对符合规定的，应当自受理申请之日起二十个工作日内核发建设工程规划许可证；对不符合规定的，不予核发，告知申请人并书面说明理由。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_bfe44ea86808_31 := remaining .workday 20
theorem rule_bfe44ea86808_31 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfe44ea86808_31 .workday 19, check_bfe44ea86808_31 .workday 20, check_bfe44ea86808_31 .workday 21, check_bfe44ea86808_31 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第三十七条　建设单位（个人）在办理建筑工程施工许可证后，应当按下列规定进行放线、验线：
1.  建设单位（个人）应当在施工前，向城乡规划主管部门申请放线。城乡规划主管部门应当在收到申请之日起五个工作日内完成现场勘验，符合规定的，出具准予施工放线通知书，并由建设单位（个人）委托具有相应测绘资质的单位进行放线；不符合规定的，提出书面整改意见，并由建设单位（个人）整改后重新申请；
2.  建设单位（个人）应当在放线后，向城乡规划主管部门申请验线。城乡规划主管部门应当在收到申请之日起七个工作日内完成验线。符合规定的，出具验线合格手续，允许施工；不符合规定的，不允许施工，提出书面整改意见，并由建设单位（个人）整改后重新申请。
工作日数余量 · 「五个工作日内」
-/
def check_bfe44ea86808_37 := remaining .workday 5
theorem rule_bfe44ea86808_37 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_37 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bfe44ea86808_37 .workday 4, check_bfe44ea86808_37 .workday 5, check_bfe44ea86808_37 .workday 6, check_bfe44ea86808_37 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第三十八条　建设单位（个人）应当在建设工程完成施工后、使用前，持建设工程规划许可证及附件、附图、竣工测绘报告、竣工图等材料，向城乡规划主管部门申请规划条件核实。
城乡规划主管部门应当在收到申请之日起五个工作日内完成核实，符合规定的，出具建设工程规划核实合格证；不符合规定的，告知申请人并书面说明理由，同时向城市管理综合执法部门抄送、共享相关信息。
未经规划条件核实或者经核实不符合规划条件的建设工程，建设单位（个人）不得组织竣工验收，不得办理竣工验收备案，不得办理房屋产权交易、登记手续。
建设单位（个人）应当在竣工验收后六个月内向城乡建设档案管理机构报送相关竣工验收资料。
工作日数余量 · 「五个工作日内」
-/
def check_bfe44ea86808_38 := remaining .workday 5
theorem rule_bfe44ea86808_38 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bfe44ea86808_38 .workday 4, check_bfe44ea86808_38 .workday 5, check_bfe44ea86808_38 .workday 6, check_bfe44ea86808_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第四十四条　个人在城市、镇规划区内申请新建、改建、翻建、扩建民房的，应当持下列材料向城乡规划主管部门申请办理建设工程规划许可证：
1.  建设工程规划许可证申请表；
2.  家庭常住人口证件（户口簿、身份证）；
3.  土地使用权属证明；
4.  原有房屋产权证明（新建不提供）；
5.  选址位置图、房屋简易施工图；
6.  居委会（社区、村委会）、利害关系人的意见；
7.  街道办事处或者镇人民政府的意见。\
城乡规划主管部门受理申请后，对符合规定的，应当自受理申请之日起二十个工作日内核发建设工程规划许可证；不符合规定的，不予核发，告知申请人并书面说明理由。
个人取得建设工程规划许可证后，一年内不开工建设的，建设工程规划许可证自行失效。
房屋在依法征收确定范围内的，城乡规划主管部门不予受理。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_bfe44ea86808_44 := remaining .workday 20
theorem rule_bfe44ea86808_44 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfe44ea86808_44 .workday 19, check_bfe44ea86808_44 .workday 20, check_bfe44ea86808_44 .workday 21, check_bfe44ea86808_44 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第四十五条　取得建设工程规划许可证的个人，在施工前应当向城乡规划主管部门申请验线。城乡规划主管部门应当在收到申请之日起五个工作日内完成验线。
施工完成后，个人应当持建设工程规划许可证、选址位置图、房屋简易施工图等材料向城乡规划主管部门申请规划条件核实。
工作日数余量 · 「五个工作日内」
-/
def check_bfe44ea86808_45 := remaining .workday 5
theorem rule_bfe44ea86808_45 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_bfe44ea86808_45 .workday 4, check_bfe44ea86808_45 .workday 5, check_bfe44ea86808_45 .workday 6, check_bfe44ea86808_45 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
原文
第四十七条　建设单位（个人）在城市、镇规划区内变更建筑外立面、建筑主体、承重结构，设置户外广告牌固定设施、观光电梯、户外电子显示幕墙和宣传栏等构筑物，应当持下列材料向城乡规划主管部门申请办理建设工程规划许可证，可以不进行放线、验线：
1.  建设工程规划许可证申请表；
2.  房屋产权证明或者房屋租赁协议；
3.  建筑物、构筑物设置位置示意图、效果图（有需要的还需提供设计图纸）；
4.  法律、法规、规章规定的其他材料。\
城乡规划主管部门受理申请后，对符合规定的，根据项目具体情况，自受理申请之日起二十个工作日内核发建设工程规划许可证或者仅核发建设工程规划许可证附件；对不符合规定的，不予核发，告知申请人并书面说明理由。
有下列情形之一的，城乡规划主管部门不予受理：
1.  利用行道树或者损毁绿地的；
2.  影响市政公共设施、交通安全设施、交通标志使用的；
3.  妨碍他人生产经营或者影响居民生活、影响他人对建（构）筑物合法使用权益的；
4.  在国家机关、文物保护单位和风景名胜点的建筑控制地带内的；
5.  利用危险建（构）筑物及其他危险设施的；
6.  妨害城市容貌的；
7.  已列入房屋征收范围的；
8.  利用违法建筑的；
9.  法律、法规、规章规定的其他情形。\
施工完成后，建设单位（个人）应当持建设工程规划许可证（附件）、设置位置示意图、效果图等材料向城乡规划主管部门申请规划条件核实。
建设单位（个人）取得建设工程规划许可证（附件）后，三个月内不开工建设的，建设工程规划许可证（附件）自行失效。
工作日数余量 · 「自受理申请之日起二十个工作日内」
-/
def check_bfe44ea86808_47 := remaining .workday 20
theorem rule_bfe44ea86808_47 (used : Nat) :
    (∃ r : Int, check_bfe44ea86808_47 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_bfe44ea86808_47 .workday 19, check_bfe44ea86808_47 .workday 20, check_bfe44ea86808_47 .workday 21, check_bfe44ea86808_47 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十条　城市市容和环境卫生管理实行责任制度，按照下列规定分工负责：
（一）城市道路、桥梁、广场等城市公共区域，由城市市容和环境卫生作业单位负责；
（二）住宅区实行物业管理的，由物业服务企业负责；未实行物业管理或者弃管的，由街道办事处以及乡、镇人民政府负责；
（三）太子河、护城河等城市水域以及沿岸，由管理单位负责；
（四）集贸市场、展览展销场所、商店、超市、宾馆、饭店等场所，由经营管理单位或者经营者负责；
（五）公路、铁路、火车站、长途汽车客运站、公交车始末站、地下人行通道、停车场等，由管理单位负责；
（六）公园、绿地、景区以及文化、体育、娱乐等公共场所，由经营管理单位或者经营者负责；
（七）机关、团体、部队、企事业等单位、个体工商户经营场所及分担区域，由该单位或者个体工商户负责；
（八）在建工地或者拆除工地由施工单位负责；待建工地由产权单位负责；拆迁工地由征收部门或者其委托的房屋征收实施单位负责；
（九）报刊亭、候车亭、阅报栏、公共厕所、邮政信箱、户外广告设施等城市家具，箱式变电间、通信交接箱、井（箱）盖、空中架设的管、杆、线等设施，由管理单位或者产权单位负责。
城市市容和环境卫生行政主管部门应当将划分和确定的责任区书面告知责任人，城市市容和环境卫生责任区责任人不明确的，由上一级城市市容和环境卫生行政主管部门确定。
违反本条第一款规定，责任人不履行其城市市容和环境卫生维护、保洁责任的，责令改正，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3e34c64940f9_10 := inBand 20000 100000
theorem rule_3e34c64940f9_10 (fen : Nat) :
    check_3e34c64940f9_10 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e34c64940f9_10 19999, check_3e34c64940f9_10 20000, check_3e34c64940f9_10 100000, check_3e34c64940f9_10 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十二条　建筑物、构筑物的容貌应当符合下列规定：
（一）建筑物、构筑物的体量、造型、色彩和风格应当与周边环境相协调；
（二）建筑物、构筑物外立面应当保持整洁和完好，未经规划主管部门批准不得擅自改变外观，并按照有关规定定期粉刷、修饰、修复；
（三）主要道路两侧和重点地区临街建筑物的外廊、阳台外和窗外不得吊挂、放置影响市容的物品；在护栏、护墙内放置物品不得超过护栏、护墙的高度。不得在屋顶违规搭建建筑物、构筑物及在屋顶放置杂物；
（四）建筑物临街面或者道路上不得安装外置式烟道；
（五）建筑物、构筑物应当按照设计标准设置空调设备托架，依附建筑物设置的电力、通信等线路应当摆放整齐、有序。
违反本条第一款第一项、第二项、第四项规定，建筑物、构筑物及其附属设施不符合城市容貌标准的，由城市市容和环境卫生行政主管部门会同规划主管部门，责令限期改正或者拆除。逾期不改正或者未拆除的，经本级人民政府批准，由城市市容和环境卫生行政主管部门会同规划主管部门组织强制拆除，对非经营性行为，可以处一百元以上一千元以下罚款；对经营性行为，可以处一千元以上一万元以下罚款。
违反本条第一款第三项规定的，责令限期改正；逾期不改正的，处五十元以上一百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3e34c64940f9_12 := inBand 10000 100000
theorem rule_3e34c64940f9_12 (fen : Nat) :
    check_3e34c64940f9_12 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3e34c64940f9_12 9999, check_3e34c64940f9_12 10000, check_3e34c64940f9_12 100000, check_3e34c64940f9_12 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十三条　主要道路两侧和重点地区的建筑物前，应当根据规划审批要求，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，除特殊情况外，不得设置实体围墙。
本条例实施前已设的实体围墙，应当予以逐步改造。
违反本条第一款规定的，责令限期改正，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_3e34c64940f9_13 := inBand 50000 200000
theorem rule_3e34c64940f9_13 (fen : Nat) :
    check_3e34c64940f9_13 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_3e34c64940f9_13 49999, check_3e34c64940f9_13 50000, check_3e34c64940f9_13 200000, check_3e34c64940f9_13 200001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十四条　城市道路及其附属设施的容貌应当符合下列规定：
（一）道路应当保持平坦、完好、畅通，出现坑槽、碎裂隆起、溢水以及水毁、塌陷等情形，维护管理单位应当及时修复；
（二）道路在进行施工作业时应当设置明显标志和安全防护设施。施工完毕后应当及时平整现场、恢复路面、拆除防护设施；
（三）道路和桥梁上设置的隔离墩、隔离栏、防护墙、隔音板和照明、排水等设施应当保持整洁、完好，出现破损、污损的，所有权人或者维护管理单位应当及时清洗、修复或者更换。
违反前款规定的，责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_3e34c64940f9_14 := inBand 100000 300000
theorem rule_3e34c64940f9_14 (fen : Nat) :
    check_3e34c64940f9_14 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3e34c64940f9_14 99999, check_3e34c64940f9_14 100000, check_3e34c64940f9_14 300000, check_3e34c64940f9_14 300001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十五条　所有权人或者维护管理单位应当及时对公共设施进行维修、更换、清洗或者补设，保持各类设施完好、整洁、美观，外形、色彩与周边环境协调。
在道路上设置的各类井盖、雨箅，出现移位、下沉、损坏、缺失的，所有权人或者维护管理单位应当立即采取临时防护措施并及时维护、更换。
违反本条第一款、第二款规定的，责令限期改正；逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3e34c64940f9_15 := inBand 50000 500000
theorem rule_3e34c64940f9_15 (fen : Nat) :
    check_3e34c64940f9_15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3e34c64940f9_15 49999, check_3e34c64940f9_15 50000, check_3e34c64940f9_15 500000, check_3e34c64940f9_15 500001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十六条　任何单位和个人不得擅自占用城市道路（含建筑红线以外与城市道路人行道连接并且供人通行的路面）、广场、过街天桥、地下通道及其他公共场地进行生产、堆放、摆摊、搭建等活动。
临街的商业、饮食业等行业的经营者不得超出其经营场所的门窗、场地界线进行经营、作业活动。
举办公益、商业等活动需要占用城市道路、公共场地的，应当按照有关规定办理审批手续，并在指定的时间和范围从事相关活动；活动结束或者占用期满后，应当及时清理现场，恢复原状。
临时摊点、集贸市场应当按照规定的地点和时段有序经营，并保持经营场地市容和环境卫生整洁。
违反本条第一款、第二款规定的，责令改正，处一百元以上一千元以下罚款。
违反本条第三款规定的，责令改正，处二千元以上二万元以下罚款。造成损失的，依法承担赔偿责任。
违反本条第四款规定的，责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3e34c64940f9_16 := inBand 10000 100000
theorem rule_3e34c64940f9_16 (fen : Nat) :
    check_3e34c64940f9_16 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3e34c64940f9_16 9999, check_3e34c64940f9_16 10000, check_3e34c64940f9_16 100000, check_3e34c64940f9_16 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十八条　建设工程应当文明施工，设置围挡、警示标志和临时环境卫生设施，建筑、拆迁施工现场的出入口路面应当作必要的覆盖，设置冲洗设备，对进出的车辆进行清洗，不得带泥行驶，污染路面。
违反前款规定的，责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_3e34c64940f9_18 := inBand 200000 2000000
theorem rule_3e34c64940f9_18 (fen : Nat) :
    check_3e34c64940f9_18 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_3e34c64940f9_18 199999, check_3e34c64940f9_18 200000, check_3e34c64940f9_18 2000000, check_3e34c64940f9_18 2000001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第十九条　太子河、护城河等城市水域以及沿岸应当保持整洁，岸坡完好，无破损，及时清除水面垃圾、漂浮物。禁止滥倒或者堆放垃圾、粪便、污染物及其他废弃物。
太子河、护城河等城市水域沿岸和护堤地、景区，在其管理范围和规划区域内，不得擅自规划建设任何建筑物、构筑物。确需建设的应当符合管理标准和其他有关技术要求，符合城市市容规划要求，并按照有关规定办理审批手续。
违反本条第一款规定的，责令改正，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_3e34c64940f9_19 := inBand 50000 100000
theorem rule_3e34c64940f9_19 (fen : Nat) :
    check_3e34c64940f9_19 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_3e34c64940f9_19 49999, check_3e34c64940f9_19 50000, check_3e34c64940f9_19 100000, check_3e34c64940f9_19 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第二十条　公共绿地（带）、行道树及其设施等，应当保持整洁、完好。绿地（带）损坏、行道树缺株、枯死的，应当及时补植、更换。植树、整枝或者修剪绿地（带）等作业所产生的废弃物，应当及时清除。
违反前款规定的，责令限期改正或者清除，处二百元以上一千元以下罚款；逾期未改正、或者未清除的，处一千元以上五千元以下罚款；代为清除，清除费用由违法行为人承担。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_3e34c64940f9_20 := inBand 20000 100000
theorem rule_3e34c64940f9_20 (fen : Nat) :
    check_3e34c64940f9_20 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_3e34c64940f9_20 19999, check_3e34c64940f9_20 20000, check_3e34c64940f9_20 100000, check_3e34c64940f9_20 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第二十三条　户外广告、橱窗广告、牌匾、标识的设置和管理应当符合下列规定：
（一）设置户外广告、牌匾、条幅、电子显示屏、宣传栏、实物造型、空中漂浮物、充气模型等户外设施，应当符合城市容貌标准；
（二）户外广告设施设置单位和个人应当对户外设施进行日常检查和维护，出现差错、破损、倾斜、残缺、污损、褪色的，应当及时维护或者更新；霓虹灯、电子显示装置、灯箱形式的户外设施应当显示完整，出现断亮、残损的，应当及时修复或者更新。
违反本条第一款第一项规定，责令限期改正或者拆除；逾期未改正或者未拆除的，经本级人民政府批准，由城市市容和环境卫生行政主管部门组织强制拆除，可以处五百元以上五千元以下罚款。
违反本条第一款第二项规定的，责令限期改正，按照每处处以二百元以上五百元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_3e34c64940f9_23 := inBand 50000 500000
theorem rule_3e34c64940f9_23 (fen : Nat) :
    check_3e34c64940f9_23 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_3e34c64940f9_23 49999, check_3e34c64940f9_23 50000, check_3e34c64940f9_23 500000, check_3e34c64940f9_23 500001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第二十五条　任何单位和个人不得擅自在城市道路、公共场所等乱发经营性宣传品和广告，不得在道路两侧建筑物、构筑物、公共设施及树木等处涂写、刻画、张贴、喷涂宣传品和广告。
违反前款规定的，责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def check_3e34c64940f9_25 := inBand 10000 100000
theorem rule_3e34c64940f9_25 (fen : Nat) :
    check_3e34c64940f9_25 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_3e34c64940f9_25 9999, check_3e34c64940f9_25 10000, check_3e34c64940f9_25 100000, check_3e34c64940f9_25 100001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第二十七条　利用闲置场地设置机动车临时停车场的，应当经城市市容和环境卫生行政主管部门依法批准。利用城市道路、公共场地设置临时停车泊位，由城市市容和环境卫生行政主管部门会同公安交通管理部门依法统一施划。
临时停车场、临时停车泊位实行停车收费的，应当符合收费的相关规定。
违反本条第一款规定，擅自设置机动车停车场的，责令限期改正，有违法所得的，没收违法所得，逾期不改正的，处五千元以上五万元以下罚款；擅自设置临时停车泊位的，责令停止违法行为，有违法所得的，没收违法所得，并按每泊位处五百元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_3e34c64940f9_27 := inBand 500000 5000000
theorem rule_3e34c64940f9_27 (fen : Nat) :
    check_3e34c64940f9_27 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_3e34c64940f9_27 499999, check_3e34c64940f9_27 500000, check_3e34c64940f9_27 5000000, check_3e34c64940f9_27 5000001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第三十条　各类垃圾应当实行分类收集和管理，并遵守下列规定：
（一）推行生活垃圾收集容器化。产生生活垃圾的单位和个人，应当到规定地点投放垃圾；
（二）建设单位对建设施工中产生的建筑垃圾和工程渣土应当在施工现场范围内存放，不得裸露堆放，随时清运并按照规定的地点排放，在该建设工程竣工验收前，将所产生的建筑垃圾全部清除；
（三）单位和个人因建设施工、拆除建筑物和房屋修缮、装修等产生的建筑垃圾等废弃物，负责施工的单位和个人应当及时清运，或者堆放在指定的地点。建筑垃圾必须运至城市市容和环境卫生行政主管部门指定的场所处置；
（四）宾馆、饭店等服务行业和院校、企事业等单位食堂产生的餐厨垃圾，实行统一收集，密闭清运，集中消纳，不得排入雨水、污水排水管道、河道、公共厕所和垃圾收集设施等。产生餐厨垃圾的单位应当设置餐厨垃圾集中收集设施，由城市市容环境卫生行政主管部门指定的单位收集清运处理，具备清运条件的单位，应当将餐厨垃圾运送到指定的消纳场所;
（五）鼓励废弃物的回收利用，推广先进技术，实现城市垃圾的减量化、资源化、无害化。
违反前款第一项、第二项、第三项、第四项规定，责令停止违法行为，限期改正，对单位处二千元以上五万元以下罚款；对个人处二百元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_3e34c64940f9_30 := inBand 200000 5000000
theorem rule_3e34c64940f9_30 (fen : Nat) :
    check_3e34c64940f9_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_3e34c64940f9_30 199999, check_3e34c64940f9_30 200000, check_3e34c64940f9_30 5000000, check_3e34c64940f9_30 5000001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第三十一条　环境卫生作业单位应当及时清运生活垃圾，做到日产日清。垃圾站、点应当配有专人管理。
单位、个体工商户对其产生的垃圾，应当装袋运到规定地点排放，或者委托环境卫生作业单位有偿清运。
违反本条第一款、第二款规定的，责令停止违法行为，限期改正，对单位处二千元以上五万元以下罚款；对个人处二百元以下罚款。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def check_3e34c64940f9_31 := inBand 200000 5000000
theorem rule_3e34c64940f9_31 (fen : Nat) :
    check_3e34c64940f9_31 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (check_3e34c64940f9_31 199999, check_3e34c64940f9_31 200000, check_3e34c64940f9_31 5000000, check_3e34c64940f9_31 5000001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第三十二条　责任单位应当及时清掏和疏通公厕、化粪池，防止堵塞、粪便外溢。清掏的粪便应当密闭运送到规定的消纳场所处理。对易于孳生、聚集蚊蝇的公厕、化粪池、垃圾箱、果皮箱、垃圾场、排水沟等场所和设施，应当采取有效措施预防和消灭蚊蝇。
违反前款规定的，责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_3e34c64940f9_32 := inBand 100000 300000
theorem rule_3e34c64940f9_32 (fen : Nat) :
    check_3e34c64940f9_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_3e34c64940f9_32 99999, check_3e34c64940f9_32 100000, check_3e34c64940f9_32 300000, check_3e34c64940f9_32 300001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第三十三条　从事车辆清洗和维修的单位和个人不得占用道路进行经营、作业，并应当按照有关规定采取措施，防止废油、废液等影响周围环境。清洗车辆的场所应当设置污水沉淀池。
违反前款规定的，责令改正，处五十元以上三百元以下罚款；情节严重的，处三百元以上三千元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_3e34c64940f9_33 := inBand 5000 30000
theorem rule_3e34c64940f9_33 (fen : Nat) :
    check_3e34c64940f9_33 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_3e34c64940f9_33 4999, check_3e34c64940f9_33 5000, check_3e34c64940f9_33 30000, check_3e34c64940f9_33 30001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第三十四条　饲养信鸽的，应当遵守体育行政主管部门的有关规定，并采取措施防止影响城市市容和环境卫生。
饲养宠物的，不得影响环境卫生，对宠物在公共场所产生的粪便应当立即自行清除。
违反本条第一款、第二款规定的，责令改正，处二十元以上二百元以下罚款；情节严重的，处五百元以上二千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_3e34c64940f9_34 := inBand 2000 20000
theorem rule_3e34c64940f9_34 (fen : Nat) :
    check_3e34c64940f9_34 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_3e34c64940f9_34 1999, check_3e34c64940f9_34 2000, check_3e34c64940f9_34 20000, check_3e34c64940f9_34 20001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第三十五条　禁止下列有碍环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔瓜果皮核、烟蒂、纸屑、口香糖、饮料罐、塑料袋、宣传品等废弃物；
（三）乱扔、乱倒生活垃圾、污水、粪便、残土、动物尸体等；
（四）饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜和食用鸽；
（五）在露天场所焚烧落叶、垃圾、冥纸、遗物和其他丧葬祭奠用品等，屠宰动物；
（六）在人民政府指定区域外露天烧烤食品或者为露天烧烤食品提供场地；
（七）在公共场地种植粮食、蔬菜等农作物；
（八）其他有碍环境卫生的行为。
违反前款规定的，责令改正。对随地吐痰，乱扔瓜果皮核、烟蒂、纸屑、口香糖、饮料罐、塑料袋、宣传品等废弃物的，处二十元罚款；对随地便溺，乱倒污水、粪便，乱扔动物尸体，在道路两侧等公共露天场所屠宰动物的，处五十元以上一百元以下罚款；对乱扔乱倒生活垃圾、残土的，责令清除，对单位处五千元以上五万元以下罚款，并对个人处二百元以下罚款；对饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜和食用鸽的，责令限期处理，逾期不自行处理的，予以没收，并按照每只（头）处二十元以上五十元以下罚款；对在露天场所焚烧落叶、垃圾、冥纸、遗物和其他丧葬祭奠物品等，处二十元以上一千元以下罚款；对在当地人民政府禁止的区域内露天烧烤食品或者为露天烧烤食品提供场地的，没收烧烤工具和违法所得，并处五百元以上二万元以下的罚款；对在公共场地种植粮食、蔬菜等作物的，责令清除，处二百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def check_3e34c64940f9_35 := inBand 5000 10000
theorem rule_3e34c64940f9_35 (fen : Nat) :
    check_3e34c64940f9_35 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (check_3e34c64940f9_35 4999, check_3e34c64940f9_35 5000, check_3e34c64940f9_35 10000, check_3e34c64940f9_35 10001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第四十条　禁止下列损害环境卫生设施的行为：
（一）依附环境卫生设施或者占用环境卫生作业场所搭建建筑物或者构筑物；
（二）在环境卫生设施上堆放各种物品；
（三）在环境卫生设施用地或者作业场所挖掘沙石、泥土；
（四）向环境卫生设施内排放腐蚀性物质、易燃易爆或者剧毒物质；
（五）在环境卫生设施内焚烧物品；
（六）其他损毁环境卫生设施的行为。
违反前款规定的，责令恢复原状，对非经营性行为，处一千元以下罚款；对经营性行为，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_3e34c64940f9_40 := inBand 500000 3000000
theorem rule_3e34c64940f9_40 (fen : Nat) :
    check_3e34c64940f9_40 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3e34c64940f9_40 499999, check_3e34c64940f9_40 500000, check_3e34c64940f9_40 3000000, check_3e34c64940f9_40 3000001) =
    (false, true, true, false) := by decide

/- 《辽阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214
原文
第四十一条　本条例自2018年2月1日起施行。
施行日 · 「本条例自2018年2月1日起施行。」
-/
def check_3e34c64940f9_41 := reached 20180201
theorem rule_3e34c64940f9_41 (d : Nat) (h : check_3e34c64940f9_41 d) (later : Nat) (le : d ≤ later) :
    check_3e34c64940f9_41 later := reached_later h le
example : ¬ check_3e34c64940f9_41 20180131 ∧ check_3e34c64940f9_41 20180201 := by
  unfold check_3e34c64940f9_41 reached
  decide

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文
第三十二条　违反本条例规定，有下列行为之一的，由城市管理、公安和卫生计生等相关执法部门责令改正，并依法予以处罚：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、食物残渣、塑料袋等废弃物或者乱倒污水的；
（二）在城市建成区内销售纸钱、冥币、纸扎实物的；办理丧事时噪声扰民或者在城区道路焚烧冥纸、遗物及其他丧葬祭奠物品的；
（三）在楼道、建（构）筑物外墙和树木、户外管线及其他户外设施上乱张贴、涂写、刻画的；
（四）攀折花木，损毁公共绿地的；
（五）露天焚烧秸秆、垃圾的；
（六）驾驶或者乘坐机动车向车外抛洒物品的；
（七）驾驶非机动车不在非机动车道上行驶或者不按照交通信号灯指示通行的；
（八）乱搭、乱建的；
（九）在城市居民住宅区等禁养区饲养家禽家畜的；
（十）乱丢、乱放垃圾的；
（十一）法律、法规规定的其他应当处罚的不文明行为。
任一情形 · 「违反本条例规定，有下列行为之一的，由城市管理、公安和卫生计生等相关执法部门责令改正，并依法予以处罚：」
-/
def check_94b247d91894_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_94b247d91894_32 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_94b247d91894_32 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_94b247d91894_32, and_assoc]
example : (check_94b247d91894_32 false false false false false false false false false false false, check_94b247d91894_32 false false false false false false false false false false true, check_94b247d91894_32 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文
第三十七条　本条例自2017年12 月20 日起施行。
施行日 · 「本条例自2017年12月20日起施行。」
-/
def check_94b247d91894_37 := reached 20171220
theorem rule_94b247d91894_37 (d : Nat) (h : check_94b247d91894_37 d) (later : Nat) (le : d ≤ later) :
    check_94b247d91894_37 later := reached_later h le
example : ¬ check_94b247d91894_37 20171219 ∧ check_94b247d91894_37 20171220 := by
  unfold check_94b247d91894_37 reached
  decide

/- 《辽阳市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6
原文
第三十九条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_ff4d8589746a_39 := reached 20231201
theorem rule_ff4d8589746a_39 (d : Nat) (h : check_ff4d8589746a_39 d) (later : Nat) (le : d ≤ later) :
    check_ff4d8589746a_39 later := reached_later h le
example : ¬ check_ff4d8589746a_39 20231130 ∧ check_ff4d8589746a_39 20231201 := by
  unfold check_ff4d8589746a_39 reached
  decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文
第二十七条　违反本条例规定，有下列行为之一的，由生态环境部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的。
在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境部门责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_474d8c5b5e06_27 := inBand 10000000 50000000
theorem rule_474d8c5b5e06_27 (fen : Nat) :
    check_474d8c5b5e06_27 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_474d8c5b5e06_27 9999999, check_474d8c5b5e06_27 10000000, check_474d8c5b5e06_27 50000000, check_474d8c5b5e06_27 50000001) =
    (false, true, true, false) := by decide

/- 《辽阳市汤河水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056
原文
第二十八条　违反本条例规定，农药使用者有下列行为之一的，由生态环境主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款：
（一）在一级保护区内使用化肥、农药的；
（二）在二级保护区耕地、林地上施用高毒、高残留农药的。
在一级保护区、二级保护区内滥用化肥情节严重的，化肥使用者为农民专业合作社等单位的，处一万元以上五万元以下罚款，化肥使用者为个人的，处二千元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_474d8c5b5e06_28 := inBand 5000000 10000000
theorem rule_474d8c5b5e06_28 (fen : Nat) :
    check_474d8c5b5e06_28 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_474d8c5b5e06_28 4999999, check_474d8c5b5e06_28 5000000, check_474d8c5b5e06_28 10000000, check_474d8c5b5e06_28 10000001) =
    (false, true, true, false) := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文
第三十九条　违反本条例第二十一条规定，单位和个人未按照规定分类投放生活垃圾的，由住房和城乡建设部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款；对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_83e6d764a761_39 := inBand 5000000 50000000
theorem rule_83e6d764a761_39 (fen : Nat) :
    check_83e6d764a761_39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_83e6d764a761_39 4999999, check_83e6d764a761_39 5000000, check_83e6d764a761_39 50000000, check_83e6d764a761_39 50000001) =
    (false, true, true, false) := by decide

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文
第四十四条　本条例自2022年5月1日起施行。
施行日 · 「本条例自2022年5月1日起施行。」
-/
def check_83e6d764a761_44 := reached 20220501
theorem rule_83e6d764a761_44 (d : Nat) (h : check_83e6d764a761_44 d) (later : Nat) (le : d ≤ later) :
    check_83e6d764a761_44 later := reached_later h le
example : ¬ check_83e6d764a761_44 20220430 ∧ check_83e6d764a761_44 20220501 := by
  unfold check_83e6d764a761_44 reached
  decide

end LocalLaw.Supplement
