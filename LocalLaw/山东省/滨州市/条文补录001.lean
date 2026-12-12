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

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第十二条　县（市、区）教育主管部门应当遵循公开、公平、公正原则，严格按照招投标程序统一组织招标，选定中标校外配餐机构，并向社会公布。
采用集中配餐方式供餐的中小学校应当组织本校管理人员和家长代表，从县（市、区）教育主管部门公开招标选定的校外配餐机构名单中，投票选定本校的校外配餐机构，并进行实地考察。考察合格后，中小学校应当与校外配餐机构签订合同，并在十日内报所在地教育主管部门备案，教育主管部门及时通报同级卫生健康、市场监管部门。
日数余量 · 「十日内」
-/
def check_04e56690c44c_12 := remaining .day 10
theorem rule_04e56690c44c_12 (used : Nat) :
    (∃ r : Int, check_04e56690c44c_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_04e56690c44c_12 .day 9, check_04e56690c44c_12 .day 10, check_04e56690c44c_12 .day 11, check_04e56690c44c_12 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第十三条　中小学校应当在每学期开学后十日内对本校学生在校外托管机构的托管情况进行统计，并将校外托管机构信息报教育主管部门。
教育主管部门应当及时将校外托管机构信息通报卫生健康、市场监管等部门。
卫生健康、市场监管等部门在职责范围内对校外托管机构进行监管。
日数余量 · 「十日内」
-/
def check_04e56690c44c_13 := remaining .day 10
theorem rule_04e56690c44c_13 (used : Nat) :
    (∃ r : Int, check_04e56690c44c_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_04e56690c44c_13 .day 9, check_04e56690c44c_13 .day 10, check_04e56690c44c_13 .day 11, check_04e56690c44c_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第三十二条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_04e56690c44c_32 := reached 20250101
theorem rule_04e56690c44c_32 (d : Nat) (h : check_04e56690c44c_32 d) (later : Nat) (le : d ≤ later) :
    check_04e56690c44c_32 later := reached_later h le
example : ¬ check_04e56690c44c_32 20241231 ∧ check_04e56690c44c_32 20250101 := by
  unfold check_04e56690c44c_32 reached
  decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文
第四十条　供热企业接到热用户投诉后，应当按照下列规定处理：
（一）对涉及供热设施漏气、漏水的投诉，应当在接到投诉后一小时内到达现场处理，并及时修复；
（二）对涉及供热温度等有关供热质量的投诉，在采暖期开始后十日内应当在接到投诉后五小时内到达现场处理；在采暖期的其他时间，应当在接到投诉后二小时内到达现场处理。
日数余量 · 「十日内」
-/
def check_5d7cb166ef77_40 := remaining .day 10
theorem rule_5d7cb166ef77_40 (used : Nat) :
    (∃ r : Int, check_5d7cb166ef77_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5d7cb166ef77_40 .day 9, check_5d7cb166ef77_40 .day 10, check_5d7cb166ef77_40 .day 11, check_5d7cb166ef77_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文
第四十六条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_5d7cb166ef77_46 := reached 20221101
theorem rule_5d7cb166ef77_46 (d : Nat) (h : check_5d7cb166ef77_46 d) (later : Nat) (le : d ≤ later) :
    check_5d7cb166ef77_46 later := reached_later h le
example : ¬ check_5d7cb166ef77_46 20221031 ∧ check_5d7cb166ef77_46 20221101 := by
  unfold check_5d7cb166ef77_46 reached
  decide

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文
第二十六条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_7656ce213235_26 := reached 20211001
theorem rule_7656ce213235_26 (d : Nat) (h : check_7656ce213235_26 d) (later : Nat) (le : d ≤ later) :
    check_7656ce213235_26 later := reached_later h le
example : ¬ check_7656ce213235_26 20210930 ∧ check_7656ce213235_26 20211001 := by
  unfold check_7656ce213235_26 reached
  decide

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文
第四十八条　本条例自2025年9月1日起施行。
施行日 · 「本条例自2025年9月1日起施行。」
-/
def check_e613b7ffa3e3_48 := reached 20250901
theorem rule_e613b7ffa3e3_48 (d : Nat) (h : check_e613b7ffa3e3_48 d) (later : Nat) (le : d ≤ later) :
    check_e613b7ffa3e3_48 later := reached_later h le
example : ¬ check_e613b7ffa3e3_48 20250831 ∧ check_e613b7ffa3e3_48 20250901 := by
  unfold check_e613b7ffa3e3_48 reached
  decide

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文
第五十九条　地方性法规应当自批准之日起十日内在《滨州日报》上刊载，并及时在市人民代表大会常务委员会公报和滨州人大网上刊载。
在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。
日数余量 · 「自批准之日起十日内」
-/
def check_de3dc0281809_59 := remaining .day 10
theorem rule_de3dc0281809_59 (used : Nat) :
    (∃ r : Int, check_de3dc0281809_59 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_de3dc0281809_59 .day 9, check_de3dc0281809_59 .day 10, check_de3dc0281809_59 .day 11, check_de3dc0281809_59 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第十六条　规划组织编制机关应当在城乡规划获得批准后三十日内，向社会公布规划的主要内容和图纸。
总体规划的组织编制机关，应当定期组织规划编制单位、有关部门和专家，对规划实施情况进行评估，并向原审批机关提出评估报告。
日数余量 · 「三十日内」
-/
def check_0c9ba6bfcf7f_16 := remaining .day 30
theorem rule_0c9ba6bfcf7f_16 (used : Nat) :
    (∃ r : Int, check_0c9ba6bfcf7f_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_0c9ba6bfcf7f_16 .day 29, check_0c9ba6bfcf7f_16 .day 30, check_0c9ba6bfcf7f_16 .day 31, check_0c9ba6bfcf7f_16 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第二十五条　建设工程实行批前批后公告制度。
城乡规划主管部门在作出建设项目规划许可前，应当在建设工程现场、部门网站或者规划展示场所，对拟作出的规划许可有关内容进行公告。公告时间不得少于七日。
城乡规划主管部门自作出规划许可决定之日起十五日内，应当将规划许可证、建设工程设计方案总平面图、拟建建筑的主要图件等内容在规划展示场所或者部门网站进行公布。
建设单位或者个人在取得建设工程规划许可证后，开工前应当按照要求在施工现场醒目位置设置建设工程规划公告牌，公开有关内容，并在建设工程竣工验收前保持公告牌及其内容的完整。农村村民个人住宅建设除外。
日数余量 · 「自作出规划许可决定之日起十五日内」
-/
def check_0c9ba6bfcf7f_25 := remaining .day 15
theorem rule_0c9ba6bfcf7f_25 (used : Nat) :
    (∃ r : Int, check_0c9ba6bfcf7f_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c9ba6bfcf7f_25 .day 14, check_0c9ba6bfcf7f_25 .day 15, check_0c9ba6bfcf7f_25 .day 16, check_0c9ba6bfcf7f_25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第二十九条　建设工程竣工后，建设单位或者个人应当持建设工程规划许可证、验线确认书和建设工程竣工勘验测绘报告等资料向城乡规划主管部门办理竣工规划核实。
城乡规划主管部门应当自收到申请之日起十五日内予以核实，对符合规划许可要求的，核发建设工程竣工规划核实合格证；对不符合要求的，不予核发建设工程竣工规划核实合格证，并书面告知申请人，说明理由。
建设工程未经规划核实或者未通过规划核实的，建设单位或者个人不得组织竣工验收，有关部门不得办理竣工验收备案。
日数余量 · 「自收到申请之日起十五日内」
-/
def check_0c9ba6bfcf7f_29 := remaining .day 15
theorem rule_0c9ba6bfcf7f_29 (used : Nat) :
    (∃ r : Int, check_0c9ba6bfcf7f_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_0c9ba6bfcf7f_29 .day 14, check_0c9ba6bfcf7f_29 .day 15, check_0c9ba6bfcf7f_29 .day 16, check_0c9ba6bfcf7f_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第三十四条　各级人民政府、开发区管委会、城乡规划执法部门、街道办事处应当建立违法建设举报制度，并向社会公布违法建设举报电话。
任何单位和个人有权举报违反城乡规划的行为。
有关部门应当自接到举报之日起三日内组织核查、处理。对不属于其职责范围内的事项，应当及时移送有关部门并告知举报人。受理举报的部门，应当为举报人保密。
日数余量 · 「自接到举报之日起三日内」
-/
def check_0c9ba6bfcf7f_34 := remaining .day 3
theorem rule_0c9ba6bfcf7f_34 (used : Nat) :
    (∃ r : Int, check_0c9ba6bfcf7f_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_0c9ba6bfcf7f_34 .day 2, check_0c9ba6bfcf7f_34 .day 3, check_0c9ba6bfcf7f_34 .day 4, check_0c9ba6bfcf7f_34 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第三十八条　规划技术服务、施工图审查等社会中介机构违反城乡规划以及相关法律、法规、技术标准、技术规范，出具错误的报告、图纸或者弄虚作假，情节较轻的，由城乡规划主管部门责令限期改正，并处五千元以上一万元以下罚款；情节较重的，处一万元以上二万元以下罚款；情节严重的，处二万元以上三万元以下罚款，并提请行业主管部门撤销其资格认定。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_0c9ba6bfcf7f_38 := inBand 500000 1000000
theorem rule_0c9ba6bfcf7f_38 (fen : Nat) :
    check_0c9ba6bfcf7f_38 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_0c9ba6bfcf7f_38 499999, check_0c9ba6bfcf7f_38 500000, check_0c9ba6bfcf7f_38 1000000, check_0c9ba6bfcf7f_38 1000001) =
    (false, true, true, false) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第三十九条　建设单位或者个人违反本条例第二十六条规定有下列行为之一的，由城乡规划执法部门责令停止施工，限期改正，补办相关手续；逾期不改正的，处一万元以上三万元以下罚款：
（一）未申请城乡规划主管部门开工前或者垫层完成后验线的；
（二）未在主体封顶时申请核验的；
（三）验线或者核验不合格继续施工的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_0c9ba6bfcf7f_39 := inBand 1000000 3000000
theorem rule_0c9ba6bfcf7f_39 (fen : Nat) :
    check_0c9ba6bfcf7f_39 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_0c9ba6bfcf7f_39 999999, check_0c9ba6bfcf7f_39 1000000, check_0c9ba6bfcf7f_39 3000000, check_0c9ba6bfcf7f_39 3000001) =
    (false, true, true, false) := by decide

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文
第四十四条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_0c9ba6bfcf7f_44 := reached 20180101
theorem rule_0c9ba6bfcf7f_44 (d : Nat) (h : check_0c9ba6bfcf7f_44 d) (later : Nat) (le : d ≤ later) :
    check_0c9ba6bfcf7f_44 later := reached_later h le
example : ¬ check_0c9ba6bfcf7f_44 20171231 ∧ check_0c9ba6bfcf7f_44 20180101 := by
  unfold check_0c9ba6bfcf7f_44 reached
  decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第十四条　城区道路建设工程竣工验收备案后应当向行政主管部门办理建管交接。城区道路建设工程办理建管交接应当具备下列条件：
（一）道路及附属设施完好、齐全、整洁；
（二）施工机械设备、物料、工程暂设、临时围挡设施等全部撤离现场。
全部条件 · 「城区道路建设工程办理建管交接应当具备下列条件：」
-/
def check_ab4a4b09ee0a_14 (x1 x2 : Bool) : Bool := x1 && x2
theorem rule_ab4a4b09ee0a_14 (x1 x2 : Bool) :
    check_ab4a4b09ee0a_14 x1 x2 = true ↔ x1 = true ∧ x2 = true := by
  simp [check_ab4a4b09ee0a_14]
example : (check_ab4a4b09ee0a_14 true true, check_ab4a4b09ee0a_14 true false, check_ab4a4b09ee0a_14 false true) =
    (true, false, false) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第十七条　在城区道路范围内不得有下列行为：
（一）烧、砸、轧、刮和污损城区道路；
（二）向雨水排水设施及其他附属设施排放或倾倒污水污物；
（三）在道路规划红线范围内设置台阶、坡道；
（四）挪动、损毁道路附属设施；
（五）其他损害、侵占城区道路的行为。
禁止行为 · 「在城区道路范围内不得有下列行为：」
-/
def check_ab4a4b09ee0a_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_ab4a4b09ee0a_17 (x1 x2 x3 x4 x5 : Bool) :
    check_ab4a4b09ee0a_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_ab4a4b09ee0a_17, and_assoc]
example : (check_ab4a4b09ee0a_17 false false false false false, check_ab4a4b09ee0a_17 false false false false true, check_ab4a4b09ee0a_17 true false false false false) =
    (false, true, true) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第三十五条　违反本条例第十七条第一项的，由行政主管部门责令限期改正，并视情节按以下规定予以处罚：
（一）情节轻微的，予以警告；
（二）情节严重的，处以二千元以上一万元以下罚款；
（三）情节特别严重的，处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_ab4a4b09ee0a_35 := inBand 200000 1000000
theorem rule_ab4a4b09ee0a_35 (fen : Nat) :
    check_ab4a4b09ee0a_35 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_ab4a4b09ee0a_35 199999, check_ab4a4b09ee0a_35 200000, check_ab4a4b09ee0a_35 1000000, check_ab4a4b09ee0a_35 1000001) =
    (false, true, true, false) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第三十六条　违反本条例第十七条第二项的，由行政主管部门责令限期改正，并视情节按以下规定予以处罚：
（一）情节轻微的，予以警告；
（二）情节严重的，处以二百元以上一千元以下罚款；
（三）情节特别严重的，处以一千元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ab4a4b09ee0a_36 := inBand 20000 100000
theorem rule_ab4a4b09ee0a_36 (fen : Nat) :
    check_ab4a4b09ee0a_36 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ab4a4b09ee0a_36 19999, check_ab4a4b09ee0a_36 20000, check_ab4a4b09ee0a_36 100000, check_ab4a4b09ee0a_36 100001) =
    (false, true, true, false) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第三十七条　违反本条例第十七条第三项的，由行政主管部门责令限期改正，逾期不改正的，予以拆除，并视情节按以下规定予以处罚：
（一）情节轻微的，处以二百元以上五百元以下罚款；
（二）情节严重的，处以五百元以上一千元以下罚款；
（三）情节特别严重的，处以一千元以上二千元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_ab4a4b09ee0a_37 := inBand 20000 50000
theorem rule_ab4a4b09ee0a_37 (fen : Nat) :
    check_ab4a4b09ee0a_37 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_ab4a4b09ee0a_37 19999, check_ab4a4b09ee0a_37 20000, check_ab4a4b09ee0a_37 50000, check_ab4a4b09ee0a_37 50001) =
    (false, true, true, false) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第三十八条　擅自占用城区道路摆摊设点、店外经营、堆放杂物或者从事生产、维修、加工等活动的，由城市管理行政执法部门责令限期改正，并视情节按以下规定予以处罚：
（一）情节轻微的，予以警告；
（二）情节严重的，处以二百元以上一千元以下罚款；
（三）情节特别严重的，处以一千元以上二千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_ab4a4b09ee0a_38 := inBand 20000 100000
theorem rule_ab4a4b09ee0a_38 (fen : Nat) :
    check_ab4a4b09ee0a_38 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_ab4a4b09ee0a_38 19999, check_ab4a4b09ee0a_38 20000, check_ab4a4b09ee0a_38 100000, check_ab4a4b09ee0a_38 100001) =
    (false, true, true, false) := by decide

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文
第三十九条　违反本条例第二十一条，未经批准在城区道路上开设出入口的，由规划等有关行政主管部门责令限期改正，并视情节按以下规定予以处罚：
（一）情节轻微的，处以二千元以上五千元以下罚款；
（二）情节严重的，处以五千元以上一万元以下罚款；
（三）情节特别严重的，处以一万元以上二万元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_ab4a4b09ee0a_39 := inBand 200000 500000
theorem rule_ab4a4b09ee0a_39 (fen : Nat) :
    check_ab4a4b09ee0a_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_ab4a4b09ee0a_39 199999, check_ab4a4b09ee0a_39 200000, check_ab4a4b09ee0a_39 500000, check_ab4a4b09ee0a_39 500001) =
    (false, true, true, false) := by decide

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文
第三十七条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_6b1adc7dcc75_37 := reached 20240101
theorem rule_6b1adc7dcc75_37 (d : Nat) (h : check_6b1adc7dcc75_37 d) (later : Nat) (le : d ≤ later) :
    check_6b1adc7dcc75_37 later := reached_later h le
example : ¬ check_6b1adc7dcc75_37 20231231 ∧ check_6b1adc7dcc75_37 20240101 := by
  unfold check_6b1adc7dcc75_37 reached
  decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文
第二十三条　在城市绿地内禁止下列行为：
（一）挖坑、取土、采石、焚烧物品、搭棚建房，堆放物料、沙石、废弃物等；
（二）倾倒垃圾、污水、热水、腐蚀性液体等；
（三）放养家禽、家畜，种植蔬菜及其他农作物等；
（四）践踏、碾压植被，违规停放车辆；
（五）攀折树木、采花摘果、拴钉刻划、剥刮树皮、硬化树穴等；
（六）损坏栏杆、花坛、座椅以及亮化设施等；
（七）其他损坏城市绿地及配套设施的行为。
禁止行为 · 「在城市绿地内禁止下列行为：」
-/
def check_2047fc9d98bc_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_2047fc9d98bc_23 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_2047fc9d98bc_23 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_2047fc9d98bc_23, and_assoc]
example : (check_2047fc9d98bc_23 false false false false false false false, check_2047fc9d98bc_23 false false false false false false true, check_2047fc9d98bc_23 true false false false false false false) =
    (false, true, true) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文
第二十七条　行政审批服务主管部门应当及时审查占用城市公共绿地的申请材料。材料齐全，符合法定要求的，应当在十个工作日内办结。不予许可的，应当说明理由。
工作日数余量 · 「十个工作日内」
-/
def check_2047fc9d98bc_27 := remaining .workday 10
theorem rule_2047fc9d98bc_27 (used : Nat) :
    (∃ r : Int, check_2047fc9d98bc_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_2047fc9d98bc_27 .workday 9, check_2047fc9d98bc_27 .workday 10, check_2047fc9d98bc_27 .workday 11, check_2047fc9d98bc_27 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文
第三十四条　本条例自2020年3月1日起施行。
施行日 · 「本条例自2020年3月1日起施行。」
-/
def check_2047fc9d98bc_34 := reached 20200301
theorem rule_2047fc9d98bc_34 (d : Nat) (h : check_2047fc9d98bc_34 d) (later : Nat) (le : d ≤ later) :
    check_2047fc9d98bc_34 later := reached_later h le
example : ¬ check_2047fc9d98bc_34 20200229 ∧ check_2047fc9d98bc_34 20200301 := by
  unfold check_2047fc9d98bc_34 reached
  decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第十条　城镇容貌和环境卫生行政主管部门应当加强对城镇容貌和环境卫生的监督管理，建立数字化、网格化管理机制，组织巡查、检查，及时发现、处置违法行为。
市、县（市、区）城镇容貌和环境卫生行政主管部门应当建立和完善投诉、举报受理制度；对于受理的投诉、举报，应当及时调查处理，并在十五日内将处理意见反馈投诉人、举报人。
日数余量 · 「十五日内」
-/
def check_2db1b8a357d7_10 := remaining .day 15
theorem rule_2db1b8a357d7_10 (used : Nat) :
    (∃ r : Int, check_2db1b8a357d7_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_2db1b8a357d7_10 .day 14, check_2db1b8a357d7_10 .day 15, check_2db1b8a357d7_10 .day 16, check_2db1b8a357d7_10 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第三十九条　任何单位和个人不得有下列行为：
（一）从建筑物内向外抛洒垃圾或者其他废弃物；
（二）从临街门店向室外清扫垃圾；
（三）不按规定分类投放垃圾，倾倒污水、污泥或者粪便；
（四）其他损害城镇环境卫生的行为。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_2db1b8a357d7_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_2db1b8a357d7_39 (x1 x2 x3 x4 : Bool) :
    check_2db1b8a357d7_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_2db1b8a357d7_39, and_assoc]
example : (check_2db1b8a357d7_39 false false false false, check_2db1b8a357d7_39 false false false true, check_2db1b8a357d7_39 true false false false) =
    (false, true, true) := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第四十五条　违反本条例规定，有下列行为之一的，由城镇容貌和环境卫生行政主管部门根据违法行为的性质、后果等情况责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除或者采取其他补救措施的，可以按照下列规定予以处罚：
（一）违反本条例第十五条规定，在城镇道路两侧建筑物、构筑物顶部、阳台（窗）外堆放、吊挂、晾晒有碍城镇容貌的物品的，在透明临街幕墙、门窗内侧设置电子显示屏等广告标识的，设置警示腰线不符合城镇容貌标准的，处五十元以上二百元以下罚款；在室（院）外经营、制作或者屠宰的，处二百元以上二千元以下罚款；在城镇建筑物、构筑物外墙、顶部架设线路，安装空调、太阳能热水器、防盗网、遮阳罩等设施以及封闭阳台不符合城镇容貌标准的，处二千元以上一万元以下罚款；
（二）违反本条例第十七条规定，架设电力、有线电视、通信等各类管线、杆体、箱体等不符合城镇容貌标准的，或者废弃的管线、杆体、箱体等设施未及时拆除的，处一千元以上一万元以下罚款；
（三）违反本条例第二十二条规定，擅自搭建临时性的建筑物、构筑物或者其他设施的，处二千元以上二万元以下罚款；
（四）违反本条例第二十三条规定，未及时清理淤泥、污物的，处五百元以上二千元以下罚款；
（五）违反本条例第二十四条规定，放置设置渔网、渔箱或者其他阻鱼装置的，处二百元以上二千元以下罚款；
（六）违反本条例第二十五条规定，经营场所未采取围挡、遮盖等措施的，对个人处五十元以上二百元以下罚款，对单位处五百元以上五千元以下罚款；
（七）违反本条例第二十九条规定，机动车停车场、非机动车停车点（亭、棚）未硬化，不符合城镇容貌标准的，处二千元以上二万元以下罚款；
（八）违反本条例第三十条第一款规定，未落实维护城镇容貌环境秩序责任的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_2db1b8a357d7_45 := inBand 200000 1000000
theorem rule_2db1b8a357d7_45 (fen : Nat) :
    check_2db1b8a357d7_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_2db1b8a357d7_45 199999, check_2db1b8a357d7_45 200000, check_2db1b8a357d7_45 1000000, check_2db1b8a357d7_45 1000001) =
    (false, true, true, false) := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第四十六条　违反本条例第二十六条规定，饲养鸡、鸭、鹅、兔、牛、马、羊、猪等家禽家畜和食用鸽等的，责令限期处理；逾期未处理的，可以处每只（头、匹）二十元以上一百元以下罚款，最高不超过二千元。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_2db1b8a357d7_46 := inBand 2000 10000
theorem rule_2db1b8a357d7_46 (fen : Nat) :
    check_2db1b8a357d7_46 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_2db1b8a357d7_46 1999, check_2db1b8a357d7_46 2000, check_2db1b8a357d7_46 10000, check_2db1b8a357d7_46 10001) =
    (false, true, true, false) := by decide

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文
第二十五条　本规定自2020年7月1日起施行。
施行日 · 「本规定自2020年7月1日起施行。」
-/
def check_69cd73b828e4_25 := reached 20200701
theorem rule_69cd73b828e4_25 (d : Nat) (h : check_69cd73b828e4_25 d) (later : Nat) (le : d ≤ later) :
    check_69cd73b828e4_25 later := reached_later h le
example : ¬ check_69cd73b828e4_25 20200630 ∧ check_69cd73b828e4_25 20200701 := by
  unfold check_69cd73b828e4_25 reached
  decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第十二条　施工单位在施工区域应当落实下列防尘要求：
（一）施工现场实行硬质围挡封闭；
（二）出入口设置冲洗设施，施工或者运输车辆在冲洗干净后方可驶出；
（三）出入口、施工道路、加工区及设备堆放场地等采取硬化处理；
（四）施工现场的建筑材料、构件、料具应当按照总平面布局进行码放，采用现场搅拌混凝土或者砂浆的场所应当采取封闭、降尘、降噪措施，水泥和其他易飞扬的细颗粒建筑材料应当密闭存放或者采取覆盖等措施；
（五）建筑垃圾和易产生扬尘的建筑材料不得凌空抛洒抛掷；
（六）基坑护坡等喷射混凝土作业采用潮喷或者水泥裹砂喷射工艺等措施；
（七）暂停施工的现场采取洒水、覆盖、铺装、绿化等防尘措施。
违反本条规定的，由市、县（市、区）人民政府住房城乡建设部门或者其他监督管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1135f33da792_12 := inBand 1000000 10000000
theorem rule_1135f33da792_12 (fen : Nat) :
    check_1135f33da792_12 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1135f33da792_12 999999, check_1135f33da792_12 1000000, check_1135f33da792_12 10000000, check_1135f33da792_12 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第十三条　建设单位应当对暂时不能开工的裸露地面进行覆盖；超过三个月不能开工的，应当进行临时绿化、透水铺装或者遮盖。
违反本条规定的，由市、县（市、区）人民政府城市管理部门责令改正，处一万元以上十万元以下罚款；逾期未改正的，城市管理部门依据裸露地块的具体情况，确定绿化建设标准，可以委托第三人代为履行，所需费用由建设单位承担。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1135f33da792_13 := inBand 1000000 10000000
theorem rule_1135f33da792_13 (fen : Nat) :
    check_1135f33da792_13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1135f33da792_13 999999, check_1135f33da792_13 1000000, check_1135f33da792_13 10000000, check_1135f33da792_13 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第十四条　市政公用设施施工时，施工单位应当符合下列防尘除尘要求：
（一）采取分段开挖、分段回填的方式施工，已回填的沟槽，采取覆盖、洒水等措施；
（二）路面挖掘、路面切割、路面铣刨、石材切割等作业，采取喷淋、洒水、除尘等措施；
（三）路面基层清扫应当采用人工洒水清扫、高压清洗车冲刷等方式，施工吹灰不得采用鼓风机吹扫，养护期间采取洒水、覆盖等措施；
（四）道路或者绿地内各类管线敷设工程完工后，七日内恢复路面或者景观。
违反本条规定的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1135f33da792_14 := inBand 1000000 10000000
theorem rule_1135f33da792_14 (fen : Nat) :
    check_1135f33da792_14 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1135f33da792_14 999999, check_1135f33da792_14 1000000, check_1135f33da792_14 10000000, check_1135f33da792_14 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第十五条　拆除建（构）筑物施工时，除符合本条例第十二条第一项、第二项、第五项规定外，还应当符合下列防尘要求：
（一）施工单位拆除作业实行持续加压洒水、喷淋或者喷雾方式作业；
（二）施工单位不得大面积推倒拆除物，人口密集区及临街区域拆除作业应当设置防护排架并外挂密目网；
（三）建筑物拆除后，用地单位应当对场地采取覆盖、喷淋等防尘措施；场地闲置三个月以上的，用地单位应当对拆除后的裸露地面采取绿化或者透水铺装等防尘措施。
违反本条规定的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治，可以自责令改正之日的次日起，按照原处罚数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1135f33da792_15 := inBand 1000000 10000000
theorem rule_1135f33da792_15 (fen : Nat) :
    check_1135f33da792_15 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1135f33da792_15 999999, check_1135f33da792_15 1000000, check_1135f33da792_15 10000000, check_1135f33da792_15 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第十六条　城市街道两侧的临街建（构）筑物装修，不得占用道路搅拌砂浆、加工建材或者堆放垃圾；墙体拆改、开槽切割、喷涂涂料等应当采取遮挡等措施；高空作业应当设置防尘网，装修垃圾不得凌空抛掷或者抛洒。
违反本条规定的，由市、县（市、区）人民政府城市管理部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_1135f33da792_16 := inBand 1000000 10000000
theorem rule_1135f33da792_16 (fen : Nat) :
    check_1135f33da792_16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_1135f33da792_16 999999, check_1135f33da792_16 1000000, check_1135f33da792_16 10000000, check_1135f33da792_16 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第十八条　城市规划区露天货运机动车停车场，应当符合下列防尘要求：
（一）停车场采用高大乔木、绿植作为隔离，或者设置硬质密闭围挡；
（二）停车地面采取硬化处理，场内裸露地面采取绿化、硬化、铺装等措施；
（三）配备车辆冲洗设施。
违反本条规定的，城区内的由市、县（市、区）人民政府城市管理部门责令改正，逾期未改正的，处五千元以上二万元以下罚款；城区外的由市、县（市、区）人民政府交通运输部门责令改正，逾期未改正的，处二千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_1135f33da792_18 := inBand 500000 2000000
theorem rule_1135f33da792_18 (fen : Nat) :
    check_1135f33da792_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_1135f33da792_18 499999, check_1135f33da792_18 500000, check_1135f33da792_18 2000000, check_1135f33da792_18 2000001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第四十三条　违反本条例第七条第八项规定，在居民生活区饲养烈性犬的，由公安机关责令改正；拒不改正的，处二千元以上五千元以下罚款，并没收其犬只。
携带烈性犬、大型犬出入公共场所以及其他人员密集场所的，由公安机关责令改正；拒不改正的，处一百元以上五百元以下罚款。
携犬出户不由成年人牵领，不使用两米以内的牵引带牵领，或不及时清理犬只排泄物的，由城管执法部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_381d90849260_43 := inBand 200000 500000
theorem rule_381d90849260_43 (fen : Nat) :
    check_381d90849260_43 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_381d90849260_43 199999, check_381d90849260_43 200000, check_381d90849260_43 500000, check_381d90849260_43 500001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第四十四条　违反本条例第七条第十一项规定，停放车辆或者放置其他物品占用、堵塞、封闭疏散通道、安全出口、消防通道的，由公安消防部门责令改正；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_381d90849260_44 := inBand 10000 50000
theorem rule_381d90849260_44 (fen : Nat) :
    check_381d90849260_44 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_381d90849260_44 9999, check_381d90849260_44 10000, check_381d90849260_44 50000, check_381d90849260_44 50001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第四十五条　违反本条例第七条第十二项规定，在禁止燃放的时间或区域燃放烟花爆竹的，由公安机关责令停止燃放，并处一百元以上五百元以下罚款；违反《中华人民共和国治安管理处罚法》的，依法给予处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_381d90849260_45 := inBand 10000 50000
theorem rule_381d90849260_45 (fen : Nat) :
    check_381d90849260_45 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_381d90849260_45 9999, check_381d90849260_45 10000, check_381d90849260_45 50000, check_381d90849260_45 50001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第四十六条　违反本条例第七条第十三项规定，在建筑物、构筑物的外墙、楼道、楼梯和人行道、树木、电线杆、户外管线及其他户外设施上乱涂乱画或者非法张贴、挂置宣传物品的，由城管执法部门或者市、县（区）人民政府确定的其它行政主管部门责令限期清除；逾期不清除的，处五十元以上三百元以下罚款。
罚款区间 · 「五十元以上三百元以下罚款」
-/
def check_381d90849260_46 := inBand 5000 30000
theorem rule_381d90849260_46 (fen : Nat) :
    check_381d90849260_46 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (check_381d90849260_46 4999, check_381d90849260_46 5000, check_381d90849260_46 30000, check_381d90849260_46 30001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第四十八条　违反本条例第三十八条第二款规定，威胁、侮辱劝阻人、举报人的，由公安机关处五日以下拘留或者五百元以下罚款；情节较重的，处五日以上十日以下拘留，可以并处五百元以下罚款。殴打劝阻人、举报人的，处五日以上十日以下拘留，并处二百元以上五百元以下罚款；情节较轻的，处五日以下拘留或者五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_381d90849260_48 := inBand 20000 50000
theorem rule_381d90849260_48 (fen : Nat) :
    check_381d90849260_48 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_381d90849260_48 19999, check_381d90849260_48 20000, check_381d90849260_48 50000, check_381d90849260_48 50001) =
    (false, true, true, false) := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第五十一条　本条例自2017年10月1日起施行。
施行日 · 「本条例自2017年10月1日起施行。」
-/
def check_381d90849260_51 := reached 20171001
theorem rule_381d90849260_51 (d : Nat) (h : check_381d90849260_51 d) (later : Nat) (le : d ≤ later) :
    check_381d90849260_51 later := reached_later h le
example : ¬ check_381d90849260_51 20170930 ∧ check_381d90849260_51 20171001 := by
  unfold check_381d90849260_51 reached
  decide

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文
第二十四条　本条例自2024年5月1日起施行。
施行日 · 「本条例自2024年5月1日起施行。」
-/
def check_32e6baa2528e_24 := reached 20240501
theorem rule_32e6baa2528e_24 (d : Nat) (h : check_32e6baa2528e_24 d) (later : Nat) (le : d ≤ later) :
    check_32e6baa2528e_24 later := reached_later h le
example : ¬ check_32e6baa2528e_24 20240430 ∧ check_32e6baa2528e_24 20240501 := by
  unfold check_32e6baa2528e_24 reached
  decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文
第十九条　在革命遗址遗迹保护单位保护范围内禁止下列行为：
（一）生产、存储易燃、易爆、有毒、腐蚀性等物品；
（二）安装影响遗址遗迹安全的设施设备；
（三）其他可能破坏和危害遗址遗迹安全的行为。
禁止行为 · 「在革命遗址遗迹保护单位保护范围内禁止下列行为：」
-/
def check_c429629f25af_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c429629f25af_19 (x1 x2 x3 : Bool) :
    check_c429629f25af_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c429629f25af_19, and_assoc]
example : (check_c429629f25af_19 false false false, check_c429629f25af_19 false false true, check_c429629f25af_19 true false false) =
    (false, true, true) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文
第二十五条　文物行政部门应当建立投诉举报制度，及时受理对破坏或者损害革命遗址遗迹行为的投诉举报。对属于本部门职责范围内的事项，应当及时进行调查处理；对不属于本部门职责范围内的事项，应当在三个工作日内移交给有管辖权的部门进行处理。
工作日数余量 · 「三个工作日内」
-/
def check_c429629f25af_25 := remaining .workday 3
theorem rule_c429629f25af_25 (used : Nat) :
    (∃ r : Int, check_c429629f25af_25 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_c429629f25af_25 .workday 2, check_c429629f25af_25 .workday 3, check_c429629f25af_25 .workday 4, check_c429629f25af_25 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文
第二十八条　违反本条例第十三条第二款规定，涂划、损毁或者擅自移动、拆除革命遗址遗迹保护单位标志的，由文物行政部门责令恢复原状，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_c429629f25af_28 := inBand 100000 300000
theorem rule_c429629f25af_28 (fen : Nat) :
    check_c429629f25af_28 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_c429629f25af_28 99999, check_c429629f25af_28 100000, check_c429629f25af_28 300000, check_c429629f25af_28 300001) =
    (false, true, true, false) := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文
第三十二条　本条例自2018年1月1日起施行。
施行日 · 「本条例自2018年1月1日起施行。」
-/
def check_c429629f25af_32 := reached 20180101
theorem rule_c429629f25af_32 (d : Nat) (h : check_c429629f25af_32 d) (later : Nat) (le : d ≤ later) :
    check_c429629f25af_32 later := reached_later h le
example : ¬ check_c429629f25af_32 20171231 ∧ check_c429629f25af_32 20180101 := by
  unfold check_c429629f25af_32 reached
  decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第十三条　使用管理单位应当履行下列义务：
（一）建立健全电梯安全管理制度以及操作规程；
（二）采购、使用质量合格的电梯部件;
（三）配备安全管理人员，公开值班电话并保持通讯畅通，定期对电梯进行检查并如实记录存档；
（四）按照有关规定办理电梯使用登记手续；
（五）委托具有相应资质的单位对电梯进行维护保养，对维护保养过程进行监督并及时签字确认，维护保养单位变更的，做好安全管理衔接工作，并在变更后三十日内办理变更登记；
（六）在电梯的显著位置明示并及时更新电梯使用标志、安全警示标志、安全使用说明、安全注意事项、应急救援电话以及保险信息标识等；
（七）保持电梯报警装置和应急照明设施有效使用、应急救援通道畅通；
（八）运载物品可能造成电梯故障或者损坏的，采取有效防护措施或者安排人员进行现场管理；
（九）电梯因故障需要暂停使用的，在出入口设置停用标志，并组织全面检查，消除安全隐患，直至电梯恢复正常使用；
（十）公众聚集场所使用的电梯，安排安全人员值守；
（十一）对有视频监控的电梯进行实时监控，监控数据保存不少于三十日；
（十二）法律法规规定的其他义务。
日数余量 · 「三十日内」
-/
def check_292afea25931_13 := remaining .day 30
theorem rule_292afea25931_13 (used : Nat) :
    (∃ r : Int, check_292afea25931_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_292afea25931_13 .day 29, check_292afea25931_13 .day 30, check_292afea25931_13 .day 31, check_292afea25931_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第十四条　使用管理单位应当建立健全电梯台账以及安全技术档案。
电梯的生产、维护保养单位和检验、检测机构等应当向使用管理单位提供安全技术档案所需要的相关资料。
使用管理单位变更的，原使用管理单位应当在三日内将电梯安全技术档案完整移交给新的使用管理单位，并办理书面交接手续。变更后的使用管理单位应当在五日内到特种设备安全监督管理部门办理变更登记。
日数余量 · 「三日内」
-/
def check_292afea25931_14 := remaining .day 3
theorem rule_292afea25931_14 (used : Nat) :
    (∃ r : Int, check_292afea25931_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_292afea25931_14 .day 2, check_292afea25931_14 .day 3, check_292afea25931_14 .day 4, check_292afea25931_14 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第十八条　乘客应当文明、安全乘用电梯，禁止下列行为：
（一）使用明示停用的电梯；
（二）超过额定载荷使用电梯；
（三）强行开启、撞击或者倚靠电梯门，用身体、物品阻挡关门；
（四）在电梯轿厢内打闹、蹦跳、吸烟或者抛掷杂物，在出入口滞留；
（五）损坏或者拆除电梯部件、附属设施、标志、标识；
（六）在运行的自动扶梯或者自动人行道攀爬、逆行，在自动扶梯上使用手推车、婴儿车等；
（七）其他影响电梯安全运行的行为。
禁止行为 · 「乘客应当文明、安全乘用电梯，禁止下列行为：」
-/
def check_292afea25931_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_292afea25931_18 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_292afea25931_18 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_292afea25931_18, and_assoc]
example : (check_292afea25931_18 false false false false false false false, check_292afea25931_18 false false false false false false true, check_292afea25931_18 true false false false false false false) =
    (false, true, true) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第二十条　维护保养单位发现电梯有下列情形之一的，应当及时告知使用管理单位，同时向特种设备安全监督管理部门报告：
（一）未办理使用登记的；
（二）未定期检验、检测的；
（三）出现故障或者异常情况，未进行全面检查、消除事故隐患的；
（四）报停、报废后继续使用的；
（五）存在违法维护保养、修理、改造或者其他危及电梯安全使用行为的。
任一情形 · 「维护保养单位发现电梯有下列情形之一的，应当及时告知使用管理单位，同时向特种设备安全监督管理部门报告：」
-/
def check_292afea25931_20 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_292afea25931_20 (x1 x2 x3 x4 x5 : Bool) :
    check_292afea25931_20 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_292afea25931_20, and_assoc]
example : (check_292afea25931_20 false false false false false, check_292afea25931_20 false false false false true, check_292afea25931_20 true false false false false) =
    (false, true, true) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第二十二条　有下列情形之一的，使用管理单位应当向电梯检验机构申请检验：
（一）停用一年以上需要重新使用的；
（二）因自然灾害或者设备事故等致使电梯安全技术性能受到影响，计划继续使用的；
（三）其他需要检验的情形。
任一情形 · 「有下列情形之一的，使用管理单位应当向电梯检验机构申请检验：」
-/
def check_292afea25931_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_292afea25931_22 (x1 x2 x3 : Bool) :
    check_292afea25931_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_292afea25931_22, and_assoc]
example : (check_292afea25931_22 false false false, check_292afea25931_22 false false true, check_292afea25931_22 true false false) =
    (false, true, true) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第二十四条　检验、检测机构应当在接受检验、检测要求时约定时间并按时实施。
检验、检测机构应当在检验、检测工作完成后五个工作日内出具报告，同时将检验、检测信息传输更新特种设备安全监督管理系统。
检验、检测不合格的，检验、检测机构应当提出整改建议；存在严重事故隐患的，还应当书面向特种设备安全监督管理部门报告。
工作日数余量 · 「五个工作日内」
-/
def check_292afea25931_24 := remaining .workday 5
theorem rule_292afea25931_24 (used : Nat) :
    (∃ r : Int, check_292afea25931_24 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_292afea25931_24 .workday 4, check_292afea25931_24 .workday 5, check_292afea25931_24 .workday 6, check_292afea25931_24 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第二十五条　电梯有下列情形之一的，使用管理单位可以委托经核准的安全评估机构进行安全评估，并根据评估结论判定的综合安全状况等级，采取相应措施降低或者消除安全风险：
（一）整机使用年限超过十五年的；
（二）主要部件达到设计使用年限或者次数的；
（三）故障频率高影响正常使用，并经所有权人同意的；
（四）其他情形需要安全评估的。
任一情形 · 「电梯有下列情形之一的，使用管理单位可以委托经核准的安全评估机构进行安全评估，并根据评估结论判定的综合安全状况等级，采取相应措施降低或者消除安全风险：」
-/
def check_292afea25931_25 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_292afea25931_25 (x1 x2 x3 x4 : Bool) :
    check_292afea25931_25 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_292afea25931_25, and_assoc]
example : (check_292afea25931_25 false false false false, check_292afea25931_25 false false false true, check_292afea25931_25 true false false false) =
    (false, true, true) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第二十六条　安全评估机构应当在出具评估报告之日起二个工作日内，向办理使用登记的特种设备安全监督管理部门报送评估信息。
工作日数余量 · 「二个工作日内」
-/
def check_292afea25931_26 := remaining .workday 2
theorem rule_292afea25931_26 (used : Nat) :
    (∃ r : Int, check_292afea25931_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_292afea25931_26 .workday 1, check_292afea25931_26 .workday 2, check_292afea25931_26 .workday 3, check_292afea25931_26 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第三十条　违反本条例第十条第一款规定，电梯安装、改造、修理使用质量不合格的电梯部件或者安全保护装置的，由特种设备安全监督管理部门责令限期改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_292afea25931_30 := inBand 1000000 10000000
theorem rule_292afea25931_30 (fen : Nat) :
    check_292afea25931_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_292afea25931_30 999999, check_292afea25931_30 1000000, check_292afea25931_30 10000000, check_292afea25931_30 10000001) =
    (false, true, true, false) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第三十一条　违反本条例第十一条规定，电梯轿厢装修使用易燃、易碎、有毒、有害等材料的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_292afea25931_31 := inBand 500000 5000000
theorem rule_292afea25931_31 (fen : Nat) :
    check_292afea25931_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_292afea25931_31 499999, check_292afea25931_31 500000, check_292afea25931_31 5000000, check_292afea25931_31 5000001) =
    (false, true, true, false) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第三十二条　违反本条例第十五条规定，在电梯层门、救援通道和井道安全门外随意加装影响维护保养、检验、检测、应急救援等工作的设施或者设置障碍物,在轿厢、机房、井道、底坑内安装或者放置与电梯运行无关的设施和物品的，由特种设备安全监督管理部门责令限期改正，逾期未改正的，对个人处一百元以上五百元以下罚款，对单位处二千元以上一万元以下罚款；在电梯控制系统中设置限制电梯正常使用或者维护保养的装置、程序的，由特种设备安全监督管理部门责令限期改正，逾期未改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_292afea25931_32 := inBand 10000 50000
theorem rule_292afea25931_32 (fen : Nat) :
    check_292afea25931_32 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_292afea25931_32 9999, check_292afea25931_32 10000, check_292afea25931_32 50000, check_292afea25931_32 50001) =
    (false, true, true, false) := by decide

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文
第三十七条　本条例自2021年5月1日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_292afea25931_37 := reached 20210501
theorem rule_292afea25931_37 (d : Nat) (h : check_292afea25931_37 d) (later : Nat) (le : d ≤ later) :
    check_292afea25931_37 later := reached_later h le
example : ¬ check_292afea25931_37 20210430 ∧ check_292afea25931_37 20210501 := by
  unfold check_292afea25931_37 reached
  decide

/- 《滨州市社会心理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f366c250c9b
原文
第二十六条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_c22166a9042d_26 := reached 20240101
theorem rule_c22166a9042d_26 (d : Nat) (h : check_c22166a9042d_26 d) (later : Nat) (le : d ≤ later) :
    check_c22166a9042d_26 later := reached_later h le
example : ¬ check_c22166a9042d_26 20231231 ∧ check_c22166a9042d_26 20240101 := by
  unfold check_c22166a9042d_26 reached
  decide

/- 《滨州市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b61877ee104e2
原文
第十八条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_bdce0a67b747_18 := reached 20211001
theorem rule_bdce0a67b747_18 (d : Nat) (h : check_bdce0a67b747_18 d) (later : Nat) (le : d ≤ later) :
    check_bdce0a67b747_18 later := reached_later h le
example : ¬ check_bdce0a67b747_18 20210930 ∧ check_bdce0a67b747_18 20211001 := by
  unfold check_bdce0a67b747_18 reached
  decide

end LocalLaw.Supplement
